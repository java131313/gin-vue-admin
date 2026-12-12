<script setup>
// 语域与词法练习 —— 场景化四选一，即时判分与解析
import { ref, computed, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { listGrammarQuizzes } from '@/api/grammar'

const CATS = [
  { key: '', name: '全部练习' },
  { key: 'lexicon', name: '词性与词形' },
  { key: 'syntax', name: '句子成分与句法' },
  { key: 'register', name: '正式 vs 口语' }
]
const CAT_NAMES = { lexicon: '词性与词形', syntax: '句法', register: '语域选择' }

const quizzes = ref([])
const loading = ref(false)
const cat = ref('')
const idx = ref(0)
const picked = ref(null)
const answers = ref({}) // idx -> 所选下标
const finished = ref(false)

const current = computed(() => quizzes.value[idx.value] || null)
const options = computed(() => {
  if (!current.value) return []
  try { return JSON.parse(current.value.options) } catch { return [] }
})
const score = computed(() => quizzes.value.reduce((acc, q, i) => acc + (answers.value[i] === q.answer ? 1 : 0), 0))
const answeredCount = computed(() => Object.keys(answers.value).length)

async function load() {
  loading.value = true
  try {
    const res = await listGrammarQuizzes({ category: cat.value || undefined })
    quizzes.value = res.data || []
    restart()
  } catch (e) {
    ElMessage.error(e.message)
  } finally {
    loading.value = false
  }
}

function choose(i) {
  if (picked.value !== null || !current.value) return
  picked.value = i
  answers.value[idx.value] = i
}

function next() {
  if (idx.value < quizzes.value.length - 1) {
    idx.value++
    picked.value = answers.value[idx.value] ?? null
  } else {
    finished.value = true
  }
}

function prev() {
  if (idx.value > 0) {
    idx.value--
    picked.value = answers.value[idx.value] ?? null
  }
}

function jump(i) {
  idx.value = i
  picked.value = answers.value[i] ?? null
  finished.value = false
}

function restart() {
  idx.value = 0
  picked.value = null
  answers.value = {}
  finished.value = false
}

function optionClass(i) {
  if (picked.value === null) return ''
  if (i === current.value.answer) return 'correct'
  if (i === picked.value) return 'wrong'
  return 'muted'
}

onMounted(load)
</script>

<template>
  <div class="quiz-page">
    <div class="quiz-head">
      <el-radio-group v-model="cat" size="small" @change="load">
        <el-radio-button v-for="c in CATS" :key="c.key" :value="c.key">{{ c.name }}</el-radio-button>
      </el-radio-group>
      <div class="score-bar" v-if="quizzes.length">
        已答 {{ answeredCount }}/{{ quizzes.length }} · 当前得分 <b>{{ score }}</b>
      </div>
    </div>

    <div v-loading="loading" class="quiz-body">
      <!-- 成绩总结 -->
      <div v-if="finished" class="result-card">
        <div class="big-score">{{ score }} <span>/ {{ quizzes.length }}</span></div>
        <p>{{ score === quizzes.length ? '🎉 满分！词法与语域掌握得非常扎实！' : score >= quizzes.length * 0.8 ? '👍 很不错！把错题再看一遍就更稳了。' : '💪 建议回到「词法课程」复习对应章节后再来挑战。' }}</p>
        <el-button type="primary" @click="restart">重新作答</el-button>
      </div>

      <!-- 答题卡 -->
      <div v-else-if="current" class="question-card">
        <div class="q-top">
          <span class="q-cat">{{ CAT_NAMES[current.category] || current.category }}</span>
          <span class="q-progress">第 {{ idx + 1 }} / {{ quizzes.length }} 题</span>
        </div>
        <div v-if="current.scene" class="q-scene">📍 场景：{{ current.scene }}</div>
        <div class="q-text">{{ current.question }}</div>

        <div class="options">
          <button
            v-for="(opt, i) in options"
            :key="i"
            class="opt"
            :class="optionClass(i)"
            @click="choose(i)"
          >
            <span class="opt-key">{{ 'ABCD'[i] }}</span>
            <span class="opt-text">{{ opt }}</span>
            <span v-if="picked !== null && i === current.answer" class="opt-mark">✓</span>
            <span v-else-if="picked === i" class="opt-mark">✗</span>
          </button>
        </div>

        <div v-if="picked !== null" class="explain" :class="{ ok: picked === current.answer }">
          <div class="ex-title">{{ picked === current.answer ? '✅ 回答正确' : '❌ 再想想' }}</div>
          <div class="ex-body">{{ current.explanation }}</div>
        </div>

        <div class="q-nav">
          <el-button :disabled="idx === 0" @click="prev">上一题</el-button>
          <el-button type="primary" :disabled="picked === null" @click="next">
            {{ idx === quizzes.length - 1 ? '查看成绩' : '下一题' }}
          </el-button>
        </div>
      </div>

      <el-empty v-else-if="!loading" description="暂无练习题" />
    </div>

    <!-- 题号导航 -->
    <div v-if="quizzes.length && !finished" class="num-grid">
      <button
        v-for="(_, i) in quizzes"
        :key="i"
        class="num-btn"
        :class="{
          active: i === idx,
          ok: answers[i] !== undefined && answers[i] === quizzes[i].answer,
          bad: answers[i] !== undefined && answers[i] !== quizzes[i].answer
        }"
        @click="jump(i)"
      >{{ i + 1 }}</button>
    </div>
  </div>
