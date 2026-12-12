// 日语句子本地词法分析器（纯前端规则引擎，无需联网）
//
// 功能：
//   1. 日语分词：汉字/平假名/片假名/数字/标点，最长匹配词典 + 活用形还原
//   2. 词形还原：五段/一段/サ变动词（ます・て・た・ない形）、イ/ナ形容词活用、助动词与补助动词拆分
//   3. 句子成分推测：利用日语助词（は/が/を/に/で/の）准确标注主题、主语、宾语、补语、连体修饰与谓语
//   4. 语域检测：识别 です・ます・敬语・である 等正式书面特征，以及 だ・ちゃう・てる・んだ・终助词 等口语特征
import LEXICON from '@/assets/grammar/jp_lexicon.json'

export const POS_META = {
  noun:    { label: '名词',     color: '#1d4ed8', bg: '#dbeafe' },
  pron:    { label: '代词',     color: '#be185d', bg: '#fce7f3' },
  verb:    { label: '动词',     color: '#b91c1c', bg: '#fee2e2' },
  i_adj:   { label: 'イ形容词', color: '#15803d', bg: '#dcfce7' },
  na_adj:  { label: 'ナ形容词', color: '#0d9488', bg: '#ccfbf1' },
  adv:     { label: '副词',     color: '#7e22ce', bg: '#f3e8ff' },
  aux:     { label: '助/补助',  color: '#9f1239', bg: '#ffe4e6' },
  part:    { label: '助词',     color: '#c2410c', bg: '#ffedd5' },
  conj:    { label: '接续词',   color: '#0f766e', bg: '#ccfbf1' },
  num:     { label: '数量词',   color: '#0369a1', bg: '#e0f2fe' },
  interj:  { label: '感叹词',   color: '#a16207', bg: '#fef9c3' },
  punct:   { label: '标点',     color: '#94a3b8', bg: 'transparent' },
  unknown: { label: '待确认',   color: '#64748b', bg: '#f8fafc' }
}

export const REGISTER_META = {
  formal:   { label: '偏正式书面/敬体', type: 'primary', color: '#1d4ed8', bg: '#eff6ff' },
  informal: { label: '偏非正式口语', type: 'warning', color: '#c2410c', bg: '#fff7ed' },
  neutral:  { label: '中性通用', type: 'info', color: '#475569', bg: '#f8fafc' }
}

const {
  particles = {}, auxiliaries = {}, verbs_godan = {}, verbs_ichidan = {}, irregular_verbs = {},
  i_adj = {}, na_adj = {}, nouns = {}, pronouns = {}, adverbs = {},
  formal_markers = {}, informal_markers = {}, conj_interj = {}
} = LEXICON

function katakanaToHiragana(str) {
  return String(str || '').replace(/[ァ-ヶ]/g, (ch) => String.fromCharCode(ch.charCodeAt(0) - 0x60))
}

function isPunct(ch) {
  return /^[。、！？「」『』（）()・…〜～,.!?;:：；\-\s]$/.test(ch)
}

function isKatakana(ch) {
  return /[゠-ヿー]/.test(ch)
}

// ---------------- 构建最长匹配词典 ----------------
// surface -> { pos, base, reading, zh, morph, note, register, priority }
const DICT = new Map()

function put(surface, info, overwrite = false) {
  if (!surface) return
  if (!overwrite && DICT.has(surface)) return
  DICT.set(surface, { surface, register: '', morph: '', zh: '', reading: '', note: '', base: surface, ...info })
}

