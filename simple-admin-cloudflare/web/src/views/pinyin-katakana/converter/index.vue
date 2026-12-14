<script setup>
// 拼音片假名转换器 —— 任意汉字 / 拼音 → 片假名拟音，支持逐字改音与规则速查
import { ref, computed } from 'vue'
import { ElMessage } from 'element-plus'
import {
  annotateChineseText, pinyinToKatakana, splitPinyin, TONE_NAMES, TONE_COLORS
} from '@/utils/pinyinKatakana'

const mode = ref('zh') // zh=汉字自动标注, py=直接输入拼音
const inputText = ref('床前明月光，疑是地上霜。\n举头望明月，低头思故乡。')
const toneLong = ref(true)
const showPinyin = ref(true)
const editingIdx = ref(-1)
const editingPy = ref('')

const EXAMPLES = [
  { name: '静夜思 · 李白', text: '床前明月光，疑是地上霜。\n举头望明月，低头思故乡。' },
  { name: '春晓 · 孟浩然', text: '春眠不觉晓，处处闻啼鸟。\n夜来风雨声，花落知多少。' },
  { name: '登鹳雀楼 · 王之涣', text: '白日依山尽，黄河入海流。\n欲穷千里目，更上一层楼。' },
  { name: '山行 · 杜牧', text: '远上寒山石径斜，白云生处有人家。\n停车坐爱枫林晚，霜叶红于二月花。' }
]

// 解析结果：按行组织
const resultLines = computed(() => {
  const lines = String(inputText.value || '').split('\n')
  return lines.map((line) => {
    if (mode.value === 'zh') {
      const chars = annotateChineseText(line, { toneLong: toneLong.value })
      return { raw: line, chars }
    }
    // 拼音模式：按空格/逗号切分，逐音节转换
    const parts = line.split(/(\s+|[，。、；：？！,.!?;]+)/).filter((s) => s !== '')
    const chars = parts.map((part) => {
      if (/^[\s，。、；：？！,.!?;]+$/.test(part)) {
        return { c: part, p: '', k: part, tone: 0, punct: true }
      }
      const { tone } = splitPinyin(part)
      return { c: part, p: part, k: pinyinToKatakana(part, { toneLong: toneLong.value }), tone, punct: false }
    })
    return { raw: line, chars }
  })
})

const flatChars = computed(() => resultLines.value.flatMap((l) => l.chars))
let globalIdx = -1

function loadExample(ex) {
  mode.value = 'zh'
  inputText.value = ex.text
}

function startEdit(idx, c) {
  editingIdx.value = idx
  editingPy.value = c.p
}

function applyEdit(c) {
  const p = editingPy.value.trim()
  c.p = p
  const { tone } = splitPinyin(p)
  c.tone = tone
  c.k = pinyinToKatakana(p, { toneLong: toneLong.value })
  editingIdx.value = -1
}

function katakanaOnly() {
  return resultLines.value
    .map((l) => l.chars.map((c) => (c.punct ? c.c : c.k)).join('')).join('\n')
    .replace(/([^\s])\1*/g, (m) => m) // 保留原样
}

function spacedKatakana() {
  return resultLines.value
    .map((l) => l.chars.map((c) => c.k).filter(Boolean).join(' '))
    .join('\n')
}

function pairedText() {
  return resultLines.value
    .map((l) => l.chars.map((c) => (c.punct ? c.c : `${c.c}(${c.p}・${c.k})`)).join(''))
    .join('\n')
}

async function copyText(text, label) {
  try {
    await navigator.clipboard.writeText(text)
    ElMessage.success(`已复制${label}`)
  } catch {
    ElMessage.error('复制失败，请手动选择复制')
  }
}

function speakAll() {
  if (!window.speechSynthesis) return ElMessage.warning('当前浏览器不支持语音合成')
  window.speechSynthesis.cancel()
  const text = resultLines.value.map((l) => l.chars.filter((c) => !c.punct).map((c) => c.k).join('、')).join('。')
  const u = new SpeechSynthesisUtterance(text)
  u.lang = 'ja-JP'
  u.rate = 0.8
  window.speechSynthesis.speak(u)
}

const INITIALS_TABLE = [
  ['b/p/m/f', 'バ パ マ ファ', 'a 行（巴/怕/妈/发）'],
  ['d/t/n/l', 'ダ タ ナ ラ', 'a 行（搭/他/拿/拉）'],
  ['g/k/h', 'ガ カ ハ', 'a 行（嘎/卡/哈）'],
  ['j/q/x', 'ジ チ シ', 'i 行（机/七/西）'],
  ['zh/ch/sh/r', 'ジ チ シ ル', '翘舌音，i 不读「衣」'],
  ['z/c/s', 'ズ ツ ス', '平舌音，i 不读「衣」']
]

