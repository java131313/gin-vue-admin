// svgBuilder —— vite-auto-import-svg 的本地替代实现
//
// 原包已从 npm 下架（只剩安全占位版本），这里实现同等能力：
// 扫描给定目录下的 .svg 文件，转成 <symbol id="文件名"> 雪碧图，
// 通过 transformIndexHtml 内联注入 index.html，供 <use xlink:href="#id"> 使用。
//
// 命名规则与 global.js 的注册逻辑一致：
//   src/assets/icons/xxx.svg        → id: xxx
//   src/plugin/<name>/assets/icons/xxx.svg → id: <name>-xxx
import fs from 'node:fs'
import path from 'node:path'

// 递归收集目录下所有 .svg 文件
function walk(dir) {
  if (!fs.existsSync(dir)) return []
  const out = []
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    const full = path.join(dir, entry.name)
    if (entry.isDirectory()) out.push(...walk(full))
    else if (entry.name.endsWith('.svg')) out.push(full)
  }
  return out
}

// 从文件路径推导 symbol id（与 web/src/core/global.js 的前缀规则保持一致）
function symbolId(file) {
  const norm = file.replace(/\\/g, '/')
  const name = path.basename(norm, '.svg')
  const m = norm.match(/\/src\/plugin\/([^/]+)\//)
  return m ? `${m[1]}-${name}` : name
}

// 把 svg 内容转成 symbol：去掉 xml 声明/doctype，svg 标签换 symbol（保留 viewBox 等属性）
function toSymbol(file) {
  let svg = fs.readFileSync(file, 'utf-8')
  svg = svg
    .replace(/<\?xml[^>]*\?>/g, '')
    .replace(/<!DOCTYPE[^>]*>/g, '')
    .trim()
  const id = symbolId(file)
  const m = svg.match(/<svg([^>]*)>([\s\S]*)<\/svg>/i)
  if (!m) return ''
  const attrs = m[1].replace(/\s(xmlns|xmlns:xlink)="[^"]*"/g, '')
  return `<symbol id="${id}"${attrs}>${m[2]}</symbol>`
}

/**
 * @param {string[]} dirs 扫描目录（相对项目根，如 ['./src/plugin/', './src/assets/icons/']）
 * @returns {import('vite').Plugin}
 */
export function svgBuilder(dirs /*, base, outDir, assetsDir, mode */) {
  return {
    name: 'vite-plugin-svg-builder-local',
    transformIndexHtml: {
      order: 'pre',
      handler() {
        const symbols = []
        for (const dir of dirs) {
          for (const file of walk(path.resolve(process.cwd(), dir))) {
            const sym = toSymbol(file)
            if (sym) symbols.push(sym)
          }
        }
        if (!symbols.length) return []
        const sprite =
          `<svg xmlns="http://www.w3.org/2000/svg" style="position:absolute;width:0;height:0;overflow:hidden" aria-hidden="true">` +
          symbols.join('') +
          '</svg>'
        return [{ tag: 'div', attrs: { id: 'svg-sprite', style: 'display:none' }, children: sprite, injectTo: 'body-prepend' }]
      }
    }
  }
}