// 1. 名词 / 代词 / 副词 / 接续词 / 感叹词
for (const [w, info] of Object.entries(nouns)) {
  put(w, { pos: 'noun', base: w, reading: info.reading, zh: info.zh, note: '名词（体言），可作主语/宾语/补语，后接助词' })
}
for (const [w, info] of Object.entries(pronouns)) {
  put(w, {
    pos: 'pron', base: w, reading: info.reading, zh: info.zh, register: info.register || '',
    note: `代词。${info.note || ''}`
  })
}
for (const [w, info] of Object.entries(adverbs)) {
  put(w, { pos: 'adv', base: w, reading: info.reading, zh: info.zh, note: '副词，修饰用言或全句，一般不加助词' })
}
for (const [w, info] of Object.entries(conj_interj)) {
  put(w, { pos: info.pos || 'conj', base: w, reading: info.reading, zh: info.zh, note: info.pos === 'interj' ? '感叹词/寒暄语' : '接续词，承接前后句' })
}

// 2. 动词：登记辞书形及常见活用形
function registerVerb(base, info, kindLabel) {
  const common = { pos: 'verb', base, reading: info.reading, zh: info.zh }
  put(base, { ...common, morph: '辞书形', note: `${kindLabel}辞书形（原形）。可作谓语、连体修饰，或接助动词` })
  if (info.stem) {
    put(info.stem, { ...common, morph: '连用形词干', note: `${base} 的连用形词干，后接 ます（礼貌体）、たい（愿望）、そう（样态）等助动词` })
  }
  if (info.te) {
    put(info.te, { ...common, morph: 'て形', note: `${base} 的て形。表并列、方式、原因，或接补助动词（ている/てしまう等）` })
    put(info.te + 'いる', { ...common, morph: 'ている', note: `${base} + ている：动作进行或状态持续` })
    put(info.te + 'います', { ...common, morph: 'ています', register: 'formal', note: `${base} + ています：礼貌体的进行/存续` })
    put(info.te + 'る', { ...common, morph: 'てる', register: 'informal', note: `${base} + てる：口语缩略（= ${info.te}いる）` })
    put(info.te + 'しまう', { ...common, morph: 'てしまう', note: `${base} + てしまう：彻底完成，或遗憾/意外` })
    put(info.te + 'ちゃう', { ...common, morph: 'ちゃう', register: 'informal', note: `${base} + ちゃう：口语缩略（= ${info.te}しまう）` })
    put(info.te + 'ちゃった', { ...common, morph: 'ちゃった', register: 'informal', note: `${base} + ちゃった：口语过去（= ${info.te}しまった）` })
    put(info.te + 'おく', { ...common, morph: 'ておく', note: `${base} + ておく：预先做好/保持状态` })
    put(info.te + 'とく', { ...common, morph: 'とく', register: 'informal', note: `${base} + とく：口语缩略（= ${info.te}おく）` })
    put(info.te + 'ください', { ...common, morph: 'てください', register: 'formal', note: `${base} + てください：礼貌请求「请…」` })
  }
  if (info.ta) {
    put(info.ta, { ...common, morph: 'た形', note: `${base} 的过去/完成形（普通体）` })
    put(info.ta + 'ら', { ...common, morph: 'たら', note: `${base} た形 + ら：假定条件「如果…的话」` })
    put(info.ta + 'り', { ...common, morph: 'たり', note: `${base} た形 + り：列举动作（〜たり〜たりする）` })
  }
  if (info.nai) {
    put(info.nai, { ...common, morph: 'ない形', note: `${base} 的普通体现在否定` })
    put(info.nai + 'でした', { ...common, morph: 'ない过去式', register: 'formal', note: `${base} 的礼貌体过去否定（〜なかったです）` })
  }
  if (info.masu_stem && info.masu_stem !== info.stem) {
    put(info.masu_stem + 'ます', { ...common, morph: 'ます形', register: 'formal', note: `${base} 的礼貌体现在时` })
  }
}

for (const [b, i] of Object.entries(verbs_godan)) registerVerb(b, i, '五段动词')
for (const [b, i] of Object.entries(verbs_ichidan)) registerVerb(b, i, '一段动词')
for (const [b, i] of Object.entries(irregular_verbs)) registerVerb(b, i, 'サ变/カ变不规则动词')

