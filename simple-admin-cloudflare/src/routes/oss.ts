// Sealos 对象存储代理 —— Cloudflare Workers 版（与本地 Go 版 /api/oss/* 行为一致）
//
// 前端只带本站 JWT；AccessKey/SecretKey 存 Workers Secrets（wrangler secret put），
// 由 Worker 做 AWS Signature Version 4 签名后转发到 Sealos S3。
import { Hono } from 'hono'
import type { Env } from '../core'

export const ossRoutes = new Hono<{ Bindings: Env }>()

const MAX_UPLOAD = 20 * 1024 * 1024 // 20MB
const EMPTY_SHA256 = 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855'
const te = new TextEncoder()

function ossConfig(env: Env) {
  const endpoint = (env.SEALOS_S3_ENDPOINT || 'https://objectstorageapi.bja.sealos.run').replace(/\/+$/, '')
  const bucket = env.SEALOS_S3_BUCKET || 'mpzfivcp-watchwonderful'
  const region = env.SEALOS_S3_REGION || 'us-east-1'
  const ak = env.SEALOS_S3_ACCESS_KEY || ''
  const sk = env.SEALOS_S3_SECRET_KEY || ''
  if (!ak || !sk) {
    throw new Error('服务端未配置 Sealos S3 密钥（SEALOS_S3_ACCESS_KEY / SEALOS_S3_SECRET_KEY），请用 wrangler secret put 配置')
  }
  return { endpoint, bucket, region, ak, sk }
}

// ---------- AWS Signature Version 4 ----------

function uriEncode(s: string, encodeSlash: boolean): string {
  const bytes = te.encode(s)
  let out = ''
  const HEX = '0123456789ABCDEF'
  for (const c of bytes) {
    const ch = String.fromCharCode(c)
    if ((c >= 65 && c <= 90) || (c >= 97 && c <= 122) || (c >= 48 && c <= 57) ||
        c === 45 || c === 95 || c === 46 || c === 126 || (c === 47 && !encodeSlash)) {
      out += ch
    } else {
      out += '%' + HEX[c >> 4] + HEX[c & 15]
    }
  }
  return out
}

function canonicalQuery(params: [string, string][]): string {
  const enc = params
    .map(([k, v]) => [uriEncode(k, true), uriEncode(v, true)] as [string, string])
    .sort((a, b) => (a[0] < b[0] ? -1 : a[0] > b[0] ? 1 : a[1] < b[1] ? -1 : a[1] > b[1] ? 1 : 0))
  return enc.map(([k, v]) => `${k}=${v}`).join('&')
}

async function sha256Hex(data: Uint8Array): Promise<string> {
  const buf = await crypto.subtle.digest('SHA-256', data)
  return [...new Uint8Array(buf)].map((b) => b.toString(16).padStart(2, '0')).join('')
}

async function hmac(key: Uint8Array, data: string): Promise<Uint8Array> {
  const k = await crypto.subtle.importKey('raw', key, { name: 'HMAC', hash: 'SHA-256' }, false, ['sign'])
  return new Uint8Array(await crypto.subtle.sign('HMAC', k, te.encode(data)))
}

async function signS3(
  env: Env,
  method: string,
  key: string,
  params: [string, string][],
  payload: Uint8Array | null,
  now = new Date()
): Promise<Request> {
  const { endpoint, bucket, region, ak, sk } = ossConfig(env)
  const host = new URL(endpoint).host
  const path = key ? `/${bucket}/${uriEncode(key, false)}` : `/${bucket}`
  const query = canonicalQuery(params)
  const payloadHash = payload && payload.byteLength > 0 ? await sha256Hex(payload) : EMPTY_SHA256

  const iso = now.toISOString().replace(/[:-]|\.\d{3}/g, '') // 20261212T080000Z
  const shortDate = iso.slice(0, 8)
  const signedHeaders = 'host;x-amz-content-sha256;x-amz-date'
  const canonicalHeaders = `host:${host}\nx-amz-content-sha256:${payloadHash}\nx-amz-date:${iso}\n`
  const canonicalRequest = [method, path, query, canonicalHeaders, signedHeaders, payloadHash].join('\n')

  const scope = `${shortDate}/${region}/s3/aws4_request`
  const stringToSign = ['AWS4-HMAC-SHA256', iso, scope, await sha256Hex(te.encode(canonicalRequest))].join('\n')

  let k: Uint8Array = te.encode('AWS4' + sk)
  k = await hmac(k, shortDate)
  k = await hmac(k, region)
  k = await hmac(k, 's3')
  k = await hmac(k, 'aws4_request')
  const sigBuf = await crypto.subtle.sign('HMAC', await crypto.subtle.importKey('raw', k, { name: 'HMAC', hash: 'SHA-256' }, false, ['sign']), te.encode(stringToSign))
  const signature = [...new Uint8Array(sigBuf)].map((b) => b.toString(16).padStart(2, '0')).join('')

  const headers: Record<string, string> = {
    host,
    'x-amz-content-sha256': payloadHash,
    'x-amz-date': iso,
    Authorization: `AWS4-HMAC-SHA256 Credential=${ak}/${scope}, SignedHeaders=${signedHeaders}, Signature=${signature}`
  }
  return new Request(`${endpoint}${path}${query ? '?' + query : ''}`, {
    method,
    headers,
    body: payload && payload.byteLength > 0 ? payload : undefined
  })
}

