// 唐诗拼音片假名模块 API
import service from '@/utils/request'

/**
 * 获取唐诗列表
 * @param {Object} [params] { grade: string, keyword: string }
 */
export const listTangPoems = (params) => service({ url: '/pinyin-katakana/poems', method: 'get', params })

/** 获取单首唐诗详情 */
export const getTangPoem = (id) => service({ url: `/pinyin-katakana/poems/${id}`, method: 'get' })

/** 新增唐诗（需 pinyin-katakana:create） */
export const createTangPoem = (data) => service({ url: '/pinyin-katakana/poems', method: 'post', data })

/** 更新唐诗（需 pinyin-katakana:update） */
export const updateTangPoem = (id, data) => service({ url: `/pinyin-katakana/poems/${id}`, method: 'put', data })

/** 删除唐诗（需 pinyin-katakana:delete） */
export const deleteTangPoem = (id) => service({ url: `/pinyin-katakana/poems/${id}`, method: 'delete' })