// 3. イ形容词
for (const [b, i] of Object.entries(i_adj)) {
  const common = { pos: 'i_adj', base: b, reading: i.reading, zh: i.zh }
  put(b, { ...common, morph: '辞书形', note: `${b}：イ形容词辞书形，可直接作谓语或连体修饰` })
  put(i.ku, { ...common, morph: 'く形', note: `${b} 的连用形（词干+く），接 ない 表否定、接 て 表并列、接 なる 表变化` })
  put(i.ku + 'ない', { ...common, morph: 'くない', note: `${b} 的普通体否定（注意いい→よくない）` })
  put(i.ku + 'なかった', { ...common, morph: 'くなかった', note: `${b} 的普通体过去否定` })
  put(i.ku + 'て', { ...common, morph: 'くて', note: `${b} 的て形，连接形容词或表原因` })
  put(i.ta, { ...common, morph: 'かった', note: `${b} 的普通体过去式` })
  put(i.ta + 'です', { ...common, morph: 'かったです', register: 'formal', note: `${b} 的礼貌体过去式` })
}

// 4. ナ形容词（形容动词）
for (const [b, i] of Object.entries(na_adj)) {
  const common = { pos: 'na_adj', base: b, reading: i.reading, zh: i.zh }
  put(b, { ...common, morph: '词干', note: `${b}：ナ形容词词干，作谓语时需接 です/だ，作定语接 な` })
  put(b + 'な', { ...common, morph: 'な形(连体)', note: `${b} + な：连体修饰（如 ${b}な人）` })
  put(i.ni, { ...common, morph: 'に形(连用)', note: `${b} + に：修饰动词（如 ${b}に話す）或接 なる` })
  put(b + 'だ', { ...common, morph: '普通体', register: 'informal', note: `${b} + だ：普通体现在肯定，用于口语或亲近关系` })
  put(b + 'です', { ...common, morph: '礼貌体', register: 'formal', note: `${b} + です：礼貌体现在肯定` })
  put(b + 'だった', { ...common, morph: '普通体过去', register: 'informal', note: `${b} + だった：普通体过去肯定` })
  put(b + 'でした', { ...common, morph: '礼貌体过去', register: 'formal', note: `${b} + でした：礼貌体过去肯定` })
  put(i.nai, { ...common, morph: '否定', note: `${b} + じゃない / ではない：ナ形容词否定` })
}

// 5. 助词与助动词（助动词优先级高于动词，避免「ます」「た」「ない」被当成普通词）
for (const [w, info] of Object.entries(auxiliaries)) {
  put(w, {
    pos: 'aux', base: info.base || w, reading: w, zh: info.zh, register: info.register || 'neutral',
    note: `助动词/补助成分（${info.kind || '活用'}）。${info.zh || ''}`
  }, true)
}
for (const [w, info] of Object.entries(particles)) {
  put(w, { pos: 'part', base: w, reading: w, zh: info.zh, note: `助词：${info.note || info.zh || ''}` }, true)
}

// 6. 正式/口语标志短语（优先级最高；去掉词典中标记词干用的波浪号「〜」「～」）
for (const [w, info] of Object.entries(formal_markers)) {
  const clean = w.replace(/^[〜～]+|[〜～]+$/g, '')
  put(clean, {
    pos: 'aux', base: clean, reading: clean, register: 'formal',
    note: `正式书面表达：${info.note || ''}${info.colloquial ? `；口语常说「${info.colloquial}」` : ''}`
  }, true)
}
for (const [w, info] of Object.entries(informal_markers)) {
  const clean = w.replace(/^[〜～]+|[〜～]+$/g, '')
  put(clean, {
    pos: 'aux', base: clean, reading: clean, register: 'informal',
    note: `口语表达：${info.note || ''}${info.formal ? `；正式场合建议改为「${info.formal}」` : ''}`
  }, true)
}