// ---------- 参数校验 ----------

function validKey(key: string, allowTrailingSlash: boolean): boolean {
  if (!key || key.length > 512 || key.startsWith('/') || key.includes('\\') || key.includes('\0')) return false
  if (!allowTrailingSlash && key.endsWith('/')) return false
  return !key.split('/').some((seg) => seg === '..' || seg === '.')
}

function fail(c: any, status: number, msg: string) {
  return c.json({ code: 7, msg, data: null }, status)
}

function handleErr(c: any, e: unknown) {
  const msg = e instanceof Error ? e.message : String(e)
  if (msg.includes('未配置 Sealos S3')) return fail(c, 503, msg)
  return fail(c, 502, msg)
}

// ---------- 路由 ----------

ossRoutes.get('/oss/list', async (c) => {
  try {
    const prefix = c.req.query('prefix') || ''
    const delimiter = c.req.query('delimiter') ?? '/'
    const token = c.req.query('continuation-token') || ''
    if (delimiter !== '' && delimiter !== '/') return fail(c, 400, 'delimiter 仅支持 / 或空')
    if (prefix && !validKey(prefix, true)) return fail(c, 400, '非法的目录前缀')
    const params: [string, string][] = [['list-type', '2']]
    if (delimiter) params.push(['delimiter', delimiter])
    if (prefix) params.push(['prefix', prefix])
    if (token) params.push(['continuation-token', token])
    const req = await signS3(c.env, 'GET', '', params, null)
    const resp = await fetch(req)
    const text = await resp.text()
    if (!resp.ok) return fail(c, 502, `Sealos 列举失败（HTTP ${resp.status}）：${text.slice(0, 300)}`)
    return new Response(text, { headers: { 'Content-Type': 'application/xml; charset=utf-8' } })
  } catch (e) {
    return handleErr(c, e)
  }
})

ossRoutes.get('/oss/object', async (c) => {
  try {
    const key = c.req.query('key') || ''
    if (!validKey(key, false)) return fail(c, 400, '非法的文件路径')
    const req = await signS3(c.env, 'GET', key, [], null)
    const resp = await fetch(req)
    if (resp.status === 404) return fail(c, 404, '文件不存在')
    if (!resp.ok && resp.status !== 206) {
      const text = await resp.text()
      return fail(c, 502, `Sealos 读取失败（HTTP ${resp.status}）：${text.slice(0, 300)}`)
    }
    const headers = new Headers()
    for (const h of ['Content-Type', 'Content-Length', 'Accept-Ranges', 'Content-Range', 'ETag', 'Last-Modified']) {
      const v = resp.headers.get(h)
      if (v) headers.set(h, v)
    }
    const ct = headers.get('Content-Type') || ''
    if (!ct || ct === 'binary/octet-stream') headers.set('Content-Type', guessMime(key))
    headers.set('Cache-Control', 'private, max-age=300')
    return new Response(resp.body, { status: resp.status, headers })
  } catch (e) {
    return handleErr(c, e)
  }
})

ossRoutes.put('/oss/object', async (c) => {
  try {
    const key = c.req.query('key') || ''
    if (!validKey(key, false)) return fail(c, 400, '非法的文件路径')
    const len = Number(c.req.header('content-length') || 0)
    if (len > MAX_UPLOAD) return fail(c, 413, '文件超过 20MB 限制')
    const buf = new Uint8Array(await c.req.arrayBuffer())
    if (buf.byteLength > MAX_UPLOAD) return fail(c, 413, '文件超过 20MB 限制')
    const req = await signS3(c.env, 'PUT', key, [], buf)
    req.headers.set('Content-Type', c.req.header('content-type') || 'application/octet-stream')
    const resp = await fetch(req)
    if (!resp.ok) {
      const text = await resp.text()
      return fail(c, 502, `Sealos 保存失败（HTTP ${resp.status}）：${text.slice(0, 300)}`)
    }
    return new Response(null, { status: 204 })
  } catch (e) {
    return handleErr(c, e)
  }
})

ossRoutes.delete('/oss/object', async (c) => {
  try {
    const key = c.req.query('key') || ''
    if (!validKey(key, false)) return fail(c, 400, '非法的文件路径')
    const req = await signS3(c.env, 'DELETE', key, [], null)
    const resp = await fetch(req)
    if (!resp.ok && resp.status !== 404) {
      const text = await resp.text()
      return fail(c, 502, `Sealos 删除失败（HTTP ${resp.status}）：${text.slice(0, 300)}`)
    }
    return new Response(null, { status: 204 })
  } catch (e) {
    return handleErr(c, e)
  }
})

function guessMime(key: string): string {
  const ext = (key.split('.').pop() || '').toLowerCase()
  const map: Record<string, string> = {
    png: 'image/png', jpg: 'image/jpeg', jpeg: 'image/jpeg', gif: 'image/gif', webp: 'image/webp', svg: 'image/svg+xml',
    mp3: 'audio/mpeg', wav: 'audio/wav', ogg: 'audio/ogg', flac: 'audio/flac', m4a: 'audio/mp4',
    pdf: 'application/pdf', json: 'application/json', md: 'text/markdown; charset=utf-8', txt: 'text/plain; charset=utf-8'
  }
  return map[ext] || 'application/octet-stream'
}
