<script setup>
// Python 在线编辑器 —— 编辑 Sealos 对象存储中的 .py 文件，浏览器内运行（Pyodide WebAssembly）
//
// 运行方案与 onlineide.pro 相同：Python 编译成 WASM 在浏览器执行，无需后端。
// 用 Web Worker 隔离执行，死循环 15 秒自动终止不卡页面；首次运行加载约 10MB 运行环境。
import { ref, onMounted, onBeforeUnmount } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  listPythonFiles,
  readPythonFile,
  savePythonFile,
  uploadPythonFile,
  isPythonFile,
  emptyPython
} from '@/api/pythoneditor'
import { getCourseContents } from '@/api/course'
import { deleteNote } from '@/api/notes'
import DirNav from '@/components/DirNav.vue'

const files = ref([])
const current = ref(null) // 当前打开的 key
const code = ref('') // 编辑器内容
const savedCode = ref('') // 上次保存的内容（脏检查）
const loading = ref(false)
const saving = ref(false)
const fileInputRef = ref(null)

// 运行相关
const running = ref(false)
const runOutput = ref('')
const runError = ref(false)
const envLoading = ref(false) // Pyodide 环境加载中

const dirty = () => current.value && code.value !== savedCode.value

// ---------- Pyodide 运行器（Web Worker 隔离 + 超时终止） ----------
const PYODIDE_CDN = 'https://cdn.jsdelivr.net/pyodide/v0.26.4/full/'
const WORKER_SRC = `
let ready = null
importScripts('${PYODIDE_CDN}pyodide.js')
self.onmessage = async (e) => {
  const { code } = e.data
  try {
    if (!ready) {
      self.postMessage({ type: 'loading' })
      ready = loadPyodide({ indexURL: '${PYODIDE_CDN}' })
    }
    const pyodide = await ready
    let out = ''
    pyodide.setStdout({ batched: (s) => { out += s + '\\n' } })
    pyodide.setStderr({ batched: (s) => { out += s + '\\n' } })
    await pyodide.runPythonAsync(code)
    self.postMessage({ type: 'done', ok: true, output: out })
  } catch (err) {
    self.postMessage({ type: 'done', ok: false, output: String(err) })
  }
}
`
let worker = null
let runTimer = null

function ensureWorker() {
  if (!worker) {
    worker = new Worker(URL.createObjectURL(new Blob([WORKER_SRC], { type: 'text/javascript' })))
  }
  return worker
}

function killWorker() {
  worker?.terminate()
  worker = null
  clearTimeout(runTimer)
}

async function run() {
  if (!code.value.trim() || running.value) return
  running.value = true
  runOutput.value = ''
  runError.value = false
  envLoading.value = false

  const w = ensureWorker()
  w.onmessage = (e) => {
    const msg = e.data
    if (msg.type === 'loading') {
      envLoading.value = true
      runOutput.value = '⏳ 首次运行需加载 Python 环境（约 10MB），请稍候…'
      return
    }
    if (msg.type === 'done') {
      clearTimeout(runTimer)
      envLoading.value = false
      running.value = false
      runOutput.value = msg.output || (msg.ok ? '（程序运行成功，但没有输出）' : '（运行失败，没有输出）')
      runError.value = !msg.ok || /Traceback|Error:/.test(runOutput.value)
    }
  }
  w.onerror = () => {
    clearTimeout(runTimer)
    envLoading.value = false
    running.value = false
    runError.value = true
    runOutput.value = '【运行环境加载失败】请检查网络后重试（需要能访问 cdn.jsdelivr.net）'
  }
  // 死循环保护：15 秒强制终止并重建 Worker
  runTimer = setTimeout(() => {
    killWorker()
    envLoading.value = false
    running.value = false
    runError.value = true
    runOutput.value = '【运行超时】超过 15 秒已强制终止（可能有死循环）'
  }, 15000)
  w.postMessage({ code: code.value })
}

onBeforeUnmount(killWorker)

// ---------- 文件操作 ----------
async function loadFiles() {
  loading.value = true
  try {
    const list = await listPythonFiles()
    files.value = list.filter((f) => !f.isDir && isPythonFile(f.name))
  } catch (e) {
    ElMessage.error(e.message)
  } finally {
    loading.value = false
  }
}

