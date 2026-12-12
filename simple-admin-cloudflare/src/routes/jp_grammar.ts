// 日语词法分析 —— Cloudflare Workers 版（与 Go 版 api/jp_grammar.go 对应）
// GET 登录即可；POST/PUT/DELETE 需 jp-grammar:create / jp-grammar:update / jp-grammar:delete（在 index.ts 挂载）
import { Hono } from 'hono'
import { AppCtx, Env, ok, fail } from '../core'

export const jpGrammarRoutes = new Hono<{ Bindings: Env; Variables: { userID: number } }>()

const LESSON_COLS = ['category', 'title', 'summary', 'content', 'formal_example', 'informal_example', 'pitfall', 'sort'] as const
const SENT_COLS = ['sentence', 'reading', 'translation', 'register', 'tokens', 'explanation', 'alt_sentence', 'alt_note', 'sort'] as const
const QUIZ_COLS = ['category', 'scene', 'question', 'options', 'answer', 'explanation', 'sort'] as const

function validJsonArray(s: string): boolean {
  if (!s) return true
  try { return Array.isArray(JSON.parse(s)) } catch { return false }
}

// ---------- 课程 ----------
jpGrammarRoutes.get('/jp-grammar/lessons', async (c: AppCtx) => {
  const list = (await c.env.DB.prepare('SELECT * FROM jp_grammar_lessons ORDER BY sort, id').all<any>()).results || []
  return ok(c, list)
})

jpGrammarRoutes.post('/jp-grammar/lessons', async (c: AppCtx) => {
  const b = await c.req.json().catch(() => null)
  if (!b?.title?.trim() || !['writing', 'pos', 'conjugation', 'syntax', 'register'].includes(b.category)) return fail(c, 1, '分类和标题不能为空')
  const vals = [b.category, b.title.trim(), b.summary || '', b.content || '', b.formal_example || '', b.informal_example || '', b.pitfall || '', Number(b.sort) || 0]
  const r = await c.env.DB.prepare(`INSERT INTO jp_grammar_lessons (${LESSON_COLS.join(',')}) VALUES (${LESSON_COLS.map(() => '?').join(',')})`).bind(...vals).run()
  return ok(c, await c.env.DB.prepare('SELECT * FROM jp_grammar_lessons WHERE id = ?').bind(Number(r.meta.last_row_id)).first())
})

jpGrammarRoutes.put('/jp-grammar/lessons/:id', async (c: AppCtx) => {
  const id = parseInt(c.req.param('id') || '0', 10)
  const b = await c.req.json().catch(() => null)
  if (!b?.title?.trim()) return fail(c, 1, '标题不能为空')
  const vals = [b.category, b.title.trim(), b.summary || '', b.content || '', b.formal_example || '', b.informal_example || '', b.pitfall || '', Number(b.sort) || 0]
  await c.env.DB.prepare(`UPDATE jp_grammar_lessons SET ${LESSON_COLS.map((k) => `${k}=?`).join(',')}, updated_at=CURRENT_TIMESTAMP WHERE id=?`).bind(...vals, id).run()
  return ok(c, null)
})

jpGrammarRoutes.delete('/jp-grammar/lessons/:id', async (c: AppCtx) => {
  await c.env.DB.prepare('DELETE FROM jp_grammar_lessons WHERE id = ?').bind(parseInt(c.req.param('id') || '0', 10)).run()
  return ok(c, null)
})

// ---------- 拆解例句 ----------
jpGrammarRoutes.get('/jp-grammar/sentences', async (c: AppCtx) => {
  const reg = c.req.query('register') || ''
  const kw = (c.req.query('keyword') || '').trim()
  let where = 'WHERE 1=1'
  const binds: any[] = []
  if (reg) { where += ' AND register = ?'; binds.push(reg) }
  if (kw) { where += ' AND (sentence LIKE ? OR reading LIKE ? OR translation LIKE ?)'; binds.push(`%${kw}%`, `%${kw}%`, `%${kw}%`) }
  const list = (await c.env.DB.prepare(`SELECT * FROM jp_grammar_sentences ${where} ORDER BY sort, id`).bind(...binds).all<any>()).results || []
  return ok(c, list)
})