// 7. 内置高频补充词库（商务敬语、寒暄、常用名词，避免单假名助词误切分）
const SUPPLEMENT = {
  // 寒暄与商务敬语（整词优先）
  'よろしくお願いいたします': { pos: 'interj', zh: '请您多多关照/费心（最郑重）', register: 'formal', note: '商务邮件/正式场合结尾惯用语，よろしく + お願い + いたします（谦让语）' },
  'よろしくお願いします': { pos: 'interj', zh: '请您多多关照/拜托了', register: 'formal', note: '日常礼貌请求或初次见面寒暄' },
  'お世話になっております': { pos: 'interj', zh: '承蒙关照（商务邮件/电话开头）', register: 'formal', note: 'お世話になる 的谦让持续体，商务往来固定寒暄' },
  'お疲れ様です': { pos: 'interj', zh: '辛苦了（对同事/上级）', register: 'formal', note: '职场通用礼貌寒暄；对朋友常说「おつかれ」' },
  'お疲れさまです': { pos: 'interj', zh: '辛苦了（对同事/上级）', register: 'formal', note: '同「お疲れ様です」' },
  'ありがとうございます': { pos: 'interj', zh: '非常感谢', register: 'formal', note: 'ありがとう + ございます（郑重礼貌体）' },
  'ありがとう': { pos: 'interj', zh: '谢谢', register: 'informal', note: '日常口语感谢，正式场合用「ありがとうございます」' },
  '申し訳ありません': { pos: 'interj', zh: '非常抱歉（郑重）', register: 'formal', note: '正式道歉用语' },
  'すみません': { pos: 'interj', zh: '对不起/打扰一下', register: 'neutral', note: '日常道歉或搭话；郑重场合用「申し訳ありません」' },
  '承知しました': { pos: 'interj', zh: '明白了/遵命（郑重）', register: 'formal', note: '对上级/客户表示理解并接受，比「分かりました」更礼貌' },
  'かしこまりました': { pos: 'interj', zh: '遵命/明白了（服务业敬语）', register: 'formal', note: '店员对顾客、下属对上级接受指示时使用' },
  '失礼いたします': { pos: 'interj', zh: '失陪了/告辞了（郑重）', register: 'formal', note: '进入/离开上司房间或结束正式通话时使用' },
  'いたします': { pos: 'aux', base: 'いたす', zh: '做（谦让语，= します）', register: 'formal', note: 'する 的谦让语「いたす」的ます形，用于压低自己动作以示礼貌' },
  'いたし': { pos: 'verb', base: 'いたす', zh: '做（谦让语）', register: 'formal', note: 'する 的谦让语「いたす」的连用形词干' },
  'おります': { pos: 'aux', base: 'おる', zh: '在/有（谦让语，= います）', register: 'formal', note: 'いる 的谦让语「おる」的礼貌体；也可作郑重持续体（〜ております）' },
  'おる': { pos: 'verb', base: 'おる', zh: '在（谦让语）', register: 'formal', note: 'いる 的谦让语，五段动词（注意て形为「おって」）' },
  'ございます': { pos: 'aux', base: 'ござる', zh: '有/是（郑重语，= あります/です）', register: 'formal', note: 'あります/です 的郑重语，服务台、公告常用' },
  'よろしく': { pos: 'adv', base: 'よろしい', zh: '请多关照/适当地', register: 'neutral', note: 'イ形容词「よろしい」的く形，常接「お願いします」' },
  'どうぞ': { pos: 'adv', zh: '请（让对方先行动/请用）', register: 'neutral', note: '礼貌引导用语' },
  'お願い': { pos: 'noun', reading: 'おねがい', zh: '请求/拜托', register: 'neutral', note: 'お（美化前缀）+ 願い（願う的连用形名词化）' },
  'お願いします': { pos: 'interj', zh: '拜托了/麻烦了', register: 'formal', note: '礼貌请求，日常与职场均可使用' },
  '願い': { pos: 'noun', reading: 'ねがい', zh: '愿望/请求', register: 'neutral', note: '动词「願う」的连用形作名词' },
  'ご確認': { pos: 'noun', reading: 'ごかくにん', zh: '确认（尊他/郑重）', register: 'formal', note: 'ご + サ变名词「確認」，常用于对上级/客户' },
  '確認': { pos: 'noun', reading: 'かくにん', zh: '确认', register: 'neutral', note: '名词/サ变动词（確認する）' },
  '場合': { pos: 'noun', reading: 'ばあい', zh: '情况/时候', register: 'neutral', note: '名词，常与「の」「に」搭配（〜の場合は / 〜場合は）' },
  '今回': { pos: 'noun', reading: 'こんかい', zh: '这次', register: 'neutral', note: '名词/副词' },
  '早速': { pos: 'adv', reading: 'さっそく', zh: '立刻/马上', register: 'formal', note: '偏书面/礼貌副词，口语常说「すぐ」' },
  '誠に': { pos: 'adv', reading: 'まことに', zh: '实在是/非常（郑重）', register: 'formal', note: '正式道歉/致谢用语（誠に申し訳ありません）' },
  '大変': { pos: 'adv', reading: 'たいへん', zh: '非常/很', register: 'neutral', note: '也可作ナ形容词（大変なこと）' },
  'ご': { pos: 'aux', base: 'ご', zh: '尊他/美化前缀', register: 'formal', note: '接在汉语词（音读）前表尊敬或美化，如 ご確認、ご案内；和语词前多用「お」' },
  'ください': { pos: 'aux', base: 'くださる', zh: '请…（礼貌请求）', register: 'formal', note: '动词「くださる」的命令形，接在て形或名词后表礼貌请求（〜てください / ご確認ください）' },
  'なきゃ': { pos: 'aux', base: 'なければならない', zh: '必须/不得不（口语）', register: 'informal', note: 'なければ 的口语缩略，后省略 いけない/ならない（如 行かなきゃ）' },
  'なきゃいけない': { pos: 'aux', base: 'なければならない', zh: '必须/不得不（口语）', register: 'informal', note: '正式场合用「なければなりません」' },
  'お': { pos: 'aux', base: 'お', zh: '美化/尊敬前缀', register: 'formal', note: '接在和语词前，如 お水、お願い、お疲れ様' }
}
for (const [w, info] of Object.entries(SUPPLEMENT)) {
  put(w, { base: w, reading: w, morph: '', register: '', ...info }, true)
}

