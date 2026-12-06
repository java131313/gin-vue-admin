// Python 编辑器接口 —— Sealos 对象存储（复用笔记的直连通道）
//
// 存储约定：bucket 下 code/python/ 目录，文件为 Python 源码（.py 纯文本）。
// 运行在前端浏览器内完成（Pyodide WebAssembly，与 onlineide.pro 相同方案），后端零改动。
import { listNotes, readNote, saveNote } from './notes'

const DIR = 'code/python/'

export const listPythonFiles = () => listNotes(DIR)
export const readPythonFile = (key) => readNote(key)
export const savePythonFile = (key, text) => saveNote(key, text)
export const uploadPythonFile = (fileName, text) => saveNote(DIR + fileName, text)

export const isPythonFile = (name) => /\.py$/i.test(name)

export const emptyPython = (name) => `# ${name}\nprint("Hello, ${name}!")\n`
