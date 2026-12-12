// 英语句子本地词法分析器（纯前端规则引擎，无需联网）
//
// 功能：
//   1. 分词（支持缩写 don't / I'm、连字符 well-known、数字、标点）
//   2. 功能词直查 + 不规则动词/名词还原 + 规则词形变化（-s/-ed/-ing/-er/-est/-ly）
//   3. 句子主干启发式推测（主语/谓语/宾语/表语，标注为「推测」供学习参考）
//   4. 语域检测：统计正式书面标记词 vs 口语缩略/非正式词汇，给出正式度判断与替换建议
import LEXICON from '@/assets/grammar/lexicon.json'

export const POS_META = {
  noun:   { label: '名词',   color: '#1d4ed8', bg: '#dbeafe' },
  pron:   { label: '代词',   color: '#be185d', bg: '#fce7f3' },
  det:    { label: '限定词', color: '#475569', bg: '#f1f5f9' },
  verb:   { label: '动词',   color: '#b91c1c', bg: '#fee2e2' },
  aux:    { label: '助/情态', color: '#9f1239', bg: '#ffe4e6' },
  adj:    { label: '形容词', color: '#15803d', bg: '#dcfce7' },
  adv:    { label: '副词',   color: '#7e22ce', bg: '#f3e8ff' },
  prep:   { label: '介词',   color: '#c2410c', bg: '#ffedd5' },
  conj:   { label: '连词',   color: '#0f766e', bg: '#ccfbf1' },
  num:    { label: '数词',   color: '#0369a1', bg: '#e0f2fe' },
  interj: { label: '感叹词', color: '#a16207', bg: '#fef9c3' },
  part:   { label: '小品词', color: '#4d7c0f', bg: '#ecfccb' },
  punct:  { label: '标点',   color: '#94a3b8', bg: 'transparent' },
  unknown:{ label: '待确认', color: '#64748b', bg: '#f8fafc' }
}

export const REGISTER_META = {
  formal:   { label: '偏正式书面', type: 'primary', color: '#1d4ed8', bg: '#eff6ff' },
  informal: { label: '偏非正式口语', type: 'warning', color: '#c2410c', bg: '#fff7ed' },
  neutral:  { label: '中性通用', type: 'info', color: '#475569', bg: '#f8fafc' }
}

const { irregular_verbs: IRV, regular_verbs: RV, nouns: NOUNS, irregular_nouns: IRN,
  adj_adv: AA, function_words: FW, register: REG } = LEXICON

// 反向索引：变形 → 原形
const VERB_FORM = {}
for (const [base, info] of Object.entries(IRV)) {
  for (const [k, form] of [['past', info.past], ['pp', info.pp], ['ing', info.ing]]) {
    if (form && !VERB_FORM[form]) VERB_FORM[form] = { base, kind: k }
  }
  if (!VERB_FORM[base]) VERB_FORM[base] = { base, kind: 'base' }
}
const NOUN_PLURAL = {}
for (const [pl, sg] of Object.entries(IRN)) NOUN_PLURAL[pl] = sg

function stripHyphen(w) {
  return w.toLowerCase().replace(/^[-']+|[-']+$/g, '')
}

function singularize(w) {
  if (NOUN_PLURAL[w]) return { base: NOUN_PLURAL[w], rule: '不规则复数' }
  if (w.endsWith('ies') && w.length > 3) return { base: w.slice(0, -3) + 'y', rule: '-y → -ies 复数' }
  if (/(ches|shes|sses|xes|zes)$/.test(w)) return { base: w.slice(0, -2), rule: '-es 复数' }
  if (w.endsWith('s') && !w.endsWith('ss') && !w.endsWith('us') && !w.endsWith('is') && w.length > 2) {
    return { base: w.slice(0, -1), rule: '-s 复数/三单' }
  }
  return null
}

