<script setup>
// 唐诗学习 —— 汉字 + 带调拼音 + 日语片假名拟音逐字对照点读
import { ref, computed, onMounted, onBeforeUnmount } from 'vue'
import { ElMessage } from 'element-plus'
import { listTangPoems } from '@/api/tangPoems'
import {
  buildCharsFromPinyin, pinyinToKatakana, TONE_NAMES, TONE_COLORS
} from '@/utils/pinyinKatakana'

const GRADES = ['一年级上册', '一年级下册', '二年级上册', '二年级下册', '三年级上册', '三年级下册', '四年级上册', '四年级下册', '五年级上册', '五年级下册', '六年级上册', '六年级下册', '课外拓展']

const poems = ref([])
const loading = ref(false)
const keyword = ref('')
const activeGrade = ref('')
const activeId = ref(null)

const showPinyin = ref(true)
const showKatakana = ref(true)
const toneLong = ref(true)
const playingKey = ref('')

// 解析当前诗为逐行逐字结构
const parsedPoems = computed(() => {
  return poems.value.map((p) => {
    const textLines = String(p.content || '').split('\n').filter((l) => l.trim())
    const pyLines = String(p.pinyin || '').split('\n')
    let savedChars = []
    try { savedChars = JSON.parse(p.chars || '[]') } catch { savedChars = [] }
    let cursor = 0
    const lines = textLines.map((line, idx) => {
      const clean = line.replace(/[，。、；：？！“”‘’（）《》…—\s]/g, '')
      const tokens = (pyLines[idx] || '').trim().split(/\s+/).filter(Boolean)
      let chars
      if (savedChars.length) {
        chars = savedChars.slice(cursor, cursor + line.length)
        cursor += line.length
      } else {
        chars = buildCharsFromPinyin(line, tokens, { toneLong: toneLong.value })
      }
      // 当切换长音开关时，基于拼音实时重算片假名
      chars = chars.map((c) => {
        if (c.punct) return { ...c, k: c.c }
        const tone = c.tone ?? 0
        const k = c.p ? pinyinToKatakana(c.p, { toneLong: toneLong.value }) : c.k
        return { ...c, k, tone }
      })
      return { raw: line, clean, chars, pinyinLine: pyLines[idx] || '', katakanaLine: chars.filter((c) => !c.punct).map((c) => c.k).join(' ') }
    })
    return { ...p, lines }
  })
})

const filteredPoems = computed(() => {
  const kw = keyword.value.trim().toLowerCase()
  return parsedPoems.value.filter((p) => {
    if (activeGrade.value && p.grade !== activeGrade.value) return false
    if (!kw) return true
    return [p.title, p.author, p.content, p.katakana, p.pinyin].some((s) => String(s || '').toLowerCase().includes(kw))
  })
})

const gradeCounts = computed(() => {
  const m = {}
  for (const p of parsedPoems.value) m[p.grade] = (m[p.grade] || 0) + 1
  return m
})

const activePoem = computed(() => parsedPoems.value.find((p) => p.id === activeId.value) || filteredPoems.value[0] || null)
const activeIndex = computed(() => filteredPoems.value.findIndex((p) => p.id === activePoem.value?.id))

async function load() {
  loading.value = true
  try {
    const res = await listTangPoems()
    poems.value = res.data || []
    if (poems.value.length && !activeId.value) activeId.value = poems.value[0].id
  } catch (e) {
    ElMessage.error(e.message || '加载失败')
  } finally {
    loading.value = false
  }
}

function selectPoem(p) {
  stopSpeak()
  activeId.value = p.id
}

function stepPoem(delta) {
  const list = filteredPoems.value
  if (!list.length) return
  const next = (activeIndex.value + delta + list.length) % list.length
  selectPoem(list[next])
}

// Web Speech API 点读：中文读汉字/拼音，日语读片假名拟音
function speak(text, lang, key) {
  if (!window.speechSynthesis) {
    ElMessage.warning('当前浏览器不支持语音合成')
    return
  }
  window.speechSynthesis.cancel()
  const utter = new SpeechSynthesisUtterance(text)
  utter.lang = lang
  utter.rate = lang === 'ja-JP' ? 0.8 : 0.72
  playingKey.value = key
  utter.onend = () => { playingKey.value = '' }
  utter.onerror = () => { playingKey.value = '' }
  window.speechSynthesis.speak(utter)
}

function stopSpeak() {
  if (window.speechSynthesis) window.speechSynthesis.cancel()
  playingKey.value = ''
}

function speakChar(c, idx) {
  if (c.punct) return
  // 先读中文，再读片假名拟音，帮助建立「汉字拼音 ↔ 片假名」联系
  speak(`${c.c}`, 'zh-CN', `char-${idx}`)
}

function speakKana(c, idx) {
  if (c.punct || !c.k) return
  speak(c.k, 'ja-JP', `kana-${idx}`)
}

