<script setup>
// 三语词卡编辑页 —— 编辑每张卡的字段与 SVG 插画源码，右侧实时预览
import { ref, reactive, computed, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  listVocabCards,
  createVocabCard,
  updateVocabCard,
  deleteVocabCard
} from '@/api/vocabCards'
import { buildCardSvg, downloadCardPng, THEME_NAMES, THEME_COLORS } from '@/utils/vocabCard'

const rows = ref([])
const total = ref(0)
const page = ref(1)
const pageSize = ref(20)
const keyword = ref('')
const theme = ref('')
const loading = ref(false)
const saving = ref(false)
const currentId = ref(null) // null = 新增模式
const savedSnapshot = ref('')

const emptyForm = () => ({
  num: (rows.value.at(-1)?.num || 0) + 1,
  slug: '',
  en: '',
  ja: '',
  romaji: '',
  zh: '',
  theme: 'animal',
  bg1: THEME_COLORS.animal[0],
  bg2: THEME_COLORS.animal[1],
  svg: '<ellipse cx="200" cy="252" rx="90" ry="10" fill="#0f172a" opacity=".08"/>\n<circle cx="200" cy="145" r="80" fill="#f59e0b"/>\n<circle cx="175" cy="130" r="8" fill="#1e293b"/>\n<circle cx="225" cy="130" r="8" fill="#1e293b"/>\n<path d="M175 160 Q200 185 225 160" fill="none" stroke="#1e293b" stroke-width="6" stroke-linecap="round"/>'
})

const form = reactive(emptyForm())
const previewSvg = computed(() => buildCardSvg(form))

const dirty = computed(() => {
  if (currentId.value === null && !form.en && !form.zh && !form.slug) return false
  return JSON.stringify(form) !== savedSnapshot.value
})

function pick(row) {
  Object.assign(form, {
    num: row.num,
    slug: row.slug,
    en: row.en,
    ja: row.ja,
    romaji: row.romaji || '',
    zh: row.zh,
    theme: row.theme || 'animal',
    bg1: row.bg1 || '#f8fafc',
    bg2: row.bg2 || '#e2e8f0',
    svg: row.svg || ''
  })
  savedSnapshot.value = JSON.stringify(form)
}

async function load(keepSelection = false) {
  loading.value = true
  try {
    const res = await listVocabCards({
      page: page.value,
      pageSize: pageSize.value,
      keyword: keyword.value.trim() || undefined,
      theme: theme.value || undefined
    })
    rows.value = res.data.list || []
    total.value = res.data.total || 0
    if (!keepSelection && rows.value.length && currentId.value === null) {
      selectRow(rows.value[0], true)
    }
  } catch (e) {
    ElMessage.error(e.message || '加载失败')
  } finally {
    loading.value = false
  }
}

async function selectRow(row, force = false) {
  if (!force && dirty.value) {
    try {
      await ElMessageBox.confirm('当前词卡有未保存修改，切换后将丢失，继续吗？', '未保存', {
        type: 'warning',
        confirmButtonText: '放弃修改',
        cancelButtonText: '再想想'
      })
    } catch {
      return
    }
  }
  currentId.value = row.id
  pick(row)
}

async function newCard() {
  if (dirty.value) {
    try {
      await ElMessageBox.confirm('当前有未保存修改，新建后将丢失，继续吗？', '未保存', { type: 'warning' })
    } catch {
      return
    }
  }
  currentId.value = null
  Object.assign(form, emptyForm())
  savedSnapshot.value = JSON.stringify(form)
}

function onThemeChange(t) {
  const colors = THEME_COLORS[t]
  if (colors) {
    form.bg1 = colors[0]
    form.bg2 = colors[1]
  }
}

function search() {
  page.value = 1
  currentId.value = null
  load()
}

async function save() {
  if (!form.en.trim() || !form.ja.trim() || !form.zh.trim() || !form.slug.trim()) {
    ElMessage.warning('请填写标识、英语、日语和中文')
    return
  }
  saving.value = true
  try {
    const payload = { ...form, slug: form.slug.trim() }
    if (currentId.value === null) {
      const res = await createVocabCard(payload)
      currentId.value = res.data.id
      ElMessage.success('已创建词卡')
    } else {
      await updateVocabCard(currentId.value, payload)
      ElMessage.success('已保存修改')
    }
    savedSnapshot.value = JSON.stringify(form)
    await load(true)
  } catch (e) {
    ElMessage.error(e.message || '保存失败')
  } finally {
    saving.value = false
  }
}

