INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'OSI七层与TCP/IP四层', '两种分层模型的对应关系与记忆方法', '
## 两套分层模型

OSI 七层：物理层、数据链路层、网络层、传输层、会话层、表示层、应用层。TCP/IP 四层：网络接口层、网络层、传输层、应用层。实际互联网用的是 TCP/IP 模型，OSI 主要用于教学与面试。

## 对应关系

| OSI | TCP/IP | 代表协议 | PDU |
|---|---|---|---|
| 应用/表示/会话 | 应用层 | HTTP、DNS、FTP | 报文 |
| 传输层 | 传输层 | TCP、UDP | 段 |
| 网络层 | 网络层 | IP、ICMP、OSPF | 包 |
| 数据链路 | 网络接口层 | 以太网、ARP | 帧 |
| 物理层 | 网络接口层 | 网线、光纤 | 比特 |

**面试考点**：数据封装与解封装过程（每层加头/剥头）；会话层与表示层在 TCP/IP 中被并入应用层。
', '', '网络模型', '入门', 1 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'OSI七层与TCP/IP四层');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', '各层职责速览', '一张表看懂每层干什么', '
## 各层核心职责

- **物理层**：在介质上传输比特流，关注电压、速率、接口标准。
- **数据链路层**：相邻节点间成帧传输，MAC 寻址，CRC 差错检测，交换机工作于此。
- **网络层**：跨网络路由选择，IP 寻址，路由器工作于此，解决"去哪个网络"。
- **传输层**：端到端进程间通信，TCP 提供可靠有序字节流，UDP 提供尽力而为数据报。
- **应用层**：面向业务的协议，HTTP、DNS、SMTP、SSH 等。

## 常见坑

- 交换机只看 MAC 不看 IP（三层交换机除外）；路由器才看 IP。
- 各层职责正交：换传输层协议不影响 IP 层，这是分层设计的意义。
- 记一句话：**链路层管邻居，网络层管路径，传输层管进程**。
', '', '网络模型', '入门', 2 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = '各层职责速览');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'MAC地址与IP地址的区别', '二层与三层寻址的分工', '
## 核心区别

- **MAC 地址**：48 位，数据链路层使用，出厂烧录在网卡（可软件修改），只在**同一局域网**内有意义，标识"哪台设备"。
- **IP 地址**：32 位（IPv4），网络层使用，由网络管理员/ DHCP 分配，可跨网络路由，标识"网络中的位置"。

## 协同工作

通信时 IP 负责选路（最终目的地不变），MAC 负责每一跳的实体交付（每过一个路由器都重新 ARP 解析下一跳 MAC）。**源/目的 IP 全程不变，源/目的 MAC 每跳都变**——这是最重要的考点。

## 常见坑

跨网段访问时，帧的目的 MAC 填的是**默认网关**的 MAC，不是目标主机的 MAC。抓包看到"MAC 是网关的"完全正常。
', '', '网络模型', '入门', 3 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'MAC地址与IP地址的区别');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'ARP协议工作原理', 'IP 如何找到 MAC 地址', '
## 工作流程

1. 主机 A 要发数据给同网段主机 B，知道 B 的 IP 但不知道 MAC。
2. A 广播 ARP Request："谁的 IP 是 x.x.x.x？请告诉 A"。
3. B 单播回复 ARP Reply："我是，MAC 是 aa:bb:..."。
4. A 缓存映射到 ARP 表（有老化时间，Linux 默认几十秒到几分钟）。

## 要点与坑

- ARP 只在**同一广播域**有效；跨网段时解析的是网关的 MAC。
- **免费 ARP**：主机主动广播自己的 IP-MAC 映射，用于宣告和冲突检测。
- **ARP 欺骗**：伪造 Reply 冒充网关，实现中间人攻击；防御靠静态绑定/DAI。
- 抓包时 ARP 是排查"同网段不通"的第一步。
', '
# 查看本机 ARP 缓存表（macOS / Linux 通用）
arp -a
# Linux 更现代的方式
ip neigh show
# 清空 ARP 缓存（macOS 需 root）
sudo arp -d
# Linux 清空指定邻居
sudo ip neigh flush dev eth0
', 'ARP', '入门', 4 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'ARP协议工作原理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'ICMP协议与ping', 'ping 背后的协议与能说明什么', '
## ICMP 是什么

ICMP 是网络层控制报文协议，用于传递差错与控制信息：目标不可达（type 3）、超时（type 11）、回显请求/应答（type 8/0，即 ping）、重定向（type 5）等。

## ping 与 traceroute

- **ping**：发 Echo Request 收 Echo Reply，测连通性与 RTT。
- **traceroute**：故意把 TTL 从 1 开始递增，让每跳路由器回 ICMP 超时报文，从而画出路径。

## 常见误区

- ping 通 ≠ 服务正常：ICMP 只到网络层，应用可能已挂。
- ping 不通 ≠ 网络断：很多防火墙/云安全组默认禁 ICMP。
- RTT 高不一定是带宽小，可能是路由绕行或排队延迟。
', '
# 基本探测：发 4 个包看延迟与丢包
ping -c 4 example.com
# 指定包大小与发包间隔（测试大包链路）
ping -c 10 -s 1400 -i 0.2 example.com
# 持续 ping 并带时间戳（Linux 用 -D，macOS 无此选项）
ping -D example.com
', 'ICMP', '入门', 5 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'ICMP协议与ping');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'IP地址分类', 'ABCDE 五类地址与私有网段', '
## 五类地址

- **A 类**：1.0.0.0–126.0.0.0，默认掩码 /8，网络少主机多。
- **B 类**：128.0.0.0–191.255.0.0，默认 /16。
- **C 类**：192.0.0.0–223.255.255.0，默认 /24。
- **D 类**：224.0.0.0–239.255.255.255，组播。
- **E 类**：240.0.0.0 起，保留实验。

## 必记的私有与特殊地址

- 私有段：`10.0.0.0/8`、`172.16.0.0/12`、`192.168.0.0/16`（RFC 1918）。
- 环回：`127.0.0.0/8`，本机通信不过网卡。
- `0.0.0.0` 表示本机/任意地址；`255.255.255.255` 受限广播。

分类编址已被 CIDR 取代，但面试常考默认掩码与私有段判断。
', '', 'IP', '入门', 6 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'IP地址分类');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', '子网划分入门', '借位划分子网的计算方法', '
## 核心思想

从主机位借若干位作为子网位。例：把 `192.168.1.0/24` 平分成 4 个子网，借 2 位 → 每个子网 /26。

## 计算步骤

1. 确定需要多少个子网或每个子网多少主机。
2. 子网数：借 n 位可得 2^n 个子网；主机数：剩 m 位主机位，可用主机 = 2^m - 2（去掉网络地址和广播地址）。
3. /26 → 每子网 64 个地址、62 台可用主机：`.0/26`、`.64/26`、`.128/26`、`.192/26`。

## 常见坑

- 每个子网的网络地址与广播地址不可分配给主机。
- `/31` 用于点对点链路（RFC 3021，2 个地址都可用）；`/32` 是主机路由。
- 判断两 IP 是否同网段：各自与掩码做按位与，比较结果。
', '
# 用 ipcalc 验证子网计算（macOS: brew install ipcalc）
ipcalc 192.168.1.0/26
# 查看本机网卡 IP 与掩码
ifconfig en0        # macOS
ip addr show        # Linux
', '子网', '进阶', 7 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = '子网划分入门');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'CIDR无类域间路由', '用前缀长度取代地址分类', '
## 要点

CIDR 抛弃 A/B/C 分类，用"前缀长度"直接指明网络位数：`192.168.0.0/22` 表示前 22 位是网络位，包含 4 个 /24（1024 个地址），掩码 255.255.252.0。

## 两大收益

1. **灵活分配**：按需切块，缓解 IPv4 地址浪费。
2. **路由聚合**：把连续前缀合并成一条路由（如 4 个 /24 聚合成 /22），大幅减小骨干路由表。

## 关键规则

- **最长前缀匹配**：路由表有多条匹配时，选前缀最长（最具体）的那条。
- 聚合前提：地址连续且边界对齐，否则只能细分不能合并。
- ACL 里用的通配符掩码与 CIDR 掩码概念相反，别混淆。
', '', 'CIDR', '进阶', 8 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'CIDR无类域间路由');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'MTU与IP分片', '1500 字节限制引发的拆包', '
## 概念

以太网 MTU 默认 1500 字节（不含 14 字节以太网头）。IP 报文超过链路 MTU 且 DF=0 时会被分片，各片独立路由、目的端重组。

## 关键机制

- **DF 位**：禁止分片。DF=1 且超 MTU 时路由器丢弃并回 ICMP"需要分片"（type 3 code 4）。
- **PMTUD**：TCP 利用 DF + ICMP 探测路径最小 MTU，动态调整 MSS。
- **MSS** = MTU - 20（IP头） - 20（TCP头），以太网下通常 1460，握手时协商。

## 经典坑

VPN/隧道额外封装吃掉几十字节，而防火墙又拦了 ICMP 分片报文 → PMTUD 失效，表现为"能连上但一传大数据就卡死"。解法：调小接口 MSS 或修防火墙放行。
', '
# 用 DF 位探测路径 MTU（Linux：-M do 表示不分片）
ping -M do -s 1472 -c 3 example.com
# macOS：-D 表示设置 DF 位
ping -D -s 1472 -c 3 example.com
# 1472+28=1500；不通就逐步减小 1472 找到临界值
', 'MTU', '进阶', 9 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'MTU与IP分片');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'TCP首部结构', '20 字节固定头每个字段的意义', '
## 固定 20 字节字段

| 字段 | 长度 | 作用 |
|---|---|---|
| 源/目的端口 | 各2B | 标识进程 |
| 序号 seq | 4B | 本报文首字节的字节流编号 |
| 确认号 ack | 4B | 期望收到的下一字节 |
| 数据偏移 | 4bit | 首部长度 |
| 标志位 | 6bit | URG/ACK/PSH/RST/SYN/FIN |
| 窗口 | 2B | 接收方通告的窗口（流量控制） |
| 校验和 | 2B | 首部+数据校验 |
| 紧急指针 | 2B | 配合 URG |

## 选项字段

MSS、窗口扩大（Window Scale，突破 64KB 窗口）、时间戳（PAWS/算 RTT）、SACK（选择确认）。

**面试考点**：ack = seq + 收到字节数；SYN 和 FIN 各消耗一个序号，纯 ACK 不消耗。
', '', 'TCP', '进阶', 10 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'TCP首部结构');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', '三次握手详解', 'SYN/SYN-ACK/ACK 三步与队列', '
## 过程

1. 客户端发 `SYN(seq=x)`，进入 SYN_SENT。
2. 服务端回 `SYN(seq=y)+ACK(ack=x+1)`，进入 SYN_RCVD（半连接队列）。
3. 客户端发 `ACK(ack=y+1)`，双方进入 ESTABLISHED，连接进入 accept 全连接队列等应用 accept。

## 同步做的事

除同步初始序号外，还在选项里协商 MSS、窗口扩大、SACK、时间戳。

## 工程要点

- **SYN 洪泛**：攻击者只发 SYN 不回 ACK，打满半连接队列；防御用 `tcp_syncookies`。
- accept 队列满导致丢连接：`somaxconn` 与 backlog 要调大。
- 第二次握手把 SYN 与 ACK 合并，所以是三次而不是四次。
', '
# 抓三次握手（终端 1 抓包，终端 2 执行 curl 触发）
sudo tcpdump -i any -nn -c 6 ''tcp[tcpflags] & tcp-syn != 0''
# 终端 2：发起一次 TCP 连接
curl -s http://example.com > /dev/null
', 'TCP', '进阶', 11 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = '三次握手详解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', '为什么握手是三次', '两次握手为什么不能防历史连接', '
## 标准答案

三次握手的本质是**双方各自确认对方的发送与接收能力正常**，并同步双方初始序号。两次握手只能让服务端确认客户端能发、自己能收，无法让客户端确认服务端能发。

## 历史连接问题（关键论据）

客户端第一个 SYN 因拥塞滞留网络，客户端超时后重发新 SYN 并完成通信后断开。之后滞留的旧 SYN 才到达服务端：

- **两次握手**：服务端直接建立连接等待数据，但客户端根本不会发，资源被白白占用。
- **三次握手**：服务端回 SYN+ACK 后，客户端发现这不是自己发起的连接，回 RST 拒绝，资源不浪费。

一句话：第三次握手给客户端一个**否决过期连接**的机会。
', '', 'TCP', '进阶', 12 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = '为什么握手是三次');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', '四次挥手过程', '全双工关闭为什么要四步', '
## 过程

1. 主动方发 `FIN` → FIN_WAIT_1。
2. 被动方回 `ACK` → 主动方进 FIN_WAIT_2，被动方进 CLOSE_WAIT。
3. 被动方数据发完后发自己的 `FIN` → LAST_ACK。
4. 主动方回 `ACK` → TIME_WAIT（等 2MSL 后关闭），被动方直接关闭。

## 为什么是四次

TCP 全双工，两个方向独立关闭。收到 FIN 只表示对方不再发数据，己方可能还有数据没发完，所以 ACK 与己方的 FIN **通常不能合并**（间隔期间就是 CLOSE_WAIT）。若被动方恰好也没数据可发，ACK 与 FIN 可合并成三次。

## 考点

- 主动关闭方才进入 TIME_WAIT。
- 半关闭（half-close）：一方关闭发送方向后仍可接收。
', '', 'TCP', '进阶', 13 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = '四次挥手过程');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'TIME_WAIT状态详解', '主动关闭方的 2MSL 等待', '
## 是什么

主动关闭方发出最后一个 ACK 后进入 TIME_WAIT，持续 2MSL（Linux 固定 60 秒）才真正释放连接。

## 两个作用

1. **兜底重传**：最后一个 ACK 若丢失，被动方会超时重发 FIN，TIME_WAIT 期间本端还能再回 ACK；若直接关闭则会回 RST，导致对方报错。
2. **让迷途报文消逝**：等待足够长时间，让本次连接滞留网络的旧报文全部过期，避免污染四元组相同的新连接。

## 工程处理

高并发短连接客户端（爬虫、压测机、调用下游的代理）会产生大量 TIME_WAIT。正确姿势是**长连接/连接池**减少连接churn；`tcp_tw_reuse` 只对出站新连接安全可开；`tcp_tw_recycle` 在 NAT 下会误杀连接，内核已移除。
', '
# 统计各状态连接数（Linux）
ss -tan | awk ''NR>1{print $1}'' | sort | uniq -c | sort -rn
# TIME_WAIT 总数
ss -tan state time-wait | wc -l
# macOS 等价
netstat -an | grep -c TIME_WAIT
', 'TCP', '进阶', 14 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'TIME_WAIT状态详解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'CLOSE_WAIT排查', '收到 FIN 后应用没 close 的信号', '
## 含义

被动关闭方收到对方 FIN 并回了 ACK 后进入 CLOSE_WAIT，**直到应用程序调用 close()** 才离开。它与 TIME_WAIT 的本质区别：TIME_WAIT 有 60 秒超时自动消失，CLOSE_WAIT 没有超时，只能靠应用关闭。

## 大量 CLOSE_WAIT 说明什么

几乎一定是**应用 bug**：代码忘了关连接。常见来源：HTTP client 响应体没读完/没关、连接池泄漏、异常分支漏 close、协程泄漏。

## 排查套路

