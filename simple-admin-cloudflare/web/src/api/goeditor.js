// Go 编辑器接口 —— Sealos 对象存储（复用笔记的直连通道）
//
// 存储约定：bucket 下 code/go/ 目录，文件为 Go 源码（.go 纯文本）。
// 编辑全在前端，运行走后端 /go/run（代理 Go 官方 Playground）。
import { listNotes, readNote, saveNote } from './notes'

const DIR = 'code/go/'

export const listGoFiles = () => listNotes(DIR)
export const readGoFile = (key) => readNote(key)
export const saveGoFile = (key, text) => saveNote(key, text)
export const uploadGoFile = (fileName, text) => saveNote(DIR + fileName, text)

export const isGoFile = (name) => /\.go$/i.test(name)

export const emptyGo = (name) =>
  `// ${name}\npackage main\n\nimport "fmt"\n\nfunc main() {\n\tfmt.Println("Hello, ${name}!")\n}\n`