function tagWord(raw, index, prevToken) {
  const w = stripHyphen(raw)
  const notes = []
  let pos = null
  let zh = ''
  let base = w
  let morph = ''
  let register = ''

  // 1. 数字
  if (/^\d+([.,]\d+)?$/.test(w)) {
    return { t: raw, pos: 'num', base: w, zh: '数字', morph: '', role: '—', register: '', note: '数词' }
  }

  // 2. 缩略形式（口语信号）
  if (REG.contractions[w]) {
    notes.push(`缩略形式 = ${REG.contractions[w]}（正式书面建议写全）`)
    register = 'informal'
    if (/n't$/.test(w) || ['ain\'t'].includes(w)) {
      pos = 'aux'
      base = REG.contractions[w].split(' ')[0]
      zh = '否定缩略'
    } else {
      const parts = REG.contractions[w].split(' ')
      pos = ['am', 'is', 'are', 'was', 'were'].includes(parts[1]) ? 'aux' : 'pron'
      base = parts[0]
      zh = REG.contractions[w]
    }
  }

  // 3. 多词短语动词/口语短语（命中首词时标记）
  if (!pos && REG.informal_words[w]) {
    notes.push(`口语表达，对应正式说法：${REG.informal_words[w]}`)
    register = 'informal'
  }
  if (REG.formal_words[w]) {
    notes.push(`正式书面用词，口语常说：${REG.formal_words[w]}`)
    register = 'formal'
  }

  // 4. 功能词直查
  if (!pos && FW[w]) {
    pos = FW[w].pos
    zh = FW[w].zh
    if (pos === 'part') notes.push('不定式符号 to，后接动词原形')
  }

  // 5. 动词（不规则变形 → 规则变形 → 原形）
  if (!pos || pos === 'verb') {
    const vf = VERB_FORM[w]
    if (vf) {
      const info = RV[vf.base] || IRV[vf.base]
      pos = 'verb'
      base = vf.base
      zh = info?.zh || ''
      if (vf.kind === 'past') { morph = '过去式'; notes.push(`不规则动词 ${vf.base} 的过去式`) }
      else if (vf.kind === 'pp') { morph = '过去分词'; notes.push(`过去分词，可与 have/has/had 构成完成时，或与 be 构成被动`) }
      else if (vf.kind === 'ing') { morph = '现在分词/动名词'; notes.push('be + V-ing 构成进行时；也可作动名词') }
      else if (index > 0 && prevToken && ['do', 'does', 'did', 'to'].includes(stripHyphen(prevToken.t))) {
        notes.push(stripHyphen(prevToken.t) === 'to' ? '不定式 to do' : '助动词后用动词原形')
      } else {
        notes.push('动词原形（一般现在时/祈使句/情态动词后）')
      }
    } else if (w.endsWith('ing') && w.length > 4) {
      const stem = w.slice(0, -3)
      const cand = RV[stem] ? stem : (RV[stem + 'e'] ? stem + 'e' : (stem.length > 2 && stem.at(-1) === stem.at(-2) ? stem.slice(0, -1) : null))
      pos = 'verb'
      base = cand || stem
      morph = '现在分词/动名词'
      notes.push(cand ? `${cand} 的 -ing 形式（去 e / 双写规则）` : '-ing 形式（现在分词或动名词）')
    } else if (w.endsWith('ed') && w.length > 3 && !AA[w]) {
      const stem = w.slice(0, -2)
      const cand = RV[stem] ? stem : (RV[stem + 'e'] ? stem + 'e' : (stem.length > 2 && stem.at(-1) === stem.at(-2) ? stem.slice(0, -1) : null))
      pos = 'verb'
      base = cand || stem
      morph = '过去式/过去分词'
      notes.push(cand ? `${cand} 的规则过去式/过去分词` : '-ed 形式（过去式/过去分词，或形容词化）')
    } else if (RV[w]) {
      pos = 'verb'; base = w; zh = RV[w].zh
      notes.push('动词原形')
    }
  }

  // 6. 形容词 / 副词
  if (!pos && AA[w]) {
    pos = AA[w].pos
    zh = AA[w].zh
    notes.push(AA[w].pos === 'adj' ? '形容词（修饰名词或作表语）' : '副词（修饰动词/形容词/全句）')
  }
  if (!pos && w.endsWith('ly') && w.length > 3) {
    pos = 'adv'
    base = w.slice(0, -2)
    morph = '-ly 副词'
    notes.push(`由形容词 ${base} + -ly 构成的副词`)
  }
  if (!pos && /(ous|ive|al|ful|less|able|ible|ic|ish)$/.test(w)) {
    pos = 'adj'
    notes.push('形容词常见后缀（推测）')
  }

  // 7. 名词（单数 / 复数）
  if (!pos) {
    if (NOUNS[w]) {
      pos = 'noun'; base = w; zh = NOUNS[w].zh
      notes.push(NOUNS[w].uncountable ? '不可数名词（不能用 a/an，无复数）' : '可数名词单数')
    } else {
      const sg = singularize(w)
      if (sg && NOUNS[sg.base]) {
        pos = 'noun'; base = sg.base; zh = NOUNS[sg.base].zh
        notes.push(`${sg.base} 的复数（${sg.rule}）`)
      } else if (sg && !/(is|es|ss|us|os|ics|news)$/.test(w) && w.length > 3 && !FW[w]) {
        pos = 'noun'; base = sg.base
        notes.push(`复数名词（${sg.rule}，推测）`)
      } else if (/(tion|sion|ness|ment|ity|ship|hood|ism|ist|er|or|ee)$/.test(w)) {
        pos = 'noun'
        notes.push('名词常见后缀（推测）')
      }
    }
  }

  // 8. 比较级/最高级提示
  if ((pos === 'adj' || pos === 'adv') && AA[w]?.comp) {
    notes.push(`比较级 ${AA[w].comp} / 最高级 ${AA[w].sup}`)
  }

  return {
    t: raw,
    pos: pos || 'unknown',
    base,
    zh,
    morph,
    role: '—',
    register,
    note: notes.join('；') || '未命中词库，请结合语境判断'
  }
}

