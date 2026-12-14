// 唐诗拼音片假名 —— Cloudflare Workers 版（与 Go 版 api/tang_poem.go 对应）
// GET 登录即可；POST/PUT/DELETE 需 pinyin-katakana:create / update / delete（在 index.ts 挂载）
import { Hono } from 'hono'
import { AppCtx, Env, ok, fail } from '../core'

export const tangPoemRoutes = new Hono<{ Bindings: Env; Variables: { userID: number } }>()

const COLS = ['num', 'title', 'author', 'dynasty', 'grade', 'content', 'pinyin', 'katakana', 'chars', 'note', 'ja_note', 'tip', 'sort'] as const

function validChars(s: string): boolean {
  if (!s) return true
  try { return Array.isArray(JSON.parse(s)) } catch { return false }
}

tangPoemRoutes.get('/pinyin-katakana/poems', async (c: AppCtx) => {
  const grade = (c.req.query('grade') || '').trim()
  const kw = (c.req.query('keyword') || '').trim()
  let where = 'WHERE 1=1'
  const binds: any[] = []
  if (grade) { where += ' AND grade = ?'; binds.push(grade) }
  if (kw) {
    where += ' AND (title LIKE ? OR author LIKE ? OR content LIKE ? OR katakana LIKE ?)'
    binds.push(`%${kw}%`, `%${kw}%`, `%${kw}%`, `%${kw}%`)
  }
  const list = (await c.env.DB.prepare(`SELECT * FROM tang_poems ${where} ORDER BY sort, num, id`).bind(...binds).all<any>()).results || []
  return ok(c, list)
})

tangPoemRoutes.get('/pinyin-katakana/poems/:id', async (c: AppCtx) => {
  const item = await c.env.DB.prepare('SELECT * FROM tang_poems WHERE id = ?').bind(parseInt(c.req.param('id') || '0', 10)).first()
  if (!item) return fail(c, 1, '唐诗不存在')
  return ok(c, item)
})

tangPoemRoutes.post('/pinyin-katakana/poems', async (c: AppCtx) => {
  const b = await c.req.json().catch(() => null)
  if (!b?.title?.trim() || !b?.author?.trim() || !b?.content?.trim()) return fail(c, 1, '诗题、作者和原文不能为空')
  if (!validChars(b.chars || '')) return fail(c, 1, '逐字标注必须是合法的 JSON 数组')
  const vals = [
    Number(b.num) || 0, b.title.trim(), b.author.trim(), b.dynasty || '唐', b.grade || '',
    b.content, b.pinyin || '', b.katakana || '', b.chars || '[]', b.note || '', b.ja_note || '', b.tip || '', Number(b.sort) || 0
  ]
  const r = await c.env.DB.prepare(`INSERT INTO tang_poems (${COLS.join(',')}) VALUES (${COLS.map(() => '?').join(',')})`).bind(...vals).run()
  return ok(c, await c.env.DB.prepare('SELECT * FROM tang_poems WHERE id = ?').bind(Number(r.meta.last_row_id)).first())
})

tangPoemRoutes.put('/pinyin-katakana/poems/:id', async (c: AppCtx) => {
  const id = parseInt(c.req.param('id') || '0', 10)
  const b = await c.req.json().catch(() => null)
  if (!b?.title?.trim() || !b?.author?.trim() || !b?.content?.trim()) return fail(c, 1, '诗题、作者和原文不能为空')
  if (!validChars(b.chars || '')) return fail(c, 1, '逐字标注必须是合法的 JSON 数组')
  const vals = [
    Number(b.num) || 0, b.title.trim(), b.author.trim(), b.dynasty || '唐', b.grade || '',
    b.content, b.pinyin || '', b.katakana || '', b.chars || '[]', b.note || '', b.ja_note || '', b.tip || '', Number(b.sort) || 0
  ]
  await c.env.DB.prepare(`UPDATE tang_poems SET ${COLS.map((k) => `${k}=?`).join(',')}, updated_at=CURRENT_TIMESTAMP WHERE id=?`).bind(...vals, id).run()
  return ok(c, null)
})

tangPoemRoutes.delete('/pinyin-katakana/poems/:id', async (c: AppCtx) => {
  await c.env.DB.prepare('DELETE FROM tang_poems WHERE id = ?').bind(parseInt(c.req.param('id') || '0', 10)).run()
  return ok(c, null)
})