async function openFile(row) {
  if (dirty()) {
    try {
      await ElMessageBox.confirm('当前文件有未保存修改，切换后将丢失，继续吗？', '未保存', {
        type: 'warning',
        confirmButtonText: '放弃修改',
        cancelButtonText: '再想想'
      })
    } catch {
      return
    }
  }
  loading.value = true
  try {
    const text = await readPythonFile(row.key)
    code.value = text
    savedCode.value = text
    current.value = row.key
    runOutput.value = ''
  } catch (e) {
    ElMessage.error(e.message)
  } finally {
    loading.value = false
  }
}

async function save() {
  if (!current.value || saving.value) return
  saving.value = true
  try {
    await savePythonFile(current.value, code.value)
    savedCode.value = code.value
    ElMessage.success('已保存到对象存储')
  } catch (e) {
    ElMessage.error(e.message)
  } finally {
    saving.value = false
  }
}

function download() {
  if (!current.value) return
  const blob = new Blob([code.value], { type: 'text/plain;charset=utf-8' })
  const a = document.createElement('a')
  a.href = URL.createObjectURL(blob)
  a.download = current.value.split('/').pop()
  a.click()
  URL.revokeObjectURL(a.href)
}

async function create() {
  const { value } = await ElMessageBox.prompt('新文件名称（存入 code/python/ 目录）', '新建 Python 文件', {
    inputPlaceholder: '例如：hello',
    inputPattern: /^[^/]+$/,
    inputErrorMessage: '名称不能为空且不能含 /'
  })
  const name = value.trim().replace(/\.py$/i, '')
  const key = 'code/python/' + name + '.py'
  await savePythonFile(key, emptyPython(name))
  await loadFiles()
  const row = files.value.find((f) => f.key === key)
  if (row) openFile(row)
}

function triggerUpload() {
  fileInputRef.value?.click()
}

async function onUpload(e) {
  const file = e.target.files?.[0]
  e.target.value = ''
  if (!file) return
  if (!isPythonFile(file.name)) {
    ElMessage.warning('只支持 .py 文件')
    return
  }
  try {
    const text = await file.text()
    await uploadPythonFile(file.name, text)
    ElMessage.success('已上传到 code/python/ 目录')
    loadFiles()
  } catch (err) {
    ElMessage.error('上传失败：' + err.message)
  }
}

async function remove(row) {
  try {
    await ElMessageBox.confirm(`确定删除「${row.name}」吗？存储中不可恢复！`, '删除确认', {
      type: 'error',
      confirmButtonText: '永久删除'
    })
  } catch {
    return
  }
  await deleteNote(row.key)
  if (current.value === row.key) {
    current.value = null
    code.value = ''
    savedCode.value = ''
    runOutput.value = ''
  }
  loadFiles()
  ElMessage.success('已删除')
}

// Tab 键插入 4 空格；Ctrl/⌘+S 保存；Ctrl/⌘+Enter 运行
function onKeydown(e) {
  if (e.key === 'Tab' && e.target.classList?.contains('code-input')) {
    e.preventDefault()
    const el = e.target
    const { selectionStart: s, selectionEnd: t } = el
    code.value = code.value.slice(0, s) + '    ' + code.value.slice(t)
    requestAnimationFrame(() => el.setSelectionRange(s + 4, s + 4))
  }
  if ((e.ctrlKey || e.metaKey) && e.key === 's') {
    e.preventDefault()
    save()
  }
  if ((e.ctrlKey || e.metaKey) && e.key === 'Enter') {
    e.preventDefault()
    run()
  }
}

// ---------- 从「学Python」学习内容导入代码 ----------
const importDlg = ref(false)
const importCat = ref('basics')
const importList = ref([])
const importLoading = ref(false)

function openImport() {
  importDlg.value = true
  loadImportList()
}

async function loadImportList() {
  importLoading.value = true
  try {
    const res = await getCourseContents({ module: 'python', category: importCat.value })
    importList.value = res.data.filter((it) => it.code && it.code.trim())
  } finally {
    importLoading.value = false
  }
}

