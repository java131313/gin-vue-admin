<script setup>
// 日语词法课程 —— Markdown 图文讲解 + 正式书面 vs 非正式口语对照
import { ref, computed, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { MdPreview } from 'md-editor-v3'
import { listJpGrammarLessons } from '@/api/jpGrammar'

const CATEGORIES = [
  { key: 'writing', name: '① 文字与表记', desc: '汉字、假名、送假名与中日同形词陷阱' },
  { key: 'pos', name: '② 词类与助词', desc: '独立词与附属词、は/が、格助词与终助词' },
  { key: 'conjugation', name: '③ 用言活用', desc: '动词分类与活用、形容词、可能/被动/使役/授受' },
  { key: 'syntax', name: '④ 句子结构', desc: 'SOV 语序、句子成分、条件句与连体修饰' },
  { key: 'register', name: '⑤ 语体与敬语', desc: 'です・ます vs だ・である、敬语与口语缩约' }
]

const lessons = ref([])
const loading = ref(false)
const activeCat = ref('writing')
const activeId = ref(null)

const grouped = computed(() => {
  const map = {}
  for (const c of CATEGORIES) map[c.key] = lessons.value.filter((l) => l.category === c.key)
  return map
})

const active = computed(() => lessons.value.find((l) => l.id === activeId.value) || null)

async function load() {
  loading.value = true
  try {
    const res = await listJpGrammarLessons()
    lessons.value = res.data || []
    if (lessons.value.length) {
      activeCat.value = lessons.value[0].category
      activeId.value = lessons.value[0].id
    }
  } catch (e) {
    ElMessage.error(e.message)
  } finally {
    loading.value = false
  }
}

function selectLesson(l) {
  activeId.value = l.id
  activeCat.value = l.category
}

onMounted(load)
</script>

<template>
  <div v-loading="loading" class="lessons-page">
    <aside class="cat-nav">
      <div v-for="cat in CATEGORIES" :key="cat.key" class="cat-group">
        <div class="cat-title" @click="activeCat = cat.key">
          <span>{{ cat.name }}</span>
          <span class="cnt">{{ grouped[cat.key]?.length || 0 }}</span>
        </div>
        <div class="cat-desc">{{ cat.desc }}</div>
        <div
          v-for="l in grouped[cat.key]"
          :key="l.id"
          class="lesson-link"
          :class="{ active: activeId === l.id }"
          @click="selectLesson(l)"
        >
          {{ l.title }}
        </div>
      </div>
    </aside>

    <main v-if="active" class="lesson-main">
      <h2>{{ active.title }}</h2>
      <p class="summary">{{ active.summary }}</p>

      <div v-if="active.formalExample || active.informalExample" class="contrast-grid">
        <div class="c-box formal">
          <div class="c-head">🎓 正式书面 / 敬体</div>
          <div class="c-text">{{ active.formalExample }}</div>
        </div>
        <div class="c-box informal">
          <div class="c-head">💬 非正式口语 / 普通体</div>
          <div class="c-text">{{ active.informalExample }}</div>
        </div>
      </div>

      <el-alert
        v-if="active.pitfall"
        type="warning"
        :closable="false"
        class="pitfall"
        title="🇨🇳 中国学习者避坑"
        :description="active.pitfall"
      />

      <MdPreview :model-value="active.content" class="lesson-md" />
    </main>
    <el-empty v-else-if="!loading" description="暂无课程内容" class="lesson-main" />
  </div>
</template>

<style scoped>
.lessons-page {
  display: grid;
  grid-template-columns: 250px minmax(0, 1fr);
  gap: 16px;
  align-items: start;
}

.cat-nav {
  background: #fff;
  border: 1px solid #ebeef5;
  border-radius: 10px;
  padding: 12px;
  position: sticky;
  top: 12px;
}

.cat-group + .cat-group {
  margin-top: 14px;
  padding-top: 10px;
  border-top: 1px solid #f1f5f9;
}

.cat-title {
  display: flex;
  justify-content: space-between;
  font-weight: 700;
  color: #1e293b;
  font-size: 14px;
}

.cnt {
  background: #f1f5f9;
  color: #64748b;
  font-size: 12px;
  padding: 0 7px;
  border-radius: 10px;
}

.cat-desc {
  font-size: 12px;
  color: #94a3b8;
  margin: 3px 0 8px;
}

.lesson-link {
  padding: 7px 10px;
  border-radius: 6px;
  font-size: 13px;
  color: #475569;
  cursor: pointer;
  line-height: 1.4;
}

.lesson-link:hover {
  background: #f8fafc;
}

.lesson-link.active {
  background: #eff6ff;
  color: #1d4ed8;
  font-weight: 600;
}

.lesson-main {
  background: #fff;
  border: 1px solid #ebeef5;
  border-radius: 10px;
  padding: 22px 28px;
  min-height: 400px;
}

.lesson-main h2 {
  margin: 0 0 6px;
  color: #0f172a;
}

.summary {
  color: #64748b;
  margin: 0 0 16px;
  font-size: 14px;
}

.contrast-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 12px;
  margin-bottom: 14px;
}

.c-box {
  border-radius: 8px;
  padding: 12px 14px;
}

.c-box.formal {
  background: #eff6ff;
  border: 1px solid #bfdbfe;
}

.c-box.informal {
  background: #fff7ed;
  border: 1px solid #fed7aa;
}

.c-head {
  font-size: 13px;
  font-weight: 700;
  margin-bottom: 6px;
}

.formal .c-head { color: #1d4ed8; }
.informal .c-head { color: #c2410c; }

.c-text {
  font-size: 14px;
  line-height: 1.6;
  color: #1e293b;
}

.pitfall {
  margin-bottom: 16px;
}

.lesson-md {
  font-size: 14px;
}

.lesson-md :deep(table) {
  font-size: 13px;
}

@media (max-width: 900px) {
  .lessons-page {
    grid-template-columns: 1fr;
  }
  .cat-nav {
    position: static;
  }
  .contrast-grid {
    grid-template-columns: 1fr;
  }
}
</style>