/** 启发式标注句子主干成分（主语/谓语/宾语/表语/状语） */
function guessRoles(tokens) {
  const words = tokens.filter((t) => t.pos !== 'punct')
  const firstVerbIdx = words.findIndex((t) => t.pos === 'verb' || (t.pos === 'aux' && t.t.toLowerCase() !== 'to'))
  if (firstVerbIdx === -1) return

  // 主语：首个谓语动词前的名词/代词（跳过句首状语从句/介词短语）
  let depth = 0
  for (let i = 0; i < firstVerbIdx; i++) {
    const t = words[i]
    const lw = stripHyphen(t.t)
    if (t.pos === 'prep' || t.pos === 'conj' || t.pos === 'part') { depth++; continue }
    if (depth > 0 && (t.pos === 'noun' || t.pos === 'pron')) { depth = 0; continue }
    if (depth === 0 && (t.pos === 'noun' || t.pos === 'pron')) t.role = '主语(推测)'
  }
  const mainVerb = words[firstVerbIdx]
  mainVerb.role = '谓语(推测)'

  // 系动词 → 表语；实义动词 → 宾语
  const isCopula = ['is', 'am', 'are', 'was', 'were', 'be', 'been', 'seem', 'become', 'look', 'feel'].includes(stripHyphen(mainVerb.t))
  let seenObject = false
  for (let i = firstVerbIdx + 1; i < words.length; i++) {
    const t = words[i]
    const lw = stripHyphen(t.t)
    if (t.pos === 'verb' || t.pos === 'aux') {
      if (t.role === '—') t.role = '谓语部分(推测)'
      continue
    }
    if (t.pos === 'adj' && isCopula && !seenObject) { t.role = '表语(推测)'; continue }
    if ((t.pos === 'noun' || t.pos === 'pron') && t.role === '—') {
      if (lw === 'there' && i === 0) continue
      t.role = isCopula ? '表语(推测)' : '宾语(推测)'
      seenObject = true
      continue
    }
    if ((t.pos === 'adv' || t.pos === 'prep') && t.role === '—') t.role = '状语(推测)'
  }
}

/** 分析整句：返回 { tokens, register, formalHits, informalHits, summary } */
export function analyzeSentence(text) {
  const raw = String(text || '').trim()
  if (!raw) return { tokens: [], register: 'neutral', formalHits: [], informalHits: [], summary: '' }
  const parts = raw.match(/[A-Za-z]+(?:['’-][A-Za-z]+)*|\d+(?:[.,]\d+)*|[^\sA-Za-z0-9]/g) || []
  const tokens = []
  let prev = null
  for (const p of parts) {
    if (/^[^\sA-Za-z0-9]$/.test(p) && !/^\d/.test(p)) {
      tokens.push({ t: p, pos: 'punct', base: p, zh: '', morph: '', role: '', register: '', note: '' })
      continue
    }
    const tk = tagWord(p, tokens.length, prev)
    tokens.push(tk)
    prev = tk
  }
  guessRoles(tokens)

  const formalHits = []
  const informalHits = []
  for (const tk of tokens) {
    if (tk.register === 'formal') formalHits.push(tk.t)
    if (tk.register === 'informal') informalHits.push(tk.t)
  }
  let register = 'neutral'
  if (formalHits.length > informalHits.length && formalHits.length >= 1) register = 'formal'
  else if (informalHits.length > formalHits.length && informalHits.length >= 1) register = 'informal'

  let summary = ''
  if (register === 'formal') summary = `检测到正式书面特征：${formalHits.join('、')}。适合学术论文、商务邮件、官方公告。`
  else if (register === 'informal') summary = `检测到口语特征：${informalHits.join('、')}。适合日常对话、朋友消息；正式写作建议改为完整形式。`
  else summary = '未出现明显正式或口语标记词，属于中性表达，书面与日常均可使用。'

  return { tokens, register, formalHits, informalHits, summary }
}

/** 把数据库例句的 tokens JSON 解析为带颜色元数据的数组 */
export function parseCuratedTokens(jsonStr) {
  try {
    const arr = JSON.parse(jsonStr || '[]')
    return arr.map((t) => ({ ...t, base: t.t, zh: '', morph: '', register: '', meta: POS_META[t.pos] || POS_META.unknown }))
  } catch {
    return []
  }
}
