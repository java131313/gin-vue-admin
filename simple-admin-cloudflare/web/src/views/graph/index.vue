<script setup>
// 知识图谱页面 —— 把「学习的主题与文章」生成总结图谱
//
// 为了好看与好切换：每个主题设计为一个 tab——
//   「全部」显示完整大图；点某个主题 tab 只渲染该主题的子图
//   （主题 → 分类 → 知识点/文章），节点少了图就清爽了。
// 数据一次加载（后端不动），tab 切换纯前端过滤，秒切无请求。
//
// 交互：滚轮缩放、拖拽节点、悬停看摘要、点击查看全文、图例过滤。
import { ref, computed, onMounted, onBeforeUnmount } from 'vue'
import * as echarts from 'echarts/core'
import { GraphChart } from 'echarts/charts'
import { TooltipComponent, LegendComponent } from 'echarts/components'
import { CanvasRenderer } from 'echarts/renderers'
import { getKnowledgeGraph } from '@/api/graph'

echarts.use([GraphChart, TooltipComponent, LegendComponent, CanvasRenderer])

const chartRef = ref(null)
const loading = ref(true)
const detail = ref(null)
const dialogVisible = ref(false)

const allNodes = ref([]) // 全量节点
const allLinks = ref([]) // 全量边
const activeTheme = ref('') // '' = 全部；否则为主题节点 id
const isMobile = ref(window.innerWidth <= 768) // 手机端：风格按小屏适配

let chart = null
let resizeHandler = null

// 节点分类（与后端 category 编号对应）
const CATEGORIES = [
  '🗺️ 学习地图',
  '📚 学习主题',
  '🏷️ 知识分类',
  '✅ 知识点·已掌握',
  '📌 知识点·学习中',
  '🇬🇧 英语文章',
  '🇯🇵 日语文章'
]

// 主题列表：category=1 的节点（自定义科目 + 学Golang + 阅读文章）
const themes = computed(() =>
  allNodes.value
    .filter((n) => n.category === 1)
    .map((n) => ({ id: n.id, name: n.name }))
)

// 过滤出某主题的子图：center + 主题 + 其分类 + 分类下的知识点/文章
// 叶子太多的分类只显示前 N 个（手机 10 / 桌面 20），其余聚合为「…还有 N 个」节点
function subGraph(themeId) {
  if (!themeId) return { nodes: allNodes.value, links: allLinks.value }
  const LEAF_LIMIT = isMobile.value ? 10 : 20
  const keep = new Set(['center', themeId])
  const extraNodes = []
  const extraLinks = []
  // 主题的直接子节点（知识分类/语言分类）
  const catIds = []
  allLinks.value.forEach((l) => {
    if (l.source === themeId) {
      keep.add(l.target)
      catIds.push(l.target)
    }
  })
  // 每个分类下的叶子：前 N 个正常显示，超出聚合
  catIds.forEach((catId) => {
    const children = allLinks.value.filter((l) => l.source === catId).map((l) => l.target)
    children.slice(0, LEAF_LIMIT).forEach((c) => keep.add(c))
    if (children.length > LEAF_LIMIT) {
      const aggId = `${catId}-more`
      extraNodes.push({
        id: aggId,
        name: `…还有 ${children.length - LEAF_LIMIT} 个`,
        category: 2,
        symbolSize: 14,
        value: `该分类共 ${children.length} 个条目，图中显示前 ${LEAF_LIMIT} 个`
      })
      extraLinks.push({ source: catId, target: aggId })
    }
  })
  return {
    nodes: [...allNodes.value.filter((n) => keep.has(n.id)), ...extraNodes],
    links: [...allLinks.value.filter((l) => keep.has(l.source) && keep.has(l.target)), ...extraLinks]
  }
}

// 当前主题下的节点数（tab 上显示）
const themeCount = computed(() => {
  if (!activeTheme.value) return allNodes.value.length
  return subGraph(activeTheme.value).nodes.length
})

