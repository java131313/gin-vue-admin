// 汉语拼音 → 日语片假名拼写引擎
// 用途：用日语片假名近似拼写汉字拼音（唐诗点读、任意汉字/拼音转换、四声标记）
import DICT from '@/assets/pinyin/char_pinyin.json'

const CHAR_MAP = DICT.chars || {}
const PHRASE_MAP = DICT.phrases || {}

// 带声调字符 → [基础字母, 声调(1~4)]
const TONE_MAP = {
  ā: ['a', 1], á: ['a', 2], ǎ: ['a', 3], à: ['a', 4],
  ē: ['e', 1], é: ['e', 2], ě: ['e', 3], è: ['e', 4],
  ī: ['i', 1], í: ['i', 2], ǐ: ['i', 3], ì: ['i', 4],
  ō: ['o', 1], ó: ['o', 2], ǒ: ['o', 3], ò: ['o', 4],
  ū: ['u', 1], ú: ['u', 2], ǔ: ['u', 3], ù: ['u', 4],
  ǖ: ['v', 1], ǘ: ['v', 2], ǚ: ['v', 3], ǜ: ['v', 4],
  ü: ['v', 0], ḿ: ['m', 2], ń: ['n', 2], ň: ['n', 3], ǹ: ['n', 4]
}

export const TONE_NAMES = ['轻声', '一声', '二声', '三声', '四声']
export const TONE_COLORS = ['#94a3b8', '#ef4444', '#f97316', '#22c55e', '#3b82f6']

/**
 * 拆解带声调拼音为 { raw, plain, initial, final, tone }
 * 例：chuáng → { plain: 'chuang', initial: 'ch', final: 'uang', tone: 2 }
 */
export function splitPinyin(syllable = '') {
  const raw = String(syllable).trim().toLowerCase()
  if (!raw) return { raw, plain: '', initial: '', final: '', tone: 0 }
  let tone = 0
  let plain = ''
  for (const ch of raw) {
    if (TONE_MAP[ch]) {
      plain += TONE_MAP[ch][0]
      if (TONE_MAP[ch][1] > 0) tone = TONE_MAP[ch][1]
    } else {
      plain += ch
    }
  }
  // 整体认读音节（zhi/chi/shi/ri/zi/ci/si/yi/wu/yu/ye/yue/yuan/yin/yun/ying）不拆声母
  const WHOLE = new Set(['zhi', 'chi', 'shi', 'ri', 'zi', 'ci', 'si', 'yi', 'wu', 'yu', 'ye', 'yue', 'yuan', 'yin', 'yun', 'ying'])
  if (WHOLE.has(plain)) {
    return { raw, plain, initial: '', final: plain, tone }
  }
  const m = plain.match(/^(zh|ch|sh|[bpmfdtnlgkhjqxrzcs])(.*)$/)
  if (m && m[2]) {
    return { raw, plain, initial: m[1], final: m[2], tone }
  }
  return { raw, plain, initial: '', final: plain, tone }
}

// 零声母韵母表记
const ZERO_INITIAL = {
  a: 'ア', o: 'オ', e: 'エ', ai: 'アイ', ei: 'エイ', ao: 'アオ', ou: 'オウ',
  an: 'アン', en: 'エン', ang: 'アン', eng: 'エン', er: 'アル', ong: 'オン'
}

// y / w 开头音节表记
const YW_MAP = {
  ya: 'ヤ', yao: 'ヤオ', yan: 'イエン', yang: 'ヤン', yo: 'ヨ',
  wa: 'ワ', wo: 'ウォ', wai: 'ワイ', wei: 'ウェイ', wan: 'ワン', wen: 'ウェン', wang: 'ワン', weng: 'ウォン'
}

