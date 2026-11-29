-- 同步学Golang 150 条差集到线上 D1（幂等：INSERT OR IGNORE；id 37 起）
-- 来源：simple-admin/server/core/seed_go.go（共 186 篇，D1 已有 36 篇）
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (37, 'basics', '指针 pointer', '指针保存变量的内存地址：*int 是 int 指针，&x 取地址，*p 解引用（读/写指向的值）', '指针保存变量的内存地址：*int 是 int 指针，&x 取地址，*p 解引用（读/写指向的值）。

Go 没有指针运算（不能 p+1），比 C 安全；函数传参默认是值拷贝，传指针才能改到原变量（还能避免大结构体复制）。

nil 指针解引用会 panic——用前判空；new(T) 返回 *T 的零值指针。",
			Code:    "package main

import "fmt"

func addOne(n *int) {
	*n++ // 解引用后修改原值
}

func main() {
	x := 41
	addOne(&x) // 传地址
	fmt.Println(x) // 42
}', '', '', '核心', 15, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (38, 'basics', '数组 vs 切片', '数组 [3]int 是定长值类型（赋值/传参整体拷贝）；切片 []int 是引用底层数组的视图（传参共享底层数据）', '数组 [3]int 是定长值类型（赋值/传参整体拷贝）；切片 []int 是引用底层数组的视图（传参共享底层数据）。

切片三要素：指针、len、cap；make([]int, 3, 5) 长度 3 容量 5；append 超容量时扩容并迁移到新数组。

坑：切片共享底层数组（一个改全改）；append 扩容后旧切片与新切片脱钩。",
			Code:    "package main

import "fmt"

func main() {
	arr := [3]int{1, 2, 3}
	s := arr[:] // 切片共享数组
	s[0] = 100
	fmt.Println(arr[0]) // 100（数组被改了）
	b := append(s, 4)   // 触发扩容
	b[0] = 999
	fmt.Println(s[0]) // 还是 100（已脱钩）
}', '', '', '核心', 16, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (39, 'basics', '值接收者与指针接收者', '方法接收者两种：值接收者 func (u User) M() 操作副本（改不动原值）；指针接收者 func (u *User) M() 可修改原值', '方法接收者两种：值接收者 func (u User) M() 操作副本（改不动原值）；指针接收者 func (u *User) M() 可修改原值。

规则：要修改字段/结构体较大/有同步锁，用指针接收者；同一类型的方法集要统一（别混用）。

Go 会自动取地址/解引用（u.M() 与 (&u).M() 等价），但接口实现时方法集不同：指针接收者的方法只有 *T 才算实现接口。', '', '', '核心', 17, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (40, 'basics', '类型断言与 type switch', '接口变量的具体类型用断言取回：v, ok := i.(string)；type switch 按类型分派：switch v := i.(type)', '接口变量的具体类型用断言取回：v, ok := i.(string)；type switch 按类型分派：switch v := i.(type)。

断言失败不 ok 会 panic（带 ok 判断是安全姿势）；type switch 里 v 的类型随 case 变化——处理 any 类型数据的标配。",
			Code:    "package main

import "fmt"

func describe(i any) string {
	switch v := i.(type) {
	case string:
		return "字符串: " + v
	case int:
		return fmt.Sprintf("整数: %d", v)
	default:
		return "其他类型"
	}
}

func main() {
	fmt.Println(describe("hello"))
	fmt.Println(describe(42))
}', '', '', '核心', 18, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (41, 'basics', 'panic 与 recover', 'panic 让程序崩溃（类似异常但不可恢复地向上传播）；recover 在 defer 中捕获 panic 阻止崩溃', 'panic 让程序崩溃（类似异常但不可恢复地向上传播）；recover 在 defer 中捕获 panic 阻止崩溃。

设计哲学：panic 留给「程序错误」（不该发生的意外），error 留给「预期内的失败」——库代码尽量返回 error，框架边界（如 HTTP 中间件）用 recover 兜底防整个进程挂掉。

Gin 的 Recovery 中间件就是这么做的。",
			Code:    "package main

import "fmt"

func safe() {
	defer func() {
		if r := recover(); r != nil {
			fmt.Println("捕获 panic:", r)
		}
	}()
	panic("出大事了")
}

func main() {
	safe()
	fmt.Println("程序继续运行")
}', '', '', '核心', 19, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (42, 'basics', 'context 上下文', 'context.Context 在调用链上传递截止时间、取消信号和请求级数据——超时控制与优雅取消的标准机制', 'context.Context 在调用链上传递截止时间、取消信号和请求级数据——超时控制与优雅取消的标准机制。

用法：ctx, cancel := context.WithTimeout(parent, 3*time.Second)，defer cancel()；下游 select { case <-ctx.Done(): } 响应取消。

WithValue 传请求级数据（用户 ID/TraceID）——HTTP 服务的每个请求都应该从一个 context 开始。', '', '', '核心', 20, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (43, 'basics', '反射 reflect', 'reflect 在运行时检查类型和值：reflect.TypeOf 看类型、reflect.ValueOf 看值、Kind() 看大类（struct/map/slice）', 'reflect 在运行时检查类型和值：reflect.TypeOf 看类型、reflect.ValueOf 看值、Kind() 看大类（struct/map/slice）。

可读写：v.Field(i)、v.SetString（需要可寻址 CanSet）。

反射是序列化/ORM/DI 框架的底层（GORM 靠它读结构体标签）——但日常业务少用（慢且失去编译期检查），知道原理即可。', '', '', '核心', 21, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (44, 'basics', '接口设计原则', 'Go 接口设计三原则：接口要小（1-2 个方法最好，io.Reader 只有一个 Read）；接口由使用方定义（消费侧定义需要的方法，而非实现侧）；接受接口返回结构体（参数面向接口，返回值要具体）', 'Go 接口设计三原则：接口要小（1-2 个方法最好，io.Reader 只有一个 Read）；接口由使用方定义（消费侧定义需要的方法，而非实现侧）；接受接口返回结构体（参数面向接口，返回值要具体）。

「大接口是灾难」：接口越大实现越少——io.Reader/Writer 组合出整个世界，是 Go 接口哲学的巅峰示范。', '', '', '核心', 22, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (45, 'basics', '编译与运行', 'go build（编译产物）、go run（编译+运行，开发用）、go install（装到 GOPATH/bin）、go vet（静态检查）', 'go build（编译产物）、go run（编译+运行，开发用）、go install（装到 GOPATH/bin）、go vet（静态检查）。

交叉编译：GOOS=linux GOARCH=amd64 go build——本项目的 Docker 构建就是 Linux 静态编译（CGO_ENABLED=0）。",
			Code:    "package main

import "fmt"

func main() {
	fmt.Println("go build -o app && ./app")
}', '', '', '进阶', 33, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (46, 'basics', 'GOPATH 与模块缓存', '模块时代 GOPATH 只管两件事：bin（go install 的可执行文件）和 pkg/mod（模块缓存，全局共享只读）', '模块时代 GOPATH 只管两件事：bin（go install 的可执行文件）和 pkg/mod（模块缓存，全局共享只读）。

项目不再要求放 GOPATH 下（go.mod 在哪项目就在哪）；GOMODCACHE 可自定义缓存位置；go clean -modcache 清缓存。', '', '', '进阶', 34, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (47, 'basics', '类型系统：零值', 'Go 变量不初始化也有零值：数值 0、字符串 ""、布尔 false、指针/切片/map/channel/函数/interface 都是 nil', 'Go 变量不初始化也有零值：数值 0、字符串 ""、布尔 false、指针/切片/map/channel/函数/interface 都是 nil。

零值可用是 Go 的设计哲学：var mu sync.Mutex 直接能用（不用初始化）——设计自己的类型时也尽量让零值可用。",
			Code:    "package main

import "fmt"

func main() {
	var i int
	var s string
	var p *int
	var sl []int
	fmt.Printf("%d %q %v %v\n", i, s, p, sl)
}', '', '', '进阶', 35, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (48, 'basics', '类型别名与定义类型', '定义类型 type Celsius float64（新类型，与原类型不兼容，需显式转换）；别名 type Score = int（完全等价，同一类型）', '定义类型 type Celsius float64（新类型，与原类型不兼容，需显式转换）；别名 type Score = int（完全等价，同一类型）。

定义类型可加方法（Celsius 实现 String()）；别名用于重构/兼容（byte = uint8 就是别名）。', '', '', '进阶', 36, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (49, 'basics', '结构体标签 struct tag', '结构体字段后的反引号标签：json:"name,omitempty"（序列化控制）、gorm:"size:64"（ORM 映射）、validate:"required"（校验）', '结构体字段后的反引号标签：json:"name,omitempty"（序列化控制）、gorm:"size:64"（ORM 映射）、validate:"required"（校验）。

标签是字符串，用 reflect.StructTag.Get 读取——GORM/JSON/校验库全靠它驱动，是 Go 元编程的入口。",
			Code:    "package main

import (
	"encoding/json"
	"fmt"
	"reflect"
)

type User struct {
	Name string `json:"name" gorm:"size:64"`
	Age  int    `json:"age,omitempty"`
}

func main() {
	b, _ := json.Marshal(User{Name: "Go"})
	fmt.Println(string(b))
	t := reflect.TypeOf(User{})
	fmt.Println(t.Field(0).Tag.Get("gorm"))
}', '', '', '进阶', 37, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (50, 'basics', '匿名结构与嵌入', '匿名结构体：临时组合字段（测试/一次性数据）；嵌入（匿名）字段：struct { io.Reader; io.Writer } 提升方法（组合优于继承）', '匿名结构体：临时组合字段（测试/一次性数据）；嵌入（匿名）字段：struct { io.Reader; io.Writer } 提升方法（组合优于继承）。

嵌入接口实现「委托」：type Logger struct { *log.Logger } 自动拥有底层方法——Go 没有继承，嵌入就是答案。', '', '', '进阶', 38, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (51, 'basics', '方法值与方法表达式', '方法值：f := obj.Method（绑定接收者，可直接调用 f()）；方法表达式：g := Type.Method（接收者变第一个参数，g(obj)）', '方法值：f := obj.Method（绑定接收者，可直接调用 f()）；方法表达式：g := Type.Method（接收者变第一个参数，g(obj)）。

回调场景常用方法值（http.HandleFunc("/", srv.handler)）——理解它是读懂 Go 回调的钥匙。', '', '', '进阶', 39, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (52, 'basics', '函数选项模式', '函数选项模式（Functional Options）：NewServer(opts ...Option)，Option 是 func(*Server)——配置可选、扩展性好、向后兼容', '函数选项模式（Functional Options）：NewServer(opts ...Option)，Option 是 func(*Server)——配置可选、扩展性好、向后兼容。

用于构造函数参数多且大多可选的场景（gRPC/各种客户端库都是这个模式）。",
			Code:    "package main

import "fmt"

type Server struct {
	Port    int
	Timeout int
}

type Option func(*Server)

func WithPort(p int) Option     { return func(s *Server) { s.Port = p } }
func WithTimeout(t int) Option { return func(s *Server) { s.Timeout = t } }

func NewServer(opts ...Option) *Server {
	s := &Server{Port: 8080, Timeout: 30}
	for _, o := range opts {
		o(s)
	}
	return s
}

func main() {
	s := NewServer(WithPort(9090))
	fmt.Printf("%+v\n", s)
}', '', '', '进阶', 40, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (53, 'basics', '建造者模式', '建造者（Builder）：链式调用组装复杂对象（strings.Builder、查询构造器）——每步返回自身（*Builder）', '建造者（Builder）：链式调用组装复杂对象（strings.Builder、查询构造器）——每步返回自身（*Builder）。

Go 没有方法重载，链式靠返回指针；与函数选项的取舍：选项适合「一次给全」，建造者适合「分步组装」。', '', '', '进阶', 41, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (54, 'basics', '错误处理模式', '三大模式：Sentinel Error（预定义哨兵，errors.Is 判断，如 io.EOF）；Error Type（自定义类型携带上下文，errors.As 提取）；Opaque Error（不透明，只暴露 Error() 字符串）', '三大模式：Sentinel Error（预定义哨兵，errors.Is 判断，如 io.EOF）；Error Type（自定义类型携带上下文，errors.As 提取）；Opaque Error（不透明，只暴露 Error() 字符串）。

原则：库返回不透明错误（细节不泄露），应用层用哨兵/类型做决策——错误是 API 的一部分。', '', '', '进阶', 42, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (55, 'basics', '自定义错误类型', '实现 Error() string 即为错误；携带上下文字段（Path/Line/Err）让错误可编程处理', '实现 Error() string 即为错误；携带上下文字段（Path/Line/Err）让错误可编程处理。

配合 Unwrap() error 融入错误链（errors.Is/As 能穿透）；pkg/errors 的 WithStack 带堆栈（新版用 fmt.Errorf %w 替代）。",
			Code:    "package main

import (
	"errors"
	"fmt"
)

type NotFoundError struct{ Resource string }

func (e *NotFoundError) Error() string { return e.Resource + " 不存在" }

func main() {
	var err error = &NotFoundError{"用户"}
	var nf *NotFoundError
	if errors.As(err, &nf) {
		fmt.Println("资源未找到:", nf.Resource)
	}
}', '', '', '进阶', 43, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (56, 'basics', '并发模式：generator', '生成器模式：goroutine 生产数据进 channel，消费方 range 取用——惰性生成（要一个算一个）', '生成器模式：goroutine 生产数据进 channel，消费方 range 取用——惰性生成（要一个算一个）。

配合 done channel 或 context 提前终止（消费方不要了，生产方要收得到停止信号，否则泄漏）。', '', '', '进阶', 44, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (57, 'basics', '并发模式：fan-in fan-out', 'fan-out：多个 goroutine 从同一 channel 取任务（并行消费）；fan-in：多个 channel 合并到一个（multiplex）', 'fan-out：多个 goroutine 从同一 channel 取任务（并行消费）；fan-in：多个 channel 合并到一个（multiplex）。

fan-in 实现：为每个输入 channel 起一个 goroutine 转发到输出 channel，用 WaitGroup 等全部完成后关闭输出。",
			Code:    "package main

import (
	"fmt"
	"sync"
)

func fanIn(chs ...<-chan int) <-chan int {
	out := make(chan int)
	var wg sync.WaitGroup
	for _, ch := range chs {
		wg.Add(1)
		go func(c <-chan int) {
			defer wg.Done()
			for v := range c {
				out <- v
			}
		}(ch)
	}
	go func() { wg.Wait(); close(out) }()
	return out
}

func main() {
	a := make(chan int, 2)
	b := make(chan int, 2)
	a <- 1
	a <- 2
	b <- 3
	close(a)
	close(b)
	for v := range fanIn(a, b) {
		fmt.Println(v)
	}
}', '', '', '进阶', 45, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (58, 'basics', '并发模式：pipeline', '流水线：stage 串联（生成 → 加工 → 输出），每个 stage 是一组 goroutine + 输入输出 channel', '流水线：stage 串联（生成 → 加工 → 输出），每个 stage 是一组 goroutine + 输入输出 channel。

可任意插拔 stage（加一级过滤/转换）；取消用 done channel 广播——Go 并发哲学的样板戏。', '', '', '进阶', 46, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (59, 'basics', '并发模式：worker pool', '工作池：固定 N 个 worker goroutine 从任务 channel 取活干——限制并发度（保护下游/控制资源）', '工作池：固定 N 个 worker goroutine 从任务 channel 取活干——限制并发度（保护下游/控制资源）。

tasks channel 满则阻塞（天然背压）；结果用另一个 channel 或 WaitGroup 收集。",
			Code:    "package main

import (
	"fmt"
	"sync"
)

func worker(id int, tasks <-chan int, wg *sync.WaitGroup) {
	defer wg.Done()
	for t := range tasks {
		fmt.Printf("worker %d 处理 %d\n", id, t)
	}
}

func main() {
	tasks := make(chan int, 10)
	var wg sync.WaitGroup
	for i := 0; i < 3; i++ {
		wg.Add(1)
		go worker(i, tasks, &wg)
	}
	for i := 1; i <= 8; i++ {
		tasks <- i
	}
	close(tasks)
	wg.Wait()
}', '', '', '进阶', 47, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (60, 'basics', '并发模式：or-done', 'or-done：把多个「完成信号」channel 合成一个（任一完成即返回）——select 循环 + 递归包装', 'or-done：把多个「完成信号」channel 合成一个（任一完成即返回）——select 循环 + 递归包装。

与 context 的关系：context 是 or-done 的标准化（取消/超时/截止三信号统一）。', '', '', '进阶', 48, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (61, 'basics', '并发模式：tee', 'tee：一个输入 channel 复制成两个输出（广播）——每个输出 goroutine 各收一份', 'tee：一个输入 channel 复制成两个输出（广播）——每个输出 goroutine 各收一份。

实现要点：两路都要发（不能偏废），用 done channel 防输出方退出后阻塞。', '', '', '进阶', 49, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (62, 'basics', '并发模式：bridge', 'bridge：把「channel 的 channel」展平成一个 channel——嵌套任务流（每批一个 channel）的解包器', 'bridge：把「channel 的 channel」展平成一个 channel——嵌套任务流（每批一个 channel）的解包器。

与 range 嵌套配合：外层 range 取内层 channel，内层 range 取值——代码比想象简单。', '', '', '进阶', 50, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (63, 'basics', 'context 取消传播', '取消要传播：父取消子必须能收到（context 树）；每个 goroutine 的退出路径都要 select ctx.Done()', '取消要传播：父取消子必须能收到（context 树）；每个 goroutine 的退出路径都要 select ctx.Done()。

泄漏自查：起了 goroutine 就要想「它怎么结束」——context 是标准答案，不用 context 的 goroutine 迟早泄漏。', '', '', '进阶', 51, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (64, 'basics', 'rate limiter 限流', 'golang.org/x/time/rate：令牌桶限流——rate.NewLimiter(rate.Every(time.Second/100), 10)（每秒 100 个，桶容量 10 允许突发）', 'golang.org/x/time/rate：令牌桶限流——rate.NewLimiter(rate.Every(time.Second/100), 10)（每秒 100 个，桶容量 10 允许突发）。

Allow（非阻塞试取）/Wait（阻塞等待）/Reserve（预约）——API 限流/爬虫节流标配。', '', '', '进阶', 52, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (65, 'basics', '重试与退避', '重试策略：固定间隔（简单）→ 指数退避（2^n 秒）→ 加抖动（jitter 防雪崩同时重试）', '重试策略：固定间隔（简单）→ 指数退避（2^n 秒）→ 加抖动（jitter 防雪崩同时重试）。

原则：只重试可重入操作（幂等）；设最大次数和总超时；区分错误类型（4xx 别重试，5xx/网络错误才重试）。', '', '', '进阶', 53, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (66, 'basics', '熔断器', '熔断三态：闭合（正常）→ 断开（失败率超阈值，直接拒绝）→ 半开（试探恢复）', '熔断三态：闭合（正常）→ 断开（失败率超阈值，直接拒绝）→ 半开（试探恢复）。

gobreaker 库实现；熔断是自我保护（下游挂了别拖着上游一起死）——微服务稳定性的保险丝。', '', '', '进阶', 54, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (67, 'basics', 'singleflight 防击穿', 'singleflight（x/sync）：同一 key 的并发调用只执行一次，其余等待共享结果——防缓存击穿（热点 key 失效瞬间的请求洪峰）', 'singleflight（x/sync）：同一 key 的并发调用只执行一次，其余等待共享结果——防缓存击穿（热点 key 失效瞬间的请求洪峰）。

三行接入：g.Do(key, fn)——本项目的热点数据查询加它就稳了。', '', '', '进阶', 55, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (68, 'basics', 'errgroup 错误组', 'errgroup（x/sync）：WaitGroup + 错误收集 + context 取消——一组 goroutine 任一失败即取消其余', 'errgroup（x/sync）：WaitGroup + 错误收集 + context 取消——一组 goroutine 任一失败即取消其余。

g, ctx := errgroup.WithContext(ctx)；g.Go(fn)；g.Wait() 返回第一个错误——并发任务的标配。', '', '', '进阶', 56, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (69, 'basics', 'semaphore 信号量', 'x/sync/semaphore：带权信号量——控制并发数（Acquire(n) 拿 n 个许可，Release 归还）', 'x/sync/semaphore：带权信号量——控制并发数（Acquire(n) 拿 n 个许可，Release 归还）。

与 buffered channel 当信号量的关系：channel 是土办法（容量=许可数），semaphore 支持权重和 context。', '', '', '进阶', 57, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (70, 'basics', '网络编程 net 包', 'net 包三件套：net.Listen（TCP 服务端）、net.Dial（客户端）、net.Conn（连接，实现 io.ReadWriter）', 'net 包三件套：net.Listen（TCP 服务端）、net.Dial（客户端）、net.Conn（连接，实现 io.ReadWriter）。

UDP 用 net.ListenPacket/PacketConn；超时设 SetDeadline——本项目 WS 代理底层就是这些原语。', '', '', '进阶', 58, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (71, 'basics', 'HTTP 客户端进阶', 'http.Client 定制：Transport（连接池 MaxIdleConnsPerHost、TLS 配置、代理）、Timeout（整体超时）、CheckRedirect（重定向策略）', 'http.Client 定制：Transport（连接池 MaxIdleConnsPerHost、TLS 配置、代理）、Timeout（整体超时）、CheckRedirect（重定向策略）。

别用 http.Get 默认客户端（无超时）——生产客户端必须设 Timeout 和连接池；keep-alive 复用连接省握手。', '', '', '进阶', 59, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (72, 'basics', 'HTTP 服务端 net/http', 'net/http 服务端：http.HandleFunc + http.ListenAndServe；Handler 接口（ServeHTTP）是扩展点', 'net/http 服务端：http.HandleFunc + http.ListenAndServe；Handler 接口（ServeHTTP）是扩展点。

Server 结构体可控性更强（ReadTimeout/WriteTimeout/IdleTimeout）；中间件就是 Handler 包装 Handler——Gin 底层就是它。', '', '', '进阶', 60, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (73, 'basics', '文件操作 os 包', 'os 高频：Open/Create/ReadFile/WriteFile（小文件一把梭）、OpenFile（ flags 控制模式）、Stat（元信息）、MkdirAll（递归建目录）、Remove/RemoveAll', 'os 高频：Open/Create/ReadFile/WriteFile（小文件一把梭）、OpenFile（ flags 控制模式）、Stat（元信息）、MkdirAll（递归建目录）、Remove/RemoveAll。

文件锁 syscall.Flock（跨进程互斥）；临时文件 os.CreateTemp；遍历 filepath.WalkDir。', '', '', '进阶', 61, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (74, 'basics', '路径处理 path/filepath', 'filepath 跨平台路径：Join（拼接，自动分隔符）、Base/Dir/Ext（拆分）、Abs（绝对化）、Clean（规范化 ../）', 'filepath 跨平台路径：Join（拼接，自动分隔符）、Base/Dir/Ext（拆分）、Abs（绝对化）、Clean（规范化 ../）。

别用字符串拼路径（Windows 反斜杠坑）——filepath.Join 永远正确；path 包处理 URL 路径（正斜杠）。', '', '', '进阶', 62, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (75, 'basics', 'JSON 编解码', 'encoding/json：Marshal/Unmarshal 与结构体 tag（json:"name,omitempty"）；Decoder/Encoder 流式（大 JSON 省内存）', 'encoding/json：Marshal/Unmarshal 与结构体 tag（json:"name,omitempty"）；Decoder/Encoder 流式（大 JSON 省内存）。

omitempty 空值不输出；json.RawMessage 延迟解析（动态结构）；DisallowUnknownFields 严格模式（防字段拼错）。",
			Code:    "package main

import (
	"encoding/json"
	"fmt"
)

type User struct {
	Name string `json:"name"`
	Age  int    `json:"age,omitempty"`
}

func main() {
	b, _ := json.Marshal(User{Name: "Go"})
	fmt.Println(string(b)) // {"name":"Go"}
	var u User
	json.Unmarshal([]byte(`{"name":"Golang","age":15}`), &u)
	fmt.Printf("%+v\n", u)
}', '', '', '进阶', 63, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (76, 'basics', 'XML 与 YAML', 'encoding/xml 与 JSON 同构（Marshal/Unmarshal + tag）；YAML 用 gopkg.in/yaml.v3——配置文件事实标准', 'encoding/xml 与 JSON 同构（Marshal/Unmarshal + tag）；YAML 用 gopkg.in/yaml.v3——配置文件事实标准。

XML 的命名空间和嵌套比 JSON 繁琐（标签语法不同）；YAML 注意缩进敏感和锚点（&/* 复用）。', '', '', '进阶', 64, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (77, 'basics', '序列化方案对比', 'JSON（可读性好/通用/慢且大）、Protobuf（二进制/快且小/需 schema）、gob（Go 专用/高效/跨语言不行）、MessagePack（二进制 JSON）', 'JSON（可读性好/通用/慢且大）、Protobuf（二进制/快且小/需 schema）、gob（Go 专用/高效/跨语言不行）、MessagePack（二进制 JSON）。

选型：对外 API 用 JSON，服务间高性能用 Protobuf，Go 内部缓存用 gob——本系统 API 全 JSON，WS 代理透传二进制。', '', '', '进阶', 65, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (78, 'basics', '正则 regexp', 'regexp.MustCompile（编译一次复用）vs Compile（返回 error）；FindString/FindAllString/ReplaceAllString', 'regexp.MustCompile（编译一次复用）vs Compile（返回 error）；FindString/FindAllString/ReplaceAllString。

命名分组 (?P<name>...) + SubexpNames 提取；正则别写太复杂（难维护），复杂解析用状态机。', '', '', '进阶', 66, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (79, 'basics', '随机数 math/rand 与 crypto/rand', 'math/rand 伪随机（快，可种子复现）——游戏/抽样/抖动；crypto/rand 密码学安全（慢，不可预测）——密钥/token/验证码必须用它', 'math/rand 伪随机（快，可种子复现）——游戏/抽样/抖动；crypto/rand 密码学安全（慢，不可预测）——密钥/token/验证码必须用它。

math/rand 全局源并发安全但竞争；Go 1.20+ 推荐 rand.New(rand.NewSource(seed)) 实例化。', '', '', '进阶', 67, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (80, 'basics', '加密基础 hash/aes/hmac', 'hash：SHA-256（完整性校验）、bcrypt（密码哈希，带盐慢速防彩虹表——本项目密码就用它）；AES-GCM（对称加密，带认证）', 'hash：SHA-256（完整性校验）、bcrypt（密码哈希，带盐慢速防彩虹表——本项目密码就用它）；AES-GCM（对称加密，带认证）。

HMAC（带密钥的哈希）做消息认证（Webhook 签名）；别自己造加密算法，用标准库。', '', '', '进阶', 68, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (81, 'basics', '时间进阶', '时区：time.LoadLocation("Asia/Shanghai") + t.In(loc)——服务器 UTC、展示本地化的标准做法', '时区：time.LoadLocation("Asia/Shanghai") + t.In(loc)——服务器 UTC、展示本地化的标准做法。

Timer（一次性，可 Reset/Stop）vs Ticker（周期性）；时间比较用 Before/After/Equal（别用 ==，含单调时钟）。', '', '', '进阶', 69, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (82, 'basics', '命令行 flag 包', 'flag 标准库：flag.String/Int/Bool 定义参数，flag.Parse() 解析，flag.Args() 拿位置参数', 'flag 标准库：flag.String/Int/Bool 定义参数，flag.Parse() 解析，flag.Args() 拿位置参数。

子命令场景（git 风格）用 Cobra；简单工具 flag 就够——本项目 kimi-relay 的环境变量也是配置的一种（十二要素推荐 env 优于 flag）。', '', '', '进阶', 70, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (83, 'basics', '环境变量与配置', 'os.Getenv/LookupEnv（带存在判断）；十二要素应用：配置全走环境变量（12-factor）', 'os.Getenv/LookupEnv（带存在判断）；十二要素应用：配置全走环境变量（12-factor）。

分层策略：默认值（代码）< 配置文件 < 环境变量 < 命令行——Viper 把这套自动化；敏感配置（密钥）绝不进代码库。', '', '', '进阶', 71, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (84, 'basics', 'unsafe 包入门', 'unsafe 突破类型系统：unsafe.Pointer 任意指针互转、unsafe.Sizeof/Offsetof（内存布局）、unsafe.Slice（数组切片互转）', 'unsafe 突破类型系统：unsafe.Pointer 任意指针互转、unsafe.Sizeof/Offsetof（内存布局）、unsafe.Slice（数组切片互转）。

用途：性能优化（零拷贝）/系统编程/与 C 交互——风险自担（破坏内存安全）；非必要不用，用就要写注释说明不变式。', '', '', '进阶', 72, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (85, 'basics', 'defer 进阶与陷阱', 'defer 的三个陷阱：参数立即求值（defer fmt.Println(x) 的 x 是声明时的值）、循环中 defer 资源累积到函数结束才释放（大循环里要在内层函数中 defer）、defer 与返回值（defer 可以修改命名返回值）', 'defer 的三个陷阱：参数立即求值（defer fmt.Println(x) 的 x 是声明时的值）、循环中 defer 资源累积到函数结束才释放（大循环里要在内层函数中 defer）、defer 与返回值（defer 可以修改命名返回值）。

经典面试题：命名返回值 + defer 修改——理解 defer 是理解 Go 执行顺序的关键一环。",
			Code:    "package main

import "fmt"

func f() (r int) {
	defer func() {
		r++ // defer 修改命名返回值
	}()
	return 10 // 实际返回 11
}

func main() {
	fmt.Println(f()) // 11
}', '', '', '进阶', 23, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (86, 'basics', '字符串处理 strings 包', 'strings 包高频函数：Contains/HasPrefix/HasSuffix（判断）、Split/Join（切拼）、Replace/ReplaceAll（替换）、TrimSpace/Trim（去空白）、ToUpper/ToLower（大小写）、Fields（按空白切分）、Repeat（重复）', 'strings 包高频函数：Contains/HasPrefix/HasSuffix（判断）、Split/Join（切拼）、Replace/ReplaceAll（替换）、TrimSpace/Trim（去空白）、ToUpper/ToLower（大小写）、Fields（按空白切分）、Repeat（重复）。

Builder 高效拼接：strings.Builder 写字符串零分配（循环拼接别用 +=）；Reader 把字符串当 io.Reader 用。",
			Code:    "package main

import (
	"fmt"
	"strings"
)

func main() {
	var b strings.Builder
	for _, w := range []string{"Go", "is", "fast"} {
		b.WriteString(w)
		b.WriteByte('' '')
	}
	fmt.Println(strings.TrimSpace(b.String()))
	fmt.Println(strings.Join([]string{"a", "b", "c"}, "-"))
}', '', '', '进阶', 24, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (87, 'basics', '错误处理进阶 errors 包', 'errors 三件套：New（创建）、Is（判断错误链中是否有某错误）、As（从错误链中提取特定类型）', 'errors 三件套：New（创建）、Is（判断错误链中是否有某错误）、As（从错误链中提取特定类型）。

%w 包裹错误形成链：fmt.Errorf("打开文件失败: %w", err)——调用方可以 errors.Is(err, fs.ErrNotExist) 穿透判断。

自定义错误类型实现 Error() string；Sentinel Error（包级预定义错误如 io.EOF）用于精确比较。', '', '', '进阶', 25, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (88, 'basics', '泛型 generics', 'Go 1.18 引入泛型：类型参数 [T any] 写在函数/类型名后——一份代码服务多种类型且保持类型安全', 'Go 1.18 引入泛型：类型参数 [T any] 写在函数/类型名后——一份代码服务多种类型且保持类型安全。

约束（constraint）限定类型集：comparable（可比较）、~int | ~string（近似元素）；标准库 golang.org/x/exp/constraints 有常用约束。

适用：容器/工具函数（Map/Filter/Reduce）；业务代码别滥用——接口往往已够用。",
			Code:    "package main

import "fmt"

// Map 对切片每个元素应用 f
func Map[T any, R any](s []T, f func(T) R) []R {
	r := make([]R, len(s))
	for i, v := range s {
		r[i] = f(v)
	}
	return r
}

func main() {
	nums := []int{1, 2, 3}
	doubled := Map(nums, func(x int) int { return x * 2 })
	strs := Map(nums, func(x int) string { return fmt.Sprint(x * x) })
	fmt.Println(doubled, strs)
}', '', '', '进阶', 26, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (89, 'basics', 'go.mod 与依赖管理深入', 'go.mod 语义化版本：v1.2.3（主版本.次版本.修订号）；主版本 v2+ 要改模块路径（/v2 后缀）', 'go.mod 语义化版本：v1.2.3（主版本.次版本.修订号）；主版本 v2+ 要改模块路径（/v2 后缀）。

replace 指令：本地调试依赖（replace github.com/x/y => ../y 指向本地路径）；exclude 排除问题版本；retract 撤回已发布版本。

go mod vendor 把依赖拷进项目（离线/审计场景）；GOFLAGS=-mod=mod 与 GOPROXY 配国内代理（goproxy.cn）。', '', '', '进阶', 27, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (90, 'basics', '单元测试 testing 包', '测试文件 xxx_test.go + TestXxx(t *testing.T)：t.Error/Errorf（记错继续）、t.Fatal/Fatalf（记错并停）', '测试文件 xxx_test.go + TestXxx(t *testing.T)：t.Error/Errorf（记错继续）、t.Fatal/Fatalf（记错并停）。

表驱动测试（Go 特色）：cases := []struct{in, want}{...} + for 循环跑——一个测试函数覆盖所有边界。

t.Run 子测试（可单独运行/并行）；测试覆盖率 go test -cover；基准测试 BenchmarkXxx(b *testing.B) 跑性能。",
			Code:    "package main

import "testing"

func Add(a, b int) int { return a + b }

func TestAdd(t *testing.T) {
	cases := []struct{ a, b, want int }{
		{1, 2, 3},
		{0, 0, 0},
		{-1, 1, 0},
	}
	for _, c := range cases {
		if got := Add(c.a, c.b); got != c.want {
			t.Errorf("Add(%d,%d)=%d, want %d", c.a, c.b, got, c.want)
		}
	}
}', '', '', '进阶', 28, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (91, 'basics', 'goroutine 泄漏排查', 'goroutine 泄漏 = 协程永远阻塞（channel 无人收发、锁死、死循环）——内存和调度资源被慢慢吃光', 'goroutine 泄漏 = 协程永远阻塞（channel 无人收发、锁死、死循环）——内存和调度资源被慢慢吃光。

排查：runtime.NumGoroutine() 看数量趋势；pprof 的 goroutine profile 看每个协程卡在哪（goroutine 堆栈）。

预防：channel 一定有关闭方、select 加超时/ctx.Done()、协程入口 recover——本项目后端长跑服务，泄漏排查是必修课。', '', '', '进阶', 29, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (92, 'basics', 'sync 包全家桶', 'sync 五件套：Mutex（互斥锁）、RWMutex（读写锁，读多写少用）、WaitGroup（等待组）、Once（只执行一次，单例初始化）、Pool（对象池，减少分配）', 'sync 五件套：Mutex（互斥锁）、RWMutex（读写锁，读多写少用）、WaitGroup（等待组）、Once（只执行一次，单例初始化）、Pool（对象池，减少分配）。

atomic 包做无锁原子操作（AddInt64/CompareAndSwap）——计数器场景比 Mutex 快一个量级。

原则：锁的粒度越小越好；能 atomic 不 Mutex，能 channel 不共享内存。",
			Code:    "package main

import (
	"fmt"
	"sync"
	"sync/atomic"
)

func main() {
	var counter int64
	var wg sync.WaitGroup
	for i := 0; i < 100; i++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			atomic.AddInt64(&counter, 1)
		}()
	}
	wg.Wait()
	fmt.Println(counter) // 100（无锁也安全）
}', '', '', '进阶', 30, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (93, 'basics', 'io 与 io.Reader/Writer', 'io.Reader（Read(p []byte) (n, err)）和 io.Writer（Write）是 Go 生态的任督二脉：文件/网络/缓冲/压缩全部实现这两个接口', 'io.Reader（Read(p []byte) (n, err)）和 io.Writer（Write）是 Go 生态的任督二脉：文件/网络/缓冲/压缩全部实现这两个接口。

组合威力：io.Copy(dst, src) 打通任意两端；io.LimitReader 限流；bufio 带缓冲提速；io.Pipe 连接读写两端（流式处理）。

「面向接口的组合」是 Go 最美的设计——学会用 Reader/Writer 思考，文件/网络/内存 interchangeably。",
			Code:    "package main

import (
	"fmt"
	"io"
	"strings"
)

func main() {
	r := strings.NewReader("hello io")
	b, _ := io.ReadAll(r)
	fmt.Println(string(b))
	var sb strings.Builder
	io.Copy(&sb, strings.NewReader("copy 测试"))
	fmt.Println(sb.String())
}', '', '', '进阶', 31, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (94, 'basics', 'time 包与时间处理', 'time.Time 是时间点（不可变），time.Duration 是时长（纳秒整数）；time.Now()、t.Add(d)、t.Sub(u)（Duration）', 'time.Time 是时间点（不可变），time.Duration 是时长（纳秒整数）；time.Now()、t.Add(d)、t.Sub(u)（Duration）。

格式化用参考时间「Mon Jan 2 15:04:05 MST 2006」（魔术数字 1,2,3,4,5,6,7）——time.Format("2006-01-02 15:04:05")。

time.Parse 解析；time.Ticker 定时器（比 time.Sleep 循环好）；定时任务用 time.Ticker + select。",
			Code:    "package main

import (
	"fmt"
	"time"
)

func main() {
	now := time.Now()
	fmt.Println(now.Format("2006-01-02 15:04:05"))
	t, _ := time.Parse("2006-01-02", "2026-11-27")
	fmt.Println("距今天数:", int(time.Since(t).Hours()/24))
	d := 250 * time.Millisecond
	fmt.Println("等待", d)
	time.Sleep(d)
}', '', '', '进阶', 32, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (95, 'framework', 'Gin 中间件实战', '中间件是洋葱模型：c.Next() 前是请求路径，后是响应路径——鉴权/日志/限流/跨域都是中间件', '中间件是洋葱模型：c.Next() 前是请求路径，后是响应路径——鉴权/日志/限流/跨域都是中间件。

自定义：func Logger() gin.HandlerFunc { return func(c *gin.Context) { start := time.Now(); c.Next(); log(c.Request.URL, time.Since(start)) } }。

全局用 r.Use()，分组用 group.Use()——本项目后端的 JWT 鉴权和权限校验就是两个中间件。', '', '', '框架', 11, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (96, 'framework', 'GORM 关联查询', 'GORM 关联：HasOne（一对一）/HasMany（一对多）/Many2Many（多对多，自动建中间表）', 'GORM 关联：HasOne（一对一）/HasMany（一对多）/Many2Many（多对多，自动建中间表）。

查询时 Preload 预加载（db.Preload("Orders").Find(&users)）避免 N+1；关联删除 Select(clause.Associations)。

本项目用户-角色就是 Many2Many（user_roles 中间表），菜单-角色同理——RBAC 的经典数据结构。', '', '', '框架', 12, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (97, 'framework', 'Viper 配置管理', 'Viper 统一管配置：支持 YAML/JSON/环境变量/远程配置，优先级「显式 Set > 环境变量 > 配置文件 > 默认值」', 'Viper 统一管配置：支持 YAML/JSON/环境变量/远程配置，优先级「显式 Set > 环境变量 > 配置文件 > 默认值」。

用法：viper.SetConfigFile("config.yaml") + viper.ReadInConfig() + viper.GetString("server.port")；viper.AutomaticEnv() 让环境变量覆盖配置。

配置热更新：viper.WatchConfig() + OnConfigChange——改配置不用重启服务。', '', '', '框架', 13, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (98, 'framework', 'Zap 日志', 'Zap 是 Uber 的高性能结构化日志：字段式日志 log.Info("用户登录", zap.String("user", name), zap.Int("age", 18))——比 printf 快且可检索', 'Zap 是 Uber 的高性能结构化日志：字段式日志 log.Info("用户登录", zap.String("user", name), zap.Int("age", 18))——比 printf 快且可检索。

两种模式：Production（JSON 输出，给日志系统）/Development（彩色控制台）；Sugar 语法糖（Infof）方便但不推荐生产用。

配 lumberjack 做日志轮转。', '', '', '框架', 14, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (99, 'framework', 'database/sql 与 sqlx', 'database/sql 是标准库数据库抽象：db.Query/QueryRow/Exec + Prepare 防注入——手动管理连接池（SetMaxOpenConns/SetMaxIdleConns/SetConnMaxLifetime）', 'database/sql 是标准库数据库抽象：db.Query/QueryRow/Exec + Prepare 防注入——手动管理连接池（SetMaxOpenConns/SetMaxIdleConns/SetConnMaxLifetime）。

sqlx 是它的增强：Get/Select 直接把行映射到结构体（不用手写 Scan）——比 GORM 轻，比裸 sql 爽，性能敏感项目常用。

GORM 底层也是 database/sql——理解连接池配置对任何方案都适用。', '', '', '框架', 15, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (100, 'framework', 'Casbin 权限框架', 'Casbin 是策略驱动的权限框架：模型（model.conf 定义请求/策略/匹配规则）+ 策略（CSV/数据库里的权限规则）', 'Casbin 是策略驱动的权限框架：模型（model.conf 定义请求/策略/匹配规则）+ 策略（CSV/数据库里的权限规则）。

RBAC 模型：g = _, _（角色继承）；enforcer.Enforce("alice", "data1", "read") 判定——本项目用 Casbin 做按钮级权限（perm 标识匹配）。

策略存数据库（gorm-adapter），后台改权限即时生效不用发版。', '', '', '框架', 16, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (101, 'framework', 'Gin 参数绑定进阶', '绑定标签：binding:"required"（必填）、binding:"min=1,max=100"（范围）、binding:"email"（格式）、binding:"oneof=a b"（枚举）', '绑定标签：binding:"required"（必填）、binding:"min=1,max=100"（范围）、binding:"email"（格式）、binding:"oneof=a b"（枚举）。

四种绑定：ShouldBindJSON（body）、ShouldBindQuery（URL 参数）、ShouldBindUri（路径参数）、ShouldBindHeader。

自定义校验：validator.New() 注册自定义规则——本项目登录/注册的参数校验就是 binding 标签。', '', '', '进阶', 17, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (102, 'framework', 'Gin 路由组与中间件链', '路由组 r.Group("/api", 中间件...) 统一前缀和中间件；组可嵌套（/api/v1）', '路由组 r.Group("/api", 中间件...) 统一前缀和中间件；组可嵌套（/api/v1）。

中间件执行顺序：全局 Use → 组 Use → 路由级——洋葱模型层层包裹，c.Next() 是分界线。

本项目路由设计：公开组（登录）+ authed 组（JWT 中间件）+ 权限中间件按路由挂载——清晰的权限分层。', '', '', '进阶', 18, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (103, 'framework', 'GORM 事务', '事务三种写法：db.Transaction(func(tx *gorm.DB) error {...})（自动提交/回滚，推荐）；手动 Begin/Commit/Rollback', '事务三种写法：db.Transaction(func(tx *gorm.DB) error {...})（自动提交/回滚，推荐）；手动 Begin/Commit/Rollback。

事务内用 tx 而非 db（否则不在事务里！）；嵌套事务用 SavePoint。

本项目复习进度更新（先查后改）就该包事务——并发下防止丢失更新。",
			Code:    "package main

import "gorm.io/gorm"

func transfer(db *gorm.DB) error {
	return db.Transaction(func(tx *gorm.DB) error {
		if err := tx.Model(&Account{}).Where("id = 1").Update("balance", gorm.Expr("balance - ?", 100)).Error; err != nil {
			return err // 返回 error 自动回滚
		}
		return tx.Model(&Account{}).Where("id = 2").Update("balance", gorm.Expr("balance + ?", 100)).Error
	})
}', '', '', '进阶', 19, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (104, 'framework', 'GORM 钩子 Hooks', '钩子在 CRUD 前后自动执行：BeforeCreate/AfterCreate/BeforeUpdate/BeforeDelete 等——自动时间戳、数据校验、审计日志', '钩子在 CRUD 前后自动执行：BeforeCreate/AfterCreate/BeforeUpdate/BeforeDelete 等——自动时间戳、数据校验、审计日志。

实现：在模型上定义方法 func (u *User) BeforeCreate(tx *gorm.DB) error { u.CreatedAt = time.Now(); return nil }。

本项目 User 的密码哈希就可以在 BeforeCreate 里自动完成——业务代码不再关心。', '', '', '进阶', 20, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (105, 'framework', 'go-redis 客户端', 'go-redis/v9 是 Redis 官方 Go 客户端：NewClient(&Options{Addr}) → Get/Set/HSet/LPush 等命令一一对应', 'go-redis/v9 是 Redis 官方 Go 客户端：NewClient(&Options{Addr}) → Get/Set/HSet/LPush 等命令一一对应。

Pipeline 批量（一次往返多命令）；Pub/Sub 发布订阅；分布式锁（SetNX + 过期 + Lua 脚本释放）。

本项目 CF 版没用 Redis（D1 直存），Go 版加缓存时 go-redis 是标准选择——Session/热点数据/限流都靠它。', '', '', '进阶', 21, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (106, 'framework', 'JWT 认证实现', 'JWT 三段的 Go 实现：github.com/golang-jwt/jwt/v5——Sign（签发：claims 放用户 ID + 过期时间，HS256 签名）、Parse（验证：签名+过期检查）', 'JWT 三段的 Go 实现：github.com/golang-jwt/jwt/v5——Sign（签发：claims 放用户 ID + 过期时间，HS256 签名）、Parse（验证：签名+过期检查）。

双令牌模式：access token（2 小时）+ refresh token（7 天，刷新接口换新的 access）——安全与体验的平衡。

本项目中间件：Authorization: Bearer <token> → jwt.Parse 验签 → userID 注入 gin.Context。', '', '', '进阶', 22, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (107, 'framework', '优雅停机', '优雅停机流程：signal.NotifyContext 监听 SIGTERM → http.Server.Shutdown(ctx) 停止接新请求并等待在途完成 → 关闭数据库连接 → 退出', '优雅停机流程：signal.NotifyContext 监听 SIGTERM → http.Server.Shutdown(ctx) 停止接新请求并等待在途完成 → 关闭数据库连接 → 退出。

K8s 滚动更新发 SIGTERM——不处理就会丢在途请求；Shutdown 的超时（30s）兜底。

本项目 server 加上优雅停机，重启/发布就不丢请求了。",
			Code:    "package main

import (
	"context"
	"net/http"
	"os/signal"
	"syscall"
	"time"
)

func main() {
	ctx, stop := signal.NotifyContext(context.Background(), syscall.SIGTERM, syscall.SIGINT)
	defer stop()
	srv := &http.Server{Addr: ":8080", Handler: nil}
	go srv.ListenAndServe()
	<-ctx.Done() // 收到退出信号
	shutdownCtx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancel()
	srv.Shutdown(shutdownCtx)
}', '', '', '进阶', 23, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (108, 'framework', '依赖注入 wire/fx', '依赖注入（DI）管理组件依赖：wire（Google，编译期代码生成，零反射零运行时成本）/fx（Uber，运行时反射，功能全）', '依赖注入（DI）管理组件依赖：wire（Google，编译期代码生成，零反射零运行时成本）/fx（Uber，运行时反射，功能全）。

wire 流程：定义 Provider（构造函数）→ wire.Build 声明依赖图 → 生成初始化代码——编译期发现依赖缺失。

小项目手动注入就够（本项目就是）；大项目（几十服务）DI 框架理清依赖图——别过早引入。', '', '', '进阶', 24, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (109, 'framework', 'Swagger 文档 swaggo', 'swaggo/swag 从注释生成 Swagger 文档：@Summary/@Param/@Success/@Router 注解 → swag init 生成 docs → gin-swagger 挂载 /swagger/index.html', 'swaggo/swag 从注释生成 Swagger 文档：@Summary/@Param/@Success/@Router 注解 → swag init 生成 docs → gin-swagger 挂载 /swagger/index.html。

API 文档与代码同源（改接口改注释，文档自动更新）——团队协作的必备；本项目若开放 API 给第三方，Swagger 就是门面。', '', '', '进阶', 25, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (110, 'framework', 'go-redis 缓存模式', '缓存三模式：Cache-Aside（读：先缓存 miss 查库回写；写：先更库再删缓存——最常用）、Write-Through（写同时更新缓存）、Write-Behind（异步刷库）', '缓存三模式：Cache-Aside（读：先缓存 miss 查库回写；写：先更库再删缓存——最常用）、Write-Through（写同时更新缓存）、Write-Behind（异步刷库）。

坑：缓存穿透（查不存在的数据，布隆过滤器防）、缓存击穿（热点 key 失效，互斥锁/逻辑过期）、缓存雪崩（大量同时过期，加随机 TTL）。

本项目的热点数据（自定义科目列表）适合 Cache-Aside + 5 分钟 TTL。', '', '', '进阶', 26, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (111, 'framework', 'Gin 自定义中间件实战', '写一个请求 ID + 耗时统计中间件：进请求生成 UUID 注入 context，c.Next() 后算耗时写响应头', '写一个请求 ID + 耗时统计中间件：进请求生成 UUID 注入 context，c.Next() 后算耗时写响应头。

要点：中间件工厂（返回 gin.HandlerFunc）+ c.Set/Get 传值 + X-Request-ID 响应头——本项目可加它做全链路日志。', '', '', '进阶', 27, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (112, 'framework', 'Gin 统一错误处理', '统一响应格式 {code,msg,data}：业务错误自定义 AppError{Code,Msg}，中间件 recover + 统一转换', '统一响应格式 {code,msg,data}：业务错误自定义 AppError{Code,Msg}，中间件 recover + 统一转换。

handler 只返回 error，中间件集中处理（业务码/HTTP 码映射）——本项目 response.go 的 Ok/Fail 就是简化版。', '', '', '进阶', 28, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (113, 'framework', 'Gin 文件上传下载', '上传：c.FormFile("file") 拿 multipart 文件，SaveUploadedFile 落盘；限制大小（MaxMultipartMemory）和类型白名单', '上传：c.FormFile("file") 拿 multipart 文件，SaveUploadedFile 落盘；限制大小（MaxMultipartMemory）和类型白名单。

下载：c.FileAttachment（带文件名下载）/c.Data（字节流+Content-Type）；大文件用 c.Stream 流式。', '', '', '进阶', 29, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (114, 'framework', 'Gin WebSocket', 'Gin 集成 gorilla/websocket：Upgrade 升级连接，然后 ReadMessage/WriteMessage 循环', 'Gin 集成 gorilla/websocket：Upgrade 升级连接，然后 ReadMessage/WriteMessage 循环。

注意：升级后脱离 Gin 上下文（超时/中间件不再生效）；心跳保活 + 断开清理是长连接必修课——本项目 WS 代理就是实战。', '', '', '进阶', 30, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (115, 'framework', 'Gin 静态文件与模板', '静态托管：r.Static/StaticFS/StaticFile；前端构建产物直接嵌进二进制（embed.FS，Go 1.16+）——单二进制部署全栈应用', '静态托管：r.Static/StaticFS/StaticFile；前端构建产物直接嵌进二进制（embed.FS，Go 1.16+）——单二进制部署全栈应用。

模板：r.LoadHTMLGlob + c.HTML（服务端渲染场景）——API 项目主要用 Static+embed。', '', '', '进阶', 31, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (116, 'framework', 'Gin 性能优化', '优化点：换 JSON 库（sonic/jsoniter 快 2-5 倍）、关掉 Logger（生产写文件）、路由静态化（参数路由比通配快）、预压缩（gzip/brotli 静态文件）', '优化点：换 JSON 库（sonic/jsoniter 快 2-5 倍）、关掉 Logger（生产写文件）、路由静态化（参数路由比通配快）、预压缩（gzip/brotli 静态文件）。

Gin 本身很快（radix 树路由）——瓶颈通常在业务（DB/序列化），先 pprof 再优化。', '', '', '进阶', 32, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (117, 'framework', 'GORM 连接池配置', '连接池：SetMaxOpenConns（最大连接，按 DB max_connections 调）、SetMaxIdleConns（空闲保持）、SetConnMaxLifetime（连接寿命，防 LB 断连）', '连接池：SetMaxOpenConns（最大连接，按 DB max_connections 调）、SetMaxIdleConns（空闲保持）、SetConnMaxLifetime（连接寿命，防 LB 断连）。

经验值：MaxOpen = CPU×2+磁盘数（PG 建议值），Idle 是 Open 的一半——本项目默认池偏小，高并发前要调。', '', '', '进阶', 33, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (118, 'framework', 'GORM 索引与标签进阶', '索引标签：gorm:"index"（普通）、uniqueIndex（唯一）、index:idx_name,composite（复合索引，同名片段组合）、index:...,sort:desc（降序）', '索引标签：gorm:"index"（普通）、uniqueIndex（唯一）、index:idx_name,composite（复合索引，同名片段组合）、index:...,sort:desc（降序）。

高级：gorm:"-"（忽略字段）、gorm:"<-:create"（只写不更新）、serializer:json（字段序列化成 JSON 存）。', '', '', '进阶', 34, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (119, 'framework', 'GORM 软删除', 'gorm.DeletedAt 字段（gorm:"index"）：Delete 变软删（置时间戳），查询自动过滤；Unscoped() 查含已删、Unscoped().Delete 真删', 'gorm.DeletedAt 字段（gorm:"index"）：Delete 变软删（置时间戳），查询自动过滤；Unscoped() 查含已删、Unscoped().Delete 真删。

业务取舍：软删保数据（可恢复/审计）但占空间、唯一索引冲突（删了还占着唯一值）——本项目用户表适合软删。', '', '', '进阶', 35, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (120, 'framework', 'GORM Scopes 作用域', 'Scope 是可复用查询片段：func Paginate(page, size int) func(*gorm.DB) *gorm.DB——db.Scopes(Paginate(1,10), ActiveUser).Find(&users)', 'Scope 是可复用查询片段：func Paginate(page, size int) func(*gorm.DB) *gorm.DB——db.Scopes(Paginate(1,10), ActiveUser).Find(&users)。

把「通用查询条件」抽成函数组合——本项目多模块的分页/软删除/租户过滤都能用 Scope 统一。', '', '', '进阶', 36, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (121, 'framework', 'GORM 多数据库与读写分离', '多数据源：开两个 *gorm.DB 按业务路由；读写分离：dbresolver 插件自动主写从读', '多数据源：开两个 *gorm.DB 按业务路由；读写分离：dbresolver 插件自动主写从读。

本项目单库够用——但知道扩展路径：数据量上来先读写分离（报表走从库），再考虑分库。', '', '', '进阶', 37, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (122, 'framework', 'GORM 原生 SQL 与 Scan', '复杂查询回原生：db.Raw("SELECT ...", args).Scan(&results)——Scan 到任意结构体（字段名匹配）', '复杂查询回原生：db.Raw("SELECT ...", args).Scan(&results)——Scan 到任意结构体（字段名匹配）。

何时用：多表聚合/窗口函数/数据库特定语法——GORM 建模不了的不必硬憋，原生 SQL 更直白。', '', '', '进阶', 38, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (123, 'framework', '数据库迁移版本管理', 'golang-migrate/migrate：SQL 文件版本化（0001_init.up.sql / down.sql），migrate up/down 命令执行——比 AutoMigrate 可控（生产别依赖 AutoMigrate）', 'golang-migrate/migrate：SQL 文件版本化（0001_init.up.sql / down.sql），migrate up/down 命令执行——比 AutoMigrate 可控（生产别依赖 AutoMigrate）。

原则：迁移只增不改、可回滚、大表变更在线做——AutoMigrate 适合开发，migrate 适合生产。', '', '', '进阶', 39, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (124, 'framework', 'Redis 缓存实战', 'go-redis 缓存三件套：Get（miss 回源）、Set（带 TTL）、Del（更新后失效）', 'go-redis 缓存三件套：Get（miss 回源）、Set（带 TTL）、Del（更新后失效）。

序列化：JSON 存结构体；空值缓存（防穿透，短 TTL）；逻辑过期（热点 key 不物理过期，后台异步刷新）——本项目科目列表缓存的最佳实践。', '', '', '进阶', 40, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (125, 'framework', 'Redis 分布式锁', 'SET key val NX EX 30（不存在才设+过期）——加锁；Lua 脚本「比对 value 再删」——安全解锁（防误删别人的锁）', 'SET key val NX EX 30（不存在才设+过期）——加锁；Lua 脚本「比对 value 再删」——安全解锁（防误删别人的锁）。

看门狗续期（业务没完锁要过期了自动续）——Redisson 的思路；Go 用 go-redis 的 SetNX + 定时续期 goroutine。', '', '', '进阶', 41, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (126, 'framework', 'JWT 刷新令牌实现', '双令牌：access（短 2h）+ refresh（长 7d，存 DB/Redis 可撤销）', '双令牌：access（短 2h）+ refresh（长 7d，存 DB/Redis 可撤销）。

刷新流程：access 过期 → 前端拿 refresh 调 /auth/refresh → 验证通过发新 access（refresh 轮换则旧 refresh 作废）——安全与体验兼得。', '', '', '进阶', 42, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (127, 'framework', 'OAuth2 第三方登录', 'OAuth2 授权码流程：跳第三方授权页 → 回调拿 code → code 换 access_token → 拉用户信息 → 建本地账号/绑定', 'OAuth2 授权码流程：跳第三方授权页 → 回调拿 code → code 换 access_token → 拉用户信息 → 建本地账号/绑定。

golang.org/x/oauth2 封装流程；state 参数防 CSRF——微信/GitHub/Google 登录都是这套。', '', '', '进阶', 43, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (128, 'framework', 'Casbin RBAC 进阶', 'Casbin 进阶：域（domain，多租户隔离）、角色继承（g = _, _ 用户-角色-权限三级）、ABAC（按属性条件，如「只能改自己的」）', 'Casbin 进阶：域（domain，多租户隔离）、角色继承（g = _, _ 用户-角色-权限三级）、ABAC（按属性条件，如「只能改自己的」）。

本项目 Casbin 做按钮权限——扩展路径：数据级权限（行级）靠 ABAC 或 PG 的 RLS（见 PG 科目）。', '', '', '进阶', 44, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (129, 'framework', 'Zap 日志切割', 'lumberjack 切割：MaxSize（单文件 MB）/MaxBackups（保留份数）/MaxAge（天数）/Compress（压缩归档）', 'lumberjack 切割：MaxSize（单文件 MB）/MaxBackups（保留份数）/MaxAge（天数）/Compress（压缩归档）。

zapcore.AddSync(lumberjack) 接管输出；级别动态调整（AtomicLevel 运行时改日志级别不用重启）——生产排障神器。', '', '', '进阶', 45, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (130, 'framework', 'Viper 多环境与热更新', '多环境：config.dev.yaml/config.prod.yaml + 环境变量切换；viper.WatchConfig 热更新（改文件自动 reload）', '多环境：config.dev.yaml/config.prod.yaml + 环境变量切换；viper.WatchConfig 热更新（改文件自动 reload）。

注意：热更新只适合「读时取值」的配置（func 里每次 Get），启动时读一次缓存的不会生效——本项目配置在启动时固化，改配置需重启。', '', '', '进阶', 46, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (131, 'framework', 'Cobra CLI 框架', 'Cobra 写专业 CLI：命令树（root/cmd/subcmd）+  flag 绑定 + 自动生成帮助/补全——kubectl/hugo/docker 都是它', 'Cobra 写专业 CLI：命令树（root/cmd/subcmd）+  flag 绑定 + 自动生成帮助/补全——kubectl/hugo/docker 都是它。

结构：cmd/ 目录每命令一文件 + Execute() 入口——写运维工具的标配，本项目 kimi-relay 加个 CLI 就能用 Cobra。', '', '', '进阶', 47, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (132, 'framework', 'pprof 性能分析', 'net/http/pprof 一行挂载：import _ "net/http/pprof" → /debug/pprof/ 看 goroutine/heap/cpu/profile', 'net/http/pprof 一行挂载：import _ "net/http/pprof" → /debug/pprof/ 看 goroutine/heap/cpu/profile。

实战：go tool pprof http://localhost:8888/debug/pprof/profile?seconds=30 采 CPU 30 秒 → top/火焰图找热点——本项目上线前该压测一次。', '', '', '进阶', 48, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (133, 'framework', 'expvar 与 metrics', 'expvar 标准库暴露指标（/debug/vars）：自定义计数器（请求数/错误数）零依赖', 'expvar 标准库暴露指标（/debug/vars）：自定义计数器（请求数/错误数）零依赖。

生产用 Prometheus client_golang（/metrics + Grafana 看板）——RED 指标（Rate/Errors/Duration）先安排上。', '', '', '进阶', 49, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (134, 'framework', '健康检查与就绪探针', '健康端点设计：/healthz（进程活着，K8s liveness）/readyz（依赖就绪：DB/Redis 连通，readiness）', '健康端点设计：/healthz（进程活着，K8s liveness）/readyz（依赖就绪：DB/Redis 连通，readiness）。

检查要轻（SELECT 1）+ 超时（2s）——本项目 server 可加 /healthz，docker-compose 的健康检查就能从「端口通」升级到「真活着」。', '', '', '进阶', 50, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (135, 'framework', '优雅停机进阶：任务队列', '停机不止 HTTP：后台任务（定时器/worker）也要优雅退出——context 取消广播 → worker 处理完手头任务 → 退出', '停机不止 HTTP：后台任务（定时器/worker）也要优雅退出——context 取消广播 → worker 处理完手头任务 → 退出。

任务队列（asynq）持久化任务到 Redis：进程重启任务不丢——比内存 channel 可靠，适合本项目将来的异步任务。', '', '', '进阶', 51, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (136, 'framework', '配置中心', '配置中心（Consul/etcd/Nacos）：配置集中管理 + 推送变更 + 版本历史——多实例部署的必需品', '配置中心（Consul/etcd/Nacos）：配置集中管理 + 推送变更 + 版本历史——多实例部署的必需品。

Viper 支持远程配置源（viper.AddRemoteProvider）——单机项目用文件+env 就够，分布式再上配置中心。', '', '', '进阶', 52, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (137, 'framework', '消息队列 Kafka/NATS', 'Kafka（高吞吐日志流，分区+消费者组）vs NATS（轻量消息，微秒延迟，JetStream 持久化）', 'Kafka（高吞吐日志流，分区+消费者组）vs NATS（轻量消息，微秒延迟，JetStream 持久化）。

场景：Kafka 做数据管道（日志/事件流），NATS 做服务间消息（RPC/事件）——本项目事件驱动扩展（学习行为上报）可以从 NATS 起步。', '', '', '进阶', 53, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (138, 'framework', '任务调度 asynq', 'asynq（Redis 后端任务队列）：任务入队（延时/定时/重试）+ worker 消费——替代手写 goroutine+channel', 'asynq（Redis 后端任务队列）：任务入队（延时/定时/重试）+ worker 消费——替代手写 goroutine+channel。

优势：持久化（重启不丢）、重试（指数退避）、Web UI 监控——比 Kafka 轻，比手写稳，Go 异步任务首选。', '', '', '进阶', 54, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (139, 'framework', '微服务框架 go-zero/go-micro', 'go-zero（API+RPC 一体，代码生成，国内流行）vs go-micro（插件化微服务框架，服务发现/注册内置）', 'go-zero（API+RPC 一体，代码生成，国内流行）vs go-micro（插件化微服务框架，服务发现/注册内置）。

单体 vs 微服务的清醒认知：本项目单体足够——等业务真的需要拆（团队/规模到了）再上框架，别为微而微。', '', '', '进阶', 55, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (140, 'framework', 'gRPC 与 Protobuf', 'gRPC：.proto 定义服务 → protoc 生成各语言代码 → 强类型 RPC（HTTP/2 多路复用）', 'gRPC：.proto 定义服务 → protoc 生成各语言代码 → 强类型 RPC（HTTP/2 多路复用）。

四种模式：一元/服务端流/客户端流/双向流——内部服务通信用它（比 REST+JSON 快 5-10 倍），浏览器端用 grpc-web。', '', '', '进阶', 56, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (141, 'code', '两数之和', '在数组中找两个数使它们的和等于目标值，返回下标。', 'map 存「值→下标」，一遍遍历：对每个 x 查 target-x 是否已在 map 中——O(n) 替代 O(n²) 双重循环。

这是哈希表「以空间换时间」的最经典示范，LeetCode 第一题。",
			Code:    "package main

import "fmt"

// twoSum 返回和为 target 的两个数的下标
func twoSum(nums []int, target int) []int {
	seen := map[int]int{} // 值 → 下标
	for i, x := range nums {
		if j, ok := seen[target-x]; ok {
			return []int{j, i}
		}
		seen[x] = i
	}
	return nil
}

func main() {
	fmt.Println(twoSum([]int{2, 7, 11, 15}, 9)) // [0 1]
}', '', '中等', '算法', 13, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (142, 'code', '反转链表', '反转单链表，输出反转后的链表。', '三指针迭代：prev/cur/next——每步把 cur.Next 指向 prev，三个指针同步前移。

链表题的基操：虚拟头结点统一空表处理；Go 用结构体指针天然适合写链表。",
			Code:    "package main

import "fmt"

type Node struct {
	Val  int
	Next *Node
}

func reverse(head *Node) *Node {
	var prev *Node
	for cur := head; cur != nil; {
		next := cur.Next
		cur.Next = prev
		prev = cur
		cur = next
	}
	return prev
}

func printList(head *Node) {
	for n := head; n != nil; n = n.Next {
		fmt.Print(n.Val, " ")
	}
	fmt.Println()
}

func main() {
	head := &Node{1, &Node{2, &Node{3, nil}}}
	printList(reverse(head)) // 3 2 1
}', '', '中等', '算法', 14, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (143, 'code', '有效的括号', '判断只含六种括号的字符串是否有效匹配。', '栈的经典应用：遇左括号入栈，遇右括号看栈顶是否配对——配错或不平衡都无效。

Go 用切片当栈：append 入栈、len 取栈顶、s = s[:len(s)-1] 出栈。",
			Code:    "package main

import "fmt"

func isValid(s string) bool {
	stack := []rune{}
	pairs := map[rune]rune{'')'': ''('', '']'': ''['', ''}'': ''{''}
	for _, c := range s {
		switch c {
		case ''('', ''['', ''{'':
			stack = append(stack, c)
		default:
			if len(stack) == 0 || stack[len(stack)-1] != pairs[c] {
				return false
			}
			stack = stack[:len(stack)-1]
		}
	}
	return len(stack) == 0
}

func main() {
	fmt.Println(isValid("()[]{}")) // true
	fmt.Println(isValid("(]"))     // false
}', '', '中等', '算法', 15, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (144, 'code', '数组中的第 K 大元素', '找出数组中第 K 大的元素。', '两种解法：排序取倒数第 K（O(nlogn) 最直白）；快速选择（QuickSelect，平均 O(n)——快排的 partition 只递归一半）。

快速选择是「TopK 不需要全排序」的思想示范——大数据量下优势巨大。",
			Code:    "package main

import (
	"fmt"
	"sort"
)

func findKthLargest(nums []int, k int) int {
	sort.Sort(sort.Reverse(sort.IntSlice(nums)))
	return nums[k-1]
}

func main() {
	fmt.Println(findKthLargest([]int{3, 2, 3, 1, 2, 4, 5, 5, 6}, 4)) // 4
}', '', '中等', '算法', 16, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (145, 'code', '单词频率统计', '统计文本中每个单词出现的次数，按频率降序输出。', 'map 计数 + 切片排序的组合：split 分词 → map 累加 → 转 []struct 排序输出。

这是日志分析/文本挖掘的最小原型——map 是 Go 数据统计的灵魂工具。",
			Code:    "package main

import (
	"fmt"
	"sort"
	"strings"
)

type kv struct {
	Word  string
	Count int
}

func main() {
	text := "go is great and go is fast"
	count := map[string]int{}
	for _, w := range strings.Fields(text) {
		count[w]++
	}
	var list []kv
	for w, c := range count {
		list = append(list, kv{w, c})
	}
	sort.Slice(list, func(i, j int) bool { return list[i].Count > list[j].Count })
	for _, item := range list {
		fmt.Println(item.Word, item.Count)
	}
}', '', '困难', '算法', 17, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (146, 'code', '并发抓取网页标题', '并发抓取多个 URL 并输出各自标题，带超时控制。', '综合题：goroutine 并发 + WaitGroup 等待 + http.Client{Timeout} 超时 + channel 收集结果。

Go 并发的实战四件套全用上——也是爬虫的最小骨架。",
			Code:    "package main

import (
	"fmt"
	"io"
	"net/http"
	"regexp"
	"sync"
	"time"
)

func fetchTitle(url string, wg *sync.WaitGroup, results chan<- string) {
	defer wg.Done()
	client := &http.Client{Timeout: 5 * time.Second}
	resp, err := client.Get(url)
	if err != nil {
		results <- url + " 抓取失败"
		return
	}
	defer resp.Body.Close()
	body, _ := io.ReadAll(resp.Body)
	title := regexp.MustCompile(`<title>(.*?)</title>`).FindSubmatch(body)
	if title != nil {
		results <- url + " → " + string(title[1])
	}
}

func main() {
	urls := []string{"https://example.com", "https://example.org"}
	var wg sync.WaitGroup
	results := make(chan string, len(urls))
	for _, u := range urls {
		wg.Add(1)
		go fetchTitle(u, &wg, results)
	}
	wg.Wait()
	close(results)
	for r := range results {
		fmt.Println(r)
	}
}', '', '困难', '算法', 18, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (147, 'code', '回文串判断', '判断字符串是否是回文（正读反读相同）。', '双指针一头一尾向中间夹逼——O(n) 时间 O(1) 空间。

忽略大小写和非字母数字字符是常见变体（用 unicode.IsLetter/IsDigit 过滤）。",
			Code:    "package main

import "fmt"

func isPalindrome(s string) bool {
	r := []rune(s)
	for i, j := 0, len(r)-1; i < j; i, j = i+1, j-1 {
		if r[i] != r[j] {
			return false
		}
	}
	return true
}

func main() {
	fmt.Println(isPalindrome("上海自来水来自海上")) // true
	fmt.Println(isPalindrome("level"))          // true
	fmt.Println(isPalindrome("hello"))          // false
}', '', '简单', '算法', 19, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (148, 'code', '最大子数组和', '找出具有最大和的连续子数组（Kadane 算法）。', 'Kadane：遍历维护「以当前元素结尾的最大和」cur = max(x, cur+x)，全局最大 ans = max(ans, cur)——O(n) 一次遍历。

动态规划的入门经典：状态定义「以 i 结尾的最大和」——想通这个定义，DP 大门就开了。",
			Code:    "package main

import "fmt"

func maxSubArray(nums []int) int {
	cur, ans := nums[0], nums[0]
	for _, x := range nums[1:] {
		cur = max(x, cur+x)
		ans = max(ans, cur)
	}
	return ans
}

func max(a, b int) int {
	if a > b {
		return a
	}
	return b
}

func main() {
	fmt.Println(maxSubArray([]int{-2, 1, -3, 4, -1, 2, 1, -5, 4})) // 6
}', '', '简单', '算法', 20, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (149, 'code', '合并区间', '合并所有重叠的区间。', '按起点排序后遍历：当前区间与结果集最后一个有重叠（起点 ≤ 上个终点）就合并（终点取大），否则追加——O(nlogn) 主要是排序。

区间题套路：排序 + 一次遍历——会议纪要/日程安排/时区合并都是它。",
			Code:    "package main

import (
	"fmt"
	"sort"
)

func merge(intervals [][]int) [][]int {
	sort.Slice(intervals, func(i, j int) bool { return intervals[i][0] < intervals[j][0] })
	merged := [][]int{intervals[0]}
	for _, cur := range intervals[1:] {
		last := merged[len(merged)-1]
		if cur[0] <= last[1] {
			if cur[1] > last[1] {
				last[1] = cur[1]
			}
		} else {
			merged = append(merged, cur)
		}
	}
	return merged
}

func main() {
	fmt.Println(merge([][]int{{1, 3}, {2, 6}, {8, 10}, {15, 18}})) // [[1 6] [8 10] [15 18]]
}', '', '简单', '算法', 21, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (150, 'code', '爬楼梯', '每次可以爬 1 或 2 级台阶，n 级台阶有多少种爬法（斐波那契）。', 'f(n) = f(n-1) + f(n-2)（最后一步要么 1 级要么 2 级）——斐波那契数列的换皮。

三种实现：递归（指数爆炸，加记忆化）、递推（O(n)）、滚动变量（O(1) 空间）——DP 优化的标准路径。",
			Code:    "package main

import "fmt"

func climbStairs(n int) int {
	if n <= 2 {
		return n
	}
	a, b := 1, 2
	for i := 3; i <= n; i++ {
		a, b = b, a+b
	}
	return b
}

func main() {
	fmt.Println(climbStairs(10)) // 89
}', '', '简单', '算法', 22, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (151, 'code', '反转字符串', '原地反转字符数组。', '双指针交换：左右指针向中间移动逐个交换——O(n/2) 次交换。

Go 的 []rune 处理中文（byte 切片会把多字节字符切碎）——含中文必须转 rune。",
			Code:    "package main

import "fmt"

func reverseString(s []rune) {
	for i, j := 0, len(s)-1; i < j; i, j = i+1, j-1 {
		s[i], s[j] = s[j], s[i]
	}
}

func main() {
	r := []rune("你好，世界")
	reverseString(r)
	fmt.Println(string(r)) // 界世，好你
}', '', '中等', '算法', 23, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (152, 'code', '统计二进制中 1 的个数', '计算整数二进制表示中 1 的个数（Hamming Weight）。', 'n & (n-1) 每操作一次消去最低位的 1——操作次数就是 1 的个数（Brian Kernighan 算法）。

位运算的优雅示范：不用循环逐位判断，一次消一个 1。",
			Code:    "package main

import "fmt"

func hammingWeight(n uint) int {
	count := 0
	for n != 0 {
		n &= n - 1 // 消去最低位的 1
		count++
	}
	return count
}

func main() {
	fmt.Println(hammingWeight(0b1011)) // 3
	fmt.Println(hammingWeight(255))    // 8
}', '', '中等', '算法', 24, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (153, 'code', '有效的字母异位词', '判断两个字符串是否是字母异位词（字符种类和次数相同）。', '计数法：数组 [26]int 一个加一个减（或两个数组比较）——O(n) 时间 O(1) 空间。

map 计数是通用版（任意字符集）；排序比较是最简版（O(nlogn)）。",
			Code:    "package main

import "fmt"

func isAnagram(s, t string) bool {
	if len(s) != len(t) {
		return false
	}
	count := [26]int{}
	for i := 0; i < len(s); i++ {
		count[s[i]-''a'']++
		count[t[i]-''a'']--
	}
	for _, c := range count {
		if c != 0 {
			return false
		}
	}
	return true
}

func main() {
	fmt.Println(isAnagram("listen", "silent")) // true
	fmt.Println(isAnagram("hello", "world"))  // false
}', '', '中等', '算法', 25, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (154, 'code', '二叉树最大深度', '求二叉树的最大深度（根到最远叶子的边数）。', '递归分治：depth = max(左子树深度, 右子树深度) + 1——三行代码。

Go 用结构体指针建二叉树；递归基例是 nil 返回 0——树题就是递归题。",
			Code:    "package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func maxDepth(root *TreeNode) int {
	if root == nil {
		return 0
	}
	l, r := maxDepth(root.Left), maxDepth(root.Right)
	if l > r {
		return l + 1
	}
	return r + 1
}

func main() {
	root := &TreeNode{Val: 1}
	root.Left = &TreeNode{Val: 2}
	root.Right = &TreeNode{Val: 3, Left: &TreeNode{Val: 4}}
	fmt.Println(maxDepth(root)) // 3
}', '', '中等', '算法', 26, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (155, 'code', '快速排序', '实现快速排序（分治：选基准、分区、递归）。', '快排三要素：pivot（基准，取中间或随机）、partition（小于基准的放左边）、递归（左右子数组）。

平均 O(nlogn)、原地排序；最坏 O(n²)（已排序数组选端点基准）——随机基准避免。",
			Code:    "package main

import "fmt"

func quickSort(nums []int) {
	if len(nums) < 2 {
		return
	}
	pivot := nums[len(nums)/2]
	var left, right []int
	for _, x := range nums {
		if x < pivot {
			left = append(left, x)
		} else {
			right = append(right, x)
		}
	}
	quickSort(left)
	quickSort(right)
	copy(nums, append(left, right...))
}

func main() {
	nums := []int{5, 2, 9, 1, 7, 3}
	quickSort(nums)
	fmt.Println(nums)
}', '', '中等', '算法', 27, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (156, 'code', '合并两个有序链表', '合并两个升序链表，返回新的升序链表。', '虚拟头结点 + 双指针：比较两链表当前节点，小的接到结果链表尾部，指针前移——O(n+m)。

虚拟头结点（dummy）免去头节点特判——链表题的标准开局。",
			Code:    "package main

import "fmt"

type Node struct {
	Val  int
	Next *Node
}

func mergeTwoLists(l1, l2 *Node) *Node {
	dummy := &Node{}
	cur := dummy
	for l1 != nil && l2 != nil {
		if l1.Val < l2.Val {
			cur.Next = l1
			l1 = l1.Next
		} else {
			cur.Next = l2
			l2 = l2.Next
		}
		cur = cur.Next
	}
	if l1 != nil {
		cur.Next = l1
	} else {
		cur.Next = l2
	}
	return dummy.Next
}

func main() {
	l1 := &Node{1, &Node{3, &Node{5, nil}}}
	l2 := &Node{2, &Node{4, &Node{6, nil}}}
	for n := mergeTwoLists(l1, l2); n != nil; n = n.Next {
		fmt.Print(n.Val, " ")
	}
	fmt.Println()
}', '', '中等', '算法', 28, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (157, 'code', 'LRU 缓存', '设计 O(1) 的 LRU 缓存（最近最少使用淘汰）。', '哈希表 + 双向链表：map 定位 O(1)，链表维护使用顺序（头新尾旧）——get 移到头部，put 满时删尾部。

Go 手写双链表节点 + 哨兵头尾——面试 TOP3 设计题。",
			Code:    "package main

import "fmt"

type entry struct {
	key, val   int
	prev, next *entry
}

type LRU struct {
	cap        int
	m          map[int]*entry
	head, tail *entry
}

func NewLRU(cap int) *LRU {
	h, t := &entry{}, &entry{}
	h.next, t.prev = t, h
	return &LRU{cap: cap, m: map[int]*entry{}, head: h, tail: t}
}

func (l *LRU) Get(key int) int {
	if e, ok := l.m[key]; ok {
		l.moveFront(e)
		return e.val
	}
	return -1
}

func (l *LRU) Put(key, val int) {
	if e, ok := l.m[key]; ok {
		e.val = val
		l.moveFront(e)
		return
	}
	e := &entry{key: key, val: val}
	l.m[key] = e
	l.addFront(e)
	if len(l.m) > l.cap {
		old := l.tail.prev
		l.remove(old)
		delete(l.m, old.key)
	}
}

func (l *LRU) addFront(e *entry) {
	e.next, e.prev = l.head.next, l.head
	l.head.next.prev = e
	l.head.next = e
}
func (l *LRU) remove(e *entry) {
	e.prev.next, e.next.prev = e.next, e.prev
}
func (l *LRU) moveFront(e *entry) { l.remove(e); l.addFront(e) }

func main() {
	l := NewLRU(2)
	l.Put(1, 1)
	l.Put(2, 2)
	fmt.Println(l.Get(1)) // 1
	l.Put(3, 3)           // 淘汰 2
	fmt.Println(l.Get(2)) // -1
}', '', '中等', '算法', 29, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (158, 'code', 'Trie 前缀树', '实现前缀树（插入/搜索/前缀匹配）。', '每个节点存子节点 map + 词尾标记：插入逐字符下钻，搜索看路径，前缀匹配到节点后 DFS 收集。

应用：自动补全/敏感词过滤/词频统计——比哈希表强在「前缀」语义。",
			Code:    "package main

import "fmt"

type Trie struct {
	children map[rune]*Trie
	isEnd    bool
}

func NewTrie() *Trie { return &Trie{children: map[rune]*Trie{}} }

func (t *Trie) Insert(word string) {
	node := t
	for _, c := range word {
		if node.children[c] == nil {
			node.children[c] = NewTrie()
		}
		node = node.children[c]
	}
	node.isEnd = true
}

func (t *Trie) Search(word string) bool {
	node := t.find(word)
	return node != nil && node.isEnd
}

func (t *Trie) StartsWith(prefix string) bool { return t.find(prefix) != nil }

func (t *Trie) find(s string) *Trie {
	node := t
	for _, c := range s {
		if node.children[c] == nil {
			return nil
		}
		node = node.children[c]
	}
	return node
}

func main() {
	t := NewTrie()
	t.Insert("apple")
	fmt.Println(t.Search("apple"), t.Search("app"), t.StartsWith("app")) // true false true
}', '', '中等', '算法', 30, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (159, 'code', '并查集', '实现并查集（查找/合并/连通判断）。', 'parent 数组 + find（路径压缩）+ union（按秩合并）——均摊近似 O(1)。

应用：朋友圈数量/岛屿数量/最小生成树判环——「连通性」问题的标准答案。",
			Code:    "package main

import "fmt"

type UF struct{ parent, rank []int }

func NewUF(n int) *UF {
	u := &UF{parent: make([]int, n), rank: make([]int, n)}
	for i := range u.parent {
		u.parent[i] = i
	}
	return u
}

func (u *UF) Find(x int) int {
	if u.parent[x] != x {
		u.parent[x] = u.Find(u.parent[x]) // 路径压缩
	}
	return u.parent[x]
}

func (u *UF) Union(x, y int) {
	px, py := u.Find(x), u.Find(y)
	if px == py {
		return
	}
	if u.rank[px] < u.rank[py] {
		px, py = py, px
	}
	u.parent[py] = px
	if u.rank[px] == u.rank[py] {
		u.rank[px]++
	}
}

func main() {
	uf := NewUF(5)
	uf.Union(0, 1)
	uf.Union(1, 2)
	fmt.Println(uf.Find(0) == uf.Find(2)) // true
	fmt.Println(uf.Find(0) == uf.Find(3)) // false
}', '', '中等', '算法', 31, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (160, 'code', '岛屿数量', '二维网格中数岛屿（1 是陆地，上下左右连通）。', '遍历遇 1 就计数 +1 并 DFS/BFS 淹没整个岛（置 0）——防止重复计数。

DFS 递归版最直观；大网格注意递归深度（用 BFS 队列替代）。",
			Code:    "package main

import "fmt"

func numIslands(grid [][]byte) int {
	count := 0
	var dfs func(r, c int)
	dfs = func(r, c int) {
		if r < 0 || r >= len(grid) || c < 0 || c >= len(grid[0]) || grid[r][c] != ''1'' {
			return
		}
		grid[r][c] = ''0''
		dfs(r+1, c)
		dfs(r-1, c)
		dfs(r, c+1)
		dfs(r, c-1)
	}
	for r := range grid {
		for c := range grid[r] {
			if grid[r][c] == ''1'' {
				count++
				dfs(r, c)
			}
		}
	}
	return count
}

func main() {
	g := [][]byte{
		{''1'', ''1'', ''0''},
		{''1'', ''0'', ''0''},
		{''0'', ''0'', ''1''},
	}
	fmt.Println(numIslands(g)) // 2
}', '', '中等', '算法', 32, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (161, 'code', '最长回文子串', '找字符串中最长的回文子串（中心扩展法）。', '中心扩展：每个位置向两边扩（奇数中心 1 个、偶数中心 2 个），记录最长——O(n²) 时间 O(1) 空间。

DP 是另一解（O(n²) 空间）；Manacher 算法 O(n)（竞赛级，面试不要求）。",
			Code:    "package main

import "fmt"

func longestPalindrome(s string) string {
	start, maxLen := 0, 1
	expand := func(l, r int) {
		for l >= 0 && r < len(s) && s[l] == s[r] {
			if r-l+1 > maxLen {
				start, maxLen = l, r-l+1
			}
			l--
			r++
		}
	}
	for i := 0; i < len(s); i++ {
		expand(i, i)   // 奇数长度
		expand(i, i+1) // 偶数长度
	}
	return s[start : start+maxLen]
}

func main() {
	fmt.Println(longestPalindrome("babad")) // bab 或 aba
}', '', '中等', '算法', 33, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (162, 'code', '电话号码组合', '数字映射字母（2=abc...9=wxyz），输出所有字母组合（回溯）。', '回溯模板：路径（当前组合）+ 选择列表（当前数字的字母）+ 结束条件（长度等于输入）——做选择 → 递归 → 撤销。

回溯的乘法原理展示：每层分支数 = 当前数字的字母数。",
			Code:    "package main

import "fmt"

func letterCombinations(digits string) []string {
	if digits == "" {
		return nil
	}
	mp := map[byte]string{''2'': "abc", ''3'': "def", ''4'': "ghi", ''5'': "jkl", ''6'': "mno", ''7'': "pqrs", ''8'': "tuv", ''9'': "wxyz"}
	var res []string
	var backtrack func(idx int, path []byte)
	backtrack = func(idx int, path []byte) {
		if idx == len(digits) {
			res = append(res, string(path))
			return
		}
		for _, c := range mp[digits[idx]] {
			backtrack(idx+1, append(path, c))
		}
	}
	backtrack(0, nil)
	return res
}

func main() {
	fmt.Println(letterCombinations("23")) // [ad ae af bd be bf cd ce cf]
}', '', '中等', '算法', 34, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (163, 'code', '子集', '输出集合的所有子集（回溯/位运算）。', '回溯：每个元素「选或不选」两条路——2^n 个叶节点就是所有子集。

位运算版：0..2^n-1 的每个二进制位代表选/不选——思维跳跃但代码极短。",
			Code:    "package main

import "fmt"

func subsets(nums []int) [][]int {
	var res [][]int
	var backtrack func(start int, path []int)
	backtrack = func(start int, path []int) {
		res = append(res, append([]int{}, path...))
		for i := start; i < len(nums); i++ {
			backtrack(i+1, append(path, nums[i]))
		}
	}
	backtrack(0, nil)
	return res
}

func main() {
	fmt.Println(subsets([]int{1, 2, 3}))
}', '', '中等', '算法', 35, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (164, 'code', '全排列', '输出数组的所有排列（回溯+used 标记）。', '回溯：每层从未用过的元素里选一个——used 数组标记防重复。

交换法（swap 到当前位）不用 used 更省空间——两种写法都要会。",
			Code:    "package main

import "fmt"

func permute(nums []int) [][]int {
	var res [][]int
	used := make([]bool, len(nums))
	var backtrack func(path []int)
	backtrack = func(path []int) {
		if len(path) == len(nums) {
			res = append(res, append([]int{}, path...))
			return
		}
		for i, x := range nums {
			if used[i] {
				continue
			}
			used[i] = true
			backtrack(append(path, x))
			used[i] = false
		}
	}
	backtrack(nil)
	return res
}

func main() {
	fmt.Println(permute([]int{1, 2, 3}))
}', '', '中等', '算法', 36, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (165, 'code', 'N 皇后', 'N×N 棋盘放 N 个皇后互不攻击，输出所有摆法（回溯）。', '逐行放置：每行选一个列，冲突检测（列/两对角线）——对角线用 r-c 和 r+c 两个 map 判重。

回溯剪枝的经典（失败就撤销换下一列）——DFS 约束满足的教科书。",
			Code:    "package main

import "fmt"

func solveNQueens(n int) int {
	count := 0
	cols := map[int]bool{}
	diag1 := map[int]bool{}
	diag2 := map[int]bool{}
	var backtrack func(row int)
	backtrack = func(row int) {
		if row == n {
			count++
			return
		}
		for col := 0; col < n; col++ {
			if cols[col] || diag1[row-col] || diag2[row+col] {
				continue
			}
			cols[col], diag1[row-col], diag2[row+col] = true, true, true
			backtrack(row + 1)
			cols[col], diag1[row-col], diag2[row+col] = false, false, false
		}
	}
	backtrack(0)
	return count
}

func main() {
	fmt.Println(solveNQueens(8)) // 92
}', '', '中等', '算法', 37, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (166, 'code', '接雨水', '柱状图接雨水总量（双指针 O(1) 空间）。', '双指针：左右指针向中间走，谁矮谁先结算（该侧最大值-当前高度=接水量）——因为矮侧的水由矮侧最大值决定。

单调栈是另一解（按层计算）——双指针更省空间，面试首选。",
			Code:    "package main

import "fmt"

func trap(height []int) int {
	l, r := 0, len(height)-1
	lMax, rMax, water := 0, 0, 0
	for l < r {
		if height[l] < height[r] {
			if height[l] > lMax {
				lMax = height[l]
			} else {
				water += lMax - height[l]
			}
			l++
		} else {
			if height[r] > rMax {
				rMax = height[r]
			} else {
				water += rMax - height[r]
			}
			r--
		}
	}
	return water
}

func main() {
	fmt.Println(trap([]int{0, 1, 0, 2, 1, 0, 1, 3, 2, 1, 2, 1})) // 6
}', '', '中等', '算法', 38, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (167, 'code', '柱状图最大矩形', '柱状图中最大矩形面积（单调递增栈）。', '单调栈：入栈保持递增，弹出时以弹出高度为高的最大宽度（左右边界是栈里相邻元素）——O(n)。

「最大矩形」是单调栈的封神题：每个柱子作为最矮柱能扩多宽，栈帮你算出来。",
			Code:    "package main

import "fmt"

func largestRectangleArea(heights []int) int {
	stack := []int{}
	maxArea := 0
	heights = append(heights, 0) // 哨兵清空栈
	for i, h := range heights {
		for len(stack) > 0 && heights[stack[len(stack)-1]] > h {
			top := stack[len(stack)-1]
			stack = stack[:len(stack)-1]
			width := i
			if len(stack) > 0 {
				width = i - stack[len(stack)-1] - 1
			}
			if area := heights[top] * width; area > maxArea {
				maxArea = area
			}
		}
		stack = append(stack, i)
	}
	return maxArea
}

func main() {
	fmt.Println(largestRectangleArea([]int{2, 1, 5, 6, 2, 3})) // 10
}', '', '中等', '算法', 39, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (168, 'code', '每日温度', '每天要等几天才升温（单调递减栈）。', '栈存下标，新温度比栈顶高就弹出并记录天数差——O(n) 替代 O(n²) 暴力。

单调栈的入门题：「下一个更大元素」系列都是这个套路。",
			Code:    "package main

import "fmt"

func dailyTemperatures(temps []int) []int {
	res := make([]int, len(temps))
	stack := []int{}
	for i, t := range temps {
		for len(stack) > 0 && temps[stack[len(stack)-1]] < t {
			j := stack[len(stack)-1]
			stack = stack[:len(stack)-1]
			res[j] = i - j
		}
		stack = append(stack, i)
	}
	return res
}

func main() {
	fmt.Println(dailyTemperatures([]int{73, 74, 75, 71, 69, 72, 76, 73}))
}', '', '中等', '算法', 40, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (169, 'code', '滑动窗口最大值', '滑动窗口最大值（单调队列 O(n)）。', '单调递减队列：队首永远是窗口最大——新元素入队时弹出比它小的（它们永远不可能再当最大）；窗口滑动时弹出过期的队首。

双端队列（container/list 或切片模拟）——「窗口最值」类问题的 O(n) 钥匙。",
			Code:    "package main

import "fmt"

func maxSlidingWindow(nums []int, k int) []int {
	var res []int
	var dq []int // 存下标，对应值单调递减
	for i, x := range nums {
		for len(dq) > 0 && nums[dq[len(dq)-1]] < x {
			dq = dq[:len(dq)-1]
		}
		dq = append(dq, i)
		if dq[0] <= i-k {
			dq = dq[1:]
		}
		if i >= k-1 {
			res = append(res, nums[dq[0]])
		}
	}
	return res
}

func main() {
	fmt.Println(maxSlidingWindow([]int{1, 3, -1, -3, 5, 3, 6, 7}, 3)) // [3 3 5 5 6 7]
}', '', '中等', '算法', 41, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (170, 'code', '最小栈', '实现带 getMin 的栈（O(1) 取最小）。', '辅助栈同步存当前最小：入栈时压入 min(新值, 当前最小)，出栈同步弹——两栈同进退。

或用差值法（存与最小的差）省一个栈——辅助栈法更直观，面试写它。",
			Code:    "package main

import "fmt"

type MinStack struct {
	data []int
	min  []int
}

func (s *MinStack) Push(x int) {
	s.data = append(s.data, x)
	if len(s.min) == 0 || x <= s.min[len(s.min)-1] {
		s.min = append(s.min, x)
	} else {
		s.min = append(s.min, s.min[len(s.min)-1])
	}
}

func (s *MinStack) Pop() {
	if s.data[len(s.data)-1] == s.min[len(s.min)-1] {
		s.min = s.min[:len(s.min)-1]
	}
	s.data = s.data[:len(s.data)-1]
}

func (s *MinStack) GetMin() int { return s.min[len(s.min)-1] }

func main() {
	s := &MinStack{}
	s.Push(3)
	s.Push(1)
	s.Push(2)
	fmt.Println(s.GetMin()) // 1
	s.Pop()
	fmt.Println(s.GetMin()) // 1
}', '', '中等', '算法', 42, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (171, 'code', '队列实现栈', '只用队列实现栈（出队是栈序）。', '两个队列倒腾：入栈时把新元素入队 B，再把 A 全部倒入 B，交换 A/B——保证队首永远是栈顶。

或用「入栈时倒序」技巧（一个队列也行）：新元素入队后，把它前面的元素依次出队再入队。",
			Code:    "package main

import "fmt"

type Stack struct{ q []int }

func (s *Stack) Push(x int) {
	s.q = append(s.q, x)
	// 把前面的元素依次移到尾部，保持新元素在「队首」语义
	for i := 0; i < len(s.q)-1; i++ {
		s.q = append(s.q, s.q[0])
		s.q = s.q[1:]
	}
}

func (s *Stack) Pop() int {
	x := s.q[0]
	s.q = s.q[1:]
	return x
}

func main() {
	s := &Stack{}
	s.Push(1)
	s.Push(2)
	s.Push(3)
	fmt.Println(s.Pop(), s.Pop()) // 3 2
}', '', '中等', '算法', 43, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (172, 'code', '栈实现队列', '只用栈实现队列（出队是队首序）。', '双栈分工：inStack 只管入队，outStack 只管出队——出队时若 outStack 空，把 inStack 全部倒入（顺序反转两次 = 队首）。

均摊 O(1)：每个元素最多入出各两次——「倒两次就正了」是核心洞察。",
			Code:    "package main

import "fmt"

type Queue struct {
	in, out []int
}

func (q *Queue) Push(x int) { q.in = append(q.in, x) }

func (q *Queue) Pop() int {
	if len(q.out) == 0 {
		for len(q.in) > 0 {
			q.out = append(q.out, q.in[len(q.in)-1])
			q.in = q.in[:len(q.in)-1]
		}
	}
	x := q.out[len(q.out)-1]
	q.out = q.out[:len(q.out)-1]
	return x
}

func main() {
	q := &Queue{}
	q.Push(1)
	q.Push(2)
	q.Push(3)
	fmt.Println(q.Pop(), q.Pop()) // 1 2
}', '', '中等', '算法', 44, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (173, 'code', '二叉树前序遍历（非递归）', '非递归前序遍历（根左右）。', '栈模拟：根入栈，弹出访问，先右后左入栈（栈是后进先出，右先入才能左先出）。

与前序对应的「根-右-左」再反转也是巧解——但标准栈模拟必须会。",
			Code:    "package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func preorder(root *TreeNode) []int {
	var res []int
	stack := []*TreeNode{}
	if root != nil {
		stack = append(stack, root)
	}
	for len(stack) > 0 {
		node := stack[len(stack)-1]
		stack = stack[:len(stack)-1]
		res = append(res, node.Val)
		if node.Right != nil {
			stack = append(stack, node.Right)
		}
		if node.Left != nil {
			stack = append(stack, node.Left)
		}
	}
	return res
}

func main() {
	root := &TreeNode{1, &TreeNode{2, nil, &TreeNode{3, nil, nil}}, nil}
	fmt.Println(preorder(root)) // [1 2 3]
}', '', '中等', '算法', 45, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (174, 'code', '二叉树中序遍历（非递归）', '非递归中序遍历（左根右）。', '一路向左入栈到底 → 弹出访问 → 转右子树重复——「左链入栈，弹访转右」六字诀。

中序非递归是面试手写频率最高的遍历——BST 中序即有序序列，这个性质年年考。",
			Code:    "package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func inorder(root *TreeNode) []int {
	var res []int
	stack := []*TreeNode{}
	cur := root
	for cur != nil || len(stack) > 0 {
		for cur != nil {
			stack = append(stack, cur)
			cur = cur.Left
		}
		cur = stack[len(stack)-1]
		stack = stack[:len(stack)-1]
		res = append(res, cur.Val)
		cur = cur.Right
	}
	return res
}

func main() {
	root := &TreeNode{1, &TreeNode{2, nil, &TreeNode{3, nil, nil}}, nil}
	fmt.Println(inorder(root)) // [2 3 1]
}', '', '中等', '算法', 46, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (175, 'code', '二叉树层序遍历', '层序遍历（BFS，逐层输出）。', '队列 BFS：根入队，每轮处理当前层全部节点（记录层大小），子节点入队——天然分层。

变形题：之字形遍历（奇偶层反向）、每层的平均值/最大值——层序是所有「按层」问题的模板。",
			Code:    "package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func levelOrder(root *TreeNode) [][]int {
	var res [][]int
	if root == nil {
		return res
	}
	queue := []*TreeNode{root}
	for len(queue) > 0 {
		var level []int
		size := len(queue)
		for i := 0; i < size; i++ {
			node := queue[0]
			queue = queue[1:]
			level = append(level, node.Val)
			if node.Left != nil {
				queue = append(queue, node.Left)
			}
			if node.Right != nil {
				queue = append(queue, node.Right)
			}
		}
		res = append(res, level)
	}
	return res
}

func main() {
	root := &TreeNode{1, &TreeNode{2, nil, nil}, &TreeNode{3, nil, nil}}
	fmt.Println(levelOrder(root)) // [[1] [2 3]]
}', '', '中等', '算法', 47, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (176, 'code', '镜像二叉树', '翻转二叉树（左右子树互换）。', '递归：swap 左右孩子，再分别递归翻转——三行代码（leetcode 101 的梗：首页能不能翻转它）。

BFS 迭代版也行——递归的优雅在这题体现得淋漓尽致。",
			Code:    "package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func invertTree(root *TreeNode) *TreeNode {
	if root == nil {
		return nil
	}
	root.Left, root.Right = invertTree(root.Right), invertTree(root.Left)
	return root
}

func main() {
	root := &TreeNode{1, &TreeNode{2, nil, nil}, &TreeNode{3, nil, nil}}
	invertTree(root)
	fmt.Println(root.Left.Val, root.Right.Val) // 3 1
}', '', '中等', '算法', 48, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (177, 'code', '对称二叉树', '判断二叉树是否轴对称。', '双指针递归：比较两棵树（外对外、内对内）——isMirror(p, q)：p.val==q.val && 外对外镜像 && 内对内镜像。

把「一棵树的对称」转化为「两棵树的镜像」——问题转化的典范。",
			Code:    "package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func isSymmetric(root *TreeNode) bool {
	var mirror func(p, q *TreeNode) bool
	mirror = func(p, q *TreeNode) bool {
		if p == nil && q == nil {
			return true
		}
		if p == nil || q == nil || p.Val != q.Val {
			return false
		}
		return mirror(p.Left, q.Right) && mirror(p.Right, q.Left)
	}
	return root == nil || mirror(root.Left, root.Right)
}

func main() {
	root := &TreeNode{1, &TreeNode{2, nil, nil}, &TreeNode{2, nil, nil}}
	fmt.Println(isSymmetric(root)) // true
}', '', '困难', '算法', 49, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (178, 'code', '有序数组转 BST', '有序数组转高度平衡的二叉搜索树。', '二分建樹：取中点为根，左半建左子树，右半建右子树——天然平衡（左右子树大小差 ≤1）。

BST 中序即有序——反向利用「中序有序」从有序数组还原平衡 BST。",
			Code:    "package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func sortedArrayToBST(nums []int) *TreeNode {
	if len(nums) == 0 {
		return nil
	}
	mid := len(nums) / 2
	return &TreeNode{
		Val:   nums[mid],
		Left:  sortedArrayToBST(nums[:mid]),
		Right: sortedArrayToBST(nums[mid+1:]),
	}
}

func main() {
	root := sortedArrayToBST([]int{-10, -3, 0, 5, 9})
	fmt.Println(root.Val, root.Left.Val, root.Right.Val) // 0 -3 5
}', '', '困难', '算法', 50, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (179, 'code', '判断平衡二叉树', '判断二叉树是否高度平衡（左右子树高度差 ≤1）。', '后序递归：返回子树高度（-1 表示不平衡）——左右任一 -1 或高差 >1 就返回 -1。

「返回 -1 表错误」是递归里传异常的巧技——比全局变量优雅。",
			Code:    "package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func isBalanced(root *TreeNode) bool {
	var height func(*TreeNode) int
	height = func(n *TreeNode) int {
		if n == nil {
			return 0
		}
		l, r := height(n.Left), height(n.Right)
		if l == -1 || r == -1 || l-r > 1 || r-l > 1 {
			return -1
		}
		if l > r {
			return l + 1
		}
		return r + 1
	}
	return height(root) != -1
}

func main() {
	root := &TreeNode{1, &TreeNode{2, nil, nil}, &TreeNode{3, nil, nil}}
	fmt.Println(isBalanced(root)) // true
}', '', '困难', '算法', 51, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (180, 'code', '二叉树路径和', '判断是否存在根到叶的路径和等于目标值。', '递归减目标：root.val 从 target 里减，到叶子看是否剩 0——「减法递归」比「累加递归」少传参数。

叶子节点是终止条件（非叶子不能提前返回）——路径和变体（找所有路径）要回溯记录。",
			Code:    "package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func hasPathSum(root *TreeNode, target int) bool {
	if root == nil {
		return false
	}
	if root.Left == nil && root.Right == nil {
		return root.Val == target
	}
	t := target - root.Val
	return hasPathSum(root.Left, t) || hasPathSum(root.Right, t)
}

func main() {
	root := &TreeNode{5, &TreeNode{4, nil, nil}, &TreeNode{8, nil, nil}}
	fmt.Println(hasPathSum(root, 9))  // true
	fmt.Println(hasPathSum(root, 18)) // false
}', '', '困难', '算法', 52, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (181, 'code', '二叉树最近公共祖先', '找两个节点的最近公共祖先（LCA）。', '递归三情况：当前节点是 p/q 或 null 直接返回；左右递归，两边都非空则当前是 LCA，否则返回非空那边。

「左右各找一个，相遇即 LCA」——递归返回值的双重含义（找到的目标 or LCA）是理解难点。",
			Code:    "package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func lowestCommonAncestor(root, p, q *TreeNode) *TreeNode {
	if root == nil || root == p || root == q {
		return root
	}
	l := lowestCommonAncestor(root.Left, p, q)
	r := lowestCommonAncestor(root.Right, p, q)
	if l != nil && r != nil {
		return root
	}
	if l != nil {
		return l
	}
	return r
}

func main() {
	p := &TreeNode{Val: 5}
	q := &TreeNode{Val: 1}
	root := &TreeNode{3, p, q}
	fmt.Println(lowestCommonAncestor(root, p, q).Val) // 3
}', '', '困难', '算法', 53, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (182, 'code', '无重复字符的最长子串', '滑动窗口求无重复字符的最长子串长度。', '滑动窗口 + map 记录字符最后位置：遇重复把左边界跳到重复字符上次位置+1——O(n) 一次遍历。

滑动窗口的模板题：右扩左缩，map 记位置——「最长不重复」系列全是它。",
			Code:    "package main

import "fmt"

func lengthOfLongestSubstring(s string) int {
	last := map[byte]int{}
	left, maxLen := 0, 0
	for right := 0; right < len(s); right++ {
		if pos, ok := last[s[right]]; ok && pos >= left {
			left = pos + 1
		}
		last[s[right]] = right
		if right-left+1 > maxLen {
			maxLen = right - left + 1
		}
	}
	return maxLen
}

func main() {
	fmt.Println(lengthOfLongestSubstring("abcabcbb")) // 3
	fmt.Println(lengthOfLongestSubstring("pwwkew"))   // 3
}', '', '困难', '算法', 54, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (183, 'code', '字符串排列', '判断 s2 是否包含 s1 的排列（滑动窗口+计数）。', '固定长度窗口 + 字符计数：窗口与 s1 计数相等即含排列——O(n) 滑窗替代 O(n!) 枚举。

计数数组 [26]int 比较（s1 计数 vs 窗口计数，每滑一格更新一格）——排列判定的标准解。",
			Code:    "package main

import "fmt"

func checkInclusion(s1, s2 string) bool {
	if len(s1) > len(s2) {
		return false
	}
	var need, window [26]int
	for i := 0; i < len(s1); i++ {
		need[s1[i]-''a'']++
		window[s2[i]-''a'']++
	}
	if need == window {
		return true
	}
	for i := len(s1); i < len(s2); i++ {
		window[s2[i]-''a'']++
		window[s2[i-len(s1)]-''a'']--
		if need == window {
			return true
		}
	}
	return false
}

func main() {
	fmt.Println(checkInclusion("ab", "eidbaooo")) // true
}', '', '困难', '算法', 55, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (184, 'code', '编辑距离', '两个字符串的编辑距离（增删改最少步数，DP）。', 'dp[i][j] = s1 前 i 个到 s2 前 j 个的距离：相等取左上，不等取 min(删, 插, 改)+1——二维 DP 的镇山之宝。

初始化边界（空串到任何串 = 长度）；填表顺序左上到右下——DP 入门到精通的分水岭题。",
			Code:    "package main

import "fmt"

func minDistance(s1, s2 string) int {
	m, n := len(s1), len(s2)
	dp := make([][]int, m+1)
	for i := range dp {
		dp[i] = make([]int, n+1)
		dp[i][0] = i
	}
	for j := 0; j <= n; j++ {
		dp[0][j] = j
	}
	for i := 1; i <= m; i++ {
		for j := 1; j <= n; j++ {
			if s1[i-1] == s2[j-1] {
				dp[i][j] = dp[i-1][j-1]
			} else {
				dp[i][j] = min(dp[i-1][j], dp[i][j-1], dp[i-1][j-1]) + 1
			}
		}
	}
	return dp[m][n]
}

func min(a, b, c int) int {
	if a > b {
		a = b
	}
	if a > c {
		a = c
	}
	return a
}

func main() {
	fmt.Println(minDistance("horse", "ros")) // 3
}', '', '困难', '算法', 56, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (185, 'code', '最长公共子序列', '两个字符串的最长公共子序列长度（LCS，DP）。', 'dp[i][j]：s1 前 i 与 s2 前 j 的 LCS——字符相等取左上+1，不等取左/上最大。

与编辑距离是 DP 双姝：一个求「同」，一个求「异」——模板背熟，子序列家族（LIS/回文子序列）全通。",
			Code:    "package main

import "fmt"

func longestCommonSubsequence(s1, s2 string) int {
	m, n := len(s1), len(s2)
	dp := make([][]int, m+1)
	for i := range dp {
		dp[i] = make([]int, n+1)
	}
	for i := 1; i <= m; i++ {
		for j := 1; j <= n; j++ {
			if s1[i-1] == s2[j-1] {
				dp[i][j] = dp[i-1][j-1] + 1
			} else if dp[i-1][j] > dp[i][j-1] {
				dp[i][j] = dp[i-1][j]
			} else {
				dp[i][j] = dp[i][j-1]
			}
		}
	}
	return dp[m][n]
}

func main() {
	fmt.Println(longestCommonSubsequence("abcde", "ace")) // 3
}', '', '困难', '算法', 57, '2026-11-29T03:34:41.957373+00:00');
INSERT OR IGNORE INTO go_contents (id, category, title, summary, content, code, difficulty, tag, sort, created_at) VALUES (186, 'code', '跳跃游戏', '判断能否从数组起点跳到终点（贪心）。', '贪心维护「最远可达位置」maxReach：遍历每个位置，若当前下标超出 maxReach 则失败，否则更新 maxReach = max(maxReach, i+nums[i])。

贪心精髓：不需要知道具体怎么跳，只需知道「能不能到」——O(n) 一次遍历。",
			Code:    "package main

import "fmt"

func canJump(nums []int) bool {
	maxReach := 0
	for i, n := range nums {
		if i > maxReach {
			return false
		}
		if i+n > maxReach {
			maxReach = i + n
		}
	}
	return true
}

func main() {
	fmt.Println(canJump([]int{2, 3, 1, 1, 4})) // true
	fmt.Println(canJump([]int{3, 2, 1, 0, 4})) // false
}', '', '中等', '算法', 58, '2026-11-29T03:34:41.957373+00:00');
