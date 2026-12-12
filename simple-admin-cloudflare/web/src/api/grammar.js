// 英语词法分析模块 API —— 课程 / 拆解例句 / 语域练习
import service from '@/utils/request'

/** 获取全部词法课程 */
export const listGrammarLessons = () => service({ url: '/grammar/lessons', method: 'get' })
/** 新增课程（需 grammar:create） */
export const createGrammarLesson = (data) => service({ url: '/grammar/lessons', method: 'post', data })
/** 更新课程（需 grammar:update） */
export const updateGrammarLesson = (id, data) => service({ url: `/grammar/lessons/${id}`, method: 'put', data })
/** 删除课程（需 grammar:delete） */
export const deleteGrammarLesson = (id) => service({ url: `/grammar/lessons/${id}`, method: 'delete' })

/**
 * 获取逐词拆解例句
 * @param {Object} [params] { register: 'formal'|'informal'|'neutral', keyword: string }
 */
export const listGrammarSentences = (params) => service({ url: '/grammar/sentences', method: 'get', params })
/** 新增例句（需 grammar:create） */
export const createGrammarSentence = (data) => service({ url: '/grammar/sentences', method: 'post', data })
/** 更新例句（需 grammar:update） */
export const updateGrammarSentence = (id, data) => service({ url: `/grammar/sentences/${id}`, method: 'put', data })
/** 删除例句（需 grammar:delete） */
export const deleteGrammarSentence = (id) => service({ url: `/grammar/sentences/${id}`, method: 'delete' })

/**
 * 获取练习题
 * @param {Object} [params] { category: 'lexicon'|'syntax'|'register' }
 */
export const listGrammarQuizzes = (params) => service({ url: '/grammar/quizzes', method: 'get', params })
/** 新增练习（需 grammar:create） */
export const createGrammarQuiz = (data) => service({ url: '/grammar/quizzes', method: 'post', data })
/** 更新练习（需 grammar:update） */
export const updateGrammarQuiz = (id, data) => service({ url: `/grammar/quizzes/${id}`, method: 'put', data })
/** 删除练习（需 grammar:delete） */
export const deleteGrammarQuiz = (id) => service({ url: `/grammar/quizzes/${id}`, method: 'delete' })
