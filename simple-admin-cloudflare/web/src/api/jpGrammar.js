// 日语词法分析模块 API —— 课程 / 拆解例句 / 语域练习
import service from '@/utils/request'

/** 获取全部日语词法课程 */
export const listJpGrammarLessons = () => service({ url: '/jp-grammar/lessons', method: 'get' })
/** 新增课程（需 jp-grammar:create） */
export const createJpGrammarLesson = (data) => service({ url: '/jp-grammar/lessons', method: 'post', data })
/** 更新课程（需 jp-grammar:update） */
export const updateJpGrammarLesson = (id, data) => service({ url: `/jp-grammar/lessons/${id}`, method: 'put', data })
/** 删除课程（需 jp-grammar:delete） */
export const deleteJpGrammarLesson = (id) => service({ url: `/jp-grammar/lessons/${id}`, method: 'delete' })

/**
 * 获取逐词拆解日语例句
 * @param {Object} [params] { register: 'formal'|'informal'|'neutral', keyword: string }
 */
export const listJpGrammarSentences = (params) => service({ url: '/jp-grammar/sentences', method: 'get', params })
/** 新增例句（需 jp-grammar:create） */
export const createJpGrammarSentence = (data) => service({ url: '/jp-grammar/sentences', method: 'post', data })
/** 更新例句（需 jp-grammar:update） */
export const updateJpGrammarSentence = (id, data) => service({ url: `/jp-grammar/sentences/${id}`, method: 'put', data })
/** 删除例句（需 jp-grammar:delete） */
export const deleteJpGrammarSentence = (id) => service({ url: `/jp-grammar/sentences/${id}`, method: 'delete' })

/**
 * 获取练习题
 * @param {Object} [params] { category: 'lexicon'|'syntax'|'register' }
 */
export const listJpGrammarQuizzes = (params) => service({ url: '/jp-grammar/quizzes', method: 'get', params })
/** 新增练习（需 jp-grammar:create） */
export const createJpGrammarQuiz = (data) => service({ url: '/jp-grammar/quizzes', method: 'post', data })
/** 更新练习（需 jp-grammar:update） */
export const updateJpGrammarQuiz = (id, data) => service({ url: `/jp-grammar/quizzes/${id}`, method: 'put', data })
/** 删除练习（需 jp-grammar:delete） */
export const deleteJpGrammarQuiz = (id) => service({ url: `/jp-grammar/quizzes/${id}`, method: 'delete' })
