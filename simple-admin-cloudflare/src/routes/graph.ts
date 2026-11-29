// 知识图谱 —— 对应 Go 版 api/graph.go
import { Hono } from 'hono'
import { AppCtx, Env, ok } from '../core'

export const graphRoutes = new Hono<{ Bindings: Env; Variables: { userID: number } }>()

// GET /graph/knowledge —— 全平台学习图谱（主题 + 知识点 + 文章，节点带掌握度）
graphRoutes.get('/graph/knowledge', async (c: AppCtx) => {
  const userID = c.get('userID')
  const nodes: any[] = []
  const links: any[] = []

  // 中心节点
  nodes.push({ id: 'center', name: '学习地图', category: 0, symbolSize: 60 })

  // 当前用户已掌握的知识点 ID 集合
  const mastered = new Set<number>()
  const ps = (await c.env.DB.prepare('SELECT item_id FROM custom_progress WHERE user_id = ? AND mastered = 1').bind(userID).all<any>()).results || []
  ps.forEach((p: any) => mastered.add(p.item_id))

  // 自定义学习主题：科目 → 标签 → 知识点
  const modules = (await c.env.DB.prepare('SELECT * FROM custom_modules ORDER BY sort, id').all<any>()).results || []
  for (const m of modules) {
    const mid = `m${m.id}`
    nodes.push({ id: mid, name: `${m.icon} ${m.name}`, category: 1, symbolSize: 42, value: m.description })
    links.push({ source: 'center', target: mid })

    const items = (await c.env.DB.prepare('SELECT * FROM custom_items WHERE module_id = ? ORDER BY sort, id').bind(m.id).all<any>()).results || []
    const tagNodes: Record<string, string> = {}
    for (const it of items) {
      const tag = it.tag || '未分组'
      if (!tagNodes[tag]) {
        const tid = `t${m.id}-${tag}`
        tagNodes[tag] = tid
        nodes.push({ id: tid, name: tag, category: 2, symbolSize: 26 })
        links.push({ source: mid, target: tid })
      }
      nodes.push({
        id: `i${it.id}`,
        name: it.title,
        category: mastered.has(it.id) ? 3 : 4, // 3=已掌握 4=学习中
        symbolSize: 16,
        value: it.content,
      })
      links.push({ source: tagNodes[tag], target: `i${it.id}` })
    }
  }

  // 学Golang：Go 学习资料（按分类分组）
  nodes.push({ id: 'golang', name: '🐹 学Golang', category: 1, symbolSize: 42, value: 'Go 语言学习资料：基础/框架/代码题' })
  links.push({ source: 'center', target: 'golang' })

  const goCatNames: Record<string, string> = { basics: '基础知识', framework: '框架知识', code: '代码题' }
  const goCatNode: Record<string, string> = {}
  const goContents = (await c.env.DB.prepare('SELECT id, category, title, summary FROM go_contents ORDER BY category, sort, id').all<any>()).results || []
  for (const gc of goContents) {
    if (!goCatNode[gc.category]) {
      const nid = `gocat-${gc.category}`
      goCatNode[gc.category] = nid
      nodes.push({ id: nid, name: goCatNames[gc.category] || gc.category, category: 2, symbolSize: 26 })
      links.push({ source: 'golang', target: nid })
    }
    nodes.push({
      id: `gc${gc.id}`,
      name: gc.title,
      category: 4,
      symbolSize: 12,
      value: gc.summary,
    })
    links.push({ source: goCatNode[gc.category], target: `gc${gc.id}` })
  }

  // 学Rust：Rust 学习资料（按分类分组）
  nodes.push({ id: 'rust', name: '🦀 学Rust', category: 1, symbolSize: 42, value: 'Rust 语言学习资料：基础/框架/代码题' })
  links.push({ source: 'center', target: 'rust' })

  const rustCatNode: Record<string, string> = {}
  const rustContents = (await c.env.DB.prepare('SELECT id, category, title, summary FROM rust_contents ORDER BY category, sort, id').all<any>()).results || []
  for (const rc of rustContents) {
    if (!rustCatNode[rc.category]) {
      const nid = `rustcat-${rc.category}`
      rustCatNode[rc.category] = nid
      nodes.push({ id: nid, name: goCatNames[rc.category] || rc.category, category: 2, symbolSize: 26 })
      links.push({ source: 'rust', target: nid })
    }
    nodes.push({
      id: `rc${rc.id}`,
      name: rc.title,
      category: 4,
      symbolSize: 12,
      value: rc.summary,
    })
    links.push({ source: rustCatNode[rc.category], target: `rc${rc.id}` })
  }

  // 阅读文章：阅读 → 语言 → 文章
  nodes.push({ id: 'read', name: '📖 阅读文章', category: 1, symbolSize: 42, value: '经典美语与日语阅读，阅读中选词可收藏进词库' })
  links.push({ source: 'center', target: 'read' })

  const langNames: Record<string, string> = { en: '英语文章', ja: '日语文章' }
  const langNode: Record<string, string> = {}
  const articles = (await c.env.DB.prepare('SELECT id, language, title, summary FROM articles ORDER BY id').all<any>()).results || []
  for (const a of articles) {
    if (!langNode[a.language]) {
      const lid = `lang-${a.language}`
      langNode[a.language] = lid
      nodes.push({ id: lid, name: langNames[a.language], category: a.language === 'ja' ? 6 : 5, symbolSize: 26 })
      links.push({ source: 'read', target: lid })
    }
    nodes.push({
      id: `a${a.id}`,
      name: a.title,
      category: a.language === 'ja' ? 6 : 5,
      symbolSize: 12,
      value: a.summary,
    })
    links.push({ source: langNode[a.language], target: `a${a.id}` })
  }

  return ok(c, { nodes, links })
})