</template>

<style scoped>
.quiz-page {
  max-width: 860px;
  margin: 0 auto;
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.quiz-head {
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 10px;
  background: #fff;
  padding: 12px 16px;
  border-radius: 10px;
  border: 1px solid #ebeef5;
}

.score-bar {
  font-size: 13px;
  color: #475569;
}

.score-bar b {
  color: #1d4ed8;
  font-size: 16px;
}

.question-card,
.result-card {
  background: #fff;
  border: 1px solid #ebeef5;
  border-radius: 12px;
  padding: 22px 26px;
}

.q-top {
  display: flex;
  justify-content: space-between;
  font-size: 12px;
  color: #94a3b8;
  margin-bottom: 10px;
}

.q-cat {
  background: #eff6ff;
  color: #1d4ed8;
  padding: 2px 8px;
  border-radius: 10px;
  font-weight: 600;
}

.q-scene {
  background: #f8fafc;
  border-left: 3px solid #94a3b8;
  padding: 8px 12px;
  color: #475569;
  font-size: 13px;
  border-radius: 4px;
  margin-bottom: 12px;
}

.q-text {
  font-size: 16px;
  font-weight: 600;
  color: #0f172a;
  line-height: 1.6;
  margin-bottom: 16px;
}

.options {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.opt {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 12px 14px;
  border: 1px solid #e2e8f0;
  border-radius: 8px;
  background: #fff;
  cursor: pointer;
  text-align: left;
  font-size: 14px;
  transition: all 0.12s;
}

.opt:hover:not(.correct):not(.wrong):not(.muted) {
  border-color: #93c5fd;
  background: #f8fafc;
}

.opt-key {
  width: 26px;
  height: 26px;
  border-radius: 50%;
  background: #f1f5f9;
  color: #475569;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: 700;
  font-size: 13px;
  flex-shrink: 0;
}

.opt-text {
  flex: 1;
  color: #1e293b;
}

.opt.correct {
  border-color: #22c55e;
  background: #f0fdf4;
}
.opt.correct .opt-key { background: #22c55e; color: #fff; }

.opt.wrong {
  border-color: #ef4444;
  background: #fef2f2;
}
.opt.wrong .opt-key { background: #ef4444; color: #fff; }

.opt.muted {
  opacity: 0.6;
}

.opt-mark {
  font-weight: 800;
  color: #16a34a;
}
.opt.wrong .opt-mark { color: #dc2626; }

.explain {
  margin-top: 16px;
  padding: 12px 16px;
  border-radius: 8px;
  background: #fef2f2;
  border: 1px solid #fecaca;
}

.explain.ok {
  background: #f0fdf4;
  border-color: #bbf7d0;
}

.ex-title {
  font-weight: 700;
  margin-bottom: 4px;
  color: #1e293b;
}

.ex-body {
  font-size: 13px;
  line-height: 1.7;
  color: #334155;
}

.q-nav {
  display: flex;
  justify-content: space-between;
  margin-top: 18px;
}

.num-grid {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
  justify-content: center;
}

.num-btn {
  width: 32px;
  height: 32px;
  border-radius: 6px;
  border: 1px solid #e2e8f0;
  background: #fff;
  color: #64748b;
  cursor: pointer;
  font-size: 13px;
}

.num-btn.ok { background: #dcfce7; color: #15803d; border-color: #86efac; }
.num-btn.bad { background: #fee2e2; color: #b91c1c; border-color: #fca5a5; }
.num-btn.active { outline: 2px solid #3b82f6; }

.result-card {
  text-align: center;
  padding: 40px 20px;
}

.big-score {
  font-size: 52px;
  font-weight: 800;
  color: #1d4ed8;
}

.big-score span {
  font-size: 22px;
  color: #94a3b8;
}
</style>