async function removeCurrent() {
  if (currentId.value === null) return
  try {
    await ElMessageBox.confirm(`确定删除「${form.en} / ${form.zh}」这张词卡吗？数据库中不可恢复！`, '删除确认', {
      type: 'error',
      confirmButtonText: '永久删除'
    })
  } catch {
    return
  }
  try {
    await deleteVocabCard(currentId.value)
    ElMessage.success('已删除')
    currentId.value = null
    savedSnapshot.value = ''
    await load()
  } catch (e) {
    ElMessage.error(e.message || '删除失败')
  }
}

async function exportPng() {
  try {
    await downloadCardPng(form)
  } catch (e) {
    ElMessage.error(e.message)
  }
}

onMounted(load)
</script>

<template>
  <div class="vocab-manage">
    <!-- 左：词卡列表 -->
    <aside class="side">
      <div class="side-head">
        <el-input v-model="keyword" placeholder="搜索词卡" size="small" clearable @keyup.enter="search" @clear="search">
          <template #append><el-button size="small" :icon="'Search'" @click="search" /></template>
        </el-input>
        <div class="side-tools">
          <el-select v-model="theme" placeholder="全部分类" size="small" clearable @change="search">
            <el-option v-for="(name, key) in THEME_NAMES" :key="key" :label="name" :value="key" />
          </el-select>
          <el-button v-perm="'vocab:create'" size="small" type="primary" :icon="'Plus'" @click="newCard">新建</el-button>
        </div>
      </div>
      <div v-loading="loading" class="side-list">
        <div
          v-for="row in rows"
          :key="row.id"
          class="side-item"
          :class="{ active: currentId === row.id }"
          @click="selectRow(row)"
        >
          <span class="num">{{ String(row.num).padStart(3, '0') }}</span>
          <div class="info">
            <div class="en">{{ row.en }}</div>
            <div class="zh">{{ row.ja }} · {{ row.zh }}</div>
          </div>
        </div>
      </div>
      <el-pagination
        v-model:current-page="page"
        size="small"
        layout="prev, next"
        :page-size="pageSize"
        :total="total"
        @current-change="load()"
      />
    </aside>

    <!-- 中：字段 + SVG 源码 -->
    <section class="form-pane">
      <div class="pane-title">
        {{ currentId === null ? '新建词卡' : `编辑 #${currentId}` }}
        <span v-if="dirty" class="dirty">● 未保存</span>
      </div>
      <el-form label-position="top" size="default">
        <div class="row-2">
          <el-form-item label="编号">
            <el-input-number v-model="form.num" :min="1" :max="9999" controls-position="right" />
          </el-form-item>
          <el-form-item label="标识 slug">
            <el-input v-model="form.slug" placeholder="如 cat" />
          </el-form-item>
        </div>
        <div class="row-2">
          <el-form-item label="英语">
            <el-input v-model="form.en" placeholder="cat" />
          </el-form-item>
          <el-form-item label="中文">
            <el-input v-model="form.zh" placeholder="猫" />
          </el-form-item>
        </div>
        <div class="row-2">
          <el-form-item label="日语（假名/汉字）">
            <el-input v-model="form.ja" placeholder="ねこ" />
          </el-form-item>
          <el-form-item label="罗马音">
            <el-input v-model="form.romaji" placeholder="neko" />
          </el-form-item>
        </div>
        <el-form-item label="分类（切换自动填充默认渐变底色）">
          <el-select v-model="form.theme" class="full" @change="onThemeChange">
            <el-option v-for="(name, key) in THEME_NAMES" :key="key" :label="name" :value="key" />
          </el-select>
        </el-form-item>
        <el-form-item label="背景渐变色">
          <div class="colors">
            <el-color-picker v-model="form.bg1" />
            <span class="hex">{{ form.bg1 }}</span>
            <span>→</span>
            <el-color-picker v-model="form.bg2" />
            <span class="hex">{{ form.bg2 }}</span>
          </div>
        </el-form-item>
        <el-form-item>
          <template #label>
            <div class="svg-label">
              <span>SVG 插画源码（viewBox 0 0 400 300 内层片段）</span>
              <el-button link type="primary" size="small" @click="form.svg = emptyForm().svg">填入笑脸示例</el-button>
            </div>
          </template>
          <el-input
            v-model="form.svg"
            type="textarea"
            :rows="13"
            spellcheck="false"
            class="svg-editor"
            placeholder="<circle cx=&quot;200&quot; cy=&quot;150&quot; r=&quot;80&quot; fill=&quot;#ef4444&quot;/>"
          />
        </el-form-item>
      </el-form>
    </section>

    <!-- 右：实时预览 + 操作 -->
    <section class="preview-pane">
      <div class="pane-title">实时预览（1600×1200 等比）</div>
      <!-- eslint-disable-next-line vue/no-v-html -->
      <div class="live-preview" v-html="previewSvg" />
      <div class="tips">
        可用图形：<code>path / circle / ellipse / rect / line / polyline / polygon / g</code><br />
        主体居中于 (200,150)，范围建议 x 30~370、y 20~260；脚本与事件属性会自动过滤。
      </div>
      <div class="actions">
        <el-button :icon="'Download'" @click="exportPng">导出 PNG</el-button>
        <el-button
          v-if="currentId !== null"
          v-perm="'vocab:delete'"
          type="danger"
          plain
          :icon="'Delete'"
          @click="removeCurrent"
        >删除</el-button>
        <el-button
          v-perm="currentId === null ? 'vocab:create' : 'vocab:update'"
          type="primary"
          :icon="'Check'"
          :loading="saving"
          :disabled="!dirty"
          @click="save"
        >保存到数据库</el-button>
      </div>
    </section>
  </div>
