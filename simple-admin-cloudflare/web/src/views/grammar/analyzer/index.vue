<script setup>
// 英语句子拆解 —— 本地规则分析器 + 数据库精选逐词例句（区分正式书面与口语）
import { ref, reactive, computed, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { MdPreview } from 'md-editor-v3'
import { listGrammarSentences } from '@/api/grammar'
import { analyzeSentence, parseCuratedTokens, POS_META, REGISTER_META } from '@/utils/grammarAnalyzer'

const input = ref('I would appreciate it if you could send me the report before Friday, because we cannot finish the project without it.')
const result = ref(null)
const activeToken = ref(null) // 当前点击查看的词

// 精选例句库
const sentences = ref([])
const regFilter = ref('')
const kw = ref('')
const loading = ref(false)
const expandedId = ref(null)
const curatedActive = reactive({}) // id -> 当前选中的 token

const curatedTokens = computed(() => {
  const map = {}
  for (const s of sentences.value) map[s.id] = parseCuratedTokens(s.tokens)
  return map
})

function runAnalyze() {
  if (!input.value.trim()) {
    ElMessage.warning('请先输入一句英语')
    return
  }
  result.value = analyzeSentence(input.value)
  activeToken.value = result.value.tokens.find((t) => t.pos !== 'punct') || null
}

function posStyle(pos) {
  const m = POS_META[pos] || POS_META.unknown
  return { color: m.color, background: m.bg, borderColor: m.color + '44' }
}

function regStyle(reg) {
  const m = REGISTER_META[reg] || REGISTER_META.neutral
  return { color: m.color, background: m.bg }
}

async function loadSentences() {
  loading.value = true
  try {
    const res = await listGrammarSentences({
      register: regFilter.value || undefined,
      keyword: kw.value.trim() || undefined
    })
    sentences.value = res.data || []
  } catch (e) {
    ElMessage.error(e.message)
  } finally {
    loading.value = false
  }
}

function pickCurated(sid, tok) {
  curatedActive[sid] = tok
}

onMounted(() => {
  runAnalyze()
  loadSentences()
})
</script>

<template>
  <div class="analyzer-page">
    <!-- 图例 -->
    <div class="legend">
      <span class="legend-title">词性颜色：</span>
      <span v-for="(m, k) in POS_META" v-show="k !== 'unknown' && k !== 'punct'" :key="k" class="chip mini" :style="{ color: m.color, background: m.bg }">
        {{ m.label }}
      </span>
    </div>

    <!-- 自由分析器 -->
    <section class="panel">
      <div class="panel-head">
        <h3>🔬 自由句子分析器</h3>
        <span class="hint">本地规则引擎：词形还原 · 词性标注 · 句子成分推测 · 正式/口语检测</span>
      </div>
      <div class="input-row">
        <el-input
          v-model="input"
          type="textarea"
          :rows="2"
          placeholder="粘贴或输入一句英语，如：She has been working here since 2020, and she doesn't like coffee."
          @keydown.ctrl.enter="runAnalyze"
        />
        <el-button type="primary" size="large" :icon="'MagicStick'" @click="runAnalyze">拆解</el-button>
      </div>

      <div v-if="result" class="result">
        <div class="reg-bar">
          <span class="reg-badge" :style="regStyle(result.register)">{{ REGISTER_META[result.register].label }}</span>
          <span class="reg-summary">{{ result.summary }}</span>
        </div>

        <div class="tokens">
          <span
            v-for="(tk, i) in result.tokens"
            :key="i"
            class="tok"
            :class="{ punct: tk.pos === 'punct', selected: activeToken === tk }"
            :style="tk.pos !== 'punct' ? posStyle(tk.pos) : {}"
            @click="tk.pos !== 'punct' && (activeToken = tk)"
          >
            {{ tk.t }}<sup v-if="tk.morph" class="morph">{{ tk.morph }}</sup>
          </span>
        </div>

        <div v-if="activeToken" class="token-detail">
          <div class="td-head">
            <b class="td-word">{{ activeToken.t }}</b>
            <span class="chip" :style="posStyle(activeToken.pos)">{{ POS_META[activeToken.pos].label }}</span>
            <span v-if="activeToken.base && activeToken.base !== activeToken.t.toLowerCase()" class="td-base">原形：<b>{{ activeToken.base }}</b></span>
            <span v-if="activeToken.morph" class="td-morph">{{ activeToken.morph }}</span>
            <span class="td-role">成分：{{ activeToken.role }}</span>
          </div>
          <div class="td-note">
            <span v-if="activeToken.zh" class="td-zh">释义：{{ activeToken.zh }}　</span>{{ activeToken.note }}
          </div>
        </div>
        <div class="disclaimer">提示：自由分析基于本地规则与词库，句子成分为启发式推测；复杂从句请以「精选例句」的人工标注为准。</div>
      </div>
    </section>

    <!-- 精选例句库 -->
    <section class="panel">
      <div class="panel-head">
        <h3>📚 精选逐词拆解例句（{{ sentences.length }}）</h3>
        <div class="filters">
          <el-radio-group v-model="regFilter" size="small" @change="loadSentences">
            <el-radio-button value="">全部</el-radio-button>
            <el-radio-button value="formal">正式书面</el-radio-button>
            <el-radio-button value="informal">非正式口语</el-radio-button>
            <el-radio-button value="neutral">通用</el-radio-button>
          </el-radio-group>
          <el-input v-model="kw" size="small" placeholder="搜索英文/中文" clearable class="kw" @keyup.enter="loadSentences" @clear="loadSentences" />
        </div>
      </div>

      <div v-loading="loading" class="sent-list">
        <div v-for="s in sentences" :key="s.id" class="sent-card">
          <div class="sent-top">
            <span class="reg-badge" :style="regStyle(s.register)">{{ REGISTER_META[s.register]?.label || s.register }}</span>
            <span class="sent-en">{{ s.sentence }}</span>
          </div>
          <div class="sent-zh">{{ s.translation }}</div>

          <div class="tokens small">
            <span
              v-for="(tk, i) in curatedTokens[s.id]"
              :key="i"
              class="tok"
              :class="{ punct: tk.pos === 'punct', selected: curatedActive[s.id] === tk }"
              :style="tk.pos !== 'punct' ? posStyle(tk.pos) : {}"
              @click="tk.pos !== 'punct' && pickCurated(s.id, tk)"
            >{{ tk.t }}</span>
          </div>
          <div v-if="curatedActive[s.id]" class="token-detail compact">
            <b>{{ curatedActive[s.id].t }}</b>
            <span class="chip" :style="posStyle(curatedActive[s.id].pos)">{{ POS_META[curatedActive[s.id].pos]?.label }}</span>
            <span class="td-role">{{ curatedActive[s.id].role }}</span>
            <span class="td-note">{{ curatedActive[s.id].note }}</span>
          </div>

          <div class="contrast">
            <div class="c-label">🔄 换种语域说：</div>
            <div class="c-alt">{{ s.altSentence }}</div>
            <div class="c-note">{{ s.altNote }}</div>
          </div>

          <el-button link type="primary" size="small" @click="expandedId = expandedId === s.id ? null : s.id">
            {{ expandedId === s.id ? '收起语法详解 ▲' : '查看语法详解 ▼' }}
          </el-button>
          <MdPreview v-if="expandedId === s.id" :model-value="s.explanation" class="sent-md" />
        </div>
        <el-empty v-if="!loading && !sentences.length" description="暂无符合条件的例句" />
      </div>
    </section>
  </div>
</template>

<style scoped>
.analyzer-page {
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.legend {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
  align-items: center;
  font-size: 12px;
  color: #64748b;
}

.panel {
  background: #fff;
  border: 1px solid #ebeef5;
  border-radius: 10px;
  padding: 16px 18px;
}

.panel-head {
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 10px;
  margin-bottom: 12px;
}

.panel-head h3 {
  margin: 0;
  font-size: 16px;
  color: #1e293b;
}

.hint {
  font-size: 12px;
  color: #94a3b8;
}

.input-row {
  display: flex;
  gap: 10px;
  align-items: stretch;
}

.reg-bar {
  display: flex;
  align-items: center;
  gap: 10px;
  margin: 14px 0 10px;
  flex-wrap: wrap;
}

.reg-badge {
  padding: 3px 10px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 700;
  white-space: nowrap;
}

.reg-summary {
  font-size: 13px;
  color: #475569;
}

.tokens {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
  align-items: flex-end;
  padding: 12px;
  background: #f8fafc;
  border-radius: 8px;
}

.tok {
  padding: 4px 8px;
  border-radius: 6px;
  border: 1px solid transparent;
  font-size: 15px;
  font-weight: 600;
  cursor: pointer;
  line-height: 1.4;
}

.tok:hover {
  filter: brightness(0.96);
}

.tok.selected {
  outline: 2px solid #3b82f6;
}

.tok.punct {
  background: transparent;
  color: #94a3b8;
  padding: 4px 0;
  cursor: default;
  margin-left: -4px;
}

.tok sup.morph {
  font-size: 10px;
  margin-left: 3px;
  opacity: 0.85;
  font-weight: 500;
}

.chip {
  display: inline-block;
  padding: 1px 8px;
  border-radius: 10px;
  font-size: 12px;
  font-weight: 600;
}

.chip.mini {
  font-size: 11px;
  padding: 1px 7px;
}

.token-detail {
  margin-top: 10px;
  padding: 10px 14px;
  background: #f0f9ff;
  border: 1px solid #bae6fd;
  border-radius: 8px;
  font-size: 13px;
}

.token-detail.compact {
  display: flex;
  align-items: center;
  gap: 8px;
  flex-wrap: wrap;
  padding: 7px 10px;
}

.td-head {
  display: flex;
  align-items: center;
  gap: 10px;
  flex-wrap: wrap;
  margin-bottom: 4px;
}

.td-word {
  font-size: 17px;
  color: #0f172a;
}

.td-base,
.td-morph,
.td-role {
  color: #475569;
}

.td-note {
  color: #334155;
  line-height: 1.6;
}

.disclaimer {
  margin-top: 8px;
  font-size: 12px;
  color: #94a3b8;
}

.filters {
  display: flex;
  gap: 8px;
  align-items: center;
}

.kw {
  width: 170px;
}

.sent-list {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(440px, 1fr));
  gap: 14px;
}

.sent-card {
  border: 1px solid #e2e8f0;
  border-radius: 10px;
  padding: 14px;
}

.sent-top {
  display: flex;
  gap: 8px;
  align-items: flex-start;
}

.sent-en {
  font-size: 15px;
  font-weight: 600;
  color: #1e293b;
  line-height: 1.5;
}

.sent-zh {
  color: #64748b;
  font-size: 13px;
  margin: 6px 0 10px;
}

.tokens.small .tok {
  font-size: 13px;
  padding: 2px 6px;
}

.contrast {
  margin: 10px 0;
  padding: 8px 12px;
  background: #fffbeb;
  border-left: 3px solid #f59e0b;
  border-radius: 6px;
  font-size: 13px;
}

.c-label {
  font-weight: 700;
  color: #92400e;
  margin-bottom: 2px;
}

.c-alt {
  color: #1e293b;
  font-weight: 600;
}

.c-note {
  color: #78716c;
  font-size: 12px;
  margin-top: 2px;
}

.sent-md {
  margin-top: 8px;
  font-size: 13px;
}

@media (max-width: 900px) {
  .sent-list {
    grid-template-columns: 1fr;
  }
  .input-row {
    flex-direction: column;
  }
}
</style>