// 声母 → 各韵母行片假名（参照日语外语音表记与中国语教材通行拼写）
const INITIAL_FINAL_KANA = {
  b: { a: 'バ', o: 'ボ', ai: 'バイ', ei: 'ベイ', ao: 'バオ', ou: 'ボウ', an: 'バン', en: 'ベン', ang: 'バン', eng: 'ベン', i: 'ビ', ie: 'ビエ', iao: 'ビアオ', ian: 'ビエン', in: 'ビン', ing: 'ビン', u: 'ブ' },
  p: { a: 'パ', o: 'ポ', ai: 'パイ', ei: 'ペイ', ao: 'パオ', ou: 'ポウ', an: 'パン', en: 'ペン', ang: 'パン', eng: 'ペン', i: 'ピ', ie: 'ピエ', iao: 'ピアオ', ian: 'ピエン', in: 'ピン', ing: 'ピン', u: 'プ' },
  m: { a: 'マ', o: 'モ', e: 'メ', ai: 'マイ', ei: 'メイ', ao: 'マオ', ou: 'モウ', an: 'マン', en: 'メン', ang: 'マン', eng: 'メン', i: 'ミ', ie: 'ミエ', iao: 'ミアオ', iu: 'ミウ', ian: 'ミエン', in: 'ミン', ing: 'ミン', u: 'ム' },
  f: { a: 'ファ', o: 'フォ', ai: 'ファイ', ei: 'フェイ', ao: 'ファオ', ou: 'フオウ', an: 'ファン', en: 'フェン', ang: 'ファン', eng: 'フェン', u: 'フ' },
  d: { a: 'ダ', e: 'デ', ai: 'ダイ', ei: 'デイ', ao: 'ダオ', ou: 'ドウ', an: 'ダン', en: 'デン', ang: 'ダン', eng: 'デン', ong: 'ドン', i: 'ディ', ie: 'ディエ', iao: 'ディアオ', iu: 'ディウ', ian: 'ディエン', ing: 'ディン', u: 'ドゥ', uo: 'ドゥオ', ui: 'ドゥイ', uan: 'ドゥアン', un: 'ドゥン' },
  t: { a: 'タ', e: 'テ', ai: 'タイ', ei: 'テイ', ao: 'タオ', ou: 'トウ', an: 'タン', en: 'テン', ang: 'タン', eng: 'テン', ong: 'トン', i: 'ティ', ie: 'ティエ', iao: 'ティアオ', ian: 'ティエン', ing: 'ティン', u: 'トゥ', uo: 'トゥオ', ui: 'トゥイ', uan: 'トゥアン', un: 'トゥン' },
  n: { a: 'ナ', e: 'ネ', ai: 'ナイ', ei: 'ネイ', ao: 'ナオ', ou: 'ノウ', an: 'ナン', en: 'ネン', ang: 'ナン', eng: 'ネン', ong: 'ノン', er: 'ヌアル', i: 'ニ', ia: 'ニヤ', ie: 'ニエ', iao: 'ニアオ', iu: 'ニウ', ian: 'ニエン', in: 'ニン', iang: 'ニヤン', ing: 'ニン', u: 'ヌ', uo: 'ヌオ', uan: 'ヌアン', v: 'ヌー', ve: 'ヌエ' },
  l: { a: 'ラ', e: 'レ', ai: 'ライ', ei: 'レイ', ao: 'ラオ', ou: 'ロウ', an: 'ラン', en: 'レン', ang: 'ラン', eng: 'レン', ong: 'ロン', i: 'リ', ia: 'リヤ', ie: 'リエ', iao: 'リアオ', iu: 'リウ', ian: 'リエン', in: 'リン', iang: 'リヤン', ing: 'リン', u: 'ル', ua: 'ルワ', uo: 'ルオ', ui: 'ルイ', uan: 'ルアン', un: 'ルン', v: 'リュー', ve: 'リュエ' },
  g: { a: 'ガ', e: 'ゲ', ai: 'ガイ', ei: 'ゲイ', ao: 'ガオ', ou: 'ゴウ', an: 'ガン', en: 'ゲン', ang: 'ガン', eng: 'ゲン', ong: 'ゴン', u: 'グ', ua: 'グワ', uo: 'グオ', uai: 'グワイ', ui: 'グイ', uan: 'グアン', un: 'グン', uang: 'グアン' },
  k: { a: 'カ', e: 'ケ', ai: 'カイ', ei: 'ケイ', ao: 'カオ', ou: 'コウ', an: 'カン', en: 'ケン', ang: 'カン', eng: 'ケン', ong: 'コン', u: 'ク', ua: 'クワ', uo: 'クオ', uai: 'クワイ', ui: 'クイ', uan: 'クアン', un: 'クン', uang: 'クアン' },
  h: { a: 'ハ', e: 'ヘ', ai: 'ハイ', ei: 'ヘイ', ao: 'ハオ', ou: 'ホウ', an: 'ハン', en: 'ヘン', ang: 'ハン', eng: 'ヘン', ong: 'ホン', u: 'フ', ua: 'フワ', uo: 'フオ', uai: 'フワイ', ui: 'フイ', uan: 'フアン', un: 'フン', uang: 'フアン' },
  j: { i: 'ジ', ia: 'ジヤ', ie: 'ジエ', iao: 'ジアオ', iu: 'ジウ', ian: 'ジエン', in: 'ジン', iang: 'ジヤン', ing: 'ジン', iong: 'ジョン', u: 'ジュ', ue: 'ジュエ', uan: 'ジュエン', un: 'ジュン' },
  q: { i: 'チ', ia: 'チヤ', ie: 'チエ', iao: 'チアオ', iu: 'チウ', ian: 'チエン', in: 'チン', iang: 'チヤン', ing: 'チン', iong: 'チョン', u: 'チュ', ue: 'チュエ', uan: 'チュエン', un: 'チュン' },
  x: { i: 'シ', ia: 'シヤ', ie: 'シエ', iao: 'シアオ', iu: 'シウ', ian: 'シエン', in: 'シン', iang: 'シヤン', ing: 'シン', iong: 'ション', u: 'シュ', ue: 'シュエ', uan: 'シュエン', un: 'シュン' },
  zh: { a: 'ジャ', e: 'ジャ', ai: 'ジャイ', ei: 'ジェイ', ao: 'ジャオ', ou: 'ジョウ', an: 'ジャン', en: 'ジェン', ang: 'ジャン', eng: 'ジェン', ong: 'ジョン', ua: 'ジュワ', uo: 'ジュオ', uai: 'ジュワイ', ui: 'ジュイ', uan: 'ジュアン', un: 'ジュン', uang: 'ジュアン' },
  ch: { a: 'チャ', e: 'チャ', ai: 'チャイ', ei: 'チェイ', ao: 'チャオ', ou: 'チョウ', an: 'チャン', en: 'チェン', ang: 'チャン', eng: 'チェン', ong: 'チョン', ua: 'チュワ', uo: 'チュオ', uai: 'チュワイ', ui: 'チュイ', uan: 'チュアン', un: 'チュン', uang: 'チュアン' },
  sh: { a: 'シャ', e: 'シャ', ai: 'シャイ', ei: 'シェイ', ao: 'シャオ', ou: 'ショウ', an: 'シャン', en: 'シェン', ang: 'シャン', eng: 'シェン', ong: 'ション', ua: 'シュワ', uo: 'シュオ', uai: 'シュワイ', ui: 'シュイ', uan: 'シュアン', un: 'シュン', uang: 'シュアン' },
  r: { e: 'ル', ao: 'ラオ', ou: 'ロウ', an: 'ラン', en: 'レン', ang: 'ラン', eng: 'レン', ong: 'ロン', u: 'ル', uo: 'ルオ', ui: 'ルイ', uan: 'ルアン', un: 'ルン' },
  z: { a: 'ザ', e: 'ズ', ai: 'ザイ', ei: 'ゼイ', ao: 'ザオ', ou: 'ゾウ', an: 'ザン', en: 'ゼン', ang: 'ザン', eng: 'ゼン', ong: 'ゾン', u: 'ズ', uo: 'ズオ', ui: 'ズイ', uan: 'ズアン', un: 'ズン' },
  c: { a: 'ツァ', e: 'ツ', ai: 'ツァイ', ei: 'ツェイ', ao: 'ツァオ', ou: 'ツォウ', an: 'ツァン', en: 'ツェン', ang: 'ツァン', eng: 'ツェン', ong: 'ツォン', u: 'ツ', uo: 'ツオ', ui: 'ツイ', uan: 'ツアン', un: 'ツン' },
  s: { a: 'サ', e: 'ス', ai: 'サイ', ei: 'セイ', ao: 'サオ', ou: 'ソウ', an: 'サン', en: 'セン', ang: 'サン', eng: 'セン', ong: 'ソン', u: 'ス', ua: 'スワ', uo: 'スオ', ui: 'スイ', uan: 'スアン', un: 'スン' }
}