// 按首字分组的索引（组内按长度降序，保证最长匹配：如「ませんでした」先于「です」，「に際して」先于「に」）
const KEYS_BY_HEAD = new Map()
for (const k of DICT.keys()) {
  const h = k[0]
  if (!KEYS_BY_HEAD.has(h)) KEYS_BY_HEAD.set(h, [])
  KEYS_BY_HEAD.get(h).push(k)
}
for (const list of KEYS_BY_HEAD.values()) list.sort((a, b) => b.length - a.length)

/** 将「食べて + いる/ちゃう/ください」等て形+补助成分拆开，统一为「词干 + て + 补助成分」 */
function splitTeAux(tokens) {
  const out = []
  const TE_NEXT = /^(いる|います|いた|いました|る|しまう|しまった|ちゃう|ちゃった|じゃう|おく|おきます|とく|くる|きます|いく|ください|みる)$/
  for (let i = 0; i < tokens.length; i++) {
    const t = tokens[i]
    const next = tokens[i + 1]
    if (t.pos === 'verb' && t.t.endsWith('て') && t.t.length >= 2 && next && TE_NEXT.test(next.t)) {
      const head = t.t.slice(0, -1)
      out.push({ ...t, t: head, morph: '连用形词干', note: `${t.base} 的连用形词干（${t.t} 的て形词干部分）` })
      out.push({ t: 'て', pos: 'part', base: 'て', reading: 'て', zh: '接续助词', morph: 'て形', role: '助词', register: '', note: '接续助词て：连接动词词干与补助成分（ている/てしまう/てください等），表进行、完成或请求' })
      continue
    }
    out.push(t)
  }
  return out
}

