<script setup>
// 三语词卡学习页 —— 从数据库读取词卡（含 SVG），前端实时合成卡片
import { ref, computed, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import { listVocabCards } from '@/api/vocabCards'
import { buildCardSvg, downloadCardPng, THEME_NAMES } from '@/utils/vocabCard'

const rows = ref([])
const total = ref(0)
const page = ref(1)
const pageSize = ref(24)
const keyword = ref('')
const theme = ref('')
const loading = ref(false)

// 放大预览
const previewIdx = ref(-1)
const previewCard = computed(() => (previewIdx.value >= 0 ? rows.value[previewIdx.value] : null))

async function load() {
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
  } catch (e) {
    ElMessage.error(e.message || '加载失败')
  } finally {
    loading.value = false
  }
}

function search() {
  page.value = 1
  load()
}

function openPreview(i) {
  previewIdx.value = i
}

function step(delta) {
  const next = previewIdx.value + delta
  if (next >= 0 && next < rows.value.length) previewIdx.value = next
}

async function onDownload(card) {
  try {
    await downloadCardPng(card)
  } catch (e) {
    ElMessage.error(e.message)
  }
}

onMounted(load)
</script>

<template>
  <div class="vocab-study">
    <div class="toolbar">
      <el-input
        v-model="keyword"
        placeholder="搜索英语 / 日语 / 罗马音 / 中文"
        clearable
        class="search"
        @keyup.enter="search"
        @clear="search"
      >
        <template #append>
          <el-button :icon="'Search'" @click="search" />
        </template>
      </el-input>
      <el-select v-model="theme" placeholder="全部分类" clearable class="theme-select" @change="search">
        <el-option v-for="(name, key) in THEME_NAMES" :key="key" :label="name" :value="key" />
      </el-select>
      <span class="total">共 {{ total }} 张词卡</span>
    </div>

    <div v-loading="loading" class="grid-wrap">
      <div v-if="rows.length" class="card-grid">
        <div v-for="(item, i) in rows" :key="item.id" class="card-item" @click="openPreview(i)">
          <!-- eslint-disable-next-line vue/no-v-html -->
          <div class="svg-holder" v-html="buildCardSvg(item)" />
          <div class="card-foot">
            <span class="slug">{{ item.en }}</span>
            <el-button link size="small" :icon="'Download'" title="导出 PNG" @click.stop="onDownload(item)" />
          </div>
        </div>
      </div>
      <el-empty v-else-if="!loading" description="没有符合条件的词卡" />

      <div v-if="total > pageSize" class="pager">
        <el-pagination
          v-model:current-page="page"
          :page-size="pageSize"
          :total="total"
          layout="prev, pager, next, jumper"
          background
          @current-change="load"
        />
      </div>
    </div>

    <!-- 放大学习 -->
    <el-dialog
      :model-value="!!previewCard"
      width="860px"
      destroy-on-close
      class="preview-dialog"
      @update:model-value="previewIdx = -1"
    >
      <div v-if="previewCard" class="preview-body">
        <!-- eslint-disable-next-line vue/no-v-html -->
        <div class="preview-svg" v-html="buildCardSvg(previewCard)" />
        <div class="preview-actions">
          <el-button :disabled="previewIdx <= 0" @click="step(-1)">← 上一张</el-button>
          <span class="preview-text">
            <b>{{ previewCard.en }}</b> · {{ previewCard.ja }}（{{ previewCard.romaji }}）· {{ previewCard.zh }}
          </span>
          <el-button @click="onDownload(previewCard)">导出 PNG</el-button>
          <el-button :disabled="previewIdx >= rows.length - 1" @click="step(1)">下一张 →</el-button>
        </div>
      </div>
    </el-dialog>
  </div>
</template>

<style scoped>
.vocab-study {
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.toolbar {
  display: flex;
  gap: 10px;
  align-items: center;
  flex-wrap: wrap;
  background: #fff;
  padding: 12px 16px;
  border-radius: 8px;
  border: 1px solid #ebeef5;
}

.search {
  width: 300px;
}

.theme-select {
  width: 150px;
}

.total {
  margin-left: auto;
  color: #909399;
  font-size: 13px;
}

.grid-wrap {
  min-height: 300px;
}

.card-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(270px, 1fr));
  gap: 16px;
}

.card-item {
  background: #fff;
  border-radius: 10px;
  overflow: hidden;
  border: 1px solid #ebeef5;
  cursor: zoom-in;
  transition: transform 0.15s, box-shadow 0.15s;
}

.card-item:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 18px rgba(15, 23, 42, 0.08);
}

.svg-holder :deep(svg) {
  width: 100%;
  height: auto;
  display: block;
}

.card-foot {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 4px 12px;
  border-top: 1px solid #f5f7fa;
}

.slug {
  font-size: 12px;
  color: #909399;
  font-family: monospace;
}

.pager {
  display: flex;
  justify-content: center;
  margin-top: 18px;
}

.preview-svg :deep(svg) {
  width: 100%;
  height: auto;
  display: block;
  border-radius: 12px;
}

.preview-actions {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-top: 14px;
  flex-wrap: wrap;
}

.preview-text {
  flex: 1;
  text-align: center;
  color: #475569;
  font-size: 14px;
}

@media (max-width: 768px) {
  .search {
    width: 100%;
  }
  .card-grid {
    grid-template-columns: 1fr;
  }
}
</style>
