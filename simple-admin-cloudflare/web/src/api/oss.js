// 对象存储代理客户端 —— 统一走本站后端 /api/oss/*（JWT 鉴权 + 服务端 S3 SigV4 签名）
//
// 不再由浏览器匿名直连 Sealos：避免桶未开放 ListBucket 导致 403，也避免密钥暴露在浏览器。
// 注意：这里用原生 fetch（而非 axios 实例），因为需要发送原始文本/二进制请求体并直接拿 ArrayBuffer。
import { getToken } from '@/utils/auth'

const API_BASE = '/api'

export const ossListUrl = (params = {}) => {
  const qs = new URLSearchParams()
  for (const [k, v] of Object.entries(params)) {
    if (v !== undefined && v !== null && v !== '') qs.set(k, v)
  }
  const s = qs.toString()
  return `${API_BASE}/oss/list${s ? '?' + s : ''}`
}

export const ossObjectUrl = (key) => `${API_BASE}/oss/object?key=${encodeURIComponent(key)}`

/** 带 JWT 的 OSS 请求；非 2xx 时尽量提取后端返回的错误信息 */
export async function ossFetch(url, options = {}) {
  const headers = { ...(options.headers || {}) }
  const token = getToken()
  if (token) headers.Authorization = `Bearer ${token}`
  const res = await fetch(url, { ...options, headers })
  if (!res.ok) {
    let msg = `HTTP ${res.status}`
    try {
      const j = await res.clone().json()
      if (j?.msg) msg = j.msg
    } catch {
      // 非 JSON 错误体，保留 HTTP 状态码
    }
    if (res.status === 401) msg = '登录已过期，请重新登录'
    throw new Error(msg)
  }
  // 双端鉴权中间件在令牌缺失/过期时返回 HTTP 200 + {code:401,msg}，这里统一转成异常
  if ((res.headers.get('Content-Type') || '').includes('application/json')) {
    const j = await res.clone().json().catch(() => null)
    if (j && typeof j.code === 'number' && j.code !== 0) {
      throw new Error(j.msg || '请求失败')
    }
  }
  return res
}
