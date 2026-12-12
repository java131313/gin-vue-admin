// 三语词卡 —— Cloudflare Workers 版（与 Go 版 api/vocab_card.go 对应）
// 浏览需登录；新增/编辑/删除需 vocab:create / vocab:update / vocab:delete 权限（在 index.ts 挂载）
import { Hono } from 'hono'
import { AppCtx, Env, ok, fail, pager } from '../core'

export const vocabRoutes = new Hono<{ Bindings: Env; Variables: { userID: number } }>()

const COLS = ['num', 'slug', 'en', 'ja', 'romaji', 'zh', 'theme', 'bg1', 'bg2', 'svg'] as const

function validBody(b: any): string | null {
  if (!b || !Number.isInteger(Number(b.num)) || Number(b.num) < 1) return '编号必须为正整数'
  for (const k of ['slug', 'en', 'ja', 'zh']) {
    if (!b[k] || !String(b[k]).trim()) return '请填写标识、英语、日语和中文'
    if (String(b[k]).length > 128) return `${k} 过长`
  }
  if (String(b.svg || '').length > 65535) return 'SVG 源码过长'
  return null
}

// GET /vocab-cards?page=1&pageSize=24&keyword=&theme=
vocabRoutes.get('/vocab-cards', async (c: AppCtx) => {
  const { pageSize, offset } = pager(c)
  const size = Math.min(100, Math.max(1, pageSize || 24))
  const kw = (c.req.query('keyword') || '').trim()
  const theme = c.req.query('theme') || ''
  let where = ''
  const binds: any[] = []
  if (kw) {
    where += ' AND (en LIKE ? OR ja LIKE ? OR romaji LIKE ? OR zh LIKE ? OR slug LIKE ?)'
    const like = `%${kw}%`
    binds.push(like, like, like, like, like)
  }
  if (theme) {
    where += ' AND theme = ?'
    binds.push(theme)
  }
  const total = (await c.env.DB.prepare(`SELECT COUNT(*) AS n FROM vocab_cards WHERE 1=1${where}`).bind(...binds).first<any>())?.n || 0
  const list = (await c.env.DB.prepare(`SELECT * FROM vocab_cards WHERE 1=1${where} ORDER BY num, id LIMIT ? OFFSET ?`)
    .bind(...binds, size, offset).all<any>()).results || []
  return ok(c, { list, total })
})

// GET /vocab-cards/:id
vocabRoutes.get('/vocab-cards/:id', async (c: AppCtx) => {
  const id = parseInt(c.req.param('id') || '0', 10)
  const row = await c.env.DB.prepare('SELECT * FROM vocab_cards WHERE id = ?').bind(id).first<any>()
  if (!row) return fail(c, 1, '词卡不存在')
  return ok(c, row)
})

// POST /vocab-cards
vocabRoutes.post('/vocab-cards', async (c: AppCtx) => {
  const b = await c.req.json().catch(() => null)
  const err = validBody(b)
  if (err) return fail(c, 1, err)
  const slug = String(b.slug).trim()
  const dup = await c.env.DB.prepare('SELECT id FROM vocab_cards WHERE num = ? OR slug = ?').bind(Number(b.num), slug).first<any>()
  if (dup) return fail(c, 1, '编号或标识已存在，请换一个')
  const vals = [Number(b.num), slug, String(b.en).trim(), String(b.ja).trim(), b.romaji || '', String(b.zh).trim(), b.theme || '', b.bg1 || '', b.bg2 || '', b.svg || '']
  const res = await c.env.DB.prepare(
    `INSERT INTO vocab_cards (${COLS.join(', ')}) VALUES (${COLS.map(() => '?').join(', ')})`
  ).bind(...vals).run()
  const id = Number(res.meta.last_row_id)
  const row = await c.env.DB.prepare('SELECT * FROM vocab_cards WHERE id = ?').bind(id).first<any>()
  return ok(c, row)
})

// PUT /vocab-cards/:id
vocabRoutes.put('/vocab-cards/:id', async (c: AppCtx) => {
  const id = parseInt(c.req.param('id') || '0', 10)
  const exist = await c.env.DB.prepare('SELECT id FROM vocab_cards WHERE id = ?').bind(id).first<any>()
  if (!exist) return fail(c, 1, '词卡不存在')
  const b = await c.req.json().catch(() => null)
  const err = validBody(b)
  if (err) return fail(c, 1, err)
  const slug = String(b.slug).trim()
  const dup = await c.env.DB.prepare('SELECT id FROM vocab_cards WHERE (num = ? OR slug = ?) AND id <> ?').bind(Number(b.num), slug, id).first<any>()
  if (dup) return fail(c, 1, '编号或标识已被其他词卡占用')
  const vals = [Number(b.num), slug, String(b.en).trim(), String(b.ja).trim(), b.romaji || '', String(b.zh).trim(), b.theme || '', b.bg1 || '', b.bg2 || '', b.svg || '']
  await c.env.DB.prepare(
    `UPDATE vocab_cards SET ${COLS.map((k) => `${k} = ?`).join(', ')}, updated_at = CURRENT_TIMESTAMP WHERE id = ?`
  ).bind(...vals, id).run()
  return ok(c, null)
})

// DELETE /vocab-cards/:id
vocabRoutes.delete('/vocab-cards/:id', async (c: AppCtx) => {
  const id = parseInt(c.req.param('id') || '0', 10)
  await c.env.DB.prepare('DELETE FROM vocab_cards WHERE id = ?').bind(id).run()
  return ok(c, null)
})
