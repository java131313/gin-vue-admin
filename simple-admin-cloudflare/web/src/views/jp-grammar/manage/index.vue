<script setup>
// 日语词法内容管理 —— 课程 / 拆解例句 / 语域练习 三个内容库的增删改查
import { ref, reactive, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { MdEditor } from 'md-editor-v3'
import {
  listJpGrammarLessons, createJpGrammarLesson, updateJpGrammarLesson, deleteJpGrammarLesson,
  listJpGrammarSentences, createJpGrammarSentence, updateJpGrammarSentence, deleteJpGrammarSentence,
  listJpGrammarQuizzes, createJpGrammarQuiz, updateJpGrammarQuiz, deleteJpGrammarQuiz
} from '@/api/jpGrammar'
import { analyzeSentence, POS_META } from '@/utils/jpGrammarAnalyzer'

const tab = ref('sentences')
const loading = ref(false)
const saving = ref(false)
const rows = ref([])
const drawer = ref(false)
const editId = ref(null)
const form = reactive({})

const POS_OPTIONS = ['noun', 'pron', 'verb', 'i_adj', 'na_adj', 'adv', 'aux', 'part', 'conj', 'num', 'interj', 'punct']
const LESSON_CATS = [
  { label: '文字与表记', value: 'writing' },
  { label: '词类与助词', value: 'pos' },
  { label: '用言活用', value: 'conjugation' },
  { label: '句子结构', value: 'syntax' },
  { label: '语体与敬语', value: 'register' }
]

async function load() {
  loading.value = true
  try {
    const api = tab.value === 'lessons' ? listJpGrammarLessons : tab.value === 'sentences' ? listJpGrammarSentences : listJpGrammarQuizzes
    const res = await api()
    rows.value = res.data || []
  } catch (e) {
    ElMessage.error(e.message)
  } finally {
    loading.value = false
  }
}

function blank() {
  if (tab.value === 'lessons') {
    return { category: 'pos', title: '', summary: '', content: '', formalExample: '', informalExample: '', pitfall: '', sort: 0 }
  }
  if (tab.value === 'sentences') {
    return { sentence: '', reading: '', translation: '', register: 'formal', tokens: '[]', explanation: '', altSentence: '', altNote: '', sort: 0 }
  }
  return { category: 'register', scene: '', question: '', optionsText: ['', '', '', ''], answer: 0, explanation: '', sort: 0 }
}

function openCreate() {
  editId.value = null
  Object.keys(form).forEach((k) => delete form[k])
  Object.assign(form, blank())
  drawer.value = true
}

function openEdit(row) {
  editId.value = row.id
  Object.keys(form).forEach((k) => delete form[k])
  Object.assign(form, row)
  if (tab.value === 'quizzes') {
    try { form.optionsText = JSON.parse(row.options) } catch { form.optionsText = ['', '', '', ''] }
  }
  drawer.value = true
}

// 例句：用本地分析器一键生成逐词标注草稿，再人工微调
function autoTokenize() {
  if (!form.sentence?.trim()) {
    ElMessage.warning('请先输入日文原句')
    return
  }
  const res = analyzeSentence(form.sentence)
  form.tokens = JSON.stringify(res.tokens.map((t) => ({
    t: t.t,
    reading: t.reading || '',
    pos: t.pos === 'unknown' ? 'noun' : t.pos,
    base: t.base || t.t,
    role: t.role.replace('(推测)', ''),
    note: t.note
  })), null, 2)
  if (!form.reading && res.tokens.some((t) => t.reading)) {
    form.reading = res.tokens.map((t) => t.reading || t.t).join(' ')
  }
  ElMessage.success('已生成标注草稿，请逐词核对修正（特别是汉字读音与未登录词）')
}

const parsedTokens = () => {
  try { return JSON.parse(form.tokens || '[]') } catch { return null }
}

function updateToken(i, key, val) {
  const arr = parsedTokens()
  if (!arr) return
  arr[i][key] = val
  form.tokens = JSON.stringify(arr, null, 2)
}

async function save() {
  saving.value = true
  try {
    let payload = { ...form }
    if (tab.value === 'lessons') {
      if (!payload.title?.trim()) throw new Error('请填写标题')
      await (editId.value ? updateJpGrammarLesson(editId.value, payload) : createJpGrammarLesson(payload))
    } else if (tab.value === 'sentences') {
      if (!payload.sentence?.trim()) throw new Error('请填写日文原句')
      if (!parsedTokens()) throw new Error('逐词标注 JSON 格式不正确')
      await (editId.value ? updateJpGrammarSentence(editId.value, payload) : createJpGrammarSentence(payload))
    } else {
      if (!payload.question?.trim()) throw new Error('请填写题干')
      payload.options = payload.optionsText.map((s) => String(s).trim())
      if (payload.options.some((s) => !s)) throw new Error('4 个选项都要填写')
      delete payload.optionsText
      await (editId.value ? updateJpGrammarQuiz(editId.value, payload) : createJpGrammarQuiz(payload))
    }
    ElMessage.success('已保存')
    drawer.value = false
    load()
  } catch (e) {
    ElMessage.error(e.message || '保存失败')
  } finally {
    saving.value = false
  }
}

async function remove(row) {
  try {
    await ElMessageBox.confirm('确定删除这条内容吗？不可恢复！', '删除确认', { type: 'error', confirmButtonText: '删除' })
  } catch { return }
  try {
    const api = tab.value === 'lessons' ? deleteJpGrammarLesson : tab.value === 'sentences' ? deleteJpGrammarSentence : deleteJpGrammarQuiz
    await api(row.id)
    ElMessage.success('已删除')
    load()
  } catch (e) {
    ElMessage.error(e.message)
  }
}

onMounted(load)
</script>

<template>
  <div class="grammar-manage">
    <div class="head">
      <el-tabs v-model="tab" @tab-change="load">
        <el-tab-pane label="拆解例句" name="sentences" />
        <el-tab-pane label="词法课程" name="lessons" />
        <el-tab-pane label="语域练习" name="quizzes" />
      </el-tabs>
      <el-button v-perm="'jp-grammar:create'" type="primary" :icon="'Plus'" @click="openCreate">新增</el-button>
    </div>

    <el-table v-loading="loading" :data="rows" stripe>
      <el-table-column prop="id" label="ID" width="60" />
      <template v-if="tab === 'sentences'">
        <el-table-column label="语域" width="100">
          <template #default="{ row }">
            <el-tag size="small" :type="row.register === 'formal' ? 'primary' : row.register === 'informal' ? 'warning' : 'info'">
              {{ row.register === 'formal' ? '正式/敬体' : row.register === 'informal' ? '口语' : '通用' }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="sentence" label="日文原句" min-width="240" show-overflow-tooltip />
        <el-table-column prop="reading" label="读音" min-width="180" show-overflow-tooltip />
        <el-table-column prop="translation" label="中文翻译" min-width="160" show-overflow-tooltip />
      </template>
      <template v-else-if="tab === 'lessons'">
        <el-table-column prop="category" label="分类" width="100" />
        <el-table-column prop="title" label="标题" min-width="220" />
        <el-table-column prop="summary" label="摘要" min-width="220" show-overflow-tooltip />
      </template>
      <template v-else>
        <el-table-column prop="category" label="分类" width="100" />
        <el-table-column prop="scene" label="场景" min-width="180" show-overflow-tooltip />
        <el-table-column prop="question" label="题干" min-width="260" show-overflow-tooltip />
      </template>
      <el-table-column prop="sort" label="排序" width="70" />
      <el-table-column label="操作" width="140" fixed="right">
        <template #default="{ row }">
          <el-button v-perm="'jp-grammar:update'" link type="primary" @click="openEdit(row)">编辑</el-button>
          <el-button v-perm="'jp-grammar:delete'" link type="danger" @click="remove(row)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <!-- 编辑抽屉 -->
    <el-drawer v-model="drawer" :title="editId ? '编辑内容' : '新增内容'" size="680px" destroy-on-close>
      <el-form label-position="top">
        <!-- 课程表单 -->
        <template v-if="tab === 'lessons'">
          <el-form-item label="分类">
            <el-select v-model="form.category" class="full">
              <el-option v-for="c in LESSON_CATS" :key="c.value" :label="c.label" :value="c.value" />
            </el-select>
          </el-form-item>
          <el-form-item label="标题"><el-input v-model="form.title" /></el-form-item>
          <el-form-item label="摘要"><el-input v-model="form.summary" /></el-form-item>
          <el-form-item label="正式书面/敬体例句"><el-input v-model="form.formalExample" type="textarea" :rows="2" /></el-form-item>
          <el-form-item label="非正式口语例句"><el-input v-model="form.informalExample" type="textarea" :rows="2" /></el-form-item>
          <el-form-item label="中国学习者避坑"><el-input v-model="form.pitfall" type="textarea" :rows="2" /></el-form-item>
          <el-form-item label="Markdown 正文"><MdEditor v-model="form.content" :toolbars-exclude="['github', 'save']" style="height: 380px" /></el-form-item>
        </template>

        <!-- 例句表单 -->
        <template v-else-if="tab === 'sentences'">
          <el-form-item label="日文原句"><el-input v-model="form.sentence" type="textarea" :rows="2" /></el-form-item>
          <el-form-item label="整句假名读音"><el-input v-model="form.reading" placeholder="如：たなかさんは まいあさ コーヒーを のみます" /></el-form-item>
          <el-form-item label="中文翻译"><el-input v-model="form.translation" /></el-form-item>
          <el-form-item label="语域">
            <el-radio-group v-model="form.register">
              <el-radio-button value="formal">正式书面/敬体</el-radio-button>
              <el-radio-button value="informal">非正式口语</el-radio-button>
              <el-radio-button value="neutral">通用</el-radio-button>
            </el-radio-group>
          </el-form-item>
          <el-form-item>
            <template #label>
              <div class="tok-label">
                <span>逐词标注（点击词块可改读音、词性与说明）</span>
                <el-button size="small" @click="autoTokenize">⚡ 自动标注草稿</el-button>
              </div>
            </template>
            <div v-if="parsedTokens()" class="tok-editor">
              <div v-for="(tk, i) in parsedTokens()" :key="i" class="tk-row">
                <span class="tk-t">{{ tk.t }}</span>
                <el-input :model-value="tk.reading" size="small" placeholder="读音" class="tk-reading" @input="(v) => updateToken(i, 'reading', v)" />
                <el-select :model-value="tk.pos" size="small" class="tk-pos" @change="(v) => updateToken(i, 'pos', v)">
                  <el-option v-for="p in POS_OPTIONS" :key="p" :label="`${POS_META[p]?.label}(${p})`" :value="p" />
                </el-select>
                <el-input :model-value="tk.base" size="small" placeholder="原形" class="tk-role" @input="(v) => updateToken(i, 'base', v)" />
                <el-input :model-value="tk.role" size="small" placeholder="成分" class="tk-role" @input="(v) => updateToken(i, 'role', v)" />
                <el-input :model-value="tk.note" size="small" placeholder="词法说明" @input="(v) => updateToken(i, 'note', v)" />
              </div>
            </div>
            <el-input v-else v-model="form.tokens" type="textarea" :rows="5" placeholder="合法 JSON 数组" />
          </el-form-item>
          <el-form-item label="另一种语域的同义句"><el-input v-model="form.altSentence" type="textarea" :rows="2" /></el-form-item>
          <el-form-item label="改写差异说明"><el-input v-model="form.altNote" type="textarea" :rows="2" /></el-form-item>
          <el-form-item label="语法详解（Markdown）"><el-input v-model="form.explanation" type="textarea" :rows="5" /></el-form-item>
        </template>

        <!-- 练习表单 -->
        <template v-else>
          <el-form-item label="分类">
            <el-select v-model="form.category" class="full">
              <el-option label="文字·词类·活用" value="lexicon" /><el-option label="句型结构" value="syntax" /><el-option label="语域选择" value="register" />
            </el-select>
          </el-form-item>
          <el-form-item label="使用场景"><el-input v-model="form.scene" /></el-form-item>
          <el-form-item label="题干"><el-input v-model="form.question" type="textarea" :rows="2" /></el-form-item>
          <el-form-item v-for="(_, i) in 4" :key="i" :label="`选项 ${'ABCD'[i]}`">
            <div class="opt-row">
              <el-radio v-model="form.answer" :value="i">正确</el-radio>
              <el-input v-model="form.optionsText[i]" />
            </div>
          </el-form-item>
          <el-form-item label="解析"><el-input v-model="form.explanation" type="textarea" :rows="4" /></el-form-item>
        </template>

        <el-form-item label="排序号"><el-input-number v-model="form.sort" :min="0" /></el-form-item>
        <el-button type="primary" :loading="saving" @click="save">保存</el-button>
      </el-form>
    </el-drawer>
  </div>
</template>

<style scoped>
.grammar-manage {
  background: #fff;
  border: 1px solid #ebeef5;
  border-radius: 10px;
  padding: 12px 18px 18px;
}

.head {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.full {
  width: 100%;
}

.tok-label {
  display: flex;
  justify-content: space-between;
  width: 100%;
  align-items: center;
}

.tok-editor {
  width: 100%;
  max-height: 340px;
  overflow-y: auto;
  border: 1px solid #e2e8f0;
  border-radius: 6px;
  padding: 6px;
}

.tk-row {
  display: grid;
  grid-template-columns: 72px 84px 130px 72px 72px 1fr;
  gap: 6px;
  align-items: center;
  margin-bottom: 4px;
}

.tk-t {
  font-weight: 600;
  font-size: 13px;
  overflow: hidden;
  text-overflow: ellipsis;
}

.opt-row {
  display: flex;
  gap: 10px;
  align-items: center;
  width: 100%;
}
</style>
