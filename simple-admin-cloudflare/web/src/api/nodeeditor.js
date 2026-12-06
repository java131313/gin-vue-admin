// Node 编辑器接口 —— Sealos 对象存储（复用笔记的直连通道）
//
// 存储约定：bucket 下 code/node/ 目录，文件为 JavaScript 源码（.js/.mjs 纯文本）。
// 编辑全在前端，运行走后端 /node/run（代理 Wandbox 沙箱的 Node.js 20）。
import { listNotes, readNote, saveNote } from './notes'

const DIR = 'code/node/'

export const listNodeFiles = () => listNotes(DIR)
export const readNodeFile = (key) => readNote(key)
export const saveNodeFile = (key, text) => saveNote(key, text)
export const uploadNodeFile = (fileName, text) => saveNote(DIR + fileName, text)

export const isNodeFile = (name) => /\.(js|mjs)$/i.test(name)

export const emptyNode = (name) =>
  `// ${name}\nconsole.log("Hello, ${name}!")\n`

// 在线运行 Node.js 代码（后端代理 Wandbox，data: {code}，返回 {output}）
import request from '@/utils/request'
export const runNodeCode = (code) => request.post('/node/run', { code })