/** 逐词打标签 + 助词推断句子成分 */
function guessRoles(tokens) {
  const words = tokens.filter((t) => t.pos !== 'punct')
  const TIME_WORDS = ['今日', '明日', '昨日', '毎朝', '毎日', '毎晩', '今', '先週', '来週', '去年', '今年', '週末']
  for (let i = 0; i < words.length; i++) {
    const t = words[i]
    if (TIME_WORDS.includes(t.base)) t.role = '时间状语'
    if (t.pos === 'part') {
      const prev = words[i - 1]
      const next = words[i + 1]
      const surface = t.t
      t.role = '助词'
      if (!prev) continue
      if (surface === 'は') {
        if (prev.pos !== 'part' && prev.pos !== 'aux') prev.role = '主题'
        t.note += '｜提示主题（已知信息或对比），可取代 が/を'
      } else if (surface === 'が') {
        if (prev.pos !== 'part' && prev.pos !== 'aux') prev.role = '主语'
        t.note += '｜标记动作/状态的主体（新信息或疑问词主语用 が）'
      } else if (surface === 'を') {
        if (prev.pos !== 'part') prev.role = '宾语'
        t.note += '｜标记他动词的宾语，或移动动词经过的场所'
      } else if (surface === 'に') {
        if (prev.pos !== 'part') prev.role = '补语(着点/时间/对象)'
        t.note += '｜标记存在/到达地点、具体时刻、动作对象或变化结果'
      } else if (surface === 'で') {
        if (prev.pos !== 'part') prev.role = '补语(场所/手段/原因)'
        t.note += '｜标记动作发生的场所、交通工具/手段或原因'
      } else if (surface === 'へ') {
        if (prev.pos !== 'part') prev.role = '补语(方向)'
        t.note += '｜标记移动方向（读作 え）'
      } else if (surface === 'と') {
        if (prev.pos === 'noun' || prev.pos === 'pron') {
          prev.role = '并列/引用'
          t.note += '｜名词并列（和）、共同动作对象（和…一起）或引用内容'
        }
      } else if (surface === 'も') {
        if (prev.pos !== 'part') prev.role = '主语/宾语(也)'
        t.note += '｜提示同类追加「也」，可取代 は/が/を'
      } else if (surface === 'の') {
        if (prev.pos !== 'part') prev.role = '连体修饰'
        t.note += '｜连接名词与名词（如 私の本）；也可作形式名词或句末确认语气'
      }
      if (next && next.pos === 'verb' && ['て', 'たら', 'ば', 'なら'].includes(surface)) t.role = '接续助词'
    }
    if (t.pos === 'verb' || t.pos === 'i_adj') {
      // 句末或接句末助词/助动词的用言 → 谓语
      const after = words.slice(i + 1)
      const isEnd = after.length === 0 || after.every((x) => x.pos === 'part' || x.pos === 'aux')
      if (isEnd && t.role === '—') t.role = '谓语'
    }
    if (t.pos === 'na_adj' && i === words.length - 1) t.role = '谓语词干'
  }
}