const FINALS_TABLE = [
  ['a / ai / ao / an / ang', 'ア / アイ / アオ / アン / アン', '单韵母一、二声加「ー」'],
  ['o / e / ou / en / eng', 'オ / エ / オウ / エン / エン', 'ou 写「オウ」不加ー'],
  ['i / ia / ie / iao', 'イ / イア(ヤ) / イエ / イアオ', '介音 i 用「ヤ/ユ/エ」拼写'],
  ['ian / in / iang / ing', 'イエン / イン / イアン / イン', '鼻音 -n/-ng 用「ン」'],
  ['u / ua / uo / uai / ui', 'ウ / ワ / オ / ワイ / ウエイ', 'guāng → グアン'],
  ['uan / un / uang / ong', 'ワン / ウン / ワン / オン', 'chuáng → チュアン'],
  ['ü / üe / üan / ün', 'ユ / ユエ / ユエン / ユン', 'xuě → シュエ'],
  ['er / zhi / chi / shi / ri', 'アル / ジ / チ / シ / ル', '整体认读音节']
]
</script>

<template>
  <div class="converter-page">
    <div class="conv-card">
      <div class="conv-head">
        <div>
          <h2>拼音片假名转换器</h2>
          <p class="sub">输入汉字或带调拼音，实时生成日语片假名拼写；点击任意字可手动修正多音字读音。</p>
        </div>
        <el-radio-group v-model="mode" size="default">
          <el-radio-button value="zh">汉字输入</el-radio-button>
          <el-radio-button value="py">拼音输入</el-radio-button>
        </el-radio-group>
      </div>

      <div v-if="mode === 'zh'" class="examples">
        <span class="ex-label">快速示例：</span>
        <el-button v-for="ex in EXAMPLES" :key="ex.name" size="small" plain @click="loadExample(ex)">{{ ex.name }}</el-button>
      </div>

      <el-input
        v-model="inputText"
        type="textarea"
        :rows="4"
        :placeholder="mode === 'zh' ? '请输入中文（支持多行，标点保留）' : '请输入带声调拼音，用空格分隔，如：chuáng qián míng yuè guāng'"
        class="input-area"
      />

      <div class="options">
        <el-checkbox v-model="showPinyin" label="显示拼音" />
        <el-checkbox v-model="toneLong" label="一、二声加长音「ー」" />
        <div class="spacer" />
        <el-button size="small" @click="copyText(katakanaOnly(), '连写片假名')">复制片假名</el-button>
        <el-button size="small" @click="copyText(spacedKatakana(), '分词片假名')">复制分词片假名</el-button>
        <el-button size="small" @click="copyText(pairedText(), '对照文本')">复制对照文本</el-button>
        <el-button size="small" type="warning" plain @click="speakAll">▶ 片假名朗读</el-button>
      </div>

      <div class="tone-legend">
        <span v-for="t in [1, 2, 3, 4, 0]" :key="t" class="legend-item">
          <i class="dot" :style="{ background: TONE_COLORS[t] }" />{{ TONE_NAMES[t] }}
        </span>
      </div>

      <div class="output-lines">
        <div v-for="(line, li) in resultLines" :key="li" class="out-line">
          <template v-for="(c, ci) in line.chars" :key="ci">
            <span v-if="c.punct" class="out-punct">{{ c.c }}</span>
            <div v-else class="out-cell">
              <input
                v-if="editingIdx === li * 1000 + ci"
                v-model="editingPy"
                class="edit-input"
                autofocus
                @blur="applyEdit(c)"
                @keyup.enter="applyEdit(c)"
              />
              <div
                v-else-if="showPinyin"
                class="out-py"
                :style="{ color: TONE_COLORS[c.tone] }"
                title="点击修改拼音"
                @click="startEdit(li * 1000 + ci, c)"
              >{{ c.p || '?' }}</div>
              <div v-else class="out-py" />
              <div class="out-hz">{{ c.c }}</div>
              <div class="out-kana">{{ c.k }}</div>
            </div>
          </template>
        </div>
      </div>
    </div>

    <div class="rules-card">
      <h3>📐 拼音 → 片假名拼写规则速查</h3>
      <div class="rules-grid">
        <div class="rule-box">
          <h4>声母表记（以 a / i 韵为例）</h4>
          <table>
            <thead><tr><th>声母</th><th>片假名</th><th>说明</th></tr></thead>
            <tbody>
              <tr v-for="r in INITIALS_TABLE" :key="r[0]"><td><code>{{ r[0] }}</code></td><td>{{ r[1] }}</td><td>{{ r[2] }}</td></tr>
            </tbody>
          </table>
        </div>
        <div class="rule-box">
          <h4>韵母表记（零声母 / 组合规律）</h4>
          <table>
            <thead><tr><th>韵母</th><th>片假名</th><th>说明</th></tr></thead>
            <tbody>
              <tr v-for="r in FINALS_TABLE" :key="r[0]"><td><code>{{ r[0] }}</code></td><td>{{ r[1] }}</td><td>{{ r[2] }}</td></tr>
            </tbody>
          </table>
        </div>
      </div>
      <div class="rule-tips">
        <p><b>四声处理：</b>普通话声调与日语高低重音不同。本工具用<b>四色文字</b>标出 1/2/3/4 声，并在勾选「长音」时给一、二声单韵母加「ー」（如 <code>mā → マー</code>、<code>míng → ミン</code> 鼻音不加），三、四声短促不加「ー」。</p>
        <p><b>中日发音差异：</b>片假名只是辅助拼读工具。日语没有翘舌音 <code>zh/ch/sh</code> 与平舌音 <code>z/c/s</code> 的严格对立，也没有 <code>-n</code> 与 <code>-ng</code> 的韵尾区分，学习时请以中文范读为准、片假名为辅。</p>
      </div>
    </div>
  </div>
