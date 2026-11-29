-- 同步学Golang 200 条差集到线上 D1（幂等：INSERT OR IGNORE；id 187 起）
-- 来源：simple-admin/server/core/seed_go.go（共 386 篇，D1 已有 186 篇）
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (187, 'basics', '编译流程概览', 'Go 编译四阶段：词法/语法分析（AST）→ 类型检查 → SSA 优化（中间表示）→ 生成机器码；gc 编译器（cmd/compile）是官方实现', 'Go 编译四阶段：词法/语法分析（AST）→ 类型检查 → SSA 优化（中间表示）→ 生成机器码；gc 编译器（cmd/compile）是官方实现。

对比 gccgo（GCC 前端）：gc 更快、生态主流；编译速度是 Go 的招牌（大型项目秒级）——Go 编译快是设计出来的（单元编译+无复杂泛型历史包袱）。', '', '', '进阶', 73, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (188, 'basics', 'GC 垃圾回收深入', 'Go GC 三色标记：白（待回收）/灰（已发现未扫描）/黑（存活）——标记-清除 + 写屏障（并发时保持三色不变式）', 'Go GC 三色标记：白（待回收）/灰（已发现未扫描）/黑（存活）——标记-清除 + 写屏障（并发时保持三色不变式）。

并发标记（STW 极短，<1ms）；GOGC 调触发频率（默认 100，内存换 CPU）；Go 未分代（大对象/小对象分治）。', '', '', '进阶', 74, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (189, 'basics', 'GMP 调度器', 'GMP 模型：G（goroutine）/M（OS 线程）/P（逻辑处理器，GOMAXPROCS 个）——M 必须绑定 P 才能跑 G，P 的本地队列 + 全局队列', 'GMP 模型：G（goroutine）/M（OS 线程）/P（逻辑处理器，GOMAXPROCS 个）——M 必须绑定 P 才能跑 G，P 的本地队列 + 全局队列。

工作窃取（P 空了偷别的 P 的 G）、hand off（M 阻塞时 P 带 G 找新 M）——goroutine 廉价的原因：用户态调度，切换不进内核。', '', '', '进阶', 75, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (190, 'basics', '内存分配器', 'Go 内存三级：mcache（P 私有，无锁）→ mcentral（按 size class 分，锁粒度小）→ mheap（全局页分配）', 'Go 内存三级：mcache（P 私有，无锁）→ mcentral（按 size class 分，锁粒度小）→ mheap（全局页分配）。

size class（67 种规格）减少碎片；tiny 分配器（<16B 无指针合并）；逃逸分析决定栈/堆——理解分配器就理解「为什么小对象快」。', '', '', '进阶', 76, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (191, 'basics', 'channel 实现原理', 'hchan 结构：环形缓冲（buf）+ 发送/接收等待队列（sendq/recvq）+ 锁——有缓冲走队列，无缓冲直接交接（发送方拷贝给接收方栈）', 'hchan 结构：环形缓冲（buf）+ 发送/接收等待队列（sendq/recvq）+ 锁——有缓冲走队列，无缓冲直接交接（发送方拷贝给接收方栈）。

select 的多个 channel 操作是「同时入队等待，任一就绪唤醒」——channel 是 Go 并发的心脏，值得读源码（runtime/chan.go 约 800 行）。', '', '', '进阶', 77, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (192, 'basics', 'select 实现原理', 'select 编译成 selectgo：把所有 case 的 channel 加锁排序（防死锁）→ 逐个尝试非阻塞收发 → 都不就绪则全部入队睡眠 → 被唤醒后重新竞争', 'select 编译成 selectgo：把所有 case 的 channel 加锁排序（防死锁）→ 逐个尝试非阻塞收发 → 都不就绪则全部入队睡眠 → 被唤醒后重新竞争。

随机选择就绪 case（防饥饿）；default 走非阻塞分支——select 不是「监听」，是「一次性多路尝试」。', '', '', '进阶', 78, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (193, 'basics', '接口实现原理', '接口两个字的值：itab（类型信息+方法表）+ data（数据指针）——iface（非空接口）与 eface（空接口，只有 type+data）', '接口两个字的值：itab（类型信息+方法表）+ data（数据指针）——iface（非空接口）与 eface（空接口，只有 type+data）。

动态派发：调接口方法 = 查 itab 方法表跳函数指针；接口比较（==）比较 itab+data——理解 itab 就理解接口的开销与 nil 接口陷阱。', '', '', '进阶', 79, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (194, 'basics', '反射深入 reflect', '反射三定律：接口→反射对象（TypeOf/ValueOf）、反射对象→接口（Interface()）、修改值需可寻址（CanSet/Elem）', '反射三定律：接口→反射对象（TypeOf/ValueOf）、反射对象→接口（Interface()）、修改值需可寻址（CanSet/Elem）。

性能成本（比直接调用慢 5-20 倍）——框架用反射（ORM/序列化），业务代码慎入；reflect 源码（type.go）是理解 Go 类型系统的地图。', '', '', '进阶', 80, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (195, 'basics', 'unsafe 深入', 'unsafe.Pointer 四种合法操作：任意类型指针↔unsafe.Pointer、unsafe.Pointer↔uintptr（可运算但立刻转回）', 'unsafe.Pointer 四种合法操作：任意类型指针↔unsafe.Pointer、unsafe.Pointer↔uintptr（可运算但立刻转回）。

经典用途：string/[]byte 零拷贝互转、结构体字段偏移访问、与 C 内存交互——每处 unsafe 都要注释「为什么安全」（go vet 查不出逻辑错）。', '', '', '进阶', 81, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (196, 'basics', '汇编入门', 'Go 汇编（Plan 9 风格）：MOVQ/LEAQ/CALL/RET 指令 + 伪寄存器（SP/FP/PC/SB）；go tool compile -S 看编译产物', 'Go 汇编（Plan 9 风格）：MOVQ/LEAQ/CALL/RET 指令 + 伪寄存器（SP/FP/PC/SB）；go tool compile -S 看编译产物。

用途：极致优化（手写 SIMD）、链接 C 库（非 cgo 方式）、理解调用约定——99% 不需要写，但读得懂能打开运行时源码的大门。', '', '', '进阶', 82, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (197, 'basics', 'cgo 入门', 'cgo 调用 C：import "C" + 注释块写 C 代码/#cgo 指令——Go 与 C 互操作（C 库/系统 API）', 'cgo 调用 C：import "C" + 注释块写 C 代码/#cgo 指令——Go 与 C 互操作（C 库/系统 API）。

代价：cgo 调用有开销（线程切换）、破坏交叉编译（CGO_ENABLED=0 是静态部署前提）——能用纯 Go 就不用 cgo（SQLite 的 modernc.org/sqlite 就是纯 Go 替代）。', '', '', '进阶', 83, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (198, 'basics', '构建约束 build tags', '构建约束：//go:build linux && amd64（文件名 _linux_amd64.go 也行）——按平台/自定义标签条件编译', '构建约束：//go:build linux && amd64（文件名 _linux_amd64.go 也行）——按平台/自定义标签条件编译。

应用：平台特定实现（epoll vs kqueue）、可选特性（debug/release 版本）、版本兼容（go1.20+）——多平台构建就靠它。', '', '', '进阶', 84, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (199, 'basics', 'go generate 代码生成', 'go generate 扫描 //go:generate 注释执行命令：stringer（枚举生成 String()）、mockgen（接口生成 mock）、protoc（生成 gRPC 代码）', 'go generate 扫描 //go:generate 注释执行命令：stringer（枚举生成 String()）、mockgen（接口生成 mock）、protoc（生成 gRPC 代码）。

哲学：生成代码进版本库（可读可调试），generate 只负责重新生成——把重复劳动交给工具，人只写一份定义。', '', '', '进阶', 85, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (200, 'basics', 'embed 嵌入资源', '//go:embed 把文件/目录嵌进二进制：embed.FS（文件系统接口）/[]byte/string——静态资源单二进制部署', '//go:embed 把文件/目录嵌进二进制：embed.FS（文件系统接口）/[]byte/string——静态资源单二进制部署。

用途：前端构建产物（embed 进 Go 服务）、SQL 迁移文件、模板——本项目 server 可以把 web/dist 嵌进来变成单文件应用。', '', '', '进阶', 86, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (201, 'basics', 'pprof 性能分析深入', 'pprof 四种采样：CPU（on-cpu 耗时）、heap（内存分配）、goroutine（协程堆栈）、block/mutex（阻塞锁竞争）', 'pprof 四种采样：CPU（on-cpu 耗时）、heap（内存分配）、goroutine（协程堆栈）、block/mutex（阻塞锁竞争）。

分析流：采 30 秒 profile → top 看热点函数 → list 看源码行 → web 看火焰图——优化前先画像，别猜。', '', '', '进阶', 87, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (202, 'basics', 'trace 执行追踪', 'go tool trace 看运行时事件：goroutine 调度、GC 周期、系统调用、网络阻塞——时间轴可视化整个程序的行为', 'go tool trace 看运行时事件：goroutine 调度、GC 周期、系统调用、网络阻塞——时间轴可视化整个程序的行为。

与 pprof 的互补：pprof 看「时间花在哪」，trace 看「时间怎么流的」（调度延迟/并行度）——性能问题的两幅眼镜。', '', '', '进阶', 88, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (203, 'basics', '逃逸分析深入', '逃逸分析决定变量在栈还是堆：go build -gcflags=''-m'' 看报告（escapes to heap / does not escape）', '逃逸分析决定变量在栈还是堆：go build -gcflags=''-m'' 看报告（escapes to heap / does not escape）。

常见逃逸：返回局部变量地址、闭包捕获、interface{} 装箱、切片扩容超阈值、大对象——栈分配零 GC 压力，能留栈就别上堆。', '', '', '进阶', 89, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (204, 'basics', '内联优化', '内联把小函数体展开到调用点（省调用开销+优化机会）：-gcflags=''-m -m'' 看内联决策；成本模型（节点数 <80 可内联）', '内联把小函数体展开到调用点（省调用开销+优化机会）：-gcflags=''-m -m'' 看内联决策；成本模型（节点数 <80 可内联）。

//go:noinline 禁止内联（调试用）；内联是编译器免费送的优化——写小函数（职责单一）自然受益。', '', '', '进阶', 90, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (205, 'basics', '编译优化 flags', '常用 flags：-ldflags=''-s -w''（去符号表缩体积）、-trimpath（去路径信息，可复现构建）、-buildvcs=false（CI 环境）', '常用 flags：-ldflags=''-s -w''（去符号表缩体积）、-trimpath（去路径信息，可复现构建）、-buildvcs=false（CI 环境）。

本项目 Dockerfile 就是 -ldflags=''-s -w'' + CGO_ENABLED=0——镜像 20MB 的秘诀。', '', '', '进阶', 91, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (206, 'basics', '链接器与二进制', 'Go 静态链接（默认无依赖单文件）vs 动态链接（CGO 时）；-ldflags -X main.Version=x 注入版本号（构建时打标）', 'Go 静态链接（默认无依赖单文件）vs 动态链接（CGO 时）；-ldflags -X main.Version=x 注入版本号（构建时打标）。

二进制解剖：text（代码）/rodata（只读数据）/data+bss——go tool nm/size 看符号和段大小，瘦身先找大对象。', '', '', '进阶', 92, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (207, 'basics', '测试进阶：mock', '接口 mock 三法：手写 fake（小接口直接写假实现）、mockgen 生成（gomock，接口→mock 代码）、嵌入桩（struct 嵌接口覆写方法）', '接口 mock 三法：手写 fake（小接口直接写假实现）、mockgen 生成（gomock，接口→mock 代码）、嵌入桩（struct 嵌接口覆写方法）。

哲学：面向接口编程让 mock 天然容易——本项目 service 层依赖 DB 接口化后，单测不用真数据库。', '', '', '进阶', 93, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (208, 'basics', '集成测试', '集成测试（连真 DB/Redis）：build tag 隔离（//go:build integration）+ testcontainers-go（Docker 起依赖）——CI 里跑真环境', '集成测试（连真 DB/Redis）：build tag 隔离（//go:build integration）+ testcontainers-go（Docker 起依赖）——CI 里跑真环境。

与单测分工：单测测逻辑（快而多）、集成测契约（慢而少）——测试金字塔的中间层，别全堆在 E2E。', '', '', '进阶', 94, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (209, 'basics', '模糊测试 fuzz', 'Go 1.18 fuzz：FuzzXxx(f *testing.F) + f.Add 种子 + f.Fuzz(func(t, data))——自动生成随机输入找崩溃', 'Go 1.18 fuzz：FuzzXxx(f *testing.F) + f.Add 种子 + f.Fuzz(func(t, data))——自动生成随机输入找崩溃。

发现的是「想不到的输入」（解析器/编解码器的边界 bug）——标准库 JSON/正则都靠 fuzz 抓虫。', '', '', '进阶', 95, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (210, 'basics', '基准测试进阶', 'BenchmarkXxx(b *testing.B) + b.Run 子基准 + b.SetBytes（吞吐）+ b.ReportAllocs（内存分配）——-benchmem 看 allocs/op', 'BenchmarkXxx(b *testing.B) + b.Run 子基准 + b.SetBytes（吞吐）+ b.ReportAllocs（内存分配）——-benchmem 看 allocs/op。

原则：基准要隔离（ResetTimer/StopTimer 排除准备时间）、防编译器优化掉（结果赋给包级变量）——优化前后的对比尺。', '', '', '进阶', 96, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (211, 'basics', '内存模型 memory model', 'Go 内存模型：happens-before 关系（channel 收发、锁、atomic 建立同步）——没有同步的并发读写是 data race（未定义行为）', 'Go 内存模型：happens-before 关系（channel 收发、锁、atomic 建立同步）——没有同步的并发读写是 data race（未定义行为）。

-race 检测器（go test -race / go run -race）——写并发必开；内存模型是「为什么需要 channel/锁」的理论根基。', '', '', '进阶', 97, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (212, 'basics', '原子操作深入', 'atomic 家族：Add（累加）/Load/Store（读写）/CompareAndSwap（CAS，无锁算法基石）/Value（任意类型原子值）', 'atomic 家族：Add（累加）/Load/Store（读写）/CompareAndSwap（CAS，无锁算法基石）/Value（任意类型原子值）。

CAS 循环（读-改-CAS 失败重试）是无锁栈/计数器的写法；atomic 比 Mutex 快（无上下文切换）但只适用于简单场景。', '', '', '进阶', 98, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (213, 'basics', 'channel 高级模式', '高级模式：select+timeout（超时控制）、nil channel 禁用分支（select 里 nil channel 永远阻塞，动态开关）、range+close（完成信号广播）', '高级模式：select+timeout（超时控制）、nil channel 禁用分支（select 里 nil channel 永远阻塞，动态开关）、range+close（完成信号广播）。

「关闭 channel 广播」是优雅退出全组 goroutine 的标准手法——close 一次，所有 range/recv 方收到零值。', '', '', '进阶', 99, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (214, 'basics', '并发控制深化', '信号量模式（buffered channel 当令牌）、计数信号量（限制 N 并发）、带超时的获取（select+time.After）', '信号量模式（buffered channel 当令牌）、计数信号量（限制 N 并发）、带超时的获取（select+time.After）。

golang.org/x/sync/semaphore 是带权重的标准实现——控制对下游（DB/API）的并发压力是保护系统的阀门。', '', '', '进阶', 100, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (215, 'basics', '网络编程深入 net', 'net 包进阶：TCP KeepAlive 配置、连接超时（Dialer.Timeout/Deadline）、Unix Socket（本机 IPC 零网络栈开销）', 'net 包进阶：TCP KeepAlive 配置、连接超时（Dialer.Timeout/Deadline）、Unix Socket（本机 IPC 零网络栈开销）。

net.ErrClosed 判断关闭错误；SetReadBuffer/SetWriteBuffer 调缓冲——网络调优先从「默认值适不适合」问起。', '', '', '进阶', 101, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (216, 'basics', 'HTTP/2 与 HTTP 客户端调优', 'Go http.Client 默认 HTTP/1.1，x/net/http2 自动协商；Transport 调优：MaxConnsPerHost（防单宿主连接洪峰）、IdleConnTimeout、TLSHandshakeTimeout', 'Go http.Client 默认 HTTP/1.1，x/net/http2 自动协商；Transport 调优：MaxConnsPerHost（防单宿主连接洪峰）、IdleConnTimeout、TLSHandshakeTimeout。

连接池复用是性能关键（新建连接 = TCP+TLS 握手几百 ms）——全局共享一个 Client，别每次新建。', '', '', '进阶', 102, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (217, 'basics', 'gRPC 实战', 'gRPC 四模式实战：一元（普通 RPC）、服务端流（订阅推送）、客户端流（批量上传）、双向流（聊天/实时协作）', 'gRPC 四模式实战：一元（普通 RPC）、服务端流（订阅推送）、客户端流（批量上传）、双向流（聊天/实时协作）。

拦截器（UnaryInterceptor/StreamInterceptor）做认证/日志/重试——与 Gin 中间件同构。', '', '', '进阶', 103, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (218, 'basics', '序列化深入 protobuf', 'Protobuf 编码：varint（变长整数）+ tag（字段号+类型）——比 JSON 小 3-10 倍；protoc 生成 + proto.Marshal/Unmarshal', 'Protobuf 编码：varint（变长整数）+ tag（字段号+类型）——比 JSON 小 3-10 倍；protoc 生成 + proto.Marshal/Unmarshal。

演进规则：只加字段（旧代码忽略未知字段）、不改字段号——前后兼容是二进制协议的生命线。', '', '', '进阶', 104, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (219, 'basics', '压缩 compress', 'compress/gzip（通用，HTTP 响应标配）、zlib、flate；zstd（klauspost/compress，更快压缩率更好，新项目首选）', 'compress/gzip（通用，HTTP 响应标配）、zlib、flate；zstd（klauspost/compress，更快压缩率更好，新项目首选）。

流式压缩（gzip.NewWriter 包 ResponseWriter）——大响应边生成边压缩，省内存省带宽。', '', '', '进阶', 105, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (220, 'basics', '加密深入 TLS', 'crypto/tls：证书加载（X509KeyPair）、TLS Config（MinVersion 1.2+、CipherSuites、InsecureSkipVerify 仅测试）', 'crypto/tls：证书加载（X509KeyPair）、TLS Config（MinVersion 1.2+、CipherSuites、InsecureSkipVerify 仅测试）。

mTLS（双向认证，服务间零信任）——自签证书在内网 mTLS 场景是标准实践。', '', '', '进阶', 106, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (221, 'basics', '认证授权机制', '认证三模式：Session（服务端状态，易撤销）、JWT（无状态，验签即过）、API Key（简单服务间）', '认证三模式：Session（服务端状态，易撤销）、JWT（无状态，验签即过）、API Key（简单服务间）。

授权：RBAC（角色）/ABAC（属性）/ACL（列表）——本项目 JWT+Casbin 的组合（认证无状态+授权策略化）是主流答案。', '', '', '进阶', 107, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (222, 'basics', '日志体系设计', '日志分层：Debug（调试细节）/Info（关键事件）/Warn（异常但可控）/Error（需要介入）——别全用 Info（噪音淹没信号）', '日志分层：Debug（调试细节）/Info（关键事件）/Warn（异常但可控）/Error（需要介入）——别全用 Info（噪音淹没信号）。

结构化（字段而非拼接）+ 采样（高频日志降采样）+ 级别动态调整——日志是给人看的，也是给机器（ELK/Loki）检索的。', '', '', '进阶', 108, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (223, 'basics', '配置管理哲学', '配置三源：默认值（代码）< 配置文件（环境差异）< 环境变量（密钥/容器）——十二要素的十二分虔诚', '配置三源：默认值（代码）< 配置文件（环境差异）< 环境变量（密钥/容器）——十二要素的十二分虔诚。

配置即代码（进版本库）但密钥除外（Secret 管理）；配置变更要可审计（GitOps）——本项目的 .env + config.go 分层就是实践。', '', '', '进阶', 109, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (224, 'basics', '代码组织哲学', 'Go 项目布局：cmd/（入口）+ internal/（私有包，外部不可 import）+ pkg/（可公开库）+ api/（接口定义）—— golang-standards/project-layout', 'Go 项目布局：cmd/（入口）+ internal/（私有包，外部不可 import）+ pkg/（可公开库）+ api/（接口定义）—— golang-standards/project-layout。

包的职责：按领域分（user/order）不按技术分（controller/service 大杂烩）——internal 是 Go 给的「私有边界」，善用它。', '', '', '进阶', 110, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (225, 'basics', '依赖管理进阶', 'go.work 工作区（多模块本地联调，Go 1.18+）；模块缓存代理（GOPROXY 链：公司代理→goproxy.cn→direct）', 'go.work 工作区（多模块本地联调，Go 1.18+）；模块缓存代理（GOPROXY 链：公司代理→goproxy.cn→direct）。

go mod tidy 的意外：会把间接依赖写进 go.mod（// indirect）——别手删，让工具管；版本冲突用 MVS（最小版本选择）理解。', '', '', '进阶', 111, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (226, 'basics', '泛型深入', '泛型进阶：类型集（~int 近似、| 并集、comparable）、推导局限（不能从返回类型推导）、泛型方法（Go 不支持，用泛型类型替代）', '泛型进阶：类型集（~int 近似、| 并集、comparable）、推导局限（不能从返回类型推导）、泛型方法（Go 不支持，用泛型类型替代）。

别为了泛型而泛型：简单场景接口/复制粘贴更清晰——Go 泛型是「甜点」不是「主食」，这是设计者的克制。', '', '', '进阶', 112, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (227, 'basics', 'range-over-func 迭代器', 'Go 1.23 range-over-func：func Seq[T any](s []T) iter.Seq[T] { return func(yield func(T) bool) {...} }——自定义类型也能被 range', 'Go 1.23 range-over-func：func Seq[T any](s []T) iter.Seq[T] { return func(yield func(T) bool) {...} }——自定义类型也能被 range。

iter.Seq/Seq2（单值/键值对）+ slices/maps 包的 Collect/Sorted——迭代器协议让「遍历」成为语言级抽象，读源码库（slices 包）收获巨大。', '', '', '进阶', 113, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (228, 'basics', 'slog 结构化日志', 'slog（Go 1.21 标准库）：log/slog 结构化日志——slog.Info("msg", "key", val) 输出 JSON/Text；Handler 可插拔（写文件/ELK）', 'slog（Go 1.21 标准库）：log/slog 结构化日志——slog.Info("msg", "key", val) 输出 JSON/Text；Handler 可插拔（写文件/ELK）。

比 zap 标准（零依赖）、比 log 现代——新项目直接用 slog，老项目（本项目）的 Zap 继续服役，迁移价值看情况。', '', '', '进阶', 114, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (229, 'basics', 'maps/slices/cmp 包', 'Go 1.21 三个新包：slices（Sort/Contains/Index/Clone/Compact/Concat）、maps（Keys/Values/Equal/Clone）、cmp（Compare/Or 取首个非零）', 'Go 1.21 三个新包：slices（Sort/Contains/Index/Clone/Compact/Concat）、maps（Keys/Values/Equal/Clone）、cmp（Compare/Or 取首个非零）。

告别手写 for 循环的「土法工具函数」——标准库终于补上了集合操作的课；x/exp/slices 的老代码可以迁过来了。', '', '', '进阶', 115, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (230, 'basics', 'unique 包', 'Go 1.23 unique 包：字符串驻留（interning）——相同字符串共享一份内存（Handle 比较 O(1)）', 'Go 1.23 unique 包：字符串驻留（interning）——相同字符串共享一份内存（Handle 比较 O(1)）。

应用：高基数字符串去重（标签/路径/域名）——省内存且比较快，编译器/解释器的符号表就是这么干的。', '', '', '进阶', 116, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (231, 'basics', '依赖注入实战', 'Go 的 DI 不需要框架：构造函数注入（NewXxx 接收依赖）+ 接口解耦——main 函数组装依赖图（composition root）', 'Go 的 DI 不需要框架：构造函数注入（NewXxx 接收依赖）+ 接口解耦——main 函数组装依赖图（composition root）。

大型项目用 wire（编译期生成）/fx（运行时反射）——本项目手动注入（api 层拿 service 实例），百行内清晰可维护，这是 Go 的克制美学。', '', '', '工程', 117, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (232, 'basics', '项目布局实战', '实战布局：cmd/server/main.go（入口）→ internal/api（handler）→ internal/service（业务）→ internal/model（数据）→ internal/config、internal/middleware', '实战布局：cmd/server/main.go（入口）→ internal/api（handler）→ internal/service（业务）→ internal/model（数据）→ internal/config、internal/middleware。

依赖方向：api → service → model（单向）；共享工具放 internal/pkg——本项目就是这个布局的教科书。', '', '', '工程', 118, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (233, 'basics', '错误处理哲学', 'Go 错误哲学三原则：错误是值（显式处理，不抛异常）、快速失败（出错立刻返回，别藏着）、添加上下文（fmt.Errorf %w 包装，保留链路）', 'Go 错误哲学三原则：错误是值（显式处理，不抛异常）、快速失败（出错立刻返回，别藏着）、添加上下文（fmt.Errorf %w 包装，保留链路）。

反模式：吞错误（_ 忽略）、panic 当流程控制、错误信息不 actionable——「if err != nil」不是噪音，是 Go 的诚实。', '', '', '工程', 119, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (234, 'basics', '代码审查清单', 'Go CR 清单：错误处理了吗（每个 err）、并发安全吗（共享变量有锁吗）、资源释放了吗（defer Close）、测试覆盖了吗（表驱动）', 'Go CR 清单：错误处理了吗（每个 err）、并发安全吗（共享变量有锁吗）、资源释放了吗（defer Close）、测试覆盖了吗（表驱动）。

风格交给 gofmt/go vet/golangci-lint（静态检查工具链）——人只审逻辑和设计，机器管格式和规范。', '', '', '工程', 120, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (235, 'basics', '接口设计进阶', '接口四原则：小接口（1-2 方法）、消费方定义（使用处声明需要的接口）、接受接口返回结构体、不为一两个实现过早抽象', '接口四原则：小接口（1-2 方法）、消费方定义（使用处声明需要的接口）、接受接口返回结构体、不为一两个实现过早抽象。

「接口污染」反模式：每 struct 配一个 interface——接口是解耦工具不是仪式，需要 mock/多实现时才定义。', '', '', '工程', 121, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (236, 'basics', '包设计原则', '包设计三原则：单一职责（一个包干一件事）、最小导出（小写优先，导出是承诺）、避免循环依赖（依赖单向，必要时用接口打破）', '包设计三原则：单一职责（一个包干一件事）、最小导出（小写优先，导出是承诺）、避免循环依赖（依赖单向，必要时用接口打破）。

包名即文档（短而准：io/http/json）；util/common 是垃圾桶（拒绝）；internal 保护实现细节——好包设计让项目三年后还能看懂。', '', '', '工程', 122, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (237, 'basics', '并发编程实战清单', '并发五问：共享数据在哪（谁拥有）？怎么同步（锁/channel/atomic）？goroutine 怎么退出（context/done）？错误怎么传（errgroup）？泄漏了吗（NumGoroutine 监控）？

口诀：能 channel 不共享，能 atomic 不锁，能 WaitGroup 不 sleep——并发 bug 都是「没想清楚所有权」', '并发五问：共享数据在哪（谁拥有）？怎么同步（锁/channel/atomic）？goroutine 怎么退出（context/done）？错误怎么传（errgroup）？泄漏了吗（NumGoroutine 监控）？

口诀：能 channel 不共享，能 atomic 不锁，能 WaitGroup 不 sleep——并发 bug 都是「没想清楚所有权」。', '', '', '工程', 123, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (238, 'basics', '性能优化方法论', '优化五步法：定义目标（P99 < 100ms）→ 基准测试（benchstat 对比）→ profile 找热点（pprof）→ 一次只改一处 → 验证回归', '优化五步法：定义目标（P99 < 100ms）→ 基准测试（benchstat 对比）→ profile 找热点（pprof）→ 一次只改一处 → 验证回归。

优化的二八定律：80% 时间在一个热点（先优化它）；过早优化是万恶之源（Knuth）——先写对，再写快。', '', '', '工程', 124, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (239, 'basics', '内存优化实战', '内存优化四招：减少分配（sync.Pool 复用/预分配容量）、小对象合并（tiny 分配）、指针换值（小结构体直接传值）、字符串驻留（unique）', '内存优化四招：减少分配（sync.Pool 复用/预分配容量）、小对象合并（tiny 分配）、指针换值（小结构体直接传值）、字符串驻留（unique）。

pprof heap 看分配热点；allocs/op 是核心指标——本项目 JSON 响应池化后 GC 压力减半，数据说话。', '', '', '工程', 125, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (240, 'basics', 'CPU 优化实战', 'CPU 优化：热点内联（小函数）、减少间接（接口→具体类型热路径）、批量处理（缓存友好）、SIMD（汇编/向量库）', 'CPU 优化：热点内联（小函数）、减少间接（接口→具体类型热路径）、批量处理（缓存友好）、SIMD（汇编/向量库）。

先看 pprof 的 flat vs cum（自身耗时 vs 含调用）——优化 flat 高的函数；编译器已经很强，别和它对赌除非有数据。', '', '', '工程', 126, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (241, 'basics', '测试策略金字塔', '测试金字塔：单测 70%（快、隔离、毫秒级）→ 集成 20%（真依赖、秒级）→ E2E 10%（全链路、分钟级）', '测试金字塔：单测 70%（快、隔离、毫秒级）→ 集成 20%（真依赖、秒级）→ E2E 10%（全链路、分钟级）。

测试即文档（表驱动案例就是需求说明）；CI 门禁（测试不过不能合）——覆盖率看趋势不看绝对值（80% 健康线）。', '', '', '工程', 127, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (242, 'basics', '文档与注释规范', '注释规范：包注释（doc.go 或文件头）、导出符号必注释（golint 要求）、注释说「为什么」而非「是什么」', '注释规范：包注释（doc.go 或文件头）、导出符号必注释（golint 要求）、注释说「为什么」而非「是什么」。

godoc 自动生成文档站；示例代码（ExampleXxx）可测试可运行——好文档是开源项目的门面，也是给自己的时光机。', '', '', '工程', 128, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (243, 'basics', '版本发布流程', '发布流程：语义化版本（v1.x.y）→ CHANGELOG（keepachangelog 格式）→ git tag → CI 构建（多平台二进制+Docker 镜像）→ Release Notes', '发布流程：语义化版本（v1.x.y）→ CHANGELOG（keepachangelog 格式）→ git tag → CI 构建（多平台二进制+Docker 镜像）→ Release Notes。

GoReleaser 一键搞定（交叉编译+打包+发布+Homebrew）——Go 项目发布的行业标准。', '', '', '工程', 129, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (244, 'basics', '开源协作礼仪', '开源协作：Issue 模板（复现步骤/环境/期望）、PR 小而专（一个 PR 一件事）、Commit 规范（conventional commits）', '开源协作：Issue 模板（复现步骤/环境/期望）、PR 小而专（一个 PR 一件事）、Commit 规范（conventional commits）。

Code Review 对事不对人（建议而非命令）；维护者响应速度是项目活力指标——参与开源从提一个好 Issue 开始。', '', '', '工程', 130, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (245, 'basics', '调试技巧大全', '调试五件套：delve（dlv，断点调试器）、pprof（性能）、trace（调度）、日志（兜底）、fmt.Printf（永远有效）', '调试五件套：delve（dlv，断点调试器）、pprof（性能）、trace（调度）、日志（兜底）、fmt.Printf（永远有效）。

dlv debug 附加进程/远程调试；核心 dump 分析；调试是科学（假设-验证），不是玄学。', '', '', '工程', 131, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (246, 'basics', '技术选型原则', '选型四问：社区活跃度（GitHub stars/更新频率）？文档质量？生产案例（谁在用于什么规模）？团队熟悉度？

「无聊的技术」往往是对的（成熟稳定）——追新框架的成本是踩坑；本项目的 Gin/GORM 都是「无聊但可靠」的选择', '选型四问：社区活跃度（GitHub stars/更新频率）？文档质量？生产案例（谁在用于什么规模）？团队熟悉度？

「无聊的技术」往往是对的（成熟稳定）——追新框架的成本是踩坑；本项目的 Gin/GORM 都是「无聊但可靠」的选择。', '', '', '工程', 132, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (247, 'basics', '重构实战技巧', '重构手法：小步快走（每步可编译可测试）、测试护航（先补测试再动刀）、提取函数/类型（IDE 辅助）、死代码删除（别留着「可能有用」）', '重构手法：小步快走（每步可编译可测试）、测试护航（先补测试再动刀）、提取函数/类型（IDE 辅助）、死代码删除（别留着「可能有用」）。

坏味道信号：重复代码（三次法则）、过长函数（>50 行）、过深嵌套（>3 层）——重构是日常习惯，不是大扫除。', '', '', '工程', 133, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (248, 'basics', '代码度量与质量', '质量度量：圈复杂度（gocyclo <10）、重复率、测试覆盖率、技术债（SonarQube）；linter 全家桶（golangci-lint 集成 50+ 检查）', '质量度量：圈复杂度（gocyclo <10）、重复率、测试覆盖率、技术债（SonarQube）；linter 全家桶（golangci-lint 集成 50+ 检查）。

指标是仪表不是目标（Goodhart 定律）——覆盖率 100% 的烂代码不如 70% 的好测试；质量是设计出来的，不是度量出来的。', '', '', '工程', 134, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (249, 'basics', 'API 设计原则', 'API 设计：REST 资源命名（复数名词）、动词用 HTTP 方法、错误格式统一（code/msg/details）、版本策略（URL 前缀 /v1）', 'API 设计：REST 资源命名（复数名词）、动词用 HTTP 方法、错误格式统一（code/msg/details）、版本策略（URL 前缀 /v1）。

分页（cursor 优于 offset）、幂等（POST 重试安全）、向后兼容（只加不改字段）——好 API 是自文档的，坏 API 是客服热线。', '', '', '工程', 135, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (250, 'basics', '微服务拆分原则', '拆分原则：单一职责（一个服务一个业务域）、数据自治（各自数据库，不共享表）、小团队 ownership（两披萨团队）', '拆分原则：单一职责（一个服务一个业务域）、数据自治（各自数据库，不共享表）、小团队 ownership（两披萨团队）。

别按技术层拆（用户服务/订单服务按业务拆）；分布式成本（网络/一致性/运维）——单体优先，痛了再拆，微服务是解药也是毒药。', '', '', '工程', 136, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (251, 'basics', '分布式事务', '分布式事务方案：Saga（长事务拆本地事务+补偿）、TCC（Try-Confirm-Cancel）、最终一致性（消息队列+幂等消费）', '分布式事务方案：Saga（长事务拆本地事务+补偿）、TCC（Try-Confirm-Cancel）、最终一致性（消息队列+幂等消费）。

原则：能不用就不用（单库事务最优）、必须用选 Saga+消息（最实用）——CAP 定理下，可用性与一致性的权衡是架构的日常。', '', '', '工程', 137, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (252, 'basics', '幂等设计', '幂等设计：唯一请求 ID（客户端生成，服务端去重）、数据库唯一约束（天然幂等）、状态机（只有合法转移才执行）', '幂等设计：唯一请求 ID（客户端生成，服务端去重）、数据库唯一约束（天然幂等）、状态机（只有合法转移才执行）。

支付/订单必须幂等（网络重试是常态）——本项目复习进度更新（UPSERT）就是幂等的（重复执行结果一致）。', '', '', '工程', 138, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (253, 'basics', '限流与降级', '限流：令牌桶（平滑突发）/漏桶（恒定速率）/滑动窗口（精确）；单机用 x/time/rate，分布式用 Redis+Lua', '限流：令牌桶（平滑突发）/漏桶（恒定速率）/滑动窗口（精确）；单机用 x/time/rate，分布式用 Redis+Lua。

降级：熔断（下游挂了自己活）/兜底数据（缓存旧值）/功能降级（非核心先停）——雪崩时保住核心链路，这是系统的救生衣。', '', '', '工程', 139, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (254, 'basics', '重试与补偿', '重试策略：指数退避+jitter（防雪崩）、最大次数+总超时、可重入检查（幂等才重试）、死信队列（重试失败进 DLQ 人工处理）', '重试策略：指数退避+jitter（防雪崩）、最大次数+总超时、可重入检查（幂等才重试）、死信队列（重试失败进 DLQ 人工处理）。

补偿：失败回滚（Saga 的补偿动作）——「设计重试时就想好放弃后怎么办」是分布式思维的分水岭。', '', '', '工程', 140, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (255, 'basics', '缓存一致性', '缓存一致性方案：Cache-Aside（先更库再删缓存，最终一致）、延迟双删（写后 sleep 再删，防并发回写旧值）、binlog 订阅（Canal/Debezium 异步失效）', '缓存一致性方案：Cache-Aside（先更库再删缓存，最终一致）、延迟双删（写后 sleep 再删，防并发回写旧值）、binlog 订阅（Canal/Debezium 异步失效）。

没有完美方案：接受最终一致（TTL 兜底）+ 关键数据直读库——「缓存是优化不是真相」是缓存使用的最高原则。', '', '', '工程', 141, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (256, 'basics', '数据库优化实战', 'DB 优化顺序：慢查询日志（找 Top N）→ EXPLAIN（看执行计划）→ 索引（80% 的答案）→ SQL 改写（避免函数/隐式转换）→ 架构（缓存/读写分离/分库）', 'DB 优化顺序：慢查询日志（找 Top N）→ EXPLAIN（看执行计划）→ 索引（80% 的答案）→ SQL 改写（避免函数/隐式转换）→ 架构（缓存/读写分离/分库）。

N+1 是 ORM 的头号坑（Preload/JOIN 解决）——数据库慢先查索引和 N+1，别上来就换数据库。', '', '', '工程', 142, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (257, 'basics', 'SQL 反模式', 'SQL 反模式：SELECT *（拿不需要的列）、隐式类型转换（索引失效）、OR 多条件（用 IN/UNION）、大 OFFSET 分页（游标替代）、函数包列（表达式索引救）', 'SQL 反模式：SELECT *（拿不需要的列）、隐式类型转换（索引失效）、OR 多条件（用 IN/UNION）、大 OFFSET 分页（游标替代）、函数包列（表达式索引救）。

EXPLAIN 是照妖镜——每个慢查询都值得看执行计划；索引不是银弹（写放大），按需创建定期清理。', '', '', '工程', 143, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (258, 'basics', '连接池调优', '连接池参数：MaxOpenConns（按 DB 承受力）、MaxIdleConns（预热保持）、ConnMaxLifetime（防 LB 断连，<服务端 wait_timeout）', '连接池参数：MaxOpenConns（按 DB 承受力）、MaxIdleConns（预热保持）、ConnMaxLifetime（防 LB 断连，<服务端 wait_timeout）。

监控：db.Stats()（OpenConnections/InUse/Idle/WaitCount）——WaitCount 高说明池小了；池不是越大越好（DB 连接是昂贵资源）。', '', '', '工程', 144, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (259, 'basics', '消息队列实战', 'MQ 使用模式：发布订阅（事件广播）、工作队列（任务分发）、请求应答（RPC 语义）；消息三要素：幂等消费、顺序保证（分区键）、死信处理', 'MQ 使用模式：发布订阅（事件广播）、工作队列（任务分发）、请求应答（RPC 语义）；消息三要素：幂等消费、顺序保证（分区键）、死信处理。

Kafka（高吞吐日志）vs RabbitMQ（路由灵活）vs NATS（轻量低延迟）——选型看吞吐和延迟需求；消息不是万能的（一致性成本）。', '', '', '工程', 145, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (260, 'basics', '任务调度实战', '定时任务三方案：cron 库（单机，robfig/cron）、分布式锁+cron（多实例防重）、任务队列（asynq，延时+重试+持久化）', '定时任务三方案：cron 库（单机，robfig/cron）、分布式锁+cron（多实例防重）、任务队列（asynq，延时+重试+持久化）。

关键问题：多实例别重复执行（分布式锁/选主）、失败要告警（别静默）、任务要幂等——本项目的复习提醒功能适合 asynq。', '', '', '工程', 146, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (261, 'basics', 'WebSocket 生产实践', 'WS 生产清单：心跳保活（30s ping/pong）、断线重连（指数退避）、消息确认（ACK+重发）、连接数限制（单实例上限+水平扩展）', 'WS 生产清单：心跳保活（30s ping/pong）、断线重连（指数退避）、消息确认（ACK+重发）、连接数限制（单实例上限+水平扩展）。

广播架构：单实例 channel 群发 → 多实例用 Redis Pub/Sub 桥接——本项目 WS 代理的单实例转发是起点，集群要消息总线。', '', '', '工程', 147, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (262, 'basics', 'SSE 服务器推送', 'SSE（Server-Sent Events）：单向服务器推送（文本流，HTTP 长连接）——比 WebSocket 轻（自动重连/HTTP 友好）', 'SSE（Server-Sent Events）：单向服务器推送（文本流，HTTP 长连接）——比 WebSocket 轻（自动重连/HTTP 友好）。

Go 实现：Flusher 接口逐条写 + 心跳注释行——通知/进度/日志推送场景，SSE 往往比 WS 更合适（本项目 AI 流式输出就是 SSE）。', '', '', '工程', 148, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (263, 'basics', '文件上传下载实战', '上传实战：分片上传（大文件断点续传）、秒传（hash 去重）、病毒扫描（ClamAV）、对象存储直传（预签名 URL 免过服务器）', '上传实战：分片上传（大文件断点续传）、秒传（hash 去重）、病毒扫描（ClamAV）、对象存储直传（预签名 URL 免过服务器）。

下载：Range 请求（断点续传）/流式（io.Copy 边读边写）——本项目 Sealos 对象存储直传就是最优路径（不过服务器带宽）。', '', '', '工程', 149, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (264, 'basics', '图片处理实战', '图片处理：缩放（imaging/disintegration）、缩略图（lanczos 算法保质量）、格式转换（webp 省 30%）、水印（叠加绘制）', '图片处理：缩放（imaging/disintegration）、缩略图（lanczos 算法保质量）、格式转换（webp 省 30%）、水印（叠加绘制）。

存储策略：原图+多尺寸缩略图（CDN 分发）——本项目相册的直接对象存储 URL 是轻量方案，流量大了上 CDN+图片处理服务。', '', '', '工程', 150, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (265, 'basics', '搜索功能实战', '搜索方案：SQL LIKE（小数据）→ PG 全文检索（tsvector，中文 zhparser）→ Elasticsearch（大数据/复杂查询）', '搜索方案：SQL LIKE（小数据）→ PG 全文检索（tsvector，中文 zhparser）→ Elasticsearch（大数据/复杂查询）。

中文搜索分词是关键（jieba/go-jieba）；搜索体验=召回率+排序（相关度+时间衰减）——本项目条目搜索用 PG 全文检索足够。', '', '', '工程', 151, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (266, 'basics', '权限系统设计', '权限模型演进：ACL（直接授权）→ RBAC（角色）→ ABAC（属性条件）→ ReBAC（关系，Google Zanzibar）', '权限模型演进：ACL（直接授权）→ RBAC（角色）→ ABAC（属性条件）→ ReBAC（关系，Google Zanzibar）。

RBAC 是主流（角色聚合权限）——本项目 Casbin RBAC + 按钮级 perm；数据级权限（行级）用 PG RLS 是数据库层的终极方案。', '', '', '工程', 152, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (267, 'basics', '多租户架构', '多租户三模式：独立数据库（隔离最强成本最高）、共享库独立 schema（PG schema 隔离）、共享表+tenant_id（成本最低，RLS 强制隔离）', '多租户三模式：独立数据库（隔离最强成本最高）、共享库独立 schema（PG schema 隔离）、共享表+tenant_id（成本最低，RLS 强制隔离）。

选型看客户等级（大客户独立库，小客户共享表）——本项目 user_id 隔离是共享表模式，RLS 可加固到数据库层。', '', '', '工程', 153, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (268, 'basics', '灰度发布', '灰度策略：按用户（白名单/百分比）/按地域/按设备——新版本先给 5% 流量，指标正常再全量', '灰度策略：按用户（白名单/百分比）/按地域/按设备——新版本先给 5% 流量，指标正常再全量。

实现：网关权重路由（Nginx/Envoy）/特性开关（Feature Flag）——发布不是二进制开关，是旋钮；快速回滚能力是灰度的底气。', '', '', '工程', 154, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (269, 'basics', '监控告警体系', '监控三支柱：Metrics（Prometheus 指标）+ Logs（Loki 日志）+ Traces（Jaeger 链路）；告警分级（P0 电话/P1 短信/P2 邮件）', '监控三支柱：Metrics（Prometheus 指标）+ Logs（Loki 日志）+ Traces（Jaeger 链路）；告警分级（P0 电话/P1 短信/P2 邮件）。

黄金指标：RED（Rate/Errors/Duration）+ USE（Utilization/Saturation/Errors）——告警要 actionable（能行动才告警，否则是噪音）。', '', '', '工程', 155, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (270, 'basics', '故障应急手册', '应急流程：止血优先（回滚/限流/降级）→ 定位（监控/日志/变更记录）→ 修复 → 复盘（不指责文化，改流程）', '应急流程：止血优先（回滚/限流/降级）→ 定位（监控/日志/变更记录）→ 修复 → 复盘（不指责文化，改流程）。

「先恢复后查因」是铁律；复盘产出：时间线+根因+行动项——每个故障都是系统的学费，别白交。', '', '', '工程', 156, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (271, 'basics', '技术债务管理', '技术债分类：刻意债（快速上线，计划偿还）vs 意外债（设计失误）；利率（利息=维护成本随时间增长）', '技术债分类：刻意债（快速上线，计划偿还）vs 意外债（设计失误）；利率（利息=维护成本随时间增长）。

管理：债务登记（可见才可还）+ 重构预算（20% 时间还债）——零债务是神话，可控的债务是杠杆，失控的债务是棺材。', '', '', '工程', 157, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (272, 'basics', 'Go 学习路线全景', '路线全景：语法（2 周）→ 标准库（2 周）→ 并发（2 周，Go 的灵魂）→ 项目实战（1 月，CRUD+部署）→ 深入（运行时/性能，持续）', '路线全景：语法（2 周）→ 标准库（2 周）→ 并发（2 周，Go 的灵魂）→ 项目实战（1 月，CRUD+部署）→ 深入（运行时/性能，持续）。

资源：官方 Tour + Effective Go + 100 Go Mistakes + 本项目源码——学完本模块 186 篇，你已经超过 80% 的 Go 使用者。', '', '', '工程', 158, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (273, 'framework', 'Gin 路由内部原理', 'Gin 路由用 radix 树（压缩前缀树）：路由注册建树，请求匹配走树——O(路径长度) 查找，比遍历快几个量级', 'Gin 路由用 radix 树（压缩前缀树）：路由注册建树，请求匹配走树——O(路径长度) 查找，比遍历快几个量级。

路由优先级：静态 > 参数 > 通配；路由冲突（/users/new 与 /users/:id）——radix 树让静态优先于参数，理解它才能设计好 API 路径。', '', '', '实战', 57, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (274, 'framework', 'Gin 上下文与对象池', 'gin.Context 用 sync.Pool 复用（每请求从池取，用完归还重置）——GC 压力小，高并发下省内存', 'gin.Context 用 sync.Pool 复用（每请求从池取，用完归还重置）——GC 压力小，高并发下省内存。

坑：别把 c 存起来异步用（请求结束 c 被回收复用）——异步场景要 c.Copy()；这是 Gin 最常见的事故源。', '', '', '实战', 58, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (275, 'framework', 'Gin 绑定器深入', '绑定流程：Content-Type 判断格式 → 对应 binding 实现 → validator 校验 → 错误聚合返回 400', '绑定流程：Content-Type 判断格式 → 对应 binding 实现 → validator 校验 → 错误聚合返回 400。

自定义绑定（实现 Binding 接口）/自定义验证（validator 注册）——绑定层是 API 的守门员，规则写清楚请求就干净。', '', '', '实战', 59, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (276, 'framework', 'Gin 渲染器', '渲染器：JSON（默认）/XML/YAML/ProtoBuf/HTML/文件——c.JSON 之外的世界；内容协商（按 Accept 头选格式）', '渲染器：JSON（默认）/XML/YAML/ProtoBuf/HTML/文件——c.JSON 之外的世界；内容协商（按 Accept 头选格式）。

自定义渲染（实现 render.Render）——输出层可插拔；本项目全 JSON，但知道 c.ProtoBuf 存在（内部服务提效用）。', '', '', '实战', 60, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (277, 'framework', 'Gin 生产部署清单', '生产清单：ReleaseMode（关调试）/TrustedProxies（限代理 IP）/超时三件套（ReadTimeout/WriteTimeout/IdleTimeout）/优雅停机/HTTPS', '生产清单：ReleaseMode（关调试）/TrustedProxies（限代理 IP）/超时三件套（ReadTimeout/WriteTimeout/IdleTimeout）/优雅停机/HTTPS。

反代后拿真实 IP（X-Forwarded-For 配 TrustedProxies）；健康检查端点；pprof 只在内部端口——上线前的最后一公里。', '', '', '实战', 61, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (278, 'framework', 'Gin 文件服务器优化', '静态文件优化：预压缩（gzip/brotli 静态文件直接发）/缓存头（Cache-Control max-age+hash 指纹）/Range 支持（断点续传）', '静态文件优化：预压缩（gzip/brotli 静态文件直接发）/缓存头（Cache-Control max-age+hash 指纹）/Range 支持（断点续传）。

embed.FS 嵌入 + http.FS 适配——单二进制全栈部署（Go 服务+前端产物），本项目可以这样玩。', '', '', '实战', 62, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (279, 'framework', 'Gin pprof 集成', 'Gin 挂 pprof：ginpprof 库或手动 r.GET("/debug/pprof/*any", handler)——生产环境加鉴权（仅内网/管理员）', 'Gin 挂 pprof：ginpprof 库或手动 r.GET("/debug/pprof/*any", handler)——生产环境加鉴权（仅内网/管理员）。

压测时开 CPU profile（30s），定位热点——本项目上线前的性能体检就靠它。', '', '', '实战', 63, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (280, 'framework', 'GORM 连接池实战', '连接池实战配置：MaxOpenConns=50（按 DB 算）、MaxIdleConns=10、ConnMaxLifetime=1h（< PG 的 idle_timeout）', '连接池实战配置：MaxOpenConns=50（按 DB 算）、MaxIdleConns=10、ConnMaxLifetime=1h（< PG 的 idle_timeout）。

监控 db.Stats()：WaitCount 持续增长=池小了；连接泄漏（忘了 Close Rows）——本项目高并发前先压测连接池。', '', '', '实战', 64, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (281, 'framework', 'GORM 事务进阶', '事务进阶：嵌套事务（SavePoint 部分回滚）/只读事务（性能优化）/事务隔离级别设置（sql.TxOptions）', '事务进阶：嵌套事务（SavePoint 部分回滚）/只读事务（性能优化）/事务隔离级别设置（sql.TxOptions）。

陷阱：事务里用 db 不用 tx（脱离事务！）/事务里做 RPC 调用（长事务持锁）——事务要短，慢操作放事务外。', '', '', '实战', 65, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (282, 'framework', 'GORM 锁机制', '锁：行锁（clause.Locking{Strength: "UPDATE"} 即 SELECT FOR UPDATE）/共享锁（SHARE）/NOWAIT/SKIP LOCKED（队列语义）', '锁：行锁（clause.Locking{Strength: "UPDATE"} 即 SELECT FOR UPDATE）/共享锁（SHARE）/NOWAIT/SKIP LOCKED（队列语义）。

乐观锁（version 字段 + WHERE version=?）vs 悲观锁（FOR UPDATE）——库存扣减用乐观锁，账务用悲观锁。', '', '', '实战', 66, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (283, 'framework', 'GORM 慢查询治理', '慢查询治理：Logger 配置 SlowThreshold（>200ms 记录）/开启参数化日志（看真实 SQL）/EXPLAIN 分析', '慢查询治理：Logger 配置 SlowThreshold（>200ms 记录）/开启参数化日志（看真实 SQL）/EXPLAIN 分析。

治理套路：加索引（80%）/改写法（避免函数包列）/拆查询（大 JOIN 拆开）——别先怪 ORM，SQL 才是根本。', '', '', '实战', 67, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (284, 'framework', 'GORM 多租户', '多租户方案：共享表+tenant_id（Scopes 自动加条件）/独立 schema（search_path 切换）/独立库（数据源路由）', '多租户方案：共享表+tenant_id（Scopes 自动加条件）/独立 schema（search_path 切换）/独立库（数据源路由）。

Scopes 统一注入租户条件（db.Scopes(TenantScope(tid))）——本项目 user_id 隔离的升级版，RLS 在数据库层兜底。', '', '', '实战', 68, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (285, 'framework', 'GORM 审计日志', '审计实现：钩子（BeforeUpdate/Delete 记录旧值）+ 审计表（谁/何时/改了什么/旧值新值）', '审计实现：钩子（BeforeUpdate/Delete 记录旧值）+ 审计表（谁/何时/改了什么/旧值新值）。

gorm 的 callbacks 机制插入自定义逻辑——合规要求（等保/金融）的标配，事后追溯的铁证。', '', '', '实战', 69, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (286, 'framework', 'GORM 缓存层', 'GORM 缓存：查询结果缓存（Redis 二级缓存）/缓存插件（gorm-cache 或手写 Scope 拦截）', 'GORM 缓存：查询结果缓存（Redis 二级缓存）/缓存插件（gorm-cache 或手写 Scope 拦截）。

Cache-Aside 模式（先缓存 miss 查库回写）——热点数据（科目列表/菜单）缓存后 DB 压力减半，本项目可落地。', '', '', '实战', 70, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (287, 'framework', 'GORM 批量操作', '批量：CreateInBatches（分批插入，防大事务）/Upsert（ON CONFLICT）/批量更新（CASE WHEN 或临时表）', '批量：CreateInBatches（分批插入，防大事务）/Upsert（ON CONFLICT）/批量更新（CASE WHEN 或临时表）。

万级插入用 CreateInBatches(1000)——比循环 Create 快 10 倍；大批量导入先关索引/约束，导完重建。', '', '', '实战', 71, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (288, 'framework', 'Redis 数据结构应用', 'Redis 五结构应用：String（缓存/计数器）、Hash（对象）、List（队列/最新列表）、Set（去重/共同好友）、ZSet（排行榜/延迟队列）', 'Redis 五结构应用：String（缓存/计数器）、Hash（对象）、List（队列/最新列表）、Set（去重/共同好友）、ZSet（排行榜/延迟队列）。

选型：缓存用 String/Hash，队列用 List（BLPOP）/Stream，排行用 ZSet——本项目排行榜功能 ZSet 是正解。', '', '', '实战', 72, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (289, 'framework', 'Redis 持久化', '持久化：RDB（快照，快但可能丢）/AOF（日志，全但慢）/混合（RDB+AOF，生产推荐）', '持久化：RDB（快照，快但可能丢）/AOF（日志，全但慢）/混合（RDB+AOF，生产推荐）。

配置：appendonly yes + everysec（每秒刷盘）——缓存可丢（重建），数据不可丢（AOF）；本项目若存用户数据必须 AOF。', '', '', '实战', 73, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (290, 'framework', 'Redis 集群与哨兵', '高可用：哨兵（Sentinel，自动故障转移，主从架构）/集群（Cluster，数据分片 16384 槽，水平扩展）', '高可用：哨兵（Sentinel，自动故障转移，主从架构）/集群（Cluster，数据分片 16384 槽，水平扩展）。

选型：读多写少先哨兵（读写分离），写多才集群——哨兵解决可用性，集群解决容量；客户端用 go-redis 的 Failover/Cluster 客户端。', '', '', '实战', 74, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (291, 'framework', '消息队列 Kafka 实战', 'Kafka 实战：Topic 分区（并行度）/消费者组（负载均衡）/Offset 管理（手动提交保不丢）', 'Kafka 实战：Topic 分区（并行度）/消费者组（负载均衡）/Offset 管理（手动提交保不丢）。

语义：at-least-once（默认，可能重复，消费要幂等）/at-most-once（可能丢）/exactly-once（事务，复杂）——消息系统没有免费的午餐。', '', '', '实战', 75, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (292, 'framework', '消息队列 NATS 实战', 'NATS 实战：Core NATS（轻量 pub/sub，毫秒延迟）/JetStream（持久化+回放+精确一次）', 'NATS 实战：Core NATS（轻量 pub/sub，毫秒延迟）/JetStream（持久化+回放+精确一次）。

微服务通信选型：NATS 做事件总线（轻）/gRPC 做同步调用（强类型）——本项目事件驱动（学习行为上报）适合 NATS。', '', '', '实战', 76, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (293, 'framework', '定时任务 asynq', 'asynq 实战：任务定义（Type+Payload）/入队（ProcessIn 延时/ProcessAt 定时）/Worker 消费（Mux 路由）', 'asynq 实战：任务定义（Type+Payload）/入队（ProcessIn 延时/ProcessAt 定时）/Worker 消费（Mux 路由）。

重试（指数退避+最大次数）/死信（重试失败入档）/Web UI（监控队列）——比手写 cron+channel 可靠一个时代。', '', '', '实战', 77, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (294, 'framework', 'gRPC 拦截器', 'gRPC 拦截器：UnaryInterceptor（一元）/StreamInterceptor（流）——认证/日志/恢复/指标统一处理（与 Gin 中间件同构）', 'gRPC 拦截器：UnaryInterceptor（一元）/StreamInterceptor（流）——认证/日志/恢复/指标统一处理（与 Gin 中间件同构）。

链式（ChainUnaryInterceptor）——认证放最外层；metadata 传 token（类似 HTTP Header）——微服务的横切面都在这里。', '', '', '实战', 78, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (295, 'framework', 'gRPC 流式实战', '流式实战：服务端流（订阅推送：日志/行情）/客户端流（批量上传：大文件分块）/双向流（聊天/协作编辑）', '流式实战：服务端流（订阅推送：日志/行情）/客户端流（批量上传：大文件分块）/双向流（聊天/协作编辑）。

流的背压控制（ recv 慢则 send 阻塞）/错误处理（io.EOF 正常结束）——本项目 AI 流式输出用 gRPC 流更优雅（当前是 SSE）。', '', '', '实战', 79, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (296, 'framework', 'gRPC 负载均衡', 'gRPC 负载均衡：客户端侧（client-side LB，直连多个后端轮询）/代理侧（Envoy/L5D）', 'gRPC 负载均衡：客户端侧（client-side LB，直连多个后端轮询）/代理侧（Envoy/L5D）。

服务发现集成（etcd/consul resolver）——K8s 里用 headless service + 客户端 LB 是云原生标配。', '', '', '实战', 80, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (297, 'framework', '服务发现', '服务发现：注册中心（etcd/consul/Nacos）——服务上线注册，下线摘除，客户端订阅变更', '服务发现：注册中心（etcd/consul/Nacos）——服务上线注册，下线摘除，客户端订阅变更。

K8s 用 Service+DNS（内置）——非 K8s 环境（VM 部署）才需要注册中心；本项目单实例用不到，多实例时上 etcd。', '', '', '实战', 81, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (298, 'framework', '链路追踪实战', '追踪实战：OpenTelemetry SDK（span 埋点）+ OTLP Collector + Jaeger/Tempo——一次请求跨服务的完整旅程', '追踪实战：OpenTelemetry SDK（span 埋点）+ OTLP Collector + Jaeger/Tempo——一次请求跨服务的完整旅程。

Go 的 otelgrpc/otelgin 自动埋点；TraceID 注入日志（排障时按 ID 串全链路）——微服务排障的 X 光机。', '', '', '实战', 82, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (299, 'framework', 'Metrics 实战', 'Prometheus 指标：Counter（请求数）/Histogram（延迟分布）/Gauge（在线数）——client_golang 埋点，/metrics 暴露', 'Prometheus 指标：Counter（请求数）/Histogram（延迟分布）/Gauge（在线数）——client_golang 埋点，/metrics 暴露。

Grafana 看板：QPS/错误率/P99 延迟三件套（RED 方法）——本项目 API 加个 /metrics 就有生产级监控。', '', '', '实战', 83, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (300, 'framework', '告警实战', '告警规则：错误率 >1% 持续 5 分钟（P1）/P99 > 1s 持续 10 分钟（P2）/实例下线（P0）——Alertmanager 分组+静默+路由', '告警规则：错误率 >1% 持续 5 分钟（P1）/P99 > 1s 持续 10 分钟（P2）/实例下线（P0）——Alertmanager 分组+静默+路由。

告警原则：能行动才告警（否则是噪音）/告警要有 runbook（收到告警知道怎么办）——告警疲劳是监控最大的敌人。', '', '', '实战', 84, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (301, 'framework', 'Docker 构建优化', 'Go 镜像优化：多阶段（golang 编译→alpine/scratch 运行）/缓存挂载（--mount=type=cache 复用 go mod）/-ldflags ''-s -w'' 缩二进制', 'Go 镜像优化：多阶段（golang 编译→alpine/scratch 运行）/缓存挂载（--mount=type=cache 复用 go mod）/-ldflags ''-s -w'' 缩二进制。

本项目 server 镜像 20MB 的秘诀：CGO_ENABLED=0 静态编译 + alpine——构建慢挂缓存，镜像大换基础镜像。', '', '', '实战', 85, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (302, 'framework', 'K8s 部署 Go 应用', 'K8s 部署清单：Deployment（replicas+滚动更新）+ Service + ConfigMap/Secret + resources（requests/limits）+ liveness/readiness 探针', 'K8s 部署清单：Deployment（replicas+滚动更新）+ Service + ConfigMap/Secret + resources（requests/limits）+ liveness/readiness 探针。

Go 应用注意：GOMAXPROCS 匹配 CPU limit（uber/automaxprocs 自动适配）/优雅停机（SIGTERM 处理）——容器里的 Go 要懂容器。', '', '', '实战', 86, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (303, 'framework', '性能测试方法', '压测工具：wrk（HTTP 压测，Lua 脚本）/vegeta（Go 写的，恒定速率）/k6（脚本化，CI 友好）', '压测工具：wrk（HTTP 压测，Lua 脚本）/vegeta（Go 写的，恒定速率）/k6（脚本化，CI 友好）。

指标：QPS/RPS、P50/P99 延迟、错误率、资源利用率——压测要看长尾（P99），平均值会骗人；压出瓶颈再谈优化。', '', '', '进阶', 87, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (304, 'framework', '代码生成 sqlc', 'sqlc：写 SQL 生成类型安全 Go 代码（SQL 即真相，编译期检查）——比 ORM 快（无反射），比手写 sql 爽', 'sqlc：写 SQL 生成类型安全 Go 代码（SQL 即真相，编译期检查）——比 ORM 快（无反射），比手写 sql 爽。

适合复杂查询/性能敏感场景——GORM（快开发）vs sqlc（高性能）的取舍，本项目当前 GORM 足够。', '', '', '进阶', 88, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (305, 'framework', 'ent ORM', 'ent（Facebook）：schema 即代码（Go 定义实体）→ 生成类型安全查询——图遍历强（实体关系导航）', 'ent（Facebook）：schema 即代码（Go 定义实体）→ 生成类型安全查询——图遍历强（实体关系导航）。

与 GORM 对比：ent 代码生成（编译期安全）vs GORM 运行时反射（灵活）——新项目可试 ent，老项目 GORM 继续。', '', '', '进阶', 89, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (306, 'framework', 'mockgen 与测试', 'mockgen（gomock）：接口→mock 代码生成——EXPECT() 设置期望（调用次数/参数匹配/返回）', 'mockgen（gomock）：接口→mock 代码生成——EXPECT() 设置期望（调用次数/参数匹配/返回）。

表驱动+mock 是 Go 单测黄金组合；mock 别过度（能 fake 不 mock，能集成测不 mock）——测试的真实性优先。', '', '', '进阶', 90, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (307, 'framework', 'sqlmock 数据库测试', 'sqlmock（DATA-DOG）：模拟 database/sql 驱动——不连真库测试 SQL 逻辑（期望 SQL+返回假数据）', 'sqlmock（DATA-DOG）：模拟 database/sql 驱动——不连真库测试 SQL 逻辑（期望 SQL+返回假数据）。

局限：测不了真实 SQL 语义（语法错查不出）——集成测试（testcontainers）补位；单测用 sqlmock 快速，集成用真库准确。', '', '', '进阶', 91, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (308, 'framework', 'goose 数据库迁移', 'goose：SQL 文件版本化（00001_init.sql 含 Up/Down 注解）——命令行 up/down/to，比 AutoMigrate 可控', 'goose：SQL 文件版本化（00001_init.sql 含 Up/Down 注解）——命令行 up/down/to，比 AutoMigrate 可控。

生产迁移原则：只增不改/可回滚/大表变更在线（加列快，改类型用影子表）——本项目 AutoMigrate 适合开发，生产建议 goose。', '', '', '进阶', 92, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (309, 'framework', 'Atlas 声明式迁移', 'Atlas（ariga）：声明式 schema（HCL/SQL 定义目标态）→ 自动算迁移 diff——「terraform for databases」', 'Atlas（ariga）：声明式 schema（HCL/SQL 定义目标态）→ 自动算迁移 diff——「terraform for databases」。

与版本式（goose）对比：声明式省心（不用手写迁移）/版本式可控（每步可审）——小项目 Atlas，大项目 goose 或并存。', '', '', '进阶', 93, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (310, 'framework', 'Redis Stream 消息流', 'Redis Stream：XADD 追加/XREAD 消费/消费者组（XREADGROUP，负载均衡+ACK）——轻量 Kafka', 'Redis Stream：XADD 追加/XREAD 消费/消费者组（XREADGROUP，负载均衡+ACK）——轻量 Kafka。

适用：中小规模事件流（本项目学习行为日志）——比 Kafka 轻（不用起集群），比 List 强（有消费组+持久化）。', '', '', '进阶', 94, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (311, 'framework', '延迟队列实现', '延迟队列三法：ZSet（score=执行时间戳，轮询）/RabbitMQ TTL+死信/时间轮（单机高性能）', '延迟队列三法：ZSet（score=执行时间戳，轮询）/RabbitMQ TTL+死信/时间轮（单机高性能）。

Redis ZSet 版最常用（本项目复习提醒可这样实现）——定时任务不是 cron 的全部，延迟任务另有乾坤。', '', '', '进阶', 95, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (312, 'framework', '分布式锁深入', '锁进阶：看门狗续期（业务没完自动续）/红锁（RedLock，多主节点多数派，争议中）/fencing token（防锁过期后旧主写入）', '锁进阶：看门狗续期（业务没完自动续）/红锁（RedLock，多主节点多数派，争议中）/fencing token（防锁过期后旧主写入）。

正确姿势：锁有唯一标识（UUID）+ Lua 原子解锁 + 过期时间——分布式锁是并发安全的最后防线，写对很难。', '', '', '进阶', 96, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (313, 'framework', '幂等消费实现', 'MQ 消费幂等：消息唯一 ID + 消费记录表（插入成功才处理，冲突跳过）/业务状态机（只有合法转移才执行）', 'MQ 消费幂等：消息唯一 ID + 消费记录表（插入成功才处理，冲突跳过）/业务状态机（只有合法转移才执行）。

「至少一次」语义下重复是必然——幂等不是可选是必选；本项目事件消费必须带幂等键。', '', '', '进阶', 97, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (314, 'framework', 'Outbox 模式', 'Outbox：业务表+发件箱表同事务写入 → 后台轮询发件箱发 MQ → 标记已发——解决「写库成功但消息没发」的一致性问题', 'Outbox：业务表+发件箱表同事务写入 → 后台轮询发件箱发 MQ → 标记已发——解决「写库成功但消息没发」的一致性问题。

比 2PC 轻（本地事务+最终一致）——微服务数据一致性的实用模式，CDC（Debezium）是其自动化版本。', '', '', '进阶', 98, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (315, 'framework', 'Saga 分布式事务', 'Saga：长事务拆成一串本地事务，每步配补偿动作——失败时逆序补偿回滚', 'Saga：长事务拆成一串本地事务，每步配补偿动作——失败时逆序补偿回滚。

编排式（Orchestrator 集中指挥）vs 编舞式（事件驱动，去中心化）——本项目订单场景若拆服务，Saga 是标准答案。', '', '', '进阶', 99, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (316, 'framework', 'API 网关', '网关职责：路由/认证/限流/日志/协议转换——统一入口，业务服务专注业务', '网关职责：路由/认证/限流/日志/协议转换——统一入口，业务服务专注业务。

选型：Kong（插件生态）/APISIX（云原生，动态）/自研（Go 写轻量网关）——本项目单体用不到，微服务化时它是门面。', '', '', '进阶', 100, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (317, 'framework', '限流熔断实战', '限流：令牌桶（x/time/rate 单机）/Redis+Lua（分布式）；熔断：gobreaker（三态：闭合/断开/半开）', '限流：令牌桶（x/time/rate 单机）/Redis+Lua（分布式）；熔断：gobreaker（三态：闭合/断开/半开）。

组合拳：入口限流（保护系统）+ 出口熔断（保护自己）——雪崩时的救生衣，本项目高并发前的必修课。', '', '', '进阶', 101, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (318, 'framework', 'Feature Flag', '特性开关：代码里 if flag.On("new-feature")——新功能先上线后放量（5%→50%→100%），出问题秒关', '特性开关：代码里 if flag.On("new-feature")——新功能先上线后放量（5%→50%→100%），出问题秒关。

工具：LaunchDarkly（SaaS）/自研（配置中心+Redis）——发布与部署解耦，灰度的心理安全感。', '', '', '进阶', 102, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (319, 'framework', 'A/B 测试', 'A/B：流量分桶（用户 ID hash）→ 对照组/实验组 → 指标对比（转化率/留存）——数据驱动的决策', 'A/B：流量分桶（用户 ID hash）→ 对照组/实验组 → 指标对比（转化率/留存）——数据驱动的决策。

注意：样本量足够（统计显著性）/别偷看（提前终止偏差）——A/B 是科学实验，不是拍脑袋。', '', '', '进阶', 103, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (320, 'framework', 'WebSocket 集群广播', 'WS 集群：多实例各自持有连接 → Redis Pub/Sub 做消息总线（发布到频道，各实例订阅转发给本地连接）', 'WS 集群：多实例各自持有连接 → Redis Pub/Sub 做消息总线（发布到频道，各实例订阅转发给本地连接）。

粘性会话（同一用户固定实例，LB ip_hash）vs 无状态广播（Redis 桥）——集群 WS 的标准架构，本项目扩展路径。', '', '', '进阶', 104, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (321, 'framework', 'SSE 生产实践', 'SSE 要点：Flusher 逐条 flush/心跳保活（: comment 行）/断线重连（Last-Event-ID 续传）/连接数管理', 'SSE 要点：Flusher 逐条 flush/心跳保活（: comment 行）/断线重连（Last-Event-ID 续传）/连接数管理。

比 WS 轻的场景：通知/进度/日志流——本项目 AI 流式输出用 SSE 是正解（单向推送不需要 WS 的双向）。', '', '', '进阶', 105, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (322, 'framework', '文件存储方案', '存储演进：本地磁盘（小规模）→ NFS（共享）→ 对象存储（S3/OSS，本项目 Sealos）→ CDN（加速分发）', '存储演进：本地磁盘（小规模）→ NFS（共享）→ 对象存储（S3/OSS，本项目 Sealos）→ CDN（加速分发）。

上传策略：服务器中转（小文件）/预签名直传（大文件，省服务器带宽）——本项目 Sealos 直传是最优路径。', '', '', '进阶', 106, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (323, 'framework', '视频处理', '视频方案：FFmpeg（转码/截图/切片 m3u8）/对象存储+CDN 分发/播放器（hls.js）', '视频方案：FFmpeg（转码/截图/切片 m3u8）/对象存储+CDN 分发/播放器（hls.js）。

转码异步化（MQ 任务队列）——本项目若加视频模块，FFmpeg+asynq+Sealos 是技术栈答案。', '', '', '进阶', 107, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (324, 'framework', '邮件服务', '邮件方案：SMTP 直发（简单）/邮件服务（SendGrid/SES，到达率保障）/模板引擎（html/template 渲染）', '邮件方案：SMTP 直发（简单）/邮件服务（SendGrid/SES，到达率保障）/模板引擎（html/template 渲染）。

事务性邮件（注册/找回密码）要到达率（别进垃圾箱）——SPF/DKIM/DMARC 三记录配好，本项目找回密码功能的标配。', '', '', '进阶', 108, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (325, 'framework', '短信服务', '短信：阿里云/腾讯云短信 SDK——验证码场景（限频：同号 1 分钟 1 条+图形码前置防刷）', '短信：阿里云/腾讯云短信 SDK——验证码场景（限频：同号 1 分钟 1 条+图形码前置防刷）。

成本敏感（按条计费）——图形验证码前置能省 90% 短信费，本项目登录加短信验证时的防刷设计。', '', '', '进阶', 109, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (326, 'framework', '对象存储深入', 'S3 语义：Bucket/Key/ACL/预签名 URL（限时下载/上传）/Multipart 分片/生命周期（自动转冷/删除）', 'S3 语义：Bucket/Key/ACL/预签名 URL（限时下载/上传）/Multipart 分片/生命周期（自动转冷/删除）。

Sealos/MinIO/OSS 都是 S3 兼容——本项目 Sealos 是轻量版，企业生产上云厂商 OSS+CDN。', '', '', '进阶', 110, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (327, 'framework', '搜索进阶 Elasticsearch', 'ES 进阶：倒排索引原理/分词器（IK 中文）/相关性评分（BM25）/聚合分析（指标+分桶）', 'ES 进阶：倒排索引原理/分词器（IK 中文）/相关性评分（BM25）/聚合分析（指标+分桶）。

何时需要：复杂搜索（多字段/高亮/聚合）/大数据量——本项目 PG 全文检索够用时别急着上 ES（运维成本）。', '', '', '进阶', 111, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (328, 'framework', '日志收集 ELK', 'ELK：Filebeat 采集 → Logstash 处理 → ES 存储 → Kibana 展示；轻量替代 Loki（标签索引，成本低）', 'ELK：Filebeat 采集 → Logstash 处理 → ES 存储 → Kibana 展示；轻量替代 Loki（标签索引，成本低）。

日志规范：结构化（JSON）/级别清晰/别打敏感信息——日志是排障的粮，平时多烧香（打日志）急时才灵光。', '', '', '进阶', 112, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (329, 'framework', 'APM 应用性能监控', 'APM：SkyWalking/Pinpoint（字节码增强，无侵入）/OpenTelemetry（标准埋点）——调用链+指标+日志三合一', 'APM：SkyWalking/Pinpoint（字节码增强，无侵入）/OpenTelemetry（标准埋点）——调用链+指标+日志三合一。

Go 的 APM 多靠 SDK 埋点（otel）——微服务上 APM，单体能省则省（日志+pprof 够用）。', '', '', '进阶', 113, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (330, 'framework', '蓝绿部署', '蓝绿：两套环境（蓝旧绿新）→ 流量切绿 → 验证 → 有问题切回蓝——零停机+秒级回滚', '蓝绿：两套环境（蓝旧绿新）→ 流量切绿 → 验证 → 有问题切回蓝——零停机+秒级回滚。

成本：双倍资源——大促/关键发布用蓝绿，日常滚动更新就够；K8s 里用 Service 切换实现。', '', '', '进阶', 114, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (331, 'framework', '金丝雀发布', '金丝雀：新版本先 5% 流量（按用户/比例）→ 指标正常逐步放大 → 全量——比蓝绿省资源，比直接发布稳', '金丝雀：新版本先 5% 流量（按用户/比例）→ 指标正常逐步放大 → 全量——比蓝绿省资源，比直接发布稳。

K8s 实现：两个 Deployment+Service 权重/Ingress 流量分割——灰度的艺术在于「控制爆炸半径」。', '', '', '进阶', 115, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (332, 'framework', '灾难恢复演练', 'DR 演练：备份恢复测试（定期真恢复）/故障转移演练（杀主看切换）/机房级灾难预案——没演练过的预案等于没有', 'DR 演练：备份恢复测试（定期真恢复）/故障转移演练（杀主看切换）/机房级灾难预案——没演练过的预案等于没有。

RTO（恢复时间）/RPO（数据丢失量）是 DR 的 KPI——每季度一次演练，让「万一」变成「不怕」。', '', '', '进阶', 116, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (333, 'code', 'LFU 缓存', '设计 O(1) 的 LFU 缓存（最不经常使用淘汰）。', '三哈希：key→节点、freq→双向链表（同频按时间序）、minFreq 记录最小频率——get/put 都 O(1)。

比 LRU 多一维频率——「频率」与「时间」的权衡是缓存淘汰的深层问题。",
			Code:    "package main

import "fmt"

type node struct{ key, val, freq int }
type LFU struct {
	cap, minF int
	km        map[int]*node
	fm        map[int][]*node
}

func NewLFU(cap int) *LFU { return &LFU{cap: cap, km: map[int]*node{}, fm: map[int][]*node{}} }
func (l *LFU) Get(k int) int {
	if n, ok := l.km[k]; ok {
		return n.val
	}
	return -1
}
func (l *LFU) Put(k, v int) {
	if l.cap == 0 {
		return
	}
	if n, ok := l.km[k]; ok {
		n.val = v
		return
	}
	if len(l.km) >= l.cap {
		delete(l.km, l.fm[l.minF][0].key)
		l.fm[l.minF] = l.fm[l.minF][1:]
	}
	n := &node{k, v, 1}
	l.km[k] = n
	l.fm[1] = append(l.fm[1], n)
	l.minF = 1
}
func main() {
	l := NewLFU(2)
	l.Put(1, 1)
	l.Put(2, 2)
	fmt.Println(l.Get(1))
	l.Put(3, 3)
	fmt.Println(l.Get(2), l.Get(3))
}', '', '中等', '算法', 59, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (334, 'code', 'Trie 自动补全', '前缀树实现搜索自动补全（按热度排序建议）。', 'Trie 存词频 + 前缀节点 DFS 收集候选 + 按频率排序取 TopK——自动补全的完整实现。

优化：节点缓存 TopK（查询 O(词长)）——搜索引擎/输入法的核心技术。",
			Code:    "package main

import (
	"fmt"
	"sort"
)

type Trie struct {
	ch    map[rune]*Trie
	words map[string]int
}

func NewTrie() *Trie { return &Trie{ch: map[rune]*Trie{}, words: map[string]int{}} }
func (t *Trie) Insert(w string) {
	n := t
	for _, c := range w {
		if n.ch[c] == nil {
			n.ch[c] = NewTrie()
		}
		n = n.ch[c]
	}
	n.words[w]++
}
func (t *Trie) Suggest(prefix string, k int) []string {
	n := t
	for _, c := range prefix {
		if n.ch[c] == nil {
			return nil
		}
		n = n.ch[c]
	}
	var cand []string
	var dfs func(*Trie)
	dfs = func(x *Trie) {
		for w := range x.words {
			cand = append(cand, w)
		}
		for _, c := range x.ch {
			dfs(c)
		}
	}
	dfs(n)
	sort.Slice(cand, func(i, j int) bool { return n.words[cand[i]] > n.words[cand[j]] })
	if len(cand) > k {
		cand = cand[:k]
	}
	return cand
}
func main() {
	t := NewTrie()
	for _, w := range []string{"apple", "app", "apply", "banana"} {
		t.Insert(w)
		t.Insert(w)
	}
	t.Insert("apple")
	fmt.Println(t.Suggest("ap", 2))
}', '', '中等', '算法', 60, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (335, 'code', '拓扑排序', '有向无环图的拓扑排序（Kahn 算法）。', '入度为 0 入队，逐个输出并减邻居入度——输出即拓扑序；入队数 < 顶点数则有环。

应用：课程表/任务依赖/编译顺序——「先修关系」的通用解。",
			Code:    "package main

import "fmt"

func topoSort(n int, edges [][]int) []int {
	indeg := make([]int, n)
	adj := make([][]int, n)
	for _, e := range edges {
		adj[e[0]] = append(adj[e[0]], e[1])
		indeg[e[1]]++
	}
	var q []int
	for i, d := range indeg {
		if d == 0 {
			q = append(q, i)
		}
	}
	var res []int
	for len(q) > 0 {
		x := q[0]
		q = q[1:]
		res = append(res, x)
		for _, y := range adj[x] {
			indeg[y]--
			if indeg[y] == 0 {
				q = append(q, y)
			}
		}
	}
	if len(res) != n {
		return nil // 有环
	}
	return res
}
func main() {
	fmt.Println(topoSort(4, [][]int{{0, 1}, {0, 2}, {1, 3}, {2, 3}}))
}', '', '中等', '算法', 61, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (336, 'code', 'Dijkstra 最短路', '单源最短路径（非负权，堆优化）。', 'dist 数组 + 优先队列（小顶堆取最近点）——每次确定一个最近点，松弛其邻居。

Java 用 PriorityQueue，Go 用 container/heap——堆实现是这道题的工程门槛。",
			Code:    "package main

import (
	"container/heap"
	"fmt"
)

type Item struct{ v, d int }
type PQ []Item

func (p PQ) Len() int            { return len(p) }
func (p PQ) Less(i, j int) bool { return p[i].d < p[j].d }
func (p PQ) Swap(i, j int)      { p[i], p[j] = p[j], p[i] }
func (p *PQ) Push(x any)        { *p = append(*p, x.(Item)) }
func (p *PQ) Pop() any {
	n := len(*p) - 1
	x := (*p)[n]
	*p = (*p)[:n]
	return x
}
func dijkstra(n, src int, adj [][]Item) []int {
	dist := make([]int, n)
	for i := range dist {
		dist[i] = 1 << 60
	}
	dist[src] = 0
	pq := &PQ{}
	heap.Push(pq, Item{src, 0})
	for pq.Len() > 0 {
		cur := heap.Pop(pq).(Item)
		if cur.d > dist[cur.v] {
			continue
		}
		for _, e := range adj[cur.v] {
			if nd := cur.d + e.d; nd < dist[e.v] {
				dist[e.v] = nd
				heap.Push(pq, Item{e.v, nd})
			}
		}
	}
	return dist
}
func main() {
	adj := make([][]Item, 3)
	adj[0] = []Item{{1, 1}, {2, 4}}
	adj[1] = []Item{{2, 2}}
	fmt.Println(dijkstra(3, 0, adj))
}', '', '中等', '算法', 62, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (337, 'code', '最小生成树 Kruskal', '最小生成树（边排序+并查集）。', '边按权排序，逐条加边（并查集判环，成环跳过）——n-1 条边即成树。

应用：网络布线/聚类——Kruskal 代码短，面试手写首选。",
			Code:    "package main

import (
	"fmt"
	"sort"
)

type Edge struct{ u, v, w int }

type UF struct{ p []int }

func (u *UF) find(x int) int {
	if u.p[x] != x {
		u.p[x] = u.find(u.p[x])
	}
	return u.p[x]
}
func main() {
	edges := []Edge{{0, 1, 1}, {1, 2, 2}, {0, 2, 3}}
	sort.Slice(edges, func(i, j int) bool { return edges[i].w < edges[j].w })
	uf := &UF{p: []int{0, 1, 2}}
	total := 0
	for _, e := range edges {
		if uf.find(e.u) != uf.find(e.v) {
			uf.p[uf.find(e.u)] = uf.find(e.v)
			total += e.w
		}
	}
	fmt.Println(total)
}', '', '中等', '算法', 63, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (338, 'code', '二分图判定', '判断图是否是二分图（两色染色）。', 'BFS/DFS 染色：相邻节点颜色必须不同——遇同色冲突即非二分图。

应用：匹配问题/冲突检测——「能不能分成两组互不打架」的判定器。",
			Code:    "package main

import "fmt"

func isBipartite(adj [][]int) bool {
	color := make([]int, len(adj))
	for s := range adj {
		if color[s] != 0 {
			continue
		}
		color[s] = 1
		q := []int{s}
		for len(q) > 0 {
			x := q[0]
			q = q[1:]
			for _, y := range adj[x] {
				if color[y] == 0 {
					color[y] = -color[x]
					q = append(q, y)
				} else if color[y] == color[x] {
					return false
				}
			}
		}
	}
	return true
}
func main() {
	fmt.Println(isBipartite([][]int{{1, 2}, {0, 2}, {0, 1}})) // false
	fmt.Println(isBipartite([][]int{{1, 3}, {0, 2}, {1, 3}, {0, 2}})) // true
}', '', '中等', '算法', 64, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (339, 'code', '三数之和', '数组中找所有和为 0 的三元组（不重复）。', '排序 + 固定一个 + 双指针夹逼——去重靠「跳过相同值」（三个位置都要跳）。

排序让去重和双指针都成为可能——O(n²) 优于 O(n³) 暴力。",
			Code:    "package main

import (
	"fmt"
	"sort"
)

func threeSum(nums []int) [][]int {
	sort.Ints(nums)
	var res [][]int
	for i := 0; i < len(nums)-2; i++ {
		if i > 0 && nums[i] == nums[i-1] {
			continue
		}
		l, r := i+1, len(nums)-1
		for l < r {
			s := nums[i] + nums[l] + nums[r]
			if s < 0 {
				l++
			} else if s > 0 {
				r--
			} else {
				res = append(res, []int{nums[i], nums[l], nums[r]})
				for l < r && nums[l] == nums[l+1] {
					l++
				}
				for l < r && nums[r] == nums[r-1] {
					r--
				}
				l++
				r--
			}
		}
	}
	return res
}
func main() {
	fmt.Println(threeSum([]int{-1, 0, 1, 2, -1, -4}))
}', '', '中等', '算法', 65, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (340, 'code', '缺失数字', '0..n 中缺一个数，找出来（位运算/求和）。', '异或法：0..n 全异或再异或数组元素——成对抵消剩缺失（a^a=0）。

求和法也行（高斯求和减实际和）——位运算更优雅（无溢出）。",
			Code:    "package main

import "fmt"

func missingNumber(nums []int) int {
	xor := len(nums)
	for i, x := range nums {
		xor ^= i ^ x
	}
	return xor
}
func main() {
	fmt.Println(missingNumber([]int{3, 0, 1})) // 2
}', '', '中等', '算法', 66, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (341, 'code', '多数元素', '数组中找出现次数 > n/2 的元素（Boyer-Moore 投票）。', '投票法：候选+计数——同加异减，计数归零换候选，多数元素必然胜出。

O(n) 时间 O(1) 空间——「多数派横扫」的巧妙算法，众数问题的最优解。",
			Code:    "package main

import "fmt"

func majorityElement(nums []int) int {
	cand, count := 0, 0
	for _, x := range nums {
		if count == 0 {
			cand = x
		}
		if x == cand {
			count++
		} else {
			count--
		}
	}
	return cand
}
func main() {
	fmt.Println(majorityElement([]int{2, 2, 1, 1, 1, 2, 2})) // 2
}', '', '中等', '算法', 67, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (342, 'code', '和为 K 的子数组', '统计和为 K 的连续子数组个数（前缀和+哈希）。', '前缀和：sum[j]-sum[i]=K → 用 map 存前缀和出现次数，遍历中查 sum-K 出现过几次。

前缀和+哈希是「子数组和」类问题的万能钥匙——O(n) 替代 O(n²)。",
			Code:    "package main

import "fmt"

func subarraySum(nums []int, k int) int {
	count := map[int]int{0: 1}
	sum, res := 0, 0
	for _, x := range nums {
		sum += x
		res += count[sum-k]
		count[sum]++
	}
	return res
}
func main() {
	fmt.Println(subarraySum([]int{1, 1, 1}, 2)) // 2
	fmt.Println(subarraySum([]int{1, 2, 3}, 3)) // 2
}', '', '中等', '算法', 68, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (343, 'code', '打家劫舍', '不能偷相邻两家，求最大金额（DP）。', 'dp[i] = max(dp[i-1], dp[i-2]+nums[i])——偷或不偷当前家的取舍。

滚动变量优化 O(1) 空间——「不能相邻」是 DP 的经典约束模型。",
			Code:    "package main

import "fmt"

func rob(nums []int) int {
	a, b := 0, 0
	for _, x := range nums {
		a, b = b, max(a+x, b)
	}
	return b
}
func max(a, b int) int {
	if a > b {
		return a
	}
	return b
}
func main() {
	fmt.Println(rob([]int{1, 2, 3, 1}))    // 4
	fmt.Println(rob([]int{2, 7, 9, 3, 1})) // 12
}', '', '中等', '算法', 69, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (344, 'code', '买卖股票最佳时机', '一次买卖股票的最大利润。', '一次遍历记历史最低：利润 = 当前价 - 最低价，取最大——O(n) 时间 O(1) 空间。

「低点买入高点卖」的形式化——贪心在单序列上的体现。",
			Code:    "package main

import "fmt"

func maxProfit(prices []int) int {
	minPrice, profit := prices[0], 0
	for _, p := range prices[1:] {
		if p < minPrice {
			minPrice = p
		} else if p-minPrice > profit {
			profit = p - minPrice
		}
	}
	return profit
}
func main() {
	fmt.Println(maxProfit([]int{7, 1, 5, 3, 6, 4})) // 5
}', '', '中等', '算法', 70, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (345, 'code', '买卖股票含冷冻期', '可多次买卖但有冷冻期 1 天（DP 状态机）。', '三状态：持有/不持有（可买）/冷冻（刚卖）——状态转移方程是股票 DP 的完全体。

状态机 DP 模板：定义状态→画转移图→写方程——股票系列（I/II/III/IV/含手续费/含冷冻）全是它。",
			Code:    "package main

import "fmt"

func maxProfit(prices []int) int {
	hold, sold, rest := -prices[0], 0, 0
	for _, p := range prices[1:] {
		hold, sold, rest = max(hold, rest-p), hold+p, max(rest, sold)
	}
	return max(sold, rest)
}
func max(a, b int) int {
	if a > b {
		return a
	}
	return b
}
func main() {
	fmt.Println(maxProfit([]int{1, 2, 3, 0, 2})) // 3
}', '', '中等', '算法', 71, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (346, 'code', '完全平方数', '和为 n 的完全平方数的最少个数（DP）。', 'dp[i] = min(dp[i-j*j])+1——完全背包变形（物品是平方数，无限取）。

BFS 也行（逐层扩展）——背包问题家族的明星成员。",
			Code:    "package main

import "fmt"

func numSquares(n int) int {
	dp := make([]int, n+1)
	for i := 1; i <= n; i++ {
		dp[i] = i
		for j := 1; j*j <= i; j++ {
			if dp[i-j*j]+1 < dp[i] {
				dp[i] = dp[i-j*j] + 1
			}
		}
	}
	return dp[n]
}
func main() {
	fmt.Println(numSquares(12)) // 3 (4+4+4)
	fmt.Println(numSquares(13)) // 2 (4+9)
}', '', '中等', '算法', 72, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (347, 'code', '单词拆分', '判断字符串能否由字典单词拼成（DP）。', 'dp[i] = 前 i 个字符能否拼出：枚举最后一段 s[j:i] 在字典中且 dp[j] 为真。

回溯会超时（指数）——DP 把「能否」变成填表；Word Break II（输出所有方案）才用回溯。",
			Code:    "package main

import "fmt"

func wordBreak(s string, wordDict []string) bool {
	set := map[string]bool{}
	for _, w := range wordDict {
		set[w] = true
	}
	dp := make([]bool, len(s)+1)
	dp[0] = true
	for i := 1; i <= len(s); i++ {
		for j := 0; j < i; j++ {
			if dp[j] && set[s[j:i]] {
				dp[i] = true
				break
			}
		}
	}
	return dp[len(s)]
}
func main() {
	fmt.Println(wordBreak("leetcode", []string{"leet", "code"})) // true
}', '', '中等', '算法', 73, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (348, 'code', '最长有效括号', '最长有效括号子串长度（栈/DP）。', '栈存下标：遇 ) 弹栈，栈顶与当前的距离即长度——O(n)。