/** 分析整句：返回 { tokens, register, formalHits, informalHits, summary } */
export function analyzeSentence(text) {
  const raw = String(text || '').trim()
  if (!raw) return { tokens: [], register: 'neutral', formalHits: [], informalHits: [], summary: '' }

  const tokens = []
  let i = 0
  while (i < raw.length) {
    const ch = raw[i]
    if (/\s/.test(ch)) { i++; continue }
    if (isPunct(ch)) {
      tokens.push({ t: ch, pos: 'punct', base: ch, reading: '', zh: '', morph: '', role: '', register: '', note: '' })
      i++
      continue
    }
    // 数字 + 可选量词
    if (/[0-9０-９]/.test(ch)) {
      let j = i + 1
      while (j < raw.length && /[0-9０-９]/.test(raw[j])) j++
      if (j < raw.length && /[年月日時分秒回枚人個冊本匹杯才歳つ]/.test(raw[j])) j++
      const t = raw.slice(i, j)
      tokens.push({ t, pos: 'num', base: t, reading: '', zh: '数量词', morph: '', role: '数量修饰', register: '', note: '数词/量词，注意日语量词与音读训读变化' })
      i = j
      continue
    }

    // 最长匹配词典（按首字索引 + 单假名边界约束，避免「よろしく」「願い」被助词切碎）
    let matched = null
    const cands = KEYS_BY_HEAD.get(ch)
    if (cands) {
      for (const k of cands) {
        if (!raw.startsWith(k, i)) continue
        const prevWord = [...tokens].reverse().find((t) => t.pos !== 'punct')
        const afterCh = raw[i + k.length] || ''
        if (/^[぀-ゟ]$/.test(k)) {
          // 句末终助词（よ/ね/な/ぞ/わ/さ/ぜ/か）：后必须是标点或句尾
          if (['よ', 'ね', 'な', 'ぞ', 'わ', 'さ', 'ぜ', 'か'].includes(k)) {
            if (afterCh && !/^[。、！？!?」』）)\sねよなぞわさ]$/.test(afterCh)) continue
          } else if (['は', 'が', 'を', 'に', 'で', 'へ', 'と', 'も', 'の'].includes(k)) {
            // 格助词/提示助词：前面必须是独立词（名词/代词/用言/数量词），不能接在前缀「ご/お」后
            if (!prevWord || !['noun', 'pron', 'verb', 'i_adj', 'na_adj', 'num', 'interj'].includes(prevWord.pos)) continue
          } else {
            // 单假名动词词干（し/き/い/り 等）：前面须为名词（サ变词干）或接续成分，且后接助动词/助词
            if (k === 'し' && (!prevWord || prevWord.pos !== 'noun' || !/^(ます|ました|ません|ない|た|て|たい|そう)/.test(raw.slice(i + 1)))) continue
            if (['い', 'き', 'ぎ', 'み', 'び', 'に', 'ひ', 'り', 'ち'].includes(k)) continue
          }
        }
        matched = DICT.get(k)
        break
      }
    }
    if (matched) {
      tokens.push({ t: matched.surface, pos: matched.pos, base: matched.base, reading: matched.reading, zh: matched.zh, morph: matched.morph, role: '—', register: matched.register, note: matched.note })
      i += matched.surface.length
      continue
    }

    // 未命中：连续片假名 → 外来语名词
    if (isKatakana(ch)) {
      let j = i + 1
      while (j < raw.length && isKatakana(raw[j])) j++
      const t = raw.slice(i, j)
      tokens.push({ t, pos: 'noun', base: t, reading: katakanaToHiragana(t), zh: '', morph: '', role: '—', register: '', note: '片假名单词（外来语/拟声拟态词/强调写法，推测为名词）' })
      i = j
      continue
    }

    // 未命中：汉字词连同其送假名（如「願い」「輝く」「思い出す」中的未知词）聚合，避免拆成单字
    if (/[一-鿿㐀-䶿々]/.test(ch)) {
      let j = i + 1
      while (j < raw.length && /[一-鿿㐀-䶿々]/.test(raw[j])) j++
      // 吸收后续不属于独立助词/助动词的平假名（送假名）
      while (j < raw.length && /[぀-ゟ]/.test(raw[j])) {
        const cands2 = KEYS_BY_HEAD.get(raw[j])
        const isIndependent = cands2 && cands2.some((k) => k.length >= 2 && raw.startsWith(k, j))
        if (isIndependent || ['は', 'が', 'を', 'に', 'で', 'へ', 'と', 'も', 'の', 'て'].includes(raw[j])) break
        // う/く/ぐ/す/つ/ぬ/ぶ/む/る/い 作为词尾假名吸收进来
        j++
        if (/[うくぐすつぬぶむるい]$/.test(raw[j - 1])) break
      }
      const seg = raw.slice(i, j)
      let pos = 'noun'
      let morph = ''
      let note = '未命中词库的汉字词，暂按名词处理；若后接「する」则为サ变动词词干'
      if (/[うくぐすつぬぶむ]$/.test(seg)) {
        pos = 'verb'; morph = '辞书形(推测)'; note = '汉字+う段送假名，推测为动词辞书形'
      } else if (/る$/.test(seg)) {
        pos = 'verb'; morph = '辞书形(推测)'; note = '汉字+る，推测为一段或五段动词辞书形'
      } else if (/い$/.test(seg) && seg.length >= 2) {
        pos = 'i_adj'; morph = '辞书形(推测)'; note = '汉字+い，推测为イ形容词或形容词性名词'
      }
      tokens.push({ t: seg, pos, base: seg, reading: '', zh: '', morph, role: '—', register: '', note })
      i = j
      continue
    }

    // 未命中：按字符类型聚合（假名/字母）
    let j = i + 1
    const cls = (c) => /[一-鿿㐀-䶿々]/.test(c) ? 'k' : /[぀-ゟ]/.test(c) ? 'h' : /[a-zA-Z]/.test(c) ? 'r' : 'o'
    const c0 = cls(ch)
    while (j < raw.length && cls(raw[j]) === c0 && !DICT.has(raw[j])) j++
    const seg = raw.slice(i, j)
    let pos = 'unknown'
    let morph = ''
    let note = '未命中内置词库，请结合语境确认词性'
    let base = seg
    if (c0 === 'h') {
      if (/[うくぐすつぬぶむる]$/.test(seg)) {
        pos = 'verb'; morph = '辞书形(推测)'
        note = '词尾为う段/る，推测为动词辞书形'
      } else if (/[かきくけこしたちつてにひふへほみむめもよろ]い$/.test(seg) && seg.length >= 2) {
        pos = 'i_adj'; morph = '辞书形(推测)'
        note = '词尾为い，推测为イ形容词（注意形似い尾的名词）'
      } else {
        pos = 'noun'
        note = '假名书写的词（可能是动词活用尾/形式名词/副词），请结合前后助词判断'
      }
    } else if (c0 === 'k') {
      pos = 'noun'
      note = '汉字词，未命中词库，暂按名词处理；若后接「する」则为サ变动词词干'
    }
    tokens.push({ t: seg, pos, base, reading: '', zh: '', morph, role: '—', register: '', note })
    i = j
  }

  const splitTokens = splitTeAux(tokens)
  guessRoles(splitTokens)

  const formalHits = []
  const informalHits = []
  for (const tk of splitTokens) {
    if (tk.register === 'formal' && !formalHits.includes(tk.t)) formalHits.push(tk.t)
    if (tk.register === 'informal' && !informalHits.includes(tk.t)) informalHits.push(tk.t)
  }
  let register = 'neutral'
  if (formalHits.length > informalHits.length) register = 'formal'
  else if (informalHits.length > formalHits.length) register = 'informal'

  let summary = ''
  if (register === 'formal') {
    summary = `检测到正式/礼貌特征：${formalHits.join('、')}。适合商务沟通、对上级/陌生人表达、新闻与书面说明。`
  } else if (register === 'informal') {
    summary = `检测到口语特征：${informalHits.join('、')}。适合朋友、家人等亲近关系；对上级或正式书面建议改为 です・ます体。`
  } else {
    summary = '未出现明显敬体或口语缩略标记，属于普通体/中性表达（常用于歌词、标题、一般陈述或亲近的人之间）。'
  }
  return { tokens: splitTokens, register, formalHits, informalHits, summary }
}

/** 把数据库例句的 tokens JSON 解析为带颜色元数据的数组 */
export function parseCuratedTokens(jsonStr) {
  try {
    const arr = JSON.parse(jsonStr || '[]')
    return arr.map((t) => ({ ...t, meta: POS_META[t.pos] || POS_META.unknown }))
  } catch {
    return []
  }
}