</template>

<style scoped>
.converter-page {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.conv-card, .rules-card {
  background: #fff;
  border: 1px solid #ebeef5;
  border-radius: 10px;
  padding: 20px 24px;
}

.conv-head {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  gap: 16px;
}

.conv-head h2 { margin: 0 0 6px; color: #0f172a; }
.sub { margin: 0; color: #64748b; font-size: 13px; }
.examples { display: flex; align-items: center; gap: 8px; margin: 14px 0 8px; flex-wrap: wrap; }
.ex-label { font-size: 13px; color: #64748b; }
.input-area { margin-top: 10px; }

.options {
  display: flex;
  align-items: center;
  gap: 10px;
  margin: 12px 0;
  flex-wrap: wrap;
}

.spacer { flex: 1; }

.tone-legend { display: flex; gap: 14px; font-size: 12px; color: #64748b; margin-bottom: 12px; }
.legend-item { display: inline-flex; align-items: center; gap: 4px; }
.dot { width: 8px; height: 8px; border-radius: 50%; display: inline-block; }

.output-lines {
  display: flex;
  flex-direction: column;
  gap: 14px;
  min-height: 80px;
  padding: 16px;
  background: #fffdf9;
  border: 1px dashed #fed7aa;
  border-radius: 10px;
}

.out-line { display: flex; flex-wrap: wrap; align-items: flex-end; gap: 8px; }
.out-cell { display: flex; flex-direction: column; align-items: center; min-width: 48px; }
.out-py { font-size: 13px; font-weight: 600; height: 22px; cursor: pointer; }
.out-py:hover { text-decoration: underline dashed; }
.out-hz { font-size: 32px; color: #0f172a; font-family: 'Kaiti SC', 'STKaiti', 'KaiTi', serif; line-height: 1.3; }
.out-kana { font-size: 14px; color: #9a3412; font-weight: 600; height: 22px; }
.out-punct { font-size: 28px; color: #64748b; padding: 0 2px; }
.edit-input { width: 64px; font-size: 13px; padding: 2px 4px; border: 1px solid #3b82f6; border-radius: 4px; text-align: center; }

.rules-card h3 { margin: 0 0 14px; color: #0f172a; }
.rules-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
.rule-box h4 { margin: 0 0 8px; font-size: 14px; color: #334155; }
.rule-box table { width: 100%; border-collapse: collapse; font-size: 13px; }
.rule-box th, .rule-box td { border: 1px solid #e2e8f0; padding: 6px 8px; text-align: left; }
.rule-box th { background: #f8fafc; color: #475569; font-weight: 600; }
.rule-box code { background: #f1f5f9; padding: 1px 4px; border-radius: 3px; font-size: 12px; }
.rule-tips { margin-top: 14px; padding: 12px 14px; background: #eff6ff; border-radius: 8px; font-size: 13px; color: #334155; line-height: 1.8; }
.rule-tips p { margin: 0 0 6px; }
.rule-tips p:last-child { margin-bottom: 0; }
.rule-tips code { background: #dbeafe; padding: 0 4px; border-radius: 3px; }

@media (max-width: 900px) {
  .conv-head { flex-direction: column; }
  .rules-grid { grid-template-columns: 1fr; }
}
</style>