const WHOLE_KANA = {
  zhi: 'ジ', chi: 'チ', shi: 'シ', ri: 'ル',
  zi: 'ズ', ci: 'ツ', si: 'ス',
  yi: 'イ', wu: 'ウ', yu: 'ユ',
  ye: 'イエ', yue: 'ユエ', yuan: 'ユエン',
  yin: 'イン', yun: 'ユン', ying: 'イン'
}

// 鼻音韵母与复合元音韵母（ai/ei/ao/ou/ie/ye/er 等）本身已含元音长度，不额外加「ー」
const NO_LONG_FINALS = new Set([
  'an', 'en', 'ang', 'eng', 'ong', 'in', 'un', 'uan', 'ian', 'iang', 'ing', 'iong', 'uen',
  'ai', 'ei', 'ao', 'ou', 'iu', 'iao', 'uai', 'ui', 'ie', 'ue', 'er', 've', 'ir', 'i', 'u', 'v'
].filter((f) => !['i', 'u', 'v'].includes(f)))
// 单韵母（a/o/e/i/u/v）在一、二声加「ー」，但 zhi/chi/shi/ri/zi/ci/si 等特殊韵母不加（i/u/v 在 j/q/x/y 后保留长音）

/**
 * 单个带调拼音 → 片假名
 * @param {string} syllable 带声调拼音，如 'chuáng'
 * @param {Object} [opts] { toneLong: boolean } 一、二声在非鼻音音节末尾加「ー」（默认 true）
 */