用 `ss -tanp state close-wait` 找到进程 → 核对代码中连接的获取与释放路径 → 检查文件描述符是否逼近上限（伴随 too many open files）。修复后 CLOSE_WAIT 应立即消失。
', '
# 找出 CLOSE_WAIT 连接及所属进程（Linux）
ss -tanp state close-wait
# macOS 等价
netstat -anv -p tcp | grep CLOSE_WAIT
# 看某进程持有的 TCP 连接数
lsof -p <PID> -a -i TCP | wc -l
', 'TCP', '进阶', 15 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'CLOSE_WAIT排查');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'TCP可靠传输机制', '序号、确认、重传、校验四件套', '
## 四大机制

1. **序号与确认**：每个字节有编号，接收方累计确认（ACK=n 表示 n 之前全收到），乱序包先缓存。
2. **超时重传**：RTO 根据 RTT 动态计算（加权平均+偏差），超时后指数退避重传。
3. **校验和**：首部+数据整体校验，错了直接丢弃等重传。
4. **流量/拥塞控制**：窗口机制防止过载（另开条目细讲）。

## 超时重传 vs 快速重传

超时重传等 RTO（慢）；快速重传收到 3 个重复 ACK 立即重发（快）。SACK 选项让接收方精确告知缺哪几块，发送方只补缺口，避免整窗重发。

## 考点

- 纯 ACK 不消耗序号；ACK 报文本身不需要被确认。
- TCP 保证的是**字节流**可靠有序，不保证消息边界。
', '', 'TCP', '进阶', 16 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'TCP可靠传输机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', '滑动窗口原理', '接收方通告窗口决定发送节奏', '
## 原理

发送方维护一个窗口：已发送未确认的字节可以继续发，收到 ACK 窗口右移。接收方在每个 ACK 里用窗口字段通告自己剩余缓冲（rwnd），实现**流量控制**。

## 关键细节

- 实际可用窗口 = min(rwnd 接收窗口, cwnd 拥塞窗口)。
- **累计确认**：ACK=1001 表示 1000 及以前的字节全部收到。
- **零窗口**：rwnd=0 时发送方停发，启动持续定时器（persist timer）定期发 1 字节零窗口探测，防止窗口更新报文丢失造成死锁。
- 窗口只有 16 位（最大 64KB），高带宽延迟积链路需要窗口扩大选项（Window Scale）。

## 估算公式

吞吐上限 ≈ 窗口大小 / RTT。窗口 64KB、RTT 100ms 时只有约 5MB/s——长肥管道必须开窗口扩大。
', '', 'TCP', '进阶', 17 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = '滑动窗口原理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', '流量控制与拥塞控制', '一个防压垮接收方一个防压垮网络', '
## 对比

| 维度 | 流量控制 | 拥塞控制 |
|---|---|---|
| 目的 | 防止压垮**接收方** | 防止压垮**网络** |
| 依据 | 接收方通告的 rwnd | 发送方根据丢包/延迟估算的 cwnd |
| 机制 | 滑动窗口 | 慢启动/拥塞避免/快重传/快恢复 |
| 可见性 | 写在报文窗口字段里 | 发送方内部状态，不上报文 |

## 关系

发送方实际能发多少 = min(rwnd, cwnd)。接收方缓冲再大，网络堵了也发不快；网络再空，接收方处理不过来也得停。

## 面试坑

- rwnd 由**接收方**填在报文里；cwnd 由**发送方**自己算，不传输。
- 拥塞信号传统上是丢包，新型算法（BBR）改用带宽与时延建模，丢包不再直接降速。
', '', 'TCP', '进阶', 18 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = '流量控制与拥塞控制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', '慢启动与拥塞避免', '指数增长与线性增长的切换', '
## 慢启动

cwnd 从一个较小初始值起步（Linux 默认 initcwnd=10 个 MSS），每收到一个 ACK cwnd 加一，即**每 RTT 翻倍**（指数增长）。名字"慢"是相对直接按通告窗口全速发而言。到达慢启动阈值 ssthresh 后转入拥塞避免。

## 拥塞避免

cwnd 每 RTT 只加 1 个 MSS（线性增长，AIMD 的加法增大），小心试探网络容量。

## 丢包时的动作

- **超时**：ssthresh = cwnd/2，cwnd 重置回初始值，重新慢启动（视为严重拥塞）。
- **3 个重复 ACK**：走快重传/快恢复（见下条），cwnd 减半即可。

## 演进

Linux 默认拥塞算法是 CUBIC（用三次函数替代线性增长，高带宽下收敛更快）；Google 的 BBR 另辟蹊径按带宽/RTT 建模。
', '', 'TCP', '进阶', 19 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = '慢启动与拥塞避免');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', '快重传与快恢复', '三个重复 ACK 触发的快速修复', '
## 快重传

接收方收到乱序段时立即对已收连续数据重复发 ACK。发送方收到 **3 个重复 ACK**，不等超时立刻重传缺失段——因为重复 ACK 说明网络仍通，只是个别包丢了。

## 快恢复

快重传后不回到慢启动：ssthresh = cwnd/2，cwnd = ssthresh（减半），直接进入拥塞避免线性增长。逻辑：能收到重复 ACK 证明大部分包都到了，只是轻度拥塞，没必要从零再来。

## 与超时的对比（重要）

| 事件 | 解读 | cwnd 动作 |
|---|---|---|
| 超时 | 严重拥塞，可能全堵 | 归零，重新慢启动 |
| 3 个重复 ACK | 轻度丢包，网络仍通 | 减半，快恢复 |

Tahoe 版本对两种事件都归零；Reno 起区分对待。配合 SACK 可一次补多个缺口。
', '', 'TCP', '进阶', 20 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = '快重传与快恢复');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'Nagle算法与延迟ACK', '小包合并与延迟确认的权衡', '
## Nagle 算法

连接上还有未确认数据时，新产生的小报文先缓存，凑够 MSS 或等到 ACK 再一起发。源于 Telnet 时代"一个键一个包"的浪费（1 字节数据 40 字节头）。降低小包数量、提升吞吐。

## 延迟 ACK

接收方收到数据不立刻 ACK，等最多 40ms，看有没有数据要捎带确认，减少纯 ACK 包。

## 二者叠加的坑

Nagle 在等小包的 ACK，延迟 ACK 在等要捎带的数据——互相等待造成 40ms 级卡顿，请求-响应式小报文应用（Redis、RPC、游戏同步）受害明显。

## 实践

对延迟敏感的服务端与客户端都设置 `TCP_NODELAY` 禁用 Nagle；TCP_QUICKACK 可关延迟 ACK。吞吐型大文件传输保留 Nagle 无妨。
', '', 'TCP', '进阶', 21 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'Nagle算法与延迟ACK');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'UDP的特点与适用场景', '无连接轻量协议的适用边界', '
## 特点

无连接、不保证可靠与顺序、无拥塞控制、首部仅 8 字节（源/目的端口、长度、校验和）、支持广播与组播。

## 适用场景

- **DNS 查询**：一问一答，重发成本低。
- **实时音视频/游戏**：丢一帧无所谓，重传反而增加延迟。
- **QUIC**：HTTP/3 在 UDP 上自建可靠传输，绕开 TCP 队头阻塞。
- DHCP、SNMP、NTP 等。

## 常见坑

- UDP 超 MTU 靠 IP 分片，任一片丢失整个报文作废，尽量控制报文大小；DNS 响应过大时用 TC 标志让客户端改走 TCP。
- 部分运营商/防火墙对 UDP 限速甚至封禁。
- "不可靠"不是缺点而是**把可靠性策略交给应用**的自由。
', '', 'UDP', '入门', 22 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'UDP的特点与适用场景');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'DNS解析完整流程', '从浏览器到根服务器的完整链路', '
## 完整链路

1. 浏览器 DNS 缓存 → 操作系统缓存与 hosts 文件。
2. 都没命中，问本地 DNS 服务器（运营商/114/223.5.5.5），客户端对它要求**递归**。
3. 本地 DNS 依次**迭代**询问：根服务器（全球 13 组）→ TLD 服务器（.com）→ 权威服务器。
4. 拿到 A 记录，按 TTL 逐级缓存后返回给客户端。

## 要点与坑

- 权威服务器给的 TTL 决定缓存时长；改 DNS 后"不生效"多半是旧缓存没过期。
- hosts 优先级高于 DNS，排查诡异解析先看 hosts。
- CDN 通过 CNAME 到调度域名实现就近分配。
- 排查顺序：dig 看结果 → dig @8.8.8.8 对比 → +trace 看链路断在哪。
', '
# 常规解析（看 status、answer、TTL）
dig example.com
# 从根服务器开始追踪完整迭代过程
dig +trace example.com
# 指定公共 DNS 对比结果
dig @8.8.8.8 example.com +short
', 'DNS', '入门', 23 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'DNS解析完整流程');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'DNS常见记录类型', 'A/AAAA/CNAME/MX 等速查', '
## 核心类型速查

| 类型 | 作用 |
|---|---|
| A | 域名 → IPv4 |
| AAAA | 域名 → IPv6 |
| CNAME | 别名 → 另一域名 |
| MX | 邮件服务器+优先级 |
| TXT | 文本（SPF、域名验证） |
| NS | 区域权威服务器 |
| PTR | IP 反解域名 |
| SOA | 区域起始授权信息 |

## 常见坑

- 同一名字**有 CNAME 就不能再有其他记录**，裸域名不能 CNAME 就是这个原因。
- CNAME 多一次解析跳转，链路变长；MX 必须指向 A 记录域名，不能直接写 IP。
', '
# 查询指定类型
dig example.com MX
dig example.com TXT
dig example.com NS +short
# 反向解析 IP → 域名
dig -x 8.8.8.8 +short
', 'DNS', '入门', 24 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'DNS常见记录类型');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'DNS递归与迭代查询', '客户端甩锅与服务器跑腿的区别', '
## 定义

- **递归查询**：客户端发给本地 DNS 的请求——"你必须给我最终答案，中间过程我不管"。本地 DNS 作为递归解析器代劳全程。
- **迭代查询**：本地 DNS 发给根/TLD/权威服务器的请求——"你知道多少告诉我多少，下一个该问谁指给我"。服务器只指路不代办。

## 记忆法

客户端对本地 DNS 是**递归**（甩锅），本地 DNS 对上游各服务器是**迭代**（亲自跑腿）。

## 延伸考点

- 递归解析器（114.114.114.114、8.8.8.8、223.5.5.5）承担全部查询与缓存压力，是 DNS 优化的关键环节。
- 递归服务器是缓存投毒、劫持的主要目标；DNSSEC 用签名保证应答真实性。
- dig 默认 RD=1（要求递归），权威服务器只提供迭代服务。
', '', 'DNS', '入门', 25 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'DNS递归与迭代查询');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'HTTP报文结构', '请求行、头部、空行、主体', '
## 结构

```
请求行:  GET /index.html HTTP/1.1
请求头:  Host: example.com
         (CRLF 空行)

状态行:  HTTP/1.1 200 OK
响应头:  Content-Length: 1234
         (CRLF 空行)
响应体:  ...
```

## 关键头部

- **Host**：HTTP/1.1 必需，用于虚拟主机。
- **Content-Length / Transfer-Encoding: chunked**：body 定界，互斥，共存是走私漏洞温床。
- **Content-Type**：body 的 MIME 类型。

## 考点

HTTP/1.x 是 CRLF 分隔的文本协议；keep-alive 靠 Content-Length/chunked 判断边界复用连接。
', '
# 查看完整请求与响应报文（-v 输出到 stderr）
curl -v http://example.com
# 只看响应头
curl -sI http://example.com
', 'HTTP', '入门', 26 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'HTTP报文结构');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'HTTP常见状态码', '1xx 到 5xx 必须记住的那些', '
## 必记状态码

- **2xx**：200 成功、201 已创建、204 无内容、206 部分内容（断点续传）。
- **3xx**：301 永久重定向（SEO 权重转移）、302 临时、304 缓存有效、307/308 保持原方法重定向。
- **4xx**：400 参数错、401 未认证、403 已认证但无权限、404 不存在、405 方法不允许、408 请求超时、409 冲突、429 限流。
- **5xx**：500 服务器内部错、501 未实现、502 网关拿到上游无效响应、503 服务不可用（过载/维护）、504 网关等上游超时。

## 高频辨析

- **301 vs 302**：永久 vs 临时，浏览器对 301 会强缓存。
- **401 vs 403**：没登录 vs 登录了但没权限。
- **502 vs 504**：上游返回错误响应 vs 上游超时未响应。
', '', 'HTTP', '入门', 27 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'HTTP常见状态码');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'HTTP方法语义', 'GET/POST/PUT/DELETE 的语义', '
## 方法语义

- **GET**：获取资源。安全（不修改状态）、幂等、可缓存，参数在 URL，长度受浏览器/服务器限制。
- **POST**：创建资源/提交数据。非幂等，重复提交可能产生多条记录。
- **PUT**：全量更新（整体替换）。幂等，重试安全。
- **PATCH**：部分更新。
- **DELETE**：删除。幂等。
- **HEAD**：只要响应头不要 body，用于探活/查头部。
- **OPTIONS**：询问支持的方法，CORS 预检也用它。

## 幂等性的意义

幂等方法在网络超时后可以**放心重试**，非幂等的 POST 需要业务层做去重（如幂等键）。网关与重试中间件的行为都依赖这个语义。

## 坑

GET 带 body 语义未定义，部分服务器/代理会直接忽略或报错，别这么用。
', '', 'HTTP', '入门', 28 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'HTTP方法语义');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'HTTP强缓存', 'max-age 命中就不发请求', '
## 机制

强缓存命中时浏览器**完全不发请求**，直接使用本地副本（DevTools 显示 from memory/disk cache），服务器无感知。

## 两个头

- **Cache-Control: max-age=秒**（HTTP/1.1，优先级高）：相对时间，不受客户端时钟影响。
- **Expires**（HTTP/1.0）：绝对时间，客户端时钟不准就失效，已被 max-age 取代。

## 易混指令辨析

- `no-cache`：**不是不缓存**，而是每次使用前必须向服务器验证（走协商缓存）。
- `no-store`：真不缓存，敏感页面用它。
- `max-age=0`：立即过期，效果接近 no-cache。

## 命中判断

以响应的 Date 为基准，当前时间 - Date < max-age 即新鲜。刷新页面（F5）浏览器会绕过强缓存发验证请求。
', '
# 查看缓存相关响应头
curl -sI http://example.com | grep -iE ''cache-control|expires|etag|last-modified''
# 模拟过期后强制验证
curl -sI -H ''Cache-Control: no-cache'' http://example.com
', 'HTTP缓存', '进阶', 29 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'HTTP强缓存');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'HTTP协商缓存', 'ETag 与 Last-Modified 验证', '
## 机制

强缓存过期后，浏览器带"验证器"发请求问服务器资源变了没，没变返回 **304 Not Modified**（无 body，省流量），变了返回 200 新内容。

## 两组验证器

| 请求头 | 响应头 | 精度 | 问题 |
|---|---|---|---|
| If-Modified-Since | Last-Modified | 秒级 | mtime 变了内容没变会误判 |
| If-None-Match | ETag | 内容指纹 | 更精确，**优先使用** |

## 细节与坑