function speakLine(line, idx, mode) {
  if (mode === 'zh') speak(line.clean, 'zh-CN', `line-zh-${idx}`)
  else speak(line.chars.filter((c) => !c.punct).map((c) => c.k).join('、'), 'ja-JP', `line-ja-${idx}`)
}

onMounted(load)
onBeforeUnmount(stopSpeak)
</script>

<template>
  <div v-loading="loading" class="poems-page">
    <aside class="poem-nav">
      <el-input v-model="keyword" placeholder="搜索诗题 / 作者 / 诗句" clearable size="default" class="mb-3" />
      <div class="nav-section-title">按年级筛选</div>
      <div class="grade-chip" :class="{ active: !activeGrade }" @click="activeGrade = ''">
        全部 <span class="cnt">{{ parsedPoems.length }}</span>
      </div>
      <div
        v-for="g in GRADES"
        v-show="gradeCounts[g]"
        :key="g"
        class="grade-chip"
        :class="{ active: activeGrade === g }"
        @click="activeGrade = g"
      >
        {{ g }} <span class="cnt">{{ gradeCounts[g] }}</span>
      </div>

      <el-divider class="my-3" />
      <div class="nav-section-title">篇目（{{ filteredPoems.length }}）</div>
      <div class="poem-list">
        <div
          v-for="p in filteredPoems"
          :key="p.id"
          class="poem-link"
          :class="{ active: activePoem?.id === p.id }"
          @click="selectPoem(p)"
        >
          <div class="p-title">{{ p.num }}. {{ p.title }}</div>
          <div class="p-author">{{ p.dynasty }} · {{ p.author }}</div>
        </div>
      </div>
    </aside>

    <main v-if="activePoem" class="poem-main">
      <div class="poem-header">
        <div>
          <h2>{{ activePoem.title }}</h2>
          <div class="meta">
            <el-tag size="small" effect="plain">{{ activePoem.dynasty }} · {{ activePoem.author }}</el-tag>
            <el-tag v-if="activePoem.grade" size="small" type="info" effect="plain">{{ activePoem.grade }}</el-tag>
          </div>
        </div>
        <div class="nav-btns">
          <el-button size="small" @click="stepPoem(-1)">← 上一首</el-button>
          <el-button size="small" @click="stepPoem(1)">下一首 →</el-button>
        </div>
      </div>

      <div class="toolbar">
        <el-checkbox v-model="showPinyin" label="显示拼音" />
        <el-checkbox v-model="showKatakana" label="显示片假名" />
        <el-checkbox v-model="toneLong" label="一、二声加长音「ー」" />
        <div class="spacer" />
        <el-button size="small" type="primary" plain @click="speakLine(activePoem.lines[0], 'all', 'zh')">▶ 中文范读</el-button>
        <el-button size="small" type="warning" plain @click="speakKana({ k: activePoem.lines.map(l => l.katakanaLine).join('、'), punct: false }, 'all')">▶ 片假名连读</el-button>
      </div>

      <div class="tone-legend">
        <span v-for="t in [1, 2, 3, 4, 0]" :key="t" class="legend-item">
          <i class="dot" :style="{ background: TONE_COLORS[t] }" />{{ TONE_NAMES[t] }}
        </span>
        <span class="legend-hint">点击汉字听中文读音，点击片假名听日语拟音</span>
      </div>

      <div class="lines-wrap">
        <div v-for="(line, li) in activePoem.lines" :key="li" class="poem-line">
          <div class="char-row">
            <div v-for="(c, ci) in line.chars" :key="ci" class="char-cell" :class="{ punct: c.punct }">
              <div v-if="showPinyin && !c.punct" class="py" :style="{ color: TONE_COLORS[c.tone] || '#475569' }">
                {{ c.p }}
              </div>
              <div v-else-if="showPinyin" class="py" />
              <div class="hz" :class="{ clickable: !c.punct }" @click="speakChar(c, ci)">{{ c.c }}</div>
              <div
                v-if="showKatakana && !c.punct"
                class="kana"
                :class="{ playing: playingKey === `kana-${ci}` }"
                @click="speakKana(c, ci)"
              >{{ c.k }}</div>
              <div v-else-if="showKatakana" class="kana" />
            </div>
          </div>
          <div class="line-actions">
            <el-button text size="small" @click="speakLine(line, li, 'zh')">🔊 中文</el-button>
            <el-button text size="small" @click="speakLine(line, li, 'ja')">🔊 片假名</el-button>
          </div>
        </div>
      </div>

      <el-tabs class="mt-4">
        <el-tab-pane label="📖 白话译文">
          <p class="note-text">{{ activePoem.note || '暂无译文' }}</p>
        </el-tab-pane>
        <el-tab-pane label="🌸 日本語訳">
          <p class="note-text ja">{{ activePoem.ja_note || activePoem.jaNote || '暂无日语译文' }}</p>
        </el-tab-pane>
        <el-tab-pane label="💡 赏析与易错读音">
          <p class="note-text">{{ activePoem.tip || '暂无提示' }}</p>
          <div v-if="activePoem.pinyin" class="raw-py">
            <div v-for="(l, i) in activePoem.lines" :key="i" class="raw-line">
              <span class="raw-py-text">{{ l.pinyinLine }}</span>
              <span class="raw-kana-text">{{ l.katakanaLine }}</span>
            </div>
          </div>
        </el-tab-pane>
      </el-tabs>
    </main>

    <el-empty v-else description="未找到匹配的唐诗" />
  </div>