jpGrammarRoutes.post('/jp-grammar/sentences', async (c: AppCtx) => {
  const b = await c.req.json().catch(() => null)
  if (!b?.sentence?.trim() || !['formal', 'informal', 'neutral'].includes(b.register)) return fail(c, 1, '原句和语域不能为空')
  if (!validJsonArray(b.tokens || '[]')) return fail(c, 1, '逐词标注必须是合法的 JSON 数组')
  const vals = [b.sentence.trim(), b.reading || '', b.translation || '', b.register, b.tokens || '[]', b.explanation || '', b.alt_sentence || '', b.alt_note || '', Number(b.sort) || 0]
  const dup = await c.env.DB.prepare('SELECT id FROM jp_grammar_sentences WHERE sentence = ?').bind(b.sentence.trim()).first()
  if (dup) return fail(c, 1, '该原句已存在')
  const r = await c.env.DB.prepare(`INSERT INTO jp_grammar_sentences (${SENT_COLS.join(',')}) VALUES (${SENT_COLS.map(() => '?').join(',')})`).bind(...vals).run()
  return ok(c, await c.env.DB.prepare('SELECT * FROM jp_grammar_sentences WHERE id = ?').bind(Number(r.meta.last_row_id)).first())
})

jpGrammarRoutes.put('/jp-grammar/sentences/:id', async (c: AppCtx) => {
  const id = parseInt(c.req.param('id') || '0', 10)
  const b = await c.req.json().catch(() => null)
  if (!b?.sentence?.trim()) return fail(c, 1, '原句不能为空')
  if (!validJsonArray(b.tokens || '[]')) return fail(c, 1, '逐词标注必须是合法的 JSON 数组')
  const vals = [b.sentence.trim(), b.reading || '', b.translation || '', b.register, b.tokens || '[]', b.explanation || '', b.alt_sentence || '', b.alt_note || '', Number(b.sort) || 0]
  await c.env.DB.prepare(`UPDATE jp_grammar_sentences SET ${SENT_COLS.map((k) => `${k}=?`).join(',')}, updated_at=CURRENT_TIMESTAMP WHERE id=?`).bind(...vals, id).run()
  return ok(c, null)
})

jpGrammarRoutes.delete('/jp-grammar/sentences/:id', async (c: AppCtx) => {
  await c.env.DB.prepare('DELETE FROM jp_grammar_sentences WHERE id = ?').bind(parseInt(c.req.param('id') || '0', 10)).run()
  return ok(c, null)
})

// ---------- 练习 ----------
jpGrammarRoutes.get('/jp-grammar/quizzes', async (c: AppCtx) => {
  const cat = c.req.query('category') || ''
  const where = cat ? 'WHERE category = ?' : ''
  const stmt = c.env.DB.prepare(`SELECT * FROM jp_grammar_quizzes ${where} ORDER BY sort, id`)
  const list = ((cat ? await stmt.bind(cat).all<any>() : await stmt.all<any>()).results) || []
  return ok(c, list)
})

function quizVals(b: any): any[] | null {
  const opts = Array.isArray(b.options) ? JSON.stringify(b.options) : String(b.options || '[]')
  if (!b?.question?.trim() || !validJsonArray(opts)) return null
  const ans = Number(b.answer)
  if (!(ans >= 0 && ans <= 3)) return null
  return [b.category, b.scene || '', b.question.trim(), opts, ans, b.explanation || '', Number(b.sort) || 0]
}

jpGrammarRoutes.post('/jp-grammar/quizzes', async (c: AppCtx) => {
  const b = await c.req.json().catch(() => null)
  const vals = b && quizVals(b)
  if (!vals) return fail(c, 1, '请填写题干、4 个选项和正确答案')
  const r = await c.env.DB.prepare(`INSERT INTO jp_grammar_quizzes (${QUIZ_COLS.join(',')}) VALUES (${QUIZ_COLS.map(() => '?').join(',')})`).bind(...vals).run()
  return ok(c, await c.env.DB.prepare('SELECT * FROM jp_grammar_quizzes WHERE id = ?').bind(Number(r.meta.last_row_id)).first())
})

jpGrammarRoutes.put('/jp-grammar/quizzes/:id', async (c: AppCtx) => {
  const id = parseInt(c.req.param('id') || '0', 10)
  const b = await c.req.json().catch(() => null)
  const vals = b && quizVals(b)
  if (!vals) return fail(c, 1, '参数错误')
  await c.env.DB.prepare(`UPDATE jp_grammar_quizzes SET ${QUIZ_COLS.map((k) => `${k}=?`).join(',')}, updated_at=CURRENT_TIMESTAMP WHERE id=?`).bind(...vals, id).run()
  return ok(c, null)
})

jpGrammarRoutes.delete('/jp-grammar/quizzes/:id', async (c: AppCtx) => {
  await c.env.DB.prepare('DELETE FROM jp_grammar_quizzes WHERE id = ?').bind(parseInt(c.req.param('id') || '0', 10)).run()
  return ok(c, null)
})
