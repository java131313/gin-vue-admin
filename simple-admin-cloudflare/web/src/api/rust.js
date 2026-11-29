// 学Rust接口
import request from '@/utils/request'

// 按分类查询学习内容（params: {category: 'basics'|'framework'|'code'}）
export const getRustContents = (params) => request.get('/rust/contents', { params })

// 在线运行 Rust 代码（data: {code}，返回 {output}）
export const runRustCode = (code) => request.post('/rust/run', { code })

// ================= 内容管理（需要 rust:* 权限） =================

// 分页列表（params: {category, keyword, page, pageSize}）
export const listRustContentsAdmin = (params) => request.get('/rust/contents-admin', { params })

// 新增内容
export const createRustContent = (data) => request.post('/rust/contents-admin', data)

// 编辑内容
export const updateRustContent = (id, data) => request.put(`/rust/contents-admin/${id}`, data)

// 删除内容
export const deleteRustContent = (id) => request.delete(`/rust/contents-admin/${id}`)