- ETag 分强/弱：`W/` 前缀是弱 ETag，只保证语义等价，不能用于 Range 强校验。
- 多机部署时各机器 ETag 算法要一致（如按 inode 生成的 ETag 换台机器就失效，304 命中率暴跌）。
- 验证顺序：先看强缓存，再协商缓存；都失效才真正下载。
', '
# 带 ETag 验证（服务器若没变化应返回 304）
curl -sI -H ''If-None-Match: "v1-abc123"'' http://example.com
# 带 Last-Modified 验证
curl -sI -H ''If-Modified-Since: Wed, 21 Oct 2015 07:28:00 GMT'' http://example.com
', 'HTTP缓存', '进阶', 30 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'HTTP协商缓存');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'Cookie机制详解', 'Set-Cookie 与关键属性', '
## 工作方式

服务器用 `Set-Cookie` 种下，浏览器之后对同域请求自动携带。用于登录态，但自动携带会被 CSRF 利用。

## 关键属性

- **Domain/Path**：作用范围；`Domain=.example.com` 可共享给子域。
- **Expires/Max-Age**：有效期，不设则为会话级。
- **HttpOnly**：禁止 JS 读取，缓解 XSS 窃取会话。
- **Secure**：仅 HTTPS 传输。
- **SameSite**：Strict/Lax/None 控制跨站携带，防 CSRF；`None` 必须搭配 `Secure`。

## 坑

- Cookie 单条约 4KB 上限。
- 跨子域共享用 Domain；跨站共享受 SameSite 限制。
- 每次请求都携带，静态资源应使用无 Cookie 的独立域名。
', '
# 保存并携带 Cookie 访问（模拟登录态）
curl -c cookies.txt -b cookies.txt -v http://example.com
# 手动指定 Cookie 头
curl -H ''Cookie: session=abc123'' http://example.com
', 'Cookie', '入门', 31 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'Cookie机制详解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'Session与Token对比', '有状态与无状态认证选型', '
## 对比

| 维度 | Session | Token（JWT） |
|---|---|---|
| 状态 | 服务端存储（内存/Redis） | 自包含，服务端无状态 |
| 扩展性 | 集群需共享 session | 天然水平扩展 |
| 主动失效 | 删记录即可 | 困难（短过期+refresh token） |
| 传输 | Cookie 自动携带 | 通常放 Authorization 头 |
| CSRF | 受 Cookie 自动携带影响 | 放 header 天然免疫 |

## JWT 要点

payload 只是 **Base64 编码不是加密**，别放敏感信息；签名保证不可篡改。

## 选型

单体/后台用 Session 简单可控；开放 API、微服务倾向 Token。常混用：Token 认证，Redis 管权限与踢人。
', '', '认证', '进阶', 32 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'Session与Token对比');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'HTTPS握手流程', '随机数、证书、密钥交换三步走', '
## TLS 1.2 握手（RSA 密钥交换版）

1. **ClientHello**：支持的 TLS 版本、随机数1、密码套件列表、SNI。
2. **ServerHello + Certificate**：选定套件、随机数2，发送证书。
3. 客户端验证证书（链、有效期、域名），生成 **Pre-Master Secret**，用证书公钥加密发给服务器。
4. 双方用 随机数1+随机数2+PMS 算出**会话密钥**（对称），互发 Finished 验证握手完整性。

## 要点

- 非对称只用于**交换密钥与验身份**，之后用对称加密（AES），因为对称快几个数量级。
- RSA 密钥交换无前向安全性，主流已改用 **ECDHE**（私钥泄露不影响历史会话）。
- HTTPS = HTTP over TLS，默认 443；SNI 让单 IP 按域名提供不同证书。
', '
# 查看握手全过程、协商的套件与证书
openssl s_client -connect example.com:443 -servername example.com < /dev/null
# 快速看证书有效期与主题
echo | openssl s_client -connect example.com:443 2>/dev/null | openssl x509 -noout -dates -subject
', 'HTTPS', '进阶', 33 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'HTTPS握手流程');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'TLS证书链验证', '从根 CA 到站点证书的验证链', '
## 信任链

站点证书 ← 中间 CA 证书 ← 根 CA 证书。根证书预置在操作系统/浏览器信任库中，中间证书应由服务器在握手时一并下发。

## 验证步骤

1. 沿链逐级用上级公钥验签，直到命中本地信任的根。
2. 检查有效期（notBefore/notAfter）。
3. 检查域名匹配（CN/SAN，含泛域名规则）。
4. 吊销检查：CRL 或 OCSP。

## 高频坑

- **服务器漏配中间证书**：桌面浏览器能自动补链所以正常，但 Android、Java、curl 会报 "unable to get local issuer certificate"。
- 自签名证书不在信任库，报"证书不受信任"。
- 域名不匹配（证书是 a.com 访问 b.com）报 hostname mismatch。
', '
# 查看服务器下发的完整证书链
openssl s_client -connect example.com:443 -showcerts < /dev/null 2>/dev/null | grep -E ''s:|i:''
# 校验本地证书文件细节
openssl x509 -in cert.pem -noout -text | less
', 'TLS', '进阶', 34 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'TLS证书链验证');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', '对称与非对称加密', 'AES 与 RSA 各自的角色', '
## 对比

| 维度 | 对称加密 | 非对称加密 |
|---|---|---|
| 密钥 | 加解密同一把 | 公钥公开、私钥保密 |
| 速度 | 快（AES-NI 硬件加速） | 慢 2-3 个数量级 |
| 代表算法 | AES、ChaCha20 | RSA、ECC |
| 解决问题 | 大数据加密 | 密钥分发、数字签名、身份认证 |

## HTTPS 的混合用法

握手阶段用非对称（证书验身份 + ECDHE/RSA 交换出会话密钥），之后全部通信用对称加密——各取所长。

## 相关概念辨析

- **哈希（SHA-256）不是加密**：单向不可逆，用于完整性校验、密码存储（要加盐）。
- **数字签名** = 私钥对哈希加密，提供身份认证 + 防抵赖 + 防篡改。
- 前向安全性：每次会话用临时密钥（ECDHE），长期私钥泄露不波及历史会话。
', '', '加密', '入门', 35 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = '对称与非对称加密');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'HTTP长连接', 'keep-alive 复用与队头阻塞', '
## 演进

HTTP/1.0 默认短连接：每个请求都重新 TCP 握手，开销大。HTTP/1.1 默认 **keep-alive** 长连接：一个 TCP 连接串行复用多个请求，省握手、省慢启动。

## 要点

- 复用是**串行**的：前一个响应没读完不能发下一个（应用层队头阻塞）。浏览器靠对同一域名开 6 个并发连接缓解。
- HTTP/1.1 的 pipelining（不等响应连续发请求）因队头阻塞严重，浏览器默认关闭。
- 服务端可配空闲超时与最大请求数（Nginx `keepalive_timeout`、`keepalive_requests`）。
- `Connection: close` 显式要求用完即关。

## 与 HTTP/2 的关系

HTTP/2 用多路复用把"串行复用"升级为"并行复用"，才真正解决应用层队头阻塞。
', '
# 一条命令发两个请求，观察是否复用连接（输出 "Re-using existing connection"）
curl -v http://example.com/a http://example.com/b 2>&1 | grep -iE ''re-using|connection #''
# 明确要求关闭连接
curl -s -H ''Connection: close'' -o /dev/null -w ''%{http_code}\n'' http://example.com
', 'HTTP', '进阶', 36 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'HTTP长连接');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', 'WebSocket握手过程', 'Upgrade 头把 HTTP 升级成 WS', '
## 握手流程

WS 借用 HTTP/1.1 升级机制：

1. 客户端发 HTTP 请求，带 `Upgrade: websocket`、`Connection: Upgrade`、`Sec-WebSocket-Key`（随机 Base64）、`Sec-WebSocket-Version: 13`。
2. 服务端回 **101 Switching Protocols**，带 `Sec-WebSocket-Accept`=Base64(SHA1(Key+固定GUID))，证明服务端真懂 WS。
3. 之后该连接切换为 WS 帧协议，全双工通信。

## 要点

- `ws://` 走 80，`wss://` 走 443（TLS 之上）。
- 帧头最小 2 字节，开销小于轮询。
- **Nginx 反代必须转发 Upgrade/Connection 头**，否则握手失败——生产最常见坑。
', '
# 手动模拟 WebSocket 握手，观察是否返回 101
curl -i -N -H ''Connection: Upgrade'' -H ''Upgrade: websocket'' \
  -H ''Sec-WebSocket-Key: dGhlIHNhbXBsZSBub25jZQ=='' -H ''Sec-WebSocket-Version: 13'' \
  http://127.0.0.1:8080/ws
', 'WebSocket', '进阶', 37 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = 'WebSocket握手过程');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', '跨域与CORS基础', '同源策略与预检请求', '
## 同源策略

协议+域名+端口相同才同源。跨源时浏览器**发出请求但拦截响应**，curl/服务端不受此限。

## 两类请求

- **简单请求**：GET/POST/HEAD 且表单类 Content-Type。直接发送，响应带匹配的 `Access-Control-Allow-Origin` 才放行。
- **非简单请求**（PUT/自定义头/JSON）：先发 **OPTIONS 预检**，批准后才发真实请求。

## 携带凭证

带 Cookie 需响应 `Access-Control-Allow-Credentials: true`，且 `Allow-Origin` **不能是 `*`**。

## 解决方案

CORS 响应头、开发期代理、生产 Nginx 反代、JSONP（过时）。
', '
# 模拟跨域简单请求，看响应是否带 Allow-Origin
curl -sI -H ''Origin: https://foo.com'' http://api.example.com/data
# 模拟预检请求
curl -sI -X OPTIONS -H ''Origin: https://foo.com'' \
  -H ''Access-Control-Request-Method: PUT'' \
  -H ''Access-Control-Request-Headers: content-type'' \
  http://api.example.com/data
', 'CORS', '进阶', 38 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = '跨域与CORS基础');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', '一次HTTP请求的完整旅程', '把各层知识串成一条线', '
## 旅程分解

1. **解析 URL**，浏览器查 DNS 缓存。
2. **DNS 解析**：递归问本地 DNS 拿到服务器 IP。
3. **建立连接**：TCP 三次握手（HTTPS 再加 TLS 握手）。
4. **发送请求**：应用层 HTTP 报文 → TCP 分段 → IP 打包 → 链路层成帧。
5. **逐跳转发**：每过一台路由器查路由表、ARP 解析下一跳 MAC、TTL 减 1；出内网经 NAT 改写地址。
6. **服务器处理**：反向代理 → 应用 → 返回响应。
7. **浏览器渲染**，连接进入 keep-alive 复用或四次挥手关闭。

## 面试用法

这是经典开放题，按"DNS → TCP → TLS → HTTP → 路由/NAT → 渲染"的顺序逐层展开，每层都能深挖（握手细节、缓存、HTTPS），主动引导话题到熟悉领域。
', '', '综合', '入门', 39 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = '一次HTTP请求的完整旅程');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'basics', '常见网络设备工作层次', 'Hub/交换机/路由器各在哪层', '
## 设备与层次

- **集线器 Hub**：物理层。收到信号无脑广播到所有端口，共享冲突域，已淘汰。
- **交换机 Switch**：数据链路层。学习源 MAC 建表，按目的 MAC 转发，未知/广播才泛洪。每个端口一个冲突域，但**整个交换机一个广播域**。
- **路由器 Router**：网络层。按路由表转发 IP 包，隔离广播域，每个接口一个广播域。
- **三层交换机**：二层交换 + 三层路由一体，企业网 VLAN 间路由常用。
- **防火墙**：L3-L7 都有（包过滤/状态检测/应用层网关）。
- **负载均衡**：L4（按 IP+端口）或 L7（按 URL/域名）。

## 面试题

"交换机划分几个广播域？"——不划分，一个；要隔离广播用 VLAN 或路由器。
', '', '网络设备', '入门', 40 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'basics' AND title = '常见网络设备工作层次');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'HTTP/2多路复用', '一个连接并发多个请求', '
## 解决的问题

HTTP/1.1 长连接同一时刻只能跑一个请求（应用层队头阻塞），浏览器靠 6 个并发连接硬撑，连接多、握手多、头部重复。

## 核心机制

HTTP/2 把报文切成**二进制帧**，每个帧带 stream id，同一 TCP 连接上多个流的帧可以**交错传输**，接收端按 stream id 重组——请求/响应真正并行。头部改用 HPACK 压缩，报文从文本变二进制。

## 遗留问题

TCP 层队头阻塞依然存在：一个 TCP 段丢失，所有流的后续帧都得等它重传。网络质量差时 HTTP/2 未必比 1.1 快，这正是 HTTP/3 改用 QUIC/UDP 的动机。

## 其他特性

流优先级、每流独立流控、服务端推送（见下条）。
', '
# 验证站点是否支持 HTTP/2
curl -sI --http2 https://example.com | head -3
# 查看 TLS 握手 ALPN 协商结果
openssl s_client -connect example.com:443 -alpn h2 < /dev/null 2>/dev/null | grep -i ''alpn''
', 'HTTP/2', '进阶', 1 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'HTTP/2多路复用');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'HTTP/2头部压缩HPACK', '静态表+动态表+Huffman', '
## 为什么需要

HTTP/1.x 头部是纯文本，Cookie、User-Agent 等每次请求重复携带，一个请求头部动辄几百字节，移动网络下开销显著。

## HPACK 三件套

1. **静态表**：61 个常见头部（:method: GET、:status: 200 等）预定义索引，命中只传 1 字节索引号。
2. **动态表**：连接级字典，双方同步维护——出现过的头部加入表中，之后重复出现只发索引。表大小可协商（影响内存）。
3. **Huffman 编码**：字面量值再压缩一层。

## 为什么不用 gzip

CRIME 类攻击可通过压缩后长度变化逐字节推测秘密（如 Cookie），压缩把秘密与攻击者输入混在一起就泄露信息。HPACK 设计上避免了"秘密+攻击者可控数据混合压缩"的模式。
', '', 'HTTP/2', '高级', 2 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'HTTP/2头部压缩HPACK');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'HTTP/2服务端推送', '服务器主动推资源及其现状', '
## 原理

浏览器请求 HTML 时，服务器通过 **PUSH_PROMISE 帧**预告"我要推一个 CSS 给你"，随后不等请求直接把关联资源推过来，省去"解析 HTML → 再发请求"的往返。

## 现实困境

- 服务器**不知道浏览器缓存里已有什么**，容易重复推送浪费带宽。
- 推送资源的选择依赖人工配置，难以精准。
- CDN 与浏览器支持参差不齐。

## 现状

Chrome 已移除对 HTTP/2 Server Push 的支持（使用率过低）。HTTP/3 保留了推送机制但实际使用同样稀少。现代替代方案：**103 Early Hints** 状态码 + `Link: rel=preload` 头，让浏览器尽早发起自己的请求，控制权留在客户端。
', '', 'HTTP/2', '进阶', 3 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'HTTP/2服务端推送');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'HTTP/3与QUIC', '基于 UDP 的新一代传输', '
## 架构

HTTP/3 = HTTP 语义跑在 QUIC 上，QUIC 基于 **UDP** 在用户态实现可靠传输 + TLS 1.3 加密（内核协议栈不再参与）。

## 四大改进

1. **解决 TCP 队头阻塞**：流在 QUIC 层独立，丢包只阻塞对应流，其他流照常。
2. **握手更快**：传输握手与 TLS 1.3 合并为 1-RTT；会话恢复支持 0-RTT（有重放风险，只应用于幂等请求）。
3. **连接迁移**：Connection ID 标识连接而非四元组，Wi-Fi 切蜂窝网络连接不断。
4. **QPACK**：头部压缩，避免 HPACK 动态表带来的队头依赖。