function chartOption(nodes, links) {
  const isAll = !activeTheme.value
  const mobile = isMobile.value
  // 按节点数 + 端（手机/桌面）选风格：节点越多 zoom 越小；
  // 手机端 zoom 再降一档、字号更小、叶子标签隐藏（只留主题/分类文字，小屏才清爽）
  const n = nodes.length
  let zoom, repulsion, edge
  if (isAll) {
    zoom = mobile ? 0.55 : 0.85
    repulsion = 450
    edge = [70, 170]
  } else if (n <= 100) {
    zoom = mobile ? 0.8 : 1.15
    repulsion = 600
    edge = [80, 180]
  } else if (n <= 300) {
    zoom = mobile ? 0.5 : 0.75
    repulsion = 650
    edge = [70, 160]
  } else {
    zoom = mobile ? 0.35 : 0.5
    repulsion = 1500
    edge = [40, 90]
  }
  return {
    tooltip: {
      formatter: (p) => {
        if (p.data?.value) {
          const text = p.data.value.length > 150 ? p.data.value.slice(0, 150) + '…' : p.data.value
          return `<b>${p.name}</b><br/><span style="color:#999">${text}</span>`
        }
        return `<b>${p.name}</b>`
      }
    },
    legend: {
      data: CATEGORIES,
      bottom: 0,
      textStyle: { fontSize: 12 }
    },
    series: [
      {
        type: 'graph',
        layout: 'force',
        roam: true,
        draggable: true,
        focusNodeAdjacency: true,
        force: {
          repulsion: repulsion,
          edgeLength: edge,
          gravity: isAll ? 0.06 : 0.04,
          friction: 0.3,
          layoutAnimation: true
        },
        categories: CATEGORIES.map((name) => ({ name })),
        labelLayout: { hideOverlap: true },
        label: {
          show: true,
          fontSize: mobile ? 9 : 11,
          overflow: 'truncate',
          width: mobile ? 70 : 110,
          // 手机端只显示主题/分类文字（叶子只显示点，点击看详情）——小屏标签少才清爽
          formatter: (p) => (mobile && p.data.category > 2 ? '' : p.name)
        },
        scaleLimit: { min: 0.3, max: 5 },
        zoom: zoom,
        emphasis: {
          focus: 'adjacency',
          lineStyle: { width: 3 }
        },
        lineStyle: {
          color: 'source',
          opacity: 0.45,
          curveness: 0.05,
          width: 1.5
        },
        data: nodes,
        links: links
      }
    ]
  }
}

async function init() {
  const res = await getKnowledgeGraph()
  allNodes.value = res.data.nodes
  allLinks.value = res.data.links
  loading.value = false

  chart = echarts.init(chartRef.value)
  chart.setOption(chartOption(allNodes.value, allLinks.value))

  chart.on('click', (params) => {
    if (params.data?.value) {
      detail.value = { name: params.name, content: params.data.value }
      dialogVisible.value = true
    }
  })
}

// tab 切换：本地过滤重渲染（不重新请求）
function switchTheme(themeId) {
  activeTheme.value = themeId
  const { nodes, links } = subGraph(themeId)
  chart?.setOption(chartOption(nodes, links), { replaceMerge: ['series'] })
}

function onResize() {
  const wasMobile = isMobile.value
  isMobile.value = window.innerWidth <= 768
  chart?.resize()
  // 端切换（桌面↔手机）：按新端风格重渲染（聚合度/字号/zoom 不同）
  if (wasMobile !== isMobile.value && chart) {
    const { nodes, links } = subGraph(activeTheme.value)
    chart.setOption(chartOption(nodes, links), { replaceMerge: ['series'] })
  }
}

onMounted(init)
onBeforeUnmount(() => {
  window.removeEventListener('resize', onResize)
  chart?.dispose()
})
window.addEventListener('resize', onResize)
</script>

<template>
  <div v-loading="loading">
    <el-card shadow="never">
      <div class="graph-header">
        <h3 style="margin: 0">🗺️ 知识图谱</h3>
        <span class="tip">
          {{ activeTheme ? `当前主题 ${themeCount} 个节点` : '全部学习主题与文章的总览图' }} · 滚轮缩放 · 拖拽节点 · 悬停看摘要 · 点击查看全文
        </span>
      </div>

      <!-- 主题 tab：全部 + 每个主题一个 tab（为了好看与好切换） -->
      <div class="theme-tabs">
        <el-radio-group v-model="activeTheme" size="small" @change="switchTheme">
          <el-radio-button value="">🗺️ 全部</el-radio-button>
          <el-radio-button v-for="t in themes" :key="t.id" :value="t.id">{{ t.name }}</el-radio-button>
        </el-radio-group>
      </div>

      <!-- 图谱画布 -->
      <div ref="chartRef" class="graph-canvas"></div>
    </el-card>

    <!-- 节点详情 -->
    <el-dialog v-model="dialogVisible" :title="detail?.name" width="540px">
      <p class="detail-content">{{ detail?.content }}</p>
    </el-dialog>
  </div>
</template>

<style scoped>
.graph-header {
  display: flex;
  align-items: baseline;
  gap: 14px;
  margin-bottom: 10px;
}

.tip {
  color: #909399;
  font-size: 13px;
}

/* 主题 tab：可换行，移动端横向滚动 */
.theme-tabs {
  margin-bottom: 10px;
  padding-bottom: 10px;
  border-bottom: 1px solid #f0f0f0;
  overflow-x: auto;
}

.theme-tabs :deep(.el-radio-group) {
  display: inline-flex;
  flex-wrap: wrap;
  row-gap: 6px;
}

.graph-canvas {
  height: calc(100vh - 300px);
  min-height: 460px;
  width: 100%;
}

.detail-content {
  white-space: pre-wrap;
  line-height: 1.9;
  color: #606266;
  margin: 0;
}

/* 移动端：tab 不换行改横向滚动 */
@media (max-width: 768px) {
  .theme-tabs :deep(.el-radio-group) {
    flex-wrap: nowrap;
  }

  .graph-canvas {
    height: calc(100vh - 320px);
  }
}
</style>
