// 三语词卡 SVG 合成器 —— 与批量出图的 render_tri.py 版式完全一致
//
// 输入一张词卡记录（en/ja/romaji/zh/theme/bg1/bg2/svg），输出 800×600 的完整 SVG 字符串。
// 用于：学习页卡片渲染、详情放大预览、编辑页实时预览、导出 1600×1200 PNG。

export const THEME_NAMES = {
  animal: '动物', food: '食物', home: '家居', nature: '自然', city: '城市',
  study: '学习', color: '颜色形状', action: '动作', body: '身体', sport: '运动'
}

export const THEME_COLORS = {
  animal: ['#fff7ed', '#ffedd5'], food: ['#fef2f2', '#fee2e2'],
  home: ['#eff6ff', '#dbeafe'], nature: ['#f0fdf4', '#dcfce7'],
  city: ['#f8fafc', '#e2e8f0'], study: ['#f5f3ff', '#ede9fe'],
  color: ['#fdf2f8', '#fce7f3'], action: ['#ecfeff', '#cffafe'],
  body: ['#fff1f2', '#ffe4e6'], sport: ['#f0f9ff', '#e0f2fe']
}

export const EN_DISPLAY = {
  icecream: 'ice cream', washingmachine: 'washing machine',
  pcmouse: 'mouse', aircon: 'air conditioner', jump_rope: 'jump rope',
  tshirt: 'T-shirt', postoffice: 'post office', ricecooker: 'rice cooker'
}

export const FONT_STACK = "-apple-system, BlinkMacSystemFont, 'Hiragino Sans', 'PingFang SC', 'Microsoft YaHei', 'Noto Sans CJK SC', 'Helvetica Neue', Arial, sans-serif"

const HEX_RE = /^#[0-9a-fA-F]{6}$/

/**
 * 过滤用户编辑的 SVG 片段，防 XSS：
 * 去掉 script/foreignObject/iframe/image/use 外链、on* 事件属性、javascript: 协议。
 */
export function sanitizeSvg(raw = '') {
  return String(raw)
    .replace(/<\/?(script|foreignObject|iframe|object|embed|image|audio|video)\b[^>]*>/gi, '')
    .replace(/\son[a-z]+\s*=\s*("[^"]*"|'[^']*'|[^\s>]+)/gi, '')
    .replace(/(href|xlink:href)\s*=\s*("\s*(?!#)[^"]*"|'\s*(?!#)[^']*')/gi, '')
    .replace(/javascript\s*:/gi, '')
}

const esc = (s) => String(s ?? '').replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;')

/** 把 800×600 词卡合成为完整 SVG 字符串 */
export function buildCardSvg(card) {
  const en = EN_DISPLAY[card.slug] || card.en || ''
  const ja = card.ja || ''
  const roma = card.romaji || ''
  const zh = card.zh || ''
  const num = Number(card.num) || 0
  const themeName = THEME_NAMES[card.theme] || '未分类'
  const bg1 = HEX_RE.test(card.bg1 || '') ? card.bg1 : '#f8fafc'
  const bg2 = HEX_RE.test(card.bg2 || '') ? card.bg2 : '#e2e8f0'
  const art = sanitizeSvg(card.svg || '')

  const enSize = en.length <= 11 ? 42 : en.length <= 16 ? 34 : 28
  const jaSize = ja.length <= 5 ? 34 : ja.length <= 8 ? 28 : 24
  const romaSize = ja.length + roma.length <= 22 ? 19 : 16

  return `<svg xmlns="http://www.w3.org/2000/svg" width="800" height="600" viewBox="0 0 800 600">
  <defs>
    <linearGradient id="bg" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0%" stop-color="${bg1}"/>
      <stop offset="100%" stop-color="${bg2}"/>
    </linearGradient>
  </defs>
  <rect width="800" height="600" fill="url(#bg)"/>
  <circle cx="735" cy="80" r="125" fill="#fff" opacity=".32"/>
  <circle cx="55" cy="545" r="105" fill="#fff" opacity=".25"/>
  <rect x="44" y="36" width="230" height="38" rx="19" fill="#0f172a"/>
  <text x="159" y="62" text-anchor="middle" font-family="${FONT_STACK}" font-size="18" font-weight="700" fill="#fff">中・日・英 · ${String(num).padStart(3, '0')}</text>
  <text x="756" y="62" text-anchor="end" font-family="${FONT_STACK}" font-size="18" font-weight="600" fill="#64748b">三语单词卡 · ${esc(themeName)}</text>

  <svg x="200" y="78" width="400" height="300" viewBox="0 0 400 300">
    ${art}
  </svg>

  <rect x="48" y="384" width="704" height="178" rx="24" fill="#ffffff" opacity=".92"/>
  <rect x="82" y="404" width="46" height="28" rx="8" fill="#e11d48"/>
  <text x="105" y="424" text-anchor="middle" font-family="${FONT_STACK}" font-size="15" font-weight="800" fill="#fff">EN</text>
  <text x="146" y="430" font-family="${FONT_STACK}" font-size="${enSize}" font-weight="800" fill="#1e293b">${esc(en)}</text>
  <line x1="82" y1="446" x2="718" y2="446" stroke="#f1f5f9" stroke-width="1.5"/>
  <rect x="82" y="458" width="46" height="28" rx="8" fill="#ea580c"/>
  <text x="105" y="478" text-anchor="middle" font-family="${FONT_STACK}" font-size="15" font-weight="800" fill="#fff">日</text>
  <text x="146" y="484" font-family="${FONT_STACK}" font-size="${jaSize}" font-weight="800" fill="#9a3412">${esc(ja)}</text>
  <text x="146" y="505" font-family="${FONT_STACK}" font-size="${romaSize}" fill="#64748b">${esc(roma)}</text>
  <line x1="82" y1="512" x2="718" y2="512" stroke="#f1f5f9" stroke-width="1.5"/>
  <rect x="82" y="524" width="46" height="28" rx="8" fill="#0f766e"/>
  <text x="105" y="544" text-anchor="middle" font-family="${FONT_STACK}" font-size="15" font-weight="800" fill="#fff">中</text>
  <text x="146" y="549" font-family="${FONT_STACK}" font-size="28" font-weight="800" fill="#115e59">${esc(zh)}</text>
</svg>`
}

/** 把词卡导出为 1600×1200 PNG 并触发下载 */
export async function downloadCardPng(card) {
  const svg = buildCardSvg(card)
  const blob = new Blob([svg], { type: 'image/svg+xml;charset=utf-8' })
  const url = URL.createObjectURL(blob)
  try {
    const img = new Image()
    await new Promise((resolve, reject) => {
      img.onload = resolve
      img.onerror = () => reject(new Error('SVG 渲染失败，请检查插画源码'))
      img.src = url
    })
    const canvas = document.createElement('canvas')
    canvas.width = 1600
    canvas.height = 1200
    const ctx = canvas.getContext('2d')
    ctx.drawImage(img, 0, 0, 1600, 1200)
    const pngUrl = canvas.toDataURL('image/png')
    const a = document.createElement('a')
    a.href = pngUrl
    a.download = `tri_${String(card.num).padStart(3, '0')}_${card.slug || 'card'}.png`
    a.click()
  } finally {
    URL.revokeObjectURL(url)
  }
}