</template>

<style scoped>
.poems-page {
  display: flex;
  gap: 16px;
  min-height: calc(100vh - 120px);
}

.poem-nav {
  width: 250px;
  flex-shrink: 0;
  background: #fff;
  border: 1px solid #ebeef5;
  border-radius: 10px;
  padding: 14px;
  max-height: calc(100vh - 110px);
  overflow-y: auto;
}

.nav-section-title {
  font-size: 12px;
  font-weight: 700;
  color: #64748b;
  margin-bottom: 8px;
}

.grade-chip {
  display: flex;
  justify-content: space-between;
  padding: 5px 10px;
  border-radius: 6px;
  font-size: 13px;
  color: #475569;
  cursor: pointer;
}

.grade-chip:hover { background: #f8fafc; }
.grade-chip.active { background: #eff6ff; color: #1d4ed8; font-weight: 600; }
.cnt { font-size: 12px; color: #94a3b8; }

.poem-list {
  display: flex;
  flex-direction: column;
  gap: 2px;
}

.poem-link {
  padding: 7px 10px;
  border-radius: 6px;
  cursor: pointer;
}

.poem-link:hover { background: #f8fafc; }
.poem-link.active { background: #fff7ed; border-left: 3px solid #ea580c; }

.p-title { font-size: 14px; color: #1e293b; font-weight: 600; }
.p-author { font-size: 12px; color: #94a3b8; margin-top: 1px; }

.poem-main {
  flex: 1;
  background: #fff;
  border: 1px solid #ebeef5;
  border-radius: 10px;
  padding: 20px 26px;
}

.poem-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
}

.poem-header h2 { margin: 0 0 8px; color: #0f172a; font-size: 24px; }
.meta { display: flex; gap: 8px; }
.nav-btns { display: flex; gap: 8px; }

.toolbar {
  display: flex;
  align-items: center;
  gap: 12px;
  margin: 16px 0 10px;
  padding: 10px 12px;
  background: #f8fafc;
  border-radius: 8px;
  flex-wrap: wrap;
}

.spacer { flex: 1; }

.tone-legend {
  display: flex;
  align-items: center;
  gap: 14px;
  font-size: 12px;
  color: #64748b;
  margin-bottom: 16px;
}

.legend-item { display: inline-flex; align-items: center; gap: 4px; }
.dot { width: 8px; height: 8px; border-radius: 50%; display: inline-block; }
.legend-hint { margin-left: auto; color: #94a3b8; }

.lines-wrap {
  display: flex;
  flex-direction: column;
  gap: 18px;
}

.poem-line {
  padding: 12px 14px;
  border: 1px solid #f1f5f9;
  border-radius: 10px;
  background: #fffdf9;
}

.char-row {
  display: flex;
  flex-wrap: wrap;
  align-items: flex-end;
  gap: 6px;
}

.char-cell {
  display: flex;
  flex-direction: column;
  align-items: center;
  min-width: 46px;
}

.char-cell.punct { min-width: 18px; }

.py {
  font-size: 13px;
  height: 20px;
  font-weight: 600;
  letter-spacing: 0.2px;
}

.hz {
  font-size: 34px;
  line-height: 1.35;
  color: #0f172a;
  font-family: 'Kaiti SC', 'STKaiti', 'KaiTi', serif;
}

.hz.clickable { cursor: pointer; border-radius: 6px; transition: all 0.15s; }
.hz.clickable:hover { background: #ffedd5; color: #c2410c; }

.kana {
  font-size: 14px;
  color: #9a3412;
  height: 22px;
  cursor: pointer;
  padding: 0 3px;
  border-radius: 4px;
}

.kana:hover, .kana.playing { background: #ffedd5; color: #c2410c; font-weight: 700; }

.line-actions {
  display: flex;
  justify-content: flex-end;
  gap: 4px;
  margin-top: 4px;
}

.note-text {
  font-size: 15px;
  line-height: 1.9;
  color: #334155;
  margin: 4px 0;
}

.note-text.ja { font-family: 'Hiragino Sans', sans-serif; }

.raw-py {
  margin-top: 14px;
  padding: 12px;
  background: #f8fafc;
  border-radius: 8px;
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.raw-line { display: flex; flex-direction: column; gap: 2px; }
.raw-py-text { font-size: 13px; color: #475569; font-family: monospace; }
.raw-kana-text { font-size: 14px; color: #9a3412; font-weight: 600; }

@media (max-width: 900px) {
  .poems-page { flex-direction: column; }
  .poem-nav { width: 100%; max-height: 320px; }
}
</style>
