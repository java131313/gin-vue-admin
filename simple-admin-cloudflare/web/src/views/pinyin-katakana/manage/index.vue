<script setup>
// 唐诗内容管理 —— 增删改 + 原文自动标注拼音/片假名草稿 + 逐行校对
import { ref, reactive, computed, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { listTangPoems, createTangPoem, updateTangPoem, deleteTangPoem } from '@/api/tangPoems'
import { annotateChineseText, pinyinLineToKatakana, buildCharsFromPinyin } from '@/utils/pinyinKatakana'

const GRADES = ['一年级上册', '一年级下册', '二年级上册', '二年级下册', '三年级上册', '三年级下册', '四年级上册', '四年级下册', '五年级上册', '五年级下册', '六年级上册', '六年级下册', '课外拓展']

const list = ref([])
const loading = ref(false)
const saving = ref(false)
const keyword = ref('')
const filterGrade = ref('')
const drawerVisible = ref(false)
const editingId = ref(null)

const form = reactive({
  num: 0, title: '', author: '', dynasty: '唐', grade: '一年级上册',
  content: '', pinyin: '', katakana: '', note: '', ja_note: '', tip: '', sort: 0
})

const filteredList = computed(() => {
  const kw = keyword.value.trim().toLowerCase()
  return list.value.filter((p) => {
    if (filterGrade.value && p.grade !== filterGrade.value) return false
    if (!kw) return true
    return [p.title, p.author, p.content].some((s) => String(s || '').toLowerCase().includes(kw))
  })
})

const contentLines = computed(() => String(form.content || '').split('\n').filter((l) => l.trim()))
const pinyinLines = computed(() => String(form.pinyin || '').split('\n'))

async function load() {
  loading.value = true
  try {
    const res = await listTangPoems()
    list.value = res.data || []
  } catch (e) {
    ElMessage.error(e.message || '加载失败')
  } finally {
    loading.value = false
  }
}

function resetForm() {
  Object.assign(form, {
    num: (list.value.length ? Math.max(...list.value.map((x) => x.num || 0)) + 1 : 1),
    title: '', author: '', dynasty: '唐', grade: '一年级上册',
    content: '', pinyin: '', katakana: '', note: '', ja_note: '', tip: '', sort: 0
  })
}

function openCreate() {
  editingId.value = null
  resetForm()
  drawerVisible.value = true
}

function openEdit(row) {
  editingId.value = row.id
  Object.assign(form, {
    num: row.num, title: row.title, author: row.author, dynasty: row.dynasty || '唐',
    grade: row.grade, content: row.content, pinyin: row.pinyin || '', katakana: row.katakana || '',
    note: row.note || '', ja_note: row.ja_note || '', tip: row.tip || '', sort: row.sort || 0
  })
  drawerVisible.value = true
}

// 自动标注草稿：逐行识别汉字生成带调拼音（多音字需人工校对）
function autoAnnotate() {
  const lines = contentLines.value
  if (!lines.length) return ElMessage.warning('请先填写原文')
  const pys = []
  const kks = []
  for (const line of lines) {
    const chars = annotateChineseText(line, { toneLong: true })
    const tokens = chars.filter((c) => !c.punct).map((c) => c.p || '')
    pys.push(tokens.join(' '))
    kks.push(tokens.map((p) => pinyinLineToKatakana(p)).join(' '))
  }
  form.pinyin = pys.join('\n')
  form.katakana = kks.join('\n')
  ElMessage.success('已生成拼音与片假名草稿，请逐行核对多音字')
}

function onPinyinLineChange() {
  const lines = String(form.pinyin || '').split('\n')
  form.katakana = lines.map((l) => pinyinLineToKatakana(l)).join('\n')
}

function buildPayload() {
  const lines = contentLines.value
  const pyLines = String(form.pinyin || '').split('\n')
  const kkLines = String(form.katakana || '').split('\n')
  const allChars = []
  lines.forEach((line, idx) => {
    const tokens = (pyLines[idx] || '').trim().split(/\s+/).filter(Boolean)
    const built = buildCharsFromPinyin(line, tokens, { toneLong: true })
    // 若用户手动改过片假名，优先保留手动版本
    const manualK = (kkLines[idx] || '').trim().split(/\s+/).filter(Boolean)
    let ki = 0
    for (const c of built) {
      if (!c.punct && manualK[ki]) { c.k = manualK[ki]; ki++ }
      allChars.push(c)
    }
  })
  return {
    ...form,
    content: lines.join('\n'),
    pinyin: lines.map((_, i) => (pyLines[i] || '').trim()).join('\n'),
    katakana: lines.map((_, i) => (kkLines[i] || '').trim()).join('\n'),
    chars: JSON.stringify(allChars)
  }
}

async function save() {
  if (!form.title.trim() || !form.author.trim() || !contentLines.value.length) {
    return ElMessage.warning('请填写诗题、作者和原文')
  }
  saving.value = true
  try {
    const payload = buildPayload()
    if (editingId.value) {
      await updateTangPoem(editingId.value, payload)
      ElMessage.success('更新成功')
    } else {
      await createTangPoem(payload)
      ElMessage.success('新增成功')
    }
    drawerVisible.value = false
    await load()
  } catch (e) {
    ElMessage.error(e.message || '保存失败')
  } finally {
    saving.value = false
  }
}

async function remove(row) {
  try {
    await ElMessageBox.confirm(`确定删除《${row.title}》吗？`, '删除确认', { type: 'warning' })
    await deleteTangPoem(row.id)
    ElMessage.success('已删除')
    await load()
  } catch { /* 取消删除 */ }
}

onMounted(load)
</script>

<template>
  <div class="manage-page">
    <div class="manage-card">
      <div class="manage-head">
        <div class="filters">
          <el-input v-model="keyword" placeholder="搜索诗题 / 作者 / 原文" clearable style="width: 240px" />
          <el-select v-model="filterGrade" placeholder="全部年级" clearable style="width: 160px">
            <el-option v-for="g in GRADES" :key="g" :label="g" :value="g" />
          </el-select>
        </div>
        <el-button v-perm="'pinyin-katakana:create'" type="primary" @click="openCreate">+ 新增唐诗</el-button>
      </div>

      <el-table v-loading="loading" :data="filteredList" stripe style="width: 100%">
        <el-table-column prop="num" label="序号" width="70" />
        <el-table-column prop="title" label="诗题" min-width="150" />
        <el-table-column label="作者" width="130">
          <template #default="{ row }">{{ row.dynasty }} · {{ row.author }}</template>
        </el-table-column>
        <el-table-column prop="grade" label="年级" width="120" />
        <el-table-column label="首句" min-width="200">
          <template #default="{ row }">{{ String(row.content).split('\n')[0] }}</template>
        </el-table-column>
        <el-table-column label="操作" width="150" fixed="right">
          <template #default="{ row }">
            <el-button v-perm="'pinyin-katakana:update'" link type="primary" @click="openEdit(row)">编辑</el-button>
            <el-button v-perm="'pinyin-katakana:delete'" link type="danger" @click="remove(row)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>
    </div>

    <el-drawer
      v-model="drawerVisible"
      :title="editingId ? `编辑《${form.title}》` : '新增唐诗'"
      size="680px"
      destroy-on-close
    >
      <el-form label-position="top" class="poem-form">
        <div class="grid-3">
          <el-form-item label="诗题" required><el-input v-model="form.title" /></el-form-item>
          <el-form-item label="作者" required><el-input v-model="form.author" /></el-form-item>
          <el-form-item label="朝代"><el-input v-model="form.dynasty" /></el-form-item>
        </div>
        <div class="grid-3">
          <el-form-item label="适用年级">
            <el-select v-model="form.grade" style="width: 100%">
              <el-option v-for="g in GRADES" :key="g" :label="g" :value="g" />
            </el-select>
          </el-form-item>
          <el-form-item label="序号"><el-input-number v-model="form.num" :min="0" style="width: 100%" /></el-form-item>
          <el-form-item label="排序"><el-input-number v-model="form.sort" style="width: 100%" /></el-form-item>
        </div>

        <el-form-item label="原文（每行一句，不带标点或带标点均可）" required>
          <el-input v-model="form.content" type="textarea" :rows="5" placeholder="床前明月光，疑是地上霜。&#10;举头望明月，低头思故乡。" />
        </el-form-item>

        <div class="auto-bar">
          <el-button type="primary" plain size="small" @click="autoAnnotate">✨ 自动标注拼音与片假名草稿</el-button>
          <span class="hint">生成后请在下方逐行核对多音字（如 斜/还/长/教/见 等）</span>
        </div>

        <el-form-item label="逐行拼音（空格分隔，修改后自动更新片假名）">
          <div class="line-editors">
            <div v-for="(line, idx) in contentLines" :key="idx" class="line-editor">
              <div class="src-line">{{ idx + 1 }}. {{ line }}</div>
              <el-input
                :model-value="pinyinLines[idx] || ''"
                size="small"
                placeholder="chuáng qián míng yuè guāng"
                @update:model-value="(v) => { const arr = String(form.pinyin || '').split('\n'); arr[idx] = v; form.pinyin = arr.join('\n'); onPinyinLineChange() }"
              />
              <div class="kana-preview">{{ (form.katakana || '').split('\n')[idx] || '—' }}</div>
            </div>
          </div>
        </el-form-item>

        <el-form-item label="片假名（可手动微调，每行一句）">
          <el-input v-model="form.katakana" type="textarea" :rows="4" />
        </el-form-item>

        <el-form-item label="中文白话译文">
          <el-input v-model="form.note" type="textarea" :rows="3" />
        </el-form-item>
        <el-form-item label="日语译文（日本語訳）">
          <el-input v-model="form.ja_note" type="textarea" :rows="3" />
        </el-form-item>
        <el-form-item label="赏析与易错读音提示">
          <el-input v-model="form.tip" type="textarea" :rows="2" />
        </el-form-item>
      </el-form>

      <template #footer>
        <el-button @click="drawerVisible = false">取消</el-button>
        <el-button type="primary" :loading="saving" @click="save">保存</el-button>
      </template>
    </el-drawer>
  </div>
</template>

<style scoped>
.manage-card {
  background: #fff;
  border: 1px solid #ebeef5;
  border-radius: 10px;
  padding: 18px 20px;
}

.manage-head {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 16px;
  gap: 12px;
}

.filters { display: flex; gap: 10px; }

.grid-3 {
  display: grid;
  grid-template-columns: 1fr 1fr 1fr;
  gap: 12px;
}

.auto-bar {
  display: flex;
  align-items: center;
  gap: 10px;
  margin: -4px 0 12px;
}

.hint { font-size: 12px; color: #94a3b8; }

.line-editors {
  display: flex;
  flex-direction: column;
  gap: 10px;
  width: 100%;
  padding: 10px;
  background: #f8fafc;
  border-radius: 8px;
}

.src-line { font-size: 14px; color: #0f172a; margin-bottom: 4px; font-weight: 600; }
.kana-preview { font-size: 13px; color: #9a3412; margin-top: 4px; font-weight: 600; }
</style>
