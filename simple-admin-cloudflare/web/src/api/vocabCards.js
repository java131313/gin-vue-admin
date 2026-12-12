// 三语词卡 API —— 对应后端 /api/vocab-cards（PG / D1 存储，SVG 插画入库）
import service from '@/utils/request'

/**
 * 分页查询词卡
 * @param {Object} params
 * @param {number} params.page 页码（默认 1）
 * @param {number} params.pageSize 每页条数（默认 24，最大 100）
 * @param {string} [params.keyword] 关键词（匹配英语/日语/罗马音/中文/标识）
 * @param {string} [params.theme] 分类筛选（animal/food/home/...）
 * @returns {Promise<{data:{list:Array,total:number}}>}
 */
export const listVocabCards = (params) => service({ url: '/vocab-cards', method: 'get', params })

/**
 * 获取单张词卡
 * @param {number} id 词卡 ID
 */
export const getVocabCard = (id) => service({ url: `/vocab-cards/${id}`, method: 'get' })

/**
 * 新增词卡（需 vocab:create 权限）
 * @param {Object} data 词卡字段（num/slug/en/ja/romaji/zh/theme/bg1/bg2/svg）
 */
export const createVocabCard = (data) => service({ url: '/vocab-cards', method: 'post', data })

/**
 * 更新词卡（需 vocab:update 权限）
 * @param {number} id 词卡 ID
 * @param {Object} data 词卡字段
 */
export const updateVocabCard = (id, data) => service({ url: `/vocab-cards/${id}`, method: 'put', data })

/**
 * 删除词卡（需 vocab:delete 权限）
 * @param {number} id 词卡 ID
 */
export const deleteVocabCard = (id) => service({ url: `/vocab-cards/${id}`, method: 'delete' })