// 标题转安全文件名（去掉路径与特殊字符）
const safeName = (t) => t.replace(/[\\/:*?"<>|]/g, '-').trim()

async function doImport(it) {
  const name = safeName(it.title)
  let key = 'code/python/' + name + '.py'
  let n = 2
  while (files.value.some((f) => f.key === key)) {
    key = `code/python/${name}-${n}.py` // 同名自动加序号
    n++
  }
  try {
    await savePythonFile(key, it.code)
    ElMessage.success(`已导入为 ${key.split('/').pop()}`)
    importDlg.value = false
    await loadFiles()
    const row = files.value.find((f) => f.key === key)
    if (row) openFile(row)
  } catch (e) {
    ElMessage.error('导入失败：' + e.message)
  }
}

onMounted(loadFiles)
</script>

<template>
  <div class="editor-page" @keydown="onKeydown">
    <!-- 左侧：文件列表（桌面内联 / 手机悬浮抽屉） -->
    <DirNav title="Python 文件" :current="current || ''">
      <template #toolbar>
        <el-tooltip content="新建文件" placement="top">
          <el-button size="small" :icon="'Plus'" circle @click="create" />
        </el-tooltip>
        <el-tooltip content="从「学Python」导入" placement="top">
          <el-button size="small" :icon="'Collection'" circle @click="openImport" />
        </el-tooltip>
        <el-tooltip content="上传 .py" placement="top">
          <el-button size="small" :icon="'Upload'" circle @click="triggerUpload" />
        </el-tooltip>
      </template>
      <template #default="{ close }">
        <div
          v-for="row in files"
          :key="row.key"
          class="side-item"
          :class="{ active: current === row.key }"
          @click="openFile(row); close()"
        >
          <span class="icon">🐍</span>
          <span class="name">{{ row.name }}</span>
          <el-button link type="danger" size="small" class="del" @click.stop="remove(row)">删</el-button>
        </div>
      </template>
    </DirNav>
    <input ref="fileInputRef" type="file" accept=".py" style="display: none" @change="onUpload" />

    <!-- 右侧：编辑 + 运行 -->
    <div class="main">
      <div v-if="current" class="toolbar">
        <span class="file-path" :title="current">{{ current }}</span>
        <span v-if="dirty()" class="dirty">● 未保存</span>
        <span class="spacer" />
        <el-button type="success" size="small" :icon="'VideoPlay'" :loading="running" @click="run">
          {{ envLoading ? '加载环境…' : '运行' }}
        </el-button>
        <el-button size="small" @click="download">下载</el-button>
        <el-button type="primary" size="small" :loading="saving" :disabled="!dirty()" @click="save">
          保存
        </el-button>
      </div>

      <div v-if="current" class="editor-split">
        <!-- 代码编辑 -->
        <div class="code-pane">
          <textarea
            v-model="code"
            class="code-input"
            spellcheck="false"
            placeholder="print(&quot;Hello&quot;)"
          />
        </div>
        <!-- 运行输出 -->
        <div class="output-pane">
          <div class="output-label">运行结果（Ctrl/⌘+Enter 运行，浏览器内 Pyodide 执行，与 onlineide.pro 同方案）</div>
          <pre v-if="runOutput" class="output" :class="{ error: runError }">{{ runOutput }}</pre>
          <el-empty v-else description="点击「运行」查看输出" :image-size="70" />
        </div>
      </div>

      <div v-if="!current" class="welcome">
        <div class="welcome-icon">🐍</div>
        <h3>Python 在线编辑器</h3>
        <p class="welcome-tip">
          文件存对象存储 code/python/ 目录，在线编辑 .py 源码；
          <br />「运行」用 Pyodide 在浏览器内执行（WebAssembly，无需服务器），死循环 15 秒自动终止。
          <br />Ctrl/⌘+S 保存，Ctrl/⌘+Enter 运行。
        </p>
      </div>
    </div>

    <!-- 从「学Python」导入代码 -->
    <el-dialog v-model="importDlg" title="从「学Python」导入代码" width="540px" destroy-on-close>
      <el-radio-group v-model="importCat" size="small" @change="loadImportList">
        <el-radio-button value="basics">基础知识</el-radio-button>
        <el-radio-button value="framework">框架知识</el-radio-button>
        <el-radio-button value="code">代码题</el-radio-button>
      </el-radio-group>
      <div v-loading="importLoading" class="import-list">
        <div v-for="it in importList" :key="it.id" class="import-item">
          <div class="import-info">
            <div class="import-title">{{ it.title }}</div>
            <div class="import-summary">{{ it.summary }}</div>
          </div>
          <el-button size="small" type="primary" plain @click="doImport(it)">导入</el-button>
        </div>
        <el-empty v-if="!importLoading && importList.length === 0" description="该分类下没有带代码的内容" :image-size="60" />
      </div>
    </el-dialog>
  </div>
</template>

<style scoped>
.editor-page {
  display: flex;
  gap: 12px;
  height: calc(100vh - 140px);
}

/* ---------- 左侧文件列表 ---------- */
.side-item {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 8px 10px;
  border-radius: 6px;
  cursor: pointer;
  margin-bottom: 4px;
  font-size: 13px;
}

.side-item:hover {
  background: #f5f7fa;
}

.side-item.active {
  background: #ecf5ff;
}

.side-item .name {
  flex: 1;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  color: #303133;
}

.side-item .del {
  opacity: 0;
}

.side-item:hover .del {
  opacity: 1;
}

/* ---------- 右侧编辑运行 ---------- */
.main {
  flex: 1;
  display: flex;
  flex-direction: column;
  min-width: 0;
  background: #fff;
  border: 1px solid #ebeef5;
  border-radius: 8px;
  overflow: hidden;
}

.toolbar {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 8px 12px;
  border-bottom: 1px solid #ebeef5;
}

.file-path {
  font-size: 13px;
  color: #606266;
  font-family: monospace;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
  max-width: 36%;
}

.dirty {
  color: #e6a23c;
  font-size: 12px;
}

.spacer {
  flex: 1;
}

.editor-split {
  flex: 1;
  display: flex;
  flex-direction: column;
  min-height: 0;
}

.code-pane {
  flex: 3;
  display: flex;
  min-height: 0;
  border-bottom: 1px solid #ebeef5;
}

.code-input {
  flex: 1;
  border: none;
  outline: none;
  resize: none;
  padding: 14px;
  font-family: 'SF Mono', Menlo, Consolas, monospace;
  font-size: 13px;
  line-height: 1.7;
  color: #303133;
  background: #fafbfc;
  tab-size: 4;
}

.output-pane {
  flex: 2;
  overflow: auto;
  padding: 10px 14px;
  display: flex;
  flex-direction: column;
  min-height: 0;
}

.output-label {
  font-size: 12px;
  color: #909399;
  margin-bottom: 6px;
}

.output {
  margin: 0;
  background: #f0f9eb;
  border: 1px solid #e1f3d8;
  border-radius: 8px;
  padding: 10px 14px;
  font-family: 'SF Mono', Menlo, Consolas, monospace;
  font-size: 13px;
  line-height: 1.7;
  white-space: pre-wrap;
  word-break: break-all;
  overflow: auto;
}

.output.error {
  background: #fef0f0;
  border-color: #fde2e2;
}

/* 导入对话框 */
.import-list {
  margin-top: 12px;
  max-height: 50vh;
  overflow-y: auto;
}

.import-item {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 8px 6px;
  border-bottom: 1px solid #f0f0f0;
}

.import-info {
  flex: 1;
  min-width: 0;
}

.import-title {
  font-size: 14px;
  color: #303133;
}

.import-summary {
  font-size: 12px;
  color: #909399;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

/* 欢迎页 */
.welcome {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  text-align: center;
}

.welcome-icon {
  font-size: 48px;
}

.welcome-tip {
  color: #909399;
  line-height: 1.9;
  margin-top: 12px;
}

/* 移动端 */
@media (max-width: 768px) {
  .editor-page {
    flex-direction: column;
    height: auto;
  }

  .editor-split {
    min-height: 70vh;
  }

  .code-pane {
    min-height: 260px;
  }
}
</style>