</template>

<style scoped>
.vocab-manage {
  display: grid;
  grid-template-columns: 250px 350px minmax(0, 1fr);
  gap: 14px;
  align-items: start;
}

.side,
.form-pane,
.preview-pane {
  background: #fff;
  border: 1px solid #ebeef5;
  border-radius: 8px;
  padding: 12px;
}

.side-head {
  display: flex;
  flex-direction: column;
  gap: 8px;
  margin-bottom: 8px;
}

.side-tools {
  display: flex;
  gap: 6px;
}

.side-tools .el-select {
  flex: 1;
  min-width: 0;
}

.side-list {
  height: calc(100vh - 310px);
  min-height: 260px;
  overflow-y: auto;
  margin-bottom: 8px;
}

.side-item {
  display: flex;
  gap: 8px;
  align-items: center;
  padding: 7px 8px;
  border-radius: 6px;
  cursor: pointer;
}

.side-item:hover {
  background: #f5f7fa;
}

.side-item.active {
  background: #ecf5ff;
}

.num {
  font-family: monospace;
  font-size: 12px;
  color: #94a3b8;
}

.info {
  min-width: 0;
}

.en {
  font-size: 13px;
  font-weight: 600;
  color: #303133;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.zh {
  font-size: 12px;
  color: #909399;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}

.pane-title {
  font-weight: 700;
  font-size: 14px;
  color: #303133;
  margin-bottom: 12px;
  display: flex;
  align-items: center;
  gap: 10px;
}

.dirty {
  color: #e6a23c;
  font-size: 12px;
  font-weight: 400;
}

.row-2 {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 10px;
}

.full {
  width: 100%;
}

.colors {
  display: flex;
  align-items: center;
  gap: 8px;
}

.hex {
  font-family: monospace;
  font-size: 12px;
  color: #64748b;
}

.svg-label {
  display: flex;
  justify-content: space-between;
  align-items: center;
  width: 100%;
}

.svg-editor :deep(textarea) {
  font-family: 'SF Mono', Menlo, Consolas, monospace;
  font-size: 12px;
  line-height: 1.6;
}

.preview-pane {
  position: sticky;
  top: 12px;
}

.live-preview {
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 4px 16px rgba(15, 23, 42, 0.06);
}

.live-preview :deep(svg) {
  width: 100%;
  height: auto;
  display: block;
}

.tips {
  margin-top: 12px;
  font-size: 12px;
  color: #909399;
  line-height: 1.8;
}

.actions {
  display: flex;
  justify-content: flex-end;
  gap: 8px;
  margin-top: 14px;
  flex-wrap: wrap;
}

@media (max-width: 1200px) {
  .vocab-manage {
    grid-template-columns: 220px 1fr;
  }
  .preview-pane {
    grid-column: 1 / -1;
    position: static;
    max-width: 760px;
  }
}

@media (max-width: 768px) {
  .vocab-manage {
    grid-template-columns: 1fr;
  }
  .side-list {
    height: 220px;
  }
}
</style>