DP 版：dp[i] 以 i 结尾的有效长度——两种思路都是面试常客。",
			Code:    "package main

import "fmt"

func longestValidParentheses(s string) int {
	stack := []int{-1}
	maxLen := 0
	for i, c := range s {
		if c == ''('' {
			stack = append(stack, i)
		} else {
			stack = stack[:len(stack)-1]
			if len(stack) == 0 {
				stack = append(stack, i)
			} else if i-stack[len(stack)-1] > maxLen {
				maxLen = i - stack[len(stack)-1]
			}
		}
	}
	return maxLen
}
func main() {
	fmt.Println(longestValidParentheses("(()"))   // 2
	fmt.Println(longestValidParentheses(")()())")) // 4
}', '', '困难', '算法', 74, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (349, 'code', '正则表达式匹配', '实现 . 和 * 的正则匹配（DP）。', 'dp[i][j]：s 前 i 与 p 前 j 是否匹配——* 看前一个字符：匹配则 dp[i][j]=dp[i-1][j]，否则 dp[i][j]=dp[i][j-2]（* 当 0 个）。

DP 硬骨头（* 的两种含义）——想通状态定义就通了，面试区分度题。",
			Code:    "package main

import "fmt"

func isMatch(s, p string) bool {
	m, n := len(s), len(p)
	dp := make([][]bool, m+1)
	for i := range dp {
		dp[i] = make([]bool, n+1)
	}
	dp[0][0] = true
	for j := 2; j <= n; j += 2 {
		if p[j-1] == ''*'' {
			dp[0][j] = dp[0][j-2]
		}
	}
	for i := 1; i <= m; i++ {
		for j := 1; j <= n; j++ {
			if p[j-1] == ''*'' {
				dp[i][j] = dp[i][j-2]
				if s[i-1] == p[j-2] || p[j-2] == ''.'' {
					dp[i][j] = dp[i][j] || dp[i-1][j]
				}
			} else if s[i-1] == p[j-1] || p[j-1] == ''.'' {
				dp[i][j] = dp[i-1][j-1]
			}
		}
	}
	return dp[m][n]
}
func main() {
	fmt.Println(isMatch("aa", "a*"))   // true
	fmt.Println(isMatch("ab", ".*"))   // true
	fmt.Println(isMatch("aab", "c*a*b")) // true
}', '', '困难', '算法', 75, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (350, 'code', '通配符匹配', '实现 ? 和 * 的通配符匹配（DP）。', '与正则匹配同构但 * 含义不同（匹配任意序列）：dp[i][j]=dp[i-1][j-1]（同字符或?），* 则 dp[i][j]=dp[i][j-1]||dp[i-1][j]。

* 的两个选择（匹配空/匹配一个）——边界处理与正则匹配异曲同工。",
			Code:    "package main

import "fmt"

func isMatch(s, p string) bool {
	m, n := len(s), len(p)
	dp := make([][]bool, m+1)
	for i := range dp {
		dp[i] = make([]bool, n+1)
	}
	dp[0][0] = true
	for j := 1; j <= n && p[j-1] == ''*''; j++ {
		dp[0][j] = true
	}
	for i := 1; i <= m; i++ {
		for j := 1; j <= n; j++ {
			if p[j-1] == ''*'' {
				dp[i][j] = dp[i][j-1] || dp[i-1][j]
			} else if p[j-1] == ''?'' || s[i-1] == p[j-1] {
				dp[i][j] = dp[i-1][j-1]
			}
		}
	}
	return dp[m][n]
}
func main() {
	fmt.Println(isMatch("adceb", "*a*b")) // true
}', '', '困难', '算法', 76, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (351, 'code', '不同路径', 'm×n 网格从左上到右下有多少条路径（DP）。', 'dp[i][j] = dp[i-1][j] + dp[i][j-1]（只能向右/向下）——组合数学 C(m+n-2, m-1) 也行。

DP 入门第一课——表格一画，递推自明。",
			Code:    "package main

import "fmt"

func uniquePaths(m, n int) int {
	dp := make([][]int, m)
	for i := range dp {
		dp[i] = make([]int, n)
		for j := range dp[i] {
			if i == 0 || j == 0 {
				dp[i][j] = 1
			} else {
				dp[i][j] = dp[i-1][j] + dp[i][j-1]
			}
		}
	}
	return dp[m-1][n-1]
}
func main() {
	fmt.Println(uniquePaths(3, 7)) // 28
}', '', '困难', '算法', 77, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (352, 'code', '最小路径和', 'm×n 网格从左上到右下的最小路径和（DP）。', 'dp[i][j] = grid[i][j] + min(dp[i-1][j], dp[i][j-1])——只能向右/向下。

空间优化：一维 dp（滚动数组）——DP 的空间压缩基本功。",
			Code:    "package main

import "fmt"

func minPathSum(grid [][]int) int {
	m, n := len(grid), len(grid[0])
	dp := make([]int, n)
	for i := 0; i < m; i++ {
		for j := 0; j < n; j++ {
			if i == 0 && j == 0 {
				dp[j] = grid[i][j]
			} else if i == 0 {
				dp[j] += grid[i][j]
			} else if j == 0 {
				dp[j] = dp[j-1] + grid[i][j]
			} else if dp[j-1] < dp[j] {
				dp[j] = dp[j-1] + grid[i][j]
			} else {
				dp[j] += grid[i][j]
			}
		}
	}
	return dp[n-1]
}
func main() {
	fmt.Println(minPathSum([][]int{{1, 3, 1}, {1, 5, 1}, {4, 2, 1}})) // 7
}', '', '困难', '算法', 78, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (353, 'code', '整数拆分', '把 n 拆成至少两个正整数，乘积最大（DP）。', 'dp[i] = max(j*(i-j), j*dp[i-j])——拆成两个或继续拆。

数学法（尽量拆 3）更快——DP 是通用解，数学是特权解。",
			Code:    "package main

import "fmt"

func integerBreak(n int) int {
	dp := make([]int, n+1)
	for i := 2; i <= n; i++ {
		for j := 1; j < i; j++ {
			if j*(i-j) > dp[i] {
				dp[i] = j * (i - j)
			}
			if j*dp[i-j] > dp[i] {
				dp[i] = j * dp[i-j]
			}
		}
	}
	return dp[n]
}
func main() {
	fmt.Println(integerBreak(10)) // 36 (3*3*4)
}', '', '困难', '算法', 79, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (354, 'code', '丑数 II', '第 n 个丑数（只含质因子 2/3/5）。', '三指针：p2/p3/p5 分别指向 2/3/5 倍序列的下一个候选——每次取最小，对应指针前进。

「多路归并」的巧妙应用——O(n) 生成丑数序列。",
			Code:    "package main

import "fmt"

func nthUglyNumber(n int) int {
	dp := make([]int, n+1)
	dp[1] = 1
	p2, p3, p5 := 1, 1, 1
	for i := 2; i <= n; i++ {
		next := min3(dp[p2]*2, dp[p3]*3, dp[p5]*5)
		dp[i] = next
		if next == dp[p2]*2 {
			p2++
		}
		if next == dp[p3]*3 {
			p3++
		}
		if next == dp[p5]*5 {
			p5++
		}
	}
	return dp[n]
}
func min3(a, b, c int) int {
	if a > b {
		a = b
	}
	if a > c {
		a = c
	}
	return a
}
func main() {
	fmt.Println(nthUglyNumber(10)) // 12
}', '', '困难', '算法', 80, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (355, 'code', '超级丑数', '第 n 个超级丑数（质因子限定在 primes 数组）。', '丑数 II 的泛化：k 个指针各管一个质因子——多路归并的完全体。

指针数组 + 取最小 + 同步前进——模板一通百通。",
			Code:    "package main

import "fmt"

func nthSuperUglyNumber(n int, primes []int) int {
	dp := make([]int, n+1)
	dp[1] = 1
	idx := make([]int, len(primes))
	for i := 2; i <= n; i++ {
		minV := int(1e18)
		for j := range primes {
			if v := dp[idx[j]] * primes[j]; v < minV {
				minV = v
			}
		}
		dp[i] = minV
		for j := range primes {
			if dp[idx[j]]*primes[j] == minV {
				idx[j]++
			}
		}
	}
	return dp[n]
}
func main() {
	fmt.Println(nthSuperUglyNumber(12, []int{2, 7, 13, 19})) // 32
}', '', '困难', '算法', 81, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (356, 'code', '复原 IP 地址', '把数字串分割成所有可能的 IP 地址（回溯）。', '回溯：每段 1-3 位，校验 0-255 且无前导零——分割问题的模板。

「切割」类回溯（分割回文串/复原 IP）——段数限制（4 段）让剪枝自然。",
			Code:    "package main

import (
	"fmt"
	"strconv"
)

func restoreIpAddresses(s string) []string {
	var res []string
	var backtrack func(start int, parts []string)
	backtrack = func(start int, parts []string) {
		if len(parts) == 4 {
			if start == len(s) {
				res = append(res, join(parts))
			}
			return
		}
		for l := 1; l <= 3 && start+l <= len(s); l++ {
			seg := s[start : start+l]
			if len(seg) > 1 && seg[0] == ''0'' {
				break
			}
			if v, _ := strconv.Atoi(seg); v <= 255 {
				backtrack(start+l, append(parts, seg))
			}
		}
	}
	backtrack(0, nil)
	return res
}
func join(parts []string) string {
	r := ""
	for i, p := range parts {
		if i > 0 {
			r += "."
		}
		r += p
	}
	return r
}
func main() {
	fmt.Println(restoreIpAddresses("25525511135"))
}', '', '困难', '算法', 82, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (357, 'code', '分割回文串', '把字符串分割成所有回文子串的组合（回溯）。', '回溯：从 start 枚举终点，是回文就切一刀递归——回文判定用双指针（或 DP 预计算）。

切割+回文的组合题——backtracking 的变体训练。",
			Code:    "package main

import "fmt"

func partition(s string) [][]string {
	var res [][]string
	isPal := func(l, r int) bool {
		for l < r {
			if s[l] != s[r] {
				return false
			}
			l++
			r--
		}
		return true
	}
	var backtrack func(start int, path []string)
	backtrack = func(start int, path []string) {
		if start == len(s) {
			res = append(res, append([]string{}, path...))
			return
		}
		for end := start; end < len(s); end++ {
			if isPal(start, end) {
				backtrack(end+1, append(path, s[start:end+1]))
			}
		}
	}
	backtrack(0, nil)
	return res
}
func main() {
	fmt.Println(partition("aab"))
}', '', '困难', '算法', 83, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (358, 'code', '括号生成', '生成 n 对括号的所有合法组合（回溯）。', '回溯：左括号数 < n 可放左，右括号数 < 左括号数可放右——约束即剪枝。

合法性的局部判定（右 ≤ 左）让回溯不产废案——生成合法序列的标准模型。",
			Code:    "package main

import "fmt"

func generateParenthesis(n int) []string {
	var res []string
	var backtrack func(l, r int, path string)
	backtrack = func(l, r int, path string) {
		if len(path) == 2*n {
			res = append(res, path)
			return
		}
		if l < n {
			backtrack(l+1, r, path+"(")
		}
		if r < l {
			backtrack(l, r+1, path+")")
		}
	}
	backtrack(0, 0, "")
	return res
}
func main() {
	fmt.Println(generateParenthesis(3))
}', '', '困难', '算法', 84, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (359, 'code', '括号的最大深度', '有效括号串的最大嵌套深度。', '计数器：遇 ( 加一（更新最大），遇 ) 减一——O(n) 时间 O(1) 空间。

比栈更省——只需计数不需内容，深度问题的最简解。",
			Code:    "package main

import "fmt"

func maxDepth(s string) int {
	depth, maxD := 0, 0
	for _, c := range s {
		if c == ''('' {
			depth++
			if depth > maxD {
				maxD = depth
			}
		} else if c == '')'' {
			depth--
		}
	}
	return maxD
}
func main() {
	fmt.Println(maxDepth("(1+(2*3)+((4)))") ) // 3
}', '', '困难', '算法', 85, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (360, 'code', '接雨水 II', '二维接雨水（优先队列 BFS）。', '最小堆从边界开始：水从最低的边界墙内流——矮墙决定水位，向内扩展。

一维双指针的二维推广——「边界决定一切」的拓扑思维，hard 题的经典。",
			Code:    "package main

import "container/heap"
import "fmt"

type Cell struct{ r, c, h int }
type MinHeap []Cell

func (h MinHeap) Len() int            { return len(h) }
func (h MinHeap) Less(i, j int) bool { return h[i].h < h[j].h }
func (h MinHeap) Swap(i, j int)      { h[i], h[j] = h[j], h[i] }
func (h *MinHeap) Push(x any)        { *h = append(*h, x.(Cell)) }
func (h *MinHeap) Pop() any {
	n := len(*h) - 1
	x := (*h)[n]
	*h = (*h)[:n]
	return x
}
func trapRainWater(heightMap [][]int) int {
	m, n := len(heightMap), len(heightMap[0])
	visited := make([][]bool, m)
	for i := range visited {
		visited[i] = make([]bool, n)
	}
	h := &MinHeap{}
	for i := 0; i < m; i++ {
		for j := 0; j < n; j++ {
			if i == 0 || i == m-1 || j == 0 || j == n-1 {
				heap.Push(h, Cell{i, j, heightMap[i][j]})
				visited[i][j] = true
			}
		}
	}
	water := 0
	dirs := [][]int{{1, 0}, {-1, 0}, {0, 1}, {0, -1}}
	for h.Len() > 0 {
		c := heap.Pop(h).(Cell)
		for _, d := range dirs {
			r, col := c.r+d[0], c.c+d[1]
			if r < 0 || r >= m || col < 0 || col >= n || visited[r][col] {
				continue
			}
			visited[r][col] = true
			if heightMap[r][col] < c.h {
				water += c.h - heightMap[r][col]
				heap.Push(h, Cell{r, col, c.h})
			} else {
				heap.Push(h, Cell{r, col, heightMap[r][col]})
			}
		}
	}
	return water
}
func main() {
	fmt.Println(trapRainWater([][]int{{1, 4, 3, 1, 3, 2}, {3, 2, 1, 3, 2, 4}, {7, 3, 1, 7, 1, 2}, {3, 3, 5, 1, 6, 3}, {2, 1, 4, 4, 4, 4}, {3, 3, 3, 1, 1, 4}})) // 4
}', '', '困难', '算法', 86, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (361, 'code', 'K 个一组反转链表', '每 K 个节点一组反转链表。', '分段反转：先数 K 个（不足则不动），反转该段，递归/迭代接下一段——三指针反转 + 段间缝合。

链表综合题：反转+计数+拼接三合一，hard 级基本功。",
			Code:    "package main

import "fmt"

type Node struct {
	Val  int
	Next *Node
}

func reverseKGroup(head *Node, k int) *Node {
	dummy := &Node{Next: head}
	prev := dummy
	for {
		end := prev
		for i := 0; i < k && end != nil; i++ {
			end = end.Next
		}
		if end == nil {
			break
		}
		nextGroup := end.Next
		// 反转 prev.Next 到 end 这段
		var newPrev *Node
		cur := prev.Next
		for cur != nextGroup {
			next := cur.Next
			cur.Next = newPrev
			newPrev = cur
			cur = next
		}
		tmp := prev.Next
		prev.Next = newPrev
		tmp.Next = nextGroup
		prev = tmp
	}
	return dummy.Next
}
func printList(h *Node) {
	for n := h; n != nil; n = n.Next {
		fmt.Print(n.Val, " ")
	}
	fmt.Println()
}
func main() {
	h := &Node{1, &Node{2, &Node{3, &Node{4, &Node{5, nil}}}}}
	printList(reverseKGroup(h, 2))
}', '', '中等', '算法', 89, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (362, 'code', '回文链表', '判断链表是否回文（O(1) 空间）。', '三步：快慢指针找中点 → 反转后半 → 双指针比对——O(n) 时间 O(1) 空间。

「找中点+反转+比对」三合一——链表操作的组合拳。",
			Code:    "package main

import "fmt"

type Node struct {
	Val  int
	Next *Node
}

func isPalindrome(head *Node) bool {
	slow, fast := head, head
	for fast != nil && fast.Next != nil {
		slow = slow.Next
		fast = fast.Next.Next
	}
	var prev *Node
	for slow != nil {
		next := slow.Next
		slow.Next = prev
		prev = slow
		slow = next
	}
	for prev != nil {
		if head.Val != prev.Val {
			return false
		}
		head = head.Next
		prev = prev.Next
	}
	return true
}
func main() {
	h := &Node{1, &Node{2, &Node{2, &Node{1, nil}}}}
	fmt.Println(isPalindrome(h)) // true
}', '', '中等', '算法', 90, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (363, 'code', '相交链表', '找两链表的相交节点。', '双指针：pA 走完走 B，pB 走完走 A——路程相等必在交点相遇（或同时到 nil）。

「路程相等」的巧妙设计——不用额外空间的优雅解法。",
			Code:    "package main

import "fmt"

type Node struct {
	Val  int
	Next *Node
}

func getIntersectionNode(a, b *Node) *Node {
	pa, pb := a, b
	for pa != pb {
		if pa == nil {
			pa = b
		} else {
			pa = pa.Next
		}
		if pb == nil {
			pb = a
		} else {
			pb = pb.Next
		}
	}
	return pa
}
func main() {
	common := &Node{Val: 8}
	a := &Node{3, &Node{7, common}}
	b := &Node{99, &Node{1, common}}
	fmt.Println(getIntersectionNode(a, b).Val) // 8
}', '', '中等', '算法', 91, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (364, 'code', '环形链表 II', '找环形链表的入环点（Floyd）。', '快慢指针相遇后：头指针与慢指针同步前进，相遇点即入环点——数学证明（a+b+c 推导）。

判环的进阶——入环点是数学之美（距离相等原理）。",
			Code:    "package main

import "fmt"

type Node struct {
	Val  int
	Next *Node
}

func detectCycle(head *Node) *Node {
	slow, fast := head, head
	for fast != nil && fast.Next != nil {
		slow = slow.Next
		fast = fast.Next.Next
		if slow == fast {
			p := head
			for p != slow {
				p = p.Next
				slow = slow.Next
			}
			return p
		}
	}
	return nil
}
func main() {
	cycle := &Node{Val: 2}
	h := &Node{1, cycle}
	cycle.Next = &Node{3, cycle}
	fmt.Println(detectCycle(h).Val) // 2
}', '', '中等', '算法', 92, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (365, 'code', '奇偶链表', '奇数位节点与偶数位节点重新排列。', '双指针拆两链（奇链/偶链），最后拼接——O(n) 时间 O(1) 空间。

「拆链拼接」的指针操作——保持相对顺序是关键约束。",
			Code:    "package main

import "fmt"

type Node struct {
	Val  int
	Next *Node
}

func oddEvenList(head *Node) *Node {
	if head == nil {
		return nil
	}
	odd, even, evenHead := head, head.Next, head.Next
	for even != nil && even.Next != nil {
		odd.Next = even.Next
		odd = odd.Next
		even.Next = even.Next.Next
		even = even.Next
	}
	odd.Next = evenHead
	return head
}
func main() {
	h := &Node{1, &Node{2, &Node{3, &Node{4, &Node{5, nil}}}}}
	for n := oddEvenList(h); n != nil; n = n.Next {
		fmt.Print(n.Val, " ")
	}
	fmt.Println()
}', '', '中等', '算法', 93, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (366, 'code', '合并 K 个有序链表', '合并 K 个升序链表（堆）。', '小顶堆存各链表当前节点：每次取最小接到结果，该节点链表前进一格——O(N logK)。

分治（两两合并）也是 O(N logK)——堆是「多路归并」的标准武器。",
			Code:    "package main

import (
	"container/heap"
	"fmt"
)

type Node struct {
	Val  int
	Next *Node
}

type Heap []*Node

func (h Heap) Len() int            { return len(h) }
func (h Heap) Less(i, j int) bool { return h[i].Val < h[j].Val }
func (h Heap) Swap(i, j int)      { h[i], h[j] = h[j], h[i] }
func (h *Heap) Push(x any)        { *h = append(*h, x.(*Node)) }
func (h *Heap) Pop() any {
	n := len(*h) - 1
	x := (*h)[n]
	*h = (*h)[:n]
	return x
}
func mergeKLists(lists []*Node) *Node {
	h := &Heap{}
	for _, l := range lists {
		if l != nil {
			heap.Push(h, l)
		}
	}
	dummy := &Node{}
	cur := dummy
	for h.Len() > 0 {
		min := heap.Pop(h).(*Node)
		cur.Next = min
		cur = cur.Next
		if min.Next != nil {
			heap.Push(h, min.Next)
		}
	}
	return dummy.Next
}
func main() {
	lists := []*Node{
		{1, &Node{4, &Node{5, nil}}},
		{1, &Node{3, &Node{6, nil}}},
		{2, &Node{7, nil}},
	}
	for n := mergeKLists(lists); n != nil; n = n.Next {
		fmt.Print(n.Val, " ")
	}
	fmt.Println()
}', '', '中等', '算法', 94, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (367, 'code', '最小覆盖子串', 's 中包含 t 所有字符的最小子串（滑动窗口）。', '滑动窗口：右扩纳入字符（计数），左缩删多余（保持覆盖）——O(n) 模板题。

「覆盖型」滑窗的完全体：need/have 计数 + valid 计数——滑窗三题（无重复/最小覆盖/排列）的巅峰。",
			Code:    "package main

import "fmt"

func minWindow(s, t string) string {
	need := map[byte]int{}
	for i := 0; i < len(t); i++ {
		need[t[i]]++
	}
	missing := len(t)
	left, start, minLen := 0, 0, len(s)+1
	for right := 0; right < len(s); right++ {
		if need[s[right]] > 0 {
			missing--
		}
		need[s[right]]--
		if missing == 0 {
			for need[s[left]] < 0 {
				need[s[left]]++
				left++
			}
			if right-left+1 < minLen {
				minLen = right - left + 1
				start = left
			}
		}
	}
	if minLen == len(s)+1 {
		return ""
	}
	return s[start : start+minLen]
}
func main() {
	fmt.Println(minWindow("ADOBECODEBANC", "ABC")) // BANC
}', '', '中等', '算法', 95, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (368, 'code', '字母异位词分组', '把字母异位词分到一组（哈希分组）。', '排序字符串作 key（异位词排序后相同）或计数签名作 key——map[string][]string 分组。

「标准化 key」是分组问题的通用技——排序 O(nklogk) 或计数 O(nk)。",
			Code:    "package main

import (
	"fmt"
	"sort"
	"strings"
)

func groupAnagrams(strs []string) [][]string {
	groups := map[string][]string{}
	for _, s := range strs {
		chars := strings.Split(s, "")
		sort.Strings(chars)
		key := strings.Join(chars, "")
		groups[key] = append(groups[key], s)
	}
	var res [][]string
	for _, g := range groups {
		res = append(res, g)
	}
	return res
}
func main() {
	fmt.Println(groupAnagrams([]string{"eat", "tea", "tan", "ate", "nat", "bat"}))
}', '', '中等', '算法', 96, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (369, 'code', '实现 strStr', '实现 KMP 字符串匹配（返回子串首个位置）。', 'KMP：失配函数（next 数组）让主串不回退——O(n+m) 替代暴力 O(nm)。

next 数组是模式串的自我匹配——「利用已知信息」是 KMP 的灵魂。",
			Code:    "package main

import "fmt"

func strStr(haystack, needle string) int {
	if needle == "" {
		return 0
	}
	next := make([]int, len(needle))
	for i, j := 1, 0; i < len(needle); i++ {
		for j > 0 && needle[i] != needle[j] {
			j = next[j-1]
		}
		if needle[i] == needle[j] {
			j++
		}
		next[i] = j
	}
	for i, j := 0, 0; i < len(haystack); i++ {
		for j > 0 && haystack[i] != needle[j] {
			j = next[j-1]
		}
		if haystack[i] == needle[j] {
			j++
		}
		if j == len(needle) {
			return i - j + 1
		}
	}
	return -1
}
func main() {
	fmt.Println(strStr("hello", "ll")) // 2
	fmt.Println(strStr("aaaaa", "bba")) // -1
}', '', '中等', '算法', 97, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (370, 'code', '重复的子字符串', '判断字符串能否由子串重复构成。', 'KMP 特性：n - next[n-1] 是最小循环节长度，n 整除它则可重复构成。

或者双写串法：s+s 去掉首尾找 s——两种 O(n) 巧解。",
			Code:    "package main

import "fmt"

func repeatedSubstringPattern(s string) bool {
	n := len(s)
	next := make([]int, n)
	for i, j := 1, 0; i < n; i++ {
		for j > 0 && s[i] != s[j] {
			j = next[j-1]
		}
		if s[i] == s[j] {
			j++
		}
		next[i] = j
	}
	return next[n-1] > 0 && n%(n-next[n-1]) == 0
}
func main() {
	fmt.Println(repeatedSubstringPattern("abab"))   // true
	fmt.Println(repeatedSubstringPattern("aba"))    // false
	fmt.Println(repeatedSubstringPattern("abcabc")) // true
}', '', '中等', '算法', 98, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (371, 'code', 'Z 字形变换', '按 Z 字形排列后按行读取（模拟）。', '找规律：行数 = 2n-2 的周期，首末行一步，中间行两步交替——数学模拟 O(n)。

也可模拟逐行填充（List of rows）——两种都直观，模拟更通用。",
			Code:    "package main

import "fmt"

func convert(s string, numRows int) string {
	if numRows == 1 {
		return s
	}
	rows := make([][]byte, numRows)
	cur, dir := 0, 1
	for i := 0; i < len(s); i++ {
		rows[cur] = append(rows[cur], s[i])
		if cur == 0 {
			dir = 1
		} else if cur == numRows-1 {
			dir = -1
		}
		cur += dir
	}
	res := ""
	for _, r := range rows {
		res += string(r)
	}
	return res
}
func main() {
	fmt.Println(convert("PAYPALISHIRING", 3)) // PAHNAPLSIIGYIR
}', '', '中等', '算法', 99, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (372, 'code', '整数反转', '整数反转（处理溢出）。', '逐位取余组装：rev = rev*10 + x%10——每步检查溢出（rev > MaxInt/10）。

边界处理是重点（32 位溢出返回 0）——细心活，面试考严谨。",
			Code:    "package main

import "fmt"

func reverse(x int) int {
	rev := 0
	for x != 0 {
		pop := x % 10
		x /= 10
		if rev > 214748364 || (rev == 214748364 && pop > 7) {
			return 0
		}
		if rev < -214748364 || (rev == -214748364 && pop < -8) {
			return 0
		}
		rev = rev*10 + pop
	}
	return rev
}
func main() {
	fmt.Println(reverse(123))  // 321
	fmt.Println(reverse(-123)) // -321
}', '', '中等', '算法', 100, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (373, 'code', '回文数', '判断整数是否回文（不转字符串）。', '反转后半部分与前半比较——负数与 10 的倍数（个位 0）直接排除。

数学法 O(logn) 时间 O(1) 空间——比转字符串优雅。",
			Code:    "package main

import "fmt"

func isPalindrome(x int) bool {
	if x < 0 || (x%10 == 0 && x != 0) {
		return false
	}
	rev := 0
	for x > rev {
		rev = rev*10 + x%10
		x /= 10
	}
	return x == rev || x == rev/10
}
func main() {
	fmt.Println(isPalindrome(121))  // true
	fmt.Println(isPalindrome(-121)) // false
	fmt.Println(isPalindrome(10))   // false
}', '', '中等', '算法', 101, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (374, 'code', '罗马数字转整数', '罗马数字转整数（左小右大减）。', '从右往左遍历：当前字符 < 右边值则减（IV=5-1），否则加——O(n) 一次遍历。

映射表 + 逆向思维——「减法的例外」只需与右边比较。",
			Code:    "package main

import "fmt"

func romanToInt(s string) int {
	m := map[byte]int{''I'': 1, ''V'': 5, ''X'': 10, ''L'': 50, ''C'': 100, ''D'': 500, ''M'': 1000}
	res := 0
	for i := 0; i < len(s); i++ {
		if i+1 < len(s) && m[s[i]] < m[s[i+1]] {
			res -= m[s[i]]
		} else {
			res += m[s[i]]
		}
	}
	return res
}
func main() {
	fmt.Println(romanToInt("MCMXCIV")) // 1994
}', '', '中等', '算法', 102, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (375, 'code', '整数转罗马数字', '整数转罗马数字（贪心）。', '贪心：从大到小取符号（含 4/9 的减法组合 CM/CD/XC/IX/IV）——每次取不超过当前值的最大符号。

查表法（13 个符号对）——直接映射最实用。",
			Code:    "package main

import "fmt"

func intToRoman(num int) string {
	vals := []int{1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1}
	syms := []string{"M", "CM", "D", "CD", "C", "XC", "L", "XL", "X", "IX", "V", "IV", "I"}
	res := ""
	for i, v := range vals {
		for num >= v {
			res += syms[i]
			num -= v
		}
	}
	return res
}
func main() {
	fmt.Println(intToRoman(1994)) // MCMXCIV
	fmt.Println(intToRoman(58))   // LVIII
}', '', '中等', '算法', 103, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (376, 'code', '快乐数', '判断是否为快乐数（平方和循环到 1）。', '快慢指针判环（平方和数列）：到 1 则快乐，入环则不是——不用存 visited 集合。

Floyd 判环在非链表场景的妙用——「循环」不一定是链表。",
			Code:    "package main

import "fmt"

func squareSum(n int) int {
	sum := 0
	for n > 0 {
		sum += (n % 10) * (n % 10)
		n /= 10
	}
	return sum
}
func isHappy(n int) bool {
	slow, fast := n, squareSum(n)
	for fast != 1 && slow != fast {
		slow = squareSum(slow)
		fast = squareSum(squareSum(fast))
	}
	return fast == 1
}
func main() {
	fmt.Println(isHappy(19)) // true
	fmt.Println(isHappy(2))  // false
}', '', '中等', '算法', 104, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (377, 'code', '丑数判定', '判断 n 是否是丑数（只含因子 2/3/5）。', '循环除以 2/3/5 到尽，最后看是否为 1——O(logn)。

数学的简洁——能除尽就是，除不尽就不是。",
			Code:    "package main

import "fmt"

func isUgly(n int) bool {
	if n <= 0 {
		return false
	}
	for _, f := range []int{2, 3, 5} {
		for n%f == 0 {
			n /= f
		}
	}
	return n == 1
}
func main() {
	fmt.Println(isUgly(6))  // true
	fmt.Println(isUgly(14)) // false
}', '', '中等', '算法', 105, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (378, 'code', '素数计数', '统计 n 以内素数个数（埃氏筛）。', '埃氏筛：标记每个素数的倍数为合数——O(n log log n)。

优化：从 i*i 开始标记、只处理奇数——筛法是数论算法的启蒙。",
			Code:    "package main

import "fmt"

func countPrimes(n int) int {
	if n < 2 {
		return 0
	}
	isPrime := make([]bool, n)
	for i := range isPrime {
		isPrime[i] = true
	}
	count := 0
	for i := 2; i < n; i++ {
		if isPrime[i] {
			count++
			for j := i * i; j < n; j += i {
				isPrime[j] = false
			}
		}
	}
	return count
}
func main() {
	fmt.Println(countPrimes(10))  // 4
	fmt.Println(countPrimes(100)) // 25
}', '', '中等', '算法', 106, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (379, 'code', '删除排序数组重复项', '原地删除有序数组重复项（双指针）。', '快慢指针：慢指针指向下一个有效位置，快指针找不同的值——O(n) 时间 O(1) 空间。

「读写分离」双指针——数组原地操作的标准模式。",
			Code:    "package main

import "fmt"

func removeDuplicates(nums []int) int {
	if len(nums) == 0 {
		return 0
	}
	slow := 1
	for fast := 1; fast < len(nums); fast++ {
		if nums[fast] != nums[fast-1] {
			nums[slow] = nums[fast]
			slow++
		}
	}
	return slow
}
func main() {
	nums := []int{0, 0, 1, 1, 1, 2, 2, 3}
	fmt.Println(removeDuplicates(nums), nums[:4]) // 4 [0 1 2 3]
}', '', '困难', '算法', 107, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (380, 'code', '移除元素', '原地移除指定值（双指针）。', '快慢指针：快指针遍历，不等于 val 的值写到慢指针位置——O(n) O(1)。

顺序不保证时可用「与末尾交换」更少写次数——双指针的两种风格。",
			Code:    "package main

import "fmt"

func removeElement(nums []int, val int) int {
	slow := 0
	for _, x := range nums {
		if x != val {
			nums[slow] = x
			slow++
		}
	}
	return slow
}
func main() {
	nums := []int{3, 2, 2, 3}
	fmt.Println(removeElement(nums, 3), nums[:2]) // 2 [2 2]
}', '', '困难', '算法', 108, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (381, 'code', '搜索插入位置', '有序数组找目标或插入位置（二分）。', '二分找第一个 >= target 的位置——lower_bound 模板。

「不存在时的位置」就是插入点——二分边界的经典变体。",
			Code:    "package main

import "fmt"

func searchInsert(nums []int, target int) int {
	l, r := 0, len(nums)
	for l < r {
		mid := (l + r) / 2
		if nums[mid] < target {
			l = mid + 1
		} else {
			r = mid
		}
	}
	return l
}
func main() {
	fmt.Println(searchInsert([]int{1, 3, 5, 6}, 5)) // 2
	fmt.Println(searchInsert([]int{1, 3, 5, 6}, 2)) // 1
}', '', '困难', '算法', 109, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (382, 'code', '搜索二维矩阵', 'm×n 矩阵（每行每列有序）中搜索（二分/角落逼近）。', '从右上开始：比目标大往左，小往下——O(m+n) 的「排除法」二分。

矩阵二分的巧思：每次排除一行或一列——比两次二分更优雅。",
			Code:    "package main

import "fmt"

func searchMatrix(matrix [][]int, target int) bool {
	r, c := 0, len(matrix[0])-1
	for r < len(matrix) && c >= 0 {
		if matrix[r][c] == target {
			return true
		} else if matrix[r][c] > target {
			c--
		} else {
			r++
		}
	}
	return false
}
func main() {
	m := [][]int{{1, 4, 7}, {2, 5, 8}, {3, 6, 9}}
	fmt.Println(searchMatrix(m, 5)) // true
	fmt.Println(searchMatrix(m, 10)) // false
}', '', '困难', '算法', 110, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (383, 'code', '寻找旋转排序数组中的最小值', '旋转排序数组找最小值（二分）。', '二分：与右端比较——nums[mid] > nums[right] 则最小在右半，否则在左半（含 mid）。

旋转数组的「断层」就是最小值——二分变体的经典。",
			Code:    "package main

import "fmt"

func findMin(nums []int) int {
	l, r := 0, len(nums)-1
	for l < r {
		mid := (l + r) / 2
		if nums[mid] > nums[r] {
			l = mid + 1
		} else {
			r = mid
		}
	}
	return nums[l]
}
func main() {
	fmt.Println(findMin([]int{3, 4, 5, 1, 2})) // 1
	fmt.Println(findMin([]int{4, 5, 6, 7, 0, 1, 2})) // 0
}', '', '困难', '算法', 111, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (384, 'code', '峰值元素', '找数组的峰值元素（比邻居大，二分）。', '二分：nums[mid] < nums[mid+1] 则峰值在右半（向右必能有峰），否则在左半——O(logn)。

「一定有解」的二分（数组两端视为 -∞）——单调性不显然的二分应用。",
			Code:    "package main

import "fmt"

func findPeakElement(nums []int) int {
	l, r := 0, len(nums)-1
	for l < r {
		mid := (l + r) / 2
		if nums[mid] < nums[mid+1] {
			l = mid + 1
		} else {
			r = mid
		}
	}
	return l
}
func main() {
	fmt.Println(findPeakElement([]int{1, 3, 20, 4, 1, 0})) // 2
}', '', '困难', '算法', 112, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (385, 'code', '第一个错误版本', '找第一个错误版本（二分，API isBadVersion）。', '二分：第一个 bad 即答案——l 收 bad，r 收 good，收敛处即边界。

API 二分（黑盒调用）——「单调性」（bad 之后全 bad）是二分前提。",
			Code:    "package main

import "fmt"

var bad = 4

func isBadVersion(v int) bool { return v >= bad }

func firstBadVersion(n int) int {
	l, r := 1, n
	for l < r {
		mid := (l + r) / 2
		if isBadVersion(mid) {
			r = mid
		} else {
			l = mid + 1
		}
	}
	return l
}
func main() {
	fmt.Println(firstBadVersion(5)) // 4
}', '', '困难', '算法', 113, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (386, 'code', '猜数字大小', '猜数字游戏（二分+反馈）。', '二分：猜中返回 0，大了返回 -1，小了返回 1——按反馈缩区间。

二分互动的游戏化——API 调用次数最少化（logn）。",
			Code:    "package main

import "fmt"

var pick = 6

func guess(num int) int {
	if num == pick {
		return 0
	} else if num > pick {
		return -1
	}
	return 1
}

func guessNumber(n int) int {
	l, r := 1, n
	for l <= r {
		mid := (l + r) / 2
		g := guess(mid)
		if g == 0 {
			return mid
		} else if g < 0 {
			r = mid - 1
		} else {
			l = mid + 1
		}
	}
	return -1
}
func main() {
	fmt.Println(guessNumber(10)) // 6
}', '', '困难', '算法', 114, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (387, 'code', '完美的平方', '判断 n 是否是完全平方数（二分）。', '二分平方根：mid*mid 与 n 比较——O(logn) 替代逐一枚举。

整数二分的边界（mid*mid 溢出用除法比较）——细节决定正确性。",
			Code:    "package main

import "fmt"

func isPerfectSquare(num int) bool {
	l, r := 1, num
	for l <= r {
		mid := (l + r) / 2
		if mid <= num/mid && num/mid <= mid {
			return true
		} else if mid < num/mid {
			l = mid + 1
		} else {
			r = mid - 1
		}
	}
	return false
}
func main() {
	fmt.Println(isPerfectSquare(16)) // true
	fmt.Println(isPerfectSquare(14)) // false
}', '', '困难', '算法', 115, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (388, 'code', 'x 的平方根', '计算 x 的整数平方根（二分向下取整）。', '二分找最大的 mid 使 mid*mid <= x——边界即答案。

「向下取整」用 l <= r 与 r=mid-1 的收敛——二分边界的精细控制。",
			Code:    "package main

import "fmt"

func mySqrt(x int) int {
	l, r := 0, x
	for l <= r {
		mid := (l + r) / 2
		if mid <= x/mid {
			if (mid+1) > x/(mid+1) && x/(mid+1) > 0 || mid*mid == x {
				return mid
			}
			if mid*mid <= x && (mid+1)*(mid+1) > x {
				return mid
			}
			l = mid + 1
		} else {
			r = mid - 1
		}
	}
	return r
}
func main() {
	fmt.Println(mySqrt(8))  // 2
	fmt.Println(mySqrt(16)) // 4
}', '', '困难', '算法', 116, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (389, 'code', '有效的完全平方数 II', '两数平方和等于 c（双指针/数论）。', '双指针：a² 从小到大，b² 从大到小——和太大 b 减，太小 a 加。

或数论（费马平方和定理）——算法题的数学浪漫。",
			Code:    "package main

import "fmt"

func judgeSquareSum(c int) bool {
	for a := 0; a*a <= c; a++ {
		b2 := c - a*a
		b := int(sqrtFloat(float64(b2)))
		if b*b == b2 {
			return true
		}
	}
	return false
}
func sqrtFloat(x float64) float64 {
	z := x / 2
	for i := 0; i < 20; i++ {
		z = (z + x/z) / 2
	}
	return z
}
func main() {
	fmt.Println(judgeSquareSum(5))  // true (1+4)
	fmt.Println(judgeSquareSum(3))  // false
	fmt.Println(judgeSquareSum(25)) // true
}', '', '困难', '算法', 117, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (390, 'code', '前 K 个高频元素', '数组中出现频率前 K 的元素（堆/桶排序）。', '频率统计 + 小顶堆（保持 K 个，堆顶最小）——O(n logK)；或桶排序（频率作下标，O(n)）。

TopK 家族：堆是通用解，桶是频率值域小时的特化解。",
			Code:    "package main

import (
	"container/heap"
	"fmt"
)

type Pair struct{ num, freq int }
type MinHeap []Pair

func (h MinHeap) Len() int            { return len(h) }
func (h MinHeap) Less(i, j int) bool { return h[i].freq < h[j].freq }
func (h MinHeap) Swap(i, j int)      { h[i], h[j] = h[j], h[i] }
func (h *MinHeap) Push(x any)        { *h = append(*h, x.(Pair)) }
func (h *MinHeap) Pop() any {
	n := len(*h) - 1
	x := (*h)[n]
	*h = (*h)[:n]
	return x
}
func topKFrequent(nums []int, k int) []int {
	count := map[int]int{}
	for _, x := range nums {
		count[x]++
	}
	h := &MinHeap{}
	for num, freq := range count {
		heap.Push(h, Pair{num, freq})
		if h.Len() > k {
			heap.Pop(h)
		}
	}
	res := make([]int, k)
	for i := k - 1; i >= 0; i-- {
		res[i] = heap.Pop(h).(Pair).num
	}
	return res
}
func main() {
	fmt.Println(topKFrequent([]int{1, 1, 1, 2, 2, 3}, 2)) // [1 2]
}', '', '中等', '算法', 87, '2026-11-29T05:31:19.434396+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (391, 'code', '任务调度器', 'CPU 任务调度（相同任务间隔 n，求最短完成时间）。', '贪心：最多次数的任务决定框架——(maxFreq-1)*(n+1) + 同次数任务数，与任务总数取大。

「填坑」思维：最高频任务之间的间隔必须填别的任务——间隔不够就空闲。",
			Code:    "package main

import "fmt"

func leastInterval(tasks []byte, n int) int {
	freq := map[byte]int{}
	maxFreq := 0
	for _, t := range tasks {
		freq[t]++
		if freq[t] > maxFreq {
			maxFreq = freq[t]
		}
	}
	count := 0
	for _, f := range freq {
		if f == maxFreq {
			count++
		}
	}
	interval := (maxFreq-1)*(n+1) + count
	if interval > len(tasks) {
		return interval
	}
	return len(tasks)
}
func main() {
	fmt.Println(leastInterval([]byte{''A'', ''A'', ''A'', ''B'', ''B'', ''B''}, 2)) // 8
	fmt.Println(leastInterval([]byte{''A'', ''A'', ''A'', ''B'', ''B'', ''B''}, 0)) // 6
}', '', '中等', '算法', 88, '2026-11-29T05:31:19.434396+00:00');