export function pinyinToKatakana(syllable, opts = {}) {
  const { toneLong = true } = opts
  const { plain, initial, final, tone } = splitPinyin(syllable)
  if (!plain) return ''
  let kana = ''
  if (!initial) {
    if (WHOLE_KANA[final]) kana = WHOLE_KANA[final]
    else if (YW_MAP[plain]) kana = YW_MAP[plain]
    else if (ZERO_INITIAL[final]) kana = ZERO_INITIAL[final]
    else kana = genericFinalKana(final)
  } else {
    const row = INITIAL_FINAL_KANA[initial]
    kana = (row && row[final]) || genericCombine(initial, final)
  }
  const WHOLE_SHORT = new Set(['zhi', 'chi', 'shi', 'ri', 'zi', 'ci', 'si'])
  if (
    toneLong && (tone === 1 || tone === 2) &&
    !NO_LONG_FINALS.has(final) && !WHOLE_SHORT.has(plain) &&
    !kana.endsWith('ン') && !kana.endsWith('ッ')
  ) {
    kana += 'ー'
  }
  return kana
}

// 通用韵母回退（处理罕见音节）
function genericFinalKana(final) {
  const table = {
    ia: 'イア', ie: 'イエ', iao: 'イアオ', iu: 'イウ', ian: 'イエン', iang: 'イアン', iong: 'イオン',
    ua: 'ウア', uo: 'ウオ', uai: 'ウアイ', ui: 'ウエイ', uan: 'ワン', uang: 'ワン', ueng: 'ウォン',
    ve: 'ユエ', van: 'ユエン', vn: 'ユン'
  }
  if (table[final]) return table[final]
  return final.split('').map((c) => ({ a: 'ア', o: 'オ', e: 'エ', i: 'イ', u: 'ウ', v: 'ユ' }[c] || '')).join('')
}

