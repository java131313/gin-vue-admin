// Rust 编辑器接口 —— Sealos 对象存储（复用笔记的直连通道）
//
// 存储约定：bucket 下 code/rust/ 目录，文件为 Rust 源码（.rs 纯文本）。
// 编辑全在前端，运行走后端 /rust/run（代理 Rust 官方 Playground，预装 serde/tokio 等 crate）。
import { listNotes, readNote, saveNote } from './notes'

const DIR = 'code/rust/'

export const listRustFiles = () => listNotes(DIR)
export const readRustFile = (key) => readNote(key)
export const saveRustFile = (key, text) => saveNote(key, text)
export const uploadRustFile = (fileName, text) => saveNote(DIR + fileName, text)

export const isRustFile = (name) => /\.rs$/i.test(name)

export const emptyRust = (name) =>
  `// ${name}\nfn main() {\n    println!("Hello, ${name}!");\n}\n`