## 部署与坑

靠 `Alt-Svc` 头或 HTTPS DNS 记录发现；UDP 443 被限速/封禁时回退 TCP。
', '
# 测试 HTTP/3（curl 需编译支持 HTTP/3，macOS 可 brew install curl）
curl --http3 -sI https://www.google.com | head -3
# 看 Alt-Svc 头判断服务端是否宣告 h3
curl -sI https://cloudflare.com | grep -i alt-svc
', 'QUIC', '高级', 4 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'HTTP/3与QUIC');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'TLS1.3的改进', '1-RTT 握手与算法瘦身', '
## 握手提速

TLS 1.2 需要 2-RTT，1.3 把密钥交换（ECDHE）并入首个往返，**1-RTT 完成**；会话恢复支持 0-RTT（早数据，需防重放，只用于幂等请求）。

## 安全瘦身

- 移除：RSA 密钥交换（无前向安全）、CBC 模式、SHA-1、RC4、3DES、压缩、重协商。
- 只保留 5 个 AEAD 套件（AES-GCM、ChaCha20-Poly1305 等），**强制前向安全**。
- 握手后续消息（含证书）全部加密，中间盒看不到证书内容，抗指纹与篡改。
- 内置降级保护，防版本回退攻击。

## 兼容

通过 supported_versions 扩展协商，与 1.2 共存；部分老旧中间盒会错误丢包"看起来像 TLS 1.3 的包"（ossification），曾有部署障碍。
', '
# 强制 TLS 1.3 连接测试
openssl s_client -connect example.com:443 -tls1_3 < /dev/null 2>/dev/null | grep -E ''Protocol|Cipher''
# 枚举服务端支持的协议与套件（需 nmap）
nmap --script ssl-enum-ciphers -p 443 example.com
', 'TLS', '高级', 5 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'TLS1.3的改进');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', '正向代理与反向代理', '一个替客户端一个替服务器', '
## 对比

| 维度 | 正向代理 | 反向代理 |
|---|---|---|
| 代表谁 | 客户端 | 服务器 |
| 谁配置 | 客户端（浏览器/系统） | 服务端运维 |
| 服务器知道谁 | 不知道真实客户端 | 客户端不知道真实后端 |
| 典型用途 | 科学上网、企业上网审计 | 负载均衡、TLS 卸载、缓存 |

一句话：**正向代理隐藏客户端，反向代理隐藏服务器**。

## 相关头部

反向代理向后端传递真实客户端信息：`X-Forwarded-For`（追加式 IP 链）、`X-Real-IP`、`X-Forwarded-Proto`。后端获取真实 IP 要取 XFF 中可信的一段，直接取第一个容易被伪造。

## 常见组合

用户 → CDN → 反向代理（Nginx）→ 网关 → 微服务。排查"后端拿到的 IP 不对"先查这条链上谁覆盖了 XFF。
', '
# curl 走 HTTP 正向代理
curl -x http://127.0.0.1:7890 -sI https://example.com
# 走 SOCKS5 代理（h 表示代理解析 DNS）
curl -x socks5h://127.0.0.1:1080 -sI https://example.com
', '代理', '进阶', 6 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = '正向代理与反向代理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'Nginx负载均衡策略', '轮询、权重、最少连接、ip_hash', '
## 内置策略

1. **轮询**（默认）：依次分发。
2. **weight**：按权重分配，性能强的机器权重高。
3. **least_conn**：发给当前连接数最少的后端，适合请求耗时不均的场景。
4. **ip_hash**：按客户端 IP 哈希固定后端，解决 session 共享，但 NAT 出口会让用户挤到一台。
5. **hash $key consistent**：按任意 key 一致性哈希，key 可为 URL/cookie。

## 配套能力