function genericCombine(initial, final) {
  const headMap = { zh: 'ジ', ch: 'チ', sh: 'シ', r: 'ル', z: 'ズ', c: 'ツ', s: 'ス', j: 'ジ', q: 'チ', x: 'シ' }
  const baseMap = { b: 'ブ', p: 'プ', m: 'ム', f: 'フ', d: 'ドゥ', t: 'トゥ', n: 'ヌ', l: 'ル', g: 'グ', k: 'ク', h: 'フ' }
  const vowelTail = { a: 'ア', o: 'オ', e: 'エ', ai: 'アイ', ei: 'エイ', ao: 'アオ', ou: 'オウ', an: 'アン', en: 'エン', ang: 'アン', eng: 'エン', ong: 'オン' }
  if (headMap[initial]) {
    if (final === 'i') return headMap[initial]
    if (vowelTail[final]) return headMap[initial] + vowelTail[final].slice(1)
  }
  if (baseMap[initial] && vowelTail[final]) return baseMap[initial].slice(0, -1) + vowelTail[final]
  return (baseMap[initial] || headMap[initial] || '') + genericFinalKana(final)
}

/** 拼音列表 → 片假名串（空格分隔） */
export function pinyinLineToKatakana(pinyinLine, opts = {}) {
  return String(pinyinLine || '').trim().split(/\s+/).filter(Boolean).map((p) => pinyinToKatakana(p, opts)).join(' ')
}

export function isChineseChar(ch) {
  return /[㐀-鿿]/.test(ch)
}

export function isPunctuation(ch) {
  return /[，。、；：？！“”‘’（）《》〈〉【】…—,.!?;:"'()\[\]]/.test(ch)
}

/**
 * 将原文 + 逐字拼音数组组装为逐字标注结构
 * chars: [{ c, p, k, tone, punct }]
 */
export function buildCharsFromPinyin(text, pinyinTokens, opts = {}) {
  const chars = []
  let pi = 0
  for (const ch of String(text || '')) {
    if (isChineseChar(ch)) {
      const p = pinyinTokens[pi++] || ''
      const { tone } = splitPinyin(p)
      chars.push({ c: ch, p, k: pinyinToKatakana(p, opts), tone, punct: false })
    } else {
      chars.push({ c: ch, p: '', k: ch, tone: 0, punct: true })
    }
  }
  return chars
}

/**
 * 任意中文文本 → 拼音草稿（最长词组优先匹配多音词，单字回退 GB2312 字典）
 * 返回 [{ c, p, k, tone, punct }]
 */
export function annotateChineseText(text, opts = {}) {
  const chars = []
  let i = 0
  const str = String(text || '')
  const phraseKeys = Object.keys(PHRASE_MAP).sort((a, b) => b.length - a.length)
  while (i < str.length) {
    const ch = str[i]
    if (!isChineseChar(ch)) {
      chars.push({ c: ch, p: '', k: ch, tone: 0, punct: true })
      i++
      continue
    }
    let matched = null
    for (const w of phraseKeys) {
      if (str.startsWith(w, i)) {
        matched = { word: w, pys: PHRASE_MAP[w].split(/\s+/) }
        break
      }
    }
    if (matched) {
      for (let j = 0; j < matched.word.length; j++) {
        const p = matched.pys[j] || CHAR_MAP[matched.word[j]] || ''
        chars.push({ c: matched.word[j], p, k: pinyinToKatakana(p, opts), tone: splitPinyin(p).tone, punct: false })
      }
      i += matched.word.length
    } else {
      const p = CHAR_MAP[ch] || ''
      chars.push({ c: ch, p, k: pinyinToKatakana(p, opts), tone: splitPinyin(p).tone, punct: false })
      i++
    }
  }
  return chars
}

/** 四声颜色样式 */
export function toneStyle(tone) {
  return { color: TONE_COLORS[tone] || TONE_COLORS[0] }
}
