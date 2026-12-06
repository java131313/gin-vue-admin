// Java 编辑器接口 —— Sealos 对象存储（复用笔记的直连通道）
//
// 存储约定：bucket 下 code/java/ 目录，文件为 Java 源码（.java 纯文本）。
// 编辑全在前端，运行走后端 /java/run（代理 Wandbox 沙箱的 OpenJDK 22）。
import { listNotes, readNote, saveNote } from './notes'

const DIR = 'code/java/'

export const listJavaFiles = () => listNotes(DIR)
export const readJavaFile = (key) => readNote(key)
export const saveJavaFile = (key, text) => saveNote(key, text)
export const uploadJavaFile = (fileName, text) => saveNote(DIR + fileName, text)

export const isJavaFile = (name) => /\.java$/i.test(name)

export const emptyJava = (name) =>
  `// ${name}\n// 注意：在线运行要求主类不带 public（文件名固定 prog.java）\nclass Main {\n    public static void main(String[] args) {\n        System.out.println("Hello, ${name}!");\n    }\n}\n`

// 在线运行 Java 代码（后端代理 Wandbox，data: {code}，返回 {output}）
import request from '@/utils/request'
export const runJavaCode = (code) => request.post('/java/run', { code })