- **被动健康检查**：`max_fails=2 fail_timeout=10s`，连续失败暂时摘除。
- **backup**：备用机，主机全挂才启用。
- **slow_start**：恢复后慢速加量防冲垮。
- 长连接 upstream 需 `keepalive` 指令 + 清 Connection 头。
', '
# Nginx upstream 配置示例
upstream backend {
    least_conn;
    server 10.0.0.1:8080 weight=3 max_fails=2 fail_timeout=10s;
    server 10.0.0.2:8080 weight=1;
    server 10.0.0.3:8080 backup;
}
server {
    listen 80;
    location / {
        proxy_pass http://backend;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
', 'Nginx', '进阶', 7 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'Nginx负载均衡策略');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'L4与L7负载均衡', '按端口转发与按内容路由', '
## 对比

| 维度 | L4 负载均衡 | L7 负载均衡 |
|---|---|---|
| 依据 | 源/目的 IP+端口 | URL、Header、Cookie 等内容 |
| 性能 | 极高（不懂内容，转发即走） | 较低（要解析应用协议） |
| 能力 | 不能按路径分流 | 重写、缓存、WAF、灰度 |
| 代表 | LVS、云 NLB、DPVS | Nginx、Envoy、云 ALB |

## LVS 三种模式

- **NAT**：进出都过 LB 改地址，LB 易成瓶颈。
- **DR**：只改目的 MAC，后端直接回包，LB 只扛入向流量，性能最强。
- **TUN**：IP 隧道，跨机房。

## 典型架构

L4 做入口抗住海量并发，转发给一组 L7 做精细路由。TLS 可在 L4 透传（后端解密）或在 L7 卸载（LB 解密、内网明文）。
', '', '负载均衡', '高级', 8 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'L4与L7负载均衡');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'CDN原理与回源', '就近缓存与调度回源', '
## 工作流程

1. 域名 CNAME 到 CDN 调度域，GSLB（全局负载均衡）按用户**地理位置/运营商**返回最优边缘节点 IP。
2. 用户请求边缘节点：命中缓存直接返回（看 `X-Cache: HIT`）。
3. 未命中则**回源**：向源站拉取，缓存到节点后返回，后续用户直接命中。

## 关键细节

- 缓存键通常是完整 URL，query 参数是否参与、忽略哪些参数影响命中率。
- 缓存时长由源站 `Cache-Control` 控制，CDN 可配置覆盖。
- 刷新（purge）清旧缓存，预热（prefetch）提前拉取热点。
- **动态加速**：不缓存内容，只优化回源链路（专线/协议优化）。

## 常见坑

回源 Host 头配错导致源站 404；源站没设缓存头导致 CDN 不缓存；大文件应分片回源。
', '', 'CDN', '进阶', 9 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'CDN原理与回源');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'NAT类型与穿透', '四种 NAT 与 STUN/TURN', '
## NAT 四种类型（RFC 3489）

1. **完全锥形**：内网 IP:port 映射固定，任意外部主机都能主动连入。
2. **IP 受限锥形**：只接受"曾向外发过包的目标 IP"的回包。
3. **端口受限锥形**：目标 IP+端口都要匹配。
4. **对称型**：对每个不同目标都用不同映射端口，外部无法预测，穿透最难。

## 穿透方案

- **STUN**：问 STUN 服务器"我的公网映射是什么"，交换映射地址后**同时向外发包打洞**。锥形 NAT 成功率高。
- **TURN**：打洞失败时走中继服务器转发流量， guaranteed 可用但有带宽成本。
- WebRTC 必配 STUN + TURN 兜底。

## 现实难点

运营商级 NAT（CGNAT）让用户连公网 IP 都没有，穿透更难，也是 IPv6 的推动力之一。
', '', 'NAT', '高级', 10 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'NAT类型与穿透');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'IPv6基础', '128 位地址与邻居发现', '
## 要点

- 128 位地址，8 组十六进制，`::` 可压缩一段连续零（只能用一次）。地址空间约 3.4×10^38，设计目标"每个设备一个地址"，理论上不再需要 NAT。
- 头部固定 40 字节，取消首部校验和（交给二层/四层），路由器不处理分片（只源站分片）。
- **邻居发现 ND**（ICMPv6 的 NS/NA 报文）取代 ARP。
- **SLAAC** 无状态自动配置：主机根据路由器通告前缀自己生成地址。

## 过渡技术

双栈（主流）、隧道（6to4、Teredo）、NAT64/DNS64（纯 v6 访问 v4 资源）。

## 考点

- v6 没有广播，用组播替代。
- 链路本地地址 fe80::/10 每接口必有。
- 我国 IPv6 规模部署是政策方向，云厂商普遍支持双栈。
', '
# 查看本机 IPv6 地址
ip -6 addr show        # Linux
ifconfig | grep inet6  # macOS
# ping IPv6 与查询 AAAA 记录
ping6 -c 3 ipv6.google.com
dig AAAA google.com +short
', 'IPv6', '进阶', 11 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'IPv6基础');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'BGP路由协议概念', 'AS 之间的路径矢量协议', '
## 定位

BGP 是**自治系统（AS）之间**的路由协议（EGP），全球互联网骨干靠它互联。基于 TCP 179 端口，增量更新，稳定性优先于速度。

## 核心概念

- **路径矢量**：路由携带 AS_PATH（经过的 AS 序列），收到含自己 AS 的路由直接丢弃，天然防环。
- **选路靠策略不看带宽**：属性优先级链（LocalPref 高优先 → AS_PATH 短优先 → MED 低优先 → eBGP 优于 iBGP……）。
- **eBGP** 跨 AS 邻居；**iBGP** AS 内部邻居，要求全互联（或路由反射器/联盟解决）。

## 安全

- **BGP 劫持**：恶意宣告他人前缀引走流量，造成窃听或断网；防御靠 RPKI（前缀归属签名验证）与 IRR 过滤。
- 收敛慢（分钟级），是骨干网故障恢复慢的原因之一。
', '', 'BGP', '高级', 12 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'BGP路由协议概念');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'OSPF路由协议概念', '链路状态与 Dijkstra', '
## 定位

OSPF 是 AS **内部**网关协议（IGP），链路状态型，直接跑在 IP 上（协议号 89），收敛快（秒级）。

## 工作原理

1. 每台路由器洪泛 **LSA**（描述自己的链路状态）。
2. 全网路由器收敛出相同的 **LSDB**（链路状态数据库）。
3. 各自以自身为根跑 **Dijkstra** 算法算出最短路径树，装入路由表。

## 工程化设计

- **区域划分**：Area 0 为骨干，其他区域挂骨干，限制 LSA 洪泛范围，减小 LSDB 与计算量。
- **DR/BDR 选举**：广播网络上只与 DR 建立全邻接，减少邻接数量与洪泛。
- Hello 包发现与维持邻居；支持明文/MD5 认证。

## 对比 RIP

RIP 是距离矢量（只信邻居说的）、跳数≤15、收敛慢易环路；OSPF 掌握全网拓扑、无跳数限制、收敛快。
', '', 'OSPF', '高级', 13 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'OSPF路由协议概念');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'SDN软件定义网络', '控制面与转发面分离', '
## 核心思想

传统网络设备控制面（算路由）与转发面（转包）耦合在每台设备里，配置分散、厂商锁定。SDN 把**控制面抽离集中**：

- **数据面**：交换机（白盒化）只按流表转发。
- **控制面**：控制器（OpenDaylight、ONOS）集中计算，通过 **OpenFlow** 等南向协议下发流表。
- **应用面**：通过北向 REST API 编程控制网络。

## 收益

网络可编程、全局拓扑视图、集中策略下发、自动化运维、快速试验新协议。

## 落地场景

- 数据中心网络虚拟化（VMware NSX）。
- 广域网流量工程（Google B4 用 SDN 调度骨干网利用率接近 100%）。
- 校园/园区网自动化。

## 争议

集中控制带来单点与扩展性问题；现网更多是"SDN 思想"（控制器+NETCONF/BGP）而非纯 OpenFlow。
', '', 'SDN', '高级', 14 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'SDN软件定义网络');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'VLAN虚拟局域网', '802.1Q 划分广播域', '
## 原理

802.1Q 在以太网帧源 MAC 后插入 4 字节 Tag（含 12 位 VLAN ID，范围 0-4095，可用 1-4094），一台物理交换机划分出多个互相隔离的二层广播域。

## 端口类型

- **Access 口**：连终端，收发不带 Tag，PVID 决定帧属于哪个 VLAN。
- **Trunk 口**：交换机之间互联，携带多 VLAN 的 Tag 通过（本征 VLAN/PVID 的帧不带 Tag）。

## 通信规则

同 VLAN 二层直达；跨 VLAN 必须走三层（路由器子接口或三层交换机 SVI）。

## 演进

VLAN 只有 4094 个且依赖生成树，云环境被 **VXLAN** 取代：24 位 VNI（1600 万个）、UDP 封装可跨三层、配合 EVPN 做控制面。
', '', 'VLAN', '进阶', 15 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'VLAN虚拟局域网');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'VPN原理', '公网上的加密隧道', '
## 原理

在公网两台网关/主机之间建立加密隧道：原始 IP 包被**封装+加密**后传输，对端解密解封装，逻辑上像直连。两类场景：站点到站点（连两个办公室）、远程接入（员工拨入公司）。

## 主流协议对比

- **IPsec**：L3 隧道，IKE 协商密钥，ESP 加密，站点互联标配，配置复杂。
- **OpenVPN**：TLS over UDP/TCP，tun 虚拟网卡，跨平台好，性能一般。
- **WireGuard**：现代设计，代码仅约 4000 行，Curve25519 + ChaCha20，内核态运行性能高，配置极简，正在快速取代前两者。
- PPTP/L2TP：老旧，不安全或性能差，避免使用。

## 细节

全隧道（全流量走 VPN）vs 分离隧道（仅内网网段走）；MTU 要扣除封装开销否则分片异常。
', '
# SSH 动态转发当临时 SOCKS 代理（应急 VPN 替代）
ssh -D 1080 -N user@your-server
curl -x socks5h://127.0.0.1:1080 -sI https://example.com
# SSH 本地端口转发：把内网 MySQL 映射到本地
ssh -L 3306:192.168.1.10:3306 -N user@your-server
', 'VPN', '进阶', 16 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'VPN原理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', '内网穿透方案', 'frp/SSH 反向隧道暴露内网服务', '
## 场景

内网机器没有公网 IP（NAT 后面），需要让外网访问到它：家庭 NAS、开发调试 webhook、临时演示。

## 方案对比

1. **frp / nps**：自建。内网客户端 frpc 主动连公网 frps 建立控制通道，公网映射端口的流量经通道转发回内网，支持 TCP/UDP/HTTP/HTTPS、token 鉴权、dashboard。
2. **商业服务**：ngrok、花生壳、cloudflared（Cloudflare Tunnel），零配置但可控性差。
3. **SSH 反向隧道**：`ssh -R`，零安装适合临时用，稳定性一般。
4. **NAT 打洞**：P2P 场景（WebRTC、游戏联机），成功率受 NAT 类型限制。

## 安全要点

暴露即风险：必开 token 与 TLS；敏感服务用 stcp（不暴露公网端口）；映射端口配防火墙白名单。
', '
# SSH 反向隧道：把内网 8080 暴露到公网服务器 6000 端口
ssh -R 6000:127.0.0.1:8080 -N user@公网服务器
# frp 最小配置见 code 分类「frp内网穿透配置」条目
', '内网穿透', '进阶', 17 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = '内网穿透方案');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'TCP keepalive机制', '保活探测与应用心跳', '
## TCP keepalive

连接空闲超过 `tcp_keepalive_time`（Linux 默认 **7200 秒**）后，每 75 秒发一个探测包，连续 9 次无响应判定连接死亡并回收。解决"对端断电/断网，本端永远不知道"的半开连接问题。

## 为什么不够用

- 默认 2 小时才开始探测，太慢，生产环境普遍调小到 60-600 秒。
- keepalive 只能探测**主机是否活着**，进程僵死、死锁探测不到。
- 移动网络/NAT 会话超时可能只有几分钟（UDP 约 30 秒），保活间隔要比 NAT 超时短。

## 应用层心跳

WebSocket ping/pong、HTTP 健康检查、RPC 自定义心跳帧：可发现进程级假死、携带负载状态、间隔可定制。生产系统通常是**应用心跳为主，TCP keepalive 兜底**。
', '
# Linux 调整 keepalive 参数
sysctl -w net.ipv4.tcp_keepalive_time=600
sysctl -w net.ipv4.tcp_keepalive_intvl=30
sysctl -w net.ipv4.tcp_keepalive_probes=5
# 查看当前值
sysctl net.ipv4.tcp_keepalive_time
', 'keepalive', '进阶', 18 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'TCP keepalive机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'TCP粘包与拆包', '字节流无消息边界的应对', '
## 现象

TCP 是**字节流**无消息边界：两次 send 可能合并交付（粘包），一次大 send 可能拆成多次交付（拆包）。这是流式协议的本质不是 bug。

## 解决方案（应用层协议设计）

1. **固定长度**：每条消息定长，简单但浪费。
2. **特殊分隔符**：以 `\n` 结尾（Redis RESP、行文本协议），内容需转义。
3. **长度字段**：`Length + Body` 二进制头，最通用（Protobuf、自定义 RPC 协议普遍如此）。
4. **自描述结构**：HTTP 用 Content-Length/chunked 定界。

## 工程实现

Netty 的 `LengthFieldBasedFrameDecoder`、Go 的 `io.ReadFull` 循环、Python 的缓冲+按长度切分。UDP 有消息边界，无此问题。
', '', 'TCP', '进阶', 19 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'TCP粘包与拆包');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'IO模型详解', '阻塞、非阻塞、多路复用、异步', '
## 五种模型（以 recv 为例）

recv 分两阶段：**等待数据就绪** + **把数据从内核拷到用户态**。

1. **阻塞 IO**：两阶段都等，最简单，一连接一线程。
2. **非阻塞 IO**：立即返回 EAGAIN，应用轮询，CPU 空转。
3. **IO 多路复用**：select/poll/epoll 一个线程同时等成千上万个 fd，哪个就绪处理哪个——仍是同步（拷贝阶段自己干）。
4. **信号驱动 IO**：数据就绪发 SIGIO，用得很少。
5. **异步 IO（AIO）**：内核完成两阶段后通知，Linux 的 io_uring 最接近。

## 关键区分

前四种都是**同步 IO**（拷贝阶段应用自己参与），只有 AIO 是真异步。Redis、Nginx、Netty 都建立在多路复用上。
', '', 'IO模型', '进阶', 20 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'IO模型详解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'epoll与select对比', 'O(n) 遍历与就绪列表的区别', '
## select/poll 的痛点

- select 有 1024 fd 上限（FD_SETSIZE），poll 用链表取消上限。
- 共同问题：每次全量拷贝 fd 集到内核，内核 **O(n) 遍历**找就绪。

## epoll 的改进（Linux）

- `epoll_ctl` 注册一次，内核用**红黑树**维护 fd 集合，不用每次重传。
- `epoll_wait` 只返回**就绪列表**，O(1) 级别，配合回调直接拿到就绪事件。
- **LT 水平触发**（默认）：没读完下次还通知，编程简单；**ET 边缘触发**：状态变化只通知一次，必须循环读到 EAGAIN，配非阻塞 fd，效率更高。

## 跨平台

BSD/macOS 用 **kqueue**，Windows 用 **IOCP**。libevent/libuv 做统一封装。
', '', 'epoll', '高级', 21 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'epoll与select对比');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'Reactor模型', '事件循环与 handler 分发', '
## 模式结构

Reactor = **事件循环（event loop）+ 多路复用 + 事件分发**：一个线程跑 `epoll_wait`，事件就绪后按类型分发给注册的 handler 非阻塞处理。

## 三种部署形态

1. **单 Reactor 单线程**：Redis 6 之前：内存操作快，单线程无锁，QPS 已够高。
2. **单 Reactor 多线程**：IO 线程收发包，业务线程池处理耗时逻辑，防止 handler 阻塞事件循环。
3. **主从 Reactor**：mainReactor 只管 accept，连接分发给多个 subReactor 处理 IO——Netty 默认模型，吃满多核。

## 对比 Proactor

Proactor 基于真异步 IO（IOCP、io_uring）：内核完成 IO 后通知"做完了"，Reactor 通知"可以做了"。
', '', 'Reactor', '高级', 22 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'Reactor模型');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'C10K与C10M问题', '万级到千万级并发的瓶颈演进', '
## C10K（1999 年提出）

单机支撑 1 万并发连接。瓶颈：一连接一线程模型下，线程内存（每线程 MB 级栈）与上下文切换开销爆炸，fd 数量超限。**解法：多路复用 + 事件驱动**（epoll/kqueue），Nginx/Redis 由此诞生。今天单机几万连接已是标配。

## C10M

单机千万级连接。此时瓶颈转移到**内核协议栈本身**：系统调用开销、中断风暴、内核锁竞争、数据拷贝。**解法**：

- **内核旁路**：DPDK 用户态协议栈、XDP/eBPF 在驱动层处理包。
- 网卡多队列 + RSS 分流到多核，无锁化设计。
- 零拷贝减少内存带宽消耗。

## 配套参数

`somaxconn`、`fs.file-max`、`tcp_max_syn_backlog`、conntrack 表大小、网卡 ring buffer。
', '
# 高并发相关内核参数（Linux）
sysctl -w net.core.somaxconn=65535
sysctl -w net.ipv4.tcp_max_syn_backlog=65535
sysctl -w fs.file-max=2000000
# 进程级 fd 上限
ulimit -n 1000000
', '高并发', '高级', 23 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'C10K与C10M问题');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', '零拷贝与sendfile', 'sendfile 省去用户态拷贝', '
## 传统路径的浪费

`read + send` 发文件：磁盘 → 内核页缓存 → **用户缓冲** → socket 缓冲 → 网卡，4 次拷贝、4 次上下文切换。

## sendfile

`sendfile(out_fd, in_fd, ...)` 让数据在内核态从页缓存直接进 socket 缓冲，省 2 次拷贝 2 次切换；若网卡支持 SG-DMA，页缓存直接到网卡，实现**真·零拷贝**。

## 应用

- Nginx `sendfile on`、Kafka（消费消息直接 sendfile，高吞吐的重要原因）。
- Java `FileChannel.transferTo()`。

## 局限与解法

TLS 加密必须在用户态做，sendfile 用不上；Linux **kTLS** 把 TLS 移到内核态后零拷贝与加密可兼得。splice() 提供管道式通用零拷贝。
', '
# Nginx 开启零拷贝相关配置
# nginx.conf:
sendfile        on;
tcp_nopush      on;    # 配合 sendfile 减少小包
tcp_nodelay     on;
', '零拷贝', '高级', 24 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = '零拷贝与sendfile');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'Go的socket编程要点', 'goroutine+netpoller 的同步写法', '
## 模型

net 包是同步阻塞式 API，但 runtime 的 **netpoller**（epoll/kqueue）会在 fd 未就绪时挂起 goroutine——同步写法获得异步性能。每连接一个 goroutine，万级连接代价可接受。

## 必知要点

- **必须设超时**：`SetDeadline/SetReadDeadline/SetWriteDeadline`，否则对端假死会泄漏 goroutine。
- `io.ReadFull` 保证读满指定长度（处理拆包）。
- bufio 包装减少系统调用次数。
- 优雅关闭：context 取消 + 关 listener + 等存量连接。
- `http.Server` 默认**无任何超时**（ReadTimeout/WriteTimeout/IdleTimeout 为 0），公网服务必须显式设置，否则容易被慢连接拖死。
', '
# 运行 Go 编写的 TCP 服务并用 nc 验证
go run server.go &
nc 127.0.0.1 9000
# 查看该进程建立的连接
ss -tanp | grep :9000
', 'Go', '进阶', 25 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'Go的socket编程要点');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'Python的socket要点', '标准库 socket 的坑与选型', '
## 基础坑

- `recv(n)` **不保证读满 n 字节**，可能只返回部分，要循环或自定义协议（长度头）。
- 发送用 `sendall`（send 可能只发一部分）。
- recv 不设 `settimeout` 会永久阻塞。
- `SO_REUSEADDR` 防重启端口占用。
- 二进制协议用 `struct.pack(''!I'', n)`，感叹号表示网络字节序（大端）。

## 并发选型

- 学习/低并发：threading + 每连接一线程。
- 高并发：selectors（标准库对 epoll 的封装）或 asyncio。
- 生产 Web 用 gunicorn/uvicorn，别用 socketserver。

## 与 Go 对比

Python 线程受 GIL 限制，IO 密集靠 asyncio/epoll 才是正道。
', '
# 运行并测试 Python socket 服务
python3 server.py &
nc 127.0.0.1 9000
# 查看端口监听状态
lsof -i :9000
', 'Python', '进阶', 26 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'Python的socket要点');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'tcpdump抓包入门', 'BPF 过滤语法与落盘分析', '
## 核心用法

`tcpdump -i 接口 [选项] [BPF过滤器]`。常用选项：

- `-nn`：不解析域名/端口名，快。
- `-c 100`：抓 100 个包自动停。
- `-s0`：抓完整包（默认可能截断）。
- `-w/-r`：写 pcap 文件给 Wireshark / 读文件。
- `-A`/`-X`：ASCII / 十六进制显示内容。

## BPF 过滤器

`host 1.2.3.4`、`tcp port 443`、`net 10.0.0.0/8`，用 `and/or/not` 组合。更精细的如 `''tcp[tcpflags] & tcp-syn != 0''` 抓 SYN。

## 生产实践

需要 root；服务器 `-w` 落盘拖回本地 Wireshark 分析；注意磁盘占用；容器里用 `-i any`。
', '
# 抓 80 端口前 100 个完整包存文件
sudo tcpdump -i any -nn -s0 -c 100 -w /tmp/a.pcap tcp port 80
# 只看与某主机的 SYN 包（抓建连）
sudo tcpdump -i any -nn ''host 1.2.3.4 and tcp[tcpflags] & tcp-syn != 0''
# 看 HTTP 明文内容
sudo tcpdump -i any -nn -A tcp port 80
', '抓包', '进阶', 27 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'tcpdump抓包入门');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'Wireshark过滤器', '显示过滤器定位异常包', '
## 两套过滤器

- **抓包过滤器**：BPF 语法，抓之前就丢弃不关心的包，省资源。
- **显示过滤器**：抓后筛选，语法强大，是分析主力。

## 高频显示过滤器

- `ip.addr==10.0.0.5`、`tcp.port==443`：按主机/端口。
- `http.response.code>=500`、`dns.flags.rcode!=0`：HTTP/DNS 错误。
- `tcp.analysis.retransmission`：重传；`tcp.stream eq 3`：锁定单条流。

## 必备技巧

右键 **Follow TCP Stream** 重组会话；Conversations 找流量大户；Expert Info 汇总异常。
', '
# 常用显示过滤器（粘贴到 Wireshark 顶部过滤栏）：
# tcp.analysis.retransmission || tcp.analysis.fast_retransmission   重传
# tcp.flags.reset==1                                                RST 异常断开
# tcp.window_size_value==0                                          零窗口（接收方满了）
# http.request.method=="POST"                                       POST 请求
', '抓包', '进阶', 28 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'Wireshark过滤器');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'ss与netstat排查连接', '取代 netstat 的连接排查利器', '
## 为什么用 ss

netstat 遍历 /proc 连接多时极慢；ss 走 netlink 毫秒级，已是 Linux 标准。

## 常用组合

- `-t`TCP `-u`UDP `-l`监听 `-a`全部 `-n`数字 `-p`进程。
- `ss -tlnp`：谁在本机监听什么端口。
- `ss -tan state time-wait`：按状态过滤。
- `ss -s`：全局统计概览。

## 排查套路

1. 端口不通：`ss -tlnp | grep :8080` 确认在监听。
2. 连接暴涨：`ss -tan | awk ''{print $1}'' | sort | uniq -c` 看状态分布。
3. 谁连我：`ss -tan state established` 看对端聚合。

macOS 无 ss，用 `netstat -anv` 与 `lsof -i` 替代。
', '
# 监听端口与进程
ss -tlnp
# 各 TCP 状态数量统计
ss -tan | awk ''NR>1{print $1}'' | sort | uniq -c | sort -rn
# 连到指定对端 IP 的连接
ss -tanp dst 1.2.3.4
# macOS 等价命令
netstat -anv -p tcp | head -20
lsof -iTCP -sTCP:LISTEN -P
', '排查', '进阶', 29 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'ss与netstat排查连接');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'DNS调优与智能解析', 'TTL、EDNS、分线路解析', '
## 调优方向

1. **选快的递归 DNS**：就近低延迟（阿里 223.5.5.5、腾讯 119.29.29.29、运营商本地 DNS）。
2. **TTL 权衡**：太长变更生效慢（故障切换建议 60-300s），太短回源频繁。
3. **本地缓存**：dnsmasq/systemd-resolved 消除重复出网查询。
4. **EDNS Client Subnet**：递归服务器把用户网段带给权威，调度更精准（公共 DNS 与权威都支持才有用）。
5. **智能解析（分线路）**：权威 DNS 按请求来源的运营商/地域返回不同 IP——多机房、多线接入的流量调度基础。
6. **HTTPDNS**：App 直接 HTTP 调解析服务，绕过 LocalDNS 劫持与跨网调度不准，移动端标配。

## 监控

解析耗时纳入拨测；DNS 故障特征是全域名超时但 IP 直连正常。
', '
# 对比不同 DNS 的结果与耗时
dig @223.5.5.5 example.com | grep -E ''Query time|IN\s+A''
dig @119.29.29.29 example.com | grep -E ''Query time|IN\s+A''
# 模拟 ECS 看调度结果
dig +subnet=1.2.3.0/24 example.com +short
', 'DNS', '高级', 30 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'DNS调优与智能解析');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'API网关的作用', '微服务统一入口与治理', '
## 职责

API 网关是微服务体系的统一入口：**路由转发、认证鉴权（JWT/OAuth2）、限流熔断、协议转换（HTTP↔gRPC/Dubbo）、日志监控、灰度发布、API 聚合**。

## 与反向代理的区别

反向代理（Nginx）偏**网络层转发**——把请求交给后端就完事；网关偏**业务治理**——理解 API 语义，做鉴权、配额、计费、版本管理。Nginx 加 Lua（OpenResty）可以演化成网关。

## 主流产品

- **Kong**：OpenResty + Lua，插件生态丰富。
- **APISIX**：动态配置热更新、性能高，国内活跃。
- **Spring Cloud Gateway**：Java 技术栈标配。

## 注意事项

网关是流量咽喉：必须无状态集群、多级缓存、配置热更新，否则单点故障全站遭殃。
', '', '网关', '进阶', 31 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'API网关的作用');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', '微服务服务发现', '注册中心与 AP/CP 选型', '
## 要解决的问题

实例动态上下线，调用方如何拿到可用实例列表？

## 工作模式

1. 实例启动向注册中心**注册**（IP:端口），周期**心跳**续约。
2. 调用方**订阅**列表，本地缓存 + 负载均衡调用。
3. 下线/心跳超时，注册中心剔除并推送变更。

## 两种发现模式

- **客户端发现**：调用方拿列表自己负载均衡（Ribbon、Nacos client）。
- **服务端发现**：经 LB/网关查询转发（K8s Service）。

## CAP 选型

- **AP**（Eureka、Nacos AP）：保可用，容忍短暂旧列表——注册中心挂了就全站挂，可用性优先。
- **CP**（Zookeeper、Consul）：保一致，选主期间拒写。

## 防雪崩

客户端缓存 + 全挂时用兜底列表；健康检查要区分"进程活着"与"服务可用"。
', '', '服务发现', '进阶', 32 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = '微服务服务发现');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'Service Mesh概念', 'Sidecar 下沉通信治理', '
## 核心思想

把服务间通信的通用能力——负载均衡、重试、熔断、超时、mTLS、可观测性——从业务代码/框架中抽离，下沉到与业务 Pod 伴生的 **Sidecar 代理**（Envoy 是事实标准）。流量通过 iptables/eBPF 透明劫持经过 Sidecar。

## 架构

- **数据面**：Envoy Sidecar，处理实际流量。
- **控制面**：Istiod（Istio）统一向数据面下发路由/策略/证书。

## 收益与代价

- 收益：多语言统一治理（不再依赖各语言 SDK）、业务零侵入、统一 mTLS 与观测。
- 代价：每跳增加约 1-2ms 延迟、Sidecar 资源开销、运维复杂度上台阶。

## 新趋势

**Sidecarless**：Cilium eBPF、Istio ambient mesh，减少每 Pod 一个代理的开销。
', '', 'Mesh', '高级', 33 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'Service Mesh概念');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', '容器网络模式', 'bridge/host/veth/NAT', '
## Docker 四种模式

1. **bridge（默认）**：容器经 **veth pair** 接 docker0 网桥；出网走 iptables **MASQUERADE**；`-p` 做 DNAT 端口映射。
2. **host**：共享宿主机网络命名空间，无 NAT 性能最好，但端口冲突要自己管。
3. **none**：只有 lo，完全自己配置。
4. **container**：共享另一个容器的网络栈——**K8s Pod 内容器共享网络**就是这个模式。

## 排障要点

- 容器间不通：查同网桥与 FORWARD 链。
- 出不去：查 MASQUERADE 与 `ip_forward`。
- 跨主机：overlay（VXLAN）或路由方案（Calico BGP）。
- 容器内 DNS 是 Docker 内嵌的 127.0.0.11。
', '
# 查看网络与网桥
docker network ls
docker network inspect bridge
ip link show type bridge
# 进容器看地址与路由
docker exec <容器名> ip addr
docker exec <容器名> ip route
# 看出网 NAT 规则
sudo iptables -t nat -L POSTROUTING -n -v
', '容器网络', '进阶', 34 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = '容器网络模式');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'K8s Service网络', 'ClusterIP 与 kube-proxy', '
## 为什么需要 Service

Pod IP 随重建变化，需要稳定入口：Service 提供固定 **ClusterIP** + DNS 名，由 kube-proxy 负载均衡到后端 Pod。

## kube-proxy 两种模式

- **iptables**：规则链匹配，服务上千后变慢。
- **IPVS**：哈希表 O(1)，支持多种调度算法，大规模推荐。

## Service 类型

- **ClusterIP**：仅集群内（默认）。
- **NodePort**：每个节点开端口对外。
- **LoadBalancer**：云厂商自动创建外部 LB。
- **Headless**：DNS 直接返回所有 Pod IP，StatefulSet 用。

## 流量路径

client → ClusterIP → DNAT → PodIP；DNS 由 CoreDNS 提供。
', '
# 查看 Service 与后端 Endpoints 对应关系
kubectl get svc,endpoints
# 确认 kube-proxy 工作模式
kubectl get cm kube-proxy -n kube-system -o yaml | grep mode
# 集群内测试 DNS
kubectl run -it --rm debug --image=busybox:1.28 --restart=Never -- nslookup kubernetes.default
', 'K8s', '高级', 35 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'K8s Service网络');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'WebSocket生产实践', '心跳重连与集群广播', '
## 生产级清单

1. **心跳**：NAT/代理会静默断空闲连接，客户端 30-60s 发 ping，超时未收就踢掉。
2. **重连**：指数退避 + 抖动，区分主动关闭与异常断开。
3. **鉴权**：浏览器 WebSocket API 不能自定义请求头——token 放 query 参数或 Sec-WebSocket-Protocol 子协议字段，服务端握手时校验。
4. **Nginx 反代**：转发 Upgrade/Connection 头，`proxy_read_timeout` 调长（默认 60s 会断空闲连接）。
5. **集群广播**：连接分散在多台机器，跨机消息用 Redis Pub/Sub 或 MQ 扇出；单机百万连接需调 fd、内存与内核参数。
6. **消息协议**：自定义帧格式（类型+序号+体），带 ACK 与重发保证不丢。
', '
# Nginx 反代 WebSocket 的关键配置：
# location /ws {
#   proxy_pass http://backend;
#   proxy_http_version 1.1;
#   proxy_set_header Upgrade $http_upgrade;
#   proxy_set_header Connection "upgrade";
#   proxy_read_timeout 3600s;
# }
# 命令行测试工具（npm i -g wscat）
wscat -c ws://127.0.0.1:8080/ws
', 'WebSocket', '高级', 36 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'WebSocket生产实践');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'SSE与长轮询对比', '服务器推送的两种轻量方案', '
## 服务器推送三方案

1. **长轮询**：服务器 hold 住请求直到有数据或超时才响应，客户端立即再发。兼容性好，但每次推送一次完整 HTTP 往返，开销大。
2. **SSE（Server-Sent Events）**：一个 HTTP 长连接持续推 `text/event-stream` 数据，EventSource 自动重连、支持断点续传。**单向**。
3. **WebSocket**：全双工，见前条目。

## 选型

- 纯下行推送（通知、行情、日志流）：SSE 最简单，HTTP 友好、自动重连。
- 双向高频交互（聊天、协同、游戏）：WebSocket。
- 老代理环境：长轮询兜底。

## SSE 的坑

HTTP/1.1 下占浏览器每域名 6 连接之一；代理缓冲会攒包（需 `X-Accel-Buffering: no`）。
', '
# 用 curl 观察 SSE 流式输出（-N 禁用缓冲实时显示）
curl -N -H ''Accept: text/event-stream'' http://127.0.0.1:8080/sse
', 'SSE', '进阶', 37 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'SSE与长轮询对比');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'gRPC与HTTP/2', 'Protobuf+HTTP/2 的 RPC', '
## 技术栈

gRPC = **HTTP/2 传输 + Protobuf 序列化 + IDL 代码生成**。

- **四种调用**：一元、服务端流、客户端流、双向流——流式能力直接来自 HTTP/2 的 stream。
- **Protobuf**：比 JSON 小 3-10 倍、解析快、强 schema、跨语言生成 stub。
- **超时/取消**：deadline 沿调用链传递，级联取消。
- **拦截器**：统一做认证、日志、重试、监控。

## 局限

- 浏览器不能原生发起 gRPC（缺 HTTP/2 底层控制权），需要 **gRPC-Web + Envoy 转换**。
- 二进制不可读，调试依赖 grpcurl（服务端开 reflection 后可列出服务与方法）。

## 适用

内部微服务间高性能通信首选；对外公开 API 仍以 REST/JSON 为主。
', '
# grpcurl 通过反射调用服务（brew install grpcurl）
grpcurl -plaintext 127.0.0.1:50051 list
grpcurl -plaintext -d ''{"name":"gva"}'' 127.0.0.1:50051 hello.Greeter/SayHello
', 'gRPC', '高级', 38 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'gRPC与HTTP/2');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', 'QUIC连接迁移', 'Connection ID 抗网络切换', '
## TCP 的痛点

TCP 连接由四元组标识。Wi-Fi 切蜂窝后源 IP 变了，四元组失效，连接必须**推倒重建**（2-3 个 RTT），下载中断、视频卡顿。

## QUIC 的做法

- 用 64 位 **Connection ID（CID）** 标识连接，与四元组解耦：网络切换后只要 CID 不变，连接就还在。
- 切换后客户端用新路径发带原 CID 的包，服务端通过 **PATH_CHALLENGE / PATH_RESPONSE** 验证新地址归属（防地址欺骗攻击），验证通过继续传输。
- 配合 TLS 1.3 的 0-RTT，恢复会话零额外往返。

## 收益与边界

移动端弱网体验显著提升；NAT 重绑定也能扛。这也是 QUIC 加密传输层信息、防中间盒 ossification 的动机之一。
', '', 'QUIC', '高级', 39 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = 'QUIC连接迁移');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'framework', '网络压测工具', 'wrk/ab 阶梯加压找拐点', '
## 工具对比

- **wrk**：现代首选。多线程 + epoll，单机几十万 QPS；`-t/-c/-d` 控线程/连接/时长，`-s` Lua 脚本；输出含延迟分布。
- **ab**（ApacheBench）：老牌，到处都有，但单线程性能弱、统计粗略。
- **hey / bombardier / vegeta**：各具特色；siege 偏真实用户模拟。

## 压测方法论

1. 压测机与被测机分开，压测机先调 `ulimit -n` 与端口范围，别让自己成瓶颈。
2. **阶梯加压**：10→100→500→1000 连接逐步加，找拐点。
3. 压测同时盯服务端：CPU、内存、连接状态（ss）、慢日志、下游依赖。
4. 关注 **P99 延迟与错误率**而非平均延迟；QPS 不涨延迟猛涨即达瓶颈。
5. 区分瓶颈：CPU 满、IO 等、锁、连接池打满。
', '
# wrk 压测：4 线程 100 连接 30 秒，输出延迟分布
wrk -t4 -c100 -d30s --latency http://127.0.0.1:8080/api
# ab 对比
ab -n 10000 -c 100 http://127.0.0.1:8080/
', '压测', '进阶', 40 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'framework' AND title = '网络压测工具');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'code', '用tcpdump抓三次握手', 'tcpdump 过滤 SYN 看握手三包', '
## 场景

学习或排查 TCP 建连问题（连接超时、被拒绝），最直观的方式就是把三次握手抓下来逐包看。

## 步骤与解读

终端 1 启动 tcpdump 过滤 SYN 相关包；终端 2 用 curl 发起一次连接。输出三行：

1. `Flags [S]`：客户端发 SYN，携带初始序号 seq=x。
2. `Flags [S.]`：服务端回 SYN+ACK（`.` 表示 ACK 标志），seq=y, ack=x+1。
3. `Flags [.]`：客户端回纯 ACK，ack=y+1，握手完成。

## 常见疑问

- 纯 ACK 那行没有 "ack" 字样是因为 ACK 相对上一包没推进新信息时 tcpdump 会省略。
- 只看到 [S] 没有回应：对端不可达或被防火墙 DROP；看到 [R]（RST）：端口没监听或被拒绝。
- 加 `-S` 显示绝对序号而非相对序号。
', '
# 终端 1：抓 SYN 与 SYN-ACK（抓满 6 个自动停）
sudo tcpdump -i any -nn -c 6 ''tcp[tcpflags] & (tcp-syn|tcp-ack) != 0''
# 终端 2：发起一次 TCP 连接
curl -s http://example.com > /dev/null
# 预期输出（相对序号）：
# IP 10.0.0.2.51234 > 93.184.216.34.80: Flags [S],  seq 1000
# IP 93.184.216.34.80 > 10.0.0.2.51234: Flags [S.], seq 5000, ack 1001
# IP 10.0.0.2.51234 > 93.184.216.34.80: Flags [.],  ack 5001
', '抓包', '中等', 1 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'code' AND title = '用tcpdump抓三次握手');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'code', '用dig排查DNS解析异常', '状态码、对比、追踪三板斧', '
## 场景

网站打不开但服务器正常，怀疑 DNS 解析出了问题。

## 排查顺序

1. `dig 域名` 看 status：**NOERROR**（正常）、**NXDOMAIN**（域名不存在或记录被删）、**SERVFAIL**（递归失败/DNSSEC 校验失败）、**REFUSED**（被拒绝）。
2. `dig @8.8.8.8 域名` 与 `dig @223.5.5.5 域名` 对比：公共 DNS 正常而默认 DNS 异常 → 本地/运营商 DNS 问题。
3. `dig +trace 域名`：从根逐级展示委派链，看断在哪一级。
4. 检查本机：`/etc/resolv.conf` 指向谁、`/etc/hosts` 有没有写死。
5. 换网络（手机热点）验证是否区域/运营商劫持。

## 改记录不生效

多半是旧 TTL 缓存未过期，等 TTL 或清缓存。
', '
# 1. 基本查询，看 status 与 answer 段
dig example.com
# 2. 换公共 DNS 对比（区分本地 DNS 与权威问题）
dig @8.8.8.8 example.com +short
dig @223.5.5.5 example.com +short
# 3. 从根服务器逐级追踪委派链
dig +trace example.com
# 4. 检查本机配置
cat /etc/resolv.conf
cat /etc/hosts
# 5. 清 macOS DNS 缓存
sudo dscacheutil -flushcache && sudo killall -HUP mDNSResponder
', 'DNS', '简单', 2 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'code' AND title = '用dig排查DNS解析异常');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'code', 'curl高级用法合集', '调试 HTTP 的瑞士军刀', '
## 场景

日常接口调试、性能分析、灰度验证，curl 的组合拳能覆盖 90% 场景。

## 核心技巧

- `-v` 看握手与报文全过程；`-I` 只发 HEAD 看响应头；`-s` 静默。
- `-w` 自定义输出：**耗时分解**（DNS/TCP/TLS/首字节/总时长）是定位慢在哪一段的利器。
- `--resolve 域名:443:IP` 强制把域名解析到指定 IP——不改动 DNS 就能验证新机器/灰度环境，神器。
- `-X` 指定方法、`-H` 加头、`-d` 发 body、`--data-urlencode` 编码参数、`-F` 上传文件。
- `-x` 走代理、`-k` 跳过证书校验（仅调试）、`-u` Basic 认证、`-L` 跟随重定向、`--compressed` 自动解压。
', '
# 耗时分解：DNS、TCP、TLS、首字节、总时长（macOS/Linux 通用）
curl -o /dev/null -s -w ''dns:%{time_namelookup} tcp:%{time_connect} tls:%{time_appconnect} ttfb:%{time_starttransfer} total:%{time_total}\n'' https://example.com
# 强制解析到指定 IP 验证灰度机器（不动 DNS）
curl -sI --resolve example.com:443:1.2.3.4 https://example.com
# POST JSON
curl -s -X POST -H ''Content-Type: application/json'' -d ''{"a":1}'' http://127.0.0.1:8080/echo
# 上传文件
curl -s -F ''file=@/tmp/a.png'' -F ''type=avatar'' http://127.0.0.1:8080/upload
# 跟随重定向看每一跳
curl -sIL http://example.com | grep -iE ''^HTTP|^location''
', 'HTTP', '简单', 3 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'code' AND title = 'curl高级用法合集');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'code', 'ss定位TIME_WAIT过多', '统计、聚合、找进程、根治', '
## 场景

监控告警 TIME_WAIT 数量几十万，担心临时端口耗尽导致新连接失败。

## 排查与处理流程

1. **确认规模与分布**：统计各状态数量；把 TIME_WAIT 按对端 IP 聚合，找出元凶（通常是某个下游服务的短连接调用）。
2. **定位进程**：`ss -tanp` 看连接属于哪个进程。
3. **短期止血**：开启 `tcp_tw_reuse`（只对出站方向安全），并适当扩大临时端口范围。
4. **根治**：应用改长连接/连接池（HTTP client keep-alive、数据库连接池），消灭短连接 churn。
5. 注意区分：服务端 TIME_WAIT 多通常是**客户端主动断开**导致，要推动调用方改长连接。

临时端口数 = ip_local_port_range 范围 × 对每个目的 IP：端口 的可用四元组数。
', '
# 1. 各状态连接数量统计（Linux）
ss -tan | awk ''NR>1{print $1}'' | sort | uniq -c | sort -rn
# 2. TIME_WAIT 按对端 IP 聚合 Top10，找元凶
ss -tan state time-wait | awk ''{print $5}'' | cut -d: -f1 | sort | uniq -c | sort -rn | head
# 3. 看连接属于哪个进程
ss -tanp state time-wait | head -20
# 4. 查看/调整临时端口范围与 tw_reuse（Linux）
sysctl net.ipv4.ip_local_port_range
sudo sysctl -w net.ipv4.tcp_tw_reuse=1
# 根治：应用层改连接池/长连接
', 'TCP', '中等', 4 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'code' AND title = 'ss定位TIME_WAIT过多');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'code', 'ping与路由追踪实战', '分段 ping 与 mtr 逐跳定位', '
## 场景

用户反馈"网站卡、延迟高"，需要定位慢在哪一段链路。

## 方法论

1. **分段 ping**：先 ping 网关（排除本地问题）→ ping 公网 DNS（看出口质量）→ ping 目标（看全程）。哪段丢包/高延迟问题就在哪段。
2. **mtr**（ping+traceroute 合体）：持续探测每一跳的丢包率与延迟，问题节点一目了然。
3. **解读要点**：中间某跳不回应（ICMP 限速/防火墙）但后续跳正常＝该节点不回答，不是故障；从某一跳开始**延迟持续升高且后面都高**＝问题在这一跳。
4. 电信/联通跨网、跨国链路高延迟是结构性问题，靠 CDN 或多线机房解决。
', '
# 分段 ping：网关、公共 DNS、目标站
ping -c 5 192.168.1.1
ping -c 5 223.5.5.5
ping -c 10 example.com
# mtr 持续统计每一跳丢包与延迟（macOS: brew install mtr，Linux: apt/yum install mtr）
sudo mtr -n --report --report-cycles 20 example.com
# traceroute 看路径（macOS/Linux 自带）
traceroute -n example.com
', '排障', '简单', 5 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'code' AND title = 'ping与路由追踪实战');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'code', 'Wireshark过滤器速查', '复制即用的过滤表达式', '
## 场景

拿到一个 pcap 文件，要快速定位异常：重传、RST、握手失败、HTTP 错误。

## 速查思路

按"协议层 → 主机/端口 → 异常事件"组合过滤。先用 `tcp.analysis.*` 系列让 Wireshark 的专家分析帮你找异常，再用 `tcp.stream eq N` 锁定单条流，最后右键 Follow TCP Stream 看完整会话。

## 辅助功能

- Statistics → Conversations：按流量排序找大户。
- Analyze → Expert Information：自动汇总重传、乱序、零窗口等事件。
- 过滤器支持 `&&`、`||`、`!` 组合与右键字段"Apply as Filter"。
', '
# Wireshark 显示过滤器速查（粘贴到顶部过滤栏）：
# ip.addr==10.0.0.5                    与某 IP 的所有通信
# tcp.port==8080                       指定端口
# tcp.analysis.retransmission          所有重传包
# tcp.analysis.fast_retransmission     快速重传
# tcp.analysis.duplicate_ack           重复 ACK
# tcp.analysis.out_of_order            乱序到达
# tcp.flags.syn==1 && tcp.flags.ack==0 纯 SYN（建连尝试）
# tcp.flags.reset==1                   RST 异常断开
# tcp.window_size_value==0             零窗口（接收方缓冲满）
# http.request                         所有 HTTP 请求
# http.response.code>=500              5xx 错误响应
# dns.flags.rcode!=0                   DNS 错误应答
# tls.handshake.type==1                TLS ClientHello
# tcp.stream eq 3                      只看第 3 条 TCP 流
', '抓包', '中等', 6 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'code' AND title = 'Wireshark过滤器速查');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'code', 'Python写TCP回显服务器', '多线程 echo 服务器', '
## 场景

socket 编程第一课：实现 echo 服务器（收到什么回什么），吃透 listen/accept/recv/send 生命周期。

## 实现要点

- `SO_REUSEADDR`：重启服务时端口若还在 TIME_WAIT 也能立即绑定。
- `accept` 返回的是**新连接**的 socket，原 socket 继续监听。
- `recv` 返回 `b''''` 表示对端正常关闭（EOF），是循环退出的信号。
- 每连接一个线程演示并发；生产应改 selectors/asyncio。

## 动手实验

起服务后用 `nc 127.0.0.1 9000` 连接输入文字看回显；再开 tcpdump 观察：连续快速输入多行时可能**合并到达**（粘包），直观理解为什么应用层协议必须自己定界。
', '
# Python3：多线程 TCP echo 服务器，保存为 echo_server.py 后 python3 echo_server.py
import socket, threading

def handle(conn, addr):
    print(''连接来自'', addr)
    try:
        while True:
            data = conn.recv(1024)
            if not data:            # 对端关闭（EOF）
                break
            conn.sendall(b''echo: '' + data)
    finally:
        conn.close()
        print(''断开'', addr)

srv = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)  # 重启不占用
srv.bind((''0.0.0.0'', 9000))
srv.listen(128)
print(''listening on 9000'')
while True:
    conn, addr = srv.accept()
    threading.Thread(target=handle, args=(conn, addr), daemon=True).start()

# 测试：另开终端执行  nc 127.0.0.1 9000  输入任意内容看回显
', 'socket', '简单', 7 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'code' AND title = 'Python写TCP回显服务器');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'code', 'Go写UDP心跳检测', 'DialUDP+超时探测服务存活', '
## 场景

需要监控一批 UDP 服务（DNS、自研 UDP 协议服务、游戏服务器）是否存活。

## 思路

UDP 无连接，"探测" = 发一个包 + 设读超时等响应，超时即视为不通。Go 用 `net.DialTimeout("udp", ...)` + `SetReadDeadline` 实现，并统计 RTT。

## 注意事项

- UDP 服务不一定回应陌生报文，最好用目标协议认识的探测包（如对 DNS 发真实查询，即使应答是错误码也证明服务活着）。
- 对端端口没监听时，Linux 会回 ICMP 端口不可达，Read 返回 connection refused——这也能说明主机活着。
- 生产探测应多次采样算成功率，单次超时可能是丢包而非宕机。
', '
// Go：UDP 心跳探测，保存为 udp_probe.go 后 go run udp_probe.go
package main

import (
    "fmt"
    "net"
    "time"
)

func probe(addr string, timeout time.Duration) {
    conn, err := net.DialTimeout("udp", addr, timeout)
    if err != nil {
        fmt.Printf("%s 拨号失败: %v\n", addr, err)
        return
    }
    defer conn.Close()
    conn.SetDeadline(time.Now().Add(timeout)) // 读超时
    start := time.Now()
    if _, err := conn.Write([]byte("ping")); err != nil {
        fmt.Printf("%s 发送失败: %v\n", addr, err)
        return
    }
    buf := make([]byte, 128)
    if _, err := conn.Read(buf); err != nil {
        fmt.Printf("%s 无响应: %v\n", addr, err)
        return
    }
    fmt.Printf("%s 存活, RTT=%v\n", addr, time.Since(start))
}

func main() {
    // 阿里 DNS：收到非法查询会回错误应答，可证明 53 端口服务存活
    probe("223.5.5.5:53", 2*time.Second)
    probe("127.0.0.1:9000", 1*time.Second) // 本机自测：先 nc -u -l 9000
}
', 'Go', '中等', 8 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'code' AND title = 'Go写UDP心跳检测');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'code', 'HTTP断点续传下载', 'Range 分段多线程下载', '
## 场景

大文件下载中断后不想从头再来；多线程分段下载提速。这是下载器（aria2）与视频拖动播放的底层原理。

## 实现要点

1. 先 HEAD 请求拿 `Content-Length`，并确认响应带 `Accept-Ranges: bytes`。
2. 每个线程带 `Range: bytes=start-end` 请求一段，服务端返回 **206 Partial Content**。
3. 已下载的分片记录进度，重试时从断点继续（If-Range/ETag 防止文件中途被替换）。
4. 全部完成后按序拼接分片。
5. 服务端不支持 Range（回 200 全量）时回退单线程下载。
', '
# Python3：Range 断点续传下载器，用法 python3 range_dl.py <URL>
import sys, os, threading, requests

URL = sys.argv[1]
OUT = URL.split(''/'')[-1] or ''file.bin''
N = 4  # 线程数

h = requests.head(URL, allow_redirects=True)
size = int(h.headers[''Content-Length''])
if ''bytes'' not in h.headers.get(''Accept-Ranges'', ''''):
    sys.exit(''服务器不支持 Range，请用普通下载'')

def work(i, start, end):
    part = f''{OUT}.part{i}''
    have = os.path.getsize(part) if os.path.exists(part) else 0
    if have >= end - start + 1:
        return  # 该分片已完成
    r = requests.get(URL, headers={''Range'': f''bytes={start + have}-{end}''}, stream=True)
    r.raise_for_status()
    with open(part, ''ab'') as f:
        for chunk in r.iter_content(1 << 16):
            f.write(chunk)

step = size // N
threads = [threading.Thread(target=work,
           args=(i, i * step, (i + 1) * step - 1 if i < N - 1 else size - 1))
           for i in range(N)]
[t.start() for t in threads]
[t.join() for t in threads]
with open(OUT, ''wb'') as f:
    for i in range(N):
        with open(f''{OUT}.part{i}'', ''rb'') as p:
            f.write(p.read())
        os.remove(f''{OUT}.part{i}'')
print(''完成:'', OUT, size, ''字节'')
', 'HTTP', '中等', 9 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'code' AND title = 'HTTP断点续传下载');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'code', '用openssl检查证书', '查有效期、链完整性、密钥匹配', '
## 场景

证书到期监控、更换证书后验证、"浏览器报证书错误"排查——openssl 是必备工具。

## 高频操作

1. 看线上证书有效期、颁发者、SAN（域名列表）。
2. `-checkend 秒数`：判断证书是否将在指定时间内到期，配合 cron 做告警（Let''s Encrypt 只有 90 天，尤其需要）。
3. 对比证书与私钥 modulus 的 md5：相同才是一对，部署最常见错误就是证书私钥不匹配。
4. 看服务器下发的证书链是否完整（条数 ≥2 才含中间证书）。

macOS 自带的是 LibreSSL，个别选项（如 -tls1_3）行为不同，必要时 `brew install openssl`。
', '
# 1. 查看线上证书有效期、颁发者、SAN 域名列表
echo | openssl s_client -connect example.com:443 -servername example.com 2>/dev/null \
  | openssl x509 -noout -dates -issuer -subject -ext subjectAltName
# 2. 剩余有效期检查：30 天内到期则输出告警（适合放 cron 监控）
echo | openssl s_client -connect example.com:443 2>/dev/null \
  | openssl x509 -noout -checkend 2592000 || echo ''证书即将到期，请续期''
# 3. 验证证书与私钥是否匹配（两行 md5 相同才是正确配对）
openssl x509 -in cert.pem -noout -modulus | openssl md5
openssl rsa  -in key.pem  -noout -modulus | openssl md5
# 4. 服务器下发的证书链是否完整（≥2 表示包含中间证书）
openssl s_client -connect example.com:443 -showcerts < /dev/null 2>/dev/null | grep -c ''BEGIN CERTIFICATE''
', 'TLS', '简单', 10 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'code' AND title = '用openssl检查证书');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'code', '模拟CORS预检请求', 'OPTIONS 预检验证 Allow 头', '
## 场景

前端报跨域错误，用 curl 复现浏览器预检，验证服务端 CORS 哪一步不满足。

## 验证点

1. 预检请求（OPTIONS）必须返回 2xx，且带齐 `Access-Control-Allow-Origin/Methods/Headers`。
2. `Allow-Origin` 是具体 Origin 或 `*`——但**带 Cookie 时不能为 `*`**，需回显 Origin 且加 `Allow-Credentials: true`。
3. 自定义头（如 x-token）必须出现在 `Allow-Headers` 中。
4. `Max-Age` 设长一些（如 86400）让预检结果被缓存，避免每个请求都预检。

Nginx 可在 location 里统一 add_header；注意 4xx/5xx 错误响应也要带头，否则前端仍报跨域。
', '
# 模拟浏览器发送 CORS 预检请求
curl -i -X OPTIONS http://api.example.com/user \
  -H ''Origin: https://web.example.com'' \
  -H ''Access-Control-Request-Method: PUT'' \
  -H ''Access-Control-Request-Headers: content-type,x-token''
# 期望响应（缺任何一行都会被浏览器拦截）：
# HTTP/1.1 204 No Content
# Access-Control-Allow-Origin: https://web.example.com
# Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS
# Access-Control-Allow-Headers: content-type,x-token
# Access-Control-Max-Age: 86400
# 再验证真实请求是否带 Origin 放行
curl -sI -X PUT -H ''Origin: https://web.example.com'' http://api.example.com/user | grep -i access-control
', 'CORS', '简单', 11 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'code' AND title = '模拟CORS预检请求');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'code', '用wrk压测并分析结果', '阶梯加压与延迟分布解读', '
## 场景

接口上线前评估容量，或者验证优化（加缓存、调连接池）是否有效。

## 流程

1. 压测机独立部署，`ulimit -n` 调大，确认压测机自己不是瓶颈。
2. 阶梯加压：100 → 500 → 1000 连接，每档 30 秒，记录 QPS 与延迟。
3. 解读输出：`Requests/sec`、延迟分布（看 P99 不看平均）、`Socket errors`（timeout/reset 非零要警惕）、非 2xx 响应占比。
4. 压测同时在服务端观察 CPU、连接状态、慢日志。

## 典型结论

- QPS 不涨、延迟猛涨 = 已到瓶颈，看服务端 CPU/IO/锁定位。
- 大量 timeout = 队列/backlog 打满或下游依赖慢。
- connection reset = fd 耗尽或服务端主动断连。
', '
# 1. 压测机准备
ulimit -n 65535
# 2. 阶梯压测：先看 100 连接基线
wrk -t4 -c100 -d30s --latency http://127.0.0.1:8080/api/list
# 再加压找拐点
wrk -t4 -c500 -d30s --latency http://127.0.0.1:8080/api/list
# 3. POST JSON 压测脚本 post.lua：
#    wrk.method = "POST"
#    wrk.body   = ''{"page":1,"size":20}''
#    wrk.headers["Content-Type"] = "application/json"
wrk -t4 -c200 -d30s -s post.lua http://127.0.0.1:8080/api/search
# 4. 压测期间在服务端另开终端观察
ss -s
top -o %CPU
', '压测', '中等', 12 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'code' AND title = '用wrk压测并分析结果');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'code', '排查网站打不开的思路', '从 DNS 到 HTTP 分层验证', '
## 场景

"网站打不开了"——最经典的运维场景，需要一套不遗漏的分层排查 SOP。

## 排查树（由近到远）

1. **本机网络**：ping 网关与公共 DNS，排除自己断网。
2. **DNS**：`dig` 看解析结果，换公共 DNS 对比。
3. **TCP 连通**：`nc -zv IP 443`，不通＝防火墙/安全组/服务未监听/主机宕机。
4. **TLS**：`openssl s_client` 看握手与证书。
5. **HTTP**：`curl -v` 看状态码——5xx 找后端，403 可能 WAF，301 循环找跳转配置。
6. **分段定位**：换手机热点访问正常＝本地/运营商问题；所有人都不通＝服务端问题。
7. **服务端自查**：进程在不在、端口监听没、负载高不高、日志报什么。

核心思想：**每 layers 一个验证命令，快速二分定位**。
', '
# 分层验证一条龙（把 example.com 换成故障域名）
ping -c 3 223.5.5.5                          # 1. 网络通不通
dig +short example.com                       # 2. DNS 有没有解析
dig @223.5.5.5 +short example.com            #    换 DNS 对比
nc -zv example.com 443                       # 3. TCP 通不通
openssl s_client -connect example.com:443 -servername example.com < /dev/null 2>&1 | head -15   # 4. TLS
curl -sI https://example.com                 # 5. HTTP 状态码
curl -sI --resolve example.com:443:1.2.3.4 https://example.com   # 6. 绕过 DNS 直连 IP 对比
traceroute -n example.com                    # 7. 链路断在哪一跳
# 服务端自查：
ss -tlnp | grep -E '':80|:443''                # 端口在监听吗
top                                          # 负载
tail -100 /var/log/nginx/error.log           # 日志
', '排障', '中等', 13 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'code' AND title = '排查网站打不开的思路');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'code', '用nc测试端口连通性', '测连通、起监听、传文件', '
## 场景

部署后验证端口放没放通、防火墙/安全组是否生效、快速起临时服务联调——nc（netcat）是网络瑞士军刀。

## 结果解读

- `succeeded/open`：端口通。
- `Connection refused`：主机可达但端口没监听（服务没起）。
- 超时：防火墙 DROP 或主机不可达。

## 用法注意

- macOS 自带 OpenBSD 版 nc；部分 Linux 发行版是 traditional 版，`-l` 语法略有差异（有的要 `nc -l -p 9999`）。
- UDP 测试（-u）无响应不代表不通，UDP 本身可能不应答。
- 临时监听验证防火墙放行，比部署真实服务快得多。
', '
# 1. 测 TCP 端口连通性（macOS/Linux 通用）
nc -zv example.com 443
# 批量扫多个端口
for p in 22 80 443 3306 6379; do nc -zv -w 2 192.168.1.10 $p; done
# 2. 测 UDP（注意无响应不代表不通）
nc -zvu 223.5.5.5 53
# 3. 起临时监听验证防火墙（A 机执行，B 机 nc A_IP 9999 连接测试）
nc -l 9999
# 4. 两台机器快速传文件
nc -l 9999 > big.zip          # 接收方
nc 192.168.1.10 9999 < big.zip  # 发送方
# 5. 手工发 HTTP 请求
printf ''GET / HTTP/1.1\r\nHost: example.com\r\n\r\n'' | nc example.com 80
', '排障', '简单', 14 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'code' AND title = '用nc测试端口连通性');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'code', '分析TCP重传抓包', '重传过滤与重传率统计', '
## 场景

应用反馈"接口偶尔卡几百毫秒"，怀疑链路丢包重传，需要拿数据说话。

## 分析流程

1. 复现期间在服务器抓包落盘（两端同时抓更好对比）。
2. Wireshark 打开，`tcp.analysis.retransmission` 过滤看重传：占比多少、集中在哪些流、哪个方向。
3. 结合 `tcp.analysis.duplicate_ack`（触发快重传）与 `tcp.analysis.spurious_retransmission`（假性重传，说明其实没丢）判断丢包性质。
4. 服务器侧用 nstat/ss 看整体重传率佐证。

## 定位方向

- 重传集中在**上行**（客户端→服务端）：客户端出口/中间链路丢包。
- 伴随零窗口：接收方应用读取慢。
- 只在特定大包出现：MTU/PMTUD 问题（ICMP 被拦）。
- Wi-Fi 环境重传率天然偏高。
', '
# 1. 复现期间在服务器抓包（macOS 上 -i any 也可用，或指定 en0）
sudo tcpdump -i any -nn -s0 -w /tmp/app.pcap host 10.0.0.8 and tcp port 8080
# 2. 命令行快速统计重传数量（装了 wireshark 就有 tshark）
tshark -r /tmp/app.pcap -Y ''tcp.analysis.retransmission'' 2>/dev/null | wc -l
# 3. 服务器侧看累计重传率（Linux）：重传段/发出段
nstat -az TcpRetransSegs TcpOutSegs
ss -ti state established | grep -E ''retrans|rtt'' | head
# 4. Wireshark 显示过滤器：
# tcp.analysis.retransmission || tcp.analysis.fast_retransmission   重传
# tcp.analysis.spurious_retransmission                              假性重传
# tcp.analysis.duplicate_ack                                        重复ACK
', '抓包', '困难', 15 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'code' AND title = '分析TCP重传抓包');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'code', 'socket选项实战', 'REUSEADDR/超时/KEEPALIVE', '
## 场景

三个最高频的 socket 选项：服务重启报 address already in use、recv 永久卡死、连接假死检测不到。本条目用 Python 演示设置方法与效果。

## 选项意义

- **SO_REUSEADDR**：允许绑定处于 TIME_WAIT 的端口，服务端必设，否则重启要等 60 秒。
- **超时（settimeout）**：recv/send 超时抛异常而非永久阻塞，防线程/协程泄漏。
- **SO_KEEPALIVE + TCP_KEEP***：内核级保活，细化空闲时间与探测频率（macOS 常量名相同）。
- Go 对应：`SetReadDeadline`、`SetKeepAlivePeriod`；注意与 SO_REUSEPORT（多进程同端口负载均衡）区分。
', '
# Python3：演示三个关键 socket 选项
import socket

s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
# 1. SO_REUSEADDR：服务重启后端口可立即重用（服务端必设）
s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
# 2. 接收超时 5 秒：recv 超时抛 socket.timeout 而非永久阻塞
s.settimeout(5)
# 3. 开启 TCP keepalive 保活并细化参数（Linux/macOS 常量名相同）
s.setsockopt(socket.SOL_SOCKET, socket.SO_KEEPALIVE, 1)
s.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPIDLE, 60)   # 空闲 60s 开始探测
s.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPINTVL, 10)  # 每 10s 探一次
s.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPCNT, 3)     # 3 次无响应判断开

s.bind((''0.0.0.0'', 9000))
s.listen(5)
print(''listening on 9000...'')
conn, addr = s.accept()
conn.settimeout(5)
try:
    data = conn.recv(1024)
    conn.sendall(b''ok: '' + data)
except socket.timeout:
    print(''recv 超时，连接可能假死，主动关闭'')
finally:
    conn.close()
', 'socket', '中等', 16 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'code' AND title = 'socket选项实战');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'code', 'Python写HTTP服务器', '手写解析报文的 HTTP 服务', '
## 场景

不依赖任何框架手写 HTTP 服务器，彻底搞懂报文解析、Content-Length 定界与 keep-alive——面试手写题常客。

## 实现要点

- 循环读到 `\r\n\r\n` 为止拿到完整头部，再按 `Content-Length` 读 body（处理粘包/拆包）。
- 响应必须带准确的 `Content-Length`，否则客户端不知道 body 何时结束会挂起。
- HTTP/1.1 默认 keep-alive：处理完一个请求回到循环读下一个，连接复用。
- 超时与异常兜底，线程处理并发。

## 验证

`curl -v` 与浏览器各访问一次，观察 keep-alive 复用与报文格式；再用 tcpdump 抓包对照，理解就完整了。生产别用这套（性能与安全都不过关），学习价值极高。
', '
# Python3：极简 HTTP/1.1 服务器（支持 keep-alive），python3 mini_http.py
import socket, threading

def handle(conn):
    conn.settimeout(10)
    buf = b''''
    try:
        while True:  # keep-alive 循环处理多个请求
            while b''\r\n\r\n'' not in buf:      # 读完整头部
                data = conn.recv(4096)
                if not data:
                    return
                buf += data
            head, buf = buf.split(b''\r\n\r\n'', 1)
            lines = head.decode(errors=''replace'').split(''\r\n'')
            method, path, _ = lines[0].split('' '')
            clen = 0
            for l in lines[1:]:
                if l.lower().startswith(''content-length:''):
                    clen = int(l.split('':'', 1)[1])
            while len(buf) < clen:              # 读完整 body
                data = conn.recv(4096)
                if not data:
                    return
                buf += data
            body, buf = buf[:clen], buf[clen:]
            resp = f''<h1>hello {method} {path}</h1>''.encode()
            conn.sendall(b''HTTP/1.1 200 OK\r\n''
                         b''Content-Type: text/html; charset=utf-8\r\n''
                         + f''Content-Length: {len(resp)}\r\n\r\n''.encode()
                         + resp)
    except (socket.timeout, ConnectionResetError, ValueError):
        pass
    finally:
        conn.close()

srv = socket.socket()
srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
srv.bind((''0.0.0.0'', 8000))
srv.listen(128)
print(''http://127.0.0.1:8000'')
while True:
    c, _ = srv.accept()
    threading.Thread(target=handle, args=(c,), daemon=True).start()

# 测试：curl -v http://127.0.0.1:8000/test  或浏览器直接访问
', 'socket', '中等', 17 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'code' AND title = 'Python写HTTP服务器');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'code', 'DNS劫持检测实战', '多 DNS 对比识别篡改', '
## 场景

用户访问网站被导到陌生 IP、页面被插入广告——疑似 DNS 劫持（运营商 HTTP 劫持、路由器 DNS 被改、本地木马）。

## 检测方法

1. **多源对比**：同一域名问本地 DNS、223.5.5.5、8.8.8.8 等，结果不一致即疑似篡改。
2. **问权威拿标准答案**：先查 NS 记录找到权威服务器，直接问它。
3. **验证 IP 归属**：返回的 IP whois 查归属，是 CDN 厂商还是陌生小机房。
4. **加密 DNS 对比**：走 TCP（+tcp）或 DoH 查询绕过 UDP 53 的链路篡改。
5. **检查本机与网关**：/etc/hosts、resolv.conf、路由器 DNS 设置（家庭路由器被改是高发）。

## 长期防御

DoH/DoT、HTTPDNS、DNSSEC（签名验证应答真伪）。
', '
# 1. 多 DNS 对比解析结果（任一不一致即疑似劫持/调度差异）
for dns in '''' ''@223.5.5.5'' ''@8.8.8.8'' ''@119.29.29.29''; do
  echo "== $dns =="; dig +short $dns example.com
done
# 2. 强制 TCP 查询绕过 UDP 链路篡改
dig +tcp @223.5.5.5 example.com +short
# 3. 直接问权威服务器拿标准答案
dig +short NS example.com
dig @$(dig +short NS example.com | head -1) example.com +short
# 4. 检查返回 IP 归属（需 whois）
whois $(dig +short example.com | tail -1) | grep -iE ''netname|orgname|country'' | head -5
# 5. 检查本机是否被改
cat /etc/hosts
cat /etc/resolv.conf
scutil --dns | grep nameserver    # macOS 看实际生效的 DNS
', 'DNS', '中等', 18 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'code' AND title = 'DNS劫持检测实战');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'code', 'frp内网穿透配置', 'frps/frpc 完整配置', '
## 场景

家里 NAS、公司开发机没有公网 IP，需要在外网 SSH 登录或访问内网 Web 服务。frp 是最流行的自建方案：公网服务器跑 frps，内网机器跑 frpc 并主动外连建立隧道。

## 配置要点

- `auth.token` 必须强密码，否则别人能蹭你的服务器。
- TCP 代理适合 SSH/数据库；HTTP 用 vhost 域名转发。
- dashboard 便于查看隧道状态，注意别暴露到公网。
- 安全组/防火墙放行 7000（控制通道）与所有 remotePort。
- 敏感服务建议用 stcp（访问方也需 frpc，不公网暴露端口）。

## 使用

配置好后 `./frps -c frps.toml`（服务器）、`./frpc -c frpc.toml`（内网），外部 `ssh -p 6000 user@公网IP` 即可连到内网机器。
', '
# ===== 公网服务器 frps.toml =====
bindPort = 7000
auth.method = "token"
auth.token = "change-me-to-strong-token"
webServer.addr = "127.0.0.1"      # dashboard 只监听本地，用 SSH 转发看
webServer.port = 7500
webServer.user = "admin"
webServer.password = "dashboard-pass"

# ===== 内网机器 frpc.toml =====
serverAddr = "x.x.x.x"            # 公网服务器 IP
serverPort = 7000
auth.method = "token"
auth.token = "change-me-to-strong-token"

# 把内网 SSH 映射到公网 6000 端口
[[proxies]]
name = "ssh"
type = "tcp"
localIP = "127.0.0.1"
localPort = 22
remotePort = 6000

# 把内网 Web 服务映射到公网 8080
[[proxies]]
name = "web"
type = "tcp"
localIP = "127.0.0.1"
localPort = 8080
remotePort = 8080

# 启动：
# ./frps -c frps.toml   （公网服务器）
# ./frpc -c frpc.toml   （内网机器，建议 systemd 常驻）
# 外部使用：ssh -p 6000 user@公网服务器IP  /  浏览器开 http://公网服务器IP:8080
', '内网穿透', '中等', 19 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'code' AND title = 'frp内网穿透配置');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'network', 'code', 'mitmproxy抓包实战', '中间人代理解 HTTPS 流量', '
## 场景

调试自己开发的 App/小程序，需要查看 HTTPS 接口的明文请求与响应（仅限授权范围内的调试与安全测试）。

## 原理与步骤

mitmproxy 做中间人：对客户端伪装成服务器（动态签发证书），对服务器伪装成客户端，两端各建一条 TLS。

1. 启动 mitmproxy 指定端口。
2. 客户端（手机/浏览器）HTTP 代理指向它。
3. 浏览器访问 mitm.it **安装信任** CA 证书——不做这步 HTTPS 全报证书错误。
4. 正常操作，流量明文可见。

## 局限与注意

- App 做了 SSL Pinning 会握手失败，需 Frida 绕过（仅限自己的应用）。
- curl 加 `-x` 走代理，`--cacert` 指定 CA 避免 -k。
- mitmdump 可写 Python 脚本改包、Mock、重放。
', '
# 1. 安装并启动（macOS）
brew install mitmproxy
mitmproxy -p 8889
# 2. 命令行验证（先浏览器访问 http://mitm.it 安装 CA 证书）
curl -x http://127.0.0.1:8889 --cacert ~/.mitmproxy/mitmproxy-ca-cert.pem https://example.com -sI
# 3. 脚本版：只打印 API 请求（保存为 filter.py）
#    from mitmproxy import http
#    def response(flow: http.HTTPFlow):
#        if ''/api/'' in flow.request.path:
#            print(flow.request.method, flow.request.pretty_url, flow.response.status_code)
mitmdump -p 8889 -s filter.py
# 4. Web 图形界面版
mitmweb -p 8889 --web-port 8081
# 5. 录制全部流量供事后分析
mitmdump -p 8889 -w /tmp/flows.mitm
', '抓包', '困难', 20 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'network' AND category = 'code' AND title = 'mitmproxy抓包实战');
