INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'strings.Builder 高效拼接', 'Builder 拼接零拷贝，Grow 预分配更省', '循环里用 + 拼接字符串每次都会分配新内存并复制旧内容，n 次拼接的总复杂度是 O(n²)。strings.Builder 内部维护一个 []byte，通过 WriteString/WriteByte 追加，按需扩容，最后 String() 一次性转换，几乎零额外分配。

要点：Builder 不可复制（内部 copyCheck 会在拷贝后 panic），不要按值传参；提前知道大致长度时用 Grow(n) 预分配，进一步减少扩容；String() 与内部 buffer 共享内存，是零拷贝返回。

并发场景注意 Builder 不是并发安全的，每个 goroutine 用各自的实例。', 'package main

import (
	"fmt"
	"strings"
)

func main() {
	var sb strings.Builder
	sb.Grow(64) // 预分配，减少扩容次数
	for i := 0; i < 5; i++ {
		sb.WriteString("item-")
		sb.WriteByte(byte(''0'' + i))
		sb.WriteString("; ")
	}
	fmt.Println(sb.String())

	// 对比：+ 拼接产生大量临时字符串
	s := ""
	for i := 0; i < 5; i++ {
		s += "x"
	}
	fmt.Println(s, len(s))
}', '字符串', '', 159 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'strings.Builder 高效拼接');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'strings.Cut 精确切割', '一次切割返回三段，比 SplitN 更省', 'strings.Cut(s, sep) 在第一次出现 sep 的位置把字符串切成 before、after 两部分，返回 (before, after, found)。sep 不存在时 before 为原串、after 为空、found 为 false。

相比 SplitN(s, sep, 2)，Cut 直接返回两个字符串和布尔值，省去切片分配，解析 key=value 这类格式顺手。

Go 1.20 还加入 CutPrefix 与 CutSuffix：判断前缀/后缀存在并去掉它，把 HasPrefix + TrimPrefix 两步合一。', '', '字符串', '', 160 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'strings.Cut 精确切割');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'strings.NewReplacer 批量替换', '多规则一次扫描替换，可并发复用', 'strings.NewReplacer(oldnew ...string) 接收成对的旧串/新串，构建一个可复用的替换器。Replacer 基于 trie 树实现，一次扫描完成所有替换，比连续调用多次 strings.Replace 快得多。

Replacer 是并发安全的，可以做成包级变量全局共享。注意构造参数必须成对出现，否则运行时会 panic。

Replace 方法返回替换后的新字符串；要做流式替换可以用 replacer.Write(w, s) 直接写入 io.Writer，避免中间大字符串。', 'package main

import (
	"fmt"
	"strings"
)

func main() {
	r := strings.NewReplacer(
		"&", "&amp;",
		"<", "&lt;",
		">", "&gt;",
	)
	fmt.Println(r.Replace("<a href=\"x?a=1&b=2\">"))

	// Replacer 可复用、并发安全
	fmt.Println(r.Replace("1 < 2 & 3 > 0"))
}', '字符串', '', 161 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'strings.NewReplacer 批量替换');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'strings.Fields 按空白切分', '按 Unicode 空白分词，自动忽略空段', 'strings.Fields(s) 按 Unicode 空白字符（空格、\t、\n、\r 等，依据 unicode.IsSpace）把字符串切成词，连续空白视为一个分隔符，首尾空白自动忽略，返回的切片里不会有空字符串。

对比 strings.Split(s, " ")：Split 只按单个空格切，连续空格会切出空串元素，处理用户输入时容易踩坑。

需要自定义分隔规则时用 strings.FieldsFunc(s, f)，f 是 func(rune) bool，返回 true 表示该字符是分隔符，同样会合并连续分隔符。性能上返回的子串与原串共享底层内存，不复制字符数据。', '', '字符串', '', 162 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'strings.Fields 按空白切分');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'strings.Split 家族怎么选', 'Split/SplitN/SplitAfter 的选择', 'Split 家族常用四个成员：Split(s, sep) 按分隔符全切；SplitN(s, sep, n) 最多切 n 段，n=-1 等价 Split；SplitAfter 保留分隔符在结果尾部；Fields 按空白切并忽略空段。

常见误区是把 Split 当 Cut 用：只想切第一刀时，SplitN(s, "=", 2) 或 Cut 更合适，后者还能告诉你分隔符是否存在。

两个边界要记牢：sep 传空串时 Split 按 UTF-8 字符逐个切分，而不是返回原串；s 为空字符串时 Split 返回 [\"\"]——长度为 1 且含一个空串的切片，不是空切片。', '', '字符串', '', 163 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'strings.Split 家族怎么选');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'strings.Map 与逐 rune 变换', '逐 rune 变换或删除，字符级过滤器', 'strings.Map(mapping, s) 把 s 中每个 rune 交给 mapping 函数：返回新 rune 则替换，返回负值则删除该字符，最后拼成新字符串返回。适合字符级过滤与归一化，如删数字、全角转半角。

相关函数：ToUpper/ToLower（Unicode 规则）、TrimSpace、TrimLeft/TrimRight。注意 TrimLeft/Right 的 cutset 是字符集合不是子串，按子串裁剪用 TrimPrefix/TrimSuffix。

Map 逐 rune 解码，纯 ASCII 场景可手写 []byte 循环提速。', '', '字符串', '', 164 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'strings.Map 与逐 rune 变换');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'strconv.Atoi 与 ParseInt', '字符串与数字互转的正确姿势', 'strconv.Atoi 把字符串解析为 int，是 ParseInt(s, 10, 0) 的便捷封装，返回 (int, error)。失败时 error 是 *strconv.NumError，可 errors.As 提取。

ParseInt(s, base, bitSize) 更灵活：base 传 0 自动识别 0x、0o、0b 前缀，bitSize 决定溢出检查范围。还有 ParseUint/ParseFloat/ParseBool，反向用 Itoa/FormatInt/FormatFloat。

解析要求整个字符串合法，"12ab" 会报错而不是解析出 12。', 'package main

import (
	"fmt"
	"strconv"
)

func main() {
	n, err := strconv.Atoi("42")
	fmt.Println(n, err)

	_, err = strconv.Atoi("4x")
	fmt.Printf("err: %v\n", err)

	v, err := strconv.ParseInt("0x1F", 0, 64) // base 0 自动识别前缀
	fmt.Println(v, err)

	fmt.Println(strconv.FormatInt(255, 16)) // ff
}', '入门', '', 165 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'strconv.Atoi 与 ParseInt');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'strconv.FormatFloat 精度控制', '格式字母与精度参数全解析', 'strconv.FormatFloat(f, fmt, prec, bitSize) 的 fmt 参数控制格式：''f'' 定点小数、''e''/''E'' 科学计数、''g''/''G'' 自动在定点与科学计数间选择（即 Sprintf 的 %g）。

prec 的含义随 fmt 变化：''e'' 和 ''f'' 表示小数位数，''g'' 表示有效数字位数；传 -1 使用能精确往返的最短表示，这也是 JSON 编码数字的默认行为。

bitSize 传 32 或 64，告诉函数按 float32 还是 float64 处理——float32 的值传 64 会输出多余尾数。浮点转字符串优先用它，比 Sprintf 快且可控。', '', '字符串', '', 166 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'strconv.FormatFloat 精度控制');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'bytes.Buffer 当缓冲区', '读写一体的字节缓冲区', 'bytes.Buffer 是可变的字节缓冲区，同时实现 io.Reader 和 io.Writer：Write 系列追加数据，Read 系列消费数据，读过的内容会被移除。

典型用法：作 io.Copy 的目标聚合输出；bytes.NewBufferString 包装字符串当 Reader；当临时容器，最后 Bytes()/String() 取结果。

注意：Buffer 读取后容量不会自动收缩；按值传递会复制内部 slice 头导致读写状态错乱，永远传 *bytes.Buffer；Bytes() 返回的切片与 Buffer 共享内存，Buffer 继续写可能让它失效。', '', '字符串', '', 167 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'bytes.Buffer 当缓冲区');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'bytes 与 strings 函数对照', '字节版与字符串版函数对照', 'bytes 包几乎是 strings 包的镜像：Contains、HasPrefix、Index、Split、Join、TrimSpace、ToUpper 等函数一一对应，只是把 string 换成 []byte。

区别在于 []byte 可变、string 不可变。处理网络报文、文件内容等天然是字节的场景用 bytes，避免 string(b) 与 []byte(s) 互转带来的内存拷贝。编译器会把部分转换优化掉（比如 []byte(s) 直接用于 map 查找或比较），但显式转换大多仍会复制。

原则：能不转就不转，在接口边界处一次性转换。', '', '字符串', '', 168 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'bytes 与 strings 函数对照');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'rune 与 UTF-8 编码原理', '字节与字符不是一回事', 'Go 的字符串是只读字节序列，默认按 UTF-8 解释。rune 是 int32 的别名，表示一个 Unicode 码点；byte 是 uint8 的别名。一个汉字在 UTF-8 中占 3 字节但只是 1 个 rune，所以 len("中") 是 3 而不是 1——len 永远返回字节数。

[]rune(s) 会按 UTF-8 解码整个字符串得到码点切片，可以安全地按下标处理"字符"，但要付出 O(n) 转换成本。

ASCII 字符在 UTF-8 中占 1 字节且编码值与 ASCII 相同，这让纯英文文本可以同时按字节和按字符处理，也是很多代码"碰巧能跑"的原因。', '', '字符串', '', 169 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'rune 与 UTF-8 编码原理');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'utf8.DecodeRuneInString 解码', '手动解码 UTF-8 与校验合法性', 'unicode/utf8 包提供底层编解码工具：DecodeRuneInString 从字符串头部解码一个 rune，返回 (rune, size)，size 是它占的字节数；RuneCountInString 统计 rune 数；ValidString 校验是否为合法 UTF-8。

range 遍历字符串内部就是调用 DecodeRuneInString：遇到非法编码返回 RuneError（U+FFFD）且 size 为 1，所以 range 不会 panic，但会静默吞掉坏数据。

严格校验时先用 utf8.ValidString 检查，再决定拒绝还是替换，别让坏数据流进业务。', 'package main

import (
	"fmt"
	"unicode/utf8"
)

func main() {
	s := "Go语言"
	fmt.Println(len(s), utf8.RuneCountInString(s)) // 8 4

	r, size := utf8.DecodeRuneInString(s)
	fmt.Printf("第一个字符 %c 占 %d 字节\n", r, size)

	bad := string([]byte{0xff, 0xfe})
	fmt.Println(utf8.ValidString(bad)) // false
	for _, r := range bad {
		fmt.Printf("解码得到 %U\n", r) // U+FFFD
	}
}', '字符串', '', 170 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'utf8.DecodeRuneInString 解码');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'fmt 通用动词 %v %#v %T', '调试三剑客：值、语法、类型', '%v 是万能动词，按默认格式打印任意值：结构体只打印字段值不带字段名；%#v 打印 Go 语法表示，结构体带字段名和类型，几乎可以直接复制回代码；%T 打印值的类型，调试接口动态类型时必用。

对指针，%v 默认打印 &{字段值}，%p 打印内存地址。切片和 map 用 %v 会递归打印每个元素，%+v 给结构体加上字段名。

还有个 %q 给字符串加双引号并转义特殊字符，打印含不可见字符的文本特别有用；%x 把字符串按字节转十六进制，常用于调试协议数据。', '', '核心', '', 171 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'fmt 通用动词 %v %#v %T');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '宽度精度与标志位', '对齐、补齐、截断与进制', 'fmt 动词前可以加修饰：%5d 右对齐占 5 格，%-5d 左对齐，%05d 用 0 补齐，%+d 强制显示正负号。

浮点数 %.2f 保留两位小数（四舍五入），%8.2f 总宽 8 位含小数点；%e 科学计数，%g 自动选择格式并去掉多余的零。字符串 %5s 是最小宽度，%.3s 截断到 3 个字符，%-10s 左对齐常用于表格输出。

进制：%x 十六进制（%X 大写）、%b 二进制、%o 八进制、%U 打印 Unicode 码点（U+4E2D）。宽度还能运行时传入：fmt.Sprintf("%.*f", 2, pi)，星号从参数取值。', '', '核心', '', 172 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '宽度精度与标志位');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Stringer 接口自定义输出', '实现 String 方法控制打印', '任何类型实现 String() string 方法后，fmt 打印它时自动调用，这就是 fmt.Stringer 接口。类似的还有 error 接口的 Error() string——fmt 打印错误时优先调用 Error。

触发规则：%v（含 %+v）和 %s 会调用 String()；%#v 不调用，它输出 Go 语法表示（除非实现了 GoStringer）；%T、%p 也绕过 String。所以调试时 %#v 能看到原始结构。

方法集陷阱：String() 定义在指针接收者上时，打印值类型不会调用它，打印指针才会。', 'package main

import "fmt"

type User struct {
	Name string
	Age  int
}

func (u User) String() string {
	return fmt.Sprintf("%s(%d岁)", u.Name, u.Age)
}

func main() {
	u := User{"小明", 18}
	fmt.Println(u)         // 小明(18岁)，调用 String()
	fmt.Printf("%#v\n", u) // Go 语法表示，不调用 String()
	fmt.Printf("%T\n", u)  // main.User
}', '核心', '', 173 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'Stringer 接口自定义输出');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'time.Time 内部与单调时钟', '单调时钟让耗时测量可靠', 'time.Time 内部保存两部分：挂钟时间（wall clock，秒+纳秒）和单调时钟读数（monotonic）。time.Now() 获取的时间带单调时钟，用它做 t2.Sub(t1)、t2.After(t1) 不受 NTP 校时影响，测耗时是安全的。

但时间序列化成 JSON、存数据库再读回来后，单调时钟部分丢失，比较退回挂钟时间——跨进程比时间要意识到这一点。

Time 还带时区信息 *Location，打印时按所在时区显示。比较两个时间用 Equal 而不是 ==：== 会比较 Location 指针和单调时钟，同一时刻不同时区的表示会判不等。', '', '核心', '', 174 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'time.Time 内部与单调时钟');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '神奇的布局时间 2006-01-02', '用参考时间记布局，不背占位符', 'Go 不用 YYYY-MM-DD 占位符，而是用「参考时间」Mon Jan 2 15:04:05 MST 2006 的各部分作模板：要年份写 2006，两位月份写 01，24 小时制写 15，12 小时制写 03 并配 PM。口诀：1 月 2 号 3 点 4 分 5 秒、2006 年、MST 时区。

Format 输出、Parse 解析共用同一套布局。预定义布局有 time.RFC3339、time.DateTime、time.DateOnly 等。

月份写 1 不补零、写 01 补零；小时写 3 是 12 小时制、15 是 24 小时制——混用是最常见的 bug 来源。', 'package main

import (
	"fmt"
	"time"
)

func main() {
	now := time.Date(2024, 3, 5, 9, 7, 30, 0, time.UTC)
	fmt.Println(now.Format("2006-01-02 15:04:05"))
	fmt.Println(now.Format("2006年01月02日 03:04 PM"))
	fmt.Println(now.Format(time.RFC3339))

	t, err := time.Parse("2006-01-02", "2024-03-05")
	fmt.Println(t.Format(time.DateOnly), err)
}', '核心', '', 175 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '神奇的布局时间 2006-01-02');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'time.Parse 与 ParseInLocation', '解析默认 UTC，时区要用对函数', 'time.Parse(layout, value) 按布局解析，结果默认放在 UTC——大坑：解析 "2024-01-01 00:00:00" 得到 UTC 零点，转成东八区就成了早上 8 点。

按指定时区解析用 time.ParseInLocation(layout, value, loc)，把无时区输入按 loc 解释。解析失败返回 *time.ParseError，指出哪部分不匹配。

其他默认值：没写年份按 0000 年，没写时区按 UTC。调试时把 Format 输出和输入逐字符对比，大多是空格、冒号不一致。', '', '核心', '', 176 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'time.Parse 与 ParseInLocation');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'time.Duration 的运算与格式化', '时长是纳秒整数，别忘乘单位', 'time.Duration 是 int64 的别名，表示纳秒数。time.Hour 等常量可直接算术：3*time.Second + 500*time.Millisecond。

String() 输出 "3.5s"、"1h2m3s" 这样的紧凑形式。高频 bug 是 time.Duration(5)——那是 5 纳秒不是 5 秒，正确写法 5 * time.Second。

反向用 d.Hours()、d.Seconds()、d.Milliseconds() 取数值。Duration 最大约 292 年。', 'package main

import (
	"fmt"
	"time"
)

func main() {
	d := 90 * time.Minute
	fmt.Println(d)         // 1h30m0s
	fmt.Println(d.Hours()) // 1.5
	fmt.Println(1500 * time.Millisecond)

	start := time.Now()
	time.Sleep(50 * time.Millisecond)
	fmt.Println("耗时达标:", time.Since(start) > 45*time.Millisecond)
}', '核心', '', 177 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'time.Duration 的运算与格式化');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'time.LoadLocation 处理时区', '用 IANA 时区名，存储一律 UTC', 'time.LoadLocation("Asia/Shanghai") 从系统时区数据库（IANA tzdata）加载时区，返回 *time.Location；传 "" 或 "UTC" 得 UTC，"Local" 得本机时区。

Windows 或精简容器里可能没时区数据库而报错，匿名导入 _ "time/tzdata" 可把数据库编进二进制。

拿到 Location 后用 time.Date 或 t.In(loc) 把时间放到该时区，夏令时切换由数据库自动处理，不要自己加减固定偏移。服务端惯例：存储一律 UTC，展示层按用户时区转换。', '', '核心', '', 178 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'time.LoadLocation 处理时区');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'time.Ticker 与 time.Timer 的区别', '一次性与周期性定时的选择', 'time.Timer 一次性定时：NewTimer/AfterFunc 到期触发一次，可 Stop、Reset（1.23 起 Reset 语义简化）。time.Ticker 周期性：NewTicker(d) 按固定间隔向 C 发时间，必须 Stop，否则泄漏。

一次性等待也可用 <-time.After(d)，但 Go 1.23 前它到期前无法被 GC，高频场景留意。

Ticker 的节拍从创建时刻起算：如果处理一次耗时超过间隔，会丢节拍而不是累积补偿，需要补偿逻辑就自己记录上次处理时间。', 'package main

import (
	"fmt"
	"time"
)

func main() {
	ticker := time.NewTicker(100 * time.Millisecond)
	defer ticker.Stop()

	timeout := time.After(350 * time.Millisecond)
	for {
		select {
		case t := <-ticker.C:
			fmt.Println("tick at", t.Format("15:04:05.000"))
		case <-timeout:
			fmt.Println("timeout, exit")
			return
		}
	}
}', '并发', '', 179 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'time.Ticker 与 time.Timer 的区别');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'errors.New 与哨兵错误', '哨兵错误是包级比较基准', 'errors.New("msg") 创建携带静态消息的错误值，底层是 errorString 结构体指针，每次调用都是不同实例——即使消息相同，== 比较也不相等。

哨兵错误（sentinel error）模式是包级变量：var ErrNotFound = errors.New("not found")，调用方用 errors.Is(err, ErrNotFound) 判断，标准库的 io.EOF、sql.ErrNoRows 都是这个套路。

哨兵错误的消息约定小写开头、不加标点，因为错误可能被 %w 层层包装后整体输出。导出哨兵错误意味着它成了 API 的一部分，后续不能轻易改消息或删除。', '', '核心', '', 180 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'errors.New 与哨兵错误');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'errors.Is 与 errors.As 的分工', 'Is 判等值，As 取类型', 'errors.Is(err, target) 沿错误链逐层用 == 比较，判断是否命中哨兵；还会调用错误自定义的 Is(target) bool 方法做语义判断。

errors.As(err, &target) 找链上第一个与 target 类型匹配的错误，解引用赋给 target——第二个参数必须是指向错误类型指针的指针（var ne *MyError; errors.As(err, &ne)），传错会 panic。

记忆：判"是不是某个错误"用 Is，判"是不是某类并取字段"用 As。== 只比最外层，包装过的必须用 Is/As。', 'package main

import (
	"errors"
	"fmt"
	"os"
)

func main() {
	_, err := os.Open("/no/such/file")
	fmt.Println(errors.Is(err, os.ErrNotExist)) // true

	var pathErr *os.PathError
	if errors.As(err, &pathErr) {
		fmt.Println("操作:", pathErr.Op, "路径:", pathErr.Path)
	}

	wrapped := fmt.Errorf("读取配置失败: %w", err)
	fmt.Println(errors.Is(wrapped, os.ErrNotExist)) // true：穿透包装
}', '核心', '', 181 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'errors.Is 与 errors.As 的分工');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'fmt.Errorf 与 %w 包装链', '包装保留错误链，%v 会断链', 'fmt.Errorf("上下文: %w", err) 中的 %w 把 err 包进新错误，形成错误链，配合 errors.Is/As 可穿透任意多层。Go 1.20 起一个 Errorf 可以用多个 %w，此时新错误实现 Unwrap() []error。

用 %v 代替 %w 只保留消息文本，错误链断掉，调用方无法再 Is/As——要不要暴露底层错误是 API 设计决策，暴露内部错误可能泄露实现细节。

Unwrap 一次只剥一层，通常不用手动调，Is/As 会自动遍历。包装惯例是加动宾结构上下文："load config: %w"，整链打印出来自顶向下读就是完整的失败路径。', 'package main

import (
	"errors"
	"fmt"
)

var ErrDisk = errors.New("磁盘错误")

func load() error {
	return fmt.Errorf("读取扇区: %w", ErrDisk)
}

func main() {
	err := fmt.Errorf("启动服务: %w", load())
	fmt.Println(err) // 启动服务: 读取扇区: 磁盘错误

	fmt.Println(errors.Is(err, ErrDisk)) // true：链上可找到哨兵

	// 每次 errors.New 都是新实例，消息相同也判不等
	base := errors.New("磁盘错误")
	fmt.Println(errors.Is(err, base)) // false
}', '核心', '', 182 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'fmt.Errorf 与 %w 包装链');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '实现 error 接口的注意事项', 'nil 错误指针装进接口非 nil', 'error 接口只有一个方法 Error() string，任何类型都能实现。自定义错误类型通常携带上下文，社区惯例是返回指针类型，且整个项目统一用值或统一用指针。

Error() 方法里不要做昂贵操作，它可能在每次日志输出时被调用多次；也不要在里面 panic。

经典陷阱：函数声明返回 error，内部返回 (*MyError)(nil) 时，得到的接口值非 nil（有类型无值），调用方 if err != nil 判断失效——成功路径必须显式 return nil，或保证错误指针非空。自定义错误实现 Unwrap() 方法后即可接入 Is/As 错误链。', '', '核心', '', 183 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '实现 error 接口的注意事项');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'errors.Join 合并多个错误', '一次返回多个错误的官方方式', 'errors.Join(errs ...error) 把多个错误合并成一个，Go 1.20 引入。返回的错误实现 Unwrap() []error，Error() 输出是所有非 nil 错误用换行拼接；传 nil 会被忽略，全部传 nil 返回 nil。

典型场景：并行操作收集多个失败、关闭资源时聚合多个 Close 错误。errors.Is/As 对 Join 结果做深度优先遍历，任意子错误匹配即算匹配。

想逐个处理子错误，可类型断言到 interface{ Unwrap() []error } 再遍历。与 fmt.Errorf 多 %w 的区别是 Join 不带额外上下文消息。', 'package main

import (
	"errors"
	"fmt"
)

func main() {
	err1 := errors.New("连接数据库失败")
	err2 := errors.New("连接缓存失败")

	err := errors.Join(err1, err2, nil)
	fmt.Println(err)

	fmt.Println(errors.Is(err, err1))                     // true
	fmt.Println(errors.Is(err, errors.New("连接数据库失败"))) // false
}', '核心', '', 184 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'errors.Join 合并多个错误');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'defer 后进先出执行顺序', '后注册先执行，栈式清理资源', '同一个函数里多个 defer 按注册的逆序执行（LIFO），后注册的先运行。这个特性天然适合配对操作：先 defer unlock、后 defer close 文件，执行时先关文件再解锁，与申请资源的顺序相反，符合栈式资源管理直觉。

defer 在函数 return 之后、真正返回调用方之前执行，所以能在 defer 里读命名返回值（还能修改，见下条）。

panic 发生时，当前 goroutine 上已注册的 defer 依然逐个执行——这是 recover 能工作的基础，也是 defer 做清理的可靠性保证。', 'package main

import "fmt"

func main() {
	defer fmt.Println("第一个 defer")
	defer fmt.Println("第二个 defer")
	defer fmt.Println("第三个 defer")
	fmt.Println("函数体")
	// 输出顺序：函数体 → 第三个 → 第二个 → 第一个
}', '核心', '', 185 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'defer 后进先出执行顺序');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'defer 参数在注册时求值', '参数注册时固化，闭包读最新值', 'defer 后面的函数调用，其参数在 defer 注册那一刻就完成求值并保存，而不是等函数返回时才读取。

经典陷阱：循环里 defer fmt.Println(i)，打印的都是每次注册时的 i 副本。想让 defer 读到最新值，传闭包：defer func() { fmt.Println(i) }()，闭包捕获的是变量本身。

defer 的方法值同理：defer f.Close() 中 f 在注册时就确定，之后给 f 重新赋值不影响 defer。接收者和普通参数一样在注册时固化，想延迟取值一律包闭包。', 'package main

import "fmt"

func main() {
	i := 0
	defer fmt.Println("注册时求值:", i) // 后执行，输出 0
	defer func() {
		fmt.Println("闭包读变量:", i) // 先执行，输出 10
	}()
	i = 10
}', '核心', '', 186 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'defer 参数在注册时求值');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'defer 修改命名返回值', '命名返回值让 defer 改结果', '函数声明了命名返回值后，defer 闭包可以读写这些变量，从而改变实际返回给调用方的值。典型应用：recover 后把 panic 转成 error 返回，或出错时给返回值追加信息。

原理是 return expr 实际分三步：先把 expr 赋给命名返回值，再执行 defer 链，最后返回——defer 拿到的就是最终要返回的那份数据。函数没用命名返回值时，defer 里改局部变量对调用方毫无影响。

这个技巧要克制使用，隐式修改返回值降低可读性，适合放在 recover、资源清理计数等横切逻辑里。', 'package main

import "fmt"

func divide(a, b int) (result int, err error) {
	defer func() {
		if r := recover(); r != nil {
			err = fmt.Errorf("捕获 panic: %v", r)
		}
	}()
	return a / b, nil
}

func main() {
	fmt.Println(divide(10, 2)) // 5 <nil>
	fmt.Println(divide(1, 0))  // 0 捕获 panic: ...
}', '核心', '', 187 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'defer 修改命名返回值');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'defer 在循环里的内存隐患', '循环内 defer 积压资源句柄', 'defer 是函数级的：在循环体内写 defer f.Close()，所有 defer 要等整个函数返回才执行。循环一万次就积压一万个未关闭的文件句柄和 defer 记录，可能耗尽 fd 或撑大内存。

正确做法是把循环体抽成小函数，每次迭代调用，defer 随小函数返回立即执行；或者在迭代末尾显式 Close 并做好错误处理。

Go 1.14 起开放编码（open-coded）defer 把单次 defer 开销降到约 1ns，性能不再是问题，但"资源释放时机是函数返回"这个语义没变，长函数+大循环里依然要注意。', '', '进阶', '', 188 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'defer 在循环里的内存隐患');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'recover 只在 defer 里生效', '不在 defer 里调用返回 nil', 'recover() 只有在 defer 的函数体中直接调用才能捕获 panic：返回传给 panic 的值并终止栈展开；在普通代码里调用返回 nil，在 defer 调用的其他函数里间接调用也返回 nil——必须直接写在 defer 的匿名函数里。

recover 后函数不再执行 panic 点之后的代码，而是从 defer 所在函数正常返回。一条 defer 链上有一个 recover 成功，panic 即停止。

想拿完整现场配合 debug.PrintStack()。恢复后记得给命名返回值赋错误，否则调用方拿到零值却不知出过错。', 'package main

import "fmt"

func safe() (msg string) {
	defer func() {
		if r := recover(); r != nil {
			msg = fmt.Sprintf("恢复了: %v", r)
		}
	}()
	panic("boom")
}

func main() {
	fmt.Println(safe())     // 恢复了: boom
	fmt.Println(recover())  // <nil>：不在 defer 中调用无效
	fmt.Println("程序正常结束")
}', '核心', '', 189 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'recover 只在 defer 里生效');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '跨 goroutine 的 panic 无法捕获', '每个 goroutine 自己 recover', 'panic 只在发生的 goroutine 里展开栈并执行 defer，其他 goroutine 的 recover 管不到。子 goroutine 的 panic 没 recover，进程照样崩，哪怕 main 里写了 recover。

所以每个 goroutine 入口如果可能 panic，都要自己 defer recover，可封装 goSafe(fn) 统一记日志。

errgroup 自动 recover 子任务 panic 转成 error；HTTP 框架的 recovery 中间件同理：请求 goroutine 顶部 defer recover，panic 变 500。', '', '并发', '', 190 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '跨 goroutine 的 panic 无法捕获');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'panic 与 error 的使用边界', '可预期用 error，bug 用 panic', 'Go 的惯例：可预期的失败（网络错误、文件不存在、参数非法）用 error 返回，让调用方决定怎么处理；panic 留给程序员的 bug（数组越界、nil 解引用）和真正无法继续的状态。

库代码几乎不该 panic，因为剥夺了调用方的选择权。公认的例外是 MustXxx 风格便捷函数（regexp.MustCompile、template.Must），用于初始化阶段快速失败。

recover 也不该用来实现业务逻辑跳转——用异常做控制流会让代码难以推理，还会绕过 defer 的正常清理顺序。', '', '核心', '', 191 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'panic 与 error 的使用边界');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '指针不允许算术运算', '没有指针加减，换来内存安全', 'Go 的指针只能：取地址 &、解引用 *、与 nil 比较、通过指针读写值。禁止指针加减（p+1）、禁止指针相减求距离、禁止把整数强转成指针——这些 C 风格的玩法被刻意移除，换来内存安全和 GC 精确扫描。

需要"指针运算"的场景：遍历切片用下标；操作内存布局用 unsafe.Pointer 配合 uintptr（有严格规则）；解析二进制用 encoding/binary。

nil 指针解引用会 panic，这是运行时检查而非编译错误，所以公开 API 收到指针参数要想清楚 nil 的语义。', '', '核心', '', 192 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '指针不允许算术运算');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '指针传参与修改原值', '传指针改值，改指针要二级', 'Go 函数参数一律按值传递，传指针传的也是"指针的值"——一份地址拷贝，但它指向同一块内存，所以 *p = x 能改到调用方的变量。

常见误解是函数内 p = &other 能改变调用方的指针变量，其实改的只是形参副本；要改指针本身需要二级指针 **T，或返回新指针由调用方接收。

大结构体传指针避免整体拷贝；小结构体（几个字节）传值反而可能更快，因为少了间接寻址还可能避免逃逸。切片、map、channel 本身就是描述符，传值就能改内容，不需要再套一层指针。', 'package main

import "fmt"

func changeValue(p *int) {
	*p = 100 // 修改指向的值，调用方可见
}

func changePointer(p *int) {
	n := 999
	p = &n // 只改了形参副本，调用方无感知
}

func main() {
	x := 1
	changeValue(&x)
	fmt.Println(x) // 100
	changePointer(&x)
	fmt.Println(x) // 还是 100
}', '核心', '', 193 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '指针传参与修改原值');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '数组赋值是整体拷贝', '数组长度是类型的一部分', 'Go 的数组是值类型：[3]int 是包含 3 个 int 的完整值，赋值和传参都整体复制。func f(a [3]int) 修改形参不影响调用方；a2 := a1 之后改 a2[0] 也不影响 a1。

数组长度是类型的一部分，[3]int 和 [4]int 是不同类型，不能互相赋值——这也是数组很少出现在 API 里的原因，长度写死太不灵活。

数组的真正价值：作为切片的底层存储、作为 map 的值类型（[16]byte 做 key 无额外分配）、编译期确定大小的场景。数组可比较（元素可比时）、可作 map key，切片都不行。', '', '集合', '', 194 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '数组赋值是整体拷贝');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '切片的底层数组与三要素', 'ptr、len、cap 三字段定行为', '切片是数组的"视图"，内部结构是 slice header 三个字段：指向底层数组的指针、len（当前长度）、cap（从指针位置到底层数组末尾的容量）。len(s) 和 cap(s) 读的就是这两个数。

切片按值传递，复制切片只是复制这三个字段，底层数组共享——这是大量切片陷阱的总根源。

切片的零值是 nil，len/cap 都是 0，不能按下标访问但可以 append。make([]int, 5, 10) 创建时底层数组已按零值初始化。理解 slice header 是理解 append 扩容、截取共享、参数传递行为的前提。', '', '集合', '', 195 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '切片的底层数组与三要素');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'append 的扩容规律', '必须接住返回值，容量按需增长', 'append 在 cap 足够时原地追加（len+1），不够时分配更大的底层数组、拷贝旧数据、返回新切片——所以必须写 s = append(s, x)，丢弃返回值会丢失扩容后的新数组。

扩容策略（当前版本）：小切片容量翻倍，大切片（阈值 256 个元素附近）按 1.25 倍左右平滑增长，再按内存 size class 取整，所以实际 cap 常比"2 倍"大。

扩容使新旧切片指向不同数组，扩容前的旧视图看不到新写入的数据，共享关系就此断裂。预判容量时用 make([]T, 0, n) 预分配，既省分配又保住共享预期。', 'package main

import "fmt"

func main() {
	var s []int
	prevCap := 0
	for i := 0; i < 20; i++ {
		s = append(s, i)
		if cap(s) != prevCap {
			fmt.Printf("len=%2d cap %d -> %d\n", len(s), prevCap, cap(s))
			prevCap = cap(s)
		}
	}
}', '集合', '', 196 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'append 的扩容规律');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '切片截取共享底层数组', '截取不复制，改 sub 动原串', 's[1:4] 得到的新切片与原切片共享底层数组，改 s2[0] 就是改 s[1]。截取不复制数据，代价是：只要小切片还活着，整个底层数组都不能被 GC——对 10 万元素的切片取前 10 个返回，会造成大数组内存滞留。

截取还继承容量：s[1:4] 的 cap 是 cap(s)-1，对它 append 可能写穿原切片后面的元素。

需要独立数据时用 copy 到新切片、append([]T(nil), sub...) 或 slices.Clone。跨函数返回切片时尤其要想清楚谁拥有底层数组，这个特性可被利用也可能造成诡异 bug。', 'package main

import "fmt"

func main() {
	s := []int{0, 1, 2, 3, 4, 5}
	sub := s[1:4] // 共享底层数组
	sub[0] = 99
	fmt.Println(s) // [0 99 2 3 4 5]

	sub = append(sub, 100) // cap 足够，覆盖 s[4]
	fmt.Println(s) // [0 99 2 3 100 5]

	clone := append([]int(nil), s[1:4]...) // 独立副本
	clone[0] = -1
	fmt.Println(s[1], clone[0]) // 99 -1
}', '集合', '', 197 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '切片截取共享底层数组');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'nil 切片与空切片', '读写都安全，JSON 输出不同', 'var s []int 得到 nil 切片：s == nil 为 true，len 和 cap 都是 0；make([]int, 0) 或 []int{} 是空切片：非 nil 但长度同样为 0。

两者绝大多数操作等价：append、range、len、cap 都正常，append 到 nil 切片从零分配。差异：json.Marshal 时 nil 输出 null 而空切片输出 []；DeepEqual 判不等；检查 nil 的 API 行为不同。

经验法则：对外返回用空切片而非 nil（除非想表达 null 语义），判空统一用 len(s) == 0 而不是 == nil。', 'package main

import (
	"encoding/json"
	"fmt"
)

func main() {
	var a []int         // nil 切片
	b := make([]int, 0) // 空切片
	c := []int{}

	fmt.Println(a == nil, b == nil, c == nil) // true false false
	fmt.Println(len(a), cap(a))               // 0 0

	a = append(a, 1) // nil 切片可以直接 append
	fmt.Println(a)

	ja, _ := json.Marshal([]int{})
	jb, _ := json.Marshal([]int(nil))
	fmt.Println(string(ja), string(jb)) // [] null
}', '集合', '', 198 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'nil 切片与空切片');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '用三段切片表达式保护容量', 's[low:high:max] 封顶容量防写穿', '完整切片表达式 s[low:high:max] 除了指定截取范围，还把新切片的容量强制设为 max-low，而不是默认的 cap(s)-low。

经典用途是防止 append 写穿：sub := s[1:4:4] 的 cap 只有 3，对 sub append 必然触发重新分配，原切片 s 的后续元素绝对安全。标准库返回共享数据时就常用这种"封顶"写法保护调用方。

约束是 0 <= low <= high <= max <= cap(s)，max 超过 cap 会 panic。类似防护还有 slices.Clip（Go 1.21），把 len 之后的多余容量清掉。', '', '集合', '', 199 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '用三段切片表达式保护容量');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'map 遍历顺序为什么是随机的', '刻意随机，排序要先收集键', 'Go 刻意让 map 的 range 顺序随机化：每次遍历从随机桶、随机偏移开始。这是防御性设计——防止开发者依赖某种顺序写代码，实现一变就崩。

所以"排序后输出 map"必须先把 key 收集到切片再 sort；随机性还意味着测试里不能直接比较两次遍历的输出。

需要有序遍历的固定套路：keys 收集 → slices.Sort(keys) → 按 keys 取值。注意 range 拿到的键值都是拷贝，改值要写 map[k] = newVal，改迭代变量无效。', 'package main

import (
	"fmt"
	"slices"
)

func main() {
	m := map[string]int{"b": 2, "a": 1, "c": 3}
	for i := 0; i < 3; i++ {
		for k := range m {
			fmt.Print(k, " ")
		}
		fmt.Println()
	}

	keys := make([]string, 0, len(m))
	for k := range m {
		keys = append(keys, k)
	}
	slices.Sort(keys)
	fmt.Println(keys) // [a b c]，顺序稳定
}', '集合', '', 200 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'map 遍历顺序为什么是随机的');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'map 取值的 comma-ok 模式', '两值读取区分不存在与零值', 'map 取值 v := m[k] 在键不存在时返回值的零值，带来歧义：m["a"] 返回 0，到底是没这个键还是值就是 0？两值形式 v, ok := m[k] 用 ok 区分，ok 为 false 表示键不存在。

delete 删除不存在的键不报错；插入更新都是 m[k] = v。惯用法 if v, ok := m[k]; ok { ... }。map[string]struct{} 当集合用时 ok 就是"是否包含"。

注意 m[k] 不可寻址：不能 &m[k]，也不能对结构体值的字段直接赋值（m[k].x = 1 编译错误），因为扩容会搬迁数据；但 m[k]++ 是合法的赋值简写。', '', '集合', '', 201 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'map 取值的 comma-ok 模式');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'nil map 读不 panic 写 panic', '读安全写 panic 的不对称', 'var m map[string]int 声明的 nil map：读 m["k"] 返回零值、range 零次迭代、len 为 0、delete 静默无事——全部正常；唯独写操作 m["k"] = 1 会 panic: assignment to entry in nil map。

它类似 nil 切片，但切片 append 能自愈，map 没这种操作，写必崩。

防御：工厂函数务必 make 初始化；结构体的 map 字段在构造函数里初始化；往外部传入的 map 写之前先判 nil。json.Unmarshal 到 nil map 字段会自动分配，算例外。', 'package main

import "fmt"

func main() {
	var m map[string]int

	fmt.Println(m["不存在"], len(m)) // 0 0，读取安全
	for range m {                     // 零次迭代
	}
	delete(m, "x") // 删除也安全

	m = make(map[string]int)
	m["k"] = 1
	fmt.Println(m)

	// var bad map[string]int
	// bad["k"] = 1 // panic: assignment to entry in nil map
}', '集合', '', 202 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'nil map 读不 panic 写 panic');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'map 并发读写直接 fatal', '并发读写直接进程崩溃', '内置 map 不是并发安全的，但 Go 对它的保护比一般数据竞争更狠：运行时检测到并发读写直接 fatal error: concurrent map read and map write，进程崩溃且无法 recover——刻意如此，防止你在不知不觉间依赖未定义行为。

检测基于写标志位，不是每次都查，所以是"可能触发"而非保证触发：测试通过不代表没问题，要跑 go test -race。

方案有三：sync.RWMutex 包裹（常规选择）；sync.Map（读多写少、键集合相对固定）；分片锁 sharded map（高并发热点）。初始化后纯并发只读是安全的。', '', '并发', '', 203 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'map 并发读写直接 fatal');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'delete 不释放 map 内存', 'delete 只标记不缩容', 'delete(m, k) 只是把桶里的槽位标记为空，map 的桶数组不会缩容——即使删光所有元素，占用的内存也基本不还给运行时。对"先暴涨后回落"的缓存型 map，这会形成内存高原。

应对：能预估上限就控制规模；确实需要释放时定期重建 map（new 一个把存活键拷过去，旧的交给 GC）；或改用带过期、分代的小 map 组合。

Go 1.24 起 map 底层换成 Swiss Table，删除与内存行为有改善，但"delete 不缩容"的总体认知依然成立。排查这类问题时，heap profile 里桶内存算在持有 map 的对象上。', '', '集合', '', 204 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'delete 不释放 map 内存');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'hmap 与 bmap：map 的底层', '桶结构、溢出链与哈希种子', 'Go 1.24 之前的 map 实现：hmap 是头部结构，含 count（元素数）、buckets（桶数组指针）、B（桶数的对数，共 2^B 个桶）、hash0（哈希种子）等；每个桶 bmap 存 8 个键值对，tophash 数组存哈希高 8 位用于快速过滤，溢出桶链表处理冲突。

查找流程：哈希值定位桶 → tophash 比对 → 逐个比较键。迭代器按桶顺序扫描，配合随机起点实现遍历乱序。

key 或 value 超过 128 字节时桶里存指针而非内联值，避免大对象拷贝。了解这些有助于理解：为什么清空 map 内存不降、为什么迭代中插入的元素可能看不到。', '', '进阶', '', 205 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'hmap 与 bmap：map 的底层');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'map 的键必须是可比较类型', '键必须 comparable，NaN 有坑', 'map 的键类型必须可比较：布尔、数值、字符串、指针、channel、元素可比的数组、字段全可比的结构体、动态值可比的接口都行；切片、map、函数三类不可比，做键直接编译报错。

浮点数能做键但要小心 NaN：NaN != NaN，用 NaN 做键插入后永远查不回来，还会越积越多。

接口作键时，存入不可比的动态值（比如把 []int 塞进 any 当键）运行时才 panic。复合键常见写法是把多个字段组成结构体：map[Point]string。值类型不受限制。', '', '集合', '', 206 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'map 的键必须是可比较类型');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '嵌入字段的方法提升', '嵌入带来方法的语法糖委托', '结构体嵌入（匿名字段）把内嵌类型的方法"提升"到外层：type Server struct { *http.Server } 让 Server 直接拥有内嵌对象的全部方法，可以 s.ListenAndServe()。

提升规则：外层没有同名方法时，内嵌类型的方法进入外层方法集；嵌入指针类型时指针和值的方法都提升；嵌入值类型时，指针方法集在外层取地址后也可用。

访问内嵌字段用类型名作字段名：s.Server。这是"组合优于继承"的 Go 表达：没有 super、没有继承多态，只是语法糖式委托，内嵌类型的方法里接收者仍指向内嵌对象自己。', 'package main

import "fmt"

type Logger struct {
	Prefix string
}

func (l Logger) Log(msg string) {
	fmt.Println(l.Prefix, msg)
}

type Service struct {
	Logger // 嵌入值类型
	Name   string
}

func main() {
	s := Service{Logger: Logger{"[svc]"}, Name: "user"}
	s.Log("启动")        // Log 从 Logger 提升而来
	fmt.Println(s.Prefix) // 字段也提升
}', '进阶', '', 207 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '嵌入字段的方法提升');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '嵌入同名字段会歧义', '同名冲突按深度裁决', '嵌入多个类型时，如果它们有同名字段或方法，外层直接访问会产生歧义：编译器报 ambiguous selector 错误，必须显式写 s.A.X 消歧。

裁决规则：外层自己定义的字段/方法优先于嵌入提升的；浅层嵌入优先于深层——s 自己的 X 赢过 s.A.X，s.A.X 赢过 s.A.B.X；同深度冲突才报歧义。而且歧义只在实际访问时才报错，不访问不报错。

方法提升同理：外层定义同名方法就"遮蔽"内嵌的，可用来定制行为。嵌入接口时，接口方法被提升，常用于给结构体挂一个可替换的实现。', '', '进阶', '', 208 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '嵌入同名字段会歧义');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '方法集决定接口的实现', '指针类型方法集是全集', '方法集规则：值类型 T 的方法集只含值接收者方法；指针类型 *T 的方法集包含值接收者和指针接收者全部方法。

因此 var i I = T{} 要求 I 的方法全在 T 的值方法集里，而 *T 永远满足 T 能满足的任何接口。经典编译错误：T 用指针接收者实现了接口，却拿 T 的值赋给接口变量——报 does not implement。

另一个坑：map、切片元素取出来不可寻址，调不了指针接收者方法（m[k].PtrMethod() 编译失败）。经验：一个类型的方法要么全用指针接收者、要么全用值接收者，混用容易在接口处翻车。', '', '进阶', '', 209 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '方法集决定接口的实现');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '用反射读取 struct tag', 'Get 与 Lookup 读标签元数据', '字段标签是写在字段声明后反引号里的元数据，格式约定为 key:"value" 对，多个用空格分隔，如 json:"name,omitempty" db:"user_name"。

读取：t := reflect.TypeOf(x)，field, _ := t.FieldByName("Name")，field.Tag.Get("json") 取值，Lookup 区分"没写"和"空值"。

tag 本质是字符串，格式写错（如少引号）不报错但取不到值，go vet 会检查。encoding/json、ORM、validator 全靠这套机制。', 'package main

import (
	"fmt"
	"reflect"
)

type User struct {
	Name string `json:"name" db:"user_name"`
	Age  int    `json:"age,omitempty"`
}

func main() {
	t := reflect.TypeOf(User{})
	for i := 0; i < t.NumField(); i++ {
		f := t.Field(i)
		fmt.Printf("%s json=%q db=%q\n",
			f.Name, f.Tag.Get("json"), f.Tag.Get("db"))
	}
	f, _ := t.FieldByName("Age")
	v, ok := f.Tag.Lookup("json")
	fmt.Println(v, ok) // age,omitempty true
}', '进阶', '', 210 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '用反射读取 struct tag');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '接口值的动态类型与动态值', '接口值 = 类型字 + 数据字', '接口值是两个字宽的结构：动态类型（含类型信息和方法表的指针）+ 动态值（数据指针）。var r io.Reader = os.Stdin 后，r 的动态类型是 *os.File，动态值是文件指针，%T 打印的就是动态类型。

动态类型决定方法分发和断言结果；动态值参与 == 比较：两个接口相等要求动态类型相同且动态值相等，动态值不可比时 == 直接 panic。

接口赋值给接口只是复制这对指针，不发生底层数据拷贝。理解二元结构后，nil 接口陷阱、断言行为、接口比较 panic 全都能推导出来。', 'package main

import "fmt"

func main() {
	var i any = 42
	fmt.Printf("类型 %T 值 %v\n", i, i)

	i = "hello"
	fmt.Printf("类型 %T 值 %v\n", i, i)

	var a, b any = 1, 1
	fmt.Println(a == b) // true：类型和值都相同

	// var c any = []int{1}
	// fmt.Println(c == c) // panic：动态值切片不可比较
}', '进阶', '', 211 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '接口值的动态类型与动态值');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'nil 接口与含 nil 指针的接口', '动态类型非空的接口不为 nil', 'nil 接口是动态类型和动态值都为 nil 的接口；而 var p *MyErr = nil; var err error = p 得到的接口，动态类型是 *MyErr、动态值是 nil——它不是 nil 接口，err != nil 为 true！这是 Go 最著名的陷阱。

典型踩坑：函数返回 error，内部 return 一个 nil 的具体错误指针，调用方判断 err != nil 永远成立。

规避：成功路径显式 return nil，别把具体类型的 nil 值直接返回。fmt 打印这种接口输出 <nil> 但判等不为 nil，调试时极具迷惑性。', '', '进阶', '', 212 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'nil 接口与含 nil 指针的接口');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '小接口组合成大接口', '消费方定义小接口，组合成大接口', 'Go 接口可以嵌入其他接口做组合：io.ReadWriter 就是 Reader + Writer，io.ReadWriteCloser 再加 Closer。标准库把接口切得极小（Reader、Writer、Stringer 都是单方法），需要时组合使用，实现方很容易满足局部需求。

设计自己的接口也遵循"越小越好"：参数用最小接口（只依赖需要的那一个方法），返回时用具体类型而非接口（除非确实是多实现抽象）。

接口组合在编译期静态检查，组合接口的方法集是去重后的并集。这种"消费方定义接口"的风格与"提供方定义大接口"相反，是 Go 解耦的关键手法。', '', '核心', '', 213 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '小接口组合成大接口');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '类型断言请用 comma-ok', '单值断言 panic，双值更安全', 'v := i.(T) 单值断言在 i 的动态类型不是 T 时直接 panic；v, ok := i.(T) 双值形式失败时 ok 为 false、v 是 T 的零值，不 panic。

断言到接口类型同理：w.(io.Reader) 判断动态类型是否实现 Reader。对 nil 接口断言必失败。

高频错误是处理 json.Unmarshal 到 any 的结果时用单值断言——解出来是 map[string]any、float64、string、bool、[]any、nil 六种，用 comma-ok 或 type switch 逐层取。断言是 O(1) 类型字比较，不是反射。', '', '核心', '', 214 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '类型断言请用 comma-ok');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'type switch 的匹配规则', 'case 顺序决定匹配优先级', 'switch v := i.(type) 按 case 列出的类型逐个匹配接口的动态类型，命中后 v 的类型就是该 case 的类型（多类型 case 如 case int, string: 中 v 仍是原接口类型）。case nil 匹配 nil 接口。

匹配顺序从上到下、先中先得，所以具体类型放前面、接口类型放后面——比如 case *MyError 要在 case error 之前，否则永远被 error 截胡。

type switch 只对"接口断言"有效，case 里写不实现该接口的具体类型会编译错误。处理 json 解码结果、事件分发时，它是最清晰的写法。', 'package main

import "fmt"

func describe(i any) string {
	switch v := i.(type) {
	case nil:
		return "nil"
	case int:
		return fmt.Sprintf("整数 %d", v)
	case string:
		return fmt.Sprintf("字符串 %q", v)
	case fmt.Stringer:
		return "实现了 Stringer: " + v.String()
	default:
		return fmt.Sprintf("未知类型 %T", v)
	}
}

func main() {
	fmt.Println(describe(nil))
	fmt.Println(describe(42))
	fmt.Println(describe("hi"))
	fmt.Println(describe(3.14))
}', '核心', '', 215 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'type switch 的匹配规则');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '空接口 any 的类型擦除成本', '装箱有成本，边界处再用 any', 'any（即 interface{}）不含任何方法，任何值都能装进去，但装箱有成本：非指针值要逃逸到堆上分配（小整数有 staticuint64s 缓存例外），接口方法调用是间接跳转，类型信息要靠断言/反射取回，编译器无法内联优化。

把 []int 转成 []any 必须逐元素装箱，开销是 O(n) 次分配，热路径上要避免。

any 合理的用途：json 动态解码、异构配置、log 参数这类真正类型不定的边界。能用泛型表达"任意类型的容器/函数"时优先泛型，类型安全且零装箱。map[string]any 方便但牺牲类型检查，大项目中应收敛在边界层。', '', '进阶', '', 216 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '空接口 any 的类型擦除成本');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'reflect.TypeOf 与 ValueOf 的分工', 'Type 描述类型，Value 操作值', 'reflect.TypeOf(i) 返回接口的动态类型（reflect.Type），提供 Name、Kind、NumField、Method 等元信息；reflect.ValueOf(i) 返回动态值的反射表示（reflect.Value），能读值、满足条件时改值。

两者都从接口值出发，反射拿到的是动态类型而非"静态类型"。v.Type()、v.Interface() 可互转回 any。

reflect.Value 的零值（var v reflect.Value）无效，IsValid() 为 false，对它操作会 panic，链式反射时先判有效性。', 'package main

import (
	"fmt"
	"reflect"
)

func main() {
	x := 3.14
	t := reflect.TypeOf(x)
	v := reflect.ValueOf(x)

	fmt.Println(t.Name(), t.Kind()) // float64 float64
	fmt.Println(v.Float())          // 3.14
	fmt.Println(v.Type() == t)      // true

	var i any = "str"
	fmt.Println(reflect.TypeOf(i)) // string
}', '进阶', '', 217 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'reflect.TypeOf 与 ValueOf 的分工');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'reflect.Kind 与 Type 的区别', 'Kind 回答种类，Type 回答具体', 'Kind 是类型的"种类"枚举：Int、String、Struct、Slice、Ptr、Interface 等二十多个值，回答"这是哪一类东西"；Type 是完整类型描述，回答"这具体是什么类型"。

type MyInt int 的 Kind 是 Int 但 Type 是 main.MyInt——自定义类型 Kind 不变、Type 不同。

反射代码分支时通常先 switch v.Kind()，再对 Struct 取字段、对 Slice 取元素。常见坑：拿到 Ptr 要先 Elem() 解引用再判断底层 Kind；接口值要先取动态值。Kind 集合有限，这是反射能写出通用代码的基础。', '', '进阶', '', 218 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'reflect.Kind 与 Type 的区别');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '反射改值需要 CanSet', '指针 + Elem 才能 Set', 'reflect.ValueOf(x) 拿到的是 x 副本的反射，对它 SetXxx 会 panic，因为副本不可寻址。要改原值必须传指针：v := reflect.ValueOf(&x)，先 v.Elem() 解引用得到可设置的 Value，再 SetInt(42)。

判断标准是 CanSet()：可寻址且字段可导出才为 true。结构体的未导出字段即使通过指针拿到也不能 Set（unsafe 除外），这是反射也绕不过的可见性规则。

Set 系列有 SetInt/SetFloat/SetString/SetBool/Set 等，类型不匹配会 panic，先用 Kind 校验目标类型。', 'package main

import (
	"fmt"
	"reflect"
)

func setName(obj any, name string) error {
	v := reflect.ValueOf(obj)
	if v.Kind() != reflect.Ptr || v.IsNil() {
		return fmt.Errorf("需要非空指针")
	}
	f := v.Elem().FieldByName("Name")
	if !f.IsValid() || !f.CanSet() {
		return fmt.Errorf("字段不存在或不可设置")
	}
	f.SetString(name)
	return nil
}

func main() {
	type User struct{ Name string }
	u := User{}
	fmt.Println(setName(&u, "小明"))
	fmt.Println(u.Name) // 小明
}', '进阶', '', 219 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '反射改值需要 CanSet');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '反射遍历结构体字段实战', 'Type 拿元信息，Value 拿值', '套路：v := reflect.ValueOf(x)，指针先 Elem()；确认 Kind 是 Struct 后，t.Field(i) 拿 StructField（Name、Tag、Type），v.Field(i) 拿值。

IsExported() 判断导出性，未导出字段只能读元信息，不能 Interface()。

嵌套结构对每个字段值再判 Kind 递归。这套流程就是 json.Marshal、validator 的骨架。性能敏感处缓存 Type 解析结果。', 'package main

import (
	"fmt"
	"reflect"
)

func dump(x any) {
	v := reflect.ValueOf(x)
	if v.Kind() == reflect.Ptr {
		v = v.Elem()
	}
	t := v.Type()
	for i := 0; i < t.NumField(); i++ {
		f, val := t.Field(i), v.Field(i)
		fmt.Printf("%s %s = %v (导出:%v)\n",
			f.Name, f.Type, val, f.IsExported())
	}
}

func main() {
	type Config struct {
		Host string
		Port int
		key  string
	}
	dump(Config{Host: "localhost", Port: 8080, key: "s3cret"})
}', '进阶', '', 220 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '反射遍历结构体字段实战');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '类型参数与约束的写法', '方括号声明，调用处可推断', '泛型函数在函数名后用方括号声明类型参数：func Max[T cmp.Ordered](a, b T) T。调用时类型参数一般由实参推断，Max(1, 2) 不用手写 [int]。

约束是接口类型：any 无约束，comparable 可比较，cmp.Ordered 可排序。多个参数逗号分隔：[K comparable, V any]。

泛型类型（type Stack[T any] struct）同理。类型参数在函数体内当普通类型用，但只能做约束允许的操作：Ordered 才能用 <。', 'package main

import (
	"cmp"
	"fmt"
)

func Max[T cmp.Ordered](a, b T) T {
	if a > b {
		return a
	}
	return b
}

func Map[E any, R any](s []E, f func(E) R) []R {
	out := make([]R, len(s))
	for i, v := range s {
		out[i] = f(v)
	}
	return out
}

func main() {
	fmt.Println(Max(3, 7), Max("a", "b"))
	fmt.Println(Map([]int{1, 2, 3}, func(x int) string {
		return fmt.Sprint(x * 10)
	}))
}', '进阶', '', 221 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '类型参数与约束的写法');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '用 ~ 书写近似类型约束', '~int 接受自定义底层类型', '约束接口里的类型元素默认要求"类型完全相同"：写 int 就只接受 int，自定义的 type MyInt int 不满足。加 ~ 前缀表示底层类型匹配：~int 接受 int 及所有底层是 int 的定义类型。

标准库 cmp.Ordered 就是 ~int | ~string | ~float64 | ... 的组合。~ 让泛型函数对用户的自定义类型也生效，比如给自定义的 MyDuration 排序。

约束接口还可以嵌入其他约束（交集）和方法（要求实现）；竖线 | 是并集，表示"或"。注意 ~ 后面必须跟具体类型，不能是接口或类型参数。', '', '进阶', '', 222 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '用 ~ 书写近似类型约束');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '泛型的类型推断规则', '从实参推，推不出就显式写', '调用泛型函数时编译器做类型推断：从普通参数的类型推类型参数（Max(1, 2) 推出 T=int），部分场景还能从赋值目标或约束推。

推断失败的常见场景：类型参数只出现在返回值里（func Zero[T any]() T 必须显式写 Zero[int]()）；实参是 nil 或未类型化常量时需要帮助。可以只写前几个类型参数，剩余交给编译器。

推断基于实参的静态类型，不做接口动态类型的推断。推断发生在编译期，失败就是编译错误，对运行时性能零影响。', '', '进阶', '', 223 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '泛型的类型推断规则');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '方法上不能声明类型参数', '方法不能有自己的类型参数', 'Go 规定：方法不能引入自己的类型参数，只有函数和类型可以。func (s Stack[T]) Push(v T) 合法（T 来自类型声明），但 func (c *Client) Get[T any](url string) T 编译报错。

这是刻意的取舍：方法级类型参数会让接口满足关系的判断复杂化，且与动态分发存在根本矛盾。

绕行方案：把泛型逻辑做成包级函数，方法只做薄封装；或给类型本身加类型参数（type Getter[T any] struct）。标准库 slices、maps 全是包级函数，正是这个限制的体现。', '', '进阶', '', 224 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '方法上不能声明类型参数');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'range 迭代的是值拷贝', '迭代变量是副本，改下标才生效', 'for i, v := range s 中，v 是元素的拷贝，改 v 不影响 s——要修改必须写 s[i] = newV。这是新手最常踩的坑之一。

range 表达式（s 本身）在循环开始时只求值一次：range 一个函数调用，该函数只执行一次；循环体内对 s 重新赋值也不影响迭代（迭代的是开始时的 header 副本）。

range 切片时拷贝的是 slice header，迭代期间底层数组被别的 goroutine 改仍是数据竞争。range map 时 v 同样是拷贝，迭代中删除键安全（未访问的键可能不再出现），插入键则可能看到也可能看不到。', 'package main

import "fmt"

func main() {
	nums := []int{1, 2, 3}
	for _, v := range nums {
		v *= 10 // 只改副本
	}
	fmt.Println(nums) // [1 2 3]

	for i := range nums {
		nums[i] *= 10 // 通过下标改原切片
	}
	fmt.Println(nums) // [10 20 30]

	calls := 0
	f := func() []int { calls++; return []int{1} }
	for range f() {
	}
	fmt.Println("f 调用次数:", calls) // 1
}', '核心', '', 225 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'range 迭代的是值拷贝');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Go 1.22 循环变量语义变化', '每迭代新建变量，闭包不再踩坑', 'Go 1.21 及之前，for i, v := range 的 i、v 在整个循环中只创建一次，每次迭代复用——goroutine 或 defer 捕获它们时拿到的是循环结束后的最终值，无数并发 bug 由此产生，经典防御写法是循环开头 v := v。

Go 1.22 起，每次迭代都创建新的 i、v，闭包捕获各自独立，不再需要 v := v。该改动按 go.mod 的 go 版本生效：go 1.22 以下的模块仍用旧语义，保证兼容。三段式 for i := 0 的 i 也同样改为每迭代新建。

升级老项目后可以全局搜索删掉 v := v 这种防御性拷贝。', '', '核心', '', 226 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'Go 1.22 循环变量语义变化');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'range 字符串得到的是 rune', '下标是字节位置，值是 rune', 'for i, r := range s 遍历字符串时，i 是该 rune 的起始字节下标（不是第几个字符），r 是解码出的 rune；非法 UTF-8 字节产生 U+FFFD 且每次前进 1 字节。所以 "中a文" 的迭代下标是 0、3、4。

想要字符序号就单独计数；想要码点切片就显式转换：for i, r := range []rune(s)。反过来，for i := 0; i < len(s); i++ 按字节遍历，处理的是原始编码。

删除或替换字符串中的字符，常见套路是 range 收集到 strings.Builder 或 []rune，因为字符串不可变，不能原地修改。', '', '字符串', '', 227 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'range 字符串得到的是 rune');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'new 与 make 的分工', '零值不可用的类型才需要 make', 'new(T) 分配零值的 T 并返回 *T，对任何类型可用，但实际很少用——var p T 再取地址更常见。

make(T, ...) 只用于切片、map、channel 三种引用类型，返回初始化好的 T 值（不是指针）：make([]int, 5, 10) 创建底层数组并填好 slice header；make(map) 初始化内部结构；make(chan int, 3) 创建带缓冲的 channel。

为什么这三种特殊？因为它们的零值不可用（nil map 写会 panic、nil channel 永远阻塞），必须用 make 完成"分配底层结构"这一步。', '', '核心', '', 228 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'new 与 make 的分工');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '零值可用：让类型开箱即用', '声明即可用的类型设计', 'Go 的每个类型都有零值：数值 0、字符串 ""、布尔 false、指针/map/切片/channel/函数/接口 nil、结构体逐字段零值。设计良好的类型应该"零值即可用"：var buf bytes.Buffer 直接能写，var mu sync.Mutex 直接能锁，var s []int 直接能 append。

实现零值可用的关键：内部状态延迟初始化（如 sync.Once 用原子 0/1 表示完成）、map 字段在写入前检查并 make、方法对 nil 接收者做防御。

反例是必须调 New 才能用的类型——零值可用省去构造样板，库更易用。', '', '核心', '', 229 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '零值可用：让类型开箱即用');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '包级变量的初始化顺序', '依赖优先，再按声明顺序', '一个包内，包级变量按依赖关系初始化：被依赖的先初始化，无依赖关系的按声明顺序。var a = b + 1; var b = 2 中 b 先算，a 得 3——编译器分析依赖图而不是简单按行号。

多文件时按文件名字典序逐文件处理（go 工具链行为，语言规范只保证依赖序）。变量全部初始化完成后才执行 init 函数。

所有包的初始化在 main 之前完成，沿 import 链从叶子包自底向上。理解这个顺序对排查"nil 指针在 init 阶段被使用"这类启动崩溃很关键。', 'package main

import "fmt"

var a = b + 1 // b 先初始化，a = 3
var b = 2

var c = initC()

func initC() int {
	fmt.Println("initC 执行")
	return 10
}

func init() {
	fmt.Println("init 执行, a =", a, "c =", c)
}

func main() {
	fmt.Println("main, a =", a, "b =", b, "c =", c)
}', '进阶', '', 230 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '包级变量的初始化顺序');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'init 函数的执行规则', '注册可做，业务初始化别放', 'init() 无参数无返回值，在包内所有变量初始化之后、main 之前自动执行，不能被显式调用。一个包可以有多个 init 函数（甚至同文件多个），按声明顺序执行；多个文件的 init 按文件名序。

init 的执行顺序沿 import 链：被导入的包先完整初始化。典型用途：注册驱动（_ "github.com/go-sql-driver/mysql"）、初始化包级状态、自检。

滥用 init 的坏处：隐式副作用让依赖关系不透明、无法控制顺序、错误只能用 panic 表达。经验法则：init 只做纯粹的注册和自检，业务初始化交给显式的 New/Run。', '', '进阶', '', 231 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'init 函数的执行规则');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'iota 计数器的用法', '逐行递增的枚举神器', 'iota 在 const 块中从 0 开始，每行递增 1，块结束重置。经典枚举：const ( A = iota; B; C ) 得 0、1、2——后续行省略表达式时自动复用上一行的表达式（含 iota）。

跳过值用 _ 占位；位掩码模式：const ( Read = 1 << iota; Write; Exec ) 得 1、2、4；还能参与任意表达式：iota*10、1 << (10*iota)。

注意 iota 按"行"计数而不是按常量个数——一行多个常量共享同一个 iota 值；跨 const 块不连续，每个块独立从 0 开始。', 'package main

import "fmt"

const (
	Sunday = iota // 0
	Monday        // 1
	Tuesday       // 2
)

const (
	_  = iota             // 跳过 0
	KB = 1 << (10 * iota) // 1 << 10
	MB                    // 1 << 20
	GB                    // 1 << 30
)

func main() {
	fmt.Println(Sunday, Monday, Tuesday) // 0 1 2
	fmt.Println(KB, MB, GB)              // 1024 1048576 1073741824
}', '核心', '', 232 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'iota 计数器的用法');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '无类型常量的精度与转换', '任意精度，用时才定型', 'Go 的常量默认是"无类型"的：42 是 untyped int，3.14 是 untyped float，只在被使用时才根据上下文获得类型。无类型常量以任意精度参与运算，const x = 1e100 * 1e100 也能编译（只要最终结果被使用时可表示）。

赋值时按目标类型检查溢出：var b int8 = 200 编译错误；const c = 200; var b int8 = c 同样报错——常量溢出在编译期检查。

混合运算时无类型常量向有类型值看齐：x + 1.0 中 1.0 转成 x 的类型。这个设计让字面量跨类型复用，也是高精度 pi 常量在使用时才截断的原因。', '', '进阶', '', 233 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '无类型常量的精度与转换');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '位运算与移位的实际用法', '六个位运算符的实战场景', 'Go 提供 & | ^ &^ << >> 六个位运算符：^ 是异或（不是幂），&^ 是"与或非"（清位专用：a &^ mask 把 mask 中为 1 的位清零）。移位右边可以是任意整数类型，左移溢出直接丢弃高位。

典型用法：权限位掩码（flags&PermRead != 0 判断）、乘除 2 的幂（x<<1、x>>2）、取低 n 位（x&0xFF）。交换变量用 a, b = b, a，别用异或花哨写法。

优先级上 &^ 与 * 同级，混合运算记得加括号。这些运算都是编译期就确定的简单指令，放心用。', '', '进阶', '', 234 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '位运算与移位的实际用法');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '类型转换与类型断言的分野', '编译期转换 vs 运行期断言', '类型转换 T(v) 用于：数值间转换（int(f) 截断小数）、字符串与 []byte/[]rune 互转、底层类型相同的定义类型互转、接口装箱。转换是编译期确定的，不合法直接编译错误。

类型断言 i.(T) 只用于接口值：检查动态类型并取出，运行期判定，失败 panic 或 ok=false。常见混淆点：string(65) 得到 "A"（rune 转字符串）而不是 "65"，数字转十进制字符串要用 strconv.Itoa。

any 装箱是隐式转换，取回必须断言；切片可转数组（Go 1.20 起 [4]int(slice)），长度不足会 panic。', '', '核心', '', 235 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '类型转换与类型断言的分野');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'go.sum 校验和防止篡改', '依赖哈希清单要提交版本库', 'go.sum 记录每个依赖模块每个版本的加密哈希（模块 zip 的哈希和 go.mod 的哈希），构建时校验下载内容是否与记录一致，防止中间人篡改或上游仓库被替换后代码悄悄变化。它应该提交进版本库，与 go.mod 配套。

go mod verify 校验本地模块缓存与 go.sum 一致。sum.golang.org 提供"某版本应该是什么哈希"的公信力，私有模块用 GOPRIVATE 跳过代理和校验。

go.sum 变大不代表依赖膨胀——它记录历史拉取过的所有版本哈希，go mod tidy 会修剪无用条目。', '', '工程', '', 236 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'go.sum 校验和防止篡改');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'go mod tidy 做了什么', '增删依赖并补全间接记录', 'go mod tidy 遍历整个模块的 import 图（含测试文件的导入），做三件事：补上缺失的依赖、删掉不再需要的依赖、按 go 指令版本补全间接依赖的显式记录（go 1.17+ 的模块图裁剪会在 go.mod 里列出全部间接依赖）。

它会同时修改 go.mod 和 go.sum 两个文件。注意 tidy 考虑所有构建标签下的导入（包括当前平台不编译的文件），所以别用它判断"这个依赖是不是只在 linux 用"。

CI 中常见检查是 tidy 后 git diff 为空，保证依赖声明与代码同步。大版本升级、删除包之后跑一遍 tidy 是标准动作。', '', '工程', '', 237 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'go mod tidy 做了什么');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '最小版本选择 MVS 算法', '用最低满足版本，结果可复现', 'MVS（Minimal Version Selection）是 Go 的依赖解析算法：每个模块声明它需要的最低版本，最终构建用满足所有要求的最小版本集合，而不是解析"最新兼容版"。

这带来可复现性——同样的 go.mod 在任何机器上解析结果一致，升级只在你明确要求时发生。go get pkg@1.2.3 提升某依赖，间接依赖按各自 go.mod 的要求取最大值（仍是"最小满足"）。

升级到最新补丁版用 go get -u=patch，全部升级到最新用 go get -u（谨慎）。理解 MVS 后就能解释"为什么我的依赖版本比预期低"：没人要求更高版本。', '', '工程', '', 238 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '最小版本选择 MVS 算法');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'replace 指令的正确用法', '本地联调好帮手，发布前要清理', 'replace 把某个模块路径的解析重定向到另一个版本或本地目录：replace example.com/mod => ../local/mod 用于本地联调未发布的改动；=> example.com/fork v1.2.3-fix 用于临时切换到 fork。

要点：replace 只在主模块生效，库作者写它对使用者无效；发布前去掉本地路径 replace，否则使用者构建失败。

长期保留 replace 容易掩盖版本问题。相关的 retract 指令让作者撤回问题版本，go get 会避开它。', '', '工程', '', 239 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'replace 指令的正确用法');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'go build 与 go run 的区别', 'build 产物可分发，run 图方便', 'go build 编译包并输出可执行文件（main 包）或仅做编译检查（非 main 包无输出），产物可分发。go run 编译到临时目录立即执行，适合本地快速验证，构建缓存让重复执行很快。

go build 常用旗标：-o 指定输出名；-ldflags 传链接参数；-tags 启用构建标签；-race 竞态检测（仅开发期）；-trimpath 去掉路径信息让二进制可复现。

多 main 文件时用 go build ./cmd/app 指定包路径而不是列文件。go install 编译并安装到 GOBIN。构建缓存基于内容哈希，go clean -cache 可清空。', '', '工程', '', 240 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'go build 与 go run 的区别');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'go vet 静态检查清单', '查「能编译但八成不对」的问题', 'go vet 做"很可能是错误"的静态检查：Printf 动词与参数类型不匹配、struct tag 格式错误、不可达代码、互斥锁被拷贝（copylocks）、循环变量被 goroutine 捕获（loopclosure，1.22 前高发）、未命名字段字面量等。

go test 会自动跑 vet 的核心子集，所以测试失败有时其实是 vet 报错。自定义检查可以写成 vet 插件，或用 golangci-lint 聚合几十种 linter。

vet 与编译器互补：编译器管类型正确，vet 管"能编译但八成不对"。把它挂到 CI 和 pre-commit，性价比极高。', '', '工程', '', 241 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'go vet 静态检查清单');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'ldflags 注入版本信息', '-X 构建期写入版本信息', '链接器旗标 -X importpath.name=value 能在构建时给字符串变量赋值，无需改代码就注入版本号、commit、构建时间：go build -ldflags "-X main.version=v1.2.3 -X main.commit=abc123"。

变量必须是 string 类型，在 main 包（或写完整导入路径），未赋值时用默认值。多个 -X 用空格分隔写在同一个 -ldflags 字符串里。

发布流水线常用它配合 -s -w（去符号表和调试信息缩小体积）。运行时还可以通过 debug.ReadBuildInfo() 拿模块版本信息，两者互补。', 'package main

import "fmt"

// 构建时注入：
// go build -ldflags "-X main.version=v1.2.3 -X main.commit=abc123"
var version = "dev"

var commit = "none"

func main() {
	fmt.Printf("version=%s commit=%s\n", version, commit)
}', '工程', '', 242 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'ldflags 注入版本信息');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'go test 常用旗标速查', 'run/cover/race/bench 常用组合', 'go test ./... 跑当前模块全部测试。常用旗标：-run ''TestUser/子用例'' 正则筛选；-v 详细输出；-count=1 禁用缓存；-race 竞态检测；-cover 覆盖率、-coverprofile 输出供 go tool cover -html 查看；-bench 跑基准、-benchmem 显示内存分配；-timeout 防死锁（默认 10m）；-short 配合 testing.Short() 跳过慢测试。

测试缓存基于文件内容哈希，改了代码自动失效。基准结果对比用 benchstat。

IDE 跑测试等价于调这些旗标，出问题先在终端复现。', '', '工程', '', 243 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'go test 常用旗标速查');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '//go:build 构建约束', '文件级编译开关的写法', '构建约束控制文件是否参与编译：文件顶部写 //go:build linux && amd64 表示仅 Linux AMD64 构建；//go:build ignore 常用于"放在仓库里但不编译"的脚本。

语法支持 && || ! 和括号，标签包括 GOOS/GOARCH 值、go1.x 版本号、-tags 传入的自定义标签、race 等。旧式 // +build 行已废弃，Go 1.17+ 用新格式，gofmt 会自动迁移。

位置要求：必须出现在 package 声明之前，与包文档注释之间留空行。标准库全靠它组织多平台实现（xxx_linux.go、xxx_windows.go）。', '', '工程', '', 244 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '//go:build 构建约束');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '交叉编译 GOOS 与 GOARCH', '环境变量一切换就是静态二进制', '设置环境变量即可交叉编译：GOOS=linux GOARCH=amd64 go build。常见目标：linux/amd64、linux/arm64（服务器与 ARM 云主机）、windows/amd64、darwin/arm64（M 系 Mac）。

GOOS/GOARCH 决定构建约束和文件名后缀（xxx_linux.go 只在 linux 编译）。go tool dist list 列出所有目标。

交叉编译时 CGO_ENABLED 默认关闭，纯 Go 产物是静态二进制，scp 上去就能跑；cgo 项目需要目标平台 C 工具链，常用 zig cc 或 Docker。', '', '工程', '', 245 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '交叉编译 GOOS 与 GOARCH');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'CGO 简介与调用开销', '调 C 库的代价与适用场景', 'cgo 让 Go 调用 C 库：import "C" 前紧跟注释写 C 代码或 #cgo 旗标，Go 里通过 C.xxx 调用 C 函数、用 C.int 等类型转换。典型场景：绑定成熟 C 库（sqlite、ffmpeg）、调用系统 API。

代价：每次 cgo 调用要切换栈和调度上下文，开销几十到上百纳秒，比纯 Go 函数调用贵几个数量级，高频小调用要批量化；cgo 使交叉编译复杂化、二进制依赖动态库；C.malloc 的内存 Go 的 GC 不管，要手动 C.free。

原则：能用纯 Go 库就不用 cgo；必须用时时，把 C 调用收敛在窄接口后面，便于替换和测试。', '', '进阶', '', 246 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'CGO 简介与调用开销');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'unsafe.Pointer 的合法用法', '绕过类型系统的少数合法姿势', 'unsafe.Pointer 能绕过类型系统，合法模式只有几种：任意指针与它互转；与 uintptr 互转（uintptr 不能长期持有，GC 不认它）；配合 Offsetof 按偏移访问字段。

[]byte 与字符串零拷贝互转，Go 1.20 起用 unsafe.Slice/unsafe.String 更安全。

真实用途：与 C 交互、高性能序列化、泛型出现前的容器库。日常业务代码应视为禁区；必须用时跑 -race 和 checkptr（-gcflags=all=-d=checkptr）验证。', '', '进阶', '', 247 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'unsafe.Pointer 的合法用法');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '内存对齐影响结构体大小', '字段顺序影响结构体体积', '字段按对齐要求放置：int64 需要 8 字节对齐，int32 需要 4，编译器自动插入填充字节。struct { a int8; b int64; c int32 } 实际布局是 1+7 填充+8+4+4 填充 = 24 字节，把 int64 放前面、小的挨着可以省到 16 字节。

规则：按对齐值从大到小排字段最省空间。百万级结构体切片场景，调整字段顺序能省下可观内存。

验证用 unsafe.Sizeof/Offsetof 或 vet 的 fieldalignment。64 位原子变量必须 8 对齐，放结构体首字段最稳。', 'package main

import (
	"fmt"
	"unsafe"
)

type Bad struct {
	A int8
	B int64
	C int32
}

type Good struct {
	B int64
	C int32
	A int8
}

func main() {
	fmt.Println(unsafe.Sizeof(Bad{}))     // 24
	fmt.Println(unsafe.Sizeof(Good{}))    // 16
	fmt.Println(unsafe.Offsetof(Bad{}.B)) // 8
}', '进阶', '', 248 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '内存对齐影响结构体大小');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '逃逸分析：变量何时上堆', '逃出函数作用域就上堆', '编译器通过逃逸分析决定变量分配在栈还是堆：函数内局部变量默认在栈上，函数返回即回收，零 GC 压力；一旦变量的地址"逃出"函数——返回局部变量指针、赋给接口、被闭包捕获并延长生命、切片容量过大——就分配到堆上，由 GC 管理。

查看方式：go build -gcflags ''-m''，输出 "escapes to heap" 与 "does not escape"。

常见逃逸点：fmt.Println 的参数（变接口装箱）、返回指针、append 到不确定大小的切片。优化方向不是消灭所有逃逸，而是热路径上减少堆分配次数。', '', '进阶', '', 249 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '逃逸分析：变量何时上堆');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '栈与堆的分工与成本', '栈快堆贵，分配成本差数量级', '栈是 goroutine 私有的连续内存，分配只是移动栈指针，纳秒级，函数返回自动回收；堆是全局共享的，分配要经过运行时分配器（mcache/mcentral/mheap 层层取），有锁竞争和 GC 扫描成本。

goroutine 初始栈只有 8KB，按需倍增扩容，默认上限 1GB——栈上放超大数组会触发扩容甚至溢出。

堆上对象的代价不止分配：GC 标记时要扫描指针，所以减少堆对象数量（值类型代替指针、复用 buffer）同时降低分配和 GC 双重成本。sync.Pool 的本质就是复用堆对象，避开重复分配。', '', '核心', '', 250 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '栈与堆的分工与成本');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'GC 三色标记法流程', '灰黑白的并发标记流程', 'Go 的 GC 基于三色标记：白色（未访问，待回收候选）、灰色（已发现但引用未扫描完）、黑色（已扫描完成且其引用全部处理过）。

流程：从根对象（栈、全局变量）出发把直接引用标灰；反复取灰色对象，扫描其引用把下游标灰、自身标黑；没有灰色对象时，剩下的白色就是垃圾，进入清除阶段回收。

并发标记让标记与业务代码同时运行，STW（停止世界）只在开始和结束的短暂阶段（亚毫秒级）。理解三色模型后，"为什么 GC 压力与分配速率相关"、"为什么指针少扫得快"都有了答案。', '', '进阶', '', 251 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'GC 三色标记法流程');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '写屏障与混合写屏障', '指针写入时插入的保护代码', '并发标记期间，业务 goroutine 可能把白色对象挂到黑色对象下面、或切断灰色对象对它的引用，导致活对象被误标为垃圾。写屏障在指针写入时插入一小段代码来解决这个问题。

Dijkstra 插入屏障把新指向的对象标灰（保守，可能多留垃圾一轮）；Yuasa 删除屏障把被覆盖的旧引用标灰。Go 1.8 起用混合写屏障：结合两者，栈上对象在 GC 开始时整体扫描后不再需要屏障，消除了二次 STW 标记栈的停顿。

写屏障有性能成本（每次指针写多几个指令），这是"值类型优于指针"在 GC 视角下的又一个理由。', '', '进阶', '', 252 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '写屏障与混合写屏障');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'GOGC 与 GOMEMLIMIT', '触发频率与内存上限双旋钮', 'GOGC 控制 GC 触发频率：默认 100，表示堆增长到上次 GC 后存活量的 2 倍时触发新一轮；GOGC=off 关闭 GC，调小更频繁更省内存，调大相反。

GOMEMLIMIT（Go 1.19+）设内存软上限，GC 会更激进地避免超过它。容器环境建议设为 limit 的 90% 左右，防止堆加非堆内存撑爆 cgroup 被 OOMKill。

两者互补：GOGC 管 CPU 与内存的权衡，GOMEMLIMIT 管防爆。诊断用 GODEBUG=gctrace=1 看每轮 GC 的时间与堆变化，配合 runtime/metrics 持续观测。不要凭感觉调参，先测量。', '', '工程', '', 253 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'GOGC 与 GOMEMLIMIT');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'GMP 模型：G、M、P 分工', 'G 挂 P 跑在 M 上', 'G 是 goroutine（代码+栈+调度信息），M 是 OS 线程，P 是调度上下文（持有本地可运行队列、mcache 等资源），数量默认等于 GOMAXPROCS。G 必须挂在 P 上才能运行，P 绑定 M 执行。

P 的本地队列最多 256 个 G，满了放全局队列。这种设计让调度大部分工作在 P 的本地队列无锁完成，避免全局锁竞争。

GOMAXPROCS 决定并行度（同时运行的 G 数），与 goroutine 总数无关——百万 goroutine 只占少量 M。阻塞型系统调用时 M 会与 P 解绑，保证 P 上的其他 G 继续跑。', '', '并发', '', 254 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'GMP 模型：G、M、P 分工');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'work stealing 与 hand off 机制', '偷一半与带队列搬家', 'P 的本地队列空了怎么办？work stealing：随机挑一个 P，从它本地队列偷一半 G 过来执行，负载自动均衡。全局队列里的 G 也会被定期取回（每 61 次调度检查一次，防止饿死）。

hand off 处理阻塞：M 因系统调用阻塞时，P 带着剩余可运行 G 从 M 上脱离，挂到别的空闲 M（或新建 M）继续调度，阻塞的 M 醒来后 G 重新入队。

再加上 sysmon 的抢占（运行超 10ms 的 G 被打断），共同保证高负载下所有 goroutine 都能推进。理解它们有助于设计 worker pool 和排查"goroutine 很多但 CPU 不高"。', '', '并发', '', 255 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'work stealing 与 hand off 机制');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '内联的条件与查看方法', '-gcflags -m 看编译器决策', '内联把被调函数体直接嵌入调用处，省掉调用开销并开启后续优化（逃逸分析、边界检查消除）。Go 内联器按"成本"打分：函数体简单（赋值、调用、少量分支）的小函数可内联，含 defer、go 语句、递归等情况会超预算被拒绝。泛型函数实例化后也可内联。

查看决策：go build -gcflags ''-m -m''，输出 "can inline" 与 "cannot inline: 原因"。

强制手段：//go:noinline 禁止内联（测试、防优化时用），没有官方的强制内联指令。内联会改变逃逸分析结果，做性能对比实验要先确认内联行为一致。', '', '进阶', '', 256 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '内联的条件与查看方法');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'pprof 的几种 profile 类型', 'CPU/heap/goroutine 各管一摊', 'CPU profile：按 100Hz 采样正在执行的函数找热点，采 30 秒开销很小。heap：记录存活对象的分配位置，inuse_space 看当前占用、alloc_space 看累计。

goroutine：全部 goroutine 堆栈快照，排查泄漏死锁。block/mutex：记录阻塞和锁竞争，需 SetBlockProfileRate 等开启。

采集：net/http/pprof 挂 HTTP 服务（生产独立端口加鉴权）、runtime/pprof 手动采、go test -cpuprofile。分析用 go tool pprof，看 top、火焰图。', '', '工程', '', 257 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'pprof 的几种 profile 类型');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '用 go test 采集 pprof 数据', 'bench 加旗标直接出火焰图', '不用起服务也能 profiling：go test -bench . -benchtime 10s -cpuprofile cpu.out -memprofile mem.out，跑完 go tool pprof -http=:8080 cpu.out 直接出火焰图。

基准与 profile 组合是优化闭环：写 bench → 采集 → 看火焰图找热点 → 改代码 → benchstat 对比。

注意基准代码别被优化掉（用包级变量接收结果）；benchtime 拉长采样更稳。任何程序也能 import runtime/pprof 手动 StartCPUProfile。', '', '工程', '', 258 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '用 go test 采集 pprof 数据');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'goroutine 的本质：用户态轻量线程', 'goroutine 是 Go 运行时调度的用户态线程，极轻量', 'goroutine 不是操作系统线程，而是由 Go 运行时（runtime）在用户态调度的执行单元。创建一个新的 goroutine 初始栈只有 2KB 左右（可动态增长），而 OS 线程默认栈通常是 MB 级，因此单机跑几十万个 goroutine 很常见。

调度层面，Go 使用 GMP 模型：G 是 goroutine，M 是 OS 线程，P 是逻辑处理器。运行时负责把大量 G 复用到少量 M 上执行，切换成本远低于线程上下文切换。

启动方式极其简单：在函数调用前加 go 关键字即可。goroutine 之间通过 channel 通信或共享内存配合 sync 原语协作。', 'package main

import (
	"fmt"
	"time"
)

func worker(id int) {
	fmt.Printf("worker %d 开始\n", id)
	time.Sleep(10 * time.Millisecond)
	fmt.Printf("worker %d 结束\n", id)
}

func main() {
	for i := 0; i < 3; i++ {
		go worker(i)
	}
	time.Sleep(100 * time.Millisecond)
	fmt.Println("main 结束")
}', '并发', '', 259 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'goroutine 的本质：用户态轻量线程');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'go 语句创建 goroutine', 'go 关键字后跟函数调用即启动并发执行', 'go 语句的语法是 go f(args)，它会立刻返回，f 在新的 goroutine 中异步执行。注意：go 后面必须是函数调用，不能只是函数名；匿名函数同样适用。

参数在 go 语句执行的那一刻就完成求值并拷贝给新 goroutine，因此循环变量在 Go 1.22 之前作为参数传入是安全的经典写法。

如果 go 的函数有返回值，返回值会被直接丢弃。想拿结果请用 channel 或 sync.WaitGroup 配合共享变量。', '', '核心', '', 260 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'go 语句创建 goroutine');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'main 退出与 goroutine 回收', 'main 返回时所有 goroutine 被强制结束', 'Go 程序在 main 函数返回时直接退出，不会等待其他 goroutine 完成。这和 C 的进程退出语义一致：进程死了，里面所有线程（包括还在跑的 goroutine）都会被操作系统回收。

这是一个高频新手坑：启动了 goroutine 却没有等待机制，程序一闪而过，goroutine 里的逻辑根本没机会执行。

正确做法是用 sync.WaitGroup、channel 或 context 等待后台任务完成，再让 main 返回。不要用 time.Sleep 赌时间，那是不可靠的。', 'package main

import (
	"fmt"
	"sync"
)

func main() {
	var wg sync.WaitGroup
	wg.Add(1)
	go func() {
		defer wg.Done()
		fmt.Println("后台任务执行了")
	}()
	wg.Wait() // 去掉这行，上面的打印可能不出现
	fmt.Println("main 正常退出")
}', '核心', '', 261 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'main 退出与 goroutine 回收');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'goroutine 泄漏的四种成因', '永久阻塞的 goroutine 无法被 GC 回收', 'goroutine 泄漏指 goroutine 永久阻塞在 channel、锁或系统调用上，永远不会退出。泄漏的 goroutine 及其栈内存无法被垃圾回收，长期累积会拖垮服务。

四种典型成因：一、向无人接收的 channel 发送（或无缓冲 channel 接收方先退出）；二、从无人发送的 channel 接收；三、互斥锁死锁；四、忘记处理 context 取消，循环永远在 select 之外阻塞。

排查方法：pprof 的 goroutine profile、runtime.NumGoroutine 监控曲线持续上升。预防的关键是每条阻塞路径都设计好退出机制。', '', '进阶', '', 262 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'goroutine 泄漏的四种成因');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'GOMAXPROCS 的作用', '限制同时执行 Go 代码的 OS 线程数', 'GOMAXPROCS 决定 Go 运行时最多用多少个 OS 线程同时执行 goroutine，默认等于 CPU 逻辑核数。它不是 goroutine 数量上限，而是并行度的上限。

可以通过环境变量 GOMAXPROCS=n 或 runtime.GOMAXPROCS(n) 设置。设成 1 时程序变成单线程交替执行，适合复现某些竞态或做确定性调试。

绝大多数情况不需要手动调整。真正需要关注的场景是容器：Go 1.5 到 1.24 之前默认读宿主机核数而非 cgroup 限额，容器里可能开出远超配额的并行度，引发 CPU throttle。', '', '进阶', '', 263 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'GOMAXPROCS 的作用');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'GOMAXPROCS 与容器 CPU 限额', '容器里应让 GOMAXPROCS 匹配 cgroup 配额', '在 Kubernetes 里给容器设了 cpu limit=2，但 Go 1.24 之前的运行时会读取宿主机核数（比如 64）作为 GOMAXPROCS。结果是：64 个线程抢 2 核配额，大量时间花在调度抖动和 throttle 上，延迟毛刺明显。

解决方案：使用 go.uber.org/automaxprocs 库，它在启动时自动根据 cgroup 配额设置 GOMAXPROCS；或者升级 Go 版本并确认新运行时对 cgroup 的感知行为符合预期。

经验法则：容器内 GOMAXPROCS 应约等于 CPU limit 的核数。纯 IO 型服务可适当放大一点，但不要超过太多。', '', '工程', '', 264 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'GOMAXPROCS 与容器 CPU 限额');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'channel 的创建与零值', 'make 创建 channel，零值是 nil', 'channel 是 Go 提供的类型化并发管道，用 make(chan T) 创建无缓冲 channel，make(chan T, n) 创建容量为 n 的缓冲 channel。channel 是引用类型，赋值和传参共享同一条管道。

channel 的零值是 nil。对 nil channel 发送或接收会永久阻塞，close 一个 nil channel 会 panic。这个特性不是缺陷，配合 select 可以实现动态启用/禁用的分支。

创建 channel 时想清三件事：元素类型、是否需要缓冲、谁来关闭。这三个决定直接影响后续代码的正确性。', '', '核心', '', 265 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'channel 的创建与零值');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '关闭 channel 的正确姿势', '只由发送方关闭，且只关闭一次', 'close(ch) 表示「不会再有数据了」，是发送方对接收方的承诺。黄金法则：由发送方关闭 channel，接收方永远不要关。

原因有两个：向已关闭的 channel 发送会 panic，接收方关 channel 后发送方一写就崩；close 一个已关闭的 channel 也会 panic，所以必须保证全局只关一次。

有多个发送方时，谁都不能擅自关，常见做法是用 sync.WaitGroup 等所有发送方结束后，由一个专门的 goroutine 统一 close。接收方用 for range 或 ok-idiom 感知关闭。', 'package main

import (
	"fmt"
	"sync"
)

func main() {
	ch := make(chan int)
	var wg sync.WaitGroup
	for i := 1; i <= 3; i++ {
		wg.Add(1)
		go func(n int) {
			defer wg.Done()
			ch <- n * 10
		}(i)
	}
	go func() {
		wg.Wait()
		close(ch) // 等所有发送方结束后统一关闭
	}()
	for v := range ch {
		fmt.Println("收到:", v)
	}
}', '核心', '', 266 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '关闭 channel 的正确姿势');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '从已关闭 channel 读取', '读到零值，ok 为 false', 'channel 关闭后，缓冲区里残留的数据还能继续读出来；读空之后再读不会阻塞也不会 panic，而是立即返回元素类型的零值。

区分「读到的是真实零值」还是「channel 已关闭」用 ok-idiom：v, ok := <-ch，ok 为 false 表示 channel 已关闭且排空。

for range ch 是更优雅的写法：它自动在 channel 关闭且排空后退出循环，是消费 channel 的首选姿势。注意 range 不会管缓冲区，关闭后缓冲数据仍会全部吐完才结束。', 'package main

import "fmt"

func main() {
	ch := make(chan int, 2)
	ch <- 1
	ch <- 2
	close(ch)

	v1, ok1 := <-ch
	fmt.Println(v1, ok1) // 1 true
	v2, ok2 := <-ch
	fmt.Println(v2, ok2) // 2 true
	v3, ok3 := <-ch
	fmt.Println(v3, ok3) // 0 false，已关闭
}', '核心', '', 267 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '从已关闭 channel 读取');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '向已关闭 channel 发送为何 panic', '写已关闭 channel 是运行时 panic', 'Go 规定：向已关闭的 channel 发送数据会立刻 panic，close 一个已关闭或 nil 的 channel 同样 panic。这是语言层面刻意的设计，用来暴露协议错误而不是悄悄吞掉。

为什么不让它静默成功？因为「发送方以为发出去了、接收方永远收不到」是更难排查的静默故障，panic 反而把 bug 炸到明面上。

工程上的规避方式：关闭权收敛到唯一发送方；多发送方场景用 WaitGroup 计数后再关；确实无法确定是否关闭时，用 select+recover 或改用 context 取消代替 close。不要用「先查 len 再发」这种自欺欺人的写法，检查和发送之间存在竞态。', '', '核心', '', 268 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '向已关闭 channel 发送为何 panic');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '无缓冲 channel 的同步语义', '收发双方互相等待，天然同步点', '无缓冲 channel（make(chan T)）的发送必须等到有接收方准备好，接收也必须等到有发送方。双方在收发那一刻「会师」，然后各自继续。

这个特性使无缓冲 channel 成为精确的同步工具：主 goroutine 向 done channel 发一个值，就能确保后台任务已经执行到某个点，顺序完全确定。

它也意味着吞吐量受限于较慢的一方：每次交接都是一次 goroutine 切换。需要削峰或解耦速度差异时用有缓冲 channel；需要严格时序时用无缓冲。', 'package main

import (
	"fmt"
	"time"
)

func main() {
	done := make(chan struct{})
	go func() {
		time.Sleep(20 * time.Millisecond)
		fmt.Println("后台工作完成")
		done <- struct{}{}
	}()
	<-done // 阻塞直到后台完成
	fmt.Println("主线程确认完成")
}', '核心', '', 269 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '无缓冲 channel 的同步语义');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '有缓冲 channel 的容量选择', '缓冲解耦收发速度，容量要有依据', 'make(chan T, n) 允许先存 n 个元素再阻塞发送方。缓冲的价值是削峰与解耦：短暂的生产洪峰先堆在缓冲里，消费者慢慢消化，避免每个元素都付出一次同步切换。

容量怎么选：常见依据是「预期的突发量」或「流水线各级的吞吐差」。拍脑袋给 1024 往往只是掩盖问题——缓冲满了照样阻塞，还多了内存占用和排查难度。

注意 len(ch) 和 cap(ch) 只能告诉你此刻的瞬时值，不能用来做「满了就不发」的判断，那存在竞态。缓冲大小不影响正确性，只影响性能特征；语义上永远要假设 channel 可能阻塞。', '', '进阶', '', 270 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '有缓冲 channel 的容量选择');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'nil channel 的阻塞妙用', 'nil channel 在 select 中永久禁用该分支', '对 nil channel 的收发会永久阻塞——单独看像陷阱，放进 select 里就成了利器：select 会跳过 nil channel 的 case，相当于动态关闭了这个分支。

经典用法一：合并两个输入流并各自处理关闭。某个输入 channel 关闭后置为 nil，select 自动不再理它，全部关闭后循环退出，无需额外标志位。

经典用法二：限流开关。把某个 channel 置 nil 来禁用对应操作，恢复时重新赋值即可。这种「以 nil 为开关」的模式让 select 逻辑保持纯粹。', 'package main

import "fmt"

func main() {
	c1 := make(chan string, 1)
	c2 := make(chan string, 1)
	c1 <- "来自 c1"
	c2 <- "来自 c2"
	close(c1)
	close(c2)

	for c1 != nil || c2 != nil {
		select {
		case v, ok := <-c1:
			if !ok {
				c1 = nil
				continue
			}
			fmt.Println(v)
		case v, ok := <-c2:
			if !ok {
				c2 = nil
				continue
			}
			fmt.Println(v)
		}
	}
	fmt.Println("两个流都结束")
}', '进阶', '', 271 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'nil channel 的阻塞妙用');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'select 随机选择与公平性', '多个 case 就绪时 select 随机挑一个', 'select 监听多个 channel 操作，哪个就绪就执行哪个。如果同时有多个 case 就绪，Go 运行时随机选择一个，刻意避免固定优先级带来的饥饿。

全部未就绪时 select 阻塞等待；带 default 则立即走 default 分支变成非阻塞。空 select{} 永久阻塞，可用于挂起 main（但不优雅，无法退出）。

理解随机性很重要：不要依赖 case 书写顺序，select 不保证先写先服务。若需要优先级，要自己编码，比如先非阻塞探测高优先级 channel，都没货再进阻塞 select。', '', '核心', '', 272 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'select 随机选择与公平性');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'select+default 非阻塞收发', 'default 让 select 立即返回不阻塞', '在 select 里加一个 default 分支，当所有 channel case 都未就绪时会立刻执行 default 而不是阻塞。这给 channel 操作带来了「试试看」的能力。

典型场景：非阻塞发送（队列满就丢弃或降级）、非阻塞接收（没消息就先去干别的）、在轮询循环里插入退出检查。

注意不要在热循环里裸奔 default 形成忙等空转，那会烧光 CPU。正确姿势是 default 里做有意义的工作或加 sleep，非阻塞只是手段不是目的。', 'package main

import (
	"fmt"
	"time"
)

func main() {
	ch := make(chan int, 1)

	select {
	case ch <- 42:
		fmt.Println("发送成功")
	default:
		fmt.Println("发送失败：无人接收")
	}

	select {
	case v := <-ch:
		fmt.Println("收到:", v)
	default:
		fmt.Println("暂无数据")
	}

	time.Sleep(time.Millisecond)
}', '核心', '', 273 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'select+default 非阻塞收发');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'select+time.After 超时控制', '给 channel 操作加上时间上限', '把 time.After(d) 的 channel 放进 select，就能给任何阻塞操作加上超时：超时先到就走时间分支，数据先到就走数据分支。这是网络调用、下游依赖保护的标配写法。

注意 time.After 每次求值都会创建一个 Timer。在循环里反复使用会累积 Timer（老版本 Go 要等触发才释放），高频路径应改用 time.NewTimer 并显式 Stop。

超时时间应从业务 SLA 推导，并注意与上游 context 超时的级联关系：内层超时应小于外层，否则外层先死、内层的超时设置形同虚设。', 'package main

import (
	"fmt"
	"time"
)

func main() {
	ch := make(chan string)
	go func() {
		time.Sleep(100 * time.Millisecond)
		ch <- "慢结果"
	}()

	select {
	case v := <-ch:
		fmt.Println("拿到:", v)
	case <-time.After(30 * time.Millisecond):
		fmt.Println("超时放弃")
	}
}', '核心', '', 274 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'select+time.After 超时控制');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'for-range 遍历 channel', 'range 在 channel 关闭后自动退出循环', 'for v := range ch 会持续接收 channel 的值，直到 channel 被关闭且缓冲排空后自动退出。这是消费 channel 最简洁安全的写法，天然处理了关闭检测。

前提是必须有人关闭 channel，否则 range 永远阻塞——这也是泄漏高发点：生产方提前 return 而忘记 close，消费方就永远卡住。

记住纪律：谁发送谁关闭，接收方只 range 不 close。多发送方时由协调者等全部发送方结束后统一关闭。', 'package main

import "fmt"

func gen(n int) <-chan int {
	ch := make(chan int)
	go func() {
		defer close(ch)
		for i := 1; i <= n; i++ {
			ch <- i * i
		}
	}()
	return ch
}

func main() {
	sum := 0
	for v := range gen(5) {
		sum += v
	}
	fmt.Println("平方和:", sum)
}', '核心', '', 275 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'for-range 遍历 channel');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '单向 channel 类型约束', '<-chan 与 chan<- 在编译期收窄权限', 'chan T 是双向 channel，<-chan T 只能接收，chan<- T 只能发送。函数签名中声明方向类型，调用方传双向 channel 可以隐式转换，反向则编译报错。

价值在于把并发协议写进类型系统：生成器函数返回 <-chan，消费者参数收 <-chan，发送方参数用 chan<-。任何越权操作（在只收函数里尝试发送）都在编译期被拦截。

注意 close 只能作用于发送方向的 channel（chan<- T），对接收方向 close 编译不过，这与「发送方负责关闭」的纪律互为印证。', '', '工程', '', 276 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '单向 channel 类型约束');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'fan-out：任务分发模式', '多个 worker 从同一 channel 抢任务', 'fan-out 指一个输入 channel 被多个 goroutine 同时消费：每个 worker 从同一个 channel 取任务处理，天然实现了负载均衡与并行加速。channel 的每一次接收只被一个 worker 拿到，无需额外加锁分配。

这是「工作窃取」的朴素版：手快的 worker 多干，慢的少干，任务自动流向空闲算力。worker 数量即并发度，通常按 CPU 核数或下游承受能力设定。

配套要点：输入 channel 关闭后 worker 用 for range 自然退出；用 WaitGroup 等所有 worker 完成后再关闭输出 channel，供下游汇总。', 'package main

import (
	"fmt"
	"sync"
)

func main() {
	jobs := make(chan int, 10)
	results := make(chan int, 10)
	var wg sync.WaitGroup

	for w := 1; w <= 3; w++ {
		wg.Add(1)
		go func(id int) {
			defer wg.Done()
			for j := range jobs {
				results <- j * j
			}
		}(w)
	}

	for i := 1; i <= 6; i++ {
		jobs <- i
	}
	close(jobs)
	wg.Wait()
	close(results)

	total := 0
	for r := range results {
		total += r
	}
	fmt.Println("平方总和:", total)
}', '进阶', '', 277 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'fan-out：任务分发模式');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'fan-in：结果汇聚模式', '多路输出合并进一条 channel', 'fan-in 与 fan-out 相反：把多个生产者 channel 的结果合并到一个输出 channel，下游只需消费一条管道。常接在 fan-out 之后做结果收集。

标准实现是为每个输入 channel 起一个转发 goroutine，把数据拷到共享的 out channel；全部转发完后统一 close(out)。关闭时序是正确性关键：必须等所有转发者结束，提前关会导致发送 panic。

转发 goroutine 里的 select 要同时监听 done/ctx，否则上游取消时转发者会泄漏。生产代码里 fan-in 几乎总与取消机制一起出现。', 'package main

import (
	"fmt"
	"sync"
)

func gen(v int) <-chan int {
	ch := make(chan int, 1)
	ch <- v
	close(ch)
	return ch
}

func fanIn(a, b <-chan int) <-chan int {
	out := make(chan int)
	var wg sync.WaitGroup
	wg.Add(2)
	forward := func(ch <-chan int) {
		defer wg.Done()
		for v := range ch {
			out <- v
		}
	}
	go forward(a)
	go forward(b)
	go func() {
		wg.Wait()
		close(out)
	}()
	return out
}

func main() {
	for v := range fanIn(gen(1), gen(2)) {
		fmt.Println("汇聚:", v)
	}
}', '进阶', '', 278 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'fan-in：结果汇聚模式');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'pipeline：流水线三段式', '生成、加工、汇总用 channel 串联', 'pipeline 把处理过程拆成若干阶段，阶段之间用 channel 连接：上游产出即流向下游，各阶段并行推进，像工厂流水线。每个阶段是独立函数：入参是输入 channel，返回输出 channel，自己负责 close 输出。

优势是组合性强——阶段函数可自由拼接复用；流式处理——不必等全部数据就绪，内存占用低；每个阶段可独立 fan-out 提速。

关键纪律：每个阶段用 defer close(out) 保证下游能退出；涉及提前取消时所有阶段都要监听 done，否则中游阻塞发送导致整条链泄漏。', 'package main

import "fmt"

func gen(nums ...int) <-chan int {
	out := make(chan int)
	go func() {
		defer close(out)
		for _, n := range nums {
			out <- n
		}
	}()
	return out
}

func square(in <-chan int) <-chan int {
	out := make(chan int)
	go func() {
		defer close(out)
		for n := range in {
			out <- n * n
		}
	}()
	return out
}

func main() {
	for v := range square(gen(1, 2, 3, 4)) {
		fmt.Println(v)
	}
}', '进阶', '', 279 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'pipeline：流水线三段式');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'worker pool 固定并发度', '固定数量 worker 消费任务队列', 'worker pool 预先启动固定数量的 worker goroutine，任务投递到 jobs channel，worker 竞争消费，结果写入 results channel。并发度恒定为 pool 大小，不随任务量暴涨。

对比「每个任务起一个 goroutine」：pool 模式保护了受限资源（数据库连接、外部 API 配额），内存可控，worker 还可复用带状态对象。

调优：CPU 型任务取 NumCPU 附近，IO 型可放大数倍；jobs 给适度缓冲。取消支持靠 select ctx.Done 贯穿取任务与处理全程。', 'package main

import (
	"fmt"
	"sync"
)

func worker(id int, jobs <-chan int, results chan<- int, wg *sync.WaitGroup) {
	defer wg.Done()
	for j := range jobs {
		fmt.Printf("worker %d 处理 %d\n", id, j)
		results <- j * 2
	}
}

func main() {
	jobs := make(chan int, 5)
	results := make(chan int, 5)
	var wg sync.WaitGroup
	for w := 1; w <= 2; w++ {
		wg.Add(1)
		go worker(w, jobs, results, &wg)
	}
	for j := 1; j <= 5; j++ {
		jobs <- j
	}
	close(jobs)
	wg.Wait()
	close(results)
	sum := 0
	for r := range results {
		sum += r
	}
	fmt.Println("结果总和:", sum)
}', '进阶', '', 280 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'worker pool 固定并发度');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '生产者消费者队列实现', '缓冲 channel 就是最小生产者消费者模型', '一个带缓冲的 channel 加一组生产者一组消费者，就是完整的生产者-消费者模型：channel 充当有界队列，缓冲容量即队列长度，满了生产者阻塞（背压），空了消费者等待。

相比手写「条件变量+队列」，channel 版本没有显式锁、没有虚假唤醒问题，代码量减半且不容易错。这是 Go 相对传统并发模型的生产力优势。

生产实践中注意：优雅停机时要先停生产者、再排空队列、最后关 channel；队列容量要监控，持续打满说明消费能力不足，该扩容的是消费者。', '', '核心', '', 281 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '生产者消费者队列实现');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'channel 信号量限并发', '容量为 N 的 channel 充当计数信号量', '利用有缓冲 channel 实现计数信号量：向 chan struct{} 发送表示获取许可（满了就阻塞），接收表示释放。容量 N 就是最大并发数。这是限制并发 goroutine 数量的经典手法。

相比固定 worker pool，信号量模式更灵活：任务 goroutine 仍然各自独立，只是同时活跃数被闸住，适合任务粒度差异大或需要保留每任务独立上下文的场景。

标准库风格的替代是 golang.org/x/sync/semaphore（带权重的信号量，支持 context 取消）。手写 channel 信号量时释放务必放在 defer 里，防止 panic 导致许可泄漏。', 'package main

import (
	"fmt"
	"sync"
	"time"
)

func main() {
	sem := make(chan struct{}, 3) // 最多 3 并发
	var wg sync.WaitGroup
	for i := 1; i <= 8; i++ {
		wg.Add(1)
		go func(id int) {
			defer wg.Done()
			sem <- struct{}{}        // 获取许可
			defer func() { <-sem }() // 释放许可
			fmt.Printf("任务 %d 运行中\n", id)
			time.Sleep(20 * time.Millisecond)
		}(i)
	}
	wg.Wait()
	fmt.Println("全部完成")
}', '进阶', '', 282 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'channel 信号量限并发');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'done channel 取消广播', '关闭一个 channel 通知所有监听者', '要取消一组 goroutine，经典做法是创建 done channel（chan struct{}），每个 worker 在 select 里监听；协调者 close(done) 后所有监听者同时收到零值，实现一次关闭、全员广播。

为什么用 close 而不是发送？发送只唤醒一个接收者，close 唤醒所有接收者，语义正好是广播。这也是 chan struct{} 零开销的用途——只传信号不传数据。

done 模式是 context 出现之前的原生方案，context.WithCancel 的 Done channel 就是同样的关闭广播机制。新代码优先用 context。', 'package main

import (
	"fmt"
	"sync"
	"time"
)

func main() {
	done := make(chan struct{})
	var wg sync.WaitGroup
	for i := 1; i <= 3; i++ {
		wg.Add(1)
		go func(id int) {
			defer wg.Done()
			for {
				select {
				case <-done:
					fmt.Printf("worker %d 收到取消\n", id)
					return
				default:
					time.Sleep(10 * time.Millisecond)
				}
			}
		}(i)
	}
	time.Sleep(35 * time.Millisecond)
	close(done)
	wg.Wait()
	fmt.Println("全部 worker 已退出")
}', '进阶', '', 283 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'done channel 取消广播');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'WaitGroup 三件套 Add/Done/Wait', '计数器归零时 Wait 放行', 'sync.WaitGroup 是等待一组 goroutine 完成的计数器：Add(n) 加计数，Done() 减一，Wait() 阻塞到计数归零。

标准用法：启动前 wg.Add(1)，goroutine 内第一行 defer wg.Done()（保证 panic 路径也减计数），需要等待处 wg.Wait()。用 defer 是铁律，手写 Done 极易因提前 return 漏掉。

WaitGroup 只表达「完成」，不传结果和错误；收集结果请搭配 channel 或加锁的共享切片。', 'package main

import (
	"fmt"
	"sync"
)

func main() {
	var wg sync.WaitGroup
	results := make([]int, 3)
	for i := 0; i < 3; i++ {
		wg.Add(1)
		go func(idx int) {
			defer wg.Done()
			results[idx] = (idx + 1) * 100
		}(i)
	}
	wg.Wait()
	fmt.Println("结果:", results)
}', '核心', '', 284 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'WaitGroup 三件套 Add/Done/Wait');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'WaitGroup Add 的位置陷阱', 'Add 必须发生在 Wait 之前', '最常见的 WaitGroup 误用是把 wg.Add(1) 写进 goroutine 内部。Wait 可能在 Add 执行前就检查计数——此时计数为 0，Wait 直接放行，main 提前退出，任务根本没跑。

规则：Add 必须在启动 goroutine 的那一行之前、在调用方完成。这样计数在任何 goroutine 运行前就已就位，Wait 不可能提前返回。

同类陷阱还有循环里 Add 的数量与 Done 不匹配（计数永不归零导致死锁）、以及在 goroutine 里对 wg 传值而非传指针（拷贝了计数器，各自的 Add/Done 互不影响）。WaitGroup 必须传指针。', 'package main

import (
	"fmt"
	"sync"
	"time"
)

func main() {
	var wg sync.WaitGroup
	for i := 0; i < 3; i++ {
		wg.Add(1) // 正确：启动前 Add
		go func(n int) {
			defer wg.Done()
			time.Sleep(5 * time.Millisecond)
			fmt.Println("任务", n, "完成")
		}(i)
	}
	wg.Wait()
	fmt.Println("安全退出")
}', '进阶', '', 285 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'WaitGroup Add 的位置陷阱');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'WaitGroup 不可复制与复用', '复制 WaitGroup 是隐蔽 bug 源', 'go vet 会检查「复制锁」问题：sync.WaitGroup 内部包含状态（计数器、信号量），按值传递或赋值会复制出一个独立的计数器，原本的 Wait 永远等不到你复制体上的 Done。

因此 WaitGroup 总是以指针 *sync.WaitGroup 传入 goroutine。结构体包含 WaitGroup 时，该结构体同样不可复制，方法要用指针接收者。

复用规则：计数归零后 WaitGroup 可以再次使用（Add 重新开始），但下一轮 Add 必须等上一轮 Wait 返回之后，不能边 Wait 边 Add 新一轮，否则行为未定义。', '', '进阶', '', 286 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'WaitGroup 不可复制与复用');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Mutex 保护共享计数器', 'Lock/Unlock 包围临界区', '多个 goroutine 读写同一变量时必须同步，sync.Mutex 是最直接的工具：Lock 进入临界区，Unlock 离开，同一时刻只有一个持有者。

计数器自增 counter++ 看似一行，实际是先读后写三步，并发执行会丢更新。用 Mutex 包起来，或用 atomic.AddInt64，才是正确姿势。

控制临界区范围：只包真正共享的读写，别把整个函数都锁住——锁内耗时操作（IO、网络）会串行化所有竞争者，成为性能瓶颈。', 'package main

import (
	"fmt"
	"sync"
)

type Counter struct {
	mu sync.Mutex
	n  int
}

func (c *Counter) Inc() {
	c.mu.Lock()
	defer c.mu.Unlock()
	c.n++
}

func (c *Counter) Value() int {
	c.mu.Lock()
	defer c.mu.Unlock()
	return c.n
}

func main() {
	var c Counter
	var wg sync.WaitGroup
	for i := 0; i < 100; i++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			c.Inc()
		}()
	}
	wg.Wait()
	fmt.Println("最终计数:", c.Value())
}', '核心', '', 287 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'Mutex 保护共享计数器');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'defer Unlock 防忘解锁', 'Lock 后紧跟 defer Unlock 是肌肉记忆', '忘记 Unlock 是 Mutex 事故的头号来源：函数中途 return、panic 路径没走到 Unlock，锁就被永久持有，后续所有 Lock 全部阻塞，形成死锁且极难排查。

标准写法是 mu.Lock() 的下一行立刻 defer mu.Unlock()。defer 保证任何返回路径（包括 panic 展开）都会解锁，成本只是一条 defer 的开销，值得。

注意 defer 在函数返回时才执行，如果临界区后还有大量非临界代码，用 defer 会把锁持有过久。此时应把临界区抽成小函数或显式作用域，在里面 Lock/defer Unlock。', '', '核心', '', 288 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'defer Unlock 防忘解锁');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'RWMutex 读写分离', '读共享写独占，读多写少利器', 'sync.RWMutex 区分两种锁：RLock 共享读锁（多个读者可同时持有），Lock 独占写锁（写者排斥一切读者和其他写者）。适合读远多于写的场景，如配置、缓存。

规则细节：有写锁等待时新的 RLock 会阻塞（防止写者饥饿）；RUnlock 次数必须与 RLock 匹配，否则计数错乱 panic。

注意 Go 的 RWMutex 不允许「读锁升级写锁」——持有 RLock 时再 Lock 会死锁（自己等自己）。正确做法是释放读锁再取写锁，并接受期间数据可能已变，必要时 double-check。', '', '核心', '', 289 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'RWMutex 读写分离');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '锁粒度：粗锁与细锁', '锁的范围决定并发度上限', '锁粒度指一把锁保护的数据范围。粗锁（一把全局大锁）简单但串行化一切；细锁（按 key 分片、每段一把锁）并发度高但复杂度和死锁风险上升。

选择原则：先粗后细。正确性优先用简单粗锁，profile 证明锁是瓶颈后再拆细。过早细粒度化是常见的过度设计。

细锁的典型手法：分片锁（如 256 个桶各配一把 Mutex，按 key hash 选桶，sync.Map 内部思想类似）、读写锁分离、无锁原子操作替代。无论哪种，锁内绝不做 IO，锁的获取顺序必须全局一致以防死锁。', '', '进阶', '', 290 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '锁粒度：粗锁与细锁');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'sync.Once 单例初始化', '保证函数在多并发下只执行一次', 'sync.Once 的 Do(f) 保证 f 在多并发下只执行一次：第一个到达的 goroutine 执行 f，其余阻塞等待，之后所有调用直接返回。

它是懒加载初始化的标准方案：连接池、配置加载、单例构造。相比 init() 提前初始化，Once 把成本推迟到真正使用时，且线程安全免费获得。

注意：f 里 panic 也算执行过，后续 Do 不再执行；Once 不可复制；Do 不可重入（f 内再调同一个 Do 会死锁）。Go 1.21+ 的 OnceValue 可直接拿到带返回值的懒初始化函数。', 'package main

import (
	"fmt"
	"sync"
)

type DB struct{ DSN string }

var (
	db   *DB
	once sync.Once
)

func GetDB() *DB {
	once.Do(func() {
		fmt.Println("初始化连接池（只打印一次）")
		db = &DB{DSN: "mysql://localhost"}
	})
	return db
}

func main() {
	var wg sync.WaitGroup
	for i := 0; i < 5; i++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			fmt.Println("拿到:", GetDB().DSN)
		}()
	}
	wg.Wait()
}', '核心', '', 291 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'sync.Once 单例初始化');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'sync.Cond 条件变量', '等待条件成立的标准原语', 'sync.Cond 让 goroutine 等待条件成立：Wait() 原子地释放锁并挂起，条件变化后由 Signal（唤醒一个）或 Broadcast（唤醒全部）通知，被唤醒者重新拿锁再检查条件。

使用范式：等待方 for !condition { c.Wait() }——必须用 for 而非 if，因为可能虚假唤醒或条件又被改回；通知方持锁修改条件后 Signal/Broadcast。

工程里 channel 通常能替代 Cond 且更 Go 风格，Cond 主要出现在「多个等待者+复杂条件谓词」的底层组件（连接池、有界队列）中。理解它有助于读懂标准库源码。', 'package main

import (
	"fmt"
	"sync"
	"time"
)

func main() {
	var mu sync.Mutex
	cond := sync.NewCond(&mu)
	ready := false

	go func() {
		time.Sleep(30 * time.Millisecond)
		mu.Lock()
		ready = true
		cond.Broadcast()
		mu.Unlock()
	}()

	mu.Lock()
	for !ready {
		cond.Wait()
	}
	mu.Unlock()
	fmt.Println("条件成立，继续执行")
}', '进阶', '', 292 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'sync.Cond 条件变量');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'sync.Pool 对象复用', '临时对象池降低 GC 压力', 'sync.Pool 缓存临时对象供复用：Get 取一个（没有则调 New 新建），Put 归还。典型场景是高频创建的临时缓冲，如 encoding/json 的编码缓冲、HTTP 处理的临时对象。

核心价值是减少分配次数从而降低 GC 压力。对每秒创建销毁大量小对象的热路径，Pool 常带来明显的延迟和吞吐改善。

铁律：取出后必须重置状态再使用（残留数据是经典 bug）；对象生命周期不确定——GC 会随时清空 Pool，它只优化分配不能用于缓存持久数据；Put 前清掉大字段引用避免内存滞留。', 'package main

import (
	"bytes"
	"fmt"
	"sync"
)

var bufPool = sync.Pool{
	New: func() any {
		return new(bytes.Buffer)
	},
}

func format(id int) string {
	buf := bufPool.Get().(*bytes.Buffer)
	buf.Reset() // 必须重置
	defer bufPool.Put(buf)
	fmt.Fprintf(buf, "record-%04d", id)
	return buf.String()
}

func main() {
	var wg sync.WaitGroup
	for i := 0; i < 5; i++ {
		wg.Add(1)
		go func(n int) {
			defer wg.Done()
			fmt.Println(format(n))
		}(i)
	}
	wg.Wait()
}', '进阶', '', 293 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'sync.Pool 对象复用');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'sync.Map 的两大适用场景', '读多写少或键集合不相交时用 sync.Map', 'sync.Map 是并发安全 map，读路径免锁。官方明确的两个适用场景：一、读多写极少（如配置表）；二、多 goroutine 操作不相交的键集合（如按连接 ID 存会话）。

不匹配的场景：写频繁且键有竞争时，写路径要加锁且双 map 迁移开销大，往往不如 map+RWMutex 甚至分片锁。

API 与原生 map 不同：Load/Store/Delete/LoadOrStore/Range，没有 len，Range 顺序随机。选型前先确认场景真的匹配，否则普通 map 加锁更优。', 'package main

import (
	"fmt"
	"sync"
)

func main() {
	var m sync.Map
	var wg sync.WaitGroup

	for i := 0; i < 10; i++ {
		wg.Add(1)
		go func(n int) {
			defer wg.Done()
			m.Store(n, n*n)
		}(i)
	}
	wg.Wait()

	if v, ok := m.Load(7); ok {
		fmt.Println("7 的平方:", v)
	}
	actual, loaded := m.LoadOrStore(3, 999)
	fmt.Println("3 已存在:", loaded, "值:", actual)

	count := 0
	m.Range(func(k, v any) bool {
		count++
		return true
	})
	fmt.Println("共", count, "个键")
}', '进阶', '', 294 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'sync.Map 的两大适用场景');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'atomic 原子操作家族', '无锁的原子读改写指令封装', 'sync/atomic 提供 CPU 级别的原子操作：Add（原子加减）、Load（原子读）、Store（原子写）、Swap（原子交换并返回旧值）、CompareAndSwap（CAS，比较并交换）。全部基于硬件指令，无锁、无 goroutine 挂起。

适用面：计数器、状态标志、指针切换（如配置热更新的 copy-on-write）。比 Mutex 轻量，且不会阻塞调度。

注意：操作数必须对齐（64 位操作要求 8 字节对齐，老 Go 在 32 位平台要特别注意结构体字段顺序）；原子操作只保证单个变量的一致，多变量不变式仍需锁；不要对同一变量混用原子与非原子访问。', 'package main

import (
	"fmt"
	"sync"
	"sync/atomic"
)

func main() {
	var counter atomic.Int64
	var wg sync.WaitGroup
	for i := 0; i < 100; i++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			counter.Add(1)
		}()
	}
	wg.Wait()
	fmt.Println("原子计数:", counter.Load())

	var flag atomic.Bool
	fmt.Println("Swap 返回旧值:", flag.Swap(true))
	fmt.Println("当前值:", flag.Load())
}', '核心', '', 295 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'atomic 原子操作家族');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'CAS 无锁算法基石', 'CompareAndSwap 实现乐观并发', 'CAS(old, new) 语义：仅当当前值等于 old 时才更新为 new，并返回是否成功。它是乐观锁的核心——读值、计算新值、尝试提交，冲突则重试。整个过程无锁，失败成本低。

用 CAS 可实现无锁计数器（Add 的内部就是它）、无锁栈、状态机转换（仅当处于状态 A 时切到 B，天然防重复转换）。

陷阱是 ABA 问题：值从 A 变 B 又变回 A，CAS 察觉不到中间变化，对指针型结构可能导致错误。解决用版本号/标记位。复杂不变式别硬用 CAS，老老实实用 Mutex 往往更可靠。', '', '进阶', '', 296 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'CAS 无锁算法基石');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'atomic 类型化 API', 'atomic.Int64 等类型更安全易用', 'Go 1.19 起 atomic 提供类型化封装：atomic.Int64、atomic.Bool、atomic.Pointer[T]、atomic.Value。把变量声明为原子类型后，所有访问被迫经过原子方法，从类型层面杜绝裸读写。

相比函数式 API（atomic.AddInt64(&x, 1)），类型化版本还自动保证内存对齐，消除 32 位平台的对齐陷阱。

选型：单值用 atomic.Int64/Bool；原子替换整个不可变结构用 atomic.Pointer[T]（copy-on-write 热更新的标准做法）；任意类型用 atomic.Value。', 'package main

import (
	"fmt"
	"sync"
	"sync/atomic"
)

type Config struct{ Rate int }

func main() {
	var cfg atomic.Pointer[Config]
	cfg.Store(&Config{Rate: 100})

	var wg sync.WaitGroup
	for i := 0; i < 3; i++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			fmt.Println("读到 Rate:", cfg.Load().Rate)
		}()
	}

	cfg.Store(&Config{Rate: 200}) // 原子换指针
	wg.Wait()
	fmt.Println("更新后:", cfg.Load().Rate)
}', '核心', '', 297 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'atomic 类型化 API');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'atomic 与 Mutex 选型原则', '单变量用 atomic，多变量不变式用锁', '选 atomic 的时机：保护的是单个数值/指针/布尔；操作是简单的读、写、加减、交换；热路径对延迟敏感；不允许阻塞（如信号处理风格的路径）。计数器、开关、配置指针是其主场。

选 Mutex 的时机：要维持多个字段间的不变式（如「len 与 cap 一致」）；临界区包含复杂逻辑或 IO；需要条件等待。锁表达力强于原子操作。

性能认知纠偏：atomic 并非总是更快——高竞争下单变量 CAS 重试风暴可能输给 Mutex（Mutex 有排队公平性）；低竞争下两者都很快。正确性约束（不变式范围）才是第一选型标准，性能差异要用 benchmark 说话。', '', '进阶', '', 298 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'atomic 与 Mutex 选型原则');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'context.Background 与 TODO', '两个空根上下文的语义分工', 'context.Background() 返回永不为 nil、永不取消、无值的根 context，通常由 main、init 或顶层请求入口使用。它是所有派生 context 的源头。

context.TODO() 语义相同但表达「此处 context 尚未明确，待补充」——调用链中间临时占位、重构过渡时使用。静态检查工具能统计 TODO 帮助追踪遗留点。

纪律：只有根位置用 Background；拿到请求的第一时间就把它作为根传递下去；不要为了省事在深处用 Background 另起炉灶，那会切断取消链。', '', '核心', '', 299 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'context.Background 与 TODO');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'context.WithCancel 手动取消', '显式触发取消信号下游全部感知', 'WithCancel 返回子 context 和 cancel 函数。调用 cancel() 后，ctx.Done() 关闭、ctx.Err() 返回 context.Canceled，所有监听 Done 的下游 goroutine 收到信号。

两条铁律：cancel 必须被调用（推荐 defer cancel()），否则派生 context 的资源（Done channel 等）要等父级取消才释放，造成泄漏——go vet 的 lostcancel 检查专抓这个；cancel 是幂等的，多次调用安全。

典型场景：搜索出结果后取消其余请求、流水线提前终止、把「用户断开」信号翻译给内部任务。', 'package main

import (
	"context"
	"fmt"
	"time"
)

func worker(ctx context.Context, id int) {
	for {
		select {
		case <-ctx.Done():
			fmt.Printf("worker %d 退出: %v\n", id, ctx.Err())
			return
		default:
			time.Sleep(10 * time.Millisecond)
		}
	}
}

func main() {
	ctx, cancel := context.WithCancel(context.Background())
	go worker(ctx, 1)
	go worker(ctx, 2)
	time.Sleep(35 * time.Millisecond)
	cancel()
	time.Sleep(20 * time.Millisecond)
	fmt.Println("main 结束")
}', '核心', '', 300 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'context.WithCancel 手动取消');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'context.WithTimeout 超时控制', '到点自动取消，超时治理标准件', 'WithTimeout(parent, d) 创建 d 时间后自动取消的 context。超时触发后 ctx.Err() 返回 context.DeadlineExceeded，区别于手动取消的 Canceled。

它是所有外部调用的保护壳：HTTP、DB、RPC 都应包一层超时 context，防止下游挂死拖垮自身。defer cancel() 依然必须写，提前完成时及时释放定时器资源。

级联原则：层层设超时时内层必须小于外层；内层可用 ctx.Deadline() 查询剩余预算并据此收缩，避免外层早已放弃、内层还在慢慢重试。', 'package main

import (
	"context"
	"fmt"
	"time"
)

func slowQuery(ctx context.Context) error {
	select {
	case <-time.After(200 * time.Millisecond):
		fmt.Println("查询完成")
		return nil
	case <-ctx.Done():
		return ctx.Err()
	}
}

func main() {
	ctx, cancel := context.WithTimeout(context.Background(), 50*time.Millisecond)
	defer cancel()

	if err := slowQuery(ctx); err != nil {
		fmt.Println("失败:", err)
	}
}', '核心', '', 301 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'context.WithTimeout 超时控制');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'context.WithDeadline 截止时间', '指定绝对时间点触发取消', 'WithDeadline(parent, t) 在绝对时间 t 到达时取消 context。与 WithTimeout 的相对时长不同，它适合「整个流程必须在某时刻前完成」的场景，如批量任务的全局 deadline、对齐上游传来的截止时间。

如果父 context 的 deadline 更早，以更早者为准——deadline 只能收紧不能放宽，这是 context 链的重要安全性质。

实践：多数情况 WithTimeout 更直观；跨服务传播 deadline 时，入口解析出绝对时间后用 WithDeadline 续接，保证全链路预算一致。', '', '进阶', '', 302 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'context.WithDeadline 截止时间');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'context.WithValue 正确用法', '只传请求域元数据，不传业务参数', 'WithValue 在 context 里挂键值对，随调用链传递。合法用途是请求域的横切元数据：trace ID、登录用户、租户 ID、认证 token。key 应使用未导出的自定义类型（避免冲突），如 type ctxKey string。

明确反模式：把函数的可选参数、业务数据塞进 context——这让依赖隐身、签名说谎，且值类型断言不安全。参数就该写在函数签名里。

读取用 ctx.Value(key)，返回值是 any，必须做类型断言并处理不存在的情况。整条链上只有真正需要该元数据的底层（日志、鉴权）才读，中间层只负责透传。', 'package main

import (
	"context"
	"fmt"
)

type ctxKey string

const traceKey ctxKey = "traceID"

func handle(ctx context.Context) {
	if id, ok := ctx.Value(traceKey).(string); ok {
		fmt.Println("处理请求, trace:", id)
	} else {
		fmt.Println("无 trace 信息")
	}
}

func main() {
	ctx := context.WithValue(context.Background(), traceKey, "abc-123")
	handle(ctx)
	handle(context.Background())
}', '进阶', '', 303 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'context.WithValue 正确用法');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'context 作为第一参数传递', 'ctx context.Context 是签名第一参数', 'Go 社区铁律：需要 context 的函数把 ctx context.Context 作为第一个参数，命名统一为 ctx。标准库（net/http、database/sql、os/exec）全部如此，保持一致让调用者形成肌肉记忆。

禁止事项：不要把 context 存进结构体字段（请求结束后 context 失效，存起来复用会拿到过期信号，也是 data race 高发区）；不要传 nil context，不确定就传 context.TODO()。

例外：结构体生命周期等于单个请求时可存 ctx，但需文档注明。跨 API 边界时 ctx 永远显式走参数。', '', '工程', '', 304 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'context 作为第一参数传递');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'ctx.Done 与 ctx.Err 配合', 'Done 感知取消，Err 说明原因', 'ctx.Done() 返回一个 channel，context 取消时关闭；ctx.Err() 返回取消原因：Canceled（主动取消）或 DeadlineExceeded（超时），未取消时为 nil。判断顺序：先 select Done 确认已取消，再读 Err——反了会读到 nil。

后台 goroutine 的标准骨架：for { select { case <-ctx.Done(): return; case 做一轮工作: } }，把 Done 检查放在每轮开头，保证取消快速生效。

应把 ctx.Err() 向上传递，让调用方区分「真错误」与「被取消」，监控和重试都依赖这个区分。', 'package main

import (
	"context"
	"fmt"
	"time"
)

func loop(ctx context.Context) error {
	for i := 0; ; i++ {
		select {
		case <-ctx.Done():
			fmt.Println("第", i, "轮后收到取消")
			return ctx.Err()
		case <-time.After(15 * time.Millisecond):
			// 模拟一轮工作
		}
	}
}

func main() {
	ctx, cancel := context.WithTimeout(context.Background(), 50*time.Millisecond)
	defer cancel()
	err := loop(ctx)
	fmt.Println("退出原因:", err)
}', '核心', '', 305 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'ctx.Done 与 ctx.Err 配合');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'context 取消的级联传播', '父取消则子全部取消，反向不成立', 'context 形成树：每次 WithCancel/WithTimeout/WithValue 都生成子节点。父节点取消时，整棵子树递归取消——一个入口取消信号能停掉整串后台任务，这是 context 最核心的价值。

反向不成立：子取消不影响父和兄弟节点。cancel 函数只影响自己的子树。

传播的前提是每一层都乖乖传递：任何一层用 Background 另起根、或忽略 ctx 直接裸跑，取消链就断了。排查「取消了但任务还在跑」时，首先检查链路上是否有断点，其次检查 goroutine 是否真的在 select ctx.Done()。', '', '核心', '', 306 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'context 取消的级联传播');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'errgroup 并发收集错误', '一组并发任务，任一失败可整体取消', 'golang.org/x/sync/errgroup 在 WaitGroup 之上封装错误收集：g.Go(fn) 启动任务，fn 返回 error；g.Wait() 等全部完成并返回第一个非 nil 错误，比裸 WaitGroup+手动收集干净得多。

配合 errgroup.WithContext(ctx)：任一任务出错时派生 ctx 立即取消，其余任务监听 ctx.Done 提前止损——「第一个失败，全局收兵」。

注意：默认不限并发数，任务多时用 g.SetLimit(n)；Wait 只返回最先发生的错误，需要全量错误时自己用 channel 收集。', '', '进阶', '', 307 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'errgroup 并发收集错误');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'os/signal 捕获退出信号', '优雅退出的第一步是监听 SIGTERM', '服务收到 SIGTERM（K8s 滚动更新）或 SIGINT（Ctrl+C）时不应直接猝死，而是完成在途请求再退出。signal.Notify(ch, sig...) 把信号转成 channel 消息，主流程监听后执行清理。

要点：信号 channel 必须带缓冲（通常 1），信号投递是非阻塞的，无缓冲可能丢失；SIGKILL 无法捕获，K8s 的 terminationGracePeriodSeconds 就是留给优雅退出的窗口。

清理清单：停止接收新请求（http.Server.Shutdown）、等待在途任务、刷盘关连接，每步都要有超时兜底。', 'package main

import (
	"fmt"
	"os"
	"os/signal"
	"syscall"
	"time"
)

func main() {
	sigCh := make(chan os.Signal, 1)
	signal.Notify(sigCh, syscall.SIGINT, syscall.SIGTERM)

	go func() {
		time.Sleep(50 * time.Millisecond)
		// 模拟外部发来中断信号
		syscall.Kill(syscall.Getpid(), syscall.SIGINT)
	}()

	sig := <-sigCh
	fmt.Println("收到信号:", sig)
	fmt.Println("开始优雅清理...")
	time.Sleep(20 * time.Millisecond)
	fmt.Println("清理完成，退出")
}', '工程', '', 308 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'os/signal 捕获退出信号');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'signal.NotifyContext 优雅退出', '信号转 context，取消链自动传导', 'signal.NotifyContext 把信号监听与 context 结合：收到信号时返回的 ctx 被取消。程序的整条取消链（HTTP 服务、后台任务、DB 操作）都挂在这棵树上，一处信号、全树收兵。

骨架：ctx, stop := signal.NotifyContext(context.Background(), syscall.SIGTERM)；defer stop()；ctx 传给长驻组件；收尾用带超时的 shutdown context。

相比手写 signal channel，它把取消统一进 context 体系。第二次信号可用 stop() 恢复默认行为强制退出。', '', '进阶', '', 309 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'signal.NotifyContext 优雅退出');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'time.Ticker 周期任务', '固定间隔触发的时间 channel', 'time.NewTicker(d) 返回按固定间隔向 C channel 发时间的 Ticker，配合 for range ticker.C 就是标准定时轮询骨架：健康检查、缓存刷新、指标上报。

与 time.Sleep 循环的区别：Ticker 按固定节拍对齐，处理耗时不顺延（错过的心跳会合并）；Sleep 循环是「干完再等」，周期会漂移。要节拍用 Ticker，要间隔用 Sleep。

必须 ticker.Stop()——不 Stop 的 Ticker 不会被 GC，循环里忘 Stop 是泄漏高发点。处理逻辑若可能超过间隔，要考虑跳过本次还是并发执行。', '', '核心', '', 310 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'time.Ticker 周期任务');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'time.After 的泄漏注意点', '循环中反复 time.After 会堆积 Timer', 'time.After(d) 创建一个一次性 Timer 并返回其 channel，写法极简，所以被广泛用在 select 超时里。问题在循环：每次循环都新建 Timer，旧的即使不再使用也要等 d 到期才被回收，高频循环会造成 Timer 大量堆积。

Go 1.23 之后未引用的 Timer 可被 GC 回收，老版本则必须等触发。但即便新版本，高频路径显式管理仍更可控。

推荐替代：循环外创建一个 time.Timer，循环内 Reset 复用，或干脆把超时逻辑合并进 context。记住 time.After 适合「一次性、低频」的超时场景，不适合热循环。', 'package main

import (
	"fmt"
	"time"
)

func main() {
	// 推荐：Timer 复用而非循环 time.After
	timer := time.NewTimer(500 * time.Millisecond)
	defer timer.Stop()

	for i := 0; i < 3; i++ {
		if !timer.Stop() {
			<-timer.C // 排空残留
		}
		timer.Reset(20 * time.Millisecond)
		<-timer.C
		fmt.Println("第", i+1, "次触发")
	}
}', '进阶', '', 311 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'time.After 的泄漏注意点');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Timer Stop 与 Reset 陷阱', 'Stop 后必须判断是否排空 channel', 'Timer 最凶险的细节：Stop() 返回 false 表示已触发或已 Stop，channel 里可能还躺着值。直接 Reset 后读 channel，可能读到上周期残留，逻辑悄悄错位。

安全 Reset 模式：if !t.Stop() { select { case <-t.C: default: } } 先排空，再 t.Reset(d)。有缓冲的 timer.C 容量为 1，select+default 排空最稳妥（Go 1.23 起大幅缓解，老代码必须会）。

文档要求 Reset 前先 Stop 并排空。把「Stop-排空-Reset」封装成工具函数是成熟团队的共识。', 'package main

import (
	"fmt"
	"time"
)

func resetTimer(t *time.Timer, d time.Duration) {
	if !t.Stop() {
		select {
		case <-t.C:
		default:
		}
	}
	t.Reset(d)
}

func main() {
	t := time.NewTimer(time.Hour)
	defer t.Stop()

	resetTimer(t, 20*time.Millisecond)
	start := time.Now()
	<-t.C
	fmt.Println("Reset 后触发，耗时约:", time.Since(start).Round(time.Millisecond))
}', '进阶', '', 312 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'Timer Stop 与 Reset 陷阱');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'time.AfterFunc 延迟回调', '到期后在独立 goroutine 执行函数', 'time.AfterFunc(d, f) 创建一个 Timer，d 到期后在自己的 goroutine 里执行 f。与 NewTimer 的区别是它不需要 channel 收发，适合「超时后自动执行某动作」：超时关闭连接、延迟重试、自动解锁兜底。

返回的 *Timer 可 Stop：f 尚未执行则取消返回 true；已在执行则返回 false（f 会跑完）。因此 f 的执行与 Stop 之间存在竞态，f 内部要幂等或自带状态检查。

注意 f 在独立 goroutine 运行，访问共享数据同样需要同步；f 里 panic 会 crash 整个进程，必要时自行 recover。', '', '进阶', '', 313 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'time.AfterFunc 延迟回调');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '令牌桶限流思想', '匀速发牌，桶满溢出，取牌通行', '令牌桶算法：系统以恒定速率往桶里放令牌，桶有容量上限；每个请求先取令牌，取到就放行，取不到就拒绝或等待。它天然支持突发——桶里积攒的令牌允许短时超速率消费，随后回归均值。

对比漏桶：漏桶强制匀速流出、抹平突发；令牌桶允许有限突发，更适合互联网流量特征。

Go 生态标准实现是 golang.org/x/time/rate：rate.NewLimiter(rate.Every(100*time.Millisecond), 10) 即每秒 10 个、突发 10；Allow 非阻塞尝试，Wait(ctx) 阻塞等待。手写理解版用 Ticker 往缓冲 channel 投令牌即可。', 'package main

import (
	"fmt"
	"time"
)

func main() {
	// 手写理解版：每 20ms 投一个令牌，桶容量 3
	tokens := make(chan struct{}, 3)
	ticker := time.NewTicker(20 * time.Millisecond)
	defer ticker.Stop()
	go func() {
		for range ticker.C {
			select {
			case tokens <- struct{}{}:
			default:
			}
		}
	}()

	granted, rejected := 0, 0
	for i := 0; i < 8; i++ {
		select {
		case <-tokens:
			granted++
		default:
			rejected++
		}
		time.Sleep(10 * time.Millisecond)
	}
	fmt.Println("放行:", granted, "拒绝:", rejected)
}', '进阶', '', 314 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '令牌桶限流思想');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '数据竞争与 -race 检测', '竞态检测器让并发 bug 现形', '数据竞争：两个 goroutine 同时访问同一变量且至少一个是写、又没有同步保护。它破坏 Go 内存模型，结果不可预测——轻则脏数据，重则 map 崩溃、调度器异常。

检测手段：go run -race / go test -race / go build -race。运行时检测器基于 happens-before 追踪，能精确报出冲突的两个访问点堆栈。性能开销约 2-10 倍，适合测试与预发环境，不建议长期开在生产。

纪律：CI 里全部测试跑 -race；压测环境定期跑；code review 见共享可变状态就问一句「同步在哪」。竞争不是概率问题，是没炸的定时炸弹。', 'package main

import (
	"fmt"
	"sync"
	"sync/atomic"
)

func main() {
	// 用 atomic 修复的计数器，-race 下无告警
	var n atomic.Int64
	var wg sync.WaitGroup
	for i := 0; i < 10; i++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			n.Add(1)
		}()
	}
	wg.Wait()
	fmt.Println("安全计数:", n.Load())
	fmt.Println("试试把 Add 换成普通 int++，加 -race 运行观察报告")
}', '核心', '', 315 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '数据竞争与 -race 检测');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'happens-before 内存模型', '无同步则读写顺序不可见', 'Go 内存模型回答：一个 goroutine 的写，何时对另一个 goroutine 的读可见？答案是存在 happens-before 链时才可见。没有同步的并发读写，编译器和 CPU 都可能重排、缓存，读到旧值甚至撕裂值。

建立 happens-before 的同步操作：原子读写、Mutex 的 Unlock 先于后续 Lock、channel 的发送先于对应接收、close 先于接收返回零值、Once 的 Do 完成先于后续 Do 返回。

实践推论：别写「靠巧合正确」的代码（裸 flag 轮询）；共享状态要么走 channel，要么 atomic，要么加锁，没有第四条路。', 'package main

import (
	"fmt"
	"sync"
)

func main() {
	var x int
	var wg sync.WaitGroup
	wg.Add(2)

	go func() {
		defer wg.Done()
		x = 42 // 写
	}()
	go func() {
		defer wg.Done()
		fmt.Println("读到的值可能是 0 或 42:", x) // 无同步，结果未定义
	}()
	wg.Wait()

	// 正确：channel 建立 happens-before
	ch := make(chan struct{})
	var y int
	go func() {
		y = 100
		close(ch) // close happens-before 接收返回
	}()
	<-ch
	fmt.Println("同步后读到:", y)
}', '进阶', '', 316 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'happens-before 内存模型');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '无锁编程简介', '用原子指令替代互斥锁的编程方式', '无锁（lock-free）编程不依赖互斥锁，而用 CAS 等原子指令构建并发数据结构：无锁队列、无锁栈、状态机。优势是无竞争时高吞吐、无死锁、单 goroutine 挂起不阻塞他人。

代价是复杂度陡增：CAS 重试循环、ABA 问题、内存回收（被读节点何时能释放）都要精心设计，正确性极难验证。Go 里手动管理内存回收尤其别扭。

务实建议：业务代码优先 Mutex/channel——绝大多数负载下足够快且正确性有保障。无锁技术留给基础设施（runtime、sync.Map），且必须配 -race 与压测验证。读懂源码比手写更有价值。', '', '进阶', '', 317 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '无锁编程简介');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'CSP 与共享内存两种哲学', 'Go 鼓励通信共享内存而非共享内存通信', 'Go 的座右铭：Do not communicate by sharing memory; share memory by communicating。CSP 哲学下数据通过 channel 流动，所有权随消息转移，天然避免共享状态——没有共享就没有竞争。

对照传统共享内存哲学（Java/C++ 风格）：一堆线程围着共享数据结构加锁。锁保护的是「地方」，channel 传递的是「东西」。

务实边界：这不是非黑即白。简单计数用 atomic、缓存用 RWMutex 都合理；CSP 更适合流水线、事件流、所有权清晰的场景。两种哲学都懂、按问题形态选，才是成熟的并发观。', '', '核心', '', 318 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'CSP 与共享内存两种哲学');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '循环变量捕获陷阱', 'goroutine 闭包引用循环变量的经典坑', 'Go 1.22 之前，for 循环变量每次迭代复用同一变量。go func() { fmt.Println(i) }() 这种闭包里，goroutine 运行时循环可能已结束，打印全是最后一个值——经典面试题。

修复方式（1.22 前）：参数传值 go func(n int){...}(i)，或循环内 v := i 复制。Go 1.22 起循环变量每次迭代新建，闭包捕获直接安全。

同类陷阱：range 取地址 for _, v := range items { ptrs = append(ptrs, &v) }，1.22 前所有指针指向同一变量。规则：闭包和取地址都别信循环变量，显式复制。', 'package main

import (
	"fmt"
	"sync"
)

func main() {
	var wg sync.WaitGroup
	for i := 0; i < 3; i++ {
		wg.Add(1)
		go func(n int) { // 参数传值，安全
			defer wg.Done()
			fmt.Println("goroutine 看到:", n)
		}(i)
	}
	wg.Wait()
	// Go 1.22+ 下直接闭包捕获 i 也安全，老版本必须传参
}', '核心', '', 319 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '循环变量捕获陷阱');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'for-select 循环的陷阱', 'select 在 for 里要正确处理关闭与退出', 'for-select 是事件循环骨架，但有几个暗坑。其一：case 里从已关闭 channel 读到零值后继续循环，变成忙循环空转 CPU——必须在 ok 为 false 时把该 channel 置 nil 或退出。

其二：continue 只作用于 for 而非 select；想在 select 外做判断要理清层级。其三：循环里混入阻塞操作会让其他 case 饿死，每个分支都必须快速返回。

其四：default 在 for 里意味着忙轮询。要么去掉 default 纯阻塞，要么在 default 里 Gosched/睡眠。写 for-select 时先画好每个分支的退出路径。', 'package main

import (
	"fmt"
	"time"
)

func main() {
	ch := make(chan int, 2)
	ch <- 1
	ch <- 2
	close(ch)

	for ch != nil {
		select {
		case v, ok := <-ch:
			if !ok {
				fmt.Println("channel 关闭，置 nil 防忙循环")
				ch = nil
				continue
			}
			fmt.Println("值:", v)
		case <-time.After(time.Second):
			fmt.Println("兜底超时")
			ch = nil
		}
	}
	fmt.Println("循环正常退出")
}', '进阶', '', 320 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'for-select 循环的陷阱');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '并发安全单例模式', 'Once 与 double-check 两种实现', 'Go 里最稳的单例是 sync.Once：Do 内初始化，天然内存安全，无锁快路径。多数场景这是唯一需要的写法。

double-check locking（两次检查+锁）在 C++/Java 里是经典，但在 Go 里裸写是错的：第一次无锁检查发现非 nil 时，对象可能还没初始化完（指令重排），别的 goroutine 读到半成品。要用就必须配 atomic.Pointer 做同步，复杂度反而高于 Once。

结论：业务代码用 sync.Once（或 sync.OnceValue）；读源码遇到 double-check 时确认它有没有原子同步，没有就是 bug。', '', '核心', '', 321 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '并发安全单例模式');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '读写锁缓存模式', 'RWMutex 保护 map 的读缓存', '最经典的缓存结构：RWMutex + map。Get 走 RLock 快路径，Set/Delete 走 Lock 写路径。读多写少（如热点配置、会话信息）时性能远好于全局 Mutex。

注意 Get 里若要做「缓存未命中则回源加载」，回源逻辑不能持锁做（慢 IO 阻塞所有读者），标准模式是：RLock 查 → 未命中释放锁 → 回源 → Lock 写入（写入前 double-check 是否已被别的 goroutine 填上）。防止并发回源击穿可用 singleflight。

清理过期项的后台 goroutine 要用写锁，且批量删除时控制单次持锁时间，避免长时间阻塞读者。', 'package main

import (
	"fmt"
	"sync"
)

type Cache struct {
	mu sync.RWMutex
	m  map[string]string
}

func (c *Cache) Get(key string) (string, bool) {
	c.mu.RLock()
	defer c.mu.RUnlock()
	v, ok := c.m[key]
	return v, ok
}

func (c *Cache) Set(key, val string) {
	c.mu.Lock()
	defer c.mu.Unlock()
	c.m[key] = val
}

func main() {
	c := &Cache{m: make(map[string]string)}
	var wg sync.WaitGroup
	for i := 0; i < 5; i++ {
		wg.Add(1)
		go func(n int) {
			defer wg.Done()
			key := fmt.Sprint(n % 2)
			c.Set(key, "value"+key)
			v, _ := c.Get(key)
			fmt.Println("读到:", v)
		}(i)
	}
	wg.Wait()
}', '进阶', '', 322 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '读写锁缓存模式');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '批量任务并发控制', '有界并发处理一批任务的标准骨架', '处理一批任务（如批量调 API）的标准骨架三选一：信号量 channel 限并发、errgroup.SetLimit、或 worker pool。核心约束都是：并发度有上限、结果可收集、失败可处理、能响应取消。

骨架要点：任务索引进 channel，worker 消费；结果带索引写回预分配切片（避免加锁）；ctx 贯穿全程；整体超时在外层 WithTimeout。

坑位提醒：不要为了省事一次性起全部 goroutine 再用信号量闸（万级任务没问题，百万级 goroutine 本身也是开销）；失败策略要想清——快速失败（取消全部）还是尽力而为（收集错误继续）。', 'package main

import (
	"context"
	"fmt"
	"sync"
	"time"
)

func main() {
	ctx, cancel := context.WithTimeout(context.Background(), 2*time.Second)
	defer cancel()

	tasks := []int{1, 2, 3, 4, 5, 6, 7, 8}
	results := make([]string, len(tasks))
	sem := make(chan struct{}, 3) // 最多 3 并发
	var wg sync.WaitGroup

	for i, t := range tasks {
		wg.Add(1)
		go func(idx, task int) {
			defer wg.Done()
			select {
			case sem <- struct{}{}:
				defer func() { <-sem }()
			case <-ctx.Done():
				return
			}
			time.Sleep(30 * time.Millisecond)
			results[idx] = fmt.Sprintf("task-%d-done", task)
		}(i, t)
	}
	wg.Wait()
	fmt.Println(results)
}', '进阶', '', 323 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '批量任务并发控制');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '并发安全计数器三种写法', 'Mutex、atomic、channel 各擅其场', '计数器是并发入门的试金石，三种写法各有定位。Mutex 版：表达力最强，可在锁内做复合逻辑（如按区间统计），通用但竞争下有阻塞成本。

atomic 版：atomic.Int64 的 Add/Load，无锁最快，适合纯计数；缺点是只能单变量，想顺带记录别的字段就不行。

channel 版：起一个 owner goroutine 独占计数器，他人通过 channel 发「加一」消息——CSP 风格，无锁且可扩展（顺带做批量、采样），代价是多一个 goroutine 和消息开销。压测数据说话：高竞争纯计数 atomic 最优，但三者语义正确才是前提。', 'package main

import (
	"fmt"
	"sync"
	"sync/atomic"
)

func main() {
	// 写法一：Mutex
	var mu sync.Mutex
	n1 := 0
	var wg sync.WaitGroup
	for i := 0; i < 100; i++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			mu.Lock()
			n1++
			mu.Unlock()
		}()
	}
	wg.Wait()
	fmt.Println("Mutex 版:", n1)

	// 写法二：atomic
	var n2 atomic.Int64
	for i := 0; i < 100; i++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			n2.Add(1)
		}()
	}
	wg.Wait()
	fmt.Println("atomic 版:", n2.Load())

	// 写法三：channel owner
	inc := make(chan struct{})
	done := make(chan int)
	go func() {
		n := 0
		for range inc {
			n++
		}
		done <- n
	}()
	for i := 0; i < 100; i++ {
		inc <- struct{}{}
	}
	close(inc)
	fmt.Println("channel 版:", <-done)
}', '核心', '', 324 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '并发安全计数器三种写法');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'map 并发读写致命崩溃', '并发写 map 直接 fatal，不可 recover', 'Go 原生 map 不是并发安全的。运行时内置检测：发现并发写（或读写并发）直接抛出 fatal error: concurrent map writes——这是不可 recover 的致命错误，进程直接死，panic/recover 救不了。

设计意图：map 内部扩容迁移状态复杂，静默容忍竞争会产生更难查的腐坏数据，干脆快速失败。

解决方案三选：map+sync.RWMutex（通用首选）、sync.Map（读多写少或键不相交）、分片锁 map（高并发热点）。另外注意「只读不写」的 map 天然并发安全——初始化完成后不再修改的 map 可放心共享读。', 'package main

import (
	"fmt"
	"sync"
)

type SafeCounter struct {
	mu sync.RWMutex
	m  map[string]int
}

func (c *SafeCounter) Inc(key string) {
	c.mu.Lock()
	defer c.mu.Unlock()
	c.m[key]++
}

func (c *SafeCounter) Get(key string) int {
	c.mu.RLock()
	defer c.mu.RUnlock()
	return c.m[key]
}

func main() {
	c := &SafeCounter{m: make(map[string]int)}
	var wg sync.WaitGroup
	for i := 0; i < 50; i++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			c.Inc("visits")
		}()
	}
	wg.Wait()
	fmt.Println("visits:", c.Get("visits"))
	fmt.Println("若去掉锁并发写，进程将 fatal 崩溃")
}', '核心', '', 325 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'map 并发读写致命崩溃');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'goroutine 与 GC 的关系', 'goroutine 栈与逃逸对象都归 GC 管', 'goroutine 的内存足迹分两块：栈（初始 2KB，可增长）和逃逸到堆上的变量。goroutine 退出后栈被回收，但永久阻塞的 goroutine 永不退出——它的栈和引用的所有堆对象都不能释放，这就是泄漏耗内存的本质。

GC 与调度协同：GC 标记阶段需要短暂 STW，goroutine 越多，扫描根集合越耗时。百万 goroutine 会明显拉长 GC 成本，「goroutine 不要钱」不等于随便开。

实务：goroutine 持有大 slice/map 引用要及时置 nil；长驻 goroutine 数量纳入监控；压测时关注 GC pause 与协程数的联动。', '', '进阶', '', 326 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'goroutine 与 GC 的关系');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'runtime 包常用函数', 'Gosched/GOMAXPROCS 等高频函数速览', 'runtime 包暴露调度器与运行时控制能力。高频函数：NumGoroutine() 存活协程数（泄漏监控）；GOMAXPROCS(n) 设置/查询并行度；NumCPU() 逻辑核数；Gosched() 主动让出 CPU。

Goexit() 终止当前 goroutine（defer 仍执行）；GC() 强制垃圾回收（调试用，生产别乱调）；ReadMemStats 读内存统计。

注意：Go 1.14 起已有基于信号的抢占式调度，死循环 goroutine 不再卡死调度器，Gosched 的必要性大减，更多是精细优化或测试手段。', 'package main

import (
	"fmt"
	"runtime"
	"time"
)

func main() {
	fmt.Println("CPU 核数:", runtime.NumCPU())
	fmt.Println("当前 goroutine 数:", runtime.NumGoroutine())

	go func() {
		time.Sleep(30 * time.Millisecond)
	}()
	fmt.Println("启动后:", runtime.NumGoroutine())

	runtime.Gosched() // 让出执行权
	var m runtime.MemStats
	runtime.ReadMemStats(&m)
	fmt.Printf("堆分配: %d MB\n", m.HeapAlloc/1024/1024)
	time.Sleep(50 * time.Millisecond)
}', '进阶', '', 327 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'runtime 包常用函数');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'NumCPU 与并行度调优', '按工作类型设定并发度的经验法则', '并发度没有万能公式，但有经验起点：CPU 密集型（加解密、序列化、计算）取 runtime.NumCPU()，超发只会增加切换开销；IO 密集型（网络、磁盘）可取 NumCPU 的数倍到数十倍，因为 goroutine 大部分时间在等 IO。

真正的上限往往在外部：数据库连接池大小、下游 API 配额、文件描述符上限。并发度应取「自身能力」与「下游承受力」的最小值，否则只是把压力转移成超时和重试。

调优方法：以现网指标为准做实验——固定负载逐步调并发度，观察吞吐与 P99 的拐点；盲目调大 GOMAXPROCS 或 worker 数而不看指标，是常见的无效优化。', '', '工程', '', 328 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'NumCPU 与并行度调优');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'channel 容量与背压', '缓冲大小是流量整形旋钮', '缓冲 channel 的容量决定背压何时生效：容量内生产不受阻，满了发送方被迫等待，生产速度被压回消费速度。这个「满了才堵」的特性是系统自我保护的核心机制。

容量过小（如无缓冲）：收发强同步，吞吐受慢方拖累，但延迟最低、内存最省；容量过大：生产者长期感知不到下游饱和，内存膨胀，故障时数据堆积在内存里丢失风险大。

实践：容量按「可接受的在途消息量」设定并纳入监控（len(ch) 接近 cap 告警）；关键链路宁可用无缓冲换取精确的背压传导，也不要用大缓冲制造「一切正常」的假象。', 'package main

import (
	"fmt"
	"time"
)

func main() {
	ch := make(chan int, 2) // 容量 2
	go func() {
		for i := 1; i <= 5; i++ {
			ch <- i
			fmt.Println("已投递:", i, "队列长度:", len(ch))
		}
		close(ch)
	}()

	for v := range ch {
		time.Sleep(30 * time.Millisecond) // 慢消费
		fmt.Println("消费:", v)
	}
}', '进阶', '', 329 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'channel 容量与背压');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '超时时间的级联设置', '内外层超时必须成比例收缩', '调用链 A→B→C 每层都设超时，若 C 的超时比 B 长，B 早就超时返回了，C 还在傻等——内层超时被外层截胡，白占资源。正确结构是洋葱式收缩：外层总预算 1s，B 给 800ms，C 给 500ms，逐层递减并留出序列化开销。

实操：内层不必硬编码，可用 ctx.Deadline() 读外层剩余预算，取 min(剩余×0.8, 默认值)。gRPC/HTTP 框架普遍自动传播 deadline。

超时不是越大越保险：过长超时让故障资源久不释放，从快失败变慢死亡。重试时总预算=单次超时×次数+退避，别把重试叠加成超时炸弹。', '', '工程', '', 330 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '超时时间的级联设置');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'chan struct{} 信号量用法', '零字节 channel 传信号不传数据', 'struct{} 是零大小类型，chan struct{} 收发不传输任何数据、不占元素内存，纯粹表达「事件发生」。它是 Go 并发里的标准信号载体：done channel、ticker 触发、任务就绪通知都用它。

配套惯例：发送 struct{}{} 表示「通知」，close 表示「广播」。接收方 <-ch 表示等待信号，v, ok := <-ch 中 ok=false 表示广播（关闭）。

不要滥用：如果真需要传数据就用 chan T，别用 chan struct{} 加共享变量组合（那又绕回共享内存的老路，还丢了类型安全）。信号就是信号，数据就是数据。', 'package main

import (
	"fmt"
	"sync"
)

func main() {
	ready := make(chan struct{})
	var wg sync.WaitGroup

	for i := 1; i <= 3; i++ {
		wg.Add(1)
		go func(id int) {
			defer wg.Done()
			<-ready // 等发令枪
			fmt.Printf("goroutine %d 起跑\n", id)
		}(i)
	}

	fmt.Println("各就各位...")
	close(ready) // 广播：所有等待者同时放行
	wg.Wait()
	fmt.Println("全部完成")
}', '核心', '', 331 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'chan struct{} 信号量用法');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Mutex 零值可用与嵌入设计', '锁的声明方式体现所有权设计', 'sync.Mutex 零值就是解锁状态，无需初始化，var mu sync.Mutex 或作为结构体字段即可用——这是 sync 包「零值可用」哲学的体现，WaitGroup、Once、RWMutex 同理。

设计上把锁和它保护的数据放进同一结构体，锁为私有字段。锁不导出，调用方无法绕过封装直接碰数据，不变式由方法保证。

反面教材：把 Mutex 嵌入结构体（type T struct { sync.Mutex }）会把 Lock/Unlock 提升为公开方法，外部可在错误时机加解锁。除非有意暴露，永远用命名字段。', '', '工程', '', 332 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'Mutex 零值可用与嵌入设计');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '锁与 channel 的选择口诀', '所有权转移用 channel，共享保护用锁', '经验口诀：数据的所有权需要转移（生产者做完交给消费者、流水线逐级加工）用 channel；数据要长期共享且多方随时读写（缓存、计数器、状态表）用锁。

再细化：channel 天然带同步与解耦，适合编排 goroutine 的生命周期与协作流程；锁更贴近「内存里的共享对象」，写起来直接，但要自己管理临界区。

两者可组合：channel 编排流程，锁保护 channel 之外必须共享的小状态。警惕反模式：既用 channel 传指针又用锁保护它——所有权混乱，两套同步机制互相干扰，是最难查的 bug 温床。', '', '核心', '', 333 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '锁与 channel 的选择口诀');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '并发代码的测试方法', '重复、随机、竞态检测三管齐下', '并发 bug 依赖特定调度时序，跑一次测试基本抓不到。三板斧：go test -race（竞态检测，必开）；go test -count=100 重复跑放大低概率失败；-cpu=1,2,4 变化并行度暴露时序假设。

写可测的并发代码：超时、间隔抽成参数（测试用小值）；用 channel/WaitGroup 等确定性同步替代 sleep 断言（time.Sleep 既慢又脆）；为 goroutine 泄漏写专项检查（前后 NumGoroutine 对比）。

进阶：用 stress 工具高频运行单测；对状态机类并发逻辑考虑 property-based 测试。', '', '工程', '', 334 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '并发代码的测试方法');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'goroutine 抢占式调度', '死循环 goroutine 不再拖垮调度器', '早期 Go 是协作式调度：goroutine 只有在函数调用、channel 操作等安全点才能让出，一个纯计算死循环能永久霸占 P，同 P 的其他 goroutine 全部饿死。

Go 1.14 引入基于信号的抢占：sysmon 发现某 goroutine 运行超过 10ms，就向所在 M 发 SIGURG 信号，强制打断并让出。从此长时间运行的 goroutine 也会被公平调度。

影响：依赖「死循环不让出」行为的代码（罕见但存在，如某些自旋锁实现）行为改变；写死循环加 Gosched 的老代码多数可以简化。理解抢占机制有助于分析「goroutine 明明没阻塞却没执行」的诡异问题。', '', '进阶', '', 335 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'goroutine 抢占式调度');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'goroutine 数量多少合适', '万级常态，关键在可控可退出', 'goroutine 很轻，万级甚至十万级存活是常态（如每连接一个）。但「轻」不等于零成本：每个 goroutine 至少占 2KB 栈（内存随数量线性涨），调度与 GC 扫描成本随数量增长，且失控增长几乎都是泄漏的信号。

判断健康与否的标准不是绝对数量，而是「数量是否与负载匹配且可回落」：空闲期 goroutine 数应回落到基线，持续爬升即泄漏。

控制手段：用 worker pool/信号量给并发度封顶；所有 goroutine 有明确的退出条件（context/done）；把 runtime.NumGoroutine 接入监控告警。数量策略的本质是资源配额管理。', '', '进阶', '', 336 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'goroutine 数量多少合适');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '多路 channel 合并消费', 'select 循环合并多个事件源', '一个 goroutine 同时监听多个 channel（控制指令、数据流、心跳），标准结构是 for+select 每个源一个 case，配合 ctx.Done 退出——Go 版事件循环。

要点：某源关闭后置 nil 摘除该 case；所有源消失后循环应能退出（全 nil 判断或依赖 ctx）；单个 case 的处理必须快速，耗时操作派发给别的 goroutine，否则其他源被饿死。

case 数量固定时 select 最方便；源动态增减（如监听一组扩缩容的连接）时，得为每个源起转发 goroutine 汇入统一 channel（fan-in 的动态版）。', 'package main

import (
	"context"
	"fmt"
	"time"
)

func main() {
	ctx, cancel := context.WithTimeout(context.Background(), 90*time.Millisecond)
	defer cancel()

	data := make(chan int)
	ctrl := make(chan string)
	go func() {
		for i := 1; i <= 3; i++ {
			data <- i
			time.Sleep(25 * time.Millisecond)
		}
	}()
	go func() {
		time.Sleep(40 * time.Millisecond)
		ctrl <- "flush"
	}()

	for {
		select {
		case v := <-data:
			fmt.Println("数据:", v)
		case c := <-ctrl:
			fmt.Println("指令:", c)
		case <-ctx.Done():
			fmt.Println("退出:", ctx.Err())
			return
		}
	}
}', '进阶', '', 337 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '多路 channel 合并消费');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '并发初始化顺序问题', '包级变量与 init 的并发安全边界', '包级变量与 init() 在 main 之前由单 goroutine 顺序执行，本身无并发问题。真正的风险在延迟初始化：全局对象首次使用时才建，多 goroutine 并发访问就必须用 sync.Once 或加锁保护。

另一个坑：init() 里启动 goroutine。此时依赖的全局状态可能尚未就绪（其他包 init 顺序未定），且 init 里起后台任务让测试难以控制生命周期。

纪律：能早初始化的放包级 var；懒加载用 sync.Once；init 只做纯内存准备，不碰网络、文件等外部资源；全局可变状态越少越好——多数并发初始化问题的根源是全局状态太多。', '', '工程', '', 338 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '并发初始化顺序问题');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'goroutine 内 panic 的处理', 'recover 必须在同一 goroutine 内', 'panic 只影响所在 goroutine，但默认行为是整个进程崩溃——别的 goroutine 的 recover 救不了它。recover 必须与 panic 在同一 goroutine 的 defer 链里。

因此「统一包一层带 recover 的 safeGo」是服务端标配：内部 defer recover 记日志，防止单个任务 panic 杀掉进程。注意框架的 recovery 中间件管不到 handler 里 go 出去的任务。

recover 后要记完整堆栈（debug.Stack()），否则故障无痕。recover 适合兜底，不用来控制正常流程。', 'package main

import (
	"fmt"
	"runtime/debug"
	"sync"
)

func safeGo(fn func(), wg *sync.WaitGroup) {
	wg.Add(1)
	go func() {
		defer wg.Done()
		defer func() {
			if r := recover(); r != nil {
				fmt.Println("捕获 panic:", r)
				_ = debug.Stack() // 实际应记日志
			}
		}()
		fn()
	}()
}

func main() {
	var wg sync.WaitGroup
	safeGo(func() {
		panic("任务炸了")
	}, &wg)
	safeGo(func() {
		fmt.Println("正常任务完成")
	}, &wg)
	wg.Wait()
	fmt.Println("进程安然无恙")
}', '核心', '', 339 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'goroutine 内 panic 的处理');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '并发下的优雅关闭顺序', '先停入口，再排任务，后关资源', '组件关闭顺序错了就 panic 或丢数据。正确次序：一、停止接收新工作（关 listener、停订阅）；二、cancel context 通知在途任务并等待完成（WaitGroup，带超时兜底）；三、排空并关闭内部 channel（等所有发送方退出后由协调者 close）；四、关闭底层资源（DB、文件）。

核心原则：依赖方向反向关闭，先关上游再关下游。顺序反了（先关 DB 再停任务）就是在途任务写已关闭资源。

每一步都套超时：Shutdown(ctx) 带 deadline，WaitGroup 等待也可用 channel+select 加超时。超时不是失败，是防止慢任务拖死发布流程。', '', '工程', '', 340 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '并发下的优雅关闭顺序');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'sync.Pool 的误用场景', '这三类东西千万别放 Pool', 'sync.Pool 不是缓存，以下误用很常见。一、放需要严格生命周期的资源：数据库连接该归连接池管（有健康检查、最大数控制），Pool 里的对象可能随时被 GC 清空，语义完全不同。

二、放不可变或昂贵初始化的大对象指望复用：Pool 不保证 Get 到上次的对象，高并发下每个 P 各有私有池，对象数量可能膨胀到预期数倍。

三、放带锁/带状态且未重置的对象：残留的上次状态会污染下次使用。以及最大的误解——指望 Pool 降低内存占用：它只在分配密集时减少 GC 次数，长期看内存由 GC 周期决定，对象活着就占着。先 profile 确认分配是瓶颈再引入 Pool。', '', '进阶', '', 341 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'sync.Pool 的误用场景');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '读多写少的热更新配置', 'atomic.Pointer 实现无锁配置切换', '配置热更新的高并发读场景，每次读都加 RLock 仍有开销且写时会阻塞读。更优解是 copy-on-write：配置对象构建后不可变，更新时新建完整对象，用 atomic.Pointer 原子替换指针。读路径一次 Load，零锁零阻塞。

这是 Go 基础设施的常见手法（dns 缓存、路由表、特性开关）。关键约束：配置对象必须深度不可变——暴露可被外部修改的 slice/map 字段会破坏无锁假设。

与 RWMutex 的取舍：写频繁或需要「读-改-写」一致性（如计数累加进配置）时 COW 不合适（每次写都全量拷贝），回到锁。读极多写极少、对象可整体替换时，COW 是最优解。', 'package main

import (
	"fmt"
	"sync"
	"sync/atomic"
)

type Config struct {
	RateLimit int
	Debug     bool
}

func main() {
	var cfg atomic.Pointer[Config]
	cfg.Store(&Config{RateLimit: 100})

	var wg sync.WaitGroup
	for i := 0; i < 4; i++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			for j := 0; j < 2; j++ {
				c := cfg.Load() // 无锁读
				fmt.Println("读到限流:", c.RateLimit)
			}
		}()
	}

	// 热更新：构建新对象，原子换指针
	old := cfg.Load()
	cfg.Store(&Config{RateLimit: old.RateLimit * 2, Debug: true})
	wg.Wait()
	fmt.Println("更新后:", cfg.Load().RateLimit, "debug:", cfg.Load().Debug)
}', '进阶', '', 342 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '读多写少的热更新配置');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '管道中途取消的完整处理', '取消信号必须穿透 pipeline 每一级', 'pipeline 中途取消是泄漏重灾区：下游不要数据了，上游还在往 channel 发，发送方永久阻塞。每级都要同时监听输入 channel 和 ctx，任一就绪都要能走。

标准结构：每级 goroutine 里 for { select { case in, ok := <-inCh: ...; case <-ctx.Done(): return } }，且发送也要 select ctx.Done——只听接收不听发送，下游先走照样卡住。

验证：取消后检查 NumGoroutine 是否回落。「发送也 select ctx」是 pipeline 从 demo 走向生产的关键分水岭。', 'package main

import (
	"context"
	"fmt"
	"runtime"
	"time"
)

func source(ctx context.Context) <-chan int {
	out := make(chan int)
	go func() {
		defer close(out)
		for i := 0; ; i++ {
			select {
			case out <- i: // 发送也监听取消
			case <-ctx.Done():
				return
			}
		}
	}()
	return out
}

func main() {
	before := runtime.NumGoroutine()
	ctx, cancel := context.WithCancel(context.Background())
	ch := source(ctx)

	count := 0
	for v := range ch {
		count++
		if v == 5 {
			cancel() // 拿到 6 个就取消
		}
	}
	time.Sleep(20 * time.Millisecond)
	fmt.Println("消费了", count, "个")
	fmt.Println("goroutine 回落:", runtime.NumGoroutine() <= before+1)
}', '进阶', '', 343 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '管道中途取消的完整处理');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'TryLock 与非阻塞加锁', 'Mutex.TryLock 的使用与局限', 'Go 1.18 起 Mutex 和 RWMutex 增加 TryLock/TryRLock：尝试加锁，拿不到立即返回 false 而非阻塞。适用：拿不到锁就跳过本轮（监控采样、尽力而为的刷新）、避免在持锁顺序复杂的代码里死等。

语义陷阱：TryLock 返回 true 后必须正常 Unlock；RWMutex 上有写者等待时 TryRLock 会失败（防写饥饿）；TryLock 不保证公平，高频自旋可能饿死排队者。

绝大多数业务代码不需要它——阻塞等锁是正常行为。TryLock 的价值在「等待本身有害」的特殊路径，滥用会把时序问题变成逻辑跳过问题，更难查。', '', '进阶', '', 344 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'TryLock 与非阻塞加锁');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '生产者取消时的缓冲排空', '关闭前留给消费者排空的窗口', '服务关闭时若直接 close 任务 channel，缓冲区里未消费的任务会被 for-range 排空（range 会读完残留值），这点 channel 语义天然安全。真正的风险在于消费者也要响应取消——两者要协调。

推荐模式：先停生产者（取消它的 ctx 或等它自然结束），生产者退出后 close 队列；消费者继续 range 直到排空再退出，而不是一收到取消就扔下队列跑路。即「生产端先死，消费端善终」。

若业务允许丢弃（如可重放的日志），消费者可直接响应取消，队列随进程蒸发。允许与否要在设计时写明，别到线上事故才讨论丢不丢得起。', 'package main

import (
	"fmt"
	"sync"
)

func main() {
	queue := make(chan int, 5)
	var consumerWg sync.WaitGroup
	consumerWg.Add(1)

	go func() {
		defer consumerWg.Done()
		processed := 0
		for v := range queue { // 排空残留
			processed++
			fmt.Println("处理:", v)
		}
		fmt.Println("排空完毕，共", processed, "条")
	}()

	// 生产者：产 3 条后关闭队列
	for i := 1; i <= 3; i++ {
		queue <- i
	}
	close(queue) // 先关队列，消费者排空后自然退出
	consumerWg.Wait()
}', '进阶', '', 345 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '生产者取消时的缓冲排空');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Mutex 的饥饿模式', 'Go 互斥锁的公平性演进', '早期 Go 的 Mutex 是「贪婪模式」：解锁后等待者被唤醒，但新来的 goroutine 可以直接抢锁（它们正跑在 CPU 上，比被唤醒者快），尾延迟极差——有的等待者可能等很久。

Go 1.9 引入饥饿模式：等待超过 1ms 的锁转为 FIFO 队列，解锁直接移交给队首，新来的必须排队。正常低竞争走快速自旋，高竞争长尾走公平队列，两头兼顾。

实践含义：锁等待时间有上限可预期（不会无限被插队）；但持锁时间过长（>1ms）会触发饥饿模式，切换成本上升——这从另一个角度再次强调：临界区要短。', '', '进阶', '', 346 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'Mutex 的饥饿模式');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '并发聚合：归约模式', 'map-reduce 思想的 Go 实现', '大数据量统计的经典结构：把数据分片，多 goroutine 各自局部聚合（map），结果发 channel 汇总成全局值（reduce）。局部聚合无锁，只有最终归约有同步，扩展性极好。

例：统计亿级日志的错误数——按行号分片给 N 个 worker，各自返回局部计数，主 goroutine 求和。相比全局加锁计数，竞争几乎为零。

关键设计点：分片要均匀（避免长尾 worker 拖尾）；局部结果带分片标识便于排查；归约 goroutine 用 select ctx 保证可取消。这个模式是理解并行计算框架（甚至 MapReduce）的最小样本。', 'package main

import (
	"fmt"
	"sync"
)

func main() {
	data := make([]int, 1000)
	for i := range data {
		data[i] = i + 1
	}

	const workers = 4
	chunk := len(data) / workers
	partial := make(chan int, workers)
	var wg sync.WaitGroup

	for w := 0; w < workers; w++ {
		wg.Add(1)
		go func(start, end int) {
			defer wg.Done()
			local := 0
			for _, v := range data[start:end] {
				local += v // 局部无锁
			}
			partial <- local
		}(w*chunk, (w+1)*chunk)
	}
	wg.Wait()
	close(partial)

	total := 0
	for p := range partial {
		total += p
	}
	fmt.Println("总和:", total, "期望:", 500500)
}', '进阶', '', 347 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '并发聚合：归约模式');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '互斥锁保护 slice 的注意点', 'append 的 slice 头必须整体受保护', 'slice 是「指针+len+cap」三元组，append 可能触发扩容换底层数组。并发 append 不加锁，轻则丢元素，重则两个 goroutine 各扩各的容、数据互相覆盖——slice 头本身就是共享状态。

规则：对 slice 的任何读写（包括 append、索引、取 len）都要在同一把锁内。读快照时也别返回内部 slice 直接给调用方（调用方读时你可能在写），应返回拷贝。

读多场景可用「写时拷贝」：写方加锁 append 出新 slice 后原子替换指针，读方无锁拿快照。这与 atomic.Pointer+不可变对象的热更新模式一脉相承。', 'package main

import (
	"fmt"
	"sync"
)

type SafeList struct {
	mu sync.Mutex
	s  []int
}

func (l *SafeList) Append(v int) {
	l.mu.Lock()
	defer l.mu.Unlock()
	l.s = append(l.s, v)
}

func (l *SafeList) Snapshot() []int {
	l.mu.Lock()
	defer l.mu.Unlock()
	out := make([]int, len(l.s))
	copy(out, l.s) // 返回拷贝，防止外部读到写入中间态
	return out
}

func main() {
	l := &SafeList{}
	var wg sync.WaitGroup
	for i := 0; i < 100; i++ {
		wg.Add(1)
		go func(v int) {
			defer wg.Done()
			l.Append(v)
		}(i)
	}
	wg.Wait()
	fmt.Println("长度:", len(l.Snapshot()))
}', '进阶', '', 348 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '互斥锁保护 slice 的注意点');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '通道关闭的幂等封装', 'sync.Once 包装 close 防重复关闭', '多方都可能触发关闭时（如超时方和完成方都可能关结果 channel），重复 close 会 panic。用 sync.Once 包装关闭动作，把「只关一次」交给 Once 保证，各方放心调用。

这是「谁都能关」与「只关一次」矛盾的工程解法，常见于结果通知 channel：doOnce.Do(func(){ close(ch) })。

更进一步：如果需求是「通知+传错误原因」，close 只传信号传不了数据，可以先 atomic 存原因再 close 广播，接收方醒来后读原子值。这类小封装在框架代码里随处可见，值得收入个人工具箱。', 'package main

import (
	"fmt"
	"sync"
	"time"
)

type onceCloser struct {
	ch   chan struct{}
	once sync.Once
}

func (o *onceCloser) Close() {
	o.once.Do(func() { close(o.ch) })
}

func main() {
	oc := &onceCloser{ch: make(chan struct{})}
	var wg sync.WaitGroup
	for i := 0; i < 5; i++ {
		wg.Add(1)
		go func(id int) {
			defer wg.Done()
			time.Sleep(time.Duration(id*5) * time.Millisecond)
			oc.Close() // 多方竞争关闭，安全
			fmt.Println("goroutine", id, "调用 Close")
		}(i)
	}
	<-oc.ch
	wg.Wait()
	fmt.Println("channel 已关闭，无 panic")
}', '进阶', '', 349 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '通道关闭的幂等封装');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '读写分离的连接池思想', 'sync.Pool 与 channel 池的取舍', '手写资源池（连接、buffer）两条路线。channel 池：make(chan *Conn, n) 当空闲队列，Get 即收、Put 即发，天然带容量上限和阻塞语义，数据库/sql 的连接池就是这个思路。

sync.Pool 路线：无固定容量、P 本地缓存极快，但对象可被 GC 随时清掉、无法限制总数、没有「等待空闲连接」语义——不适合管理真实连接。

结论：需要「有限数量+排队等待+保活」的真资源池用 channel（或抄 database/sql 设计）；只是「减少分配」的临时对象用 sync.Pool。两者名字像，解决的问题完全不同，混用是面试和 Code Review 的高频考点。', 'package main

import (
	"fmt"
	"sync"
)

type Conn struct{ ID int }

type Pool struct {
	free chan *Conn
}

func NewPool(n int) *Pool {
	p := &Pool{free: make(chan *Conn, n)}
	for i := 0; i < n; i++ {
		p.free <- &Conn{ID: i}
	}
	return p
}

func (p *Pool) Get() *Conn { return <-p.free }
func (p *Pool) Put(c *Conn) { p.free <- c }

func main() {
	p := NewPool(2)
	var wg sync.WaitGroup
	for i := 0; i < 4; i++ {
		wg.Add(1)
		go func(n int) {
			defer wg.Done()
			c := p.Get()
			defer p.Put(c)
			fmt.Printf("任务 %d 使用连接 %d\n", n, c.ID)
		}(i)
	}
	wg.Wait()
	fmt.Println("全部任务完成，连接已归还")
}', '进阶', '', 350 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '读写分离的连接池思想');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'goroutine 泄露的防御性编码', '写 goroutine 前先想好怎么退出', '防御 goroutine 泄漏的编码纪律：启动每个 goroutine 时立刻回答三个问题——它何时退出？取消信号从哪来？阻塞操作有没有超时？答不上来就别启动。

落到代码：长驻 goroutine 都接收 ctx 或 done；channel 操作尽量放进 select 并带 ctx.Done；第三方调用必有超时；启动处统一封装（如 safeGo），把 recover、退出日志、metric 做进骨架。

验证：单测用 goleak 或前后 NumGoroutine 断言；线上把 goroutine 数接入监控告警。泄漏不可怕，可怕的是泄漏三个月才发现。', 'package main

import (
	"context"
	"fmt"
	"runtime"
	"time"
)

// 防御性写法：退出条件一目了然
func watch(ctx context.Context, name string) {
	go func() {
		ticker := time.NewTicker(10 * time.Millisecond)
		defer ticker.Stop()
		for {
			select {
			case <-ctx.Done():
				fmt.Println(name, "收到取消，退出")
				return
			case <-ticker.C:
				// 周期工作
			}
		}
	}()
}

func main() {
	base := runtime.NumGoroutine()
	ctx, cancel := context.WithCancel(context.Background())
	watch(ctx, "watcher")
	time.Sleep(25 * time.Millisecond)
	cancel()
	time.Sleep(25 * time.Millisecond)
	fmt.Println("goroutine 无泄漏:", runtime.NumGoroutine() <= base+1)
}', '工程', '', 351 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = 'goroutine 泄露的防御性编码');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '并发结构与接口设计', '把并发安全做进类型的 API 边界', '好的并发组件把同步细节藏在类型内部：调用方只见 Inc/Get/Store 方法，锁或 channel 是实现私事。判断标准：调用方需要知道任何并发细节（比如「必须先加锁再调」）就说明封装失败。

接口设计配套决策：方法是否阻塞（Get 可能等待吗）、是否响应 context（长操作必须收 ctx）、是否幂等。这些语义写进文档注释，比实现更重要。

反例警示：导出内部 map/slice 字段、返回内部指针让调用方「自己注意」、文档写「非并发安全请自行加锁」然后又导出可变状态——都是把地雷埋给使用者。并发安全的边界就是 API 的边界。', '', '工程', '', 352 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '并发结构与接口设计');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '多生产者多消费者的关闭协议', 'MPMC 场景下 channel 关闭的完整方案', 'MPMC 是最复杂的关闭场景：任何一个生产者都不能关 channel（其他生产者可能还在发）。标准解法：生产者 WaitGroup+关闭协调者——所有生产者 Done，协调者 Wait 后 close，消费者 range 到关闭自然退出。

变体：生产者动态增减时，用计数器+Mutex 管理，最后一个注销的生产者负责关闭；或用 context 取消代替 close——不关 channel，消费者靠 ctx.Done 退出。

记忆锚点：close 的所有权必须唯一且明确。设计协议时先写清「谁生产、谁消费、谁宣布结束」三句话，写不出就别动手。', 'package main

import (
	"fmt"
	"sync"
)

func main() {
	ch := make(chan int, 4)
	var producers sync.WaitGroup
	var consumers sync.WaitGroup

	// 3 个生产者
	for p := 1; p <= 3; p++ {
		producers.Add(1)
		go func(id int) {
			defer producers.Done()
			for i := 1; i <= 2; i++ {
				ch <- id*10 + i
			}
		}(p)
	}
	// 协调者：生产全部结束才关闭
	go func() {
		producers.Wait()
		close(ch)
	}()
	// 2 个消费者
	for c := 1; c <= 2; c++ {
		consumers.Add(1)
		go func(id int) {
			defer consumers.Done()
			n := 0
			for range ch {
				n++
			}
			fmt.Printf("消费者 %d 处理了 %d 条\n", id, n)
		}(c)
	}
	consumers.Wait()
	fmt.Println("MPMC 协议完成")
}', '进阶', '', 353 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '多生产者多消费者的关闭协议');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '并发性能的常见反模式', '过度并发比串行更慢的几种情形', '反模式一：微任务并发化。任务只有几微秒也 go 一个，调度开销反超收益——应批处理或串行。反模式二：假并发真串行。goroutine 全挤在同一把锁上，并发度为 1 还付了调度成本，mutex profile 一抓一个准。

反模式三：channel 当锁用。高频小数据在 goroutine 间来回倒手，每次交接都是一次切换，不如直接 Mutex 或 atomic。反模式四：无界并发。goroutine 数随请求暴涨，内存与调度双杀。

方法论：先串行写对，再 profile 找瓶颈，只对「大粒度+独立+可并行」的部分并发化。并发目标是实测的吞吐或延迟改善，不是代码里 go 的数量。', '', '进阶', '', 354 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '并发性能的常见反模式');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '并发的单航班去重请求', '同一 key 的并发请求只放行一个', '缓存击穿场景：热点 key 失效瞬间，上百个并发请求同时回源数据库。singleflight（x/sync）让同一 key 的并发调用合并为一个：第一个请求真正执行，其余等待共享结果。

自实现原理：map[key]*call 记录进行中的调用，call 内含 WaitGroup 与结果；后来者查到进行中就 Wait 共享，没有则注册自己成为执行者。核心是把「等同一结果」从轮询变成同步原语。

边界：singleflight 共享的是同一时刻的请求，不是缓存（结果不保留）；fn 的 error 也共享给等待者；key 要覆盖影响结果的所有参数，否则串数据。', 'package main

import (
	"fmt"
	"sync"
	"sync/atomic"
	"time"
)

// 手写简化版 singleflight
type flight struct {
	wg  sync.WaitGroup
	val string
}

type Group struct {
	mu sync.Mutex
	m  map[string]*flight
}

func (g *Group) Do(key string, fn func() string) string {
	g.mu.Lock()
	if f, ok := g.m[key]; ok {
		g.mu.Unlock()
		f.wg.Wait()
		return f.val // 共享结果
	}
	f := &flight{}
	f.wg.Add(1)
	g.m[key] = f
	g.mu.Unlock()

	f.val = fn()
	f.wg.Done()
	g.mu.Lock()
	delete(g.m, key)
	g.mu.Unlock()
	return f.val
}

func main() {
	g := &Group{m: make(map[string]*flight)}
	var calls atomic.Int64
	var wg sync.WaitGroup
	for i := 0; i < 10; i++ {
		wg.Add(1)
		go func() {
			defer wg.Done()
			v := g.Do("hot-key", func() string {
				calls.Add(1)
				time.Sleep(20 * time.Millisecond)
				return "db-value"
			})
			_ = v
		}()
	}
	wg.Wait()
	fmt.Println("10 个并发请求，实际回源:", calls.Load(), "次")
}', '进阶', '', 355 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '并发的单航班去重请求');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '并发安全的拓扑：依赖方向', '同步原语所有权要成单向图', '复杂并发系统要画「谁等谁」的图：goroutine A 等 B 的 channel，B 持有 C 的锁……这张图必须无环，有环即死锁温床。锁排序（按全局固定顺序加锁）就是把这个原则落到多锁场景。

所有权原则：每个 channel 有唯一关闭者，每个共享变量有唯一同步机制（别这里用锁那里用 atomic），每个 goroutine 有明确的生命周期负责人（谁启动谁负责等它结束或传递 context）。

审查方法：Code Review 并发代码时先问所有权三问，再看阻塞路径是否都有超时/取消出口。结构清晰的所有权图，比任何聪明技巧都更能防止并发事故。', '', '工程', '', 356 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '并发安全的拓扑：依赖方向');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '等待多个条件全部就绪', 'And 语义的多种实现选择', '等 N 个条件全部完成：WaitGroup 最直接（Add(N)+每完成一个 Done+Wait）。各条件在不同 channel 上时，起一个 goroutine 逐个接收即可（And 语义不要求同时）。

需要「全部就绪后一次拿到所有值」时，预分配结果切片按索引写入，Wait 后统一读取——无锁且有序，比 channel 收集再排序干净。

对比「任一就绪」（Or 语义，select 或 errgroup 首错）与「全部就绪」（And 语义，WaitGroup），两个原语组合覆盖绝大多数并发等待。复杂条件（3 个里成功 2 个即可）用计数器+提前 cancel 的混合方案。', '', '进阶', '', 357 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '等待多个条件全部就绪');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '并发编程学习路线图', '从原语到模式到哲学的进阶路径', '第一阶段（原语）：goroutine、channel、select、WaitGroup、Mutex、atomic、context——每个都能写最小正确示例并说出陷阱。第二阶段（模式）：pipeline、fan-in/out、worker pool、信号量、取消传播——组合原语解决真实问题。

第三阶段（系统）：背压、限流、优雅关闭、泄漏治理、-race 与 pprof 定位——从能跑到能上生产。第四阶段（底层）：GMP 调度、内存模型、锁实现——读 runtime 与 sync 源码。

建议：每个并发 bug 案例都亲手复现再修复；练习都跑 -race。并发能力=肌肉记忆+排障工具链熟练度。', '', '工程', '', 358 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'basics' AND title = '并发编程学习路线图');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Handler 与 HandlerFunc 契约', 'ServeHTTP 是 net/http 一切抽象的根基', 'net/http 的核心抽象是 Handler 接口，只有一个方法 ServeHTTP(w http.ResponseWriter, r *http.Request)，任何实现该接口的类型都能处理请求。

HandlerFunc 是一个函数类型，它自身实现了 Handler 接口，作用是把普通函数适配成处理器。Gin、Echo 等框架最终都把请求收敛为 http.Handler 交给 http.Server 调度。

自定义处理器推荐实现接口而不是到处传函数，因为接口类型可以携带状态（如依赖的 service、配置），可测试性更好。http.HandlerFunc 则适合一次性的小处理器。', 'package main

import (
	"fmt"
	"net/http"
)

// 实现 Handler 接口：可携带依赖
type UserHandler struct{ svc string }

func (h *UserHandler) ServeHTTP(w http.ResponseWriter, r *http.Request) {
	fmt.Fprintf(w, "user handler, svc=%s\n", h.svc)
}

func main() {
	mux := http.NewServeMux()
	mux.Handle("/user", &UserHandler{svc: "user-service"})
	// 函数式：HandlerFunc 把函数适配成 Handler
	mux.HandleFunc("/ping", func(w http.ResponseWriter, r *http.Request) {
		fmt.Fprintln(w, "pong")
	})
	http.ListenAndServe(":8080", mux)
}
', 'Web', '', 117 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Handler 与 HandlerFunc 契约');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'ServeMux 1.22 新路由', '方法匹配与路径变量进入标准库', 'Go 1.22 为 http.ServeMux 带来革命性升级：注册时支持「方法 + 路径变量」，如 "GET /users/{id}"，处理器内用 r.PathValue("id") 取值。

还支持 {file...} 匹配剩余所有路径段、{$} 精确匹配结尾（防止前缀兜底）。方法不匹配时自动返回 405 并携带 Allow 响应头，旧版只有 "/" 前缀匹配。

这一升级让标准库可以替代多数轻量路由库，新项目简单场景完全可以不引第三方路由。', 'package main

import (
	"fmt"
	"net/http"
)

func main() {
	mux := http.NewServeMux()
	// 方法 + 路径变量（Go 1.22+）
	mux.HandleFunc("GET /users/{id}", func(w http.ResponseWriter, r *http.Request) {
		fmt.Fprintf(w, "id=%s\n", r.PathValue("id"))
	})
	// 通配剩余路径段
	mux.HandleFunc("GET /static/{file...}", func(w http.ResponseWriter, r *http.Request) {
		fmt.Fprintf(w, "file=%s\n", r.PathValue("file"))
	})
	// 方法不匹配自动 405，并带 Allow 头
	mux.HandleFunc("POST /users", func(w http.ResponseWriter, r *http.Request) {
		w.WriteHeader(http.StatusCreated)
	})
	http.ListenAndServe(":8080", mux)
}
', 'Web', '', 118 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'ServeMux 1.22 新路由');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'http.Server 超时四参数', '四个超时各司其职，漏配会被慢攻击拖死', 'ReadHeaderTimeout 限制读取请求头的耗时，是防 Slowloris 慢速攻击的关键；ReadTimeout 覆盖从 accept 到读完整个 body 的时间。

WriteTimeout 从读完请求头到响应写完为止，对 SSE、大文件下载等长响应场景要慎重设置；IdleTimeout 控制 keep-alive 空闲连接的存活时间。

只设 ReadTimeout 不设 ReadHeaderTimeout 仍留有慢速攻击窗口。生产建议起点：ReadHeaderTimeout 5s、ReadTimeout 15s、IdleTimeout 60s，WriteTimeout 按业务最长响应评估。', 'package main

import (
	"net/http"
	"time"
)

func main() {
	srv := &http.Server{
		Addr:    ":8080",
		Handler: http.DefaultServeMux,
		// 读取请求头的超时，防 Slowloris 慢速攻击
		ReadHeaderTimeout: 5 * time.Second,
		// accept 到读完 body 的总时限
		ReadTimeout: 15 * time.Second,
		// 读完请求头到响应写完的时限；SSE/长轮询场景勿设
		WriteTimeout: 30 * time.Second,
		// keep-alive 空闲连接回收时间
		IdleTimeout: 60 * time.Second,
	}
	srv.ListenAndServe()
}
', 'Web', '', 119 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'http.Server 超时四参数');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Flusher 与 Hijacker 接口', 'ResponseWriter 的两个关键扩展能力', 'http.Flusher 的 Flush 方法把缓冲区数据立即推给客户端，是 SSE 服务端推送的基础；http.Hijacker 的 Hijack 夺取底层 net.Conn 控制权，用于 WebSocket 升级或自定义 TCP 协议。

Go 1.20 引入 http.ResponseController，它能在中间件层层包装 ResponseWriter 的情况下自动向下找到真正的 Flusher/Hijacker，推荐优先使用。

注意：自己写中间件包装 ResponseWriter 时若不透传这些接口，SSE 和 WebSocket 会莫名失效，这是最常见的坑之一。', 'package main

import (
	"fmt"
	"net/http"
	"time"
)

func sse(w http.ResponseWriter, r *http.Request) {
	// Go 1.20+ 推荐 ResponseController，自动穿透中间件包装
	rc := http.NewResponseController(w)
	w.Header().Set("Content-Type", "text/event-stream")
	for i := 0; i < 5; i++ {
		fmt.Fprintf(w, "data: tick %d\n\n", i)
		rc.Flush() // 立即推送，不等缓冲满
		time.Sleep(time.Second)
	}
}

func hijackDemo(w http.ResponseWriter, r *http.Request) {
	hj, ok := w.(http.Hijacker) // 老写法：接口断言
	if !ok {
		http.Error(w, "not supported", 500)
		return
	}
	conn, rw, _ := hj.Hijack()
	defer conn.Close()
	fmt.Fprintf(rw, "HTTP/1.1 200 OK\r\n\r\nhijacked\n")
	rw.Flush()
}

func main() {
	http.HandleFunc("/sse", sse)
	http.HandleFunc("/hijack", hijackDemo)
	http.ListenAndServe(":8080", nil)
}
', 'Web', '', 120 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Flusher 与 Hijacker 接口');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '手写 HTTP 中间件', '中间件就是 Handler 套 Handler', '标准库风格的中间件签名是 func(http.Handler) http.Handler：接收下一个处理器，返回包装后的处理器，在调用 next.ServeHTTP 前后插入日志、鉴权、recover 等逻辑。

多个中间件链式嵌套组合，执行顺序是洋葱模型：最外层先进后出。recover 类中间件必须放最外层才能兜住所有 panic。

注意响应一旦调用 WriteHeader 就无法再改状态码，所以鉴权、限流这类前置拦截要在 next 之前完成判断。', 'package main

import (
	"log"
	"net/http"
	"time"
)

// 中间件：func(http.Handler) http.Handler
func logging(next http.Handler) http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		start := time.Now()
		next.ServeHTTP(w, r) // 洋葱模型：前后都能插逻辑
		log.Printf("%s %s %v", r.Method, r.URL.Path, time.Since(start))
	})
}

func auth(next http.Handler) http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if r.Header.Get("Authorization") == "" {
			http.Error(w, "unauthorized", http.StatusUnauthorized)
			return
		}
		next.ServeHTTP(w, r)
	})
}

func main() {
	mux := http.NewServeMux()
	mux.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		w.Write([]byte("ok"))
	})
	// 执行顺序：logging -> auth -> handler
	http.ListenAndServe(":8080", logging(auth(mux)))
}
', 'Web', '', 121 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '手写 HTTP 中间件');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'httptest 测试 HTTP 接口', '进程内打请求，无需起端口', 'httptest.NewRecorder 记录响应，配合 httptest.NewRequest 可以在进程内直接调用 handler，没有任何网络开销，是 handler 单元测试的标准做法。

httptest.NewServer 则启动一个真实 HTTP 服务（随机端口），适合测试客户端代码、中间件全链路以及 HTTPS 场景（NewTLSServer）。

测试建议用 table-driven 风格组织用例，断言状态码、Header 与 body。handler 的外部依赖（DB、下游 API）应通过接口注入后 mock，保证测试可重复。', '// xxx_test.go
package main

import (
	"net/http"
	"net/http/httptest"
	"testing"
)

func handler(w http.ResponseWriter, r *http.Request) {
	w.Header().Set("Content-Type", "application/json")
	w.Write([]byte(`{"msg":"ok"}`))
}

func TestHandler(t *testing.T) {
	req := httptest.NewRequest(http.MethodGet, "/hello?name=go", nil)
	rec := httptest.NewRecorder()
	handler(rec, req) // 进程内直接调用，无网络开销
	if rec.Code != http.StatusOK {
		t.Fatalf("got %d", rec.Code)
	}
	if rec.Body.String() != `{"msg":"ok"}` {
		t.Fatalf("body = %s", rec.Body.String())
	}
}

func TestClient(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(handler)) // 真实端口
	defer srv.Close()
	resp, err := http.Get(srv.URL)
	if err != nil || resp.StatusCode != 200 {
		t.Fatal(err)
	}
	resp.Body.Close()
}
', '工程', '', 122 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'httptest 测试 HTTP 接口');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'http.Client 复用与 DefaultClient 陷阱', 'Client 要全局复用，默认实例无超时', 'http.Client 内部通过 Transport 管理连接池，应当全局复用同一个实例：每次请求新建 Client 会丢失连接复用，造成大量 TCP 握手和 TIME_WAIT 堆积，甚至耗尽文件描述符。

http.DefaultClient 是共享实例且没有设置任何超时，对端一旦 hang 住，请求会永久阻塞，是生产事故的常客，业务代码中应避免直接使用。

正确做法：包级变量或结构体字段持有一个配置好超时与 Transport 的 *http.Client。Client 本身是并发安全的，无需加锁。', 'package main

import (
	"io"
	"net/http"
	"time"
)

// 全局复用：包级变量持有，禁止每次请求新建
var client = &http.Client{
	Timeout: 10 * time.Second, // DefaultClient 没有超时，生产大忌
	Transport: &http.Transport{
		MaxIdleConnsPerHost: 20,
	},
}

func fetch(url string) ([]byte, error) {
	resp, err := client.Get(url)
	if err != nil {
		return nil, err
	}
	defer resp.Body.Close()
	return io.ReadAll(resp.Body) // 读完并关闭，连接才会回池复用
}

func main() {}
', '网络', '', 123 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'http.Client 复用与 DefaultClient 陷阱');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Transport 连接池调优', 'MaxIdleConnsPerHost 默认仅 2 是瓶颈', 'http.Transport 关键参数：MaxIdleConns 全局空闲连接上限（默认 100）；MaxIdleConnsPerHost 每主机空闲连接数，默认仅 2，高并发访问同一域名时必须调大，否则连接反复重建。

MaxConnsPerHost 是每主机连接硬上限（默认 0 不限），可用于保护下游；IdleConnTimeout 控制空闲连接回收（默认 90s）；DialContext 里的 Timeout 与 KeepAlive 管建连与 TCP 保活。

另一个隐形要点：响应 body 必须读完并 Close，连接才会归还连接池复用，否则池形同虚设。', 'package main

import (
	"net"
	"net/http"
	"time"
)

func main() {
	tr := &http.Transport{
		DialContext: (&net.Dialer{
			Timeout:   5 * time.Second, // 建连超时
			KeepAlive: 30 * time.Second,
		}).DialContext,
		TLSHandshakeTimeout:   5 * time.Second,
		ResponseHeaderTimeout: 10 * time.Second, // 等服务端响应头
		ExpectContinueTimeout: 1 * time.Second,
		MaxIdleConns:          200, // 全局空闲连接
		MaxIdleConnsPerHost:   50,  // 默认仅 2，高并发必须调大
		MaxConnsPerHost:       100, // 每主机连接硬上限
		IdleConnTimeout:       90 * time.Second,
	}
	client := &http.Client{Transport: tr, Timeout: 30 * time.Second}
	_ = client
}
', '网络', '', 124 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Transport 连接池调优');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'HTTP 客户端超时三件套', 'Client、Transport、context 三层设防', '第一层：http.Client.Timeout 覆盖整个请求生命周期（含读 body），最简单但不能区分阶段，流式读取场景会误杀。

第二层：Transport 分阶段控制——DialContext 的 Timeout 管 TCP 建连，TLSHandshakeTimeout 管握手，ResponseHeaderTimeout 等服务端响应头。

第三层：context.WithTimeout 配合 http.NewRequestWithContext，可取消、能随调用链传播，是微服务间调用最推荐的方式。三层按需组合：阶段超时管体验，总超时管兜底，context 管链路。', 'package main

import (
	"context"
	"fmt"
	"net"
	"net/http"
	"time"
)

func main() {
	// 第一层：Transport 管各阶段
	tr := &http.Transport{
		DialContext:           (&net.Dialer{Timeout: 3 * time.Second}).DialContext,
		TLSHandshakeTimeout:   3 * time.Second,
		ResponseHeaderTimeout: 5 * time.Second,
	}
	// 第二层：Client.Timeout 兜底整个请求
	client := &http.Client{Transport: tr, Timeout: 15 * time.Second}

	// 第三层：context 控制单次调用、随链路传播取消
	ctx, cancel := context.WithTimeout(context.Background(), 8*time.Second)
	defer cancel()
	req, _ := http.NewRequestWithContext(ctx, "GET", "https://example.com", nil)
	resp, err := client.Do(req)
	if err != nil {
		fmt.Println("err:", err)
		return
	}
	resp.Body.Close()
}
', '网络', '', 125 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'HTTP 客户端超时三件套');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '自定义 RoundTripper', '客户端侧的 middleware', 'RoundTripper 是客户端的「中间件」接口：RoundTrip(*http.Request) (*http.Response, error)。实现它可以统一注入鉴权 Header、记录耗时日志、实现重试与熔断。

惯用写法是用结构体包裹底层 RoundTripper（通常是 http.DefaultTransport），在 RoundTrip 前后插入逻辑，多个 RoundTripper 也可链式组合。

两条纪律：不要修改传入的 request（先 Clone 再改），因为调用方可能复用它；实现必须并发安全，因为会被多个 goroutine 同时调用。', 'package main

import (
	"net/http"
	"time"
)

// RoundTripper：客户端版中间件
type authTransport struct {
	token string
	base  http.RoundTripper
}

func (t *authTransport) RoundTrip(req *http.Request) (*http.Response, error) {
	clone := req.Clone(req.Context()) // 不改原请求
	clone.Header.Set("Authorization", "Bearer "+t.token)
	start := time.Now()
	resp, err := t.base.RoundTrip(clone)
	// 这里可统一记录耗时、做重试与熔断
	_ = time.Since(start)
	return resp, err
}

func main() {
	client := &http.Client{
		Transport: &authTransport{token: "xxx", base: http.DefaultTransport},
	}
	client.Get("https://api.example.com/user")
}
', '网络', '', 126 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '自定义 RoundTripper');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Gin 参数校验 validator', 'binding 标签背后的 validator v10', 'Gin 的 ShouldBind 系列底层调用 go-playground/validator/v10，用 binding 标签声明规则：required、min/max、len、email、oneof、uuid、gte/lte 等。binding:"required,min=3" 表示必填且长度至少 3。

跨字段校验用 eqfield/nefield/gtfield，如密码与确认密码一致。切片元素可加 dive 深入校验。

绑定失败时 err 是 validator.ValidationErrors 类型，可遍历拿到每个字段的失败规则，翻译成中文提示返回给前端，比直接回 err.Error() 友好得多。', '// go get github.com/gin-gonic/gin
package main

import (
	"net/http"

	"github.com/gin-gonic/gin"
)

type CreateUserReq struct {
	Name  string `json:"name" binding:"required,min=3,max=20"`
	Email string `json:"email" binding:"required,email"`
	Age   int    `json:"age" binding:"gte=0,lte=120"`
	Role  string `json:"role" binding:"oneof=admin user"`
}

func main() {
	r := gin.Default()
	r.POST("/users", func(c *gin.Context) {
		var req CreateUserReq
		if err := c.ShouldBindJSON(&req); err != nil {
			// err 为 validator.ValidationErrors，可逐字段翻译
			c.JSON(http.StatusBadRequest, gin.H{"error": err.Error()})
			return
		}
		c.JSON(http.StatusOK, req)
	})
	r.Run(":8080")
}
', 'Web', '', 127 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Gin 参数校验 validator');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Gin 自定义校验规则', 'RegisterValidation 扩展业务校验器', '内置规则不够用时，通过 binding.Validator.Engine() 拿到 *validator.Validate 实例，调用 RegisterValidation("phone", fn) 注册自定义校验函数，之后即可在 binding 标签中直接写 binding:"phone"。

典型场景：手机号、身份证号、密码强度、敏感词。还能用 RegisterCustomTypeFunc 让 validator 理解自定义类型（如 sql.NullString、自定义枚举）。

注意 Engine() 返回的是 Gin 全局引擎，注册一次即可，重复注册同名规则会 panic，建议在 init 或路由初始化处统一注册。', '', 'Web', '', 128 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Gin 自定义校验规则');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Gin Recovery 机制', '兜住 panic，但救不回已写出的响应', 'gin.Recovery() 中间件捕获 handler 链中的 panic，打印堆栈并返回 500，防止单个请求崩溃拖垮整个进程，是生产必备。

生产环境建议自定义恢复中间件：recover 后用 zap 记录堆栈与请求上下文（path、method、request id、body 摘要），并返回统一错误结构而不是裸 500。

两个边界要清楚：panic 发生在响应部分写出后，状态码已无法修改；SSE/WebSocket 等长连接中 panic 恢复后连接应立即关闭，不能假装无事继续写。', '', 'Web', '', 129 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Gin Recovery 机制');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Gin 优雅关闭实现', 'http.Server.Shutdown 等待存量请求', 'Gin 引擎本身实现了 http.Handler，优雅关闭要借助 http.Server：srv := &http.Server{Addr: ":8080", Handler: r}，在 goroutine 中 ListenAndServe。

主 goroutine 用 signal.NotifyContext 监听 SIGINT/SIGTERM，收到信号后调用 srv.Shutdown(ctx)：停止接收新连接，等待存量请求处理完，超时则强制退出。

注意 WebSocket、SSE 等长连接不会被 Shutdown 等待结束，需要自行广播关闭通知；退出前别忘了关闭 DB 连接池、flush 日志等收尾工作。', '// go get github.com/gin-gonic/gin
package main

import (
	"context"
	"log"
	"net/http"
	"os/signal"
	"syscall"
	"time"

	"github.com/gin-gonic/gin"
)

func main() {
	r := gin.Default()
	r.GET("/slow", func(c *gin.Context) {
		time.Sleep(3 * time.Second)
		c.String(200, "done")
	})
	srv := &http.Server{Addr: ":8080", Handler: r}

	go func() {
		if err := srv.ListenAndServe(); err != http.ErrServerClosed {
			log.Fatal(err)
		}
	}()

	// 等待 SIGINT/SIGTERM
	ctx, stop := signal.NotifyContext(context.Background(), syscall.SIGINT, syscall.SIGTERM)
	defer stop()
	<-ctx.Done()

	shutdownCtx, cancel := context.WithTimeout(context.Background(), 10*time.Second)
	defer cancel()
	if err := srv.Shutdown(shutdownCtx); err != nil { // 等存量请求完成
		log.Fatal("forced shutdown:", err)
	}
	log.Println("server exited")
}
', 'Web', '', 130 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Gin 优雅关闭实现');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Gin 限流中间件', 'x/time/rate 令牌桶加 IP 维度', '用 golang.org/x/time/rate 实现令牌桶限流：rate.NewLimiter(rate.Limit(10), 20) 表示每秒补充 10 个令牌、桶容量 20（允许突发）。

中间件里 Allow() 非阻塞：拿不到令牌直接返回 429；Wait(ctx) 则排队等待，适合平滑突发但会占用连接。

按用户/IP 维度限流要维护 map[string]*rate.Limiter（可用 sync.Map + LoadOrStore），并配 TTL 定期清理防止内存膨胀。多实例部署时单机限流不准，应下沉到 Redis + Lua 的分布式限流。', '// go get github.com/gin-gonic/gin golang.org/x/time
package main

import (
	"net/http"
	"sync"

	"github.com/gin-gonic/gin"
	"golang.org/x/time/rate"
)

type ipLimiter struct {
	m sync.Map // ip -> *rate.Limiter
}

func (l *ipLimiter) get(ip string) *rate.Limiter {
	v, _ := l.m.LoadOrStore(ip, rate.NewLimiter(rate.Limit(5), 10)) // 5 QPS，突发 10
	return v.(*rate.Limiter)
}

func RateLimit(l *ipLimiter) gin.HandlerFunc {
	return func(c *gin.Context) {
		if !l.get(c.ClientIP()).Allow() { // 非阻塞：拿不到令牌直接 429
			c.AbortWithStatusJSON(http.StatusTooManyRequests, gin.H{"msg": "too many requests"})
			return
		}
		c.Next()
	}
}

func main() {
	r := gin.Default()
	r.Use(RateLimit(&ipLimiter{}))
	r.GET("/", func(c *gin.Context) { c.String(200, "ok") })
	r.Run(":8080")
}
', 'Web', '', 131 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Gin 限流中间件');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Gin JWT 中间件', 'Bearer 解析加 alg 白名单', '中间件从 Authorization: Bearer <token> 提取令牌，用 golang-jwt/jwt/v5 的 ParseWithClaims 校验签名与过期时间，成功后把 user_id 等 claims 写入 c.Set 供后续 handler 使用。

安全要点：必须用 jwt.WithValidMethods 显式限定算法，防止 alg=none 与算法混淆攻击；校验失败统一 Abort 并返回 401。

挂载方式：公开接口（登录、注册）放路由组外，受保护接口挂到 api := r.Group("/api", JWTAuth()) 组内，避免逐路由重复设置。', '// go get github.com/gin-gonic/gin github.com/golang-jwt/jwt/v5
package main

import (
	"net/http"
	"strings"

	"github.com/gin-gonic/gin"
	"github.com/golang-jwt/jwt/v5"
)

var secret = []byte("change-me")

func JWTAuth() gin.HandlerFunc {
	return func(c *gin.Context) {
		h := c.GetHeader("Authorization")
		tokenStr, ok := strings.CutPrefix(h, "Bearer ")
		if !ok {
			c.AbortWithStatusJSON(http.StatusUnauthorized, gin.H{"msg": "missing token"})
			return
		}
		claims := jwt.MapClaims{}
		token, err := jwt.ParseWithClaims(tokenStr, claims, func(t *jwt.Token) (any, error) {
			return secret, nil
		}, jwt.WithValidMethods([]string{"HS256"})) // 限定算法防 alg 混淆
		if err != nil || !token.Valid {
			c.AbortWithStatusJSON(http.StatusUnauthorized, gin.H{"msg": "invalid token"})
			return
		}
		c.Set("userID", claims["sub"])
		c.Next()
	}
}

func main() {
	r := gin.Default()
	r.POST("/login", func(c *gin.Context) { /* 签发 token */ })
	api := r.Group("/api", JWTAuth())
	api.GET("/profile", func(c *gin.Context) {
		c.JSON(200, gin.H{"uid": c.GetString("userID")})
	})
	r.Run(":8080")
}
', 'Web', '', 132 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Gin JWT 中间件');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Gin CORS 中间件', 'gin-contrib/cors 的配置要点', '官方中间件 github.com/gin-contrib/cors 用 cors.New(cors.Config{...}) 配置：AllowOrigins 白名单、AllowMethods、AllowHeaders、AllowCredentials、MaxAge（预检缓存时长）。

最重要的坑：请求带 Cookie（AllowCredentials: true）时 AllowOrigins 不能用 *，必须显式列出域名，否则浏览器直接拦截响应。

预检 OPTIONS 请求由中间件直接应答 204，不会进入业务 handler。开发环境跨域也可选择前端代理（Vite proxy），生产再配 CORS。', '// go get github.com/gin-gonic/gin github.com/gin-contrib/cors
package main

import (
	"time"

	"github.com/gin-contrib/cors"
	"github.com/gin-gonic/gin"
)

func main() {
	r := gin.Default()
	r.Use(cors.New(cors.Config{
		AllowOrigins:     []string{"https://example.com"}, // 带 Cookie 时不能用 *
		AllowMethods:     []string{"GET", "POST", "PUT", "DELETE", "OPTIONS"},
		AllowHeaders:     []string{"Origin", "Content-Type", "Authorization"},
		AllowCredentials: true,          // 允许携带 Cookie
		MaxAge:           12 * time.Hour, // 预检结果缓存时间
	}))
	r.GET("/api/data", func(c *gin.Context) { c.JSON(200, gin.H{"ok": true}) })
	r.Run(":8080")
}
', 'Web', '', 133 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Gin CORS 中间件');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Gin 访问日志中间件', '结构化日志加慢请求告警', '自写访问日志中间件：在 c.Next() 前记录开始时间，之后收集 method、path、status、耗时、客户端 IP、request id，用 zap 输出结构化 JSON，便于 ELK/Loki 检索。

gin.Logger() 是默认实现，生产建议替换为带 trace id、可按路径采样、跳过 /healthz 探活路径的自定义版本，避免日志噪音淹没关键信息。

响应大小可从 c.Writer.Size() 获取；耗时超过阈值（如 500ms）的请求单独用 warn 级别输出，方便快速定位慢接口。', '', 'Web', '', 134 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Gin 访问日志中间件');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Gin Error 收集与统一响应', 'c.Error 加中间件收敛错误出口', 'c.Error(err) 把错误挂到 c.Errors 链上，配合 c.Abort() 中断后续 handler；在响应中间件里 c.Next() 之后检查 len(c.Errors) > 0，统一输出错误结构。

约定业务错误用自定义类型（实现 error 接口并携带 Code 字段），中间件里用 errors.As 提取后映射到 HTTP 状态码与业务码。

价值在于：业务代码只管抛错，响应格式收敛到一处，前端只需处理一种错误结构，新增接口零成本获得一致的错误处理。', '', 'Web', '', 135 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Gin Error 收集与统一响应');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Echo 路由与中间件', 'labstack/echo 的组与洋葱中间件', 'Echo v4 API 风格与 Gin 类似：e := echo.New()，e.GET("/users/:id", handler)，handler 签名为 func(c echo.Context) error，返回 error 由统一错误处理器输出 JSON。

中间件签名 func(next echo.HandlerFunc) echo.HandlerFunc，e.Use 全局挂载，路由组 e.Group("/api") 可挂组级中间件。内置 Logger、Recover、CORS、JWT 等中间件在 echo/middleware 包。

统一错误经 e.HTTPErrorHandler 处理，建议输出一致的 JSON 结构。', '// go get github.com/labstack/echo/v4
package main

import (
	"net/http"

	"github.com/labstack/echo/v4"
	"github.com/labstack/echo/v4/middleware"
)

func main() {
	e := echo.New()
	e.Use(middleware.Logger())
	e.Use(middleware.Recover())

	e.GET("/users/:id", func(c echo.Context) error {
		return c.JSON(http.StatusOK, echo.Map{"id": c.Param("id")})
	})

	g := e.Group("/api", func(next echo.HandlerFunc) echo.HandlerFunc { // 组级中间件
		return func(c echo.Context) error {
			// 鉴权逻辑
			return next(c)
		}
	})
	g.GET("/profile", func(c echo.Context) error { return c.String(200, "me") })
	e.Logger.Fatal(e.Start(":8080"))
}
', 'Web', '', 136 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Echo 路由与中间件');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Echo 绑定与校验', 'Bind 管解析，Validator 管规则', 'c.Bind(&req) 按 Content-Type 自动绑定 JSON/form/query/path 参数到结构体，但 Bind 只解析不校验，校验要单独进行。

注册校验器：给 e.Validator 赋一个实现了 echo.Validator 接口的类型（包装 go-playground/validator），之后 handler 里调用 c.Validate(&req) 触发 binding 标签规则。

错误处理建议返回 echo.NewHTTPError(http.StatusBadRequest, detail) 携带字段明细，配合自定义 HTTPErrorHandler 保持全站错误格式一致。', '', 'Web', '', 137 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Echo 绑定与校验');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Fiber 框架上手', 'Express 风格跑在 fasthttp 之上', 'Fiber 构建在 fasthttp 之上，API 仿 Express：app.Get("/", func(c *fiber.Ctx) error { return c.SendString("hi") })，路由、中间件、分组写法都与 Express 几乎一致。

关键差异：*fiber.Ctx 不是 net/http 生态，不能直接挂标准 http.Handler 中间件，需要 github.com/gofiber/fiber 的 adaptor 包转换；c.BodyParser 绑定 JSON，c.Params 取路径参数。

适合对 QPS 极端敏感且能接受生态差异的项目；普通业务系统用 Gin/Echo 的生态成熟度更省心。', '// go get github.com/gofiber/fiber/v2
package main

import "github.com/gofiber/fiber/v2"

func main() {
	app := fiber.New()

	app.Get("/users/:id", func(c *fiber.Ctx) error {
		return c.JSON(fiber.Map{"id": c.Params("id")})
	})
	app.Post("/users", func(c *fiber.Ctx) error {
		var body struct {
			Name string `json:"name"`
		}
		if err := c.BodyParser(&body); err != nil {
			return c.Status(400).SendString(err.Error())
		}
		return c.Status(201).JSON(body)
	})
	app.Listen(":8080")
}
', 'Web', '', 138 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Fiber 框架上手');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'fasthttp 的优缺点', '零分配高性能背后的兼容性代价', 'fasthttp 通过 sync.Pool 对象复用与零分配解析，吞吐可达 net/http 数倍，GC 压力显著降低，benchmark 数据非常亮眼。

代价同样明显：不完全兼容 HTTP 规范（默认不校验某些非法 header，曾引发请求走私类安全问题）；不支持 HTTP/2；RequestCtx 生命周期仅限 handler 内，异步使用必须深拷贝；中间件生态远小于 net/http。

结论：普通业务用 net/http 及其框架完全够用，只有极限性能的网关、代理层才值得引入 fasthttp，且要接受其生态与规范差异。', '', 'Web', '', 139 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'fasthttp 的优缺点');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'chi 轻量路由', '100% 兼容 net/http 的 Radix 路由', 'chi 是 100% 兼容 net/http 的路由器：基于 Radix Tree 压缩前缀树，查找高效，零第三方依赖，chi/middleware 自带 Logger、Recoverer、RequestID、Throttle 等常用中间件。

组织方式：r.Route("/articles", func(r chi.Router) {...}) 做资源分组嵌套，组内 r.Use 挂中间件，r.With(mw) 做单路由一次性中间件，URL 参数用 chi.URLParam(r, "id")。

handler 与中间件都是标准签名，chi 可与任何 net/http 项目、httptest、反向代理无缝混用，渐进迁移成本为零。', '// go get github.com/go-chi/chi/v5
package main

import (
	"net/http"

	"github.com/go-chi/chi/v5"
	"github.com/go-chi/chi/v5/middleware"
)

func main() {
	r := chi.NewRouter()
	r.Use(middleware.Logger, middleware.Recoverer)

	r.Route("/articles", func(r chi.Router) {
		r.Get("/", listArticles)
		r.Post("/", createArticle)
		r.Route("/{articleID}", func(r chi.Router) {
			r.Get("/", getArticle) // /articles/42
		})
	})
	http.ListenAndServe(":8080", r)
}

func listArticles(w http.ResponseWriter, r *http.Request)  { w.Write([]byte("list")) }
func createArticle(w http.ResponseWriter, r *http.Request) { w.WriteHeader(201) }
func getArticle(w http.ResponseWriter, r *http.Request) {
	w.Write([]byte(chi.URLParam(r, "articleID")))
}
', 'Web', '', 140 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'chi 轻量路由');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'gorilla/mux 路由', '老牌路由的正则约束与子路由', 'gorilla/mux 曾长期是事实标准路由：支持路径变量 {id}、正则约束 {id:[0-9]+}、PathPrefix().Subrouter() 子路由、StrictSlash 斜杠归一化，还能按 Host、Scheme、Header 匹配路由。

变量用 mux.Vars(r) 取出；每个 HandleFunc 返回 *Route，可继续链式 .Methods("GET").Name("getUser")。

gorilla 组织 2023 年一度归档，后由社区接手维护。新项目更推荐标准库 1.22 mux 或 chi；存量 mux 项目继续使用没有障碍，handler 均为标准 http.Handler。', '// go get github.com/gorilla/mux
package main

import (
	"fmt"
	"net/http"

	"github.com/gorilla/mux"
)

func main() {
	r := mux.NewRouter()
	r.StrictSlash(true)
	// 路径变量 + 正则约束
	r.HandleFunc("/users/{id:[0-9]+}", func(w http.ResponseWriter, r *http.Request) {
		fmt.Fprintf(w, "id=%s", mux.Vars(r)["id"])
	}).Methods("GET")
	// 子路由：统一前缀与中间件
	api := r.PathPrefix("/api").Subrouter()
	api.HandleFunc("/health", func(w http.ResponseWriter, r *http.Request) {
		w.Write([]byte("ok"))
	})
	http.ListenAndServe(":8080", r)
}
', 'Web', '', 141 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'gorilla/mux 路由');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'WebSocket 握手与帧协议', '从 HTTP Upgrade 到全双工帧', 'WebSocket 以 HTTP Upgrade 握手开场：客户端发送 Upgrade: websocket 与 Sec-WebSocket-Key，服务端回复 101 Switching Protocols 与 Sec-WebSocket-Accept（Key 拼接固定 GUID 后 SHA1+Base64）。

握手完成后连接转为全双工帧协议：帧头包含 FIN（分片标志）、opcode（1 文本、2 二进制、8 关闭、9 ping、10 pong）、payload 长度（7/16/64 位三档）。

安全细节：客户端发往服务端的帧必须加掩码（mask）；心跳、消息分片、关闭握手（带状态码）都由帧层支撑，理解帧结构是排查 WS 问题的基础。', '', '网络', '', 142 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'WebSocket 握手与帧协议');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'gorilla/websocket 进阶用法', '读写泵模式与超时保活', 'Upgrader.Upgrade 完成协议升级，CheckOrigin 回调生产环境必须校验域名防跨站 WebSocket 劫持。

并发纪律：一个连接最多一个读 goroutine 和一个写 goroutine，多 goroutine 并发写会 panic。惯用模式是为每连接建 send channel 加独立写泵（write pump）。

可靠性三件套：SetReadLimit 防超大消息攻击；SetReadDeadline + SetPongHandler 做心跳保活；关闭时用 WriteControl 发送带状态码的关闭帧（1000 正常、1001 离开）。', '// go get github.com/gorilla/websocket
package main

import (
	"net/http"
	"time"

	"github.com/gorilla/websocket"
)

var upgrader = websocket.Upgrader{
	CheckOrigin: func(r *http.Request) bool { return true }, // 生产必须校验 Origin
}

func wsHandler(w http.ResponseWriter, r *http.Request) {
	conn, err := upgrader.Upgrade(w, r, nil)
	if err != nil {
		return
	}
	conn.SetReadLimit(512)
	conn.SetReadDeadline(time.Now().Add(60 * time.Second))
	conn.SetPongHandler(func(string) error { // 收到 pong 刷新超时
		conn.SetReadDeadline(time.Now().Add(60 * time.Second))
		return nil
	})
	for { // 读循环独占一个 goroutine
		if _, _, err := conn.ReadMessage(); err != nil {
			return
		}
	}
}

func main() {
	http.HandleFunc("/ws", wsHandler)
	http.ListenAndServe(":8080", nil)
}
', '网络', '', 143 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'gorilla/websocket 进阶用法');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'gorilla/sessions 会话管理', 'Cookie 存储与后端存储两套方案', 'gorilla/sessions 提供两类存储：NewCookieStore(hashKey, blockKey) 把数据签名并可选 AES 加密后整体放进 Cookie（blockKey 16/24/32 字节）；NewFilesystemStore 等只在 Cookie 放 session id，数据存服务端。

用法：store.Get(r, "session") 取会话，session.Values 存取数据，修改后必须 session.Save(r, w) 才写回。

安全选项在 session.Options：HttpOnly、Secure、SameSite、MaxAge。Cookie 方案无法服务端注销，踢人下线选服务端存储。', '// go get github.com/gorilla/sessions
package main

import (
	"net/http"

	"github.com/gorilla/sessions"
)

// hashKey 签名防篡改；blockKey 提供 AES 加密（可选）
var store = sessions.NewCookieStore(
	[]byte("hash-key-please-change-to-random-64-bytes"),
	[]byte("0123456789abcdef0123456789abcdef"), // 32 字节启用 AES 加密
)

func set(w http.ResponseWriter, r *http.Request) {
	s, _ := store.Get(r, "session")
	s.Values["uid"] = 42
	s.Options.HttpOnly = true
	s.Options.SameSite = http.SameSiteLaxMode
	s.Options.MaxAge = 86400
	s.Save(r, w) // 必须 Save 才写回 Cookie
}

func get(w http.ResponseWriter, r *http.Request) {
	s, _ := store.Get(r, "session")
	uid := s.Values["uid"]
	w.Write([]byte("uid stored in encrypted cookie"))
	_ = uid
}

func main() {
	http.HandleFunc("/set", set)
	http.HandleFunc("/get", get)
	http.ListenAndServe(":8080", nil)
}
', 'Web', '', 144 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'gorilla/sessions 会话管理');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'SSE 断线重连与 Last-Event-ID', '自带重连机制是 SSE 的杀手锏', '浏览器 EventSource 断线后默认约 3 秒自动重连，并自动带上 Last-Event-ID 请求头，值是最后收到事件的 id 字段——这是 SSE 相对裸 TCP 推送的天然优势。

服务端配合方式：每条事件写 id: 字段；重连时读取 r.Header.Get("Last-Event-ID")，从该位置之后补发遗漏事件（事件需可回放，存 Redis/Kafka 或带自增 id）。retry: 5000 字段可调整重连间隔。

工程细节：定期发送注释行 ": ping" 防代理断连；Content-Type 必须是 text/event-stream；注意 HTTP/1.1 下浏览器单域 6 连接限制，多标签页场景考虑 HTTP/2。', 'package main

import (
	"fmt"
	"net/http"
	"time"
)

func sseHandler(w http.ResponseWriter, r *http.Request) {
	w.Header().Set("Content-Type", "text/event-stream")
	w.Header().Set("Cache-Control", "no-cache")
	flusher := w.(http.Flusher)

	// 断线重连时浏览器自动带上最后收到的 id
	lastID := r.Header.Get("Last-Event-ID")
	fmt.Fprintf(w, "retry: 5000\n\n") // 自定义重连间隔 5s

	for i := 1; i <= 10; i++ {
		if lastID != "" { /* 从 lastID 之后补发遗漏事件 */ }
		fmt.Fprintf(w, "id: %d\ndata: event %d\n\n", i, i)
		fmt.Fprint(w, ": ping\n\n") // 注释行心跳，防代理断连
		flusher.Flush()
		time.Sleep(2 * time.Second)
	}
}

func main() {
	http.HandleFunc("/events", sseHandler)
	http.ListenAndServe(":8080", nil)
}
', '网络', '', 145 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'SSE 断线重连与 Last-Event-ID');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'HTTP/2 多路复用与服务端', '二进制分帧消除应用层队头阻塞', 'HTTP/2 把请求/响应拆成二进制 frame，在同一 TCP 连接上按 stream 交错传输，消除了 HTTP/1.1 的应用层队头阻塞；Header 用 HPACK 压缩。但 TCP 层的丢包队头阻塞仍在，HTTP/3 用 QUIC 解决。

Go 的 http.Server 在启用 TLS 时自动支持 HTTP/2，多数场景零配置；需要细调（MaxConcurrentStreams、空闲超时等）或明文 h2c 时，用 golang.org/x/net/http2 与 h2c 包包装 handler。

客户端同样自动协商 HTTP/2；排查协议版本可看 resp.Proto。SSE 在 HTTP/2 下不再受单域 6 连接限制。', '', '网络', '', 146 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'HTTP/2 多路复用与服务端');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'gRPC 四种调用模式', 'stream 关键字的位置决定模式', '一元（Unary）：一次请求一次响应，最常用，类似普通 RPC。服务端流（Server Streaming）：客户端发一次请求，服务端持续推送多条消息，适合订阅、大列表。

客户端流（Client Streaming）：客户端持续发送，服务端收完汇总返回一次，适合批量上传、日志上报。双向流（Bidi Streaming）：双方各自独立流式收发，适合实时聊天、协同编辑。

proto 中用 stream 关键字标注方向，生成代码分别暴露 Recv/Send 方法的对象。注意流的消息是有序的，但流之间无顺序保证。', '// go get google.golang.org/grpc
// 四种模式由 stream 关键字位置决定
syntax = "proto3";
package demo;

service Chat {
  // 一元：一发一收
  rpc Unary (Req) returns (Res);
  // 服务端流：服务端持续推送
  rpc ServerStream (Req) returns (stream Res);
  // 客户端流：客户端持续发送
  rpc ClientStream (stream Req) returns (Res);
  // 双向流：各自独立收发
  rpc Bidi (stream Req) returns (stream Res);
}

message Req { string text = 1; }
message Res { string text = 1; }
', '微服务', '', 147 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'gRPC 四种调用模式');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'protobuf 消息语法详解', '字段编号是线上协议的生命线', 'proto3 中字段编号是序列化后的 key，一经发布不能修改或复用，废弃字段用 reserved 保留编号与名字，防止后来者复用导致数据错乱。

常用类型：标量（int32/int64/uint64/sint64/fixed64/bool/string/bytes）、repeated（列表）、map、message 嵌套、enum（第一个值必须为 0）。proto3 默认无 required，optional 可显式追踪字段是否被设置。

兼容性规则：int32 与 int64 可互升，新增字段永远安全，但修改字段编号、string 与数值互改都会破坏线上兼容。', 'syntax = "proto3";
package shop.v1;
option go_package = "example.com/shop/gen/shopv1";

message Order {
  string id = 1;
  int64 amount_cents = 2;      // int64 在 JSON 映射中会变字符串
  repeated string tags = 3;
  map<string, int32> stock = 4;
  Status status = 5;
  optional string coupon = 6;  // 显式追踪字段是否设置
  reserved 7, 9;               // 废弃字段编号保留，防复用
  reserved "old_name";
}

enum Status {
  STATUS_UNSPECIFIED = 0; // 第一个必须是 0
  STATUS_PAID = 1;
  STATUS_SHIPPED = 2;
}
', '微服务', '', 148 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'protobuf 消息语法详解');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'grpc-gateway REST 桥接', '一套 gRPC 服务同时吐出 REST', 'grpc-gateway 通过 protoc-gen-grpc-gateway 插件读取 proto 中的 google.api.http 注解，把 gRPC 方法映射成 REST 端点，自动生成反向代理与 OpenAPI 文档。

注解形如 option (google.api.http) = {post: "/v1/users" body: "*"}，path 参数用 {id} 占位并自动绑定到请求消息字段。

网关进程用 runtime.NewServeMux() + RegisterXxxServiceHandler(ctx, mux, conn) 注册转发。价值：业务只维护一套 gRPC 服务，同时获得 REST 接口、Swagger 文档与强类型客户端。', '', '微服务', '', 149 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'grpc-gateway REST 桥接');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'gRPC 一元拦截器', 'Unary 拦截器统一鉴权与日志', 'UnaryServerInterceptor 签名为 func(ctx, req, info, handler)：在 handler 前后插入逻辑，info.FullMethod 是完整方法名，可做白名单放行。

典型用途：鉴权（从 metadata 取 token）、访问日志、recover、耗时统计。注册：grpc.NewServer(grpc.UnaryInterceptor(fn))，多个拦截器用官方 grpc.ChainUnaryInterceptor 链式组合。

客户端对应 grpc.UnaryClientInterceptor，常用于自动注入 metadata（token、trace id）与统一重试。', '// go get google.golang.org/grpc
package main

import (
	"context"
	"log"
	"time"

	"google.golang.org/grpc"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/metadata"
	"google.golang.org/grpc/status"
)

func AuthUnaryInterceptor(ctx context.Context, req any, info *grpc.UnaryServerInfo, handler grpc.UnaryHandler) (any, error) {
	md, _ := metadata.FromIncomingContext(ctx)
	if len(md.Get("authorization")) == 0 {
		return nil, status.Error(codes.Unauthenticated, "missing token")
	}
	start := time.Now()
	resp, err := handler(ctx, req) // 调用真正的 handler
	log.Printf("%s cost=%v err=%v", info.FullMethod, time.Since(start), err)
	return resp, err
}

func main() {
	s := grpc.NewServer(grpc.UnaryInterceptor(AuthUnaryInterceptor))
	_ = s
}
', '微服务', '', 150 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'gRPC 一元拦截器');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'gRPC 流式拦截器', '装饰 ServerStream 拦截每条消息', 'StreamServerInterceptor 签名 func(srv, ss, info, handler)，拦截整个流的生命周期，在 handler(srv, ss) 前后做流级逻辑（建立审计、流级鉴权）。

难点在于流是持续的：要拦截每一次 RecvMsg/SendMsg，需要用包装结构体内嵌 grpc.ServerStream 并重写这两个方法（装饰器模式），实现逐条消息的鉴权、限流、日志。

同理，要替换流上的 context，需在包装结构体重写 Context() 方法返回新 ctx，handler 里通过 stream.Context() 拿到的就是改造后的上下文。', '', '微服务', '', 151 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'gRPC 流式拦截器');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'gRPC metadata 传递', 'gRPC 世界的请求头', 'metadata 相当于 gRPC 的 HTTP Header：服务端用 metadata.FromIncomingContext(ctx) 读取，客户端用 metadata.AppendToOutgoingContext(ctx, "authorization", token) 注入。

键名不区分大小写且建议全小写，值是 []string；以 -bin 结尾的键按二进制传输，无需 base64。

服务间透传（A 调 B 带上游身份与 trace id）可自写客户端拦截器从入站 ctx 复制 metadata 到出站。grpc-gateway 默认只透传白名单 Header，可用 IncomingHeaderMatcher 定制。', '', '微服务', '', 152 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'gRPC metadata 传递');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'gRPC 健康检查与反射', 'health.proto 与免 proto 调试', 'grpc.health.v1 是标准健康检查协议：服务端 health.NewServer() 后调用 SetServingStatus("my.Service", healthpb.HealthCheckResponse_SERVING)，K8s 的 grpc 探针与 grpc_health_probe 工具都按此协议探测。

反射（reflection.Register(s)）让客户端无需 proto 文件即可列出服务与方法，是 grpcurl、Postman 调试 gRPC 的前提，内部环境建议开启，公网服务可关闭。

健康检查要与真实依赖联动：DB 挂了应上报 NOT_SERVING，而不是永远 SERVING 形同虚设。', '', '微服务', '', 153 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'gRPC 健康检查与反射');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'etcd 服务注册与租约', 'Grant 加 KeepAlive 实现自动下线', '注册流程：clientv3.New 连接 etcd，Grant 一个 TTL（如 10s）租约，Put 服务地址时携带 WithLease，再调用 KeepAlive 自动续租。进程崩溃后租约到期，key 自动删除即完成下线，无需心跳上报方主动注销。

消费方用 Get + WithPrefix 拉取全量实例，用 Watch 监听 key 变更实时更新本地列表。

可靠性要点：KeepAlive 返回的 channel 关闭说明续租失败（网络分区或 etcd 故障），必须告警并重新走注册流程，否则服务会"幽灵在线"或意外下线。', '// go get go.etcd.io/etcd/client/v3
package main

import (
	"context"
	"log"
	"time"

	clientv3 "go.etcd.io/etcd/client/v3"
)

func main() {
	cli, err := clientv3.New(clientv3.Config{
		Endpoints:   []string{"127.0.0.1:2379"},
		DialTimeout: 5 * time.Second,
	})
	if err != nil {
		log.Fatal(err)
	}
	defer cli.Close()

	ctx := context.Background()
	// 1. 申请 10s TTL 租约
	lease, _ := cli.Grant(ctx, 10)
	// 2. 携带租约写入服务地址
	key := "/services/user/127.0.0.1:8080"
	cli.Put(ctx, key, `{"addr":"127.0.0.1:8080"}`, clientv3.WithLease(lease.ID))
	// 3. 自动续租；channel 关闭说明续租失败，需重新注册
	keepAlive, _ := cli.KeepAlive(ctx, lease.ID)
	for resp := range keepAlive {
		log.Println("renewed at", resp.Revision)
	}
}
', '微服务', '', 154 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'etcd 服务注册与租约');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'consul 注册发现', 'agent 加健康检查的注册中心', 'Consul 基于 agent 模型：每个节点运行 agent，服务通过 HTTP API /v1/agent/service/register 注册并声明 check（TCP/HTTP/TTL 类型），agent 周期性执行健康检查，不健康实例自动从查询结果剔除。

发现方式有两种：DNS 接口（web.service.consul 直接解析出健康实例 IP）和 HTTP API /v1/catalog/service。

与 etcd 的 KV+Watch 模型不同，Consul 自带健康检查体系、多数据中心联邦、ACL 与 KV 存储，适合不想自建健康检查逻辑的团队，代价是每个节点都要部署 agent。', '', '微服务', '', 155 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'consul 注册发现');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '客户端负载均衡策略', '轮询、随机、最少连接与一致性哈希', '客户端负载均衡由调用方维护实例列表并选择：轮询（RoundRobin）简单均匀；随机在实例较多时同样接近均匀且无需共享状态；最少连接适合请求耗时不均或长连接场景；一致性哈希让同一 key 恒定落到同一实例，利于本地缓存亲和与会话保持。

gRPC 中通过 balancer 注册表 + resolver 实现：默认策略 pick_first（只连第一个），round_robin 需匿名 import 对应包并在目标串指定。

实例列表来自注册中心 Watch，要处理实例下线时的存量连接迁移，避免请求打到已下线节点。', '', '微服务', '', 156 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '客户端负载均衡策略');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sony/gobreaker 熔断器', '三态熔断器的生产级实现', 'sony/gobreaker 实现经典三态熔断器：Closed 正常放行并按窗口统计；失败率达到阈值进入 Open，请求直接返回 ErrOpenState 快速失败；Timeout 后进入 HalfOpen 放行少量探测请求，成功则回到 Closed。

Settings 关键字段：ReadyToTrip（自定义熔断条件，如连续失败 5 次或失败率超 50%）、MaxRequests（HalfOpen 探测数）、Interval（统计窗口）、OnStateChange（接告警通知）。

使用纪律：熔断器按下游服务/接口分别建实例，避免一个下游拖垮全部；熔断期间必须有降级返回（缓存、默认值），不能只报错。', '// go get github.com/sony/gobreaker
package main

import (
	"errors"
	"fmt"
	"time"

	"github.com/sony/gobreaker"
)

func main() {
	cb := gobreaker.NewCircuitBreaker(gobreaker.Settings{
		Name:        "user-service",
		MaxRequests: 3,                // HalfOpen 状态允许的探测数
		Interval:    10 * time.Second, // 统计窗口
		Timeout:     30 * time.Second, // Open 持续多久后进入 HalfOpen
		ReadyToTrip: func(c gobreaker.Counts) bool {
			return c.ConsecutiveFailures > 5 // 连续失败 5 次熔断
		},
		OnStateChange: func(name string, from, to gobreaker.State) {
			fmt.Println("breaker", name, from, "->", to)
		},
	})
	result, err := cb.Execute(func() (any, error) {
		// 调用下游服务
		return nil, errors.New("timeout")
	})
	fmt.Println(result, err) // 熔断期间返回 gobreaker.ErrOpenState
}
', '微服务', '', 157 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'sony/gobreaker 熔断器');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '限流算法全景', '四种经典算法的取舍', '固定窗口计数器：实现最简单，但窗口边界处可能瞬间放过 2 倍配额流量。滑动窗口（按时间分片统计）有效平滑边界问题。

漏桶：请求进入桶后以恒定速率流出，强行整形流量，任何突发都会被削平，适合保护脆弱下游。令牌桶：以恒定速率产生令牌，允许积攒令牌应对合理突发，是 x/time/rate 与绝大多数网关的选择。

单机内存实现简单高效；多实例共享配额需要 Redis+Lua 或 Envoy 这类集中式限流服务，注意网络开销与降级策略。', '', '微服务', '', 158 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '限流算法全景');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'x/time/rate 令牌桶', 'Allow、Wait 与 Reserve 三档控制', 'rate.NewLimiter(rate.Limit(qps), burst)：Limit 是每秒产生的令牌数，burst 是桶容量即允许的最大突发。Limit 与 burst 的组合决定限流曲线。

三档消费方式：Allow() 非阻塞，有令牌即放行（网关首选）；Wait(ctx) 阻塞等待直到拿到令牌或 ctx 取消（平滑突发）；ReserveN 预占未来令牌并返回需等待的延迟，可做更精细的调度。

边界注意：rate.Limit(0) 表示永不放行，rate.Inf 表示不限流；Limiter 并发安全，可全局共享。', 'package main

import (
	"context"
	"fmt"
	"time"

	"golang.org/x/time/rate" // go get golang.org/x/time
)

func main() {
	// 每秒 10 个令牌，桶容量 20（允许 20 个突发）
	lim := rate.NewLimiter(rate.Limit(10), 20)

	if lim.Allow() { // 非阻塞：有令牌就放行
		fmt.Println("pass")
	}

	ctx, cancel := context.WithTimeout(context.Background(), 2*time.Second)
	defer cancel()
	if err := lim.Wait(ctx); err != nil { // 阻塞等令牌，ctx 取消则报错
		fmt.Println("timeout:", err)
	}

	res := lim.ReserveN(time.Now(), 5) // 预占 5 个令牌，看要等多久
	if res.OK() {
		time.Sleep(res.Delay())
	}
}
', '微服务', '', 159 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'x/time/rate 令牌桶');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '分布式限流 Redis Lua', '原子计数加滑动窗口', '多实例共享配额要把计数放进 Redis：Lua 脚本原子执行 INCR + PEXPIRE，key 设计为 rate:{uid}:{window}，超过阈值返回 0。Lua 在 Redis 内原子执行，避免并发下超发。

更平滑的滑动窗口用 ZSET：成员为请求时间戳，先 ZREMRANGEBYSCORE 清理窗口外数据，再 ZCARD 计数判断。令牌桶可借助 redis-cell 模块的 CL.THROTTLE 命令。

细节：脚本内用 Redis 服务器时间（redis.call("TIME")）避免各应用服务器时钟漂移；key 必须设置过期防止无限增长。', '-- Redis + Lua 固定窗口限流（go-redis 用 Eval 执行）
-- KEYS[1]=rate:{uid}:{window}  ARGV[1]=limit  ARGV[2]=window_ms
local key = KEYS[1]
local limit = tonumber(ARGV[1])
local window_ms = tonumber(ARGV[2])

local current = redis.call("INCR", key)
if current == 1 then
  redis.call("PEXPIRE", key, window_ms) -- 首次设置窗口过期
end
if current > limit then
  return 0 -- 超限
end
return 1
', '微服务', '', 160 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '分布式限流 Redis Lua');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '指数退避与抖动', '重试间隔要指数增长再加随机', '重试间隔按 2^n 指数增长（base 100ms：100、200、400、800…），并封顶 max（如 30s）。纯指数序列在大量客户端同时失败时会造成同步重试的「雷击效应」，必须加随机抖动。

抖动策略（AWS 架构博客经典分类）：Full Jitter 取 [0, delay] 随机；Equal Jitter 取 delay/2 加随机 delay/2，保底间隔更均匀。

重试必须配套约束：最大次数上限、只对幂等操作与可重试错误（网络错误、503）重试、整体 deadline 预算控制，并与熔断器联动避免对濒死服务雪上加霜。', 'package main

import (
	"math/rand"
	"time"
)

// Full Jitter 指数退避：delay = random(0, min(cap, base*2^attempt))
func backoff(attempt int, base, cap time.Duration) time.Duration {
	d := base << attempt // 100ms、200ms、400ms...
	if d > cap || d <= 0 {
		d = cap
	}
	return time.Duration(rand.Int63n(int64(d))) // 加抖动防雷击
}

func retryable(do func() error) error {
	var err error
	for i := 0; i < 5; i++ {
		if err = do(); err == nil {
			return nil
		}
		time.Sleep(backoff(i, 100*time.Millisecond, 10*time.Second))
	}
	return err
}

func main() {}
', '微服务', '', 161 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '指数退避与抖动');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'HTTP 幂等性语义', '哪些方法天然幂等，重试才敢放手', '按 HTTP 规范：GET/HEAD/OPTIONS 是安全且幂等的，PUT（全量替换）与 DELETE 幂等，POST 不幂等（每次执行都可能创建新资源）。

设计要点：创建资源若需重试安全，让客户端生成 id（UUID）后用 PUT /resources/{id} 提交；更新优先用 PUT/PATCH 语义明确的操作。

注意「幂等」指副作用而非返回值——DELETE 第二次返回 404 依然算幂等。网关与客户端只对幂等方法自动重试，非幂等操作的重试安全靠应用层幂等键兜底。', '', '工程', '', 162 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'HTTP 幂等性语义');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '幂等键与去重表', 'Idempotency-Key 的落地范式', '客户端为每个写操作生成唯一 Idempotency-Key（UUID）放 Header；服务端处理前先查去重表：命中则直接返回首次执行的结果快照，未命中则在同一事务里插入记录并执行业务。

去重表字段：key、user_id、请求参数指纹 hash（防同 key 不同参数的误用）、响应快照、状态（processing/done）、过期时间，key+user_id 建唯一索引。

并发防护：两个相同 key 同时到达时，靠唯一索引冲突发现竞争者，后者返回 409 或轮询等待首个请求完成。Stripe 的 Idempotency-Key 是业界范本。', '', '工程', '', 163 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '幂等键与去重表');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'RESTful 资源设计规范', '名词复数、方法语义与状态码', 'URI 用名词复数表示资源（/users、/orders），动作用 HTTP 方法表达：GET 查询、POST 创建、PUT 全量更新、PATCH 部分更新、DELETE 删除。资源归属用层级表达：/users/{id}/orders。

过滤、排序、分页走 query string：?status=active&sort=-created_at&page=2。无法映射为 CRUD 的操作（如取消订单）用动词子路径：POST /orders/{id}/cancel。

状态码语义化：201 创建、204 删除成功、400 参数错、401 未认证、403 无权限、404 不存在、409 冲突、422 校验失败、429 限流。', '', '工程', '', 164 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'RESTful 资源设计规范');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'API 版本管理策略', '路径版本最直观，兼容演进是核心', '三种主流方案：URI 路径版本（/v1/users，最直观、CDN 与网关友好，最常用）；Header 版本（Accept: application/vnd.api+json;version=2，URI 干净但调试与缓存不友好）；query 参数（?v=2，最少采用）。

比选型更重要的是演进纪律：同一版本内只做向后兼容变更——新增字段、新增端点可以，修改语义、删除字段、改类型不行。

旧版本下线要公告并设置 sunset 日期与响应头提醒；多版本并存时业务逻辑层保持一份，只在协议适配层分叉，避免逻辑重复实现。', '', '工程', '', 165 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'API 版本管理策略');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'OpenAPI 规范与代码生成', '契约先行与代码先行两条路线', 'OpenAPI 3.x 用 YAML/JSON 描述接口：paths 定义端点与操作，components/schemas 定义数据模型，securitySchemes 定义认证方式，一份文档同时服务人类阅读与机器生成。

两条工作流：代码先行——swaggo/swag 从 Go 注解生成文档；契约先行——先写 spec，用 oapi-codegen 生成 Go 的 server 接口与类型，严格模式（strict-server）可保证实现与契约完全一致。

工程化建议：spec 纳入版本库与 CI，用 vacuum/spectral 做 lint 校验，防止实现与文档漂移；前端可基于 spec 自动生成 TS 客户端。', '', '工程', '', 166 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'OpenAPI 规范与代码生成');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'JWT 原理与 Claims', '三段式结构与签名验证流程', 'JWT 由 header.payload.signature 三段 Base64URL 组成：header 声明算法与类型（alg: HS256/RS256），payload 存放 claims——注册声明（sub、iss、exp、iat、aud、nbf）加自定义字段，signature 用密钥对前两段签名防篡改。

校验流程：验证签名 → 检查 exp/nbf 时间有效性 → 核对 iss/aud 是否匹配预期。任何一步失败都应拒绝。

算法选型：HS256 对称密钥适合单体应用；RS256 非对称，私钥签名公钥验签，适合多服务只分发公钥的场景。payload 只是编码不是加密，绝不能放密码等敏感信息。', '// go get github.com/golang-jwt/jwt/v5
package main

import (
	"fmt"
	"time"

	"github.com/golang-jwt/jwt/v5"
)

var secret = []byte("change-me")

func sign(uid string) (string, error) {
	claims := jwt.MapClaims{
		"sub": uid,
		"iss": "my-app",
		"iat": time.Now().Unix(),
		"exp": time.Now().Add(2 * time.Hour).Unix(),
	}
	return jwt.NewWithClaims(jwt.SigningMethodHS256, claims).SignedString(secret)
}

func parse(tokenStr string) (jwt.MapClaims, error) {
	claims := jwt.MapClaims{}
	token, err := jwt.ParseWithClaims(tokenStr, claims, func(t *jwt.Token) (any, error) {
		return secret, nil
	}, jwt.WithValidMethods([]string{"HS256"}))
	if err != nil || !token.Valid {
		return nil, fmt.Errorf("invalid token: %w", err)
	}
	return claims, nil
}

func main() {
	t, _ := sign("user-1")
	claims, err := parse(t)
	fmt.Println(claims["sub"], err)
}
', '安全', '', 167 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'JWT 原理与 Claims');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'JWT 安全注意事项', '算法白名单、短过期与注销难题', '必须显式限定签名算法（jwt.WithValidMethods），拒绝 alg=none 以及算法混淆攻击——后者把 RS256 的公钥当作 HMAC 密钥伪造签名，是著名历史漏洞。

访问令牌寿命要短（15 分钟到 2 小时），长会话靠 refresh token 续期；密钥从 KMS 或环境变量读取，严禁硬编码进仓库。

JWT 天然难以注销：需要踢人下线时引入 jti 黑名单（Redis 存储，TTL 设为 token 剩余有效期）或版本号声明。前端存储避免 localStorage（XSS 可窃取），优先 HttpOnly Cookie 并配合 CSRF 防护。', '', '安全', '', 168 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'JWT 安全注意事项');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Refresh Token 轮换机制', '一次性刷新令牌加重放检测', '访问令牌短命（15 分钟），refresh token 长命（7～30 天）且一次性：每次刷新签发新 refresh token 并作废旧的那个（rotation），旧 token 立即失效。

重用检测（reuse detection）：如果已作废的旧 refresh token 再次被使用，说明可能已泄露，立即吊销该用户全部会话并告警，这是 OAuth 安全最佳实践的核心条款。

存储侧只存哈希（SHA-256）而非明文，泄露数据库也不可直接利用。表字段：token_hash、user_id、过期时间、设备指纹、吊销标记。刷新接口要限流防爆破。', '', '安全', '', 169 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Refresh Token 轮换机制');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'OAuth2 授权模式', '授权码加 PKCE 是现代标准', '授权码模式是 Web 应用标准流程：跳转授权页 → 用户同意 → 回调带 code → 后端用 code + client_secret 换 token。code 一次性且短命，安全依赖 client_secret 不出现在前端代码里。

PKCE 扩展（code_verifier/code_challenge）为公共客户端（SPA、移动 App）补上 code 截获防护，现已推荐所有客户端使用。

其他模式：客户端凭证（client_credentials）用于服务间通信；隐式模式已被官方废弃；密码模式仅限高度信任的第一方应用。Go 用 golang.org/x/oauth2 的 Config 封装全流程，各平台有现成 Endpoint。', '', '安全', '', 170 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'OAuth2 授权模式');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'bcrypt 密码哈希', '自带盐与可调成本的密码存储标准', '密码绝不能明文存储，也不要用 MD5/SHA 这类快速哈希（易被彩虹表与 GPU 爆破）。bcrypt 自带随机盐，输出单字符串内含算法版本、cost 与盐，无需单独存盐。

用法：GenerateFromPassword(pw, 12) 生成，CompareHashAndPassword 校验（内部常量时间比较，防时序攻击）。cost 每加 1 计算耗时翻倍，目标单次 50～100ms，当前建议 12 起步并随硬件升级定期调高。

需要更强内存硬度（抗 GPU/ASIC）时选 argon2id。登录接口配合失败次数限流，防在线枚举。', 'package main

import (
	"fmt"

	"golang.org/x/crypto/bcrypt" // go get golang.org/x/crypto
)

func main() {
	password := []byte("s3cret!")
	// cost=12：每次哈希约几十~几百毫秒，暴力破解成本陡增
	hash, _ := bcrypt.GenerateFromPassword(password, 12)
	fmt.Println(string(hash)) // $2a$12$.... 自带盐与 cost

	// 校验：常量时间比较，防时序攻击
	err := bcrypt.CompareHashAndPassword(hash, []byte("s3cret!"))
	fmt.Println("match:", err == nil)
}
', '安全', '', 171 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'bcrypt 密码哈希');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'AES-GCM 加解密', 'AEAD 加密同时防篡改', 'AES-GCM 是带认证的加密模式（AEAD）：加密的同时生成认证标签，解密时校验，任何密文篡改都会报错，比 CBC 模式更安全且不需要单独 MAC。

用法：aes.NewCipher(key)（key 16/24/32 字节对应 AES-128/192/256）→ cipher.NewGCM(block) → Seal 加密、Open 解密。

铁律：nonce 必须每次随机（GCM 标准 12 字节），同一 key+nonce 复用会灾难性泄密；惯例密文格式为 nonce || ciphertext 直接拼接存储。密钥管理用 KMS 或环境注入，并预留多版本 key 轮换能力。', 'package main

import (
	"crypto/aes"
	"crypto/cipher"
	"crypto/rand"
	"fmt"
	"io"
)

func encrypt(key, plaintext []byte) ([]byte, error) {
	block, _ := aes.NewCipher(key) // key 16/24/32 字节
	gcm, _ := cipher.NewGCM(block)
	nonce := make([]byte, gcm.NonceSize()) // 12 字节，必须每次随机
	if _, err := io.ReadFull(rand.Reader, nonce); err != nil {
		return nil, err
	}
	// nonce 拼在密文前面一起存
	return gcm.Seal(nonce, nonce, plaintext, nil), nil
}

func decrypt(key, data []byte) ([]byte, error) {
	block, _ := aes.NewCipher(key)
	gcm, _ := cipher.NewGCM(block)
	ns := gcm.NonceSize()
	return gcm.Open(nil, data[:ns], data[ns:], nil) // 篡改会返回错误
}

func main() {
	key := []byte("0123456789abcdef0123456789abcdef")
	ct, _ := encrypt(key, []byte("hello"))
	pt, err := decrypt(key, ct)
	fmt.Println(string(pt), err)
}
', '安全', '', 172 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'AES-GCM 加解密');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'RSA 签名与验签', '私钥签名公钥验签的不可否认性', '数字签名用私钥生成、公钥验证，提供完整性与不可否认性。Go 中 rsa.SignPKCS1v15 兼容性最好，rsa.SignPSS 更安全（带随机盐）是新系统推荐。

流程：先对消息计算 SHA-256 哈希，再对哈希值签名；验签用公钥重算比对，失败返回 error。密钥长度建议 2048 位以上。

纯签名场景优先考虑 Ed25519（ed25519.Sign/Verify）：签名更快、密钥仅 32 字节、签名 64 字节，Git 与新协议均已采用。证书链场景由 crypto/x509 负责解析与校验。', '', '安全', '', 173 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'RSA 签名与验签');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'HTTPS 服务配置', 'TLSConfig 基线与证书自动化', 'http.Server 配置 TLSConfig：MinVersion 至少 tls.VersionTLS12，TLS1.2 下用 CipherSuites 白名单限定强套件（ECDHE+AES-GCM/CHACHA20），TLS1.3 的套件由库自动管理无需配置。

证书方面：生产推荐 golang.org/x/crypto/acme/autocert 自动申请与续期 Let''s Encrypt 证书；证书热更新用 GetCertificate 回调动态加载。

配套事项：HTTP/2 随 TLS 自动启用；监听 80 端口做 301 跳转 HTTPS；HSTS 头强制浏览器后续走加密连接。', 'package main

import (
	"crypto/tls"
	"log"
	"net/http"
)

func main() {
	mux := http.NewServeMux()
	mux.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		w.Write([]byte("secure hello"))
	})
	srv := &http.Server{
		Addr:    ":8443",
		Handler: mux,
		TLSConfig: &tls.Config{
			MinVersion: tls.VersionTLS12, // 禁用 TLS1.0/1.1
			CipherSuites: []uint16{ // TLS1.2 套件白名单（1.3 自动管理）
				tls.TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384,
				tls.TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384,
				tls.TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305,
			},
		},
	}
	// HTTP/2 随 TLS 自动启用
	log.Fatal(srv.ListenAndServeTLS("server.crt", "server.key"))
}
', '安全', '', 174 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'HTTPS 服务配置');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'mTLS 双向认证', '客户端证书构建零信任服务间认证', 'mTLS 在 TLS 基础上要求客户端也出示证书：服务端配置 ClientCAs（信任的 CA 池）与 ClientAuth: tls.RequireAndVerifyClientCert，握手时双向验证身份，是零信任网络与服务网格（Istio 等 sidecar）的基石。

Go 客户端对应配置：Certificates 放自己的证书私钥，RootCAs 放信任的服务端 CA，ServerName 用于校验对端证书域名。

私有 CA 可用 CFSSL 或 smallstep step-ca 搭建；注意证书有效期策略与自动轮转，过期证书造成的服务中断是 mTLS 运维最常见的坑。', '', '安全', '', 175 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'mTLS 双向认证');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Go 防 SQL 注入', '参数化查询是唯一正解', '永远使用参数化查询：db.Query("SELECT ... WHERE id = ?", id)，占位符由驱动负责转义，绝不 fmt.Sprintf 拼接用户输入。GORM、ent 等 ORM 的常规 API 默认参数化，但 Raw/Exec 手写 SQL 时同样要守住这条线。

无法参数化的场景——动态表名、ORDER BY 列名——必须用白名单映射：map[string]string 把外部传入值映射到合法列名，映射不命中就用默认值，绝不直接拼接。

补充：LIKE 中的 % 和 _ 要转义；错误信息不要回显 SQL 细节给前端，防止辅助攻击者构造注入。', 'package main

import (
	"database/sql"
	"fmt"

	_ "github.com/go-sql-driver/mysql" // go get github.com/go-sql-driver/mysql
)

var db *sql.DB

// 正确：占位符参数化，驱动负责转义
func findUser(id int64) error {
	var name string
	return db.QueryRow("SELECT name FROM users WHERE id = ?", id).Scan(&name)
}

// 危险反例（不要这么做）：
// db.Query(fmt.Sprintf("SELECT name FROM users WHERE id = %d", id))

// 动态排序列：白名单映射
var sortColumns = map[string]string{
	"name":       "name",
	"created_at": "created_at",
}

func list(orderBy string) {
	col, ok := sortColumns[orderBy]
	if !ok {
		col = "created_at"
	}
	db.Query("SELECT id, name FROM users ORDER BY " + col) // col 只来自白名单
}

func main() { fmt.Println("use parameterized queries") }
', '安全', '', 176 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Go 防 SQL 注入');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'XSS 与输出转义', 'html/template 的上下文感知转义', 'html/template 会按上下文自动转义：同一变量出现在 HTML 文本、属性、JS、CSS、URL 中分别应用不同转义规则，远优于手写字符串拼接。

高危操作是主动绕过转义：template.HTML、template.JS 等「信任类型」会直接原样输出，除非内容绝对可控（如自己生成的静态片段），否则不要用。

纵深防御：富文本场景用 bluemonday 做白名单过滤；配置 CSP（Content-Security-Policy）响应头限制脚本来源，即使注入成功也难以执行；JSON API 正确设置 Content-Type 防浏览器嗅探成 HTML。', '', '安全', '', 177 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'XSS 与输出转义');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'CSRF 防护', 'SameSite 为主，Token 校验兜底', 'CSRF 利用浏览器自动携带 Cookie 的特性伪造已登录用户的请求。防御组合拳：SameSite Cookie 属性是浏览器层主力——Lax 起步（跨站 GET 导航可带，POST 不带），Strict 最严但影响外链体验。

关键操作叠加 CSRF Token：gorilla/csrf 中间件生成 token，表单隐藏字段或自定义 Header 携带，服务端校验一致性；校验自定义 Header（如 X-Requested-With）可作为辅助，因为跨站表单无法添加自定义头。

纯 Bearer Token 且不依赖 Cookie 的 API 天然免疫 CSRF，这也是前后端分离架构偏爱 token 的原因之一。', '', '安全', '', 178 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'CSRF 防护');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'securecookie 加密 Cookie', '签名加密的 Cookie 值编解码器', 'gorilla/securecookie 把任意数据编码、HMAC 签名（防篡改）、可选 AES 加密（防窥探）后写入 Cookie：Encode(name, value) 生成字符串，Decode 校验签名并解码，任何篡改都会返回错误。

两个密钥：hashKey 建议 32～64 字节随机串，blockKey 16/24/32 字节启用 AES 加密；都应用 GenerateRandomKey 生成并妥善保管。

适合「少量服务端状态」场景（记住我、会话 id），避免引入 Redis；多值会话直接用 gorilla/sessions，其 CookieStore 底层就是 securecookie。', '// go get github.com/gorilla/securecookie
package main

import (
	"fmt"

	"github.com/gorilla/securecookie"
)

func main() {
	// hashKey 签名防篡改，blockKey 加密防窥探（16/24/32 字节）
	s := securecookie.New(
		securecookie.GenerateRandomKey(64),
		securecookie.GenerateRandomKey(32),
	)
	values := map[string]string{"uid": "42", "role": "admin"}

	encoded, err := s.Encode("session", values)
	if err != nil {
		panic(err)
	}
	fmt.Println("cookie value:", encoded[:40], "...")

	decoded := map[string]string{}
	if err := s.Decode("session", encoded, &decoded); err != nil {
		fmt.Println("被篡改的 cookie 会在这里报错")
		return
	}
	fmt.Println(decoded["uid"], decoded["role"])
}
', '安全', '', 179 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'securecookie 加密 Cookie');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Cookie 属性与安全', 'HttpOnly、Secure、SameSite 三件套', 'Set-Cookie 关键属性：HttpOnly 禁止 JS 读取，防 XSS 窃取会话；Secure 仅 HTTPS 传输；SameSite=Lax/Strict 缓解 CSRF；Path/Domain 限定作用范围，Domain 不要放大到整个主域以免子站互相污染。

寿命控制：Max-Age/Expires 设置持久时间，不设则是会话 Cookie，浏览器关闭即失效。

Go 中 http.Cookie{SameSite: http.SameSiteLaxMode, HttpOnly: true, Secure: true} 一站配齐。注意单 Cookie 上限约 4KB，多 Cookie 还要考虑请求头总大小限制。', '', '安全', '', 180 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Cookie 属性与安全');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Session 管理方案', '内存、Cookie、Redis 与 JWT 的光谱', '方案光谱：内存 map——单实例演示可用，重启丢失、无法水平扩展；Cookie 存储（gorilla/sessions CookieStore）——免服务端存储但无法主动注销、有 4KB 限制。

Redis 集中存储是生产主流：session id 做 key，支持主动失效与多实例共享，用 go-redis 加序列化封装即可；JWT 无状态方案免存储，但注销与续期需要额外机制。

选型看三点：是否需要强制下线、实例数量、会话数据大小。无论哪种方案，登录成功后都要重新生成 session id，防会话固定攻击。', '', '安全', '', 181 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Session 管理方案');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'CORS 原理与配置', '预检请求与响应头是放行关键', '浏览器同源策略拦截跨源响应，CORS 是服务端通过响应头「放行」的机制，只约束浏览器，不防服务端直接调用，因此它不是安全边界而是协作协议。

简单请求（GET/POST 加表单类头）直接携带 Origin 发出，服务端回 Access-Control-Allow-Origin 匹配才放行；非简单请求（JSON body、自定义头）先发 OPTIONS 预检，通过后才发真实请求。

要点：带 Cookie 需 Access-Control-Allow-Credentials: true 且 Allow-Origin 不能为 *；预检结果用 Max-Age 缓存减少往返。', 'package main

import (
	"net/http"
)

// 手写 CORS 中间件（理解原理用；生产建议成熟库）
func cors(next http.Handler) http.Handler {
	allowed := map[string]bool{"https://a.com": true, "https://b.com": true}
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		origin := r.Header.Get("Origin")
		if allowed[origin] {
			w.Header().Set("Access-Control-Allow-Origin", origin) // 回显具体源
			w.Header().Set("Access-Control-Allow-Credentials", "true")
			w.Header().Set("Access-Control-Allow-Headers", "Content-Type, Authorization")
			w.Header().Set("Access-Control-Allow-Methods", "GET, POST, PUT, DELETE, OPTIONS")
			w.Header().Set("Access-Control-Max-Age", "43200")
		}
		if r.Method == http.MethodOptions { // 预检请求直接 204
			w.WriteHeader(http.StatusNoContent)
			return
		}
		next.ServeHTTP(w, r)
	})
}

func main() {
	mux := http.NewServeMux()
	mux.HandleFunc("/api", func(w http.ResponseWriter, r *http.Request) { w.Write([]byte("ok")) })
	http.ListenAndServe(":8080", cors(mux))
}
', '安全', '', 182 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'CORS 原理与配置');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'httputil 反向代理', '标准库 ReverseProxy 的三个钩子', 'net/http/httputil.ReverseProxy 是标准库反向代理：NewSingleHostReverseProxy(target) 一行即可转发，是写 API 网关、本地调试代理的起点。

三个可定制钩子：Director/Rewrite 改写请求（Go 1.20+ 推荐 Rewrite，自动清理 hop-by-hop 头并正确处理 X-Forwarded-*）；ModifyResponse 修改响应；ErrorHandler 定制上游故障时的行为。

流式响应（SSE）场景设置 FlushInterval 为 -1 立即刷新。代理默认自动追加 X-Forwarded-For，获取真实客户端 IP 时要从该头解析。', 'package main

import (
	"log"
	"net/http"
	"net/http/httputil"
	"net/url"
)

func main() {
	target, _ := url.Parse("http://127.0.0.1:9000")
	proxy := httputil.NewSingleHostReverseProxy(target)

	// Rewrite（Go 1.20+）比 Director 更安全：自动处理 hop-by-hop 头
	proxy.Rewrite = func(pr *httputil.ProxyRequest) {
		pr.SetURL(target)   // 设置目标 scheme/host 并拼接路径
		pr.Out.Host = target.Host
		pr.SetXForwarded()  // X-Forwarded-For/Host/Proto
	}
	proxy.ModifyResponse = func(resp *http.Response) error {
		resp.Header.Set("X-Proxied-By", "go-gateway")
		return nil
	}
	proxy.ErrorHandler = func(w http.ResponseWriter, r *http.Request, err error) {
		log.Println("upstream error:", err)
		http.Error(w, "bad gateway", http.StatusBadGateway)
	}
	log.Fatal(http.ListenAndServe(":8080", proxy))
}
', '网络', '', 183 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'httputil 反向代理');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '正向代理与 CONNECT', '明文转发与 HTTPS 隧道两种形态', '正向代理代表客户端访问目标：HTTP 明文请求的代理最简单——客户端把绝对 URI 发给代理，代理原样转发并回传响应。

HTTPS 则通过 CONNECT 方法建立隧道：代理回复 200 后变成纯粹的 TCP 字节转发器，内容端到端加密，代理无法窥探。Go 实现：判断 r.Method == http.MethodConnect 后 Hijack 连接，双向 io.Copy。

客户端侧出口代理用 http.Transport 的 Proxy 字段配置：ProxyURL 固定代理，ProxyFromEnvironment 读 HTTP_PROXY/HTTPS_PROXY 环境变量，企业网关与爬虫场景常用。', '', '网络', '', 184 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '正向代理与 CONNECT');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'net.Resolver 自定义 DNS', 'PreferGo 加指定 DNS 服务器', 'net.Resolver 可定制解析行为：PreferGo 强制使用纯 Go 解析器（绕过 cgo，行为跨平台一致且支持 context 取消）；Dial 字段可指定上游 DNS 服务器与协议，如连 223.5.5.5:53。

查询方法 LookupHost/LookupIP/LookupMX/LookupTXT 均接受 context，超时控制不再依赖系统 resolver 的黑盒行为。

实战用途：HTTP 客户端自定义 DNS——在 Transport 的 DialContext 里用自定义 resolver 解析后直连 IP，可实现内网 DNS、灰度引流与容灾切换。', 'package main

import (
	"context"
	"fmt"
	"net"
	"time"
)

func main() {
	// 纯 Go 解析器 + 指定 DNS 服务器
	r := &net.Resolver{
		PreferGo: true,
		Dial: func(ctx context.Context, network, address string) (net.Conn, error) {
			d := net.Dialer{Timeout: 3 * time.Second}
			return d.DialContext(ctx, "udp", "223.5.5.5:53") // 阿里 DNS
		},
	}
	ips, err := r.LookupHost(context.Background(), "example.com")
	fmt.Println(ips, err)

	// 把自定义 resolver 挂进 HTTP 客户端
	dialer := &net.Dialer{Timeout: 5 * time.Second, Resolver: r}
	_ = dialer // 赋给 http.Transport 的 DialContext 即可
}
', '网络', '', 185 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'net.Resolver 自定义 DNS');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'TCP 编程实战', 'Listener 加每连接一个 goroutine', 'net.Listen("tcp", ":9000") 得到 Listener，Accept 循环取出连接，为每个连接起一个 goroutine 处理——这是 Go 网络编程的自然模型，无需 epoll 手写事件循环。

读写纪律：io.ReadFull 保证读满指定字节；SetReadDeadline 防止对端假死导致 goroutine 永久阻塞；处理 io.EOF 区分正常断开与异常错误。

规模化注意：连接数爆炸时要加并发上限（semaphore 或限制 Accept 速率）；Listener 关闭后 Accept 返回错误，配合 context 实现优雅退出。', 'package main

import (
	"bufio"
	"fmt"
	"io"
	"net"
)

func main() {
	ln, err := net.Listen("tcp", ":9000")
	if err != nil {
		panic(err)
	}
	fmt.Println("echo server on :9000")
	for {
		conn, err := ln.Accept()
		if err != nil {
			return // listener 关闭
		}
		go handle(conn) // 每连接一个 goroutine
	}
}

func handle(conn net.Conn) {
	defer conn.Close()
	r := bufio.NewReader(conn)
	for {
		line, err := r.ReadString(''\n'') // 按分隔符拆消息
		if err == io.EOF {
			return
		}
		if err != nil {
			return
		}
		fmt.Fprintf(conn, "echo: %s", line)
	}
}
', '网络', '', 186 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'TCP 编程实战');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'UDP 编程实战', '数据报有边界但不可靠', 'UDP 无连接：net.ListenUDP 服务端收包，ReadFromUDP 返回数据与来源地址；客户端 net.DialUDP 或 WriteToUDP 直接发包，无需建立连接。

与 TCP 的本质差异：数据报有天然边界（不存在粘包问题），但可能丢失、重复、乱序。需要可靠性就自己实现序号+ACK+重传，或直接选用基于 UDP 的 QUIC、KCP。

尺寸纪律：单个数据报最大 64KB，但实际网络路径 MTU 通常 1500，建议载荷不超过 1400 字节避免 IP 分片带来的丢包放大。适用场景：DNS、心跳、内网服务发现、实时音视频。', '', '网络', '', 187 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'UDP 编程实战');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'TCP 粘包与拆包', '长度前缀是最通用的消息边界方案', 'TCP 是字节流协议：发送方多次 write 可能被合并成一个包，一次 write 也可能被拆成多个包到达，接收方必须自己界定消息边界，这就是粘包/拆包问题。

三种主流方案：定长消息（简单但浪费带宽）；特殊分隔符（如 \n，内容需要转义，Redis RESP 混用此思路）；长度前缀（4 字节大端长度 + body，最通用，protobuf/gRPC 帧都是这个思路）。

Go 实现：bufio.Reader + binary.Read 读长度头，io.ReadFull 读满 body，再按协议解码。io.ReadFull 保证读满或返回错误，天然处理拆包。', 'package main

import (
	"bufio"
	"encoding/binary"
	"fmt"
	"io"
)

// 长度前缀协议：4 字节大端长度 + body
func writeMsg(w io.Writer, body []byte) error {
	var head [4]byte
	binary.BigEndian.PutUint32(head[:], uint32(len(body)))
	if _, err := w.Write(head[:]); err != nil {
		return err
	}
	_, err := w.Write(body)
	return err
}

func readMsg(r *bufio.Reader) ([]byte, error) {
	var head [4]byte
	if _, err := io.ReadFull(r, head[:]); err != nil { // 读满 4 字节头
		return nil, err
	}
	n := binary.BigEndian.Uint32(head[:])
	if n > 1<<20 { // 防恶意超大包
		return nil, fmt.Errorf("message too large: %d", n)
	}
	body := make([]byte, n)
	_, err := io.ReadFull(r, body) // 读满 body，自动处理拆包
	return body, err
}

func main() {}
', '网络', '', 188 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'TCP 粘包与拆包');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'TCP 心跳与 KeepAlive', '内核保活不够，应用心跳才可靠', '两级保活机制：TCP 层 SetKeepAlive(true) + SetKeepAlivePeriod(30s) 让内核探测死连接，但默认周期很长（Linux 首次探测 7200 秒），且无法感知「连接活着但应用假死」的情况。

应用层心跳更可靠：客户端定时发送 ping 消息，服务端超过 N 个周期没收到任何数据（SetReadDeadline 超时）就判定连接死亡并关闭。WebSocket 用 ping/pong 控制帧，gRPC 有 keepalive.ClientParameters。

间隔选择要考虑 NAT：移动网络 NAT 映射几分钟就老化，心跳间隔要小于 NAT 超时（常用 30~60 秒），否则连接被运营商静默断开。', '', '网络', '', 189 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'TCP 心跳与 KeepAlive');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'netip 地址处理', '值类型 IP 取代 net.IP 切片', 'net/netip（Go 1.18+）取代老 net.IP：netip.ParseAddr 解析 IPv4/IPv6，返回的 Addr 是可比较的值类型，可直接做 map key、用 == 比较，比 net.IP 切片高效得多。

网段处理用 Prefix：netip.ParsePrefix("10.0.0.0/8")，Contains 判断 IP 归属，是 ACL、IP 白名单的标准写法。

其他实用方法：IsPrivate/IsLoopback 做地址分类；Unmap 把 IPv4-in-IPv6（::ffff:1.2.3.4）归一化为 IPv4；AddrFromSlice 与 net.IP 互转兼容老代码。', 'package main

import (
	"fmt"
	"net/netip"
)

func main() {
	addr, _ := netip.ParseAddr("192.168.1.10")
	fmt.Println(addr.IsPrivate(), addr.Is4()) // true true

	// 网段归属判断：ACL / IP 白名单
	prefix, _ := netip.ParsePrefix("10.0.0.0/8")
	fmt.Println(prefix.Contains(netip.MustParseAddr("10.1.2.3"))) // true

	// Addr 是可比较的值类型，可直接做 map key
	seen := map[netip.Addr]int{}
	seen[addr]++

	// IPv4-in-IPv6 归一化
	v6, _ := netip.ParseAddr("::ffff:192.168.1.10")
	fmt.Println(v6.Unmap() == addr) // true
}
', '网络', '', 190 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'netip 地址处理');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'net/url 解析与构建', '转义规则分路径段与查询两种', 'url.Parse 把 URL 拆成 Scheme/Host/Path/RawQuery/Fragment，Query() 返回 url.Values（本质是 map[string][]string，一个键可有多个值）。

构建 URL 用 url.Values{}.Encode()，自动按 key 排序并正确转义，避免手拼字符串的注入与转义遗漏。

转义细节：PathEscape 与 QueryEscape 规则不同——路径段保留更多字符，空格在 query 中编码为 + 而路径中是 %20。解析用户提供的 URL 要防 SSRF：校验 scheme 白名单，解析出 IP 后用 netip 判断是否内网地址。', 'package main

import (
	"fmt"
	"net/url"
)

func main() {
	// 解析
	u, _ := url.Parse("https://api.example.com:8443/v1/users?page=2&tag=go&lang=zh#top")
	fmt.Println(u.Scheme, u.Host, u.Path, u.Fragment)
	q := u.Query() // url.Values: map[string][]string
	fmt.Println(q.Get("page"), q["tag"])

	// 构建：Values.Encode 自动排序并转义
	v := url.Values{}
	v.Set("q", "golang 教程") // 自动百分号编码
	v.Add("tag", "web")
	v.Add("tag", "http")
	fmt.Println("https://example.com/search?" + v.Encode())

	// 路径段转义与查询转义规则不同
	fmt.Println(url.PathEscape("a/b"), url.QueryEscape("a b"))
}
', '网络', '', 191 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'net/url 解析与构建');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'net/smtp 发送邮件', '标准库一行发送纯文本邮件', '标准库 net/smtp 提供 smtp.SendMail(addr, auth, from, to, msg)：auth 用 smtp.PlainAuth("", user, pass, host) 构造，msg 是 RFC 822 格式字节串。

msg 需手写邮件头：From/To/Subject/MIME-Version/Content-Type。中文主题必须按 RFC 2047 编码为 =?UTF-8?B?<base64>?= 形式，否则乱码。

端口细节：587 端口走 STARTTLS 自动升级加密，465 是隐式 TLS 需 tls.Dial 后 smtp.NewClient 包装。标准库不支持附件与 multipart，复杂邮件用 gomail。', 'package main

import (
	"fmt"
	"log"
	"net/smtp"
)

func main() {
	auth := smtp.PlainAuth("", "bot@example.com", "password", "smtp.example.com")
	// 中文主题需 RFC 2047 编码：=?UTF-8?B?<base64>?=
	msg := []byte("From: bot@example.com\r\n" +
		"To: user@example.com\r\n" +
		"Subject: =?UTF-8?B?5L2g5aW977yM5YyX5Lqs77yB?=\r\n" +
		"MIME-Version: 1.0\r\n" +
		"Content-Type: text/plain; charset=utf-8\r\n\r\n" +
		"你好，这是一封测试邮件。")
	err := smtp.SendMail("smtp.example.com:587", auth, "bot@example.com", []string{"user@example.com"}, msg)
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println("sent")
}
', '工程', '', 192 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'net/smtp 发送邮件');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'gomail 富文本邮件', '附件、内嵌图片与连接复用', 'gopkg.in/gomail.v2 封装了 MIME 细节：m := gomail.NewMessage()，SetAddressHeader 支持带昵称的收发件人，SetBody("text/html", html) 发富文本，Attach 加附件，Embed 内嵌图片（HTML 里用 cid 引用）。

发送：Dialer{Host, Port, Username, Password} 连接，465 端口自动 TLS。批量发送用 d.Dial() 得到 Sender 复用连接，避免每封邮件一次握手。

生产建议：邮件走异步队列发送并配失败重试，SMTP 抖动不应阻塞业务请求；大量邮件注意 SPF/DKIM 配置防进垃圾箱。', '', '工程', '', 193 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'gomail 富文本邮件');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'html/template 深入', '上下文感知转义与模板组合', 'html/template 相比 text/template 的核心差异是上下文感知自动转义：同一变量在 HTML 文本、属性值、JS、CSS、URL 中分别应用不同转义规则，从机制上防 XSS。

模板语法：{{.Field}} 取值、{{range}} 遍历、{{if}}/{{with}} 条件、{{template "name" .}} 引用子模板、{{block}} 定义可覆盖块。ParseFiles/ParseGlob 加载文件，ExecuteTemplate 渲染指定模板。

工程要点：FuncMap 注册自定义函数（日期格式化等）且必须在 Parse 之前调用；模板解析一次全局复用，渲染是并发安全的。', 'package main

import (
	"html/template"
	"net/http"
	"time"
)

var tpl = template.Must(template.New("page").Funcs(template.FuncMap{
	"dateFmt": func(t time.Time) string { return t.Format("2006-01-02") },
}).Parse(`{{define "page"}}
<h1>{{.Title}}</h1>
<p>{{.Comment}}</p>
<p>date: {{dateFmt .Time}}</p>
{{range .Tags}}<span>{{.}}</span>{{end}}
{{end}}`))

func handler(w http.ResponseWriter, r *http.Request) {
	tpl.ExecuteTemplate(w, "page", map[string]any{
		"Title":   "Hello",
		"Comment": `<script>alert(1)</script>`, // 会被自动转义成文本
		"Time":    time.Now(),
		"Tags":    []string{"go", "web"},
	})
}

func main() {
	http.HandleFunc("/", handler)
	http.ListenAndServe(":8080", nil)
}
', 'Web', '', 194 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'html/template 深入');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'template 自定义函数与布局', 'block 覆盖实现统一页头页尾', '布局模式：base.tmpl 中定义 {{block "content" .}}...{{end}} 占位，各页面模板用 {{define "content"}} 提供实现，渲染时执行页面模板即得到完整页面，实现统一布局。

自定义函数用 Funcs(template.FuncMap{...}) 注册，必须在 Parse 之前调用，常用：upper/lower、日期格式化、字典取值、safeHTML（慎用）。

常见坑：所有页面 define 同名块会互相覆盖，正确做法是每页单独 template.New 并只 Parse 基础布局加当前页面两个文件；Gin 中 r.SetFuncMap + LoadHTMLGlob 是同款机制。', '', 'Web', '', 195 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'template 自定义函数与布局');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'go-i18n 国际化', 'Bundle 加 Localizer 的多语言方案', 'github.com/nicksnyder/go-i18n/v2 是事实标准：Bundle 加载各语言消息文件（active.en.toml、active.zh.toml），支持 TOML/JSON/YAML 格式。

每次请求按 Accept-Language 或用户偏好创建 Localizer，调用 Localize 取文案，支持 {{.Name}} 模板变量与基于 CLDR 的复数规则（one/other 等多形态）。

工程化：写中间件把 Localizer 注入 context；用 goi18n 命令从源码提取消息 ID、合并翻译文件；语言回退链（zh-TW → zh → en）由 Bundle 自动处理。', '', '工程', '', 196 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'go-i18n 国际化');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'BFF 模式实践', '为前端而生的聚合层', 'BFF（Backend for Frontend）为每类前端（Web/App/小程序）设独立后端聚合层：聚合多个微服务接口、按端裁剪字段、做协议转换与会话管理，让前端一次请求拿齐渲染所需数据。

价值：前端不关心服务拆分细节；弱网环境下减少请求往返；多端逻辑各自演进互不干扰。Go 写 BFF 常用 errgroup 并发调用多个下游，配合超时与降级控制。

代价同样明确：调用链多一层增加延迟与运维成本；多个 BFF 间逻辑可能重复。适合前端形态多、聚合需求重的团队，简单系统不必强上。', '', '微服务', '', 197 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'BFF 模式实践');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'API 网关落地要点', '横切能力下沉与自身高可用', '网关统一承载横切能力：认证鉴权、限流熔断、路由转发、协议转换、灰度发布、日志计量，业务服务得以专注领域逻辑。自建可用 Go 写（httputil.ReverseProxy + 中间件链），成熟方案有 Kong、APISIX、Higress。

关键设计点：路由配置热更新（不重启生效）；插件执行效率（网关是每请求必经路径，开销敏感）；控制面与数据面分离，配置下发与流量转发解耦。

网关自身是无状态多副本部署，且必须做自身限流与容量规划——它是流量的总入口，也是最集中的雪崩点。', '', '微服务', '', 198 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'API 网关落地要点');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'HTTP 缓存协商 ETag', '304 协商缓存省带宽', '协商缓存流程：服务端对资源计算 ETag（内容哈希或版本号）并随响应返回；客户端下次请求带 If-None-Match，服务端比对一致则回 304 Not Modified（无 body），带宽立省。

Last-Modified/If-Modified-Since 是旧方案，只有秒级精度；ETag 更精确，两者同时存在时 ETag 优先。强缓存（Cache-Control: max-age、immutable）连请求都不发，优先级高于协商缓存。

Go 里可用中间件对 GET 响应体算哈希比对；静态资源直接用 http.ServeContent，它自动处理 If-Modified-Since。ETag 注意用双引号包裹。', 'package main

import (
	"crypto/md5"
	"encoding/hex"
	"fmt"
	"net/http"
)

var content = []byte(`{"data":"hello world"}`)

func etagHandler(w http.ResponseWriter, r *http.Request) {
	sum := md5.Sum(content)
	etag := `"` + hex.EncodeToString(sum[:]) + `"` // 强 ETag 用双引号包裹
	if r.Header.Get("If-None-Match") == etag {
		w.WriteHeader(http.StatusNotModified) // 304：无 body，省带宽
		return
	}
	w.Header().Set("ETag", etag)
	w.Header().Set("Content-Type", "application/json")
	w.Write(content)
}

func main() {
	http.HandleFunc("/api/data", etagHandler)
	fmt.Println("curl -i http://localhost:8080/api/data")
	http.ListenAndServe(":8080", nil)
}
', '网络', '', 199 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'HTTP 缓存协商 ETag');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'gzip 压缩中间件', '文本响应体积立减六七成', 'JSON/HTML/JS 等文本响应 gzip 后体积减少 60%～80%。中间件逻辑：请求头 Accept-Encoding 含 gzip 时，包装 ResponseWriter 让 Write 走 gzip.Writer，并设置 Content-Encoding: gzip 与 Vary: Accept-Encoding（防缓存错乱）。

细节清单：删除 Content-Length（压缩后长度变化）；已是压缩格式的内容（图片、视频）跳过；小于 1KB 的响应不值得压；SSE 场景 flush 时要同步 gzip.Flush。

生产优化：gzip.Writer 用 sync.Pool 复用降低 GC 压力；也可在 nginx/网关层统一压缩。', 'package main

import (
	"compress/gzip"
	"net/http"
	"strings"
)

type gzipWriter struct {
	http.ResponseWriter
	w *gzip.Writer
}

func (g *gzipWriter) Write(b []byte) (int, error) { return g.w.Write(b) }

func gzipMiddleware(next http.Handler) http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		if !strings.Contains(r.Header.Get("Accept-Encoding"), "gzip") {
			next.ServeHTTP(w, r)
			return
		}
		w.Header().Set("Content-Encoding", "gzip")
		w.Header().Set("Vary", "Accept-Encoding") // 防缓存错发给不支持的客户端
		w.Header().Del("Content-Length")
		gz := gzip.NewWriter(w)
		defer gz.Close()
		next.ServeHTTP(&gzipWriter{w, gz}, r)
	})
}

func main() {
	mux := http.NewServeMux()
	mux.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		w.Write([]byte(strings.Repeat("compressible text ", 100)))
	})
	http.ListenAndServe(":8080", gzipMiddleware(mux))
}
', '网络', '', 200 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'gzip 压缩中间件');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'httptrace 追踪请求各阶段', '拆解 DNS、建连、TLS、首字节耗时', 'net/http/httptrace 在一次 HTTP 请求的各个阶段提供回调：DNSStart/DNSDone、ConnectStart/ConnectDone、TLSHandshakeStart/Done、GotFirstResponseByte，精确拆解「慢在哪一段」。

用法：httptrace.WithClientTrace(ctx, &httptrace.ClientTrace{...}) 挂到 request context 上，事件回调里记录时间戳做差值。

典型场景：排查「接口偶发慢」——是 DNS 抖动、建连排队、TLS 握手还是服务端处理慢。可封装成 RoundTripper 做全量调用的阶段耗时埋点。', '', '网络', '', 201 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'httptrace 追踪请求各阶段');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Range 请求与断点续传', '206 部分内容支撑视频拖动', '客户端发 Range: bytes=0-1023 请求部分内容，服务端支持则回 206 Partial Content 与 Content-Range: bytes 0-1023/总长；不支持回 200 全量；范围越界回 416。多段范围用 multipart/byteranges 返回。

http.ServeContent 自动处理 Range、If-Range、If-Modified-Since，静态文件与视频拖动播放直接用它即可，无需手写解析。

手写实现注意：Range 头有后缀形式 bytes=-500（最后 500 字节）；限制单请求 Range 段数防 DoS；配合 ETag 保证续传过程中文件未变化。', 'package main

import (
	"net/http"
	"os"
)

func main() {
	http.HandleFunc("/video", func(w http.ResponseWriter, r *http.Request) {
		f, err := os.Open("demo.mp4")
		if err != nil {
			http.NotFound(w, r)
			return
		}
		defer f.Close()
		st, _ := f.Stat()
		// ServeContent 自动处理 Range / If-Range / If-Modified-Since
		// 返回 206 Partial Content + Content-Range，浏览器视频拖动靠它
		http.ServeContent(w, r, "demo.mp4", st.ModTime(), f)
	})
	http.ListenAndServe(":8080", nil)
}
', '网络', '', 202 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Range 请求与断点续传');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'http.MaxBytesReader 限制请求体', '超限读取返回错误并回 413', '不限制请求体大小，恶意客户端可用超大 body 耗尽内存与磁盘。http.MaxBytesReader(w, r.Body, 1<<20) 包装后，读取超过上限返回错误，同时自动向客户端发送 413 Request Entity Too Large。

Gin 写法：c.Request.Body = http.MaxBytesReader(c.Writer, c.Request.Body, limit)，放在绑定之前。网关层（nginx client_max_body_size）统一限制，应用层仍建议保留。

注意：ParseMultipartForm 的 maxMemory 只是内存阈值，不是总量限制，文件上传必须另算总大小。', '', '安全', '', 203 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'http.MaxBytesReader 限制请求体');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'SSE 与 WebSocket 选型', '单向推送选 SSE，双向高频选 WS', 'SSE：单向服务器推送，基于普通 HTTP，浏览器自动重连、实现简单、对代理友好，适合通知、行情、日志流、AI 流式输出等「服务器说客户端听」的场景。

WebSocket：全双工、帧开销小，适合聊天、协同编辑、游戏等双向高频交互，但重连、心跳、鉴权续期都要自己实现，复杂度高一个量级。

选型看流量特征：只需要服务端推就选 SSE（简单可靠）；确需双向实时才上 WebSocket。注意 SSE 在 HTTP/1.1 下受浏览器单域 6 连接限制，多标签页场景建议 HTTP/2。', '', '网络', '', 204 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'SSE 与 WebSocket 选型');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'gRPC status 错误码', '用标准码语义表达失败', 'gRPC 错误用 google.rpc.Status 表达：服务端 status.Error(codes.NotFound, "user not found") 返回，客户端 status.FromError(err) 拆解 code 与 message。

标准码语义要遵守：InvalidArgument 参数错、Unauthenticated 未认证、NotFound 不存在、AlreadyExists 冲突、Unavailable 服务不可用（可重试）、Internal 内部错误。

字段级错误用 status.WithDetails 附带详情；经 grpc-gateway 转发时标准码自动映射为对应 HTTP 状态码，前后端错误处理天然对齐。', '', '微服务', '', 205 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'gRPC status 错误码');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'gRPC deadline 与超时传播', 'deadline 随调用链逐跳递减', 'gRPC 的 context 会携带 deadline 跨服务传播：客户端 context.WithTimeout 设 2 秒，服务端可从 ctx.Deadline() 读到剩余预算，整条调用链共享同一截止时间点，避免下游各自超时叠加造成级联等待。

服务端纪律：耗时操作前检查 ctx.Done()，及时响应取消；超时报 codes.DeadlineExceeded 而不是笼统的 Internal。

与重试配合时注意预算：retryPolicy 的重试也在同一 deadline 内消耗，入口定总预算、逐层预留网络开销，是链式调用的经验法则。', '', '微服务', '', 206 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'gRPC deadline 与超时传播');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'protojson 与 JSON 互转', 'protobuf 消息别用 encoding/json', 'protobuf 消息与 JSON 互转必须用 google.golang.org/protobuf/encoding/protojson，而不是 encoding/json：protojson 遵循官方 JSON 映射规范——字段名默认驼峰、enum 序列化为名字、int64 序列化为字符串、Timestamp 用 RFC3339。

常用选项：MarshalOptions{EmitUnpopulated: true} 输出零值字段（前端友好）、UseProtoNames: true 保留 snake_case 原名。

混用 encoding/json 的后果：int64 精度丢失、enum 变数字、字段名混乱，与其他语言序列化结果不一致。', '', '微服务', '', 207 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'protojson 与 JSON 互转');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'protobuf oneof 与 map', '多态消息与字典字段的表达', 'oneof 表示「多选一」字段组，序列化时只占其中一个，适合多态消息（如不同类型的推送事件）。生成 Go 代码是接口 + 各包装类型，用类型 switch 或 GetXxx() 访问，未设置时返回 nil。

map<K,V> 生成 Go map，key 只允许整数/string/bool；map 序列化不保证顺序，需要有序请用 repeated。

演进注意：oneof 成员不能单独废弃（只能整组 reserved）；map 与 repeated 嵌套 message 在线格式等价可互换，但对外 API 语义差异大，定稿前想清楚。', '', '微服务', '', 208 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'protobuf oneof 与 map');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'gRPC 连接管理', 'ClientConn 全局复用而非每次 Dial', 'grpc.Dial 建立的是逻辑连接（底层 HTTP/2 长连接），自动处理 TCP 重连与请求多路复用。ClientConn 应当全局复用、并发安全，每次调用都 Dial 是典型反模式（建连开销大且无法享受多路复用）。

目标串支持 scheme：dns:///host:port 走 DNS 解析，配合 resolver 机制可接注册中心实现客户端发现与负载均衡。

运维手段：connectivity 包监控连接状态（IDLE/READY/TRANSIENT_FAILURE）；WithBlock + 超时让启动时等待连接就绪；极少数超高 QPS 场景才考虑多 Conn 池化轮询。', '', '微服务', '', 209 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'gRPC 连接管理');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Argon2 密码哈希', '内存困难型 KDF 抗 GPU 破解', 'argon2id（golang.org/x/crypto/argon2）是内存困难型 KDF，计算时强制占用大量内存，使 GPU/ASIC 并行破解成本剧增，是 Password Hashing Competition 冠军，新系统推荐首选。

参数三要素：memory（如 64MB）、iterations（3 次）、parallelism（2 线程），输出 32 字节哈希，盐 16 字节随机。存储格式仿 PHC 标准：$argon2id$v=19$m=65536,t=3,p=2$salt$hash。

校验必须用 subtle.ConstantTimeCompare 做常量时间比较。注意内存参数意味着登录接口要防并发打爆内存。', '', '安全', '', 210 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Argon2 密码哈希');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'API HMAC 签名认证', '共享密钥签名防篡改防重放', '开放平台经典鉴权：双方共享 secret，客户端把「HTTP 方法 + 路径 + 排序后的参数 + 时间戳 + nonce」拼接待签名串，计算 HMAC-SHA256 放入 Header（如 X-Signature）。

服务端用同样算法重算比对——必须用 hmac.Equal 做常量时间比较；同时校验时间戳偏差（±5 分钟窗口）与 nonce 是否已使用（Redis 记录，窗口期内去重），双重防重放。

要点：GET 参数也要参与签名防篡改；HTTPS 之下 secret 本身不传输、只证明持有，安全性依赖 secret 保密与双方算法实现严格一致。', '', '安全', '', 211 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'API HMAC 签名认证');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '安全响应头配置', '一组 Header 构建纵深防御', '廉价而有效的安全响应头：X-Content-Type-Options: nosniff 防 MIME 嗅探；X-Frame-Options: DENY 防点击劫持；Content-Security-Policy 限制脚本来源，是 XSS 纵深防御核心。

其余：Strict-Transport-Security 强制浏览器走 HTTPS；Referrer-Policy 控制跳转时的来源泄露；Permissions-Policy 关闭不需要的浏览器能力（camera 等）。

工程做法：写一个统一中间件集中设置，一处配置全局生效；CSP 先上 Report-Only 模式收集违规报告，确认后再强制执行。', '', '安全', '', 212 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '安全响应头配置');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'WebSocket ping/pong 心跳', '控制帧保活与死亡判定', 'WebSocket 协议自带控制帧：服务端定期发送 Ping（opcode 9），浏览器收到自动回 Pong（opcode 10），前端 JS 无需任何代码参与，这是协议层送的保活机制。

gorilla/websocket 中的标准模式：写泵里用 ticker 定时发 PingMessage；读循环上 SetPongHandler 刷新读超时（SetReadDeadline），超过两个心跳周期没有任何消息就判定连接死亡并关闭。

间隔选择 20~30 秒兼顾 NAT 保活（移动网络映射老化快）与开销；主动断开时发送带状态码的关闭帧（1000 正常关闭、1001 端点离开），让对端干净退出。', '// go get github.com/gorilla/websocket
package main

import (
	"time"

	"github.com/gorilla/websocket"
)

// 典型写泵：业务消息与 ping 共用一个写 goroutine（连接不允许多 goroutine 并发写）
func writePump(conn *websocket.Conn, send <-chan []byte) {
	pingTicker := time.NewTicker(30 * time.Second)
	defer func() {
		pingTicker.Stop()
		conn.Close()
	}()
	for {
		select {
		case msg, ok := <-send:
			conn.SetWriteDeadline(time.Now().Add(10 * time.Second))
			if !ok { // 通道关闭：发送关闭帧后退出
				conn.WriteMessage(websocket.CloseMessage,
					websocket.FormatCloseMessage(websocket.CloseNormalClosure, ""))
				return
			}
			if err := conn.WriteMessage(websocket.TextMessage, msg); err != nil {
				return
			}
		case <-pingTicker.C: // 定时 ping，浏览器自动回 pong
			conn.SetWriteDeadline(time.Now().Add(10 * time.Second))
			if err := conn.WriteMessage(websocket.PingMessage, nil); err != nil {
				return
			}
		}
	}
}
', '网络', '', 213 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'WebSocket ping/pong 心跳');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '请求 ID 中间件与链路日志', '一个 ID 串起所有日志', '每个请求生成或透传唯一 ID：优先取网关注入的 X-Request-ID（保持全链路一致），否则用 uuid.NewString() 生成，写入响应头与 request context。

日志中间件把 request id、user id、path、耗时绑定进 zap 的 Fields（logger.With(...)），业务代码从 context 取出带字段的 logger 打日志，所有日志自动携带链路信息。

跨服务调用时把 ID 继续放入 HTTP Header 或 gRPC metadata 传递。这是排查线上问题最便宜的基础设施，配合 trace 系统效果更佳。', 'package main

import (
	"context"
	"log"
	"net/http"
	"time"

	"github.com/google/uuid" // go get github.com/google/uuid
)

type ctxKey string

const requestIDKey ctxKey = "requestID"

func requestID(next http.Handler) http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		id := r.Header.Get("X-Request-ID") // 优先透传网关注入的 ID
		if id == "" {
			id = uuid.NewString()
		}
		w.Header().Set("X-Request-ID", id)
		ctx := context.WithValue(r.Context(), requestIDKey, id)
		start := time.Now()
		next.ServeHTTP(w, r.WithContext(ctx))
		log.Printf("rid=%s %s %s %v", id, r.Method, r.URL.Path, time.Since(start))
	})
}

func handler(w http.ResponseWriter, r *http.Request) {
	log.Printf("rid=%v business log", r.Context().Value(requestIDKey))
	w.Write([]byte("ok"))
}

func main() {
	mux := http.NewServeMux()
	mux.HandleFunc("/", handler)
	http.ListenAndServe(":8080", requestID(mux))
}
', '工程', '', 214 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '请求 ID 中间件与链路日志');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'API 错误码与分页设计', '统一错误结构与两种分页范式', '错误响应统一结构 {code, message, details}：code 是业务码（如 10001），HTTP 状态码保持语义化，二者配合使用；message 面向开发者排查，用户提示由前端按 code 映射；details 放字段级校验错误数组。

分页两派：offset/limit 直观易懂，但深翻页性能差（OFFSET 百万级全扫描）且数据变动时会重复或漏数据；cursor 游标（WHERE id < cursor LIMIT n）稳定高效，是信息流场景的必备。

列表响应约定：offset 模式带 total；cursor 模式带 next_cursor 与 has_more，total 可省略（计数昂贵）。', '', '工程', '', 215 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'API 错误码与分页设计');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'GraphQL gqlgen 入门', 'schema 先行生成 Resolver 骨架', 'GraphQL 让客户端按需声明所需字段，解决 REST 的过度获取与不足获取问题，特别适合聚合型 BFF 与数据结构复杂的前端。

99designs/gqlgen 是契约先行方案：编写 schema.graphqls（type、Query、Mutation），gqlgen generate 生成 Go 模型、执行骨架与 Resolver 接口，业务只需实现 Resolver 方法，schema 与代码不会漂移。

经典陷阱与对策：关联字段逐条查询造成 N+1 问题，用 dataloaden 生成 DataLoader 批量合并；开放公网要限制查询深度与复杂度（extension 里有现成实现），防恶意深嵌套查询打爆服务。', '', '工程', '', 216 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'GraphQL gqlgen 入门');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'database/sql 连接池参数精调', '四个参数决定连接池行为与稳定性', 'sql.DB 本质是连接池，关键参数有四个：SetMaxOpenConns 限制最大打开连接数（默认 0 无限制，生产必设，防止打爆数据库 max_connections）；SetMaxIdleConns 控制空闲连接数，默认 2，过小会导致频繁建连。

SetConnMaxLifetime 设置连接最大存活时间，必须小于 MySQL 的 wait_timeout（默认 8 小时）和中间件（如 LB、ProxySQL）的空闲断开时间，否则会遇到 "invalid connection" 错误；SetConnMaxIdleTime 回收空闲过久的连接。

经验值：MaxOpenConns = 应用实例数 × 每实例连接数 ≤ 数据库 max_connections 的 80%；MySQL 建议 ConnMaxLifetime 设为 5 分钟以内。可用 db.Stats() 观察 InUse、Idle、WaitCount 判断池是否打满。', 'db, err := sql.Open("mysql", dsn)
if err != nil {
    log.Fatal(err)
}
db.SetMaxOpenConns(50)                 // 最大打开连接
db.SetMaxIdleConns(10)                 // 最大空闲连接
db.SetConnMaxLifetime(5 * time.Minute) // 连接最长存活
db.SetConnMaxIdleTime(1 * time.Minute) // 空闲连接回收

if err := db.Ping(); err != nil { // 验证连通性
    log.Fatal(err)
}
stats := db.Stats()
fmt.Println(stats.InUse, stats.Idle, stats.WaitCount)', '数据库', '', 217 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'database/sql 连接池参数精调');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'database/sql Prepare 预编译', 'Stmt 复用执行计划并防 SQL 注入', 'db.Prepare 会向数据库发送 SQL 模板并返回 *sql.Stmt，之后用不同参数多次执行（stmt.Query/Exec），避免重复解析与执行计划生成，高频小查询场景收益明显。

预编译同时是防 SQL 注入的根本手段：参数通过占位符（MySQL 用 ?，PostgreSQL 用 $1）传递，永远不要把用户输入用 fmt.Sprintf 拼进 SQL。

注意：Stmt 绑定创建它的连接，db.Prepare 得到的 Stmt 可在整个池上并发使用（database/sql 自动处理）；但在显式事务 tx 中要用 tx.Prepare，否则 Stmt 可能走池里其他连接而不在事务内。', '', '数据库', '', 218 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'database/sql Prepare 预编译');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'database/sql 事务 Tx 实战', 'Begin/Commit/Rollback 与常见坑', '事务通过 db.Begin 或 db.BeginTx(ctx, opts) 开启，得到 *sql.Tx；所有操作必须用 tx.Query/tx.Exec，若混用 db 则不在事务内。提交 tx.Commit，出错 tx.Rollback；惯用法是 defer 一个带 recover 判断的 Rollback，Commit 后 Rollback 返回 ErrTxDone 可忽略。

常见坑一：Rows 未关闭就提交，MySQL 驱动下可能报错或连接泄漏；坑二：事务内做耗时网络调用，长事务持锁导致连接池耗尽；坑三：忘了 Rollback 的分支让连接一直处于事务中。

事务内可用 tx.Stmt(stmt) 把预编译语句纳入当前事务。BeginTx 传入 ctx，ctx 取消时事务自动回滚，适合做超时控制。', 'tx, err := db.BeginTx(ctx, nil)
if err != nil {
    return err
}
defer func() {
    if p := recover(); p != nil {
        tx.Rollback()
        panic(p)
    } else if err != nil {
        tx.Rollback()
    }
}()

if _, err = tx.Exec("UPDATE accounts SET balance = balance - ? WHERE id = ?", 100, from); err != nil {
    return err
}
if _, err = tx.Exec("UPDATE accounts SET balance = balance + ? WHERE id = ?", 100, to); err != nil {
    return err
}
return tx.Commit()', '数据库', '', 219 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'database/sql 事务 Tx 实战');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'SQL 隔离级别与 Go 设置', '四级隔离在 BeginTx 中的指定方式', 'SQL 标准定义四级隔离：Read Uncommitted（脏读）、Read Committed（不可重复读）、Repeatable Read（幻读，MySQL InnoDB 默认）、Serializable（串行化）。级别越高并发越低，InnoDB 用 MVCC + next-key lock 在 RR 下基本解决幻读。

Go 中通过 sql.TxOptions 指定：db.BeginTx(ctx, &sql.TxOptions{Isolation: sql.LevelRepeatableRead})。可用级别是 sql.LevelDefault/LevelReadCommitted/LevelRepeatableRead/LevelSerializable 等，驱动不支持的级别会返回错误。

实践建议：绝大多数业务用数据库默认级别即可；需要可重复读快照（如导账、对账）显式指定 RR；Read Committed 在 PostgreSQL 上更常用。分布式场景不要指望单库隔离级别解决跨库一致性问题。', '', '数据库', '', 220 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'SQL 隔离级别与 Go 设置');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'database/sql Rows 遍历细节', 'Scan 目标、Null 类型与连接占用', 'rows.Next() 推进游标，rows.Scan 把当前行写入目标；Scan 的参数必须是指针，数量与 SELECT 列一一对应。NULL 值不能直接 Scan 进 string/int，要用 sql.NullString、sql.NullInt64 等，或 **string 这类双指针。

rows 在迭代期间一直占用一个池连接，必须 defer rows.Close()；迭代结束 Next 返回 false 时 Close 自动触发，但提前 break 不会，泄漏的 rows 会耗尽连接池。

遍历完要检查 rows.Err()，网络中断等错误不会体现在 Next 的返回值里。SELECT 列建议显式列出而不是 SELECT *，列顺序变化会导致 Scan 错位或报错。', 'rows, err := db.QueryContext(ctx, "SELECT id, name, email FROM users WHERE age > ?", 18)
if err != nil {
    return err
}
defer rows.Close()

for rows.Next() {
    var (
        id    int64
        name  string
        email sql.NullString // 允许 NULL
    )
    if err := rows.Scan(&id, &name, &email); err != nil {
        return err
    }
    if email.Valid {
        fmt.Println(id, name, email.String)
    }
}
return rows.Err() // 检查迭代中的错误', '数据库', '', 221 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'database/sql Rows 遍历细节');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sqlx StructScan 与 NamedQuery', '结构体映射与命名参数提升开发效率', 'sqlx 是 database/sql 的轻量增强：核心是 db.Select(&dest, query, args) 一次完成查询、遍历、Scan 到结构体切片，按字段的 db tag（或蛇形列名）映射；Get 用于单行。StructScan 则用于手动迭代 Rows 的场景。

NamedQuery/NamedExec 支持 :name 形式的命名参数，直接传结构体或 map，避免记忆占位符顺序，拼接 INSERT 多行时尤其好用。sqlx.In 可以把切片展开成 (?, ?, ?) 配合 Rebind 生成正确的占位符。

注意：db tag 缺失时默认按字段名小写匹配；嵌入结构体也支持。sqlx 不做连接池管理，池参数仍用 db.SetMaxOpenConns 等设置。', '// go get github.com/jmoiron/sqlx github.com/go-sql-driver/mysql
type User struct {
    ID    int64  `db:"id"`
    Name  string `db:"name"`
    Email string `db:"email"`
}

var users []User
err := db.Select(&users, "SELECT id, name, email FROM users WHERE age > ?", 18)

// 命名参数插入
u := User{Name: "tom", Email: "tom@x.com"}
res, err := db.NamedExec("INSERT INTO users (name, email) VALUES (:name, :email)", u)
id, _ := res.LastInsertId()
_ = id', '数据库', '', 222 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'sqlx StructScan 与 NamedQuery');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'GORM 模型定义与字段标签', 'gorm tag 控制列名类型与约束', 'GORM 模型默认约定：表名为结构体名蛇形复数（User → users），主键字段名为 ID。嵌入 gorm.Model 获得 ID、CreatedAt、UpdatedAt、DeletedAt 四个字段（DeletedAt 非空即软删除）。

常用 gorm tag：column 指定列名；type 指定数据库类型如 type:varchar(100)；size、precision、scale 控制长度与精度；not null、default:18 定义约束；primaryKey、autoIncrement 定义主键；embedded 嵌入结构体；serializer:json 让 slice/map 以 JSON 存列。

json tag 与 gorm tag 各司其职：json 控制 API 序列化，gorm 控制持久化。TableName() 方法可覆盖默认表名，实现自定义命名。', 'type User struct {
    ID        uint      `gorm:"primaryKey"`
    Name      string    `gorm:"column:name;type:varchar(64);not null;index"`
    Age       int       `gorm:"default:18"`
    Email     string    `gorm:"type:varchar(128);uniqueIndex"`
    Balance   float64   `gorm:"type:decimal(10,2);default:0"`
    Tags      []string  `gorm:"serializer:json"`
    CreatedAt time.Time
    UpdatedAt time.Time
}

func (User) TableName() string { return "biz_users" }', '数据库', '', 223 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'GORM 模型定义与字段标签');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'GORM HasOne 与 BelongsTo', '一对一关联的两种视角与外键方向', 'HasOne 表示「拥有者」一侧：User has one Profile，外键 profile.user_id 存在子表，定义在 User 上：Profile Profile `gorm:"foreignKey:UserID"`。BelongsTo 是反向视角，定义在子表上：User User `gorm:"foreignKey:UserID"`，外键在本人（Profile）这张表。

方向判断口诀：外键在哪张表，哪张表就是 BelongsTo 方。创建主记录时用 Session{FullSaveAssociations: true} 可级联插入关联；默认 Create 也会保存非零值的关联字段。

查询关联用 Preload("Profile") 或 Joins。注意 Association("Profile").Append/Replace/Delete 可在不加载主对象的情况下维护关联，适合局部更新。', '', '数据库', '', 224 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'GORM HasOne 与 BelongsTo');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'GORM HasMany 与 Many2Many', '一对多与多对多的关联定义', 'HasMany：User has many Orders，外键 orders.user_id 在子表，父结构体写 Orders []Order `gorm:"foreignKey:UserID"`。查询用 Preload("Orders") 一次性加载，或用 Association("Orders").Find(&orders) 分页查子集合。

Many2Many 通过中间表连接：User 与 Role 互相写 `gorm:"many2many:user_roles;"`，GORM 自动建 user_roles(user_id, role_id) 中间表。自定义中间表结构可建 JoinTable 模型并用 SetupJoinTable 注册，从而在中間表放 created_at 等额外字段。

Association 模式维护多对多：db.Model(&user).Association("Roles").Append(&role) 插入关联，Replace 全量替换，Delete 解除关联，Count 统计数量。', 'type Order struct {
    ID     uint
    UserID uint
    Amount float64
}

type User struct {
    ID     uint
    Name   string
    Orders []Order `gorm:"foreignKey:UserID"` // HasMany
}

type Role struct {
    ID    uint
    Name  string
    Users []User `gorm:"many2many:user_roles;"` // 多对多
}

db.Preload("Orders").First(&user, 1)
db.Model(&user).Association("Roles").Append(&Role{Name: "admin"})', '数据库', '', 225 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'GORM HasMany 与 Many2Many');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'GORM 预加载 Preload 详解', '解决 N+1 的条件预加载与嵌套加载', 'Preload 在查询主表后用一条 IN 查询加载关联，避免循环里逐个查的 N+1 问题。db.Preload("Orders").Find(&users) 对切片同样生效。

Preload 支持条件与列裁剪：db.Preload("Orders", "amount > ?", 100).Preload("Orders.Items").Find(&users)；嵌套用点号路径（Orders.Items），还可以传 func(db *gorm.DB) *gorm.DB 做排序分页等定制，例如 Preload("Orders", func(db *gorm.DB) *gorm.DB { return db.Order("amount DESC").Limit(3) })——注意 Limit 对预加载是全局条数而非每组条数，分组限量需手写子查询。

Joins("Profile") 是 JOIN 方式预加载，只产生一条 SQL 适合一对一；多对多/一对多用 Preload 更稳。深度嵌套（3 层以上）关注 IN 列表大小，必要时手动分批。', 'var users []User
err := db.
    Preload("Profile").
    Preload("Orders", "status = ?", "paid").
    Preload("Orders.Items").
    Preload("Roles", func(db *gorm.DB) *gorm.DB {
        return db.Order("roles.id DESC")
    }).
    Find(&users).Error

// 单层定制：只查需要的列
db.Preload("Orders", func(db *gorm.DB) *gorm.DB {
    return db.Select("id, user_id, amount")
}).Find(&users)', '数据库', '', 226 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'GORM 预加载 Preload 详解');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'GORM 复合索引设计', 'priority 控制复合索引列顺序', '复合索引遵循最左前缀原则，列顺序决定能否命中索引，应按「等值列在前、范围列在后、区分度高的靠前」设计。GORM 标签写法：多个字段标同名索引 index:idx_name,unique 即组成复合索引。

priority 控制复合索引中列的顺序：index:idx_user_status,priority:1 排在前面，priority:2 其次，默认 priority 为 10；数值越小越靠前。例如查询常按 user_id = ? AND status = ? AND created_at > ?，则建 index:(user_id, status, created_at) 且 created_at 放最后。

唯一约束用 uniqueIndex 同理组合。AutoMigrate 只增不改：修改索引定义后已有表不会自动重建索引，需手动 DROP INDEX 或用迁移工具处理。', 'type Order struct {
    ID        uint      `gorm:"primaryKey"`
    UserID    uint      `gorm:"index:idx_user_status_time,priority:1"`
    Status    string    `gorm:"index:idx_user_status_time,priority:2;size:20"`
    CreatedAt time.Time `gorm:"index:idx_user_status_time,priority:3"`
    OrderNo   string    `gorm:"uniqueIndex:uk_order_no;size:32"`
    TenantID  uint      `gorm:"uniqueIndex:uk_order_no"` // 租户内单号唯一
}

// 生成索引: idx_user_status_time(user_id, status, created_at)
// 唯一索引: uk_order_no(order_no, tenant_id)', '数据库', '', 227 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'GORM 复合索引设计');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'GORM 分页与 Count 优化', '大偏移分页的深坑与游标式替代', '常规分页：db.Model(&User{}).Where(...).Count(&total).Offset((page-1)*size).Limit(size).Find(&list)。注意 Count 和 Find 要用同一个 Model/Where 链，否则会串条件。

深分页（OFFSET 100000）性能差，因为 MySQL 要扫描并丢弃前 N 行。优化一：延迟关联，先 SELECT id ... LIMIT 再 JOIN 回表取全字段；优化二：游标分页（keyset pagination），WHERE id < lastID ORDER BY id DESC LIMIT n，配合前端「加载更多」，复杂度 O(1)。

Count 在大表上本身也慢，可以估算（information_schema 或缓存总数）、异步统计，或产品层面改成「是否有下一页」而省略精确总数。', '', '数据库', '', 228 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'GORM 分页与 Count 优化');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'GORM Joins 连表查询', '单条 SQL 完成关联并映射到扁平结构', 'Preload 是两条 SQL（主表 + IN 关联表），Joins 则生成一条带 JOIN 的 SQL，适合一对一关联且需要按关联表字段过滤/排序的场景，例如按部门名查员工：db.Joins("Department").Where("Department.name = ?", "研发").Find(&users)。

Joins 也能把结果扫进扁平结构体：Select("users.name, departments.name AS dept_name").Joins("LEFT JOIN departments ON ...").Scan(&rows)，配合自定义 Row 结构体的 gorm column tag。

多对多场景可用 Joins("JOIN user_roles ON ...") 手写 ON 条件。注意 Joins 预加载时 GORM 要求关联是 HasOne/BelongsTo；一对多强行 Joins 会导致主表行重复，需要 Distinct 或改用 Preload。', 'type User struct {
    ID         uint
    Name       string
    Department Department `gorm:"foreignKey:DeptID"`
    DeptID     uint
}

// 按关联表字段过滤，一条 SQL
var users []User
db.Joins("Department").
    Where("Department.name = ?", "研发").
    Where("users.age > ?", 25).
    Find(&users)

// 扫进扁平 DTO
type Row struct {
    Name     string `gorm:"column:name"`
    DeptName string `gorm:"column:dept_name"`
}
var rows []Row
db.Table("users").
    Select("users.name, d.name AS dept_name").
    Joins("LEFT JOIN departments d ON d.id = users.dept_id").
    Scan(&rows)', '数据库', '', 229 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'GORM Joins 连表查询');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'GORM AutoMigrate 迁移', '自动建表改表的边界与生产注意', 'db.AutoMigrate(&User{}, &Order{}) 会自动建表、补缺失的列、补缺失的索引，并在模型字段变长时修改列类型。它不会删除列、不会删索引、不会修改既有列类型以外的数据，因此相对安全，常放在程序启动或初始化插件时执行。

局限：无法表达「重命名列」「数据搬迁」「分步变更」等复杂迁移；并发多实例同时启动执行 AutoMigrate 可能产生 DDL 竞争（加分布式锁或用 INIT 命令单独跑）。

生产建议：AutoMigrate 适合开发期与小型项目；正式项目用 golang-migrate、goose 或 Atlas 做版本化迁移，把 DDL 变更纳入代码评审与发布流水线。', '', '数据库', '', 230 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'GORM AutoMigrate 迁移');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'go-redis 连接池与哨兵配置', 'PoolSize、超时与 Failover 关键参数', 'go-redis/v9 的 redis.NewClient 底层维护连接池：PoolSize 默认 GOMAXPROCS×10，高并发建议显式设置；PoolTimeout 是等连接的超时（默认 ReadTimeout+1s），池打满时请求在此排队；MinIdleConns 预热连接避免突发建连。

超时三件套：DialTimeout（建连，默认 5s）、ReadTimeout/WriteTimeout（默认 3s）。Redis 操作应一律带 ctx，ctx 超时会中断命令。

哨兵高可用用 redis.NewFailoverClient：传 MasterName 与 SentinelAddrs，客户端自动发现主节点并处理故障转移；集群模式用 NewClusterClient。启动后 Ping 验证，并用 client.PoolStats() 观察连接池命中情况。', '// go get github.com/redis/go-redis/v9
rdb := redis.NewClient(&redis.Options{
    Addr:         "127.0.0.1:6379",
    Password:     "",
    DB:           0,
    PoolSize:     100,
    MinIdleConns: 10,
    DialTimeout:  3 * time.Second,
    ReadTimeout:  2 * time.Second,
    WriteTimeout: 2 * time.Second,
    PoolTimeout:  4 * time.Second,
})

// 哨兵模式
failover := redis.NewFailoverClient(&redis.FailoverOptions{
    MasterName:    "mymaster",
    SentinelAddrs: []string{"10.0.0.1:26379", "10.0.0.2:26379"},
})
ctx := context.Background()
fmt.Println(rdb.Ping(ctx).Val(), failover.Ping(ctx).Val())', '数据库', '', 231 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'go-redis 连接池与哨兵配置');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'go-redis Pipeline 管道', '一次 RTT 发送多条命令提速批量操作', 'Pipeline 把多条命令打包一次网络往返发送，N 条命令从 N 个 RTT 降为 1 个，批量写入场景（导入、批量过期）性能提升可达一个数量级。用法：pipe := rdb.Pipeline()，连续 pipe.Set(...)，最后 pipe.Exec(ctx) 统一发送。

Exec 返回的 error 是第一条失败的命令错误；每个命令自己的结果要从入队时返回的 Cmd 对象上取（如 setCmd.Err()、getCmd.Val()）。注意 Pipeline 不保证原子性，中间某条失败不影响其他命令执行。

单次 Pipeline 不宜塞几万条命令，建议每 500~1000 条分批 Exec，避免大请求阻塞 Redis。纯顺序读批量也可用 Pipeline 合并。', 'ctx := context.Background()
pipe := rdb.Pipeline()

incr := make([]*redis.IntCmd, 0, 1000)
for i := 0; i < 1000; i++ {
    key := fmt.Sprintf("counter:%d", i)
    incr = append(incr, pipe.Incr(ctx, key))
    pipe.Expire(ctx, key, time.Hour)
}
if _, err := pipe.Exec(ctx); err != nil {
    log.Printf("pipeline exec: %v", err)
}
fmt.Println(incr[0].Val()) // 从各自 Cmd 取结果', '数据库', '', 232 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'go-redis Pipeline 管道');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'go-redis TxPipeline 事务', 'MULTI/EXEC 原子执行与 WATCH 乐观锁', 'TxPipeline 用 MULTI/EXEC 包裹命令，保证整组命令不被其他客户端插入执行，但 Redis 事务不回滚——某条命令失败其余仍执行，这点与关系型数据库不同。redis.Watch 则实现乐观锁：WATCH key 后如果被别的客户端修改，EXEC 返回 TxFailedErr，可重试。

典型用法是 redis.Watch(fn, keys...)：fn 内先 Get 读旧值，再 txf.TxPipelined 写入基于旧值计算的新值，冲突时整个 fn 重跑。计数、库存扣减的简单场景可用它替代 Lua。

需要「失败即全部不生效」的强原子语义时选 Lua 脚本而非 MULTI。TxPipeline 与 Watch 都可以在 ClusterClient 上使用，但要求 key 在同一 slot（hash tag 解决）。', '', '数据库', '', 233 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'go-redis TxPipeline 事务');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'go-redis Lua 脚本', 'Eval/ScriptRun 实现原子复合逻辑', 'Redis 执行 Lua 脚本是原子的：脚本执行期间不穿插其他命令，因此「先判断再写入」这类复合逻辑用脚本最稳妥，如限流（INCR+EXPIRE）、库存扣减、分布式锁释放（比对 value 再 DEL）。

go-redis 推荐用 redis.NewScript 封装：script.Run(ctx, rdb, keys, args...) 自动处理 EVALSHA 缓存与 NOSCRIPT 回退；sha1 预加载到 Redis，后续走 SHA 调用省带宽。KEYS 用 keys 参数传（集群模式要求同一 slot），普通参数放 args。

脚本要短、无阻塞、避免 keys 遍历；Redis 7 可用 FUNCTION 替代脚本做函数库管理。调试可用 SCRIPT LOAD + redis-cli --eval。', '// 限流脚本：窗口内最多 n 次
var limitScript = redis.NewScript(`
local current = redis.call("INCR", KEYS[1])
if current == 1 then
    redis.call("EXPIRE", KEYS[1], ARGV[1])
end
if current > tonumber(ARGV[2]) then
    return 0
end
return 1
`)

func Allow(ctx context.Context, rdb *redis.Client, key string, windowSec, limit int) (bool, error) {
    ok, err := limitScript.Run(ctx, rdb, []string{key}, windowSec, limit).Int()
    return ok == 1, err
}', '数据库', '', 234 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'go-redis Lua 脚本');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'go-redis 发布订阅', 'PubSub 通道订阅与模式匹配', 'Redis Pub/Sub 是轻量消息广播：Publish 发布，Subscribe 订阅频道，PSubscribe 用 glob 模式（如 news.*）批量订阅。消息不持久化，订阅者不在线就丢失，适合实时通知、配置广播，不适合可靠消息（那用 Stream/Kafka）。

go-redis 用法：pubsub := rdb.Subscribe(ctx, "chat")，ch := pubsub.Channel() 拿到消息 channel 循环消费；底层自动维护重连与重新订阅。Publish 返回收到消息的订阅者数量，可用于判断有无听众。

注意 Channel() 内部有缓冲与重连逻辑，不要直接读 pubsub.ReceiveMessage 与 Channel 混用。消息量大会受单连接限制，可按频道拆分多个 PubSub 连接。用完 pubsub.Close() 释放。', '', '数据库', '', 235 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'go-redis 发布订阅');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'go-redis Hash 结构实战', 'HSet/HGetAll 存对象与字段级更新', 'Hash 适合存对象：一个 key 下多个 field，比序列化整个 JSON 省空间且支持字段级读写。go-redis 的 HSet 可传 map、结构体（自动按 redis tag 或字段名小写编码）或多对 field/value。

读取：HGet 取单字段，HGetAll 取全部返回 map[string]string，HScan 大 hash 分批游标遍历避免阻塞。HIncrBy/HIncrByFloat 做字段级原子计数，HMGet 批量取指定字段。

注意事项：Hash 不支持给单个 field 设过期时间（Redis 7.4 起支持 HEXPIRE），过期只能整个 key 设置；field 很多（几十万级）时 HGetAll 会阻塞，改用 HScan 或拆 key。对象属性频繁部分更新时 Hash 明显优于 String+JSON。', 'ctx := context.Background()
key := "user:1001"

// 结构体写入（go-redis 自动编码）
err := rdb.HSet(ctx, key, map[string]any{
    "name": "tom", "age": 18, "city": "sh",
}).Err()
rdb.Expire(ctx, key, 24*time.Hour)

// 字段级操作
rdb.HIncrBy(ctx, key, "age", 1)
name, _ := rdb.HGet(ctx, key, "name").Result()
all, _ := rdb.HGetAll(ctx, key).Result() // map[name:tom age:19 city:sh]

// 大 Hash 游标遍历
iter := rdb.HScan(ctx, key, 0, "", 100).Iterator()
for iter.Next(ctx) {
    fmt.Println(iter.Val()) // field, value 交替出现
}', '数据库', '', 236 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'go-redis Hash 结构实战');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'go-redis ZSet 排行榜', 'ZINCRBY 与 ZREVRANGE 实现实时榜单', 'Sorted Set 的 member 唯一、score 可排序，天然适合排行榜：ZINCRBY 原子加分，ZREVRANGE/ZREVRANGEBYSCORE 取 TopN，ZREVRANK 查名次，ZSCORE 查分数。

实战技巧：分数相同要按时间排序时，把 score 编码为「积分×10^13 + (最大时间戳-当前时间戳)」保证同分先达者靠前；排行榜周期重置用 key 命名带周期（rank:daily:20261130）+ EXPIRE 自动清理。

大榜单用 ZREVRANGEBYSCORE 做分页，避免 ZRANGE 0 -1 全量拉取。ZPOPMIN/ZPOPMAX（或 go-redis 的 ZPopMin）可实现延时/优先级队列。集群下注意同一榜单是单 key，热点大 key 需评估。', 'ctx := context.Background()
key := "rank:daily"

rdb.ZIncrBy(ctx, key, 10, "user:1001") // 加分
rdb.Expire(ctx, key, 48*time.Hour)

// Top 10（带分数）
tops, _ := rdb.ZRevRangeWithScores(ctx, key, 0, 9).Result()
for _, z := range tops {
    fmt.Println(z.Member, z.Score)
}

// 我的名次与分数（0 基）
rank, _ := rdb.ZRevRank(ctx, key, "user:1001").Result()
score, _ := rdb.ZScore(ctx, key, "user:1001").Result()
fmt.Println(rank+1, score)', '数据库', '', 237 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'go-redis ZSet 排行榜');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Redis 缓存穿透击穿雪崩治理', '三大经典缓存问题的工程解法', '穿透：查询不存在的数据每次都打到 DB。解法：缓存空值（短 TTL 如 60s）、布隆过滤器前置拦截（RedisBloom 或本地布隆）、参数校验与限流。

击穿：热点 key 过期瞬间大量请求同时回源。解法：singleflight 合并回源（golang.org/x/sync/singleflight）、互斥锁重建（SETNX 抢锁，没抢到的短暂自旋读旧值）、热点 key 逻辑过期（不设物理 TTL，异步线程更新）。

雪崩：大量 key 同时过期或 Redis 宕机。解法：TTL 加随机抖动（如 300s±30s）、多级缓存（本地+Redis）、Redis 高可用 + 熔断降级。三者常组合出现，压测时重点观察回源 QPS。', '', '数据库', '', 238 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Redis 缓存穿透击穿雪崩治理');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'RedLock 红锁思想', '多主节点加锁的算法与争议', 'RedLock 是 antirez 提出的多 Redis 主节点分布式锁：客户端依次向 N（通常 5）个独立 master 发起 SET key uuid NX PX ttl，超过半数（≥N/2+1）成功且总耗时小于锁有效期才算加锁成功，实际有效期 = ttl − 加锁耗时；解锁时向所有节点发 Lua 删除脚本。

它解决单节点主从切换丢锁问题（锁写在旧主，故障转移后新主没有该 key），但 Martin Kleppmann 在《How to do distributed locking》中批评其依赖时钟单调性与网络延迟假设，GCP 暂停、时钟跳变都可能导致两个客户端同时持锁。

工程建议：效率类场景（防重复任务）用单节点 SET NX 足够；正确性要求极高的用 etcd/ZooKeeper 的租约与 fencing token；go-redis 生态可参考 redislock 库。', '', '数据库', '', 239 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'RedLock 红锁思想');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'mongo-driver CRUD 入门', '官方驱动的集合操作与 bson 标签', 'go get go.mongodb.org/mongo-driver/mongo。mongo.Connect 建立客户端（内部连接池，Client 线程安全应全局复用），Database.Collection 拿到集合后做 InsertOne/FindOne/UpdateOne/DeleteMany 等操作。

文档用 bson.D（有序，适合过滤器与更新）、bson.M（无序 map）、bson.A（数组）构造；结构体加 bson tag 映射字段，默认主键 _id 用 primitive.ObjectID。Find 返回 cursor，需迭代并 defer cursor.Close。

所有方法第一个参数是 context，务必传超时。FindOne 的 ErrNoDocuments 对应「不存在」，用 errors.Is(err, mongo.ErrNoDocuments) 判断。Update 注意 $set 与整文档替换的区别，upsert 用 options.Update().SetUpsert(true)。', '// go get go.mongodb.org/mongo-driver/mongo
type User struct {
    ID    primitive.ObjectID `bson:"_id,omitempty"`
    Name  string             `bson:"name"`
    Age   int                `bson:"age"`
    Tags  []string           `bson:"tags,omitempty"`
}

client, _ := mongo.Connect(ctx, options.Client().ApplyURI("mongodb://127.0.0.1:27017"))
coll := client.Database("app").Collection("users")

res, _ := coll.InsertOne(ctx, User{Name: "tom", Age: 18})

var u User
err := coll.FindOne(ctx, bson.M{"name": "tom"}).Decode(&u)
if errors.Is(err, mongo.ErrNoDocuments) { /* 不存在 */ }

coll.UpdateOne(ctx,
    bson.M{"name": "tom"},
    bson.M{"$set": bson.M{"age": 19}, "$inc": bson.M{"login": 1}})
_ = res', '数据库', '', 240 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'mongo-driver CRUD 入门');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'mongo-driver 聚合管道', 'Pipeline 分阶段统计与联表查询', 'MongoDB 聚合管道把文档依次经过 $match、$group、$sort、$project、$lookup 等阶段，一次查询完成统计报表。Go 中用 mongo.Pipeline{{{"$match", bson.M{...}}}, {{"$group", ...}}} 构造，每个阶段是 bson.D。

$group 的 _id 是分组键，累加器用 $sum/$avg/$max/$push；$lookup 实现左外联（类似 JOIN）；$unwind 展开数组字段。结果用 cursor.All(ctx, &dest) 解码到自定义结构体切片。

性能要点：$match 放最前可走索引，管道尽早缩小文档集；大结果集加 AllowDiskUse(true) 防内存超限；Explain 查看各阶段耗时。超过 16MB 的单文档/结果注意分批。', '', '数据库', '', 241 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'mongo-driver 聚合管道');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'ClickHouse Go 客户端', 'clickhouse-go 原生协议批量写入', 'ClickHouse 是列式 OLAP 数据库，适合日志、报表、用户行为分析等写多读少、大扫描场景。Go 客户端用 github.com/ClickHouse/clickhouse-go/v2，支持原生 TCP 协议（9000）与 HTTP（8123），原生协议性能更好。

写入核心是批量：conn.PrepareBatch(ctx, "INSERT INTO t")，循环 batch.Append(...) 攒几万行后 batch.Send()，切勿逐行 INSERT。查询用 conn.Query 迭代或 Select 直接扫到切片；conn.Exec 执行 DDL。

连接池 conn 是标准 database/sql 兼容接口（sql.Open("clickhouse", dsn)）也有原生接口（clickhouse.Open）。大结果集用 conn.Query 流式处理避免 OOM。注意 ClickHouse 不擅长高频单行更新与点查。', '', '数据库', '', 242 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'ClickHouse Go 客户端');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'go-elasticsearch 客户端', '官方 ES 客户端的索引与搜索写法', 'github.com/elastic/go-elasticsearch/v8 是官方客户端，低层 esapi 暴露每个 REST 端点，高层封装在 esutil（如 esutil.BulkIndexer 做批量写入，自动分批、并发、重试）。

客户端无状态，es, _ := elasticsearch.NewClient(cfg) 后通过 es.Search、es.Index、es.Bulk 等方法发请求；请求体是 io.Reader（JSON 字符串或结构体 Marshal），响应要自己 json.NewDecoder(res.Body).Decode。

要点：响应必须关闭 Body；res.IsError() 判断 HTTP 层错误；批量写用 BulkIndexer 而不是循环单条；查询 DSL 建议用结构体或 bytes.Buffer 构造避免字符串拼接错误。版本要跟 ES 服务端主版本对齐。', '', '数据库', '', 243 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'go-elasticsearch 客户端');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sarama 生产者实战', '同步/异步生产者与分区器选择', 'github.com/IBM/sarama 是老牌 Kafka 客户端。生产者分两种：SyncProducer 阻塞等 ack，可靠但慢，适合低量关键消息；AsyncProducer 走内部 channel 批量发送，吞吐高，需要消费 Successes/Errors 两个 channel。

Config 关键点：Producer.RequiredAcks = WaitForAll（ISR 全确认）、Producer.Retry.Max、Idempotent = true 开启幂等（防重试重复）、Partitioner 选 NewHashPartitioner（按 key 哈希保序）或 NewRoundRobinPartitioner（均匀打散）。

消息构造 sarama.ProducerMessage{Topic, Key: sarama.StringEncoder(k), Value: ...}。Key 相同的消息进同一分区从而保序。关闭时先 AsyncClose 再 drain 错误 channel，避免丢消息。', '// go get github.com/IBM/sarama
cfg := sarama.NewConfig()
cfg.Producer.RequiredAcks = sarama.WaitForAll
cfg.Producer.Retry.Max = 5
cfg.Producer.Return.Successes = true
cfg.Producer.Partitioner = sarama.NewHashPartitioner // 按 key 保序
cfg.Producer.Idempotent = true
cfg.Net.MaxOpenRequests = 1 // 幂等要求

p, err := sarama.NewSyncProducer([]string{"127.0.0.1:9092"}, cfg)
if err != nil {
    return err
}
defer p.Close()

msg := &sarama.ProducerMessage{
    Topic: "orders",
    Key:   sarama.StringEncoder("order-1001"),
    Value: sarama.StringEncoder(`{"amount":99}`),
}
partition, offset, err := p.SendMessage(msg)
fmt.Println(partition, offset, err)', '中间件', '', 244 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'sarama 生产者实战');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sarama 消费者组实战', 'ConsumerGroupHandler 与位点提交', 'Kafka 消费通过 Consumer Group 实现分区级负载均衡：组内每个分区只被一个消费者实例消费，实例增减触发 Rebalance 重新分配。sarama 的消费入口是 consumerGroup.Consume(ctx, topics, handler)，Rebalance 后需要重新调用 Consume，因此外层要 for 循环。

handler 实现 sarama.ConsumerGroupHandler 三方法：Setup（分配完成）、Cleanup（Rebalance 前）、ConsumeClaim（真正消费，循环 session.Claims() 读消息）。ConsumeClaim 返回 nil 才会提交位点，session.MarkMessage(msg, "") 标记已消费。

要点：处理慢会触发 Rebalance（max.poll.interval.ms 默认 5min），批量拉取后应尽快处理或异步化；位点提交是批量的，崩溃可能重复消费，业务必须幂等；手动控制提交节奏可减少重复。', '', '中间件', '', 245 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'sarama 消费者组实战');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'franz-go Kafka 客户端', '高性能新一代客户端的简洁 API', 'github.com/twmb/franz-go 是性能优于 sarama 的新一代 Kafka 客户端，API 简洁：kgo.NewClient(kgo.SeedBrokers(...), kgo.ConsumeTopics("t"), kgo.ConsumerGroup("g")) 一个 Client 同时支持生产与消费。

生产：client.Produce(ctx, &kgo.Record{Topic: "t", Key: k, Value: v}, callback)，默认批量+linger 聚合吞吐高，kgo.RequiredAcks(kgo.AllISRAcks()) 保证可靠。消费：pollFetches 拉取后遍历 fetches.EachPartition/EachRecord，kgo.CommitRecords 手动提交位点。

默认开启幂等生产者，配合事务（kgo.TransactionalID）可实现精确一次语义。自动位点提交默认开启，关键业务建议禁掉（kgo.DisableAutoCommit）改手动提交。内存占用与 GC 压力比 sarama 小很多。', '', '中间件', '', 246 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'franz-go Kafka 客户端');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'RabbitMQ amqp091 收发消息', '连接信道模型与可靠投递', 'github.com/rabbitmq/amqp091-go 是官方维护的 AMQP 客户端。模型：Connection（TCP 长连接）→ Channel（轻量复用通道，非线程安全，每 goroutine 一个）→ Exchange（路由）→ Queue（存储）。消息流：producer → exchange →（binding）→ queue → consumer。

可靠投递三件套：发送端 channel.Confirm(false) 开启发布确认等 broker ack；队列与交换器用 Durable=true 持久化，消息 DeliveryMode=2（Persistent）落盘；消费端手动 Ack（autoAck=false），处理成功才 msg.Ack(false)，失败可 Nack 重投或进死信。

注意 amqp091 的连接会断，需要监听 NotifyClose 并自动重连；channel.Qos(prefetchCount, 0, false) 控制消费端预取数量防止压垮消费者。', '// go get github.com/rabbitmq/amqp091-go
conn, err := amqp091.Dial("amqp://guest:guest@127.0.0.1:5672/")
if err != nil {
    return err
}
defer conn.Close()
ch, _ := conn.Channel()
defer ch.Close()

q, _ := ch.QueueDeclare("tasks", true, false, false, false, nil)
ch.Confirm(false) // 开启发布确认

ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
defer cancel()
confirm, err := ch.PublishWithDeferredConfirmWithContext(ctx, "", q.Name, false, false,
    amqp091.Publishing{
        ContentType:  "application/json",
        DeliveryMode: amqp091.Persistent,
        Body:         []byte(`{"job":"resize"}`),
    })
if err != nil {
    return err
}
ok, _ := confirm.Wait() // 等待 broker 确认
fmt.Println("confirmed:", ok)', '中间件', '', 247 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'RabbitMQ amqp091 收发消息');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'RabbitMQ 死信队列', 'DLX 处理失败消息与毒消息', '死信（Dead Letter）指被拒绝（Nack requeue=false）、TTL 过期、队列超长而丢弃的消息。给业务队列声明时通过 x-dead-letter-exchange 参数绑定一个死信交换器，死信会被路由到死信队列存储，供人工排查或延迟重试。

声明方式：QueueDeclare 的 args 传 amqp091.Table{"x-dead-letter-exchange": "dlx", "x-dead-letter-routing-key": "task.fail"}；消费端处理失败时 msg.Nack(false, false)（不重回队列）消息即进入 DLX。

典型拓扑：work.queue →（失败 N 次）→ dlx → fail.queue，配合 x-delivery-limit 参数可限制重投次数。死信消息带 x-death 头记录死亡原因与次数，排查时很有用。毒消息（解析必崩的消息）应直接进死信而不是无限重投。', '// 业务队列绑定死信交换器
ch.ExchangeDeclare("dlx", "direct", true, false, false, false, nil)
ch.QueueDeclare("task.fail", true, false, false, false, nil)
ch.QueueBind("task.fail", "task.fail", "dlx", false, nil)

q, _ := ch.QueueDeclare("task", true, false, false, false,
    amqp091.Table{
        "x-dead-letter-exchange":    "dlx",
        "x-dead-letter-routing-key": "task.fail",
        "x-delivery-limit":          int32(3), // 最多重投 3 次
    })
_ = q

// 消费失败且不重回队列 → 进入死信
msgs, _ := ch.Consume(q.Name, "", false, false, false, false, nil)
for msg := range msgs {
    if err := handle(msg.Body); err != nil {
        msg.Nack(false, false) // 进 DLX
        continue
    }
    msg.Ack(false)
}', '中间件', '', 248 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'RabbitMQ 死信队列');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'RabbitMQ 延迟队列方案', 'TTL+死信与延迟插件两条路线', '方案一（免插件）：利用「消息 TTL + 死信转发」。建一个无消费者的 delay 队列，消息设 expiration（如 30 分钟）并绑定 DLX；TTL 到期后消息成为死信被转发到真实队列消费，从而实现延迟投递。缺点：整个队列级 TTL 时队头阻塞（不同过期时间的消息排在后面要等队头），建议按固定档位建多个延迟队列（30s/5m/30m）。

方案二（插件）：rabbitmq-delayed-message-exchange 插件，声明 x-delayed-message 类型交换器，发消息时带头 x-delay=毫秒数，broker 到期后路由，灵活无队头阻塞，但需要安装插件。

Go 端用法与普通消息一致，只是 Publish 的 Expiration 字段或 Headers 不同。订单超时关单、自动确认收货是典型场景。', '', '中间件', '', 249 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'RabbitMQ 延迟队列方案');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'RabbitMQ 手动 Ack 与重试', '消费确认的粒度与重投策略', 'autoAck=true 时 broker 投递即删除消息，消费者宕机就丢消息；生产必须 autoAck=false，处理成功后 msg.Ack(false)。Ack 的 multiple=true 表示批量确认该 deliveryTag 之前所有消息，可提升吞吐但要小心误确认。

失败处理分级：临时故障（网络抖动、下游超时）msg.Nack(false, true) 重回队列稍后重试；确定性失败（参数错误、毒消息）msg.Nack(false, false) 进死信队列，避免无限循环。重回队列的消息会立刻再投递，无间隔重试可能打爆下游，可自己加退避（先 sleep 或转发到延迟队列）。

配合 channel.Qos(10, 0, false) 限制预取，单机消费能力与 prefetch 成正比。优雅停机时先停止拉新消息，处理完在途消息再关闭 channel。', '', '中间件', '', 250 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'RabbitMQ 手动 Ack 与重试');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Kafka 顺序消息与分区键', '同 Key 同分区实现局部有序', 'Kafka 只保证单分区内有序，全局有序只能靠单分区（牺牲吞吐）。正确姿势是业务分片有序：把需要保序的消息（如同一订单的状态变更）用相同 Key，分区器按键哈希（murmur2）路由到同一分区，天然有序。

生产者侧要点：max.in.flight.requests.per.connection 设为 1（或开启幂等后由 broker 保证）防止重试导致乱序；sarama 用 NewHashPartitioner、franz-go 默认 murmur2 均与 Java 客户端一致。

消费侧单分区内按 offset 顺序处理即可；但并发消费（开 goroutine 处理）会打破顺序，需要按 key 再分发到固定 worker。扩容分区会改变 key→分区映射，存量 key 顺序断裂，规划分区数要留余量。', '', '中间件', '', 251 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Kafka 顺序消息与分区键');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'NATS JetStream 持久化', '流式存储、消费位点与至少一次', 'NATS Core 是内存级 pub/sub（At-most-once），JetStream 在其上提供持久化流：消息写入 Stream（按 Subject 过滤），Consumer 维护消费位点，支持 At-least-once 投递、回放、多副本。

Go 用法（nats.go）：nc, _ := nats.Connect(url)，js, _ := nc.JetStream()，js.AddStream(&nats.StreamConfig{Name: "ORDERS", Subjects: []string{"orders.*"}}) 建流；js.Publish("orders.created", data) 发送；js.Subscribe("orders.*", handler, nats.Durable("worker"), nats.ManualAck()) 消费，msg.Ack() 确认。

关键配置：StreamConfig.Retention 选 LimitsPolicy（默认）/WorkQueuePolicy（消费即删）/InterestPolicy；AckWait 控制未确认重投时间；MaxDeliver 限制重投次数。适合轻量事件总线，吞吐不及 Kafka 但延迟低、运维简单。', '// go get github.com/nats-io/nats.go
nc, err := nats.Connect(nats.DefaultURL)
if err != nil {
    return err
}
defer nc.Close()
js, _ := nc.JetStream()

_, err = js.AddStream(&nats.StreamConfig{
    Name:     "ORDERS",
    Subjects: []string{"orders.*"},
    MaxAge:   7 * 24 * time.Hour,
})

ack, err := js.Publish("orders.created", []byte(`{"id":1}`))
fmt.Println(ack.Sequence, err)

sub, _ := js.SubscribeSync("orders.*", nats.Durable("worker"), nats.ManualAck())
for {
    msg, err := sub.NextMsg(5 * time.Second)
    if err != nil {
        continue
    }
    fmt.Println(string(msg.Data))
    msg.Ack()
}', '中间件', '', 252 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'NATS JetStream 持久化');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'etcd KV 读写', 'clientv3 的 Put/Get/Delete 与事务', 'go get go.etcd.io/etcd/client/v3。clientv3.New 建立连接（Endpoints 列表、DialTimeout），所有 KV 操作带 context。Put 写键值并可 Attach Lease；Get 支持 WithPrefix 前缀扫描、WithLimit、WithSort；Delete 同理。

Compare-And-Swap 用 clientv3.Txn：If(Compare(ModRevision(key), "=", rev)).Then(OpPut...).Else(OpGet...) 实现条件更新，是分布式锁与选主的基石。

特性： etcd 强一致（Raft），读默认走线性一致读，WithSerializable 可读本地副本换性能；每次写产生全局递增 Revision，可用于增量同步与 Watch 断点续传。操作要设置超时 ctx，etcd 抖动时避免 goroutine 堆积。', '// go get go.etcd.io/etcd/client/v3
cli, err := clientv3.New(clientv3.Config{
    Endpoints:   []string{"127.0.0.1:2379"},
    DialTimeout: 3 * time.Second,
})
if err != nil {
    return err
}
defer cli.Close()

ctx, cancel := context.WithTimeout(context.Background(), 2*time.Second)
defer cancel()

_, err = cli.Put(ctx, "/config/db/host", "10.0.0.8")
resp, err := cli.Get(ctx, "/config/", clientv3.WithPrefix())
for _, kv := range resp.Kvs {
    fmt.Printf("%s=%s rev=%d\n", kv.Key, kv.Value, kv.ModRevision)
}

// CAS：仅当版本未变时更新
txnResp, err := cli.Txn(ctx).
    If(clientv3.Compare(clientv3.ModRevision("/config/db/host"), "=", resp.Header.Revision)).
    Then(clientv3.OpPut("/config/db/host", "10.0.0.9")).
    Commit()
fmt.Println("cas success:", txnResp.Succeeded, err)', '中间件', '', 253 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'etcd KV 读写');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'etcd Watch 监听变更', 'Watch 流与断线重连续传', 'cli.Watch(ctx, key, WithPrefix()) 返回事件 channel，服务端推送 PUT/DELETE 事件，常用于配置下发、服务发现。事件带 Kv.ModRevision，记录最近处理的 revision，断线后用 WithRev(lastRev+1) 续传，避免丢事件。

channel 关闭的常见原因：网络断开、compaction（历史版本被压缩，返回 ErrCompacted）。处理：捕获 watcher 错误后重新建立 Watch，并从 lastRevision+1 继续；compacted 说明落后太多，需要全量 Get 重建本地缓存再 Watch。

实践中先 Get 全量再 Watch（用 Get 返回的 Header.Revision 作为起点），保证无缝衔接。每个 Watch 是一个长连接流，客户端内部自动复用与重连，但业务层仍需处理 channel 关闭。', '', '中间件', '', 254 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'etcd Watch 监听变更');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'etcd 租约 KeepAlive', 'Lease 实现临时键与存活感知', 'Lease（租约）是带 TTL 的合约，把 key Attach 到 lease 上，租约过期或被撤销时 key 自动删除。典型用途：服务注册（实例存活即 key 存在）、分布式锁、Leader 选举。

用法：lease, _ := cli.Grant(ctx, 10)（10 秒 TTL），cli.Put(ctx, key, val, clientv3.WithLease(lease.ID)) 绑定；cli.KeepAlive(ctx, lease.ID) 返回 channel，client 自动周期续租，channel 关闭说明续租失败（网络分区或 lease 已过期），业务应认为「自己已失去身份」并做降级处理。

注意 KeepAlive 的 ctx 取消会停止续租；TTL 选择权衡故障发现速度与网络开销（常用 5~15 秒）。也可 KeepAliveOnce 手动续一次。撤销用 cli.Revoke，key 立即删除。', '// 服务注册：租约内 key 存在即实例存活
lease, err := cli.Grant(ctx, 10) // 10s TTL
if err != nil {
    return err
}
key := "/services/api/10.0.0.1:8080"
_, err = cli.Put(ctx, key, "v1.2.3", clientv3.WithLease(lease.ID))

keepAliveCh, err := cli.KeepAlive(ctx, lease.ID)
if err != nil {
    return err
}
go func() {
    for ka := range keepAliveCh {
        log.Printf("lease renewed, ttl=%d", ka.TTL)
    }
    // channel 关闭 = 失去租约，应下线或退出
    log.Fatal("lost lease, shutting down")
}()', '中间件', '', 255 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'etcd 租约 KeepAlive');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'etcd 选主与分布式锁', 'concurrency 包一行实现 Leader Election', 'etcd 官方 concurrency 包封装了分布式原语：concurrency.NewSession(cli, WithTTL(10)) 基于 Lease 建会话，NewElection(session, "/election") 实现选主——竞选者 Procampaign(ctx, val) 阻塞直到当选，Leader 掉线（session 过期）后其他人自动接管。

Campaign 返回的 Leadership 可读取现任 Leader 信息；Resign 主动让位。底层原理：每个竞选者在 prefix 下创建带 lease 的顺序临时 key，revision 最小者当选，其他人 Watch 前一个 key，链式唤醒，避免惊群。

同包的 Mutex 是分布式锁：mu.Lock(ctx) 抢锁，mu.Unlock 释放，同样基于顺序 key 保证公平性。相比 SETNX 方案，etcd 锁带 session 存活检测，持锁者宕机自动释放，正确性更强。', '', '中间件', '', 256 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'etcd 选主与分布式锁');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Viper 多格式与远程配置', 'JSON/YAML/TOML 解析与 etcd 远程源', 'viper 支持 JSON、YAML、TOML、HCL、envfile、Java properties 等格式：SetConfigFile 显式指定文件，或 SetConfigName + SetConfigType + AddConfigPath 自动搜索。ReadInConfig 读取，MergeInConfig 叠加合并多个文件（后者覆盖前者），适合 default.yaml + prod.yaml 分层。

远程配置中心：viper.AddRemoteProvider("etcd3", "127.0.0.1:2379", "/config/app") 后 ReadRemoteConfig 拉取，WatchRemoteConfig 监听变更（需导入对应 remote 包）。这在不引第三方配置中心 SDK 时很实用。

Get 家族按类型取：GetString/GetInt/GetDuration/GetStringSlice/GetStringMap，Unmarshal 到结构体需配合 mapstructure tag。IsSet 判断键是否存在，AllSettings 导出全量 map。', '', '工程', '', 257 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Viper 多格式与远程配置');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'envconfig 环境变量映射', 'kelseyhightower/envconfig 一行加载环境', 'github.com/kelseyhightower/envconfig 把环境变量直接解析进结构体：envconfig.Process("myapp", &cfg) 按「前缀_字段名大写蛇形」匹配，如 MyAppServerAddr 对应 MYAPP_SERVERADDR；嵌套结构体逐级拼接前缀。

字段 tag 定制：envconfig:"DB_HOST" 指定变量名，default:"3306" 给默认值，required:"true" 缺失即报错，ignored:"true" 跳过。支持 time.Duration、[]string（逗号分隔）、自定义 Decoder 接口解析复杂类型。

相比 viper 它零依赖、行为可预测，特别适合容器环境十二要素应用。常见组合：默认值写结构体 default tag，环境变量覆盖，Secrets 走 K8s Secret 注入环境变量。', '// go get github.com/kelseyhightower/envconfig
type Config struct {
    Debug    bool          `envconfig:"DEBUG" default:"false"`
    HTTPAddr string        `envconfig:"HTTP_ADDR" default:":8080"`
    DBDSN    string        `envconfig:"DB_DSN" required:"true"`
    Timeout  time.Duration `envconfig:"TIMEOUT" default:"5s"`
    Origins  []string      `envconfig:"CORS_ORIGINS"`
}

var cfg Config
if err := envconfig.Process("myapp", &cfg); err != nil {
    log.Fatal(err)
}
// MYAPP_DEBUG=true MYAPP_DB_DSN="root:pw@tcp(127.0.0.1:3306)/app"
fmt.Printf("%+v\n", cfg)', '工程', '', 258 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'envconfig 环境变量映射');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'zap SugaredLogger 与字段', '高性能结构化日志的两套 API', 'zap 提供两套 API：Logger 用强类型字段 zap.String("uid", id)、zap.Int、zap.Error(err)，零反射最快；SugaredLogger 支持 printf 风格（Infow/Infof），易用略慢。互换：logger.Sugar() 与 sugar.Desugar()。

生产初始化用 zap.NewProduction()（JSON 输出、INFO 级别），开发用 zap.NewDevelopment()（彩色控制台）。zap.NewProductionConfig() 可细调 EncoderConfig：时间格式、级别颜色、调用栈开关。

加字段的最佳实践：用 logger.With(zap.String("trace_id", tid)) 派生子 logger 贯穿一次请求，避免每行重复传。zap.L() 与 zap.ReplaceGlobals 管理全局 logger。字段值避免大对象，zap.Any 走反射较慢，热路径用具体类型字段。', '// go get go.uber.org/zap
logger, _ := zap.NewProduction()
defer logger.Sync()

logger.Info("user login",
    zap.Uint64("uid", 1001),
    zap.String("ip", "1.2.3.4"),
    zap.Duration("cost", 35*time.Millisecond),
    zap.Error(err),
)

sugar := logger.Sugar()
sugar.Infof("order %s paid, amount=%.2f", orderID, amount)
sugar.Infow("cache miss",
    "key", key,
    "ttl", ttl,
)

// 请求级子 logger
reqLogger := logger.With(zap.String("trace_id", tid))
reqLogger.Info("query done")', '可观测', '', 259 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'zap SugaredLogger 与字段');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'zap 动态调整日志级别', 'AtomicLevel 运行时改级别不重启动', 'zap.AtomicLevel 是并发安全的级别开关：cfg.Level = zap.NewAtomicLevelAt(zap.InfoLevel) 初始化后，运行期调用 atomicLevel.SetLevel(zap.DebugLevel) 立即生效，所有引用该 level 的 logger 同步变化，无需重启进程。

典型应用：提供一个 /debug/loglevel?level=debug 的管理接口（记得加权限），线上排查问题时临时开 Debug，查完调回 Info。也可监听配置中心（etcd Watch）联动修改。

注意 zap.NewExample/NewDevelopment 内部已用 AtomicLevel，可直接 l.Core() 或自己持有引用。配合 lumberjack 切割，一套配置搞定输出、级别、落盘三要素。', '', '可观测', '', 260 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'zap 动态调整日志级别');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'lumberjack 日志切割', '按大小滚动、保留份数与压缩归档', 'gopkg.in/natefinch/lumberjack.v2 实现日志文件按大小滚动：Filename 当前文件，MaxSize（MB）达到即切割，MaxBackups 保留旧文件份数，MaxAge（天）自动清理，Compress 用 gzip 压缩归档，LocalTime 让文件名用本地时间。

它不区分日志级别也不按时间切割（切割发生在写入超限时），需要按天切割或多级别分文件时，配合 zapcore.NewTee 或多 core 组合。文件名带时间戳是切割瞬间生成的备份名，当前写入始终是 Filename。

lumberjack.Logger 实现了 io.Writer，可直接塞给 zapcore.AddSync。注意多进程写同一文件不支持（无锁），容器里建议输出 stdout 由采集端处理，落盘方案留给虚机部署。', '', '可观测', '', 261 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'lumberjack 日志切割');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'logrus 结构化日志', 'Fields/Hook 体系与生态插件', 'sirupsen/logrus 以 WithFields(logrus.Fields{...}) 链式附加字段著称，支持 JSONFormatter（生产）与 TextFormatter（开发彩色），SetLevel/SetOutput/SetReportCaller 控制行为。

Hook 机制是其特色：实现 logrus.Hook 接口（Levels() + Fire(*Entry)）把日志旁路发送到 ES、Loki、Sentry 或本地文件（logrus-hooks 生态有 file-rotatelogs 按天切割），一个 Entry 可同时触发多个 Hook。

性能上 logrus 比 zap 慢数倍（反射多），超高 QPS 热路径建议 zap；但中小项目与 CLI 工具中 logrus 的易用性和生态仍具吸引力。Entry 可复用：log.WithField("mod", "pay") 派生子 entry 在模块内传递。', '', '可观测', '', 262 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'logrus 结构化日志');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'slog 自定义 Handler', '标准库结构化日志的扩展点', 'log/slog（Go 1.21+）通过 Handler 接口解耦日志记录与输出：内置 TextHandler（键值文本）与 JSONHandler（JSON），slog.NewJSONHandler(os.Stdout, &slog.HandlerOptions{Level: slog.LevelInfo, AddSource: true}) 即可用。

自定义 Handler 实现 Enabled/Handle/WithAttrs/WithGroup 四方法，典型场景：按级别分文件、日志脱敏（Handle 里改写 attrs）、附加 trace id（从 context 取）。WithAttrs/WithGroup 要求预绑定字段，性能关键路径上 slog 与 zap 差距不大。

slog 还支持 LogValuer 自定义类型的日志呈现、NewLogLogger 把 slog 桥接给标准 log 包、SetDefault 让旧代码的 log.Println 也走 slog。零依赖是它在基础库里替代 zap 的最大理由。', '', '可观测', '', 263 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'slog 自定义 Handler');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '日志规范与采样', '级别约定、字段标准与高频日志降载', '级别约定：DEBUG 仅开发排查，INFO 关键业务事件（创建订单、支付成功），WARN 可自愈的异常（重试成功、降级触发），ERROR 需要人工介入的失败。生产默认 INFO，严禁在循环里打 DEBUG/INFO 大对象。

字段标准：必带 timestamp（ISO8601）、level、service、version、trace_id、caller；错误日志必带 error 与堆栈（zap 的 Stacktrace 或 %+v）；敏感字段（手机号、身份证、token）脱敏后再输出，写入前统一过 mask 函数。

降载手段：高频路径用采样（zapcore.NewSamplerWithOptions 每秒前 N 条全量、之后按比例保留）、限流（速率限制器包裹 logger）、异步落盘。日志即成本：一条 1KB 的日志在百万 QPS 下就是 GB 级流量，字段要克制。', '', '可观测', '', 264 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '日志规范与采样');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'urfave/cli 快速上手', '轻量 CLI 库的命令与标志定义', 'github.com/urfave/cli/v3 是除 Cobra 外最流行的 CLI 库，API 比 Cobra 更轻：app := &cli.Command{Name, Usage, Commands: []*cli.Command{...}}，每个命令有 Flags 与 Action，app.Run(ctx, os.Args) 启动。

Flags 类型丰富：StringFlag、IntFlag、BoolFlag、DurationFlag、StringSliceFlag，支持 EnvVars 自动从环境变量取值、Required 必填校验、DefaultText 展示。命令内通过 cmd.String("name") 取值。

与 Cobra 的选择：urfave/cli 样板代码少、适合中小工具；Cobra 的子命令树、自动生成文档、completion 更完整，适合 kubectl 级大型 CLI。两者都支持 flag 解析与 help 自动生成，团队统一一种即可。', '', '工程', '', 265 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'urfave/cli 快速上手');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'wire ProviderSet 组织', '大规模项目中的依赖集分组复用', 'wire 的 ProviderSet 是把一组 provider 打包复用的单元：wire.NewSet(NewUserRepo, NewUserService, ...) 声明，注入器用 wire.Build(AppSet, RepoSet) 组合。项目变大后按层组织：RepoSet、ServiceSet、HandlerSet，再在 wire.go 汇总。

进阶技巧：wire.Bind(new(UserService), new(*userService)) 绑定接口与实现，注入点只依赖接口；wire.Value 注入常量配置；wire.InterfaceValue 提供接口的默认实现；cleanup 函数（返回 (T, func(), error)）处理关闭逻辑，wire 自动生成逆序清理。

多 injector：同一 wire.go 可写多个 Build 函数（如 InitApp、InitWorker）共享 ProviderSet。生成失败常见原因：循环依赖、缺少 provider、同一类型提供两次，错误信息会明确指出缺哪个类型。', '//go:build wireinject

package app

import (
    "github.com/google/wire"
)

var RepoSet = wire.NewSet(
    NewUserRepo,
    wire.Bind(new(UserRepo), new(*userRepo)),
)

var ServiceSet = wire.NewSet(NewUserService)
var HandlerSet = wire.NewSet(NewUserHandler)

func InitApp(dsn string) (*App, func(), error) {
    wire.Build(
        RepoSet, ServiceSet, HandlerSet,
        NewDB,  // func(dsn string) (*sql.DB, func(), error)
        NewApp,
    )
    return nil, nil, nil
}

// 生成: wire gen ./app → wire_gen.go', '工程', '', 266 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'wire ProviderSet 组织');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'fx 运行时依赖注入', 'uber/fx 的生命周期与模块化', 'uber/fx 是运行时 DI + 生命周期管理框架：fx.New(fx.Provide(NewDB, NewServer), fx.Invoke(registerRoutes)) 构建应用，app.Run() 启动并阻塞。与 wire 的编译期生成不同，fx 靠反射在启动时解析依赖图，错误在运行时才暴露。

生命周期是核心卖点：fx.Hook{OnStart, OnStop} 让组件注册启动/关闭逻辑，app 收到信号后按依赖逆序优雅关闭，天然解决 HTTP 服务、DB 连接的启停顺序问题。

模块化用 fx.Module("name", fx.Provide(...)) 分组并隔离命名空间；fx.Supply 注入现成值；fx.Annotate 处理接口绑定与参数命名。uber 生态的 fxevent 可把 fx 日志接到 zap。适合中大型服务，小工具用 wire 或手写更轻。', '', '工程', '', 267 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'fx 运行时依赖注入');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'robfig/cron 定时任务', 'cron 表达式、秒级支持与防重叠', 'github.com/robfig/cron/v3 是 Go 最常用的 cron 库：c := cron.New() 默认 5 段表达式（分 时 日 月 周），cron.New(cron.WithSeconds()) 支持 6 段秒级；AddFunc("*/5 * * * *", job) 或 AddJob 注册，c.Start() 后台运行，c.Stop() 返回 context 等任务跑完。

实用 Option：WithLocation(time.FixedZone("CST", 8*3600)) 固定时区避免容器 UTC 坑；WithChain(cron.SkipIfStillRunning(logger)) 上次没跑完就跳过本次（防重叠），DelayIfStillRunning 则排队等待。

表达式速查：@every 1m30s 间隔型，@hourly/@daily 快捷型，0 3 * * * 每天 3 点。多实例部署必须加分布式锁或选主，否则任务重复执行；失败重试与监控告警要在 job 内部自己实现。', '// go get github.com/robfig/cron/v3
c := cron.New(
    cron.WithSeconds(),
    cron.WithLocation(time.Local),
    cron.WithChain(cron.SkipIfStillRunning(cron.DefaultLogger)),
)

id, err := c.AddFunc("0 0 3 * * *", func() { // 每天 03:00:00
    if err := cleanExpiredOrders(); err != nil {
        log.Println("clean job:", err)
    }
})
fmt.Println("job id:", id, err)

c.AddFunc("@every 30s", heartbeat)
c.Start()

// 优雅停止：等待运行中的任务完成
ctx := c.Stop()
<-ctx.Done()', '工程', '', 268 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'robfig/cron 定时任务');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '定时任务分布式防重', '多实例下任务只跑一次的三类方案', '多副本部署时同一时刻只有一个实例应执行任务。方案一：数据库/MySQL 锁表或 GET_LOCK，任务开始 SELECT GET_LOCK(''job_x'', 0)，拿不到就跳过，简单但依赖 DB。

方案二：Redis SET NX PX 抢锁，抢到执行并设过期（防持锁者宕机死锁），执行完比对 value 后 Lua 删除。注意锁 TTL 要大于任务最长耗时，或用看门狗续期（参考 redisson 思路）。

方案三：选主（etcd Campaign / K8s Lease），只有 Leader 注册 cron，彻底无竞争，适合任务多的系统。通用原则：任务本身仍要幂等（防锁失效时的重复执行），关键任务记录执行日志表（job_name + 计划时间唯一索引）兜底。', '', '工程', '', 269 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '定时任务分布式防重');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'asynq 队列权重与并发', '多队列优先级调度与并发控制', 'hibiken/asynq 基于 Redis 的任务队列。Server 端 Queues 配置队列权重：map[string]int{"critical": 6, "default": 3, "low": 1}，asynq 按权重比例拉取任务，critical 队列优先被消费；Concurrency 控制总并发 worker 数。

任务侧可指定队列与参数：asynq.NewTask("email:send", payload, asynq.Queue("critical"), asynq.MaxRetry(5), asynq.Timeout(30*time.Second), asynq.Unique(time.Hour))。Unique 在 TTL 内去重，防止重复入队。

asynqmon 是官方 Web UI，可看队列积压、重试、归档任务。单机队列是 Redis key，天然跨实例共享，多实例部署自动分担消费。延迟任务用 ProcessAt/ProcessIn，定时任务用 Scheduler 注册 cronspec。', '// go get github.com/hibiken/asynq
srv := asynq.NewServer(
    asynq.RedisClientOpt{Addr: "127.0.0.1:6379"},
    asynq.Config{
        Concurrency: 20,
        Queues: map[string]int{
            "critical": 6,
            "default":  3,
            "low":      1,
        },
    },
)

mux := asynq.NewServeMux()
mux.HandleFunc("email:send", func(ctx context.Context, t *asynq.Task) error {
    var p EmailPayload
    if err := json.Unmarshal(t.Payload(), &p); err != nil {
        return err
    }
    return sendEmail(p)
})

log.Fatal(srv.Run(mux))', '中间件', '', 270 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'asynq 队列权重与并发');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'asynq 任务重试与死信', 'Retry 策略、错误分类与归档处理', '任务 handler 返回 error 即触发重试，默认最多 25 次、指数退避；用 asynq.MaxRetry(n) 覆盖。区分错误类型很关键：返回 asynq.SkipRetry 包装的错误（fmt.Errorf("bad payload: %w", asynq.SkipRetry)）直接放弃进归档，参数错误不该重试；asynq.IsFailure(err) 类业务错误正常重试。

重试耗尽的任务进入 archived 状态（死信），可在 asynqmon 里手动重跑或删除，也可用 Inspector API 编程处理：inspector.ListArchivedTasks、RunTask 重新入队。生产建议给 archived 任务配告警。

其他实用选项：asynq.Timeout 超时中断、asynq.Deadline 截止时间、asynq.Retention 成功后保留时长（便于排查）。ctx 取消时 handler 应尽快返回，asynq 会标记重试。', '', '中间件', '', 271 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'asynq 任务重试与死信');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'excelize 读写 Excel', 'xlsx 的单元格读写与样式设置', 'github.com/xuri/excelize/v2 是纯 Go 的 Excel 库（需 Go 1.16+，不依赖 Office）。读：excelize.OpenFile 后 GetRows(sheet) 一次拿全部行，GetCellValue 取单格，Rows(sheet) 迭代器逐行省内存。

写：NewFile() 建工作簿，SetCellValue("Sheet1", "A1", v) 写值（自动识别数字、时间、字符串），SetSheetName 改名，SaveAs 保存。时间单元格记得用 SetCellStyle 配时间格式，否则显示为数字。

样式：NewStyle 定义字体加粗、填充色、边框、对齐、数字格式，SetCellStyle 应用到一个区域；SetColWidth、AddTable（带筛选的表格）、MergeCell 常用。注意坐标是 A1 风格字符串，大量写入时用流式 API（见下条）避免内存暴涨。', '// go get github.com/xuri/excelize/v2
f := excelize.NewFile()
defer f.Close()
sheet := "Sheet1"

f.SetCellValue(sheet, "A1", "姓名")
f.SetCellValue(sheet, "B1", "入职日期")
f.SetCellValue(sheet, "A2", "张三")
f.SetCellValue(sheet, "B2", time.Now())

style, _ := f.NewStyle(&excelize.Style{
    Font:      &excelize.Font{Bold: true, Color: "FFFFFF"},
    Fill:      excelize.Fill{Type: "pattern", Color: []string{"4472C4"}, Pattern: 1},
    Alignment: &excelize.Alignment{Horizontal: "center"},
})
f.SetCellStyle(sheet, "A1", "B1", style)
f.SetColWidth(sheet, "A", "B", 16)

if err := f.SaveAs("report.xlsx"); err != nil {
    log.Fatal(err)
}

// 读
rf, _ := excelize.OpenFile("report.xlsx")
rows, _ := rf.GetRows(sheet)
for _, row := range rows {
    fmt.Println(row)
}', '工程', '', 272 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'excelize 读写 Excel');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'excelize 流式导出大表', 'StreamWriter 边查边写防 OOM', 'GetRows/SetCellValue 会把整个工作表加载进内存，导出几十万行时内存爆炸。流式方案：f.NewSheet + sw, _ := f.NewStreamWriter(sheet)，循环 sw.SetRow("A"+strconv.Itoa(i), []interface{}{...}) 逐行写，最后 sw.Flush() 落盘。SetRow 必须用递增行号且写过不能回头改。

导出模式：DB 用 LIMIT/OFFSET 或游标分批查 5000 行 → 转换 → SetRow，边查边写，内存恒定。写到 http.ResponseWriter 可直接提供下载：f.Write(w) 或 sw.Flush 后 f.WriteTo(w)，记得设置 Content-Type 与 Content-Disposition 头。

上限注意：xlsx 单表最多 1,048,576 行；读大文件也用 Rows 迭代器（rows.Next() / rows.Columns()）流式消费。', '', '工程', '', 273 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'excelize 流式导出大表');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'gofpdf 生成 PDF', '纯 Go 生成发票与报表 PDF', 'github.com/jung-kurt/gofpdf 是纯 Go 的 PDF 生成库（无需 CGO/外部依赖）：pdf := gofpdf.New("P", "mm", "A4", "")，AddPage、SetFont、Cell/MultiCell 排版，OutputFileAndClose 或 Output(io.Writer) 输出。

中文支持是常见坑：内置字体不含中文，必须 AddUTF8Font("noto", "", "NotoSansSC.ttf") 加载 TTF 字体文件后用 SetFont("noto", "", 12)。表格靠循环 Cell + 手动算坐标，没有现成表格组件。

替代方案：gofpdf 停更但稳定够用；需要 HTML 转 PDF 用 wkhtmltopdf 的 Go 绑定或 chromedp 调无头 Chrome；复杂排版报表可考虑 signintech/gofpdf 分支或 maroto（基于 gofpdf 的高层表格封装）。', '', '工程', '', 274 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'gofpdf 生成 PDF');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Go 生成 Word 文档', 'docx 模板填充与纯 Go 生成思路', 'docx 本质是 zip 包里的 XML，纯 Go 生成有两条路：一是 unioffice（github.com/unidoc/unioffice，注意商用 license）从零创建段落、表格、图片；二是「模板法」——用 Word 做好模板，把要替换的文字写成 {{name}} 占位符，Go 解压 docx 后字符串替换再打包，适合合同、证明类固定格式文档。

模板法的关键坑：Word 会把一个占位符拆进多个 <w:t> 节点（拼写检查导致），替换前要先合并相邻 run 或保证占位符连续输入；推荐用现成库如 fumiama/go-docx 或 nguyenthenguyen/docx 处理这些细节。

选型建议：格式要求高的对外文档用模板法；程序生成的内部报表优先 PDF/Excel；批量套打（如证书）用 docx 模板 + 循环填充再转 PDF（libreoffice --headless 转换）。', '', '工程', '', 275 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Go 生成 Word 文档');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'colly 爬虫框架', '回调式爬虫的调度、并发与限速', 'github.com/gocolly/colly/v2 用回调驱动爬虫：c := colly.NewCollector()，c.OnHTML("a[href]", func(e *colly.HTMLElement) {...}) 按 CSS 选择器提取并 e.Request.Visit(href) 跟进链接，c.OnRequest/OnResponse/OnError 钩子记录与重试，c.Visit(start) 启动。

并发与礼貌爬取：c.Limit(&colly.LimitRule{DomainGlob: "*", Parallelism: 4, Delay: time.Second}) 限制单域并发与间隔，避免打挂目标站；Async: true 开异步模式（配合 c.Wait()）。AllowDomains 白名单、DisallowURLFilters 黑名单控制范围。

工程细节：设置 UserAgent 伪装；c.OnError 里 429/5xx 可重新 Visit 重试；深度控制用 e.Request.Ctx 传 depth 计数；数据落库放 OnHTML 回调里异步做。遵守 robots 协议与目标站条款。', '// go get github.com/gocolly/colly/v2
c := colly.NewCollector(
    colly.AllowDomains("example.com"),
    colly.Async(true),
    colly.UserAgent("mybot/1.0"),
)

c.Limit(&colly.LimitRule{
    DomainGlob:  "*",
    Parallelism: 4,
    Delay:       500 * time.Millisecond,
})

c.OnHTML("div.item", func(e *colly.HTMLElement) {
    fmt.Println(e.ChildText("h2"), e.ChildAttr("a", "href"))
    e.Request.Visit(e.ChildAttr("a", "href")) // 跟进
})

c.OnError(func(r *colly.Response, err error) {
    log.Println("err:", r.StatusCode, err)
})

c.Visit("https://example.com/list")
c.Wait() // 等异步任务全部完成', '工程', '', 276 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'colly 爬虫框架');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'goquery HTML 解析', 'jQuery 风格的 DOM 查询与提取', 'github.com/PuerkitoMe/goquery 把 HTML 解析成可链式查询的文档，API 几乎照搬 jQuery：goquery.NewDocumentFromReader(resp.Body) 后 doc.Find("table tr").Each(func(i, s *Selection))，用 s.Find("td").Eq(1).Text()、s.Attr("href") 提取。

选择器支持 CSS 全套：标签、类、#id、属性选择器 [data-id]、:first-child、:nth-child(n) 等。Text() 取拼接文本，Html() 取内部 HTML。配合 net/http 或 resty 拿到响应体即可解析，也常与 colly 的 e.DOM（本身就是 goquery.Selection）配合。

注意：goquery 不执行 JavaScript，动态渲染页面要先换 chromedp/rod 渲染后再解析；大量解析时注意 resp.Body 关闭；文本提取后用 strings.TrimSpace 清洗空白。', '', '工程', '', 277 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'goquery HTML 解析');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '爬虫模拟登录与 Cookie', '登录态保持、CSRF Token 与会话复用', '需要登录的站点爬取核心是维护会话：net/http 的 cookiejar（golang.org/x/net/publicsuffix 列表初始化）自动存取 Cookie，把带 jar 的 client 复用于登录请求与后续请求。流程：GET 登录页拿隐藏字段（CSRF token）→ POST 表单（带 token 与账号密码）→ 后续请求自动带会话 Cookie。

实战要点：先 F12 看登录请求是表单 POST 还是 JSON、是否有加密参数（如 RSA 加密密码，用 crypto/rsa 复现）与滑块验证码（接打码平台或人工）；User-Agent、Referer 要模拟浏览器；登录态用 client.Jar.Cookies(url) 可导出持久化，下次免登录。

colly 中注入登录态：c.SetCookieJar(jar) 或 OnRequest 里 r.Headers.Set("Cookie", ...)。注意账号封控风险，控制频率、准备多账号轮换，遵守网站条款。', '', '工程', '', 278 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '爬虫模拟登录与 Cookie');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'imaging 图片缩放裁剪', '高性能缩略图与格式转换', 'github.com/disintegration/imaging 是纯 Go 图像处理库，API 极简：imaging.Open 读文件（自动识别 JPEG/PNG/GIF/BMP/TIFF/WebP 只读），imaging.Resize(src, w, h, imaging.Lanczos) 缩放（0 表示按比例），imaging.Fill(src, w, h, imaging.Center, imaging.Lanczos) 居中裁剪填充（缩略图首选），imaging.Save 按扩展名输出并可用成像参数控制 JPEG 质量。

滤镜算法：Lanczos 质量最好速度中等，CatmullRom 次之，NearestNeighbor 最快但锯齿，Linear/Box 折中；缩略图建议 Lanczos，超大图先 Linear 粗缩再 Lanczos 精缩提速。

其他常用：imaging.Rotate90/FlipH、imaging.Blur、imaging.AdjustBrightness、imaging.Overlay（叠水印图）。内存提示：解码大图很吃内存（WxHx4 字节），先 imaging.Decode 配置限制或先缩后存。', '// go get github.com/disintegration/imaging
src, err := imaging.Open("origin.jpg")
if err != nil {
    return err
}

// 等比缩放：宽 400，高自动
thumb := imaging.Resize(src, 400, 0, imaging.Lanczos)

// 居中裁剪成 200x200 方形头像
avatar := imaging.Fill(src, 200, 200, imaging.Center, imaging.Lanczos)

// 保存并控制质量
err = imaging.Save(avatar, "avatar.jpg",
    imaging.JPEGQuality(85),
)
// 直接编码到 ResponseWriter 也可
// jpeg.Encode(w, thumb, &jpeg.Options{Quality: 85})
if err != nil {
    return err
}
fmt.Println("done", thumb.Bounds())', '工程', '', 279 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'imaging 图片缩放裁剪');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '图片水印实现', '文字水印与图片水印的合成方法', '图片水印用 imaging.Overlay 合成：水印图先 Resize 到目标宽度比例，再按位置（imaging.Pt(x, y) 或 Center/BottomRight 锚点）叠加，opacity 0.3~0.6 半透明更美观。

文字水印不直接支持，需先用 golang.org/x/image/font 把文字绘制到透明 RGBA 上：font.Drawer 写中文要加载 TTF（opentype.Parse + NewFace），绘制完成得到文字图片再 Overlay。字体文件要随程序分发或 embed 嵌入。

工程建议：批量加水印用 worker pool 并发处理；大图先缩后加水印省 CPU；水印内容带用户 ID/时间便于溯源；WebP 输出体积小，用 chai2010/webp 编码。旋转平铺水印（防截图溯源）需自行循环平铺绘制。', '', '工程', '', 280 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '图片水印实现');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'go-qrcode 二维码生成', 'skip2/go-qrcode 生成与容错级别', 'github.com/skip2/go-qrcode 是最常用的二维码库：qrcode.WriteFile(content, level, size, filename) 一行生成 PNG；QRCode 对象方式 q, _ := qrcode.New(content, qrcode.Medium) 后可 png(size) 拿 []byte 直接写 HTTP 响应或嵌进 PDF。

容错级别四档：Low 7%、Medium 15%、High 25%、Highest 30%，容忍污损面积越大可恢复，级别越高码点越密；带 logo 的二维码选 High 以上，logo 覆盖面积别超过容错率。

尺寸用 256~512px 兼顾清晰度与体积；纯 Go 无 CGO，交叉编译无忧。中文内容建议 UTF-8 直接编码，主流扫码器都能识别。同生态还有 boombuler/barcode（一维码、DataMatrix）互补。', '// go get github.com/skip2/go-qrcode
err := qrcode.WriteFile(
    "https://example.com/p/1001",
    qrcode.Medium, // 容错 15%
    256,           // 尺寸 px
    "qrcode.png",
)
if err != nil {
    return err
}

// 直接输出到 HTTP 响应
q, _ := qrcode.New("https://example.com/p/1001", qrcode.High)
pngBytes, _ := q.PNG(256)
w.Header().Set("Content-Type", "image/png")
w.Write(pngBytes)', '工程', '', 281 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'go-qrcode 二维码生成');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '大文件分片上传', '分片、合并与秒传的完整流程', '大文件（GB 级）直传易超时且无法续传，标准方案是分片：前端把文件切成固定大小块（如 5MB），逐块上传并携带 uploadId + chunkIndex + 总块数；服务端写入临时目录 chunks/{uploadId}/{index}，全部到齐后按序合并，校验整体 hash 与前端传的一致。

服务端要点：分片可并发上传，合并用 append 顺序写（io.Copy 逐片追加）；合并放异步任务避免阻塞请求；临时分片定期清理（Redis 记录 uploadId 过期时间）；校验用 MD5/SHA1 快速 hash，前端用 spark-md5 增量计算。

秒传：上传前先传文件 hash，服务端查文件表，hash 已存在则直接建立引用关系，跳过传输。断点续传：客户端记录已传分片，失败后只补传缺失分片，服务端提供已上传分片列表接口。', '', '工程', '', 282 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '大文件分片上传');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '断点续传与秒传思想', 'Range 请求与 hash 预检的产品化设计', '下载断点续传靠 HTTP Range：客户端带 Range: bytes=1048576- 请求，服务端回 206 Partial Content 与 Content-Range，net/http 的 http.ServeContent 自动处理 Range、If-Modified-Since，静态文件下载基本零成本支持。

上传断点续传依赖分片协议（见上条）：服务端记录 uploadId 与已完成分片集合（Redis Set），客户端重连后先查询缺失分片再补传。IndexedDB/localStorage 保存 uploadId 与文件指纹映射。

秒传是产品层优化：文件以内容 hash（SHA1/MD5）为唯一键建索引，新上传先比对 hash，命中即建软链/引用计数 +1，秒级完成「上传」。注意 hash 碰撞与隐私合规（相同文件多用户引用要评估权限模型）。', '// 下载：ServeContent 自动支持 Range
func downloadHandler(w http.ResponseWriter, r *http.Request) {
    f, err := os.Open("/data/bigfile.zip")
    if err != nil {
        http.NotFound(w, r)
        return
    }
    defer f.Close()
    stat, _ := f.Stat()
    // 自动处理 Range/If-Modified-Since，返回 206 或 200
    http.ServeContent(w, r, stat.Name(), stat.ModTime(), f)
}

// 秒传预检接口逻辑：
// POST /upload/precheck {sha1: "..."}
// 若 files 表存在该 sha1 → 直接建用户文件引用，返回 done
// 否则返回 uploadId 走分片上传', '工程', '', 283 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '断点续传与秒传思想');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '大文件 Hash 计算', '流式哈希与 xxhash 快速指纹', '计算大文件哈希绝不能一次读入内存：os.Open 后 io.Copy(hash, file) 流式喂给 hash.Hash（crypto/md5、crypto/sha1、sha256 都实现了 io.Writer），内存恒定 O(1)。1GB 文件 SHA1 在现代 CPU 上约 2~4 秒，MD5 更快但不抗碰撞。

追求速度用 xxhash（github.com/cespare/xxhash/v2）：非加密哈希，吞吐可达 10GB/s 以上，适合去重、采样、缓存键；加密安全场景（签名、完整性校验）仍用 SHA-256。

优化技巧：边上传边算（io.TeeReader 或 MultiWriter 包一层），合并分片时同步算整体 hash；多核下分片 hash 再合并（Merkle 树思想，HDFS/BitTorrent 用此法）；文件指纹可采样首尾若干块算快速 hash 做预筛。', 'package main

import (
    "crypto/sha256"
    "fmt"
    "io"
    "os"
)

func fileSHA256(path string) (string, error) {
    f, err := os.Open(path)
    if err != nil {
        return "", err
    }
    defer f.Close()

    h := sha256.New()
    buf := make([]byte, 1<<20) // 1MB 缓冲
    if _, err := io.CopyBuffer(h, f, buf); err != nil {
        return "", err
    }
    return fmt.Sprintf("%x", h.Sum(nil)), nil
}

func main() {
    sum, err := fileSHA256(os.Args[1])
    if err != nil {
        panic(err)
    }
    fmt.Println(sum)
}', '工程', '', 284 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '大文件 Hash 计算');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sonic 高性能 JSON', '字节跳动 sonic 的极限优化用法', 'github.com/bytedance/sonic 是字节开源的高性能 JSON 库，用 JIT（amd64 上把解析编译成机器码）+ SIMD + 懒解析等技术，编解码性能是 encoding/json 的 2~8 倍，API 完全兼容：sonic.Marshal/Unmarshal 与标准库一致，可直接全局替换。

进阶：sonic.ConfigDefault（兼容标准库行为）、sonic.ConfigFastest（放弃部分兼容换极限性能）、sonic.ConfigStd（严格对齐标准库）。流式用 sonic.ConfigDefault.NewEncoder(w) / NewDecoder(r)。Get API 支持不建结构体直接按路径取值（sonic.Get(data, "a", "b")），做网关转发特别快。

注意：JIT 仅 amd64，arm64（如 M 系列 Mac）走 fallback 兼容路径性能提升有限；个别边界行为（数字精度、HTML 转义）与标准库有差异，上线前跑兼容测试。Gin 可通过 build tag 切换 json 实现。', '// go get github.com/bytedance/sonic
import "github.com/bytedance/sonic"

type User struct {
    Name string `json:"name"`
    Age  int    `json:"age"`
}

data, err := sonic.Marshal(User{Name: "tom", Age: 18})
if err != nil {
    return err
}

var u User
if err := sonic.Unmarshal(data, &u); err != nil {
    return err
}

// 不建结构体按路径取值
v, _ := sonic.Get(data, "name")
fmt.Println(v.String())

// 极限性能配置
b, _ := sonic.ConfigFastest.Marshal(u)
_ = b', '工程', '', 285 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'sonic 高性能 JSON');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'jsoniter 兼容替换', 'drop-in 替换标准库的零改动提速', 'github.com/json-iterator/go 是老牌高性能 JSON 库，卖点是一行替换：var json = jsoniter.ConfigCompatibleWithStandardLibrary，之后代码里的 json.Marshal 全部走 jsoniter，行为与标准库对齐，适合存量项目渐进优化。

三个预置配置：ConfigDefault（快但不完全兼容）、ConfigCompatibleWithStandardLibrary（兼容优先）、ConfigFastest（最快，float 精度等有取舍）。性能约为标准库 2~3 倍，不及 sonic 极致但兼容性口碑好、支持纯 Go（无汇编依赖，跨平台一致）。

其他实用能力：RegisterTypeEncoder 自定义类型编解码、Get([]byte, "path") 懒取值、流式 Iterator 解析大 JSON。新项目若允许 amd64 专属可优先 sonic，否则 jsoniter 是稳妥选择。', '// go get github.com/json-iterator/go
import jsoniter "github.com/json-iterator/go"

var json = jsoniter.ConfigCompatibleWithStandardLibrary

// 之后所有 json.Marshal/Unmarshal 自动提速
data, err := json.Marshal(map[string]any{
    "name": "tom",
    "tags": []string{"go", "json"},
})
if err != nil {
    return err
}

var m map[string]any
if err := json.Unmarshal(data, &m); err != nil {
    return err
}

// 路径取值，免结构体
name := jsoniter.Get(data, "name").ToString()
fmt.Println(name)', '工程', '', 286 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'jsoniter 兼容替换');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'msgpack 二进制序列化', '比 JSON 更小更快的跨语言格式', 'MessagePack 是二进制 JSON：数据结构与 JSON 同构（map/array/int/string），但编码成二进制，体积小 30~50%、解析快数倍，且跨语言（Go/Java/Python/Redis 客户端都支持），适合缓存值、RPC 载荷、消息队列 body。

Go 实现用 github.com/vmihailenco/msgpack/v5：msgpack.Marshal/Unmarshal，结构体 tag 用 `msgpack:"name"`，支持 omitempty、时间扩展类型。与 Redis 搭配：缓存 struct 用 msgpack 比 JSON 省内存，命中率高的场景成本立竿见影。

对比选型：同语言高性能选 protobuf/gob（gob 仅 Go 间）；跨语言弱 schema 选 msgpack；人可读性要求高选 JSON。注意 msgpack 无 schema 校验，字段变更要兼容（数字 tag 或加字段不改名）。', '', '工程', '', 287 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'msgpack 二进制序列化');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'gob 编码实战', 'Go 原生序列化的能力与边界', 'encoding/gob 是 Go 自带的二进制序列化，专为 Go 间通信设计：gob.NewEncoder(w).Encode(&v) 写，gob.NewDecoder(r).Decode(&v) 读，自动处理结构体、切片、map、接口（接口字段需 gob.Register 注册具体类型）。

优点是零依赖、速度快、类型信息自描述（字段名编码进流，前后版本结构体能兼容增减字段）；缺点是不跨语言、不支持循环引用、编码体积比 msgpack 略大。典型用途：进程间传复杂结构、本地缓存快照落盘、gorilla/websocket 或 net/rpc 的默认编码。

注意：Encode 传指针保证类型一致；注册接口类型用 gob.Register(MyStruct{})；时间类型 time.Time 有内置支持。不要用它做对外协议——跨语言需求选 protobuf/msgpack。', 'package main

import (
    "bytes"
    "encoding/gob"
    "fmt"
)

type Event struct {
    ID   int
    Type string
    Meta map[string]string
}

func main() {
    var buf bytes.Buffer
    enc := gob.NewEncoder(&buf)
    if err := enc.Encode(Event{ID: 1, Type: "click", Meta: map[string]string{"page": "home"}}); err != nil {
        panic(err)
    }

    var e Event
    dec := gob.NewDecoder(&buf)
    if err := dec.Decode(&e); err != nil {
        panic(err)
    }
    fmt.Printf("%+v\n", e)

    // 接口字段需注册：
    // gob.Register(Event{})
}', '工程', '', 288 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'gob 编码实战');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'ristretto 本地缓存', 'Dgraph 出品的高命中并发缓存', 'github.com/dgraph-io/ristretto/v2 是高性能本地缓存：采用 TinyLFU 准入策略（新 key 要和被淘汰者竞争，抗扫频污染），命中率优于普通 LRU；分片 + 无锁 ring buffer 设计，读写在百万 QPS 级。

用法：cache, _ := ristretto.NewCache(&ristretto.Config{NumCounters: 1e7, MaxCost: 1 << 30, BufferItems: 64})，cache.Set(key, val, cost) 带成本（建议用字节数），cache.Get、cache.Del。注意 Set 是异步的，SetWithTTL 支持过期。

与 Redis 组成二级缓存：先查 ristretto，miss 查 Redis，再 miss 回源 DB 并逐层回填，扛热点读效果显著。NumCounters 建议为预期 key 数的 10 倍；MaxCost 按内存预算设。代价是不保证强一致，需配合短 TTL 或主动失效。', '', '数据库', '', 289 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'ristretto 本地缓存');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'freecache 零 GC 缓存', 'off-heap 设计消除 GC 压力', 'github.com/coocood/freecache 的核心卖点是 GC 友好：数据存在预分配的 off-heap 字节数组里，Go GC 无需扫描缓存内容，GB 级缓存下 GC 暂停几乎不受影响，适合「缓存很大但对象很小」的场景（如千万级 session）。

API：cache := freecache.NewCache(256 << 20)（256MB，向上取整到 512 的幂），cache.Set(key, val, expireSeconds)、Get、Del、Peek（不更新访问时间）。key 和 value 都是 []byte，存 struct 要自己序列化（msgpack 搭配正好）。

对比：ristretto 命中率策略更好、API 更现代；freecache 大内存下 GC 表现最稳；bigcache 面向「读远多于写」。共同点：都不支持复杂数据结构、无持久化，只做进程内缓存层。容量满了按段驱逐最旧条目。', '', '数据库', '', 290 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'freecache 零 GC 缓存');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'bigcache 大对象缓存', 'HTTP 响应级缓存的零分配读取', 'github.com/allegro/bigcache 专为「大量条目、读多写少」设计：分 1024 个 shard 减少锁竞争，读取路径接近零分配（返回的字节切片是复制出来的），缓存整个 HTTP 响应、HTML 片段、大 JSON 时吞吐极高。

配置：bigcache.New(ctx, bigcache.DefaultConfig(10*time.Minute)) 一条过期时间；精细控制用 Config{Shards, LifeWindow, CleanWindow, MaxEntriesInWindow, MaxEntrySize, HardMaxCacheSize}。HardMaxCacheSize（MB）超限时驱逐最旧条目，必须设置防内存失控。

限制：value 必须是 []byte；没有单条 TTL（全局 LifeWindow）；不保证强一致性。典型场景：缓存序列化好的 HTTP 响应体，命中直接写回 ResponseWriter，省去序列化开销，QPS 可提升数倍。', '', '数据库', '', 291 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'bigcache 大对象缓存');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '表驱动测试范式', 'Go 测试的标准组织方式', '表驱动测试（table-driven test）把用例组织成结构体切片，循环执行，是 Go 社区的标准测试风格（标准库自身大量使用）。好处：加用例只加一行、失败输出带用例名、结构清晰。

骨架：tests := []struct{name string; input ...; want ...}{...}，for _, tt := range tests { t.Run(tt.name, func(t *testing.T) {...}) }。输入输出差异大时把字段定义为函数类型（setup/verify）增强表达力。

实践要点：用例名要可读（"empty input"、"负数为错误"）；err 断言用 errors.Is；复杂 want 用结构体比对 + cmp.Diff（go-cmp）输出差异；表驱动不适合有复杂前置状态的用例（那种用 setup/teardown）。黄金文件（testdata/）适合大输出比对。', 'package calc

import "testing"

func TestDivide(t *testing.T) {
    tests := []struct {
        name    string
        a, b    float64
        want    float64
        wantErr bool
    }{
        {name: "正数整除", a: 10, b: 2, want: 5},
        {name: "小数结果", a: 1, b: 4, want: 0.25},
        {name: "除零报错", a: 1, b: 0, wantErr: true},
        {name: "负数", a: -9, b: 3, want: -3},
    }
    for _, tt := range tests {
        t.Run(tt.name, func(t *testing.T) {
            got, err := Divide(tt.a, tt.b)
            if (err != nil) != tt.wantErr {
                t.Fatalf("err = %v, wantErr %v", err, tt.wantErr)
            }
            if !tt.wantErr && got != tt.want {
                t.Errorf("got %v, want %v", got, tt.want)
            }
        })
    }
}', '测试', '', 292 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '表驱动测试范式');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 't.Run 子测试与并行', '子测试隔离、共享状态与 t.Parallel', 't.Run(name, fn) 把用例拆成子测试：可单独运行（go test -run TestX/subcase）、失败互不影响、输出层级清晰。父测试在子测试全部完成后才结束。

t.Parallel() 让子测试并行执行，显著缩短慢测试套件时间。两大坑：一，Go 1.22 之前 range 变量共享，并行子测试会读到同一个 tt，要 tt := tt 复制（1.22+ 已修复）；二，并行子测试间不能共享可变状态，且父测试的 defer 清理要在所有并行子测试结束后才执行。

其他细节：子测试内 t.Fatal 只终止当前子测试；t.Helper() 标记辅助函数让报错定位到调用处；t.Cleanup 注册清理函数（比 defer 更贴合子测试生命周期）；t.TempDir() 提供自动清理的临时目录。', 'func TestStore(t *testing.T) {
    cases := []struct {
        name  string
        input string
    }{
        {"写入中文", "你好"},
        {"写入空串", ""},
    }
    for _, tt := range cases {
        tt := tt // Go 1.22 前必须，防闭包共享
        t.Run(tt.name, func(t *testing.T) {
            t.Parallel()

            dir := t.TempDir() // 每个子测试独立目录
            s := NewStore(dir)
            t.Cleanup(func() { s.Close() })

            if err := s.Put("k", tt.input); err != nil {
                t.Fatal(err)
            }
            got, _ := s.Get("k")
            if got != tt.input {
                t.Errorf("got %q want %q", got, tt.input)
            }
        })
    }
}', '测试', '', 293 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 't.Run 子测试与并行');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'testify assert 与 require', '断言库的双层级与常用断言', 'github.com/stretchr/testify 的 assert 包提供 Equal、NoError、ErrorContains、Contains、Len、InDelta、JSONEq、ElementsMatch 等断言，失败记录后继续执行；require 包同名断言失败立即 t.FailNow 终止当前测试。原则：前置条件（err 必须为空）用 require，多个独立结果断言用 assert。

经典坑：assert.Equal 对类型敏感（int 与 int64 不相等）；浮点用 InDelta；时间比较用 WithinDuration；nil 判断用 assert.Nil 而不是 Equal(nil, x)。

高级功能：assert.Eventually 轮询等待条件（测异步任务神器）、suite 包提供 setup/teardown 的测试套件（项目大了慎用，易过度设计）、mock 包可与 gomock 互补。失败输出带 diff，配 go-cmp 更详细。', '// go get github.com/stretchr/testify
import (
    "testing"
    "github.com/stretchr/testify/assert"
    "github.com/stretchr/testify/require"
)

func TestCreateUser(t *testing.T) {
    svc := NewUserService(newFakeRepo())

    u, err := svc.Create("tom", 18)
    require.NoError(t, err)      // 前置失败立即停
    require.NotNil(t, u)

    assert.Equal(t, "tom", u.Name)
    assert.EqualValues(t, 18, u.Age) // 宽松类型比较
    assert.NotZero(t, u.ID)

    _, err = svc.Create("", -1)
    require.Error(t, err)
    assert.ErrorContains(t, err, "name required")

    // 异步断言：3 秒内等到缓存写入
    assert.Eventually(t, func() bool {
        return cache.Exists(u.ID)
    }, 3*time.Second, 50*time.Millisecond)
}', '测试', '', 294 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'testify assert 与 require');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'gomock 接口打桩', 'mockgen 生成与 EXPECT 期望设置', 'go.uber.org/mock（原 github.com/golang/mock，已归档迁移）通过 mockgen 从接口生成 mock 实现：mockgen -source=repo.go -destination=mock_repo.go 或按包模式 mockgen example.com/app/repo UserRepo。

用法：ctrl := gomock.NewController(t)（自动 Finish 校验期望），mock := mocks.NewMockUserRepo(ctrl)，mock.EXPECT().FindByID(gomock.Any()).Return(user, nil).Times(1) 设定调用次数与返回；gomock.Eq/InAnyOrder/AssignableToTypeOf 做参数匹配；DoAndReturn 自定义动态返回。

实践建议：mock 只打在自己定义的接口边界（Repo、外部服务 Client），别 mock 标准库细节；Return 的 error 用业务 sentinel error；Times(1) 验证交互次数适合关键路径。生成代码纳入版本库，Makefile 加 go generate 一键刷新。', '//go:generate mockgen -source=repo.go -destination=mocks/mock_repo.go
type UserRepo interface {
    FindByID(ctx context.Context, id int64) (*User, error)
}

// 测试
func TestServiceGet(t *testing.T) {
    ctrl := gomock.NewController(t)
    repo := mocks.NewMockUserRepo(ctrl)

    repo.EXPECT().
        FindByID(gomock.Any(), int64(1)).
        Return(&User{ID: 1, Name: "tom"}, nil).
        Times(1)

    svc := NewService(repo)
    u, err := svc.Get(context.Background(), 1)
    if err != nil || u.Name != "tom" {
        t.Fatalf("got %v, %v", u, err)
    }
}', '测试', '', 295 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'gomock 接口打桩');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'gomonkey 运行时打桩', '无接口也能替换函数的黑科技', 'github.com/agiledragon/gomonkey/v2 用运行时修改函数机器码（写入跳转指令）的方式打桩，能替换普通函数、方法、甚至全局变量与第三方库函数，不要求预先定义接口——这是对 gomock「只能 mock 接口」的补充。

用法：patches := gomonkey.ApplyFunc(FetchUser, func(id int) (*User, error) { return &User{}, nil })，defer patches.Reset() 恢复；ApplyMethod 替换方法，ApplyGlobalVar 改全局变量，ApplyFuncSeq 按调用次序返回不同结果（模拟第一次失败第二次成功）。

重大限制：依赖具体架构与「函数未被内联」，必须加 -gcflags=all=-l 关闭内联跑测试，否则桩不生效；仅支持 amd64/arm64 等主流平台；并发下打桩非线程安全。团队规范上建议优先接口 mock，gomonkey 留给遗留代码与三方函数。', '// go get github.com/agiledragon/gomonkey/v2
// 运行: go test -gcflags=all=-l ./...
import "github.com/agiledragon/gomonkey/v2"

func TestPay(t *testing.T) {
    // 打桩第三方 HTTP 调用
    patches := gomonkey.ApplyFunc(ThirdPartyPay,
        func(orderID string, amount int64) (string, error) {
            return "txn-123", nil
        })
    defer patches.Reset()

    got, err := Pay("order-1", 100)
    if err != nil || got != "txn-123" {
        t.Fatalf("got %s, %v", got, err)
    }

    // 方法打桩
    p2 := gomonkey.ApplyMethod(reflect.TypeOf(&Client{}), "Do",
        func(_ *Client, req string) (string, error) {
            return "mock", nil
        })
    defer p2.Reset()
}', '测试', '', 296 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'gomonkey 运行时打桩');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'miniredis 内存 Redis 测试', '进程内 Redis 替身让测试可复现', 'github.com/alicebob/miniredis/v2 在测试进程内启动一个纯 Go 实现的迷你 Redis，支持 String/Hash/List/Set/ZSet、过期、事务、Lua、Pub/Sub 等常用命令，单测不再需要真实 Redis 容器，速度快且可并行。

用法：s := miniredis.RunT(t)（测试结束自动关闭），rdb := redis.NewClient(&redis.Options{Addr: s.Addr()}) 指向它，业务代码零改动。可用 s.Set("k", "v") 预置数据、s.FastForward(time.Hour) 快进时间测过期逻辑、s.CheckGet 断言写入结果。

局限：不支持集群/哨兵模式、部分冷门命令与模块（RedisBloom 等）缺失。CI 里它替代 docker-compose 起 Redis，让测试套件零外部依赖。结合表驱动测试，缓存逻辑覆盖率可轻松拉满。', '// go get github.com/alicebob/miniredis/v2
import "github.com/alicebob/miniredis/v2"

func TestCacheGet(t *testing.T) {
    s := miniredis.RunT(t) // 进程内 Redis，自动关闭

    rdb := redis.NewClient(&redis.Options{Addr: s.Addr()})
    svc := NewUserService(rdb, newFakeRepo())

    // 预置缓存
    s.HSet("user:1", "name", "tom", "age", "18")

    u, err := svc.GetUser(context.Background(), 1)
    if err != nil || u.Name != "tom" {
        t.Fatalf("got %v, %v", u, err)
    }

    // 快进时间测试过期
    s.FastForward(2 * time.Hour)
    if s.Exists("user:1") {
        t.Fatal("should be expired")
    }
}', '测试', '', 297 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'miniredis 内存 Redis 测试');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'httptest 测试 HTTP', 'ResponseRecorder 与进程内 Server', 'net/http/httptest 提供两种测试姿势。一是 ResponseRecorder：req := httptest.NewRequest("GET", "/u?id=1", nil)，rec := httptest.NewRecorder()，handler.ServeHTTP(rec, req) 后直接断言 rec.Code、rec.Body.String()——不启端口，最快，适合 handler 单测。

二是 httptest.NewServer(handler) 起真实 HTTP 服务（随机端口），返回的 srv.URL 给 http.Client 用，测完整的中间件链、重定向、流式响应；httptest.NewTLSServer 测 HTTPS，配 srv.Client() 拿到信任其证书的 client。

测试 HTTP 客户端（自己的 SDK 调外部 API）时，用 NewServer 起 mock 服务端返回预置响应，替代真实依赖。断言点：状态码、Header、JSON body（用 assert.JSONEq 比对）、写库副作用。配合 t.Run 组织用例表。', 'package api

import (
    "net/http"
    "net/http/httptest"
    "testing"
)

func TestGetUser(t *testing.T) {
    handler := NewHandler(newFakeService())

    req := httptest.NewRequest(http.MethodGet, "/users/1", nil)
    rec := httptest.NewRecorder()
    handler.ServeHTTP(rec, req)

    if rec.Code != http.StatusOK {
        t.Fatalf("code = %d", rec.Code)
    }
    if body := rec.Body.String(); body != `{"id":1,"name":"tom"}` {
        t.Fatalf("body = %s", body)
    }
}

// 客户端测试：mock 外部服务
func TestClient(t *testing.T) {
    srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
        w.Header().Set("Content-Type", "application/json")
        w.Write([]byte(`{"ok":true}`))
    }))
    defer srv.Close()

    client := NewClient(srv.URL) // 指向 mock 服务
    ok, _ := client.Ping()
    if !ok {
        t.Fatal("ping failed")
    }
}', '测试', '', 298 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'httptest 测试 HTTP');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '测试覆盖率 coverage', 'coverprofile 生成与覆盖率门禁', 'go test -cover 输出覆盖率百分比；-coverprofile=cover.out 生成详细数据，go tool cover -html=cover.out 打开浏览器按文件着色显示哪些行被覆盖，是补测试的导航图。

进阶：-covermode=count（统计执行次数）或 atomic（并发安全，配 -race）；-coverpkg=./... 统计跨包覆盖（测 A 包时 B 包被调用的行也计入）。函数级覆盖率：go tool cover -func=cover.out | sort -k3 -n。

工程实践：CI 设覆盖率门禁（如 70%，用 go tool cover 输出解析或 goveralls/codecov 服务）；关注核心包（service、domain）而非 DTO；覆盖率不等于质量——断言有效性比行覆盖更重要，配合变异测试思维评审。集成测试与单测的 profile 可用 gocovmerge 合并。', '# 生成并查看覆盖率
go test ./... -coverprofile=cover.out -covermode=atomic
go tool cover -html=cover.out -o cover.html   # 浏览器可视化
go tool cover -func=cover.out | tail -20      # 函数级

# 跨包统计
go test ./internal/service/... -coverpkg=./internal/... -coverprofile=all.out

# CI 门禁示例（awk 解析总覆盖率）
total=$(go tool cover -func=cover.out | awk ''/total/ {print $3}'' | tr -d ''%'')
awk -v t="$total" ''BEGIN { exit (t+0 < 70) ? 1 : 0 }'' \
  && echo "coverage OK: $total%" || echo "coverage too low: $total%" ', '测试', '', 299 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '测试覆盖率 coverage');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'benchmark 防编译器优化', '黑洞变量与计时器重置的正确姿势', '写基准测试最大的坑是结果被编译器「优化掉」：如果计算结果没被使用，编译器可能直接删除计算，测出的 ns/op 是假的。解法是把结果赋给包级变量（黑洞）：var sink any，循环里 sink = result，强制编译器保留计算。

计时器控制：b.ResetTimer() 在准备（构造数据、建立连接）完成后重置计时，避免 setup 计入；b.StopTimer()/StartTimer() 排除循环内偶发的准备代码。用 b.LauncheN(1) 或 for i := 0; i < b.N; i++ 标准循环，b.N 由框架自适应放大。

解读输出：BenchmarkX-8 的 -8 是 GOMAXPROCS；ns/op 越小越好；加 -benchmem 看 B/op 与 allocs/op；go test -bench=. -benchtime=2s -count=5 跑多次用 benchstat 对比优化前后，避免单次抖动误导。', '', '测试', '', 300 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'benchmark 防编译器优化');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'testcontainers 集成测试', '代码即环境的 Docker 化测试依赖', 'github.com/testcontainers/testcontainers-go 在测试代码里用 Docker API 临时拉起 MySQL、Redis、Kafka 等真实容器，测试结束自动销毁。比 docker-compose 固定环境更可靠：每个测试独立实例、端口随机不冲突、数据不串。

用法：ctx := context.Background()，mysqlC, _ := mysql.Run(ctx, "mysql:8", mysql.WithDatabase("app"), ...)，defer testcontainers.TerminateContainer(mysqlC)，connStr, _ := mysqlC.ConnectionString(ctx) 拿 DSN 连库跑迁移与用例。

等待就绪用 wait.ForListeningPort / wait.ForLog 策略，避免容器没起来就连接。Redis、Kafka（redpanda）、Postgres 都有现成模块。注意 CI 需要 Docker 环境；慢测试建议加 build tag（//go:build integration）与单测分开跑。', '// go test -tags=integration ./...
//go:build integration

package repo_test

import (
    "context"
    "testing"
    "github.com/testcontainers/testcontainers-go/modules/mysql"
)

func TestUserRepo(t *testing.T) {
    ctx := context.Background()
    c, err := mysql.Run(ctx, "mysql:8.0",
        mysql.WithDatabase("app"),
        mysql.WithUsername("root"),
        mysql.WithPassword("root"),
    )
    if err != nil {
        t.Fatal(err)
    }
    t.Cleanup(func() { c.Terminate(ctx) })

    dsn, _ := c.ConnectionString(ctx)
    db := setupDB(t, dsn) // 跑迁移 + 建连接
    repo := NewUserRepo(db)

    if err := repo.Save(ctx, &User{Name: "tom"}); err != nil {
        t.Fatal(err)
    }
}', '测试', '', 301 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'testcontainers 集成测试');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'pprof block 与 mutex 分析', '锁竞争与阻塞的可视化定位', 'goroutine 多但 CPU 不高、吞吐上不去时，多半是锁竞争或 channel 阻塞。runtime.SetBlockProfileRate(1) 开启 block profile（记录 goroutine 在 channel 发送/接收、select 上的等待），runtime.SetMutexProfileFraction(1) 开启 mutex profile（记录锁等待）。net/http/pprof 挂上后访问 /debug/pprof/block 与 /debug/pprof/mutex。

采样有开销，生产建议低采样率（如 BlockProfileRate=10000 纳秒）或用 pprof 的 debug=1 文本格式先粗看。分析：go tool pprof -http=:8080 http://host/debug/pprof/mutex，看 Delay 累计在哪些 sync.Mutex.Lock 上。

常见优化：全局大锁拆成分片锁（sharded map）、读写锁换 atomic、热路径避免 defer mu.Unlock（编译期 defer 开销已有改善但锁粒度更重要）、channel 缓冲合理化。与 trace 结合看 goroutine 等待时间线更直观。', '', '可观测', '', 302 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'pprof block 与 mutex 分析');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'allocs 内存分配分析', '找到 GC 压力的源头', 'allocs profile 统计「历史上所有分配」的次数与字节数（heap profile 只看存活对象），优化 GC 压力先看它：go test -bench=. -benchmem 直接给出 B/op 与 allocs/op；线上用 /debug/pprof/allocs 抓取。

分析套路：go tool pprof -http=:8080 allocs.pb.gz，按 alloc_space（总分配字节）与 alloc_objects（次数）排序，定位分配大户。高频小对象（每次请求 new 的结构体、fmt.Sprintf 的中间串、[]byte 转换）是优化重点。

常用手段：sync.Pool 复用对象（注意 Pool 在 GC 时清空）、预分配 slice 容量（make([]T, 0, n)）、strings.Builder 替字符串拼接、避免 []byte↔string 互转（用 unsafe 或 io 直写）、接口装箱检查（小对象逃逸）。改完用 benchstat 对比 allocs/op 下降。', '', '可观测', '', 303 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'allocs 内存分配分析');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '火焰图解读', '从火焰图快速定位热点函数', '火焰图把采样调用栈聚合成图：每个矩形是一个函数，宽度 = 该函数（含子调用）的采样占比，纵向是调用深度。看「平顶」——某函数自身占宽很大（自身耗时多）就是热点；看「烟囱」——某分支特别宽说明整条调用链贵。

获取途径：go tool pprof -http 自带 Flame Graph 视图；github.com/google/pprof 生成的 svg；Brendan Gregg 的 flamegraph.pl 配 go tool pprof -raw 输出；Grafana Pyroscope 支持持续 profiling 火焰图。

解读技巧：先找宽度最大的业务函数（忽略 runtime.* 系统帧）；on-CPU 火焰图反映 CPU 消耗，off-CPU 反映等待；对比优化前后火焰图确认热点消除；宽度是占比不是绝对时间，要结合采样总数。记忆口诀：「找平顶、看宽链、对比看趋势」。', '', '可观测', '', 304 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '火焰图解读');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'OpenTelemetry Go 接入', 'Trace 初始化、Span 埋点与传播', 'OpenTelemetry（OTel）是 CNCF 的可观测性标准，Go SDK 分 trace/metric/log 三信号。最小接入：sdktrace.NewTracerProvider(WithBatcher(otlptracegrpc.New(...)), WithResource(semconv 服务名))，otel.SetTracerProvider(tp)，启动时 defer tp.Shutdown(ctx) 冲刷数据。

埋点：tr := otel.Tracer("app/repo")，ctx, span := tr.Start(ctx, "FindUser")，span.SetAttributes(attribute.Int64("user.id", id))，出错 span.RecordError(err) + span.SetStatus(codes.Error, ...)，span.End()。跨服务靠 context 传播：otelhttp 中间件自动注入/提取 traceparent 头。

生态组件：gin 用 otelgin 中间件、gorm 用 otelgorm 插件、redis 用 redisotel，自动产生 Span 并串联。导出到 Jaeger/Tempo 可视化。采样率用 ParentBased(TraceIDRatioBased(0.1)) 控制成本。', '// go get go.opentelemetry.io/otel
exp, _ := otlptracegrpc.New(ctx,
    otlptracegrpc.WithEndpoint("localhost:4317"),
    otlptracegrpc.WithInsecure(),
)
tp := sdktrace.NewTracerProvider(
    sdktrace.WithBatcher(exp),
    sdktrace.WithResource(resource.NewWithAttributes(
        semconv.SchemaURL,
        semconv.ServiceName("order-service"),
    )),
    sdktrace.WithSampler(sdktrace.ParentBased(
        sdktrace.TraceIDRatioBased(0.2))),
)
otel.SetTracerProvider(tp)
defer tp.Shutdown(ctx)

tr := otel.Tracer("repo")
func (r *Repo) FindUser(ctx context.Context, id int64) (*User, error) {
    ctx, span := tr.Start(ctx, "repo.FindUser")
    defer span.End()
    span.SetAttributes(attribute.Int64("user.id", id))
    u, err := r.query(ctx, id)
    if err != nil {
        span.RecordError(err)
        span.SetStatus(codes.Error, err.Error())
    }
    return u, err
}', '可观测', '', 305 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'OpenTelemetry Go 接入');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Prometheus Counter 与 Gauge', '两类核心指标的定义与埋点', 'prometheus/client_golang 的四大指标类型中，Counter 只增不减，适合请求总数、错误总数、任务处理数——rate(http_requests_total[5m]) 算 QPS；Gauge 可增可减，适合在线人数、队列长度、内存使用。

定义方式：promauto.NewCounterVec(prometheus.CounterOpts{Namespace: "app", Name: "http_requests_total"}, []string{"method", "path", "code"})，埋点 requests.WithLabelValues("GET", "/users", "200").Inc()。HTTP 暴露：http.Handle("/metrics", promhttp.Handler())。

Label 设计红线：label 值基数必须有限（path 用路由模板 /users/:id 而不是原始 URL，uid 这类高基数值严禁进 label，会把 Prometheus 撑爆）。Counter 配 rate/increase 用，Gauge 直接看图。指标命名规范：命名空间_子系统_名称_单位（如 app_http_request_duration_seconds）。', '', '可观测', '', 306 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Prometheus Counter 与 Gauge');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Prometheus Histogram 与 Summary', '延迟分布统计与分位数计算', 'Histogram 把观测值按桶计数（le 标签），PromQL 用 histogram_quantile(0.99, rate(http_request_duration_seconds_bucket[5m])) 算 P99，可跨实例聚合，是延迟监控的标准做法；桶要用 prometheus.ExponentialBuckets(0.005, 2, 10)（5ms 起翻倍）或按业务 SLO 自定义。

Summary 在客户端直接算分位数（quantile 标签），精度高但不可跨实例聚合、无桶数据——现代实践几乎总选 Histogram。两者都记录 _sum 与 _count，可算平均值。

要点：P99 告警比平均值有意义（平均会掩盖长尾）；桶边界要覆盖你的 SLO（如 99% < 500ms 则桶必须包含 0.5）；Observe 埋点在 defer 里记耗时。Grafana 面板常用 heatmap 展示直方图，一眼看出延迟分布变化。', 'var duration = promauto.NewHistogramVec(
    prometheus.HistogramOpts{
        Namespace: "shop",
        Name:      "http_request_duration_seconds",
        Buckets:   prometheus.ExponentialBuckets(0.005, 2, 10),
        // 桶: 5ms 10ms 20ms ... 2.56s
    },
    []string{"method", "path"},
)

func TimedMiddleware(next http.Handler) http.Handler {
    return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
        start := time.Now()
        next.ServeHTTP(w, r)
        duration.WithLabelValues(r.Method, routeOf(r)).
            Observe(time.Since(start).Seconds())
    })
}

// PromQL:
// P99 = histogram_quantile(0.99,
//   rate(shop_http_request_duration_seconds_bucket[5m]))', '可观测', '', 307 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Prometheus Histogram 与 Summary');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'HTTP 优雅启停全链路', '信号处理、流量摘除与依赖关闭顺序', '优雅启停标准流程：signal.NotifyContext 监听 SIGINT/SIGTERM 得到 ctx；收到信号后先调 srv.Shutdown(timeoutCtx)——停止接受新连接、等在途请求处理完（最长等到超时）；再按依赖逆序关闭：HTTP server → 消息消费者（停止拉取、等在途）→ 定时任务 → DB/Redis 连接 → 日志 flush。

K8s 场景补充：Pod 收到 SIGTERM 前会先从 Endpoints 摘除，但摘除传播有几秒延迟，容器里应 sleep 3~5 秒（preStop 钩子或代码内）再 Shutdown，避免滚动更新丢请求；readiness 探针在收到信号后立即返回失败。

细节：Shutdown 的 ctx 超时要大于最长请求耗时；WebSocket/长连接 Shutdown 不会主动断开，要自己管理连接池逐个关闭； Shutdown 返回后确认 listener 已关再退出进程，否则 K8s 强杀（SIGKILL）时仍有在途请求。', 'func main() {
    srv := &http.Server{Addr: ":8080", Handler: router}
    ctx, stop := signal.NotifyContext(context.Background(),
        syscall.SIGINT, syscall.SIGTERM)
    defer stop()

    go func() {
        if err := srv.ListenAndServe(); err != http.ErrServerClosed {
            log.Fatal(err)
        }
    }()
    log.Println("serving on :8080")

    <-ctx.Done() // 收到退出信号
    log.Println("shutting down...")

    time.Sleep(3 * time.Second) // 等 K8s Endpoints 摘除

    shutdownCtx, cancel := context.WithTimeout(context.Background(), 15*time.Second)
    defer cancel()
    if err := srv.Shutdown(shutdownCtx); err != nil {
        log.Println("force close:", err)
    }

    consumer.Stop()   // 停止消息消费
    cron.Stop()       // 停定时任务
    sqlDB.Close()     // 关数据库
    logger.Sync()     // 刷日志
    log.Println("bye")
}', '工程', '', 308 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'HTTP 优雅启停全链路');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Go 多阶段 Dockerfile', '构建与运行分离的最小镜像', '多阶段构建用一个 Dockerfile 完成「编译环境 → 运行环境」：第一阶段 FROM golang:1.23 AS builder，COPY go.mod go.sum 先下载依赖（利用层缓存），再 COPY 源码编译；第二阶段 FROM alpine 或 scratch/distroless，只 COPY 二进制与必要资源，镜像从 800MB+ 降到 20MB 以内。

层缓存要点：go mod download 单独一层，源码变动不破坏依赖缓存；CGO_ENABLED=0 go build -ldflags="-s -w" 产静态二进制；加 -o /out/app。运行阶段用非 root 用户（USER 65534）提升安全性。

其他技巧：BUILDPLATFORM/TARGETPLATFORM 做交叉编译（docker buildx --platform linux/arm64）；.dockerignore 排除 .git、web/node_modules；scratch 镜像没有 shell 与时区数据，按需 COPY ca-certificates 与 tzdata。', '# syntax=docker/dockerfile:1
FROM golang:1.23-alpine AS builder
WORKDIR /build
RUN apk add --no-cache ca-certificates tzdata

COPY go.mod go.sum ./
RUN go mod download          # 依赖层缓存

COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build \
    -ldflags="-s -w" \
    -o /out/app ./cmd/server

# ---- 运行镜像 ----
FROM alpine:3.20
RUN apk add --no-cache ca-certificates tzdata \
    && adduser -D -u 10001 appuser
WORKDIR /app
COPY --from=builder /out/app /app/server

USER appuser
EXPOSE 8080
ENTRYPOINT ["/app/server"]', '工程', '', 309 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'Go 多阶段 Dockerfile');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '静态编译 CGO_ENABLED=0', '无依赖二进制与交叉编译', 'CGO_ENABLED=0 禁用 CGO，Go 运行时不依赖 libc，产出的二进制可跑在 scratch/distroless 等无 libc 镜像里。代价：net 包 DNS 解析用纯 Go 实现（绝大多数场景无差）、os/user 的 LookupId 受限、sqlite3 这类 CGO 驱动不可用（换 modernc.org/sqlite 纯 Go 实现）。

交叉编译：GOOS=linux GOARCH=amd64 go build、GOARCH=arm64 编 ARM 机器（树莓派、AWS Graviton）。GOAMD64=v3 可针对新 CPU 指令集优化（部署环境确定时）。

瘦身组合：-ldflags="-s -w"（去符号表与 DWARF 调试信息，小 20~30%）、-trimpath（去路径信息）。代价是 panic 堆栈行号仍保留但无法 gdb 调试，生产 Go 服务通常无所谓。验证依赖：ldd app 应输出 not a dynamic executable。', '# 静态编译 + 交叉编译
CGO_ENABLED=0 GOOS=linux GOARCH=amd64 \
  go build -trimpath -ldflags="-s -w" -o app-linux-amd64 ./cmd/server

CGO_ENABLED=0 GOOS=linux GOARCH=arm64 \
  go build -trimpath -ldflags="-s -w" -o app-linux-arm64 ./cmd/server

# 验证无动态依赖
ldd app-linux-amd64
# 输出: not a dynamic executable

# 版本信息注入（配合 -X）
VERSION=$(git describe --tags --always)
CGO_ENABLED=0 go build \
  -ldflags="-s -w -X main.version=$VERSION -X main.buildTime=$(date -u +%FT%TZ)" \
  -o app ./cmd/server', '工程', '', 310 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '静态编译 CGO_ENABLED=0');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'upx 压缩 Go 二进制', '可执行文件再瘦身 60% 以上', 'UPX（Ultimate Packer for eXecutables）把可执行文件压缩并在运行时自解压：upx -9 -o app.upx app 通常能把 Go 二进制再压小 60~70%（20MB → 6MB），适合边缘设备、嵌入式、镜像极限瘦身场景。

代价与风险：启动时自解压有毫秒级开销；杀软可能误报加壳程序；某些环境（无执行权限的 /tmp、部分 seccomp 配置）下解压失败；与 -ldflags="-s -w" 叠加使用前先 strip。K8s 镜像场景层缓存意义大于单文件大小，UPX 收益要权衡。

命令：upx --best app（最高压缩）、upx -t app 测试完整性、upx -d app 解压还原。CI 中放在构建后步骤。若只是想要小镜像，优先 distroless/scratch + strip，UPX 作为可选加成。', '', '工程', '', 311 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'upx 压缩 Go 二进制');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'systemd 托管 Go 服务', '单元文件、自动重启与日志集成', '虚机部署 Go 服务，systemd 是标配：写 /etc/systemd/system/app.service，[Unit] 描述与 After=network.target，[Service] 里 ExecStart 指向二进制、Restart=always（或 on-failure）+ RestartSec 自动拉起、User 指定运行账户、Environment 或 EnvironmentFile 注入配置、LimitNOFILE 调文件句柄数。

[Install] WantedBy=multi-user.target 让 systemctl enable 开机自启。常用命令：systemctl daemon-reload（改单元后必做）、start/stop/restart/status、journalctl -u app -f 看日志（Go 输出到 stdout/stderr 自动进 journald）。

配合优雅停机：systemd 默认先发 SIGTERM（KillSignal），TimeoutStopSec 内进程不退出才 SIGKILL，Go 程序监听 SIGTERM 做 Shutdown 正好衔接。WatchdogSec 可配 sd_notify 做活性监控。', '# /etc/systemd/system/shop-api.service
[Unit]
Description=Shop API Server
After=network.target

[Service]
Type=simple
User=www-data
WorkingDirectory=/opt/shop
ExecStart=/opt/shop/server -config /opt/shop/config.yaml
EnvironmentFile=-/opt/shop/app.env
Restart=on-failure
RestartSec=3
TimeoutStopSec=20
LimitNOFILE=65535
NoNewPrivileges=true

[Install]
WantedBy=multi-user.target

# 生效与运维
# sudo systemctl daemon-reload
# sudo systemctl enable --now shop-api
# journalctl -u shop-api -f --since "1h ago" ', '工程', '', 312 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'systemd 托管 Go 服务');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'supervisor 进程守护', 'Python 系进程管理器的 Go 服务实践', 'Supervisor 是老牌进程管理工具（Python 实现），通过 ini 配置托管任意进程：/etc/supervisor/conf.d/app.conf 里 [program:app] 配 command、directory、autostart、autorestart=true、stdout_logfile、environment，supervisorctl reread + update 生效。

常用命令：supervisorctl status / start app / restart app / tail -f app。它负责崩溃拉起、日志滚动（stdout_logfile_maxbytes）、多进程组管理，web 界面（inet_http_server）可远程查看状态。

与 systemd 对比：systemd 是系统级标准、无额外依赖、功能更强（cgroup 资源限制、socket 激活）；supervisor 配置简单直观、跨发行版一致、自带日志切割，在老旧系统或容器内（无 systemd）更顺手。新项目上 systemd 优先，运维存量 supervisor 体系则延续即可。', '', '工程', '', 313 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'supervisor 进程守护');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'air 热重载开发', '保存即重启的本地开发体验', 'github.com/air-verse/air（原 cosmtrek/air）监听源码变化自动重新编译并重启进程，保存文件 1~2 秒后即可测试新代码，是 Gin 开发的事实标准工具。安装：go install github.com/air-verse/air@latest，项目根目录 air 即可（自动生成 .air.toml）。

.air.toml 关键配置：build.cmd（如 go build -o ./tmp/main ./cmd/server）、include_ext（go, tpl, yaml）、exclude_dir（tmp, vendor, node_modules）、exclude_regex（_test.go）；delay 防抖毫秒数避免编辑器多次保存触发重复构建。

进阶：root 指定项目根、bin 运行参数传环境变量（full_bin = "APP_ENV=dev ./tmp/main"）、proxy 配置把浏览器代理到服务端口实现页面自动刷新。与 delve 配合可断点调试（build 时加 -gcflags="all=-N -l"）。容器内开发也适用。', '# 安装
go install github.com/air-verse/air@latest

# .air.toml
root = "."
tmp_dir = "tmp"

[build]
  cmd = "go build -o ./tmp/main ./cmd/server"
  bin = "./tmp/main"
  include_ext = ["go", "tpl", "yaml", "html"]
  exclude_dir = ["tmp", "vendor", "node_modules", "uploads"]
  exclude_regex = ["_test.go"]
  delay = 800            # 毫秒，防抖

[misc]
  clean_on_exit = true

# 启动（项目根目录）
# air
# 修改 main.go 保存 → 自动重编译重启', '工程', '', 314 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'air 热重载开发');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'goreleaser 一键发布', '多平台构建、归档与 Homebrew 分发', 'goreleaser 是 Go 项目发布流水线标准工具：打 git tag 后一条命令完成多平台交叉编译（linux/darwin/windows × amd64/arm64）、压缩归档（tar.gz/zip）、checksums 文件、GitHub Release 发布、Homebrew tap 更新、Docker 镜像构建推送。

配置在 .goreleaser.yaml：builds 段配 env（CGO_ENABLED=0）、goos/goarch、ldflags 注入版本；archives 配格式与命名模板；checksum 用 sha256；release 用 GitHub token 自动建 Release 并附 changelog（按 conventional commits 分组）。

本地验证：goreleaser release --snapshot --clean（不打 tag 试跑）；发布：goreleaser release --clean。结合 GitHub Actions，tag 推送即全自动发布，CLI 工具分发体验拉满。还支持 nfpm 打 deb/rpm 包。', '# .goreleaser.yaml
version: 2
project_name: mycli
builds:
  - env:
      - CGO_ENABLED=0
    goos: [linux, darwin, windows]
    goarch: [amd64, arm64]
    ldflags:
      - -s -w -X main.version={{.Version}}
archives:
  - formats: [tar.gz]
    name_template: "{{ .ProjectName }}_{{ .Version }}_{{ .Os }}_{{ .Arch }}"
checksum:
  name_template: "checksums.txt"
release:
  draft: false
  prerelease: auto

# 使用
# goreleaser release --snapshot --clean   # 本地试跑
# git tag v1.2.0 && git push origin v1.2.0
# goreleaser release --clean              # 正式发布', '工程', '', 315 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = 'goreleaser 一键发布');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '容器镜像精简 distroless', '无 shell 无包管理器的最小攻击面', 'distroless（gcr.io/distroless/static-debian12）只含 CA 证书、时区数据与 /etc/passwd，没有 shell、包管理器、coreutils——攻击者进入容器后几乎无工具可用，镜像约 2MB 基座，是 Go 静态二进制的最佳运行底座。

选用 static 变体（纯静态二进制）；需要 glibc 时用 base 变体。调试痛点是没有 shell：用 docker debug（Docker Desktop）或 kubectl debug 挂 ephemeral 容器排障，或在 CI 阶段保留带 shell 的 debug 镜像标签。

对比路线：alpine（5MB，有 shell 与 apk，musl libc 偶尔有 DNS/兼容问题）、scratch（0 字节，需自己 COPY 证书与时区）、distroless（安全与便利平衡）。配合非 root USER、只读根文件系统 readOnlyRootFilesystem 达到生产安全基线。', '# Dockerfile 运行阶段用 distroless
FROM golang:1.23-alpine AS builder
WORKDIR /build
COPY . .
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /out/app ./cmd/server

FROM gcr.io/distroless/static-debian12:nonroot
WORKDIR /app
COPY --from=builder /out/app /app/server
USER nonroot:nonroot
EXPOSE 8080
ENTRYPOINT ["/app/server"]

# 构建与体积对比
# docker build -t app:distroless .
# docker images | grep app
# app:distroless  ~15MB   vs  alpine 版 ~25MB   vs  golang 版 ~800MB ', '工程', '', 316 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'framework' AND title = '容器镜像精简 distroless');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '旋转数组', '将数组向右轮转 k 个位置，要求原地完成', '题意：给定数组 nums 和整数 k，把数组整体向右轮转 k 个位置，要求原地修改。直接按映射搬运需要处理环状交换，最简洁的做法是三次翻转。

思路：先整体翻转，此时尾部 k 个元素到了最前面但顺序颠倒；再分别翻转前 k 个和剩余 n-k 个，即得结果。注意 k 先对 n 取模。时间复杂度 O(n)，空间复杂度 O(1)。', 'package main

import "fmt"

func rotate(nums []int, k int) {
	n := len(nums)
	if n == 0 {
		return
	}
	k %= n
	reverse(nums, 0, n-1)
	reverse(nums, 0, k-1)
	reverse(nums, k, n-1)
}

func reverse(a []int, l, r int) {
	for l < r {
		a[l], a[r] = a[r], a[l]
		l++
		r--
	}
}

func main() {
	a := []int{1, 2, 3, 4, 5, 6, 7}
	rotate(a, 3)
	fmt.Println(a) // 期望 [5 6 7 1 2 3 4]

	b := []int{-1, -100, 3, 99}
	rotate(b, 2)
	fmt.Println(b) // 期望 [3 99 -1 -100]

	c := []int{1}
	rotate(c, 5)
	fmt.Println(c) // 期望 [1]
}
', '数组', '中等', 118 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '旋转数组');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '插入区间', '在有序不重叠区间列表中插入新区间并合并', '题意：区间数组按起点有序且互不重叠，插入一个新区间并合并所有重叠的区间，返回结果。

思路：一趟扫描分三段处理。先原样收集所有终点小于新区间起点的区间；再不断扩张新区间，吞掉所有与它相交的区间；最后把剩余区间原样追加。时间 O(n)，额外空间 O(1)（不计输出）。', 'package main

import "fmt"

func insert(intervals [][]int, newInterval []int) [][]int {
	res := [][]int{}
	i, n := 0, len(intervals)
	for i < n && intervals[i][1] < newInterval[0] {
		res = append(res, intervals[i])
		i++
	}
	for i < n && intervals[i][0] <= newInterval[1] {
		if intervals[i][0] < newInterval[0] {
			newInterval[0] = intervals[i][0]
		}
		if intervals[i][1] > newInterval[1] {
			newInterval[1] = intervals[i][1]
		}
		i++
	}
	res = append(res, newInterval)
	for i < n {
		res = append(res, intervals[i])
		i++
	}
	return res
}

func main() {
	fmt.Println(insert([][]int{{1, 3}, {6, 9}}, []int{2, 5}))
	// 期望 [[1 5] [6 9]]
	fmt.Println(insert([][]int{{1, 2}, {3, 5}, {6, 7}, {8, 10}, {12, 16}}, []int{4, 8}))
	// 期望 [[1 2] [3 10] [12 16]]
	fmt.Println(insert([][]int{}, []int{5, 7})) // 期望 [[5 7]]
}
', '数组', '简单', 119 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '插入区间');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '除自身以外数组的乘积', '不用除法求每个位置除自身外的乘积', '题意：返回数组 answer，其中 answer[i] 等于 nums 中除 nums[i] 以外所有元素的乘积，要求 O(n) 且不能使用除法。

思路：answer[i] = i 左侧所有元素之积 × 右侧所有元素之积。第一遍从左到右把左积写入 answer；第二遍从右到左维护一个滚动右积，乘进 answer 即可。时间 O(n)，额外空间 O(1)（输出数组不计入）。', 'package main

import "fmt"

func productExceptSelf(nums []int) []int {
	n := len(nums)
	ans := make([]int, n)
	left := 1
	for i := 0; i < n; i++ {
		ans[i] = left
		left *= nums[i]
	}
	right := 1
	for i := n - 1; i >= 0; i-- {
		ans[i] *= right
		right *= nums[i]
	}
	return ans
}

func main() {
	fmt.Println(productExceptSelf([]int{1, 2, 3, 4}))       // 期望 [24 12 8 6]
	fmt.Println(productExceptSelf([]int{-1, 1, 0, -3, 3})) // 期望 [0 0 9 0 0]
}
', '数组', '中等', 120 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '除自身以外数组的乘积');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '螺旋矩阵', '按顺时针螺旋顺序返回矩阵所有元素', '题意：按从外到内、顺时针螺旋的顺序，返回矩阵中的所有元素。本质是模拟，难点在于边界收缩的时机。

思路：维护上、下、左、右四个边界，按 上→右→下→左 的顺序逐圈收集；每走完一条边就收缩对应边界，且在走下边和左边之前重新检查边界是否仍然有效，避免单行或单列时重复收集。时间 O(mn)，空间 O(1)。', 'package main

import "fmt"

func spiralOrder(matrix [][]int) []int {
	res := []int{}
	if len(matrix) == 0 {
		return res
	}
	top, bottom := 0, len(matrix)-1
	left, right := 0, len(matrix[0])-1
	for top <= bottom && left <= right {
		for j := left; j <= right; j++ {
			res = append(res, matrix[top][j])
		}
		top++
		for i := top; i <= bottom; i++ {
			res = append(res, matrix[i][right])
		}
		right--
		if top <= bottom {
			for j := right; j >= left; j-- {
				res = append(res, matrix[bottom][j])
			}
			bottom--
		}
		if left <= right {
			for i := bottom; i >= top; i-- {
				res = append(res, matrix[i][left])
			}
			left++
		}
	}
	return res
}

func main() {
	fmt.Println(spiralOrder([][]int{{1, 2, 3}, {4, 5, 6}, {7, 8, 9}}))
	// 期望 [1 2 3 6 9 8 7 4 5]
	fmt.Println(spiralOrder([][]int{{1, 2, 3, 4}, {5, 6, 7, 8}, {9, 10, 11, 12}}))
	// 期望 [1 2 3 4 8 12 11 10 9 5 6 7]
	fmt.Println(spiralOrder([][]int{{1, 2, 3}})) // 期望 [1 2 3]
}
', '数组', '简单', 121 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '螺旋矩阵');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '矩阵置零', '元素为 0 则将其所在行列全部置零', '题意：若矩阵中某元素为 0，则把它所在的整行整列都置为 0，要求原地完成。

思路：用矩阵的第一行和第一列充当标记数组：先扫描全矩阵，把含 0 的行首、列首置 0，并用两个布尔变量单独记录首行、首列本身是否含 0；再依据标记置零内部元素；最后处理首行首列。时间 O(mn)，空间 O(1)。', 'package main

import "fmt"

func setZeroes(matrix [][]int) {
	m, n := len(matrix), len(matrix[0])
	firstRow, firstCol := false, false
	for i := 0; i < m; i++ {
		for j := 0; j < n; j++ {
			if matrix[i][j] == 0 {
				if i == 0 {
					firstRow = true
				}
				if j == 0 {
					firstCol = true
				}
				matrix[i][0] = 0
				matrix[0][j] = 0
			}
		}
	}
	for i := 1; i < m; i++ {
		for j := 1; j < n; j++ {
			if matrix[i][0] == 0 || matrix[0][j] == 0 {
				matrix[i][j] = 0
			}
		}
	}
	if firstRow {
		for j := 0; j < n; j++ {
			matrix[0][j] = 0
		}
	}
	if firstCol {
		for i := 0; i < m; i++ {
			matrix[i][0] = 0
		}
	}
}

func main() {
	a := [][]int{{1, 1, 1}, {1, 0, 1}, {1, 1, 1}}
	setZeroes(a)
	fmt.Println(a) // 期望 [[1 0 1] [0 0 0] [1 0 1]]

	b := [][]int{{0, 1, 2, 0}, {3, 4, 5, 2}, {1, 3, 1, 5}}
	setZeroes(b)
	fmt.Println(b) // 期望 [[0 0 0 0] [0 4 5 0] [0 3 1 0]]
}
', '数组', '简单', 122 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '矩阵置零');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '寻找重复数', 'n+1 个 1~n 的数中找唯一重复数', '题意：数组长度为 n+1，元素取值都在 [1,n]，恰有一个数字重复出现（可能多次），不修改数组找出它。

思路：把下标到值的映射看成链表 next(i)=nums[i]，重复数就是环的入口。用 Floyd 判圈：快慢指针先在环内相遇；再让一个指针从头出发，两指针同速前进，再次相遇处即环入口，也就是重复数。时间 O(n)，空间 O(1)。', 'package main

import "fmt"

func findDuplicate(nums []int) int {
	slow, fast := nums[0], nums[nums[0]]
	for slow != fast {
		slow = nums[slow]
		fast = nums[nums[fast]]
	}
	slow = 0
	for slow != fast {
		slow = nums[slow]
		fast = nums[fast]
	}
	return slow
}

func main() {
	fmt.Println(findDuplicate([]int{1, 3, 4, 2, 2})) // 期望 2
	fmt.Println(findDuplicate([]int{3, 1, 3, 4, 2})) // 期望 3
	fmt.Println(findDuplicate([]int{1, 1}))          // 期望 1
}
', '数组', '中等', 123 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '寻找重复数');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '最长连续序列', 'O(n) 求最长连续整数序列长度', '题意：找出数组中最长连续元素序列（如 1、2、3、4）的长度，序列元素不要求在原数组中相邻，要求 O(n) 时间。

思路：先把所有数放入哈希集合。遍历集合时只从序列起点（即 v-1 不在集合中的数）开始向后扩展计数，这样每个元素最多被访问两次，均摊 O(n)。若对每个数都无脑向后数会退化为 O(n²)，起点判断是优化的关键。', 'package main

import "fmt"

func longestConsecutive(nums []int) int {
	set := map[int]bool{}
	for _, v := range nums {
		set[v] = true
	}
	best := 0
	for v := range set {
		if !set[v-1] {
			cur, length := v, 1
			for set[cur+1] {
				cur++
				length++
			}
			if length > best {
				best = length
			}
		}
	}
	return best
}

func main() {
	fmt.Println(longestConsecutive([]int{100, 4, 200, 1, 3, 2})) // 期望 4
	fmt.Println(longestConsecutive([]int{0, 3, 7, 2, 5, 8, 4, 6, 1})) // 期望 9
	fmt.Println(longestConsecutive([]int{}))                    // 期望 0
}
', '数组', '中等', 124 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '最长连续序列');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '搜索二维矩阵 II', '行列均升序的矩阵中搜索目标值', '题意：矩阵每行从左到右递增、每列从上到下递增，判断 target 是否存在。与全矩阵二分版本不同，这里每行每列各自有序但行间无整体顺序。

思路：从右上角出发。当前值等于 target 即返回；大于 target 说明该列下方都更大，左移一列；小于 target 说明该行左侧都更小，下移一行。每步排除一行或一列，时间 O(m+n)，空间 O(1)。', 'package main

import "fmt"

func searchMatrix(matrix [][]int, target int) bool {
	if len(matrix) == 0 {
		return false
	}
	i, j := 0, len(matrix[0])-1
	for i < len(matrix) && j >= 0 {
		if matrix[i][j] == target {
			return true
		}
		if matrix[i][j] > target {
			j--
		} else {
			i++
		}
	}
	return false
}

func main() {
	m := [][]int{
		{1, 4, 7, 11, 15},
		{2, 5, 8, 12, 19},
		{3, 6, 9, 16, 22},
		{10, 13, 14, 17, 24},
		{18, 21, 23, 26, 30},
	}
	fmt.Println(searchMatrix(m, 5))  // 期望 true
	fmt.Println(searchMatrix(m, 20)) // 期望 false
	fmt.Println(searchMatrix([][]int{}, 1)) // 期望 false
}
', '数组', '中等', 125 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '搜索二维矩阵 II');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '缺失的第一个正数', 'O(n) 时间 O(1) 空间找最小缺失正整数', '题意：找出未排序数组中缺失的最小正整数，要求 O(n) 时间、O(1) 空间。

思路：答案必在 [1,n+1] 之间。利用数组本身做哈希：把值 v（在 [1,n] 内）交换到下标 v-1 的位置，超出范围的值忽略；完成后第一个 nums[i]≠i+1 的位置对应答案 i+1，全部就位则答案是 n+1。每个元素最多交换一次，均摊 O(n)。', 'package main

import "fmt"

func firstMissingPositive(nums []int) int {
	n := len(nums)
	for i := 0; i < n; i++ {
		for nums[i] >= 1 && nums[i] <= n && nums[nums[i]-1] != nums[i] {
			nums[nums[i]-1], nums[i] = nums[i], nums[nums[i]-1]
		}
	}
	for i := 0; i < n; i++ {
		if nums[i] != i+1 {
			return i + 1
		}
	}
	return n + 1
}

func main() {
	fmt.Println(firstMissingPositive([]int{1, 2, 0}))       // 期望 3
	fmt.Println(firstMissingPositive([]int{3, 4, -1, 1}))   // 期望 2
	fmt.Println(firstMissingPositive([]int{7, 8, 9, 11, 12})) // 期望 1
}
', '数组', '困难', 126 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '缺失的第一个正数');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '移动零', '把 0 全部移到末尾且保持非零相对顺序', '题意：原地把所有 0 移到数组末尾，同时保持非零元素的相对顺序不变。

思路：快慢双指针。慢指针 slow 指向下一个非零元素应存放的位置；快指针遍历数组，遇到非零就与 slow 位置交换并让 slow 前进。由于交换把 0 换到了后面，slow 之前始终是有序的非零元素。时间 O(n)，空间 O(1)。', 'package main

import "fmt"

func moveZeroes(nums []int) {
	slow := 0
	for fast := 0; fast < len(nums); fast++ {
		if nums[fast] != 0 {
			nums[slow], nums[fast] = nums[fast], nums[slow]
			slow++
		}
	}
}

func main() {
	a := []int{0, 1, 0, 3, 12}
	moveZeroes(a)
	fmt.Println(a) // 期望 [1 3 12 0 0]

	b := []int{0}
	moveZeroes(b)
	fmt.Println(b) // 期望 [0]

	c := []int{1, 2, 3}
	moveZeroes(c)
	fmt.Println(c) // 期望 [1 2 3]
}
', '双指针', '简单', 127 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '移动零');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '最长公共前缀', '求字符串数组的最长公共前缀', '题意：返回字符串数组中最长的公共前缀，若不存在则返回空串。

思路：以第一个字符串为候选前缀，逐个与其余字符串比较：只要当前字符串不以该前缀开头，就不断缩短前缀（去掉最后一个字符），前缀缩到空可提前返回。时间 O(S)，S 为所有字符串的字符总数，空间 O(1)。', 'package main

import (
	"fmt"
	"strings"
)

func longestCommonPrefix(strs []string) string {
	if len(strs) == 0 {
		return ""
	}
	prefix := strs[0]
	for _, s := range strs[1:] {
		for !strings.HasPrefix(s, prefix) {
			prefix = prefix[:len(prefix)-1]
			if prefix == "" {
				return ""
			}
		}
	}
	return prefix
}

func main() {
	fmt.Println(longestCommonPrefix([]string{"flower", "flow", "flight"})) // 期望 fl
	fmt.Println(longestCommonPrefix([]string{"dog", "racecar", "car"}))    // 期望 ""
	fmt.Println(longestCommonPrefix([]string{"abc"}))                      // 期望 abc
}
', '字符串', '简单', 128 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '最长公共前缀');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '找不同', '找出 t 比 s 多出的那个字符', '题意：字符串 t 由 s 随机打乱后再添加一个字符得到，找出这个多出的字符。

思路：异或法最巧妙——相同字符成对出现时会被异或抵消，把 s 和 t 的所有字符全部异或一遍，最后剩下的就是多出的那个字符。也可用计数法：统计两个串的字符频次再求差。时间 O(n)，空间 O(1)。', 'package main

import "fmt"

func findTheDifference(s, t string) byte {
	var x byte
	for i := 0; i < len(s); i++ {
		x ^= s[i]
	}
	for i := 0; i < len(t); i++ {
		x ^= t[i]
	}
	return x
}

func main() {
	fmt.Println(string(findTheDifference("abcd", "abcde"))) // 期望 e
	fmt.Println(string(findTheDifference("", "y")))         // 期望 y
	fmt.Println(string(findTheDifference("ae", "aea")))     // 期望 a
}
', '字符串', '简单', 129 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '找不同');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '二进制求和', '计算两个二进制字符串的和', '题意：给定两个只含 0 和 1 的二进制字符串，返回它们的和（仍用二进制字符串表示）。

思路：模拟竖式加法。双指针从两个串末尾同时出发，维护进位 carry，逐位相加并把结果位（sum 模 2）追加到字节切片，最后整体反转得到答案。循环条件是任一指针未走完或仍有进位。时间 O(max(m,n))，空间 O(1)（不计输出）。', 'package main

import "fmt"

func addBinary(a, b string) string {
	i, j := len(a)-1, len(b)-1
	carry := 0
	res := []byte{}
	for i >= 0 || j >= 0 || carry > 0 {
		sum := carry
		if i >= 0 {
			sum += int(a[i] - ''0'')
			i--
		}
		if j >= 0 {
			sum += int(b[j] - ''0'')
			j--
		}
		res = append(res, byte(''0''+sum%2))
		carry = sum / 2
	}
	for l, r := 0, len(res)-1; l < r; l, r = l+1, r-1 {
		res[l], res[r] = res[r], res[l]
	}
	return string(res)
}

func main() {
	fmt.Println(addBinary("11", "1"))     // 期望 100
	fmt.Println(addBinary("1010", "1011")) // 期望 10101
	fmt.Println(addBinary("0", "0"))      // 期望 0
}
', '字符串', '简单', 130 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '二进制求和');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', 'KMP 模式匹配', 'O(n+m) 求模式串在主串中的位置', '题意：返回模式串 p 在主串 s 中首次出现的下标，不存在返回 -1，要求 O(n+m)。

思路：KMP 的核心是 next 数组——next[i] 表示 p 的前 i 个字符中最长相等真前缀与真后缀的长度。匹配失败时主串指针不回退，而是让模式串指针跳到 next[j-1] 继续比较；next 数组本身也用同样的自我匹配过程预处理。两段均为均摊线性，是手写字符串匹配的标杆题。', 'package main

import "fmt"

func strStrKMP(s, p string) int {
	if p == "" {
		return 0
	}
	n, m := len(s), len(p)
	next := make([]int, m)
	for i, j := 1, 0; i < m; i++ {
		for j > 0 && p[i] != p[j] {
			j = next[j-1]
		}
		if p[i] == p[j] {
			j++
		}
		next[i] = j
	}
	for i, j := 0, 0; i < n; i++ {
		for j > 0 && s[i] != p[j] {
			j = next[j-1]
		}
		if s[i] == p[j] {
			j++
		}
		if j == m {
			return i - m + 1
		}
	}
	return -1
}

func main() {
	fmt.Println(strStrKMP("mississippi", "issip")) // 期望 4
	fmt.Println(strStrKMP("aaaaa", "aab"))         // 期望 -1
	fmt.Println(strStrKMP("hello", "ll"))          // 期望 2
	fmt.Println(strStrKMP("abc", ""))              // 期望 0
}
', '字符串', '困难', 131 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = 'KMP 模式匹配');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '最大岛屿面积', '求网格中最大连通陆地块的面积', '题意：二维网格中 1 表示陆地、0 表示水，求最大岛屿（四连通的 1 组成的块）的面积。

思路：遍历网格，遇到未访问的陆地就做 DFS：把当前格子置 0（相当于标记已访问，避免重复计数），并递归四个方向累加面积，取所有岛屿面积的最大值。时间 O(mn)，空间最坏 O(mn)（递归栈）。', 'package main

import "fmt"

func maxAreaOfIsland(grid [][]int) int {
	best := 0
	var dfs func(i, j int) int
	dfs = func(i, j int) int {
		if i < 0 || i >= len(grid) || j < 0 || j >= len(grid[0]) || grid[i][j] == 0 {
			return 0
		}
		grid[i][j] = 0
		return 1 + dfs(i+1, j) + dfs(i-1, j) + dfs(i, j+1) + dfs(i, j-1)
	}
	for i := range grid {
		for j := range grid[i] {
			if grid[i][j] == 1 {
				if a := dfs(i, j); a > best {
					best = a
				}
			}
		}
	}
	return best
}

func main() {
	fmt.Println(maxAreaOfIsland([][]int{{1, 1, 0}, {1, 0, 0}, {0, 0, 1}})) // 期望 3
	fmt.Println(maxAreaOfIsland([][]int{{0, 0}, {0, 0}}))                  // 期望 0
	fmt.Println(maxAreaOfIsland([][]int{{1}}))                             // 期望 1
}
', '数组', '简单', 132 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '最大岛屿面积');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '解码字符串', '还原 k[字符串] 形式的编码', '题意：编码规则为 k[字符串]，表示方括号内字符串重复 k 次，允许嵌套，要求还原原字符串。

思路：用两个栈分别保存重复次数和进入括号前的已拼内容。遇数字累加构造 k；遇 [ 把 k 与当前串入栈并清空；遇 ] 弹出 k 与上一层字符串，把当前串重复 k 次后拼到上一层后面；字母直接追加。时间 O(输出长度)，是栈处理嵌套结构的经典题。', 'package main

import (
	"fmt"
	"strings"
)

func decodeString(s string) string {
	var numStack []int
	var strStack []string
	cur, num := "", 0
	for i := 0; i < len(s); i++ {
		ch := s[i]
		switch {
		case ch >= ''0'' && ch <= ''9'':
			num = num*10 + int(ch-''0'')
		case ch == ''['':
			numStack = append(numStack, num)
			strStack = append(strStack, cur)
			num, cur = 0, ""
		case ch == '']'':
			k := numStack[len(numStack)-1]
			numStack = numStack[:len(numStack)-1]
			prev := strStack[len(strStack)-1]
			strStack = strStack[:len(strStack)-1]
			cur = prev + strings.Repeat(cur, k)
		default:
			cur += string(ch)
		}
	}
	return cur
}

func main() {
	fmt.Println(decodeString("3[a]2[bc]"))       // 期望 aaabcbc
	fmt.Println(decodeString("3[a2[c]]"))        // 期望 accaccacc
	fmt.Println(decodeString("2[abc]3[cd]ef"))   // 期望 abcabccdcdcdef
}
', '字符串', '中等', 133 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '解码字符串');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '字符串压缩', '行程压缩字符数组并返回新长度', '题意：对字符数组做行程压缩：连续相同字符替换为 字符+次数（次数为 1 时省略），返回压缩后的新长度，要求原地完成。

思路：读指针扫描分组，写指针负责落盘。每组先写字符本身，若计数大于 1 再把计数逐位写入（用 strconv.Itoa 转换）。扫描结束后返回写指针位置。时间 O(n)，空间 O(1)。', 'package main

import (
	"fmt"
	"strconv"
)

func compress(chars []byte) int {
	write, read := 0, 0
	for read < len(chars) {
		ch := chars[read]
		count := 0
		for read < len(chars) && chars[read] == ch {
			read++
			count++
		}
		chars[write] = ch
		write++
		if count > 1 {
			for _, d := range []byte(strconv.Itoa(count)) {
				chars[write] = d
				write++
			}
		}
	}
	return write
}

func main() {
	a := []byte{''a'', ''a'', ''b'', ''b'', ''c'', ''c'', ''c''}
	n := compress(a)
	fmt.Println(n, string(a[:n])) // 期望 6 a2b2c3

	b := []byte{''a''}
	n = compress(b)
	fmt.Println(n, string(b[:n])) // 期望 1 a

	c := []byte{''a'', ''b'', ''b'', ''b'', ''b'', ''b'', ''b'', ''b'', ''b'', ''b'', ''b'', ''b'', ''b''}
	n = compress(c)
	fmt.Println(n, string(c[:n])) // 期望 4 ab12
}
', '字符串', '简单', 134 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '字符串压缩');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '旋转字符串', '判断 goal 是否为 s 旋转若干次的结果', '题意：判断 goal 是否可以通过对 s 旋转若干次得到（旋转指把首字符移到末尾）。

思路：s+s 中包含了 s 的所有旋转形态，因此只需判断两者长度相等，且 goal 是 s+s 的子串。例如 abcdeabcde 中包含 cdeab。时间复杂度取决于子串匹配，使用内置 Contains 近似 O(n)，空间 O(n)。', 'package main

import (
	"fmt"
	"strings"
)

func rotateString(s, goal string) bool {
	if len(s) != len(goal) {
		return false
	}
	return strings.Contains(s+s, goal)
}

func main() {
	fmt.Println(rotateString("abcde", "cdeab")) // 期望 true
	fmt.Println(rotateString("abcde", "abced")) // 期望 false
	fmt.Println(rotateString("aa", "aa"))       // 期望 true
}
', '字符串', '简单', 135 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '旋转字符串');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '反转字符串中的单词', '按单词反转句子并规整空格', '题意：反转句子中单词的顺序，单词之间只保留单个空格，并去除首尾空格。

思路：strings.Fields 一步完成按空白切分并丢弃空串，再双指针原地反转单词切片，最后用单个空格拼接即可。时间 O(n)，空间 O(n)。若面试要求不用内置切分，可以先反转整个字符串、再逐个反转每个单词。', 'package main

import (
	"fmt"
	"strings"
)

func reverseWords(s string) string {
	words := strings.Fields(s)
	for i, j := 0, len(words)-1; i < j; i, j = i+1, j-1 {
		words[i], words[j] = words[j], words[i]
	}
	return strings.Join(words, " ")
}

func main() {
	fmt.Println(reverseWords("the sky is blue"))   // 期望 blue is sky the
	fmt.Println(reverseWords("  hello world  "))   // 期望 world hello
	fmt.Println(reverseWords("a good   example"))  // 期望 example good a
}
', '字符串', '简单', 136 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '反转字符串中的单词');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '环形链表', '判断链表中是否存在环', '题意：判断链表中是否存在环（某节点的 next 指向了前面的节点）。

思路：Floyd 快慢指针。快指针每次走两步、慢指针走一步，若存在环，两指针必然在环内相遇；若快指针走到 nil 则无环。时间 O(n)，空间 O(1)。也可以用哈希集合记录访问过的节点，代价是 O(n) 空间。', 'package main

import "fmt"

type ListNode struct {
	Val  int
	Next *ListNode
}

func hasCycle(head *ListNode) bool {
	slow, fast := head, head
	for fast != nil && fast.Next != nil {
		slow = slow.Next
		fast = fast.Next.Next
		if slow == fast {
			return true
		}
	}
	return false
}

func buildList(vals []int) *ListNode {
	dummy := &ListNode{}
	cur := dummy
	for _, v := range vals {
		cur.Next = &ListNode{Val: v}
		cur = cur.Next
	}
	return dummy.Next
}

func main() {
	fmt.Println(hasCycle(buildList([]int{1, 2, 3, 4}))) // 期望 false

	head := buildList([]int{3, 2, 0, -4})
	tail := head
	for tail.Next != nil {
		tail = tail.Next
	}
	tail.Next = head.Next // 构造环：尾节点指回第二个节点
	fmt.Println(hasCycle(head)) // 期望 true

	fmt.Println(hasCycle(buildList([]int{1}))) // 期望 false
}
', '链表', '简单', 137 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '环形链表');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '删除链表的倒数第 N 个节点', '一趟扫描删除倒数第 n 个节点', '题意：删除链表的倒数第 n 个节点，并返回头节点（n 保证合法）。

思路：一趟扫描。先设哑节点简化头节点被删的边界；快指针从哑节点出发先走 n 步，再与慢指针同步前进；当快指针到达尾节点时，慢指针恰好停在倒数第 n 个节点的前驱位置，执行删除即可。时间 O(n)，空间 O(1)。', 'package main

import "fmt"

type ListNode struct {
	Val  int
	Next *ListNode
}

func removeNthFromEnd(head *ListNode, n int) *ListNode {
	dummy := &ListNode{Next: head}
	fast, slow := dummy, dummy
	for i := 0; i < n; i++ {
		fast = fast.Next
	}
	for fast.Next != nil {
		fast = fast.Next
		slow = slow.Next
	}
	slow.Next = slow.Next.Next
	return dummy.Next
}

func buildList(vals []int) *ListNode {
	dummy := &ListNode{}
	cur := dummy
	for _, v := range vals {
		cur.Next = &ListNode{Val: v}
		cur = cur.Next
	}
	return dummy.Next
}

func printList(head *ListNode) {
	for p := head; p != nil; p = p.Next {
		fmt.Print(p.Val, " ")
	}
	fmt.Println()
}

func main() {
	printList(removeNthFromEnd(buildList([]int{1, 2, 3, 4, 5}), 2)) // 期望 1 2 3 5
	printList(removeNthFromEnd(buildList([]int{1}), 1))             // 期望 （空行）
	printList(removeNthFromEnd(buildList([]int{1, 2}), 1))          // 期望 1
}
', '链表', '简单', 138 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '删除链表的倒数第 N 个节点');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '两两交换链表中的节点', '交换相邻节点（交换节点而非值）', '题意：给定链表，两两交换相邻节点（必须交换节点本身，不能只改值），返回新的头节点。

思路：哑节点 prev 指向待交换对的前驱，设 a=prev.Next、b=a.Next，三步改链：a.Next=b.Next、b.Next=a、prev.Next=b，然后 prev 前进到 a 继续处理下一对。时间 O(n)，空间 O(1)。递归写法同样简洁但要占用 O(n) 栈空间。', 'package main

import "fmt"

type ListNode struct {
	Val  int
	Next *ListNode
}

func swapPairs(head *ListNode) *ListNode {
	dummy := &ListNode{Next: head}
	prev := dummy
	for prev.Next != nil && prev.Next.Next != nil {
		a := prev.Next
		b := a.Next
		a.Next = b.Next
		b.Next = a
		prev.Next = b
		prev = a
	}
	return dummy.Next
}

func buildList(vals []int) *ListNode {
	dummy := &ListNode{}
	cur := dummy
	for _, v := range vals {
		cur.Next = &ListNode{Val: v}
		cur = cur.Next
	}
	return dummy.Next
}

func printList(head *ListNode) {
	for p := head; p != nil; p = p.Next {
		fmt.Print(p.Val, " ")
	}
	fmt.Println()
}

func main() {
	printList(swapPairs(buildList([]int{1, 2, 3, 4}))) // 期望 2 1 4 3
	printList(swapPairs(buildList([]int{1})))          // 期望 1
	printList(swapPairs(buildList([]int{1, 2, 3})))    // 期望 2 1 3
}
', '链表', '中等', 139 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '两两交换链表中的节点');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '复制带随机指针的链表', '深拷贝含 random 指针的链表', '题意：深拷贝一个带 random 指针的链表，random 可以指向任意节点或 nil。

思路：哈希表记录原节点到副本节点的映射。第一遍为每个节点创建副本；第二遍按映射连接 next 与 random——因为 random 可能指向后面的节点，必须等所有副本建好后才能连线。时间 O(n)，空间 O(n)。进阶做法是在原链表中穿插副本节点，把空间降到 O(1)。', 'package main

import "fmt"

type Node struct {
	Val    int
	Next   *Node
	Random *Node
}

func copyRandomList(head *Node) *Node {
	if head == nil {
		return nil
	}
	m := map[*Node]*Node{}
	for cur := head; cur != nil; cur = cur.Next {
		m[cur] = &Node{Val: cur.Val}
	}
	for cur := head; cur != nil; cur = cur.Next {
		m[cur].Next = m[cur.Next]
		m[cur].Random = m[cur.Random]
	}
	return m[head]
}

func printNodes(head *Node) {
	for p := head; p != nil; p = p.Next {
		r := -1
		if p.Random != nil {
			r = p.Random.Val
		}
		fmt.Print(p.Val, "(", r, ") ")
	}
	fmt.Println()
}

func main() {
	a := &Node{Val: 1}
	b := &Node{Val: 2}
	c := &Node{Val: 3}
	a.Next = b
	b.Next = c
	a.Random = c
	b.Random = a

	cp := copyRandomList(a)
	printNodes(a)  // 期望 1(3) 2(1) 3(-1)
	printNodes(cp) // 期望 1(3) 2(1) 3(-1)
	fmt.Println(cp != a, cp.Next != b) // 期望 true true（确为深拷贝）
}
', '链表', '中等', 140 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '复制带随机指针的链表');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '排序链表', 'O(n log n) 时间排序链表', '题意：在 O(n log n) 时间内排序链表（进阶要求 O(1) 空间）。

思路：归并排序天然适合链表。快慢指针找中点并断开成两半，递归排序两半后用哑节点双指针归并。递归深度 O(log n)，每层归并 O(n)。若严格要求 O(1) 空间，可改为自底向上的迭代归并：按子表长度 1、2、4……逐轮合并。', 'package main

import "fmt"

type ListNode struct {
	Val  int
	Next *ListNode
}

func sortList(head *ListNode) *ListNode {
	if head == nil || head.Next == nil {
		return head
	}
	slow, fast := head, head.Next
	for fast != nil && fast.Next != nil {
		slow = slow.Next
		fast = fast.Next.Next
	}
	mid := slow.Next
	slow.Next = nil
	left := sortList(head)
	right := sortList(mid)
	dummy := &ListNode{}
	cur := dummy
	for left != nil && right != nil {
		if left.Val < right.Val {
			cur.Next = left
			left = left.Next
		} else {
			cur.Next = right
			right = right.Next
		}
		cur = cur.Next
	}
	if left != nil {
		cur.Next = left
	}
	if right != nil {
		cur.Next = right
	}
	return dummy.Next
}

func buildList(vals []int) *ListNode {
	dummy := &ListNode{}
	cur := dummy
	for _, v := range vals {
		cur.Next = &ListNode{Val: v}
		cur = cur.Next
	}
	return dummy.Next
}

func printList(head *ListNode) {
	for p := head; p != nil; p = p.Next {
		fmt.Print(p.Val, " ")
	}
	fmt.Println()
}

func main() {
	printList(sortList(buildList([]int{4, 2, 1, 3})))    // 期望 1 2 3 4
	printList(sortList(buildList([]int{-1, 5, 3, 4, 0}))) // 期望 -1 0 3 4 5
	printList(sortList(nil))                             // 期望 （空行）
}
', '链表', '中等', 141 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '排序链表');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '二叉树后序遍历（非递归）', '用迭代方式完成后序遍历', '题意：不使用递归，返回二叉树的后序遍历结果（左→右→根）。

思路：利用后序与 根→右→左 的逆序关系：按前序的变形遍历——弹出节点先记录，再压左子树、压右子树，使访问顺序为 根→右→左，最后把结果整体反转即得后序。时间 O(n)，空间 O(n)。也可用双栈法或记录最近访问节点的一次遍历法。', 'package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func postorderTraversal(root *TreeNode) []int {
	res := []int{}
	if root == nil {
		return res
	}
	stack := []*TreeNode{root}
	for len(stack) > 0 {
		node := stack[len(stack)-1]
		stack = stack[:len(stack)-1]
		res = append(res, node.Val)
		if node.Left != nil {
			stack = append(stack, node.Left)
		}
		if node.Right != nil {
			stack = append(stack, node.Right)
		}
	}
	for i, j := 0, len(res)-1; i < j; i, j = i+1, j-1 {
		res[i], res[j] = res[j], res[i]
	}
	return res
}

func main() {
	root := &TreeNode{Val: 1, Right: &TreeNode{Val: 2, Left: &TreeNode{Val: 3}}}
	fmt.Println(postorderTraversal(root)) // 期望 [3 2 1]
	fmt.Println(postorderTraversal(nil))  // 期望 []
	root2 := &TreeNode{Val: 1, Left: &TreeNode{Val: 2}, Right: &TreeNode{Val: 3}}
	fmt.Println(postorderTraversal(root2)) // 期望 [2 3 1]
}
', '树', '简单', 142 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '二叉树后序遍历（非递归）');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '二叉树的最小深度', '求根到最近叶子的最短路径长度', '题意：求根节点到最近叶子节点的最短路径长度（叶子指无左右孩子的节点）。

思路：递归。空树深度为 0；叶子返回 1；若只有一侧子树，必须取该侧深度加一（不能取 0，因为空侧不构成叶子）；两侧都存在则取较小者加一。最常见的错误是直接用 min(左,右)+1 而忽略单侧为空的情况。时间 O(n)。', 'package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func minDepth(root *TreeNode) int {
	if root == nil {
		return 0
	}
	l, r := minDepth(root.Left), minDepth(root.Right)
	if l == 0 {
		return r + 1
	}
	if r == 0 {
		return l + 1
	}
	if l < r {
		return l + 1
	}
	return r + 1
}

func main() {
	root := &TreeNode{Val: 3, Left: &TreeNode{Val: 9},
		Right: &TreeNode{Val: 20, Left: &TreeNode{Val: 15}, Right: &TreeNode{Val: 7}}}
	fmt.Println(minDepth(root)) // 期望 2

	chain := &TreeNode{Val: 2, Right: &TreeNode{Val: 3, Right: &TreeNode{Val: 4, Right: &TreeNode{Val: 5, Right: &TreeNode{Val: 6}}}}}
	fmt.Println(minDepth(chain)) // 期望 5
	fmt.Println(minDepth(nil))   // 期望 0
}
', '树', '简单', 143 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '二叉树的最小深度');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '验证二叉搜索树', '判断二叉树是否为合法 BST', '题意：判断二叉树是否为合法二叉搜索树：左子树所有值小于根，右子树所有值大于根，且左右子树各自也是 BST。

思路：BST 的中序遍历必为严格递增序列，因此递归中序时记录上一个访问值 prev，发现当前值不大于 prev 即返回 false。另一种常用写法是上下界法：递归时给每个节点传递开区间 (min,max)。时间 O(n)，空间 O(h)。', 'package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func isValidBST(root *TreeNode) bool {
	var prev *int
	var inorder func(n *TreeNode) bool
	inorder = func(n *TreeNode) bool {
		if n == nil {
			return true
		}
		if !inorder(n.Left) {
			return false
		}
		if prev != nil && n.Val <= *prev {
			return false
		}
		v := n.Val
		prev = &v
		return inorder(n.Right)
	}
	return inorder(root)
}

func main() {
	ok := &TreeNode{Val: 2, Left: &TreeNode{Val: 1}, Right: &TreeNode{Val: 3}}
	fmt.Println(isValidBST(ok)) // 期望 true

	bad := &TreeNode{Val: 5, Left: &TreeNode{Val: 1},
		Right: &TreeNode{Val: 4, Left: &TreeNode{Val: 3}, Right: &TreeNode{Val: 6}}}
	fmt.Println(isValidBST(bad)) // 期望 false

	dup := &TreeNode{Val: 2, Left: &TreeNode{Val: 2}, Right: &TreeNode{Val: 2}}
	fmt.Println(isValidBST(dup)) // 期望 false
}
', '树', '中等', 144 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '验证二叉搜索树');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '二叉搜索树中的插入操作', '向 BST 插入新节点并返回根', '题意：向 BST 中插入值为 val 的新节点（保证 val 不存在），返回插入后的根节点。

思路：利用 BST 性质定位插入点：val 小于当前节点走左子树，否则走右子树，走到空指针处新建节点。递归写法把子问题的返回值接回对应子树指针即可，无需额外记录父节点。时间 O(h)，平衡时 O(log n)，退化成链时 O(n)。', 'package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func insertIntoBST(root *TreeNode, val int) *TreeNode {
	if root == nil {
		return &TreeNode{Val: val}
	}
	if val < root.Val {
		root.Left = insertIntoBST(root.Left, val)
	} else {
		root.Right = insertIntoBST(root.Right, val)
	}
	return root
}

func inorderOf(root *TreeNode, res *[]int) {
	if root == nil {
		return
	}
	inorderOf(root.Left, res)
	*res = append(*res, root.Val)
	inorderOf(root.Right, res)
}

func main() {
	root := &TreeNode{Val: 4, Left: &TreeNode{Val: 2, Left: &TreeNode{Val: 1}, Right: &TreeNode{Val: 3}}, Right: &TreeNode{Val: 7}}
	root = insertIntoBST(root, 5)
	var res []int
	inorderOf(root, &res)
	fmt.Println(res) // 期望 [1 2 3 4 5 7]

	var empty *TreeNode
	empty = insertIntoBST(empty, 5)
	res = nil
	inorderOf(empty, &res)
	fmt.Println(res) // 期望 [5]
}
', '树', '简单', 145 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '二叉搜索树中的插入操作');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '删除二叉搜索树中的节点', '删除 BST 中指定值的节点', '题意：删除 BST 中值为 key 的节点并返回根节点。

思路：先按 BST 性质查找目标；删除分三种情况：无孩子直接删；只有一个孩子用孩子顶替；有两个孩子则用右子树最小节点（中序后继）的值覆盖当前节点，再递归删除那个后继节点，把双孩子问题转化为单孩子问题。时间 O(h)。', 'package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func deleteNode(root *TreeNode, key int) *TreeNode {
	if root == nil {
		return nil
	}
	if key < root.Val {
		root.Left = deleteNode(root.Left, key)
	} else if key > root.Val {
		root.Right = deleteNode(root.Right, key)
	} else {
		if root.Left == nil {
			return root.Right
		}
		if root.Right == nil {
			return root.Left
		}
		minNode := root.Right
		for minNode.Left != nil {
			minNode = minNode.Left
		}
		root.Val = minNode.Val
		root.Right = deleteNode(root.Right, minNode.Val)
	}
	return root
}

func inorderOf(root *TreeNode, res *[]int) {
	if root == nil {
		return
	}
	inorderOf(root.Left, res)
	*res = append(*res, root.Val)
	inorderOf(root.Right, res)
}

func main() {
	root := &TreeNode{Val: 5,
		Left:  &TreeNode{Val: 3, Left: &TreeNode{Val: 2}, Right: &TreeNode{Val: 4}},
		Right: &TreeNode{Val: 6, Right: &TreeNode{Val: 7}}}
	root = deleteNode(root, 3)
	var res []int
	inorderOf(root, &res)
	fmt.Println(res) // 期望 [2 4 5 6 7]

	root = deleteNode(root, 0)
	res = nil
	inorderOf(root, &res)
	fmt.Println(res) // 期望 [2 4 5 6 7]（不存在则不变）
}
', '树', '中等', 146 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '删除二叉搜索树中的节点');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '路径总和 II', '找出所有和为目标值的根到叶路径', '题意：找出所有从根节点到叶子节点、节点值之和等于 targetSum 的路径。

思路：DFS 回溯。path 记录当前路径，每到一个节点把值加入 path 并扣减剩余目标；到达叶子且剩余为 0 时复制一份 path 存入答案（必须拷贝，否则回溯会改掉已保存的结果）；返回前弹出当前节点。时间 O(n)，空间 O(h)。', 'package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func pathSum(root *TreeNode, targetSum int) [][]int {
	res := [][]int{}
	path := []int{}
	var dfs func(n *TreeNode, remain int)
	dfs = func(n *TreeNode, remain int) {
		if n == nil {
			return
		}
		path = append(path, n.Val)
		remain -= n.Val
		if n.Left == nil && n.Right == nil && remain == 0 {
			cp := make([]int, len(path))
			copy(cp, path)
			res = append(res, cp)
		}
		dfs(n.Left, remain)
		dfs(n.Right, remain)
		path = path[:len(path)-1]
	}
	dfs(root, targetSum)
	return res
}

func main() {
	root := &TreeNode{Val: 5,
		Left:  &TreeNode{Val: 4, Left: &TreeNode{Val: 11, Left: &TreeNode{Val: 7}, Right: &TreeNode{Val: 2}}},
		Right: &TreeNode{Val: 8, Left: &TreeNode{Val: 13}, Right: &TreeNode{Val: 4, Left: &TreeNode{Val: 5}, Right: &TreeNode{Val: 1}}}}
	fmt.Println(pathSum(root, 22)) // 期望 [[5 4 11 2] [5 8 4 5]]

	small := &TreeNode{Val: 1, Left: &TreeNode{Val: 2}, Right: &TreeNode{Val: 3}}
	fmt.Println(pathSum(small, 5)) // 期望 []
}
', '树', '简单', 147 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '路径总和 II');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '二叉树的最大路径和', '求任意节点间路径的最大节点和', '题意：路径是任意节点到任意节点的连通序列，求节点值之和最大的路径（节点值可为负）。

思路：后序递归。对每个节点计算单边最大贡献 = 节点值 + max(0, 左贡献, 右贡献)（负贡献不如不要）；同时用 节点值+左正贡献+右正贡献 尝试更新全局答案（路径在此拐弯）。返回给父节点的只能是单边贡献。时间 O(n)，空间 O(h)。', 'package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func maxPathSum(root *TreeNode) int {
	best := -1 << 30
	var gain func(n *TreeNode) int
	gain = func(n *TreeNode) int {
		if n == nil {
			return 0
		}
		l := gain(n.Left)
		if l < 0 {
			l = 0
		}
		r := gain(n.Right)
		if r < 0 {
			r = 0
		}
		if n.Val+l+r > best {
			best = n.Val + l + r
		}
		if l > r {
			return n.Val + l
		}
		return n.Val + r
	}
	gain(root)
	return best
}

func main() {
	fmt.Println(maxPathSum(&TreeNode{Val: 1, Left: &TreeNode{Val: 2}, Right: &TreeNode{Val: 3}})) // 期望 6

	root := &TreeNode{Val: -10, Left: &TreeNode{Val: 9},
		Right: &TreeNode{Val: 20, Left: &TreeNode{Val: 15}, Right: &TreeNode{Val: 7}}}
	fmt.Println(maxPathSum(root)) // 期望 42

	fmt.Println(maxPathSum(&TreeNode{Val: -3})) // 期望 -3
}
', '树', '困难', 148 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '二叉树的最大路径和');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '从前序与中序遍历序列构造二叉树', '用前序和中序序列还原二叉树', '题意：根据前序遍历和中序遍历序列还原二叉树（节点值互不相同）。

思路：前序首元素是根；在中序中定位根的下标 k，则 k 左边是左子树（长度为 len），据此切分前序的对应区间，递归构建左右子树。用哈希表预存中序下标，避免每次线性查找。时间 O(n)，空间 O(n)。', 'package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func buildTree(preorder, inorder []int) *TreeNode {
	idx := map[int]int{}
	for i, v := range inorder {
		idx[v] = i
	}
	var build func(pl, pr, il, ir int) *TreeNode
	build = func(pl, pr, il, ir int) *TreeNode {
		if pl > pr {
			return nil
		}
		rootVal := preorder[pl]
		root := &TreeNode{Val: rootVal}
		k := idx[rootVal]
		leftSize := k - il
		root.Left = build(pl+1, pl+leftSize, il, k-1)
		root.Right = build(pl+leftSize+1, pr, k+1, ir)
		return root
	}
	return build(0, len(preorder)-1, 0, len(inorder)-1)
}

func preorderOf(root *TreeNode, res *[]int) {
	if root == nil {
		return
	}
	*res = append(*res, root.Val)
	preorderOf(root.Left, res)
	preorderOf(root.Right, res)
}

func inorderOf(root *TreeNode, res *[]int) {
	if root == nil {
		return
	}
	inorderOf(root.Left, res)
	*res = append(*res, root.Val)
	inorderOf(root.Right, res)
}

func main() {
	root := buildTree([]int{3, 9, 20, 15, 7}, []int{9, 3, 15, 20, 7})
	var gotPre, gotIn []int
	preorderOf(root, &gotPre)
	inorderOf(root, &gotIn)
	fmt.Println(gotPre) // 期望 [3 9 20 15 7]
	fmt.Println(gotIn)  // 期望 [9 3 15 20 7]

	var single []int
	inorderOf(buildTree([]int{-1}, []int{-1}), &single)
	fmt.Println(single) // 期望 [-1]
}
', '树', '中等', 149 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '从前序与中序遍历序列构造二叉树');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '二叉树的右视图', '从右侧自顶向下看能看到的节点', '题意：从二叉树右侧看过去，自顶向下返回能看到的节点值。

思路：层序遍历，每层最右边一个节点就是右视图的一格。也可以用 DFS：按 根→右→左 顺序递归，当某一层第一次被访问时记录该层节点。两种方法时间都是 O(n)。层序用队列实现直观，DFS 代码更短。', 'package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func rightSideView(root *TreeNode) []int {
	res := []int{}
	if root == nil {
		return res
	}
	queue := []*TreeNode{root}
	for len(queue) > 0 {
		size := len(queue)
		for i := 0; i < size; i++ {
			node := queue[0]
			queue = queue[1:]
			if i == size-1 {
				res = append(res, node.Val)
			}
			if node.Left != nil {
				queue = append(queue, node.Left)
			}
			if node.Right != nil {
				queue = append(queue, node.Right)
			}
		}
	}
	return res
}

func main() {
	root := &TreeNode{Val: 1, Left: &TreeNode{Val: 2, Right: &TreeNode{Val: 5}}, Right: &TreeNode{Val: 3, Right: &TreeNode{Val: 4}}}
	fmt.Println(rightSideView(root)) // 期望 [1 3 4]
	fmt.Println(rightSideView(&TreeNode{Val: 1, Right: &TreeNode{Val: 3}})) // 期望 [1 3]
	fmt.Println(rightSideView(nil)) // 期望 []
}
', '树', '简单', 150 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '二叉树的右视图');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '二叉树的锯齿形层序遍历', '之字形逐层遍历二叉树', '题意：按之字形返回逐层节点值：第一层从左到右，第二层从右到左，交替进行。

思路：在普通层序遍历基础上加方向标志：每层先用队列正常收集，若方向为从右到左则把该层切片反转后再加入答案。这样逻辑清晰不易出错。时间 O(n)，空间 O(n)。也可用双端队列一次成型，但反转法更好写。', 'package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func zigzagLevelOrder(root *TreeNode) [][]int {
	res := [][]int{}
	if root == nil {
		return res
	}
	queue := []*TreeNode{root}
	leftToRight := true
	for len(queue) > 0 {
		size := len(queue)
		level := make([]int, 0, size)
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
		if !leftToRight {
			for i, j := 0, len(level)-1; i < j; i, j = i+1, j-1 {
				level[i], level[j] = level[j], level[i]
			}
		}
		res = append(res, level)
		leftToRight = !leftToRight
	}
	return res
}

func main() {
	root := &TreeNode{Val: 3, Left: &TreeNode{Val: 9}, Right: &TreeNode{Val: 20, Left: &TreeNode{Val: 15}, Right: &TreeNode{Val: 7}}}
	fmt.Println(zigzagLevelOrder(root)) // 期望 [[3] [20 9] [15 7]]
	fmt.Println(zigzagLevelOrder(nil))  // 期望 []
}
', '树', '中等', 151 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '二叉树的锯齿形层序遍历');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '二叉树展开为链表', '原地展开为前序顺序的右链表', '题意：把二叉树原地展开为单链表，节点顺序同前序遍历，只使用 right 指针连接。

思路：按 右→左→根 的逆前序递归：用 prev 记录已处理的上一个节点，当前节点 right 指向 prev、left 置空，再把 prev 更新为当前节点。由于处理顺序恰好是前序的逆序，链接结果正好是前序序列。时间 O(n)，空间 O(h)。', 'package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func flatten(root *TreeNode) {
	var prev *TreeNode
	var dfs func(n *TreeNode)
	dfs = func(n *TreeNode) {
		if n == nil {
			return
		}
		dfs(n.Right)
		dfs(n.Left)
		n.Right = prev
		n.Left = nil
		prev = n
	}
	dfs(root)
}

func main() {
	root := &TreeNode{Val: 1,
		Left:  &TreeNode{Val: 2, Left: &TreeNode{Val: 3}, Right: &TreeNode{Val: 4}},
		Right: &TreeNode{Val: 5, Right: &TreeNode{Val: 6}}}
	flatten(root)
	for p := root; p != nil; p = p.Right {
		fmt.Print(p.Val, " ")
	}
	fmt.Println() // 期望 1 2 3 4 5 6

	flatten(nil)
	fmt.Println("nil ok") // 期望 nil ok
}
', '树', '中等', 152 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '二叉树展开为链表');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '二叉树的直径', '求二叉树任意两节点间最长路径边数', '题意：求二叉树中任意两个节点之间最长路径的长度（按边数计）。

思路：后序递归求每个节点的深度（1+左右深度较大者），经过某节点的最长路径长度 = 左深度+右深度，用它更新全局最大值；返回给父节点的仍只是单边深度。时间 O(n)，空间 O(h)。注意直径不一定经过根节点，这是最常见的易错点。', 'package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func diameterOfBinaryTree(root *TreeNode) int {
	best := 0
	var depth func(n *TreeNode) int
	depth = func(n *TreeNode) int {
		if n == nil {
			return 0
		}
		l := depth(n.Left)
		r := depth(n.Right)
		if l+r > best {
			best = l + r
		}
		if l > r {
			return l + 1
		}
		return r + 1
	}
	depth(root)
	return best
}

func main() {
	root := &TreeNode{Val: 1, Left: &TreeNode{Val: 2, Left: &TreeNode{Val: 4}, Right: &TreeNode{Val: 5}}, Right: &TreeNode{Val: 3}}
	fmt.Println(diameterOfBinaryTree(root)) // 期望 3
	fmt.Println(diameterOfBinaryTree(&TreeNode{Val: 1, Left: &TreeNode{Val: 2}})) // 期望 1
	fmt.Println(diameterOfBinaryTree(&TreeNode{Val: 1})) // 期望 0
}
', '树', '简单', 153 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '二叉树的直径');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '路径总和 III', '统计和为目标值的向下路径总数', '题意：统计二叉树中节点值之和等于 targetSum 的路径总数，路径必须从某个节点向下走（不必从根开始、也不必到叶子结束）。

思路：前缀和 + 回溯。DFS 时维护从根到当前节点的前缀和 cur，若 cur-target 在哈希表中出现过，说明存在若干条以当前节点结尾的合法路径；进入子树前计数加一，回溯时减一，保证只统计同一路径上的前缀。时间 O(n)，空间 O(n)。', 'package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func pathSum3(root *TreeNode, targetSum int) int {
	count := map[int]int{0: 1}
	var dfs func(n *TreeNode, cur int) int
	dfs = func(n *TreeNode, cur int) int {
		if n == nil {
			return 0
		}
		cur += n.Val
		res := count[cur-targetSum]
		count[cur]++
		res += dfs(n.Left, cur) + dfs(n.Right, cur)
		count[cur]--
		return res
	}
	return dfs(root, 0)
}

func main() {
	root := &TreeNode{Val: 10,
		Left:  &TreeNode{Val: 5, Left: &TreeNode{Val: 3, Left: &TreeNode{Val: 3}, Right: &TreeNode{Val: -2}}, Right: &TreeNode{Val: 2, Right: &TreeNode{Val: 1}}},
		Right: &TreeNode{Val: -3, Right: &TreeNode{Val: 11}}}
	fmt.Println(pathSum3(root, 8)) // 期望 3

	root2 := &TreeNode{Val: 5,
		Left:  &TreeNode{Val: 4, Left: &TreeNode{Val: 11, Left: &TreeNode{Val: 7}, Right: &TreeNode{Val: 2}}},
		Right: &TreeNode{Val: 8, Left: &TreeNode{Val: 13}, Right: &TreeNode{Val: 4, Left: &TreeNode{Val: 5}, Right: &TreeNode{Val: 1}}}}
	fmt.Println(pathSum3(root2, 22)) // 期望 3
}
', '树', '中等', 154 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '路径总和 III');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '最小花费爬楼梯', '到达楼顶的最小花费', '题意：cost[i] 是踩第 i 级台阶的费用，每步可以爬 1 或 2 级，起点为下标 0 或 1，求到达楼顶（下标 n）的最小花费。

思路：dp[i] 表示到达第 i 级（尚未踩）的最小花费，dp[i]=min(dp[i-1]+cost[i-1], dp[i-2]+cost[i-2])，初始 dp[0]=dp[1]=0，答案是 dp[n]。可用滚动变量把空间优化到 O(1)。时间 O(n)。', 'package main

import "fmt"

func minCostClimbingStairs(cost []int) int {
	n := len(cost)
	dp := make([]int, n+1)
	for i := 2; i <= n; i++ {
		a := dp[i-1] + cost[i-1]
		b := dp[i-2] + cost[i-2]
		if a < b {
			dp[i] = a
		} else {
			dp[i] = b
		}
	}
	return dp[n]
}

func main() {
	fmt.Println(minCostClimbingStairs([]int{10, 15, 20}))                        // 期望 15
	fmt.Println(minCostClimbingStairs([]int{1, 100, 1, 1, 1, 100, 1, 1, 100, 1})) // 期望 6
	fmt.Println(minCostClimbingStairs([]int{0, 0}))                              // 期望 0
}
', '动态规划', '简单', 155 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '最小花费爬楼梯');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '打家劫舍 II', '环形街道上的最大盗窃金额', '题意：房屋围成一圈，相邻两家不能同时偷，求能偷到的最大金额。

思路：环形拆成两个线性问题：不偷第一家（对 nums[1:] 跑打家劫舍 I）与偷第一家（对 nums[:n-1] 跑），取较大值。线性版本用滚动变量：prev2、prev1 分别表示偷到前 i-2、前 i-1 家的最大收益，转移为 max(prev1, prev2+当前)。时间 O(n)，空间 O(1)。', 'package main

import "fmt"

func robRange(a []int) int {
	prev2, prev1 := 0, 0
	for _, v := range a {
		cur := prev1
		if prev2+v > prev1 {
			cur = prev2 + v
		}
		prev2, prev1 = prev1, cur
	}
	return prev1
}

func rob2(nums []int) int {
	n := len(nums)
	if n == 1 {
		return nums[0]
	}
	a := robRange(nums[1:])
	b := robRange(nums[:n-1])
	if a > b {
		return a
	}
	return b
}

func main() {
	fmt.Println(rob2([]int{2, 3, 2}))    // 期望 3
	fmt.Println(rob2([]int{1, 2, 3, 1})) // 期望 4
	fmt.Println(rob2([]int{5}))          // 期望 5
}
', '动态规划', '中等', 156 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '打家劫舍 II');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '打家劫舍 III', '二叉树结构房屋的最大盗窃金额', '题意：房屋呈二叉树结构，直接相连（父子关系）的两家不能同时偷，求最大金额。

思路：树形 DP。每个节点返回两个值：偷该节点的最大收益（节点值+左右孩子都不偷的收益）与不偷该节点的最大收益（左右孩子各自取优之和）。后序递归自底向上计算，最终答案为根节点两种状态取大。时间 O(n)，空间 O(h)。', 'package main

import "fmt"

type TreeNode struct {
	Val   int
	Left  *TreeNode
	Right *TreeNode
}

func rob3(root *TreeNode) int {
	var dfs func(n *TreeNode) (int, int)
	dfs = func(n *TreeNode) (int, int) {
		if n == nil {
			return 0, 0
		}
		lRob, lSkip := dfs(n.Left)
		rRob, rSkip := dfs(n.Right)
		rob := n.Val + lSkip + rSkip
		skipL := lRob
		if lSkip > skipL {
			skipL = lSkip
		}
		skipR := rRob
		if rSkip > skipR {
			skipR = rSkip
		}
		return rob, skipL + skipR
	}
	a, b := dfs(root)
	if a > b {
		return a
	}
	return b
}

func main() {
	root := &TreeNode{Val: 3, Left: &TreeNode{Val: 2, Right: &TreeNode{Val: 3}}, Right: &TreeNode{Val: 3, Right: &TreeNode{Val: 1}}}
	fmt.Println(rob3(root)) // 期望 7

	root2 := &TreeNode{Val: 3, Left: &TreeNode{Val: 4, Left: &TreeNode{Val: 1}, Right: &TreeNode{Val: 3}}, Right: &TreeNode{Val: 5, Right: &TreeNode{Val: 1}}}
	fmt.Println(rob3(root2)) // 期望 9
}
', '动态规划', '中等', 157 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '打家劫舍 III');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '最大乘积子数组', '求乘积最大的连续子数组', '题意：求乘积最大的连续子数组的乘积，数组中可能含负数与 0。

思路：负数会让最大变最小、最小变最大，因此同时维护以 i 结尾的最大乘积 maxCur 与最小乘积 minCur；遇到负数先交换两者，再分别与当前值取 max/min。全局答案取 maxCur 的历史最大。时间 O(n)，空间 O(1)。', 'package main

import "fmt"

func maxProduct(nums []int) int {
	maxCur, minCur, best := nums[0], nums[0], nums[0]
	for _, v := range nums[1:] {
		if v < 0 {
			maxCur, minCur = minCur, maxCur
		}
		if maxCur*v > v {
			maxCur = maxCur * v
		} else {
			maxCur = v
		}
		if minCur*v < v {
			minCur = minCur * v
		} else {
			minCur = v
		}
		if maxCur > best {
			best = maxCur
		}
	}
	return best
}

func main() {
	fmt.Println(maxProduct([]int{2, 3, -2, 4}))  // 期望 6
	fmt.Println(maxProduct([]int{-2, 0, -1}))    // 期望 0
	fmt.Println(maxProduct([]int{-2, 3, -4}))    // 期望 24
}
', '动态规划', '中等', 158 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '最大乘积子数组');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '最长递增子序列', 'O(n log n) 求最长严格递增子序列', '题意：求数组中最长严格递增子序列的长度，要求 O(n log n)。

思路：维护 tails 数组，tails[i] 表示长度为 i+1 的递增子序列的最小结尾值。对每个数在 tails 中二分找第一个不小于它的位置并替换（结尾越小越有利于后续扩展），若它比所有结尾都大则追加。tails 的长度即为 LIS 长度。O(n²) 的朴素 DP 写法可作为对照理解。', 'package main

import (
	"fmt"
	"sort"
)

func lengthOfLIS(nums []int) int {
	tails := []int{}
	for _, v := range nums {
		i := sort.SearchInts(tails, v)
		if i == len(tails) {
			tails = append(tails, v)
		} else {
			tails[i] = v
		}
	}
	return len(tails)
}

func main() {
	fmt.Println(lengthOfLIS([]int{10, 9, 2, 5, 3, 7, 101, 18})) // 期望 4
	fmt.Println(lengthOfLIS([]int{0, 1, 0, 3, 2, 3}))           // 期望 4
	fmt.Println(lengthOfLIS([]int{7, 7, 7, 7}))                 // 期望 1
}
', '动态规划', '中等', 159 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '最长递增子序列');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '不同路径 II', '含障碍物的网格路径计数', '题意：m×n 网格中含有障碍物（1 表示障碍），从左上角到右下角只能向右或向下走，求不同路径数。

思路：一维滚动 DP。dp[j] 表示到达当前行第 j 列的路径数；障碍格直接清零，其余 dp[j] += dp[j-1]（dp[j-1] 是已更新的本行值即左边，旧 dp[j] 是上一行即上边）。初始 dp[0]=1，起点为障碍时答案自然为 0。时间 O(mn)，空间 O(n)。', 'package main

import "fmt"

func uniquePathsWithObstacles(obstacleGrid [][]int) int {
	m, n := len(obstacleGrid), len(obstacleGrid[0])
	dp := make([]int, n)
	dp[0] = 1
	for i := 0; i < m; i++ {
		for j := 0; j < n; j++ {
			if obstacleGrid[i][j] == 1 {
				dp[j] = 0
			} else if j > 0 {
				dp[j] += dp[j-1]
			}
		}
	}
	return dp[n-1]
}

func main() {
	fmt.Println(uniquePathsWithObstacles([][]int{{0, 0, 0}, {0, 1, 0}, {0, 0, 0}})) // 期望 2
	fmt.Println(uniquePathsWithObstacles([][]int{{0, 1}, {0, 0}}))                  // 期望 1
	fmt.Println(uniquePathsWithObstacles([][]int{{1}}))                             // 期望 0
}
', '动态规划', '中等', 160 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '不同路径 II');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '零钱兑换', '凑成总金额的最少硬币数', '题意：给定硬币面额数组与总金额，求凑成总额所需的最少硬币个数，无法凑出返回 -1（每种面额无限供应）。

思路：完全背包求最少件数。dp[i] 表示凑 i 元所需最少硬币数，初始化为 amount+1 充当无穷大，dp[0]=0；对每个面额做正序内层循环 dp[i]=min(dp[i], dp[i-c]+1)。最后 dp[amount] 仍超过 amount 则说明不可达。时间 O(amount×面额数)。', 'package main

import "fmt"

func coinChange(coins []int, amount int) int {
	dp := make([]int, amount+1)
	for i := 1; i <= amount; i++ {
		dp[i] = amount + 1
	}
	for _, c := range coins {
		for i := c; i <= amount; i++ {
			if dp[i-c]+1 < dp[i] {
				dp[i] = dp[i-c] + 1
			}
		}
	}
	if dp[amount] > amount {
		return -1
	}
	return dp[amount]
}

func main() {
	fmt.Println(coinChange([]int{1, 2, 5}, 11)) // 期望 3
	fmt.Println(coinChange([]int{2}, 3))        // 期望 -1
	fmt.Println(coinChange([]int{1}, 0))        // 期望 0
}
', '动态规划', '中等', 161 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '零钱兑换');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '零钱兑换 II', '凑成总金额的硬币组合数', '题意：求凑成总金额的硬币组合数（组合不计顺序，面额无限供应）。

思路：完全背包求方案数。dp[i] 表示凑 i 元的组合数，dp[0]=1；关键在循环顺序——外层遍历面额、内层正序遍历金额，保证每种面额只按固定次序加入，避免同一组合的不同排列被重复计数。时间 O(amount×面额数)，空间 O(amount)。', 'package main

import "fmt"

func change(amount int, coins []int) int {
	dp := make([]int, amount+1)
	dp[0] = 1
	for _, c := range coins {
		for i := c; i <= amount; i++ {
			dp[i] += dp[i-c]
		}
	}
	return dp[amount]
}

func main() {
	fmt.Println(change(5, []int{1, 2, 5})) // 期望 4
	fmt.Println(change(3, []int{2}))       // 期望 0
	fmt.Println(change(10, []int{10}))     // 期望 1
}
', '动态规划', '中等', 162 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '零钱兑换 II');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '分割等和子集', '判断能否分成和相等的两个子集', '题意：判断数组能否分割成两个元素和相等的子集。

思路：等价于能否选出若干元素使其和为总和的一半。先特判总和为奇数直接 false；然后做 0-1 背包：dp[i] 表示能否凑出和 i，倒序遍历金额防止同一元素重复使用。dp[target] 即答案。时间 O(n×sum/2)，空间 O(sum/2)。', 'package main

import "fmt"

func canPartition(nums []int) bool {
	sum := 0
	for _, v := range nums {
		sum += v
	}
	if sum%2 == 1 {
		return false
	}
	target := sum / 2
	dp := make([]bool, target+1)
	dp[0] = true
	for _, v := range nums {
		for i := target; i >= v; i-- {
			dp[i] = dp[i] || dp[i-v]
		}
	}
	return dp[target]
}

func main() {
	fmt.Println(canPartition([]int{1, 5, 11, 5})) // 期望 true
	fmt.Println(canPartition([]int{1, 2, 3, 5}))  // 期望 false
	fmt.Println(canPartition([]int{2, 2, 3, 5}))  // 期望 false
}
', '动态规划', '中等', 163 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '分割等和子集');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '最长回文子序列', '求最长回文子序列的长度', '题意：求字符串中最长回文子序列的长度（子序列不要求连续，与最长回文子串区分）。

思路：区间 DP。dp[i][j] 表示 s[i..j] 的最长回文子序列长度：两端字符相等则 dp[i][j]=dp[i+1][j-1]+2，否则取 dp[i+1][j] 与 dp[i][j-1] 的较大者。按 i 从大到小、j 从小到大填表。时间 O(n²)，空间 O(n²)（可滚动优化到 O(n)）。', 'package main

import "fmt"

func longestPalindromeSubseq(s string) int {
	n := len(s)
	dp := make([][]int, n)
	for i := range dp {
		dp[i] = make([]int, n)
	}
	for i := n - 1; i >= 0; i-- {
		dp[i][i] = 1
		for j := i + 1; j < n; j++ {
			if s[i] == s[j] {
				dp[i][j] = dp[i+1][j-1] + 2
			} else if dp[i+1][j] > dp[i][j-1] {
				dp[i][j] = dp[i+1][j]
			} else {
				dp[i][j] = dp[i][j-1]
			}
		}
	}
	return dp[0][n-1]
}

func main() {
	fmt.Println(longestPalindromeSubseq("bbbab"))  // 期望 4
	fmt.Println(longestPalindromeSubseq("agbdba")) // 期望 5
	fmt.Println(longestPalindromeSubseq("a"))      // 期望 1
}
', '动态规划', '中等', 164 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '最长回文子序列');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '买卖股票的最佳时机 II', '可多次交易求最大收益', '题意：可以多次买卖股票（同一时刻最多持有一股），求最大总收益。

思路：贪心。只要今天比昨天涨价就赚取差价，把所有上涨的差值累加即为最优——任何一段连续上涨都等价于逐日吃满，而下跌日空仓等待。时间 O(n)，空间 O(1)。可与只能交易一次的版本对比：那题用一次遍历维护历史最低价。', 'package main

import "fmt"

func maxProfit2(prices []int) int {
	profit := 0
	for i := 1; i < len(prices); i++ {
		if prices[i] > prices[i-1] {
			profit += prices[i] - prices[i-1]
		}
	}
	return profit
}

func main() {
	fmt.Println(maxProfit2([]int{7, 1, 5, 3, 6, 4})) // 期望 7
	fmt.Println(maxProfit2([]int{1, 2, 3, 4, 5}))    // 期望 4
	fmt.Println(maxProfit2([]int{7, 6, 4, 3, 1}))    // 期望 0
}
', '动态规划', '简单', 165 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '买卖股票的最佳时机 II');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '买卖股票的最佳时机 III', '最多两笔交易求最大收益', '题意：最多可以完成两笔交易（买和卖各算一次，不能同时持有多股），求最大收益。

思路：状态机 DP。维护四个变量：buy1/sell1 为第一次买入/卖出后的最大收益，buy2/sell2 为第二次买入/卖出后的最大收益，每天按 buy1→sell1→buy2→sell2 的顺序转移（buy 取 -p 与自身较大者，sell 取 buy+p 与自身较大者）。答案为 sell2。时间 O(n)，空间 O(1)。', 'package main

import "fmt"

func maxProfit3(prices []int) int {
	buy1, sell1 := -prices[0], 0
	buy2, sell2 := -prices[0], 0
	for _, p := range prices[1:] {
		if -p > buy1 {
			buy1 = -p
		}
		if buy1+p > sell1 {
			sell1 = buy1 + p
		}
		if sell1-p > buy2 {
			buy2 = sell1 - p
		}
		if buy2+p > sell2 {
			sell2 = buy2 + p
		}
	}
	return sell2
}

func main() {
	fmt.Println(maxProfit3([]int{3, 3, 5, 0, 0, 3, 1, 4})) // 期望 6
	fmt.Println(maxProfit3([]int{1, 2, 3, 4, 5}))          // 期望 4
	fmt.Println(maxProfit3([]int{7, 6, 4, 3, 1}))          // 期望 0
}
', '动态规划', '困难', 166 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '买卖股票的最佳时机 III');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '跳跃游戏 II', '到达数组末尾的最少跳跃次数', '题意：每个位置最多可跳 nums[i] 步，求从下标 0 到达末尾的最少跳跃次数（保证一定可达）。

思路：贪心 BFS 思想。curEnd 表示当前这一跳能覆盖的边界，farthest 表示下一跳能到达的最远位置；遍历到 curEnd 时必须再跳一次，更新 curEnd=farthest 并计数。相当于逐层扩展覆盖范围，每层对应一次跳跃。时间 O(n)，空间 O(1)。', 'package main

import "fmt"

func jump(nums []int) int {
	jumps, curEnd, farthest := 0, 0, 0
	for i := 0; i < len(nums)-1; i++ {
		if i+nums[i] > farthest {
			farthest = i + nums[i]
		}
		if i == curEnd {
			jumps++
			curEnd = farthest
		}
	}
	return jumps
}

func main() {
	fmt.Println(jump([]int{2, 3, 1, 1, 4})) // 期望 2
	fmt.Println(jump([]int{2, 3, 0, 1, 4})) // 期望 2
	fmt.Println(jump([]int{1}))             // 期望 0
}
', '动态规划', '中等', 167 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '跳跃游戏 II');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '解码方法', '数字串解码为字母的方案数', '题意：数字字符串按 1→A、2→B……26→Z 解码，求解码方案总数（含 0 的非法组合计 0）。

思路：dp[i] 表示前 i 个字符的解码数。当前位非 0 时可单独解码，dp[i]+=dp[i-1]；与上一位组成 10~26 时可整体解码，dp[i]+=dp[i-2]。前导 0 与孤立 0 自然被条件排除。时间 O(n)，空间可滚动到 O(1)。', 'package main

import "fmt"

func numDecodings(s string) int {
	if s == "" || s[0] == ''0'' {
		return 0
	}
	n := len(s)
	dp := make([]int, n+1)
	dp[0], dp[1] = 1, 1
	for i := 2; i <= n; i++ {
		if s[i-1] != ''0'' {
			dp[i] = dp[i-1]
		}
		two := int(s[i-2]-''0'')*10 + int(s[i-1]-''0'')
		if two >= 10 && two <= 26 {
			dp[i] += dp[i-2]
		}
	}
	return dp[n]
}

func main() {
	fmt.Println(numDecodings("12"))  // 期望 2
	fmt.Println(numDecodings("226")) // 期望 3
	fmt.Println(numDecodings("06"))  // 期望 0
	fmt.Println(numDecodings("10"))  // 期望 1
}
', '动态规划', '中等', 168 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '解码方法');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '俄罗斯套娃信封问题', '最多能套多少层信封', '题意：信封 (w,h) 能套住另一个当且仅当两个维度都严格更大，求最多能套几层。

思路：先按宽升序、宽相同按高降序排序，问题就转化为求高度的最长严格递增子序列——同宽信封因高降序排列而不会被重复选中。LIS 用二分维护 tails 做到 O(n log n)，总复杂度由排序主导为 O(n log n)。这是排序加 LIS 组合技的代表题。', 'package main

import (
	"fmt"
	"sort"
)

func maxEnvelopes(envelopes [][]int) int {
	sort.Slice(envelopes, func(i, j int) bool {
		if envelopes[i][0] != envelopes[j][0] {
			return envelopes[i][0] < envelopes[j][0]
		}
		return envelopes[i][1] > envelopes[j][1]
	})
	tails := []int{}
	for _, e := range envelopes {
		h := e[1]
		i := sort.SearchInts(tails, h)
		if i == len(tails) {
			tails = append(tails, h)
		} else {
			tails[i] = h
		}
	}
	return len(tails)
}

func main() {
	fmt.Println(maxEnvelopes([][]int{{5, 4}, {6, 4}, {6, 7}, {2, 3}})) // 期望 3
	fmt.Println(maxEnvelopes([][]int{{1, 1}, {1, 1}, {1, 1}}))         // 期望 1
	fmt.Println(maxEnvelopes([][]int{{2, 3}}))                         // 期望 1
}
', '动态规划', '困难', 169 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '俄罗斯套娃信封问题');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '不同的子序列', '统计 t 在 s 中作为子序列出现次数', '题意：统计字符串 t 在字符串 s 中作为子序列出现的次数（答案保证在 32 位整数范围内）。

思路：dp[j] 表示 t 的前 j 个字符在 s 已扫描部分中的出现次数。外层遍历 s 的每个字符，内层倒序更新：若 s[i]==t[j-1]，则 dp[j] += dp[j-1]（用 s[i] 去匹配 t 的第 j 个字符）。倒序保证 dp[j-1] 仍是上一轮的值。时间 O(mn)，空间 O(n)。', 'package main

import "fmt"

func numDistinct(s, t string) int {
	m, n := len(s), len(t)
	if n > m {
		return 0
	}
	dp := make([]int, n+1)
	dp[0] = 1
	for i := 1; i <= m; i++ {
		start := i
		if n < start {
			start = n
		}
		for j := start; j >= 1; j-- {
			if s[i-1] == t[j-1] {
				dp[j] += dp[j-1]
			}
		}
	}
	return dp[n]
}

func main() {
	fmt.Println(numDistinct("rabbbit", "rabbit")) // 期望 3
	fmt.Println(numDistinct("babgbag", "bag"))    // 期望 5
	fmt.Println(numDistinct("abc", "abcd"))       // 期望 0
}
', '动态规划', '困难', 170 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '不同的子序列');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '全排列 II', '含重复数字数组的所有不重复全排列', '题意：给定可能含重复数字的数组，返回所有不重复的全排列。

思路：先排序让相同元素相邻，回溯时用 used 数组标记占用，剪枝条件为 i>0 且 nums[i]==nums[i-1] 且前一个未被使用时跳过——保证相同数字按固定先后次序被取用，避免产生重复排列。时间 O(n×n!)，是含重排列问题的标准模板。', 'package main

import (
	"fmt"
	"sort"
)

func permuteUnique(nums []int) [][]int {
	sort.Ints(nums)
	res := [][]int{}
	used := make([]bool, len(nums))
	path := []int{}
	var dfs func()
	dfs = func() {
		if len(path) == len(nums) {
			cp := make([]int, len(path))
			copy(cp, path)
			res = append(res, cp)
			return
		}
		for i := 0; i < len(nums); i++ {
			if used[i] {
				continue
			}
			if i > 0 && nums[i] == nums[i-1] && !used[i-1] {
				continue
			}
			used[i] = true
			path = append(path, nums[i])
			dfs()
			path = path[:len(path)-1]
			used[i] = false
		}
	}
	dfs()
	return res
}

func main() {
	fmt.Println(permuteUnique([]int{1, 1, 2})) // 期望 [[1 1 2] [1 2 1] [2 1 1]]
	fmt.Println(len(permuteUnique([]int{1, 2, 3}))) // 期望 6
}
', '回溯', '中等', 171 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '全排列 II');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '子集 II', '含重复元素数组的所有不重复子集', '题意：给定可能含重复元素的数组，返回所有不重复的子集（幂集）。

思路：排序后回溯，递归树的每个节点都是一个合法子集，直接收集；同层剪枝：i>start 且 nums[i]==nums[i-1] 时跳过，避免同层重复选择相同值。与子集 I 的唯一区别就是排序加这个同层去重判断。时间 O(n×2ⁿ)。', 'package main

import (
	"fmt"
	"sort"
)

func subsetsWithDup(nums []int) [][]int {
	sort.Ints(nums)
	res := [][]int{}
	path := []int{}
	var dfs func(start int)
	dfs = func(start int) {
		cp := make([]int, len(path))
		copy(cp, path)
		res = append(res, cp)
		for i := start; i < len(nums); i++ {
			if i > start && nums[i] == nums[i-1] {
				continue
			}
			path = append(path, nums[i])
			dfs(i + 1)
			path = path[:len(path)-1]
		}
	}
	dfs(0)
	return res
}

func main() {
	fmt.Println(subsetsWithDup([]int{1, 2, 2}))
	// 期望 [[] [1] [1 2] [1 2 2] [2] [2 2]]
	fmt.Println(subsetsWithDup([]int{0})) // 期望 [[] [0]]
}
', '回溯', '中等', 172 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '子集 II');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '组合总和', '元素可复用求所有和为目标的组合', '题意：从候选数组中找出所有和为 target 的组合，元素可以无限次重复使用（数组元素互不相同）。

思路：回溯时记录起始下标 start，本轮从 start 开始选，递归时仍传 i（允许重复选自己），剩余目标 remain 减到 0 即收集。start 参数保证组合按非降顺序选取从而不重复；跳过 candidates[i]>remain 的分支可剪枝。时间取决于解空间大小。', 'package main

import "fmt"

func combinationSum(candidates []int, target int) [][]int {
	res := [][]int{}
	path := []int{}
	var dfs func(start, remain int)
	dfs = func(start, remain int) {
		if remain == 0 {
			cp := make([]int, len(path))
			copy(cp, path)
			res = append(res, cp)
			return
		}
		for i := start; i < len(candidates); i++ {
			if candidates[i] > remain {
				continue
			}
			path = append(path, candidates[i])
			dfs(i, remain-candidates[i])
			path = path[:len(path)-1]
		}
	}
	dfs(0, target)
	return res
}

func main() {
	fmt.Println(combinationSum([]int{2, 3, 6, 7}, 7)) // 期望 [[2 2 3] [7]]
	fmt.Println(combinationSum([]int{2, 3, 5}, 8))    // 期望 [[2 2 2 2] [2 3 3] [3 5]]
	fmt.Println(combinationSum([]int{2}, 1))          // 期望 []
}
', '回溯', '中等', 173 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '组合总和');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '组合总和 II', '元素限用一次求不重复的组合', '题意：候选数组中每个元素只能用一次，找出所有和为 target 的组合，结果不能重复。

思路：先排序，回溯框架与组合总和相同，但递归传 i+1（不可复选），并加同层去重：i>start 且 candidates[i]==candidates[i-1] 时跳过。排序还让 candidates[i]>remain 时可以直接 break。时间取决于解空间，剪枝后实际很快。', 'package main

import (
	"fmt"
	"sort"
)

func combinationSum2(candidates []int, target int) [][]int {
	sort.Ints(candidates)
	res := [][]int{}
	path := []int{}
	var dfs func(start, remain int)
	dfs = func(start, remain int) {
		if remain == 0 {
			cp := make([]int, len(path))
			copy(cp, path)
			res = append(res, cp)
			return
		}
		for i := start; i < len(candidates); i++ {
			if candidates[i] > remain {
				break
			}
			if i > start && candidates[i] == candidates[i-1] {
				continue
			}
			path = append(path, candidates[i])
			dfs(i+1, remain-candidates[i])
			path = path[:len(path)-1]
		}
	}
	dfs(0, target)
	return res
}

func main() {
	fmt.Println(combinationSum2([]int{10, 1, 2, 7, 6, 1, 5}, 8))
	// 期望 [[1 1 6] [1 2 5] [1 7] [2 6]]
	fmt.Println(combinationSum2([]int{2, 5, 2, 1, 2}, 5)) // 期望 [[1 2 2] [5]]
}
', '回溯', '中等', 174 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '组合总和 II');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '组合总和 III', '1~9 选 k 个数凑目标和', '题意：从 1~9 中恰好选 k 个不同的数，使其和为 n，求所有组合。

思路：回溯框架同上，额外记录还剩 left 个数要选：left 为 0 时检查剩余和是否为 0。数字范围固定 1~9 且递增选择天然去重。可再加剪枝：剩余和已超 n 时直接 break。时间 O(C(9,k)×k)。', 'package main

import "fmt"

func combinationSum3(k, n int) [][]int {
	res := [][]int{}
	path := []int{}
	var dfs func(start, remain, left int)
	dfs = func(start, remain, left int) {
		if left == 0 {
			if remain == 0 {
				cp := make([]int, len(path))
				copy(cp, path)
				res = append(res, cp)
			}
			return
		}
		for i := start; i <= 9; i++ {
			if i > remain {
				break
			}
			path = append(path, i)
			dfs(i+1, remain-i, left-1)
			path = path[:len(path)-1]
		}
	}
	dfs(1, n, k)
	return res
}

func main() {
	fmt.Println(combinationSum3(3, 7)) // 期望 [[1 2 4]]
	fmt.Println(combinationSum3(3, 9)) // 期望 [[1 2 6] [1 3 5] [2 3 4]]
	fmt.Println(combinationSum3(1, 9)) // 期望 [[9]]
}
', '回溯', '中等', 175 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '组合总和 III');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '解数独', '回溯求解 9×9 数独', '题意：填写 9×9 数独，使每行、每列、每个 3×3 宫都包含 1~9 且不重复。

思路：回溯 + 三张布尔表 rows/cols/boxes 记录数字占用。先扫描盘面建立占用表并收集空格列表，然后对每个空格按 1~9 尝试：三张表都无冲突就填入并递归，失败则撤销。宫号用 (i/3)*3+j/3 索引。回溯保证找到解，是约束满足问题的经典写法。', 'package main

import "fmt"

func solveSudoku(board [][]byte) {
	var rows, cols, boxes [9][9]bool
	empties := [][2]int{}
	for i := 0; i < 9; i++ {
		for j := 0; j < 9; j++ {
			if board[i][j] == ''.'' {
				empties = append(empties, [2]int{i, j})
			} else {
				d := board[i][j] - ''1''
				rows[i][d] = true
				cols[j][d] = true
				boxes[(i/3)*3+j/3][d] = true
			}
		}
	}
	var dfs func(k int) bool
	dfs = func(k int) bool {
		if k == len(empties) {
			return true
		}
		i, j := empties[k][0], empties[k][1]
		b := (i/3)*3 + j/3
		for d := 0; d < 9; d++ {
			if rows[i][d] || cols[j][d] || boxes[b][d] {
				continue
			}
			board[i][j] = byte(''1'' + d)
			rows[i][d], cols[j][d], boxes[b][d] = true, true, true
			if dfs(k + 1) {
				return true
			}
			rows[i][d], cols[j][d], boxes[b][d] = false, false, false
			board[i][j] = ''.''
		}
		return false
	}
	dfs(0)
}

func main() {
	board := [][]byte{
		{''5'', ''3'', ''.'', ''.'', ''7'', ''.'', ''.'', ''.'', ''.''},
		{''6'', ''.'', ''.'', ''1'', ''9'', ''5'', ''.'', ''.'', ''.''},
		{''.'', ''9'', ''8'', ''.'', ''.'', ''.'', ''.'', ''6'', ''.''},
		{''8'', ''.'', ''.'', ''.'', ''6'', ''.'', ''.'', ''.'', ''3''},
		{''4'', ''.'', ''.'', ''8'', ''.'', ''3'', ''.'', ''.'', ''1''},
		{''7'', ''.'', ''.'', ''.'', ''2'', ''.'', ''.'', ''.'', ''6''},
		{''.'', ''6'', ''.'', ''.'', ''.'', ''.'', ''2'', ''8'', ''.''},
		{''.'', ''.'', ''.'', ''4'', ''1'', ''9'', ''.'', ''.'', ''5''},
		{''.'', ''.'', ''.'', ''.'', ''8'', ''.'', ''.'', ''7'', ''9''},
	}
	solveSudoku(board)
	for _, row := range board {
		fmt.Println(string(row))
	}
	// 期望首行 534678912，末行 345286179
}
', '回溯', '困难', 176 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '解数独');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '单词搜索', '判断单词是否存在于字符网格', '题意：判断单词是否存在于字符网格中，路径只能上下左右延伸，且同一格子不能重复使用。

思路：从每个格子出发 DFS 匹配单词：当前格字符不匹配直接返回 false；匹配则先把格子置为访问标记（如 #），递归四个方向，无论成功与否都恢复现场（回溯）。找到任意一条完整匹配路径即返回 true。时间 O(mn×3^L)，L 为单词长度。', 'package main

import "fmt"

func exist(board [][]byte, word string) bool {
	var dfs func(i, j, k int) bool
	dfs = func(i, j, k int) bool {
		if k == len(word) {
			return true
		}
		if i < 0 || i >= len(board) || j < 0 || j >= len(board[0]) || board[i][j] != word[k] {
			return false
		}
		tmp := board[i][j]
		board[i][j] = ''#''
		found := dfs(i+1, j, k+1) || dfs(i-1, j, k+1) || dfs(i, j+1, k+1) || dfs(i, j-1, k+1)
		board[i][j] = tmp
		return found
	}
	for i := range board {
		for j := range board[i] {
			if dfs(i, j, 0) {
				return true
			}
		}
	}
	return false
}

func main() {
	board := [][]byte{
		{''A'', ''B'', ''C'', ''E''},
		{''S'', ''F'', ''C'', ''S''},
		{''A'', ''D'', ''E'', ''E''},
	}
	fmt.Println(exist(board, "ABCCED")) // 期望 true
	fmt.Println(exist(board, "SEE"))    // 期望 true
	fmt.Println(exist(board, "ABCB"))   // 期望 false
}
', '回溯', '中等', 177 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '单词搜索');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '无重叠区间', '删除最少区间使剩余互不重叠', '题意：删除最少的区间，使剩余区间互不重叠，返回删除个数。

思路：等价于选最多互不重叠区间（区间调度问题）。按右端点排序，贪心保留每个右端点最小的相容区间：end 记录上一个保留区间的右端点，新区间左端点不小于 end 就保留并更新 end。答案 = 总数 − 保留数。时间 O(n log n)，空间 O(1)。', 'package main

import (
	"fmt"
	"sort"
)

func eraseOverlapIntervals(intervals [][]int) int {
	if len(intervals) == 0 {
		return 0
	}
	sort.Slice(intervals, func(i, j int) bool { return intervals[i][1] < intervals[j][1] })
	kept, end := 1, intervals[0][1]
	for _, iv := range intervals[1:] {
		if iv[0] >= end {
			kept++
			end = iv[1]
		}
	}
	return len(intervals) - kept
}

func main() {
	fmt.Println(eraseOverlapIntervals([][]int{{1, 2}, {2, 3}, {3, 4}, {1, 3}})) // 期望 1
	fmt.Println(eraseOverlapIntervals([][]int{{1, 2}, {1, 2}, {1, 2}}))         // 期望 2
	fmt.Println(eraseOverlapIntervals([][]int{{1, 2}, {2, 3}}))                 // 期望 0
}
', '贪心', '中等', 178 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '无重叠区间');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '分发糖果', '满足相邻约束的最少糖果数', '题意：每个孩子至少分到一颗糖，相邻孩子中评分更高的人糖必须更多，求最少糖果总数。

思路：两次贪心遍历。每人先分 1 颗；从左到右扫，右边评分更高则糖数 = 左邻+1；再从右到左扫，左边评分更高则取 max(自身, 右邻+1)。两趟分别保证右约束与左约束，合并后即最优解。时间 O(n)，空间 O(n)。', 'package main

import "fmt"

func candy(ratings []int) int {
	n := len(ratings)
	candies := make([]int, n)
	for i := range candies {
		candies[i] = 1
	}
	for i := 1; i < n; i++ {
		if ratings[i] > ratings[i-1] {
			candies[i] = candies[i-1] + 1
		}
	}
	sum := candies[n-1]
	for i := n - 2; i >= 0; i-- {
		if ratings[i] > ratings[i+1] && candies[i] < candies[i+1]+1 {
			candies[i] = candies[i+1] + 1
		}
		sum += candies[i]
	}
	return sum
}

func main() {
	fmt.Println(candy([]int{1, 0, 2})) // 期望 5
	fmt.Println(candy([]int{1, 2, 2})) // 期望 4
	fmt.Println(candy([]int{1}))       // 期望 1
}
', '贪心', '中等', 179 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '分发糖果');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '加油站', '判断能否绕环形路线一圈并求起点', '题意：环形路线上第 i 站有 gas[i] 的油、开到下一站耗油 cost[i]，求能绕一圈的起始站编号，不存在返回 -1。

思路：若总油量小于总耗油必然无解。否则从某站出发累计油量 cur，一旦 cur<0 说明以该段任何站为起点都到不了 i+1，直接把起点改为 i+1 并清零重新累计。全程可行时 start 即答案。时间 O(n)，空间 O(1)。', 'package main

import "fmt"

func canCompleteCircuit(gas, cost []int) int {
	total, cur, start := 0, 0, 0
	for i := range gas {
		total += gas[i] - cost[i]
		cur += gas[i] - cost[i]
		if cur < 0 {
			start = i + 1
			cur = 0
		}
	}
	if total < 0 {
		return -1
	}
	return start
}

func main() {
	fmt.Println(canCompleteCircuit([]int{1, 2, 3, 4, 5}, []int{3, 4, 5, 1, 2})) // 期望 3
	fmt.Println(canCompleteCircuit([]int{2, 3, 4}, []int{3, 4, 3}))             // 期望 -1
	fmt.Println(canCompleteCircuit([]int{5}, []int{4}))                         // 期望 0
}
', '贪心', '中等', 180 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '加油站');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '划分字母区间', '按字母不跨段原则切分字符串', '题意：把字符串分成尽量多的片段，使每个字母最多出现在一个片段中，返回各片段长度。

思路：先记录每个字母最后出现的位置。扫描时维护当前片段右边界 end 为已见字母最后位置的最大值；当扫描位置 i 到达 end，说明当前片段内所有字母都不会在后面出现，此时切分并记录长度。时间 O(n)，空间 O(1)。', 'package main

import "fmt"

func partitionLabels(s string) []int {
	last := [26]int{}
	for i := 0; i < len(s); i++ {
		last[s[i]-''a''] = i
	}
	res := []int{}
	start, end := 0, 0
	for i := 0; i < len(s); i++ {
		if last[s[i]-''a''] > end {
			end = last[s[i]-''a'']
		}
		if i == end {
			res = append(res, end-start+1)
			start = i + 1
		}
	}
	return res
}

func main() {
	fmt.Println(partitionLabels("ababcbacadefegdehijhklij")) // 期望 [9 7 8]
	fmt.Println(partitionLabels("eccbbbbdec"))               // 期望 [10]
	fmt.Println(partitionLabels("a"))                        // 期望 [1]
}
', '贪心', '中等', 181 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '划分字母区间');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '下一个更大元素 I', '子集元素在母数组中的右侧更大值', '题意：nums1 是 nums2 的子集，对 nums1 中每个元素求它在 nums2 里右侧第一个更大的值，不存在则为 -1。

思路：对 nums2 使用单调递减栈：遍历到 v 时，弹出所有小于 v 的栈顶元素，并把 v 记为它们的答案，结果存入哈希表；最后按 nums1 的顺序查表输出。每个元素入栈出栈各一次，时间 O(m+n)，空间 O(n)。', 'package main

import "fmt"

func nextGreaterElement(nums1, nums2 []int) []int {
	m := map[int]int{}
	stack := []int{}
	for _, v := range nums2 {
		for len(stack) > 0 && stack[len(stack)-1] < v {
			m[stack[len(stack)-1]] = v
			stack = stack[:len(stack)-1]
		}
		stack = append(stack, v)
	}
	res := make([]int, len(nums1))
	for i, v := range nums1 {
		if g, ok := m[v]; ok {
			res[i] = g
		} else {
			res[i] = -1
		}
	}
	return res
}

func main() {
	fmt.Println(nextGreaterElement([]int{4, 1, 2}, []int{1, 3, 4, 2})) // 期望 [-1 3 -1]
	fmt.Println(nextGreaterElement([]int{2, 4}, []int{1, 2, 3, 4}))    // 期望 [3 -1]
}
', '栈', '简单', 182 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '下一个更大元素 I');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '下一个更大元素 II', '循环数组中的右侧更大值', '题意：循环数组中，求每个元素右侧（允许绕回开头）第一个更大的值，不存在为 -1。

思路：单调栈处理环形：把数组遍历两遍（下标对 n 取模），栈中存下标，遇到更大值就弹出并记录答案；只在第一遍入栈，防止同一元素重复入栈导致错误。时间 O(n)，空间 O(n)。', 'package main

import "fmt"

func nextGreaterElements(nums []int) []int {
	n := len(nums)
	res := make([]int, n)
	for i := range res {
		res[i] = -1
	}
	stack := []int{}
	for i := 0; i < 2*n; i++ {
		idx := i % n
		for len(stack) > 0 && nums[stack[len(stack)-1]] < nums[idx] {
			res[stack[len(stack)-1]] = nums[idx]
			stack = stack[:len(stack)-1]
		}
		if i < n {
			stack = append(stack, idx)
		}
	}
	return res
}

func main() {
	fmt.Println(nextGreaterElements([]int{1, 2, 1}))       // 期望 [2 -1 2]
	fmt.Println(nextGreaterElements([]int{1, 2, 3, 4, 3})) // 期望 [2 3 4 -1 4]
	fmt.Println(nextGreaterElements([]int{5, 4, 3, 2, 1})) // 期望 [-1 5 5 5 5]
}
', '栈', '中等', 183 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '下一个更大元素 II');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '最大矩形', '全 1 最大矩形面积', '题意：由 0 和 1 组成的二维矩阵，求只含 1 的最大矩形面积。

思路：逐行把矩阵转成直方图——heights[j] 表示以当前行为底、向上连续 1 的高度，然后对每行求柱状图最大矩形：单调栈弹出更高柱时，以它为高、以栈内新栈顶与当前位置为左右界计算宽度。每行一次直方图算法，总时间 O(mn)。', 'package main

import "fmt"

func largestRect(h []int) int {
	stack := []int{}
	best := 0
	for i := 0; i <= len(h); i++ {
		cur := 0
		if i < len(h) {
			cur = h[i]
		}
		for len(stack) > 0 && h[stack[len(stack)-1]] > cur {
			top := stack[len(stack)-1]
			stack = stack[:len(stack)-1]
			left := -1
			if len(stack) > 0 {
				left = stack[len(stack)-1]
			}
			if area := (i - left - 1) * h[top]; area > best {
				best = area
			}
		}
		stack = append(stack, i)
	}
	return best
}

func maximalRectangle(matrix [][]byte) int {
	if len(matrix) == 0 {
		return 0
	}
	n := len(matrix[0])
	heights := make([]int, n)
	best := 0
	for _, row := range matrix {
		for j := 0; j < n; j++ {
			if row[j] == ''1'' {
				heights[j]++
			} else {
				heights[j] = 0
			}
		}
		if r := largestRect(heights); r > best {
			best = r
		}
	}
	return best
}

func main() {
	m := [][]byte{
		{''1'', ''0'', ''1'', ''0'', ''0''},
		{''1'', ''0'', ''1'', ''1'', ''1''},
		{''1'', ''1'', ''1'', ''1'', ''1''},
		{''1'', ''0'', ''0'', ''1'', ''0''},
	}
	fmt.Println(maximalRectangle(m))                  // 期望 6
	fmt.Println(maximalRectangle([][]byte{{''0''}}))    // 期望 0
	fmt.Println(maximalRectangle([][]byte{{''1''}}))    // 期望 1
}
', '栈', '困难', 184 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '最大矩形');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '删除无效的括号', '删除最少括号使串合法并列出全部方案', '题意：删除最少数量的括号使字符串合法（括号匹配），返回所有可能的结果（不重复）。

思路：BFS 逐层删除。每层从队列取出字符串，若合法则收集并标记本层为最后一批（不再向下扩展，保证删除数最少）；否则尝试删除每个括号字符生成新串入队，用 visited 去重。合法性用计数器扫描判断。这是按层搜索（每次删一个）的典型应用。', 'package main

import (
	"fmt"
	"sort"
)

func isValidParen(str string) bool {
	count := 0
	for i := 0; i < len(str); i++ {
		if str[i] == ''('' {
			count++
		}
		if str[i] == '')'' {
			count--
			if count < 0 {
				return false
			}
		}
	}
	return count == 0
}

func removeInvalidParentheses(s string) []string {
	res := []string{}
	visited := map[string]bool{s: true}
	queue := []string{s}
	found := false
	for len(queue) > 0 && !found {
		size := len(queue)
		for k := 0; k < size; k++ {
			cur := queue[0]
			queue = queue[1:]
			if isValidParen(cur) {
				res = append(res, cur)
				found = true
			}
			for i := 0; i < len(cur); i++ {
				if cur[i] != ''('' && cur[i] != '')'' {
					continue
				}
				next := cur[:i] + cur[i+1:]
				if !visited[next] {
					visited[next] = true
					queue = append(queue, next)
				}
			}
		}
	}
	return res
}

func main() {
	res := removeInvalidParentheses("()())()")
	sort.Strings(res)
	fmt.Println(res) // 期望 [()()() (())()]

	res2 := removeInvalidParentheses("(a)())()")
	sort.Strings(res2)
	fmt.Println(res2) // 期望 [(a())() (a)()()]

	fmt.Println(removeInvalidParentheses(")(")) // 期望 []
}
', '栈', '困难', 185 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '删除无效的括号');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '数据流的中位数', '动态维护数据流的中位数', '题意：设计数据结构，支持 addNum 添加整数与 findMedian 返回当前中位数。

思路：对顶堆。大顶堆 small 存较小的一半、小顶堆 large 存较大的一半，保持 small 长度不小于且最多多 1：新数先入 small，再把 small 堆顶挪到 large，若 large 更长则回挪一个。中位数即 small 堆顶或两堆顶均值。Go 用 container/heap 实现，每次操作 O(log n)。', 'package main

import (
	"container/heap"
	"fmt"
)

type MinHeap []int

func (h MinHeap) Len() int            { return len(h) }
func (h MinHeap) Less(i, j int) bool  { return h[i] < h[j] }
func (h MinHeap) Swap(i, j int)       { h[i], h[j] = h[j], h[i] }
func (h *MinHeap) Push(x any)         { *h = append(*h, x.(int)) }
func (h *MinHeap) Pop() any {
	old := *h
	n := len(old)
	v := old[n-1]
	*h = old[:n-1]
	return v
}

type MaxHeap []int

func (h MaxHeap) Len() int            { return len(h) }
func (h MaxHeap) Less(i, j int) bool  { return h[i] > h[j] }
func (h MaxHeap) Swap(i, j int)       { h[i], h[j] = h[j], h[i] }
func (h *MaxHeap) Push(x any)         { *h = append(*h, x.(int)) }
func (h *MaxHeap) Pop() any {
	old := *h
	n := len(old)
	v := old[n-1]
	*h = old[:n-1]
	return v
}

type MedianFinder struct {
	small MaxHeap
	large MinHeap
}

func Constructor() MedianFinder {
	return MedianFinder{}
}

func (mf *MedianFinder) AddNum(num int) {
	heap.Push(&mf.small, num)
	heap.Push(&mf.large, heap.Pop(&mf.small).(int))
	if mf.large.Len() > mf.small.Len() {
		heap.Push(&mf.small, heap.Pop(&mf.large).(int))
	}
}

func (mf *MedianFinder) FindMedian() float64 {
	if mf.small.Len() > mf.large.Len() {
		return float64(mf.small[0])
	}
	return float64(mf.small[0]+mf.large[0]) / 2
}

func main() {
	mf := Constructor()
	mf.AddNum(1)
	mf.AddNum(2)
	fmt.Println(mf.FindMedian()) // 期望 1.5
	mf.AddNum(3)
	fmt.Println(mf.FindMedian()) // 期望 2

	mf2 := Constructor()
	mf2.AddNum(-1)
	mf2.AddNum(-2)
	fmt.Println(mf2.FindMedian()) // 期望 -1.5
}
', '堆', '困难', 186 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '数据流的中位数');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '前 K 个高频单词', '频率前 k 的单词，同频按字典序', '题意：返回出现频率前 k 的单词，频率相同按字典序升序排列。

思路：哈希表统计词频后，把候选单词按 频率降序、字典序升序 自定义排序，取前 k 个。也可用大小为 k 的小顶堆或桶排序把复杂度从 O(n log n) 优化到 O(n log k)。面试中先给出排序解再讨论优化方向更稳妥。', 'package main

import (
	"fmt"
	"sort"
)

func topKFrequent(words []string, k int) []string {
	count := map[string]int{}
	for _, w := range words {
		count[w]++
	}
	candidates := make([]string, 0, len(count))
	for w := range count {
		candidates = append(candidates, w)
	}
	sort.Slice(candidates, func(i, j int) bool {
		if count[candidates[i]] != count[candidates[j]] {
			return count[candidates[i]] > count[candidates[j]]
		}
		return candidates[i] < candidates[j]
	})
	return candidates[:k]
}

func main() {
	words := []string{"i", "love", "leetcode", "i", "love", "coding"}
	fmt.Println(topKFrequent(words, 2)) // 期望 [i love]
	fmt.Println(topKFrequent(words, 3)) // 期望 [i love coding]
	fmt.Println(topKFrequent([]string{"a", "b"}, 1)) // 期望 [a]
}
', '堆', '中等', 187 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '前 K 个高频单词');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '重构字符串', '重排使相邻字符均不相同', '题意：重排字符串使相邻字符都不相同，无解返回空串。

思路：统计字符频次放入大顶堆（频次相同按字符序，保证结果确定）。每次取出堆顶：若与结果末尾字符相同，则改取次顶字符，之后把未用完的字符放回堆中。若只剩与末尾相同的字符可用则无解。时间 O(n log 26)，近似 O(n)。', 'package main

import (
	"container/heap"
	"fmt"
)

type CharHeap [][2]int

func (h CharHeap) Len() int { return len(h) }
func (h CharHeap) Less(i, j int) bool {
	if h[i][0] != h[j][0] {
		return h[i][0] > h[j][0]
	}
	return h[i][1] < h[j][1]
}
func (h CharHeap) Swap(i, j int)   { h[i], h[j] = h[j], h[i] }
func (h *CharHeap) Push(x any)     { *h = append(*h, x.([2]int)) }
func (h *CharHeap) Pop() any {
	old := *h
	n := len(old)
	v := old[n-1]
	*h = old[:n-1]
	return v
}

func reorganizeString(s string) string {
	count := [26]int{}
	for i := 0; i < len(s); i++ {
		count[s[i]-''a'']++
	}
	h := &CharHeap{}
	for i := 0; i < 26; i++ {
		if count[i] > 0 {
			heap.Push(h, [2]int{count[i], i})
		}
	}
	res := make([]byte, 0, len(s))
	for h.Len() > 0 {
		a := heap.Pop(h).([2]int)
		if len(res) > 0 && res[len(res)-1] == byte(''a''+a[1]) {
			if h.Len() == 0 {
				return ""
			}
			b := heap.Pop(h).([2]int)
			res = append(res, byte(''a''+b[1]))
			b[0]--
			if b[0] > 0 {
				heap.Push(h, b)
			}
			heap.Push(h, a)
		} else {
			res = append(res, byte(''a''+a[1]))
			a[0]--
			if a[0] > 0 {
				heap.Push(h, a)
			}
		}
	}
	return string(res)
}

func main() {
	fmt.Println(reorganizeString("aab"))   // 期望 aba
	fmt.Println(reorganizeString("aaab"))  // 期望 ""
	fmt.Println(reorganizeString("vvvlo")) // 期望 vlvov
}
', '堆', '中等', 188 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '重构字符串');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '搜索旋转排序数组', '旋转升序数组中 O(log n) 查找', '题意：升序数组在某未知下标处旋转，要求 O(log n) 查找 target，不存在返回 -1。

思路：二分。每次取 mid 后必有一半是有序的：若左半有序且 target 落在 [nums[lo], nums[mid]) 内则搜左半，否则搜右半；右半有序时同理。通过 nums[lo]<=nums[mid] 判断哪一半有序。时间 O(log n)，空间 O(1)。', 'package main

import "fmt"

func searchRotated(nums []int, target int) int {
	lo, hi := 0, len(nums)-1
	for lo <= hi {
		mid := (lo + hi) / 2
		if nums[mid] == target {
			return mid
		}
		if nums[lo] <= nums[mid] {
			if nums[lo] <= target && target < nums[mid] {
				hi = mid - 1
			} else {
				lo = mid + 1
			}
		} else {
			if nums[mid] < target && target <= nums[hi] {
				lo = mid + 1
			} else {
				hi = mid - 1
			}
		}
	}
	return -1
}

func main() {
	fmt.Println(searchRotated([]int{4, 5, 6, 7, 0, 1, 2}, 0)) // 期望 4
	fmt.Println(searchRotated([]int{4, 5, 6, 7, 0, 1, 2}, 3)) // 期望 -1
	fmt.Println(searchRotated([]int{1}, 0))                   // 期望 -1
}
', '二分', '中等', 189 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '搜索旋转排序数组');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '搜索旋转排序数组 II', '含重复元素的旋转数组查找', '题意：数组含重复元素且经过旋转，判断 target 是否存在。

思路：框架与无重复版相同，但当 nums[lo]==nums[mid]==nums[hi] 时无法判断哪半有序，只能 lo++、hi-- 各缩一步再试。最坏情况（大量重复）退化为 O(n)，平均仍是 O(log n)。这是二分变形中处理重复键的标准技巧。', 'package main

import "fmt"

func searchRotated2(nums []int, target int) bool {
	lo, hi := 0, len(nums)-1
	for lo <= hi {
		mid := (lo + hi) / 2
		if nums[mid] == target {
			return true
		}
		if nums[lo] == nums[mid] && nums[mid] == nums[hi] {
			lo++
			hi--
			continue
		}
		if nums[lo] <= nums[mid] {
			if nums[lo] <= target && target < nums[mid] {
				hi = mid - 1
			} else {
				lo = mid + 1
			}
		} else {
			if nums[mid] < target && target <= nums[hi] {
				lo = mid + 1
			} else {
				hi = mid - 1
			}
		}
	}
	return false
}

func main() {
	fmt.Println(searchRotated2([]int{2, 5, 6, 0, 0, 1, 2}, 0)) // 期望 true
	fmt.Println(searchRotated2([]int{2, 5, 6, 0, 0, 1, 2}, 3)) // 期望 false
	fmt.Println(searchRotated2([]int{1, 0, 1, 1, 1}, 0))       // 期望 true
}
', '二分', '中等', 190 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '搜索旋转排序数组 II');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '爱吃香蕉的珂珂', '二分最小速度按时吃完香蕉', '题意：每小时吃一堆中的 k 根（不足一堆也按一小时计），求能在 h 小时内吃完所有香蕉的最小速度 k。

思路：答案在 [1, max(pile)] 上单调——速度越快越早吃完，故二分速度。对候选速度 mid 计算总耗时 sum（每堆 (p+mid-1)/mid 向上取整），不超过 h 则尝试更小速度，否则加大。时间 O(n log max(pile))。这是二分答案类问题的模板题。', 'package main

import "fmt"

func minEatingSpeed(piles []int, h int) int {
	lo, hi := 1, 0
	for _, p := range piles {
		if p > hi {
			hi = p
		}
	}
	for lo < hi {
		mid := (lo + hi) / 2
		hours := 0
		for _, p := range piles {
			hours += (p + mid - 1) / mid
		}
		if hours <= h {
			hi = mid
		} else {
			lo = mid + 1
		}
	}
	return lo
}

func main() {
	fmt.Println(minEatingSpeed([]int{3, 6, 7, 11}, 8))        // 期望 4
	fmt.Println(minEatingSpeed([]int{30, 11, 23, 4, 20}, 5))  // 期望 30
	fmt.Println(minEatingSpeed([]int{30, 11, 23, 4, 20}, 6))  // 期望 23
}
', '二分', '中等', 191 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '爱吃香蕉的珂珂');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '在排序数组中查找元素的第一个和最后一个位置', 'O(log n) 求目标值起止下标', '题意：升序数组（含重复）中找 target 的起止下标，不存在返回 [-1,-1]，要求 O(log n)。

思路：两次二分。写一个 lower(t) 返回第一个 大于等于 t 的下标：first=lower(target)，若越界或值不等则不存在；last=lower(target+1)-1 即最后一个 target 的位置。时间 O(log n)，空间 O(1)。', 'package main

import "fmt"

func searchRange(nums []int, target int) []int {
	lower := func(t int) int {
		lo, hi := 0, len(nums)
		for lo < hi {
			mid := (lo + hi) / 2
			if nums[mid] < t {
				lo = mid + 1
			} else {
				hi = mid
			}
		}
		return lo
	}
	first := lower(target)
	if first == len(nums) || nums[first] != target {
		return []int{-1, -1}
	}
	return []int{first, lower(target+1) - 1}
}

func main() {
	fmt.Println(searchRange([]int{5, 7, 7, 8, 8, 10}, 8)) // 期望 [3 4]
	fmt.Println(searchRange([]int{5, 7, 7, 8, 8, 10}, 6)) // 期望 [-1 -1]
	fmt.Println(searchRange([]int{}, 0))                  // 期望 [-1 -1]
}
', '二分', '中等', 192 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '在排序数组中查找元素的第一个和最后一个位置');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '寻找两个正序数组的中位数', 'O(log(m+n)) 求两有序数组中位数', '题意：求两个正序数组的中位数，要求 O(log(m+n)) 时间。

思路：对较短数组二分划分位置 i，另一数组划分 j=(m+n+1)/2-i，使左右两半元素个数相等。当左半最大值不大于右半最小值时划分正确：奇数长度答案为左半最大值，偶数为左右半最值的均值；否则根据大小关系移动二分边界。细节较多，建议画图理解。', 'package main

import "fmt"

func findMedianSortedArrays(nums1, nums2 []int) float64 {
	if len(nums1) > len(nums2) {
		return findMedianSortedArrays(nums2, nums1)
	}
	m, n := len(nums1), len(nums2)
	lo, hi := 0, m
	for lo <= hi {
		i := (lo + hi) / 2
		j := (m+n+1)/2 - i
		left1, right1 := -(1 << 60), 1<<60
		if i > 0 {
			left1 = nums1[i-1]
		}
		if i < m {
			right1 = nums1[i]
		}
		left2, right2 := -(1 << 60), 1<<60
		if j > 0 {
			left2 = nums2[j-1]
		}
		if j < n {
			right2 = nums2[j]
		}
		if left1 <= right2 && left2 <= right1 {
			if (m+n)%2 == 1 {
				if left1 > left2 {
					return float64(left1)
				}
				return float64(left2)
			}
			l := left1
			if left2 > l {
				l = left2
			}
			r := right1
			if right2 < r {
				r = right2
			}
			return float64(l+r) / 2
		} else if left1 > right2 {
			hi = i - 1
		} else {
			lo = i + 1
		}
	}
	return 0
}

func main() {
	fmt.Println(findMedianSortedArrays([]int{1, 3}, []int{2}))    // 期望 2
	fmt.Println(findMedianSortedArrays([]int{1, 2}, []int{3, 4})) // 期望 2.5
	fmt.Println(findMedianSortedArrays([]int{}, []int{1}))        // 期望 1
}
', '二分', '困难', 193 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '寻找两个正序数组的中位数');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '只出现一次的数字', '其余数字都出现两次找落单者', '题意：数组中除一个数字外其余都出现两次，要求 O(n) 时间、O(1) 空间找出它。

思路：异或运算满足交换律与结合律，且 a^a=0、a^0=a。把所有元素异或一遍，成对的自然抵消，剩下的就是只出现一次的数。时间 O(n)，空间 O(1)，是位运算入门必会技巧。', 'package main

import "fmt"

func singleNumber(nums []int) int {
	x := 0
	for _, v := range nums {
		x ^= v
	}
	return x
}

func main() {
	fmt.Println(singleNumber([]int{2, 2, 1}))       // 期望 1
	fmt.Println(singleNumber([]int{4, 1, 2, 1, 2})) // 期望 4
	fmt.Println(singleNumber([]int{1}))             // 期望 1
}
', '位运算', '简单', 194 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '只出现一次的数字');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '只出现一次的数字 II', '其余数字都出现三次找落单者', '题意：数组中除一个数字出现一次外，其余都恰好出现三次，找出它。

思路：状态机法。用两个变量 a、b 记录每一位出现次数模 3 的状态，每来一个新数做 a=(a^x)&^b、b=(b^x)&^a 的转移：出现三次的位会经历 01→10→00 的循环并归零，最终 a 中留下的就是答案。也可对 32 个位分别计数再取模 3 还原，更好写但常数略大。', 'package main

import "fmt"

func singleNumber2(nums []int) int {
	var a, b int
	for _, v := range nums {
		a = (a ^ v) &^ b
		b = (b ^ v) &^ a
	}
	return a
}

func main() {
	fmt.Println(singleNumber2([]int{2, 2, 3, 2}))          // 期望 3
	fmt.Println(singleNumber2([]int{0, 1, 0, 1, 0, 1, 99})) // 期望 99
	fmt.Println(singleNumber2([]int{5}))                   // 期望 5
}
', '位运算', '中等', 195 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '只出现一次的数字 II');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '只出现一次的数字 III', '找出两个只出现一次的数字', '题意：数组中恰有两个数字只出现一次，其余都出现两次，找出这两个数。

思路：全部异或得到 x=a^b。x 必含置位，取其最低位的 1（x & -x）作为分组标准：按该位把数组分成两组，a、b 必分属两组，各组内部异或即可分离出两个答案。时间 O(n)，空间 O(1)，是异或技巧的综合应用。', 'package main

import "fmt"

func singleNumber3(nums []int) []int {
	xor := 0
	for _, v := range nums {
		xor ^= v
	}
	diff := xor & (-xor)
	a, b := 0, 0
	for _, v := range nums {
		if v&diff != 0 {
			a ^= v
		} else {
			b ^= v
		}
	}
	return []int{a, b}
}

func main() {
	fmt.Println(singleNumber3([]int{1, 2, 1, 3, 2, 5})) // 期望 [3 5]
	fmt.Println(singleNumber3([]int{-1, 0}))            // 期望 [-1 0]
	fmt.Println(singleNumber3([]int{7, 3, 7, 9}))       // 期望 [3 9]
}
', '位运算', '困难', 196 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '只出现一次的数字 III');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '汉明距离', '两个整数二进制位不同的位数', '题意：求两个整数对应二进制位上取值不同的位数（汉明距离）。

思路：x^y 的置位即不同位，统计其中 1 的个数即可。统计用 Brian Kernighan 技巧：x & (x-1) 每次消去最低位的 1，循环次数恰好等于 1 的个数。时间 O(位数)，空间 O(1)。', 'package main

import "fmt"

func hammingDistance(x, y int) int {
	xor := x ^ y
	count := 0
	for xor != 0 {
		xor &= xor - 1
		count++
	}
	return count
}

func main() {
	fmt.Println(hammingDistance(1, 4))  // 期望 2
	fmt.Println(hammingDistance(3, 1))  // 期望 1
	fmt.Println(hammingDistance(0, 0))  // 期望 0
}
', '位运算', '简单', 197 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '汉明距离');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '数字范围按位与', '求 [m,n] 内所有数按位与的结果', '题意：计算闭区间 [m,n] 内所有整数按位与的结果。

思路：从低位向高位看，区间内只要某位同时出现过 0 和 1，按位与后该位必为 0；结果等于 m 和 n 的公共高位前缀，低位补 0。不断同时右移 m、n 直到相等并记录移位次数，再左移回去。时间 O(log n)，空间 O(1)。', 'package main

import "fmt"

func rangeBitwiseAnd(m, n int) int {
	shift := 0
	for m != n {
		m >>= 1
		n >>= 1
		shift++
	}
	return m << shift
}

func main() {
	fmt.Println(rangeBitwiseAnd(5, 7))            // 期望 4
	fmt.Println(rangeBitwiseAnd(0, 0))            // 期望 0
	fmt.Println(rangeBitwiseAnd(1, 2147483647))   // 期望 0
	fmt.Println(rangeBitwiseAnd(12, 15))          // 期望 12
}
', '位运算', '简单', 198 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '数字范围按位与');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '2 的幂', '一行判断整数是否为 2 的幂', '题意：判断整数 n 是否为 2 的幂（1、2、4、8……）。

思路：2 的幂的二进制恰有一个 1，而 n&(n-1) 恰好消去最低位的 1，所以结果为 0 且 n>0 时成立。一行代码：n > 0 && (n&(n-1)) == 0。时间 O(1)，空间 O(1)。相关技巧还有用 n&-n 取最低位 1。', 'package main

import "fmt"

func isPowerOfTwo(n int) bool {
	return n > 0 && (n&(n-1)) == 0
}

func main() {
	fmt.Println(isPowerOfTwo(1))   // 期望 true
	fmt.Println(isPowerOfTwo(16))  // 期望 true
	fmt.Println(isPowerOfTwo(3))   // 期望 false
	fmt.Println(isPowerOfTwo(0))   // 期望 false
	fmt.Println(isPowerOfTwo(-16)) // 期望 false
}
', '位运算', '简单', 199 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '2 的幂');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '省份数量', '并查集求连通分量个数', '题意：isConnected[i][j]=1 表示城市 i、j 直接相连（连通具有传递性），求省份（连通分量）个数。

思路：并查集。把所有直接相连的城市 Union，最后统计不同根节点个数。Find 用路径压缩，均摊近 O(1)。也可用 DFS/BFS 数连通块，复杂度同为 O(n²)（受输入规模限制）。并查集写法在边集动态加入时更易扩展。', 'package main

import "fmt"

type UF struct {
	parent []int
}

func NewUF(n int) *UF {
	p := make([]int, n)
	for i := range p {
		p[i] = i
	}
	return &UF{p}
}

func (u *UF) Find(x int) int {
	for u.parent[x] != x {
		u.parent[x] = u.parent[u.parent[x]]
		x = u.parent[x]
	}
	return x
}

func (u *UF) Union(a, b int) {
	ra, rb := u.Find(a), u.Find(b)
	if ra != rb {
		u.parent[ra] = rb
	}
}

func findCircleNum(isConnected [][]int) int {
	n := len(isConnected)
	uf := NewUF(n)
	for i := 0; i < n; i++ {
		for j := i + 1; j < n; j++ {
			if isConnected[i][j] == 1 {
				uf.Union(i, j)
			}
		}
	}
	count := 0
	for i := 0; i < n; i++ {
		if uf.Find(i) == i {
			count++
		}
	}
	return count
}

func main() {
	fmt.Println(findCircleNum([][]int{{1, 1, 0}, {1, 1, 0}, {0, 0, 1}})) // 期望 2
	fmt.Println(findCircleNum([][]int{{1, 0, 0}, {0, 1, 0}, {0, 0, 1}})) // 期望 3
	fmt.Println(findCircleNum([][]int{{1}}))                             // 期望 1
}
', '并查集', '中等', 200 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '省份数量');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '冗余连接', '找出树中多余的那条边', '题意：n 个节点的树多加了一条边形成环，找出这条多余的边（若有多条取输入中最后出现的那条）。

思路：按输入顺序逐条 Union，若某条边的两端已经在同一集合中，说明它会成环，即为答案。并查集天然按加入顺序处理，最后一次造成环的边会被正确返回。时间近 O(n·α(n))。', 'package main

import "fmt"

type UF struct {
	parent []int
}

func NewUF(n int) *UF {
	p := make([]int, n)
	for i := range p {
		p[i] = i
	}
	return &UF{p}
}

func (u *UF) Find(x int) int {
	for u.parent[x] != x {
		u.parent[x] = u.parent[u.parent[x]]
		x = u.parent[x]
	}
	return x
}

func (u *UF) Union(a, b int) {
	ra, rb := u.Find(a), u.Find(b)
	if ra != rb {
		u.parent[ra] = rb
	}
}

func findRedundantConnection(edges [][]int) []int {
	uf := NewUF(len(edges) + 1)
	for _, e := range edges {
		if uf.Find(e[0]) == uf.Find(e[1]) {
			return e
		}
		uf.Union(e[0], e[1])
	}
	return []int{}
}

func main() {
	fmt.Println(findRedundantConnection([][]int{{1, 2}, {1, 3}, {2, 3}}))             // 期望 [2 3]
	fmt.Println(findRedundantConnection([][]int{{1, 2}, {2, 3}, {3, 4}, {1, 4}, {1, 5}})) // 期望 [1 4]
}
', '并查集', '中等', 201 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '冗余连接');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '账户合并', '按共同邮箱合并用户账户', '题意：同一用户可能有多个账户条目，只要两个条目含有相同邮箱就属于同一人，合并后组内邮箱排序输出。

思路：以邮箱为元素的并查集。遍历账户：邮箱首次出现时记录其用户名，并把条目中每个邮箱与该条目首个邮箱 Union。最后按根分组、组内邮箱排序、组名取 owner。字符串并查集用 map 实现 find/union，时间近 O(总邮箱数)。', 'package main

import (
	"fmt"
	"sort"
)

func accountsMerge(accounts [][]string) [][]string {
	parent := map[string]string{}
	owner := map[string]string{}
	var find func(x string) string
	find = func(x string) string {
		for parent[x] != x {
			parent[x] = parent[parent[x]]
			x = parent[x]
		}
		return x
	}
	union := func(a, b string) {
		ra, rb := find(a), find(b)
		if ra != rb {
			parent[rb] = ra
		}
	}
	for _, acc := range accounts {
		name := acc[0]
		for _, email := range acc[1:] {
			if _, ok := parent[email]; !ok {
				parent[email] = email
				owner[email] = name
			}
			union(email, acc[1])
		}
	}
	groups := map[string][]string{}
	for email := range parent {
		root := find(email)
		groups[root] = append(groups[root], email)
	}
	res := [][]string{}
	for root, emails := range groups {
		sort.Strings(emails)
		row := append([]string{owner[root]}, emails...)
		res = append(res, row)
	}
	sort.Slice(res, func(i, j int) bool { return res[i][1] < res[j][1] })
	return res
}

func main() {
	accounts := [][]string{
		{"John", "johnsmith@mail.com", "john00@mail.com"},
		{"John", "johnnybravo@mail.com"},
		{"John", "johnsmith@mail.com", "john_newyork@mail.com"},
		{"Mary", "mary@mail.com"},
	}
	for _, row := range accountsMerge(accounts) {
		fmt.Println(row)
	}
	// 期望：
	// [John john00@mail.com john_newyork@mail.com johnsmith@mail.com]
	// [John johnnybravo@mail.com]
	// [Mary mary@mail.com]
}
', '并查集', '困难', 202 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '账户合并');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '等式方程的可满足性', '判断一组等式与不等式是否矛盾', '题意：给定形如 a==b 或 a!=b 的等式数组，判断所有等式能否同时成立。

思路：并查集分两步：先处理所有相等关系做 Union；再检查所有不等关系，若不等式两端已在同一集合中则矛盾返回 false。顺序不能反——先合并再判断，避免误伤。时间近 O(n·α)，是并查集处理等价关系的经典应用。', 'package main

import "fmt"

func equationsPossible(equations []string) bool {
	parent := make([]int, 26)
	for i := range parent {
		parent[i] = i
	}
	var find func(x int) int
	find = func(x int) int {
		for parent[x] != x {
			parent[x] = parent[parent[x]]
			x = parent[x]
		}
		return x
	}
	union := func(a, b int) {
		ra, rb := find(a), find(b)
		if ra != rb {
			parent[ra] = rb
		}
	}
	for _, eq := range equations {
		if eq[1] == ''='' {
			union(int(eq[0]-''a''), int(eq[3]-''a''))
		}
	}
	for _, eq := range equations {
		if eq[1] == ''!'' {
			if find(int(eq[0]-''a'')) == find(int(eq[3]-''a'')) {
				return false
			}
		}
	}
	return true
}

func main() {
	fmt.Println(equationsPossible([]string{"a==b", "b!=a"}))          // 期望 false
	fmt.Println(equationsPossible([]string{"b==a", "c==a", "d!=e"}))  // 期望 true
	fmt.Println(equationsPossible([]string{"a==b", "b==c", "a==c"}))  // 期望 true
}
', '并查集', '中等', 203 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '等式方程的可满足性');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '课程表', '判断课程依赖图是否存在环', '题意：prerequisites[i]=[a,b] 表示学 a 前必须先学 b，判断能否完成所有课程（即课程依赖图无环）。

思路：拓扑排序（Kahn 算法）。统计每门课入度，入度 0 的入队；每次取出一门课，把它所有后继的入度减一，减到 0 就入队。若最终处理的课程数等于总数则无环。时间 O(V+E)，空间 O(V+E)。', 'package main

import "fmt"

func canFinish(numCourses int, prerequisites [][]int) bool {
	indeg := make([]int, numCourses)
	adj := make([][]int, numCourses)
	for _, p := range prerequisites {
		adj[p[1]] = append(adj[p[1]], p[0])
		indeg[p[0]]++
	}
	queue := []int{}
	for i := 0; i < numCourses; i++ {
		if indeg[i] == 0 {
			queue = append(queue, i)
		}
	}
	count := 0
	for len(queue) > 0 {
		cur := queue[0]
		queue = queue[1:]
		count++
		for _, next := range adj[cur] {
			indeg[next]--
			if indeg[next] == 0 {
				queue = append(queue, next)
			}
		}
	}
	return count == numCourses
}

func main() {
	fmt.Println(canFinish(2, [][]int{{1, 0}}))          // 期望 true
	fmt.Println(canFinish(2, [][]int{{1, 0}, {0, 1}}))  // 期望 false
	fmt.Println(canFinish(3, [][]int{{1, 0}, {2, 1}}))  // 期望 true
}
', '图', '中等', 204 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '课程表');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '课程表 II', '返回一门可行的课程学习顺序', '题意：在课程表基础上，返回一个可行的学习顺序（拓扑序），无解返回空数组。

思路：与课程表相同的 Kahn 拓扑排序，只是把出队节点依次记录到 order 中，最后检查 order 长度是否等于课程数。若题目要求字典序最小的方案，可把队列换成小顶堆。时间 O(V+E)。', 'package main

import "fmt"

func findOrder(numCourses int, prerequisites [][]int) []int {
	indeg := make([]int, numCourses)
	adj := make([][]int, numCourses)
	for _, p := range prerequisites {
		adj[p[1]] = append(adj[p[1]], p[0])
		indeg[p[0]]++
	}
	queue := []int{}
	for i := 0; i < numCourses; i++ {
		if indeg[i] == 0 {
			queue = append(queue, i)
		}
	}
	order := []int{}
	for len(queue) > 0 {
		cur := queue[0]
		queue = queue[1:]
		order = append(order, cur)
		for _, next := range adj[cur] {
			indeg[next]--
			if indeg[next] == 0 {
				queue = append(queue, next)
			}
		}
	}
	if len(order) != numCourses {
		return []int{}
	}
	return order
}

func main() {
	fmt.Println(findOrder(2, [][]int{{1, 0}}))                        // 期望 [0 1]
	fmt.Println(findOrder(4, [][]int{{1, 0}, {2, 0}, {3, 1}, {3, 2}})) // 期望 [0 1 2 3]
	fmt.Println(findOrder(2, [][]int{{1, 0}, {0, 1}}))                // 期望 []
}
', '图', '中等', 205 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '课程表 II');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '克隆图', '深拷贝无向连通图', '题意：深拷贝一个无向连通图（节点含值与邻居列表），返回副本中的对应节点。

思路：DFS/BFS 遍历原图，用哈希表记录 原节点→副本节点。每访问一个新节点就创建副本并入表，然后递归克隆所有邻居挂到副本的邻居列表；已访问的节点直接返回表中副本，避免成环死循环。时间 O(V+E)，空间 O(V)。', 'package main

import "fmt"

type Node struct {
	Val       int
	Neighbors []*Node
}

func cloneGraph(node *Node) *Node {
	if node == nil {
		return nil
	}
	visited := map[*Node]*Node{}
	var dfs func(n *Node) *Node
	dfs = func(n *Node) *Node {
		if n == nil {
			return nil
		}
		if c, ok := visited[n]; ok {
			return c
		}
		cp := &Node{Val: n.Val}
		visited[n] = cp
		for _, nb := range n.Neighbors {
			cp.Neighbors = append(cp.Neighbors, dfs(nb))
		}
		return cp
	}
	return dfs(node)
}

func main() {
	n1 := &Node{Val: 1}
	n2 := &Node{Val: 2}
	n3 := &Node{Val: 3}
	n4 := &Node{Val: 4}
	n1.Neighbors = []*Node{n2, n4}
	n2.Neighbors = []*Node{n1, n3}
	n3.Neighbors = []*Node{n2, n4}
	n4.Neighbors = []*Node{n1, n3}

	cp := cloneGraph(n1)
	fmt.Println(cp.Val)                              // 期望 1
	fmt.Println(cp.Neighbors[0].Val, cp.Neighbors[1].Val) // 期望 2 4
	fmt.Println(cp != n1, cp.Neighbors[0] != n2)     // 期望 true true（深拷贝）
	fmt.Println(cp.Neighbors[0].Neighbors[0] == cp)  // 期望 true（环结构被正确复制）
	fmt.Println(cloneGraph(nil))                     // 期望 <nil>
}
', '图', '中等', 206 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '克隆图');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '被围绕的区域', '翻转被 X 包围的 O 区域', '题意：把棋盘上所有被 X 完全包围的 O 区域翻成 X（与边界连通的 O 保留）。

思路：正难则反。被包围的 O 等价于不与边界连通的 O。从四条边界上的所有 O 出发 DFS，把能到达的 O 标记为安全（如改为 #）；最后统一处理：# 恢复为 O，其余 O 翻为 X。时间 O(mn)，空间 O(mn)（递归栈）。', 'package main

import "fmt"

func solve(board [][]byte) {
	if len(board) == 0 {
		return
	}
	m, n := len(board), len(board[0])
	var dfs func(i, j int)
	dfs = func(i, j int) {
		if i < 0 || i >= m || j < 0 || j >= n || board[i][j] != ''O'' {
			return
		}
		board[i][j] = ''#''
		dfs(i+1, j)
		dfs(i-1, j)
		dfs(i, j+1)
		dfs(i, j-1)
	}
	for i := 0; i < m; i++ {
		dfs(i, 0)
		dfs(i, n-1)
	}
	for j := 0; j < n; j++ {
		dfs(0, j)
		dfs(m-1, j)
	}
	for i := 0; i < m; i++ {
		for j := 0; j < n; j++ {
			if board[i][j] == ''#'' {
				board[i][j] = ''O''
			} else if board[i][j] == ''O'' {
				board[i][j] = ''X''
			}
		}
	}
}

func main() {
	board := [][]byte{
		{''X'', ''X'', ''X'', ''X''},
		{''X'', ''O'', ''O'', ''X''},
		{''X'', ''X'', ''O'', ''X''},
		{''X'', ''O'', ''X'', ''X''},
	}
	solve(board)
	for _, row := range board {
		fmt.Println(string(row))
	}
	// 期望：XXXX / XXXX / XXXX / XOXX
}
', '图', '中等', 207 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '被围绕的区域');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '腐烂的橘子', '多源 BFS 求全部腐烂的分钟数', '题意：每分钟腐烂会传染给上下左右的新鲜橘子，求所有橘子腐烂所需分钟数，无法全部腐烂返回 -1。

思路：多源 BFS。把所有初始烂橘子同时入队，按层扩展：每处理完一层分钟数加一，新鲜橘子被感染后入队并把新鲜计数减一。结束后若还有新鲜橘子则返回 -1，否则返回分钟数。时间 O(mn)，空间 O(mn)。', 'package main

import "fmt"

func orangesRotting(grid [][]int) int {
	m, n := len(grid), len(grid[0])
	queue := [][2]int{}
	fresh := 0
	for i := 0; i < m; i++ {
		for j := 0; j < n; j++ {
			if grid[i][j] == 2 {
				queue = append(queue, [2]int{i, j})
			}
			if grid[i][j] == 1 {
				fresh++
			}
		}
	}
	minutes := 0
	dirs := [4][2]int{{1, 0}, {-1, 0}, {0, 1}, {0, -1}}
	for len(queue) > 0 && fresh > 0 {
		size := len(queue)
		for k := 0; k < size; k++ {
			cur := queue[0]
			queue = queue[1:]
			for _, d := range dirs {
				x, y := cur[0]+d[0], cur[1]+d[1]
				if x < 0 || x >= m || y < 0 || y >= n || grid[x][y] != 1 {
					continue
				}
				grid[x][y] = 2
				fresh--
				queue = append(queue, [2]int{x, y})
			}
		}
		minutes++
	}
	if fresh > 0 {
		return -1
	}
	return minutes
}

func main() {
	fmt.Println(orangesRotting([][]int{{2, 1, 1}, {1, 1, 0}, {0, 1, 1}})) // 期望 4
	fmt.Println(orangesRotting([][]int{{2, 1, 1}, {0, 1, 1}, {1, 0, 1}})) // 期望 -1
	fmt.Println(orangesRotting([][]int{{0, 2}}))                          // 期望 0
}
', '图', '中等', 208 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '腐烂的橘子');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '单词接龙', '字典中最短转换序列的长度', '题意：每次只能改动一个字母且中间词必须在字典中，求从 beginWord 到 endWord 的最短转换序列长度（含两端），不存在返回 0。

思路：BFS 逐层扩展，每层步数加一。生成邻居不必遍历字典：对单词每个位置尝试 26 种字母替换，若在字典集合中则入队并立即从集合删除（防止重复访问，同时保证最短性）。时间 O(N×L×26)，N 为字典大小，L 为词长。', 'package main

import "fmt"

func ladderLength(beginWord, endWord string, wordList []string) int {
	wordSet := map[string]bool{}
	for _, w := range wordList {
		wordSet[w] = true
	}
	if !wordSet[endWord] {
		return 0
	}
	queue := []string{beginWord}
	step := 1
	for len(queue) > 0 {
		size := len(queue)
		for k := 0; k < size; k++ {
			word := queue[0]
			queue = queue[1:]
			if word == endWord {
				return step
			}
			chars := []byte(word)
			for i := 0; i < len(chars); i++ {
				orig := chars[i]
				for c := byte(''a''); c <= ''z''; c++ {
					if c == orig {
						continue
					}
					chars[i] = c
					next := string(chars)
					if wordSet[next] {
						delete(wordSet, next)
						queue = append(queue, next)
					}
				}
				chars[i] = orig
			}
		}
		step++
	}
	return 0
}

func main() {
	dict := []string{"hot", "dot", "dog", "lot", "log", "cog"}
	fmt.Println(ladderLength("hit", "cog", dict)) // 期望 5
	fmt.Println(ladderLength("hit", "cog", []string{"hot", "dot", "dog", "lot", "log"})) // 期望 0
	fmt.Println(ladderLength("a", "c", []string{"a", "b", "c"})) // 期望 2
}
', '图', '困难', 209 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '单词接龙');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '颠倒二进制位', '翻转 32 位无符号整数的二进制位', '题意：把 32 位无符号整数的二进制位整体翻转（第 1 位与第 32 位互换……），输出翻转后的值。

思路：逐位搬运。循环 32 次：每次取 n 的最低位（n&1），拼到结果末尾（res 左移一位后或上该位），再把 n 右移一位。时间 O(1)（固定 32 次循环），空间 O(1)。进阶可用分治或查表法加速。', 'package main

import "fmt"

func reverseBits(n uint32) uint32 {
	var res uint32
	for i := 0; i < 32; i++ {
		res = (res << 1) | (n & 1)
		n >>= 1
	}
	return res
}

func main() {
	fmt.Println(reverseBits(43261596))   // 期望 964176192
	fmt.Println(reverseBits(4294967293)) // 期望 3221225471
	fmt.Println(reverseBits(0))          // 期望 0
}
', '数学', '简单', 210 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '颠倒二进制位');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '螺旋矩阵 II', '生成顺时针螺旋填充的方阵', '题意：生成 n×n 矩阵，按顺时针螺旋顺序填入 1 到 n²。

思路：与螺旋矩阵的读取同构：维护四个边界，按 上→右→下→左 的顺序写数，每写完一条边收缩对应边界，写下边与左边前检查边界有效性。时间 O(n²)，空间 O(1)（不计输出）。', 'package main

import "fmt"

func generateMatrix(n int) [][]int {
	matrix := make([][]int, n)
	for i := range matrix {
		matrix[i] = make([]int, n)
	}
	top, bottom, left, right := 0, n-1, 0, n-1
	num := 1
	for top <= bottom && left <= right {
		for j := left; j <= right; j++ {
			matrix[top][j] = num
			num++
		}
		top++
		for i := top; i <= bottom; i++ {
			matrix[i][right] = num
			num++
		}
		right--
		if top <= bottom {
			for j := right; j >= left; j-- {
				matrix[bottom][j] = num
				num++
			}
			bottom--
		}
		if left <= right {
			for i := bottom; i >= top; i-- {
				matrix[i][left] = num
				num++
			}
			left++
		}
	}
	return matrix
}

func main() {
	fmt.Println(generateMatrix(3)) // 期望 [[1 2 3] [8 9 4] [7 6 5]]
	fmt.Println(generateMatrix(1)) // 期望 [[1]]
	fmt.Println(generateMatrix(2)) // 期望 [[1 2] [4 3]]
}
', '数组', '中等', 211 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '螺旋矩阵 II');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '多数元素 II', '找出现次数大于 n/3 的所有元素', '题意：找出数组中出现次数严格大于 ⌊n/3⌋ 的所有元素（答案最多两个）。

思路：Boyer-Moore 投票法的扩展。维护两个候选 c1、c2 及计数：当前值等于某候选则计数加一，某计数为 0 则更换候选，否则两计数同减（相当于消去一对不同元素）。最后必须再遍历一遍验证真实频次，因为候选不一定达标。时间 O(n)，空间 O(1)。', 'package main

import "fmt"

func majorityElement2(nums []int) []int {
	var c1, c2, n1, n2 int
	for _, v := range nums {
		switch {
		case v == c1:
			n1++
		case v == c2:
			n2++
		case n1 == 0:
			c1, n1 = v, 1
		case n2 == 0:
			c2, n2 = v, 1
		default:
			n1--
			n2--
		}
	}
	count := map[int]int{}
	for _, v := range nums {
		count[v]++
	}
	res := []int{}
	if n1 > 0 && count[c1] > len(nums)/3 {
		res = append(res, c1)
	}
	if n2 > 0 && c2 != c1 && count[c2] > len(nums)/3 {
		res = append(res, c2)
	}
	return res
}

func main() {
	fmt.Println(majorityElement2([]int{3, 2, 3}))    // 期望 [3]
	fmt.Println(majorityElement2([]int{1}))          // 期望 [1]
	fmt.Println(majorityElement2([]int{1, 2}))       // 期望 [1 2]
	fmt.Println(majorityElement2([]int{1, 1, 1, 3, 3, 2, 2, 2})) // 期望 [1 2]
}
', '数组', '中等', 212 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '多数元素 II');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', 'Nim 游戏', '判断拿石子游戏的先手胜负', '题意：一堆 n 个石子，两人轮流拿 1~3 个，拿到最后一个者胜，问先手是否必胜。

思路：找规律。n=1、2、3 先手必胜；n=4 时无论拿几个都留给对手必胜态，故必败；归纳可得 n 是 4 的倍数时必败，其余必胜。结论一行：return n%4 != 0。这类博弈题的关键是写出小样本再观察周期。', 'package main

import "fmt"

func canWinNim(n int) bool {
	return n%4 != 0
}

func main() {
	fmt.Println(canWinNim(4))  // 期望 false
	fmt.Println(canWinNim(1))  // 期望 true
	fmt.Println(canWinNim(2))  // 期望 true
	fmt.Println(canWinNim(8))  // 期望 false
}
', '数学', '简单', 213 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = 'Nim 游戏');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '灯泡开关', 'n 轮切换后亮着的灯数', '题意：n 盏灯初始全灭，第 k 轮切换所有编号为 k 的倍数的灯，求 n 轮后亮着的灯数。

思路：编号 i 的灯被切换的次数等于其约数个数。约数成对出现，只有完全平方数的平方根那对合一，因此约数个数为奇数的恰是完全平方数——亮着的灯正好是编号为平方数的灯，个数为 ⌊√n⌋。循环 i*i<=n 计数即可，时间 O(√n)。', 'package main

import "fmt"

func bulbSwitch(n int) int {
	count := 0
	for i := 1; i*i <= n; i++ {
		count++
	}
	return count
}

func main() {
	fmt.Println(bulbSwitch(3))  // 期望 1
	fmt.Println(bulbSwitch(0))  // 期望 0
	fmt.Println(bulbSwitch(16)) // 期望 4
	fmt.Println(bulbSwitch(100)) // 期望 10
}
', '数学', '简单', 214 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '灯泡开关');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '阶乘后的零', '求 n! 末尾连续 0 的个数', '题意：求 n 的阶乘末尾连续 0 的个数。

思路：末尾 0 来自因子 10=2×5，而阶乘中因子 2 远多于 5，故只需数 5 的个数：n/5 + n/25 + n/125 + ……（循环每次 n/=5 并累加）。时间 O(log n)，空间 O(1)。注意大 n 下直接计算阶乘会溢出，数因子才是正解。', 'package main

import "fmt"

func trailingZeroes(n int) int {
	count := 0
	for n >= 5 {
		n /= 5
		count += n
	}
	return count
}

func main() {
	fmt.Println(trailingZeroes(3))   // 期望 0
	fmt.Println(trailingZeroes(5))   // 期望 1
	fmt.Println(trailingZeroes(25))  // 期望 6
	fmt.Println(trailingZeroes(100)) // 期望 24
}
', '数学', '简单', 215 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '阶乘后的零');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '实现 RandomizedSet', 'O(1) 插入删除并随机返回的集合', '题意：设计集合，支持 O(1) 时间的插入、删除与等概率随机返回一个元素。

思路：数组 + 哈希表。idx 记录值到下标的映射；插入追加到数组尾部；删除时用末尾元素覆盖被删位置并同步修正其映射，再截断数组——把 O(n) 的删除降到 O(1)。随机取数用 rand.Intn(len) 直接索引。均摊 O(1)，是哈希设计题的代表。', 'package main

import (
	"fmt"
	"math/rand"
)

type RandomizedSet struct {
	nums []int
	idx  map[int]int
}

func Constructor() RandomizedSet {
	return RandomizedSet{idx: map[int]int{}}
}

func (r *RandomizedSet) Insert(val int) bool {
	if _, ok := r.idx[val]; ok {
		return false
	}
	r.idx[val] = len(r.nums)
	r.nums = append(r.nums, val)
	return true
}

func (r *RandomizedSet) Remove(val int) bool {
	i, ok := r.idx[val]
	if !ok {
		return false
	}
	last := r.nums[len(r.nums)-1]
	r.nums[i] = last
	r.idx[last] = i
	r.nums = r.nums[:len(r.nums)-1]
	delete(r.idx, val)
	return true
}

func (r *RandomizedSet) GetRandom() int {
	return r.nums[rand.Intn(len(r.nums))]
}

func main() {
	rs := Constructor()
	fmt.Println(rs.Insert(1)) // 期望 true
	fmt.Println(rs.Remove(2)) // 期望 false
	fmt.Println(rs.Insert(2)) // 期望 true
	v := rs.GetRandom()
	fmt.Println(v == 1 || v == 2) // 期望 true（随机返回集合中的元素）
	fmt.Println(rs.Remove(1))     // 期望 true
	fmt.Println(rs.GetRandom())   // 期望 2
}
', '数学', '中等', 216 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '实现 RandomizedSet');
INSERT OR IGNORE INTO go_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '时间基于的键值存储', '按时间戳存取键值，查询最近版本', '题意：设计带时间戳的键值存储：set(key,value,timestamp) 存值，get(key,timestamp) 返回该 key 在不超过 timestamp 的最近一条 value，没有则返回空串。

思路：每个 key 对应一个按时间戳递增的条目列表（set 时间戳单调递增时天然有序）。get 时在列表中二分：找最后一个 timestamp 不大于查询值的条目，不存在返回空串。set O(1)，get O(log n)，是二分查找在工程设计中的应用。', 'package main

import "fmt"

type Entry struct {
	Ts  int
	Val string
}

type TimeMap struct {
	data map[string][]Entry
}

func Constructor() TimeMap {
	return TimeMap{data: map[string][]Entry{}}
}

func (tm *TimeMap) Set(key, value string, timestamp int) {
	tm.data[key] = append(tm.data[key], Entry{timestamp, value})
}

func (tm *TimeMap) Get(key string, timestamp int) string {
	entries := tm.data[key]
	lo, hi := 0, len(entries)
	for lo < hi {
		mid := (lo + hi) / 2
		if entries[mid].Ts <= timestamp {
			lo = mid + 1
		} else {
			hi = mid
		}
	}
	if lo == 0 {
		return ""
	}
	return entries[lo-1].Val
}

func main() {
	tm := Constructor()
	tm.Set("foo", "bar", 1)
	fmt.Println(tm.Get("foo", 1)) // 期望 bar
	fmt.Println(tm.Get("foo", 3)) // 期望 bar
	tm.Set("foo", "bar2", 4)
	fmt.Println(tm.Get("foo", 4))   // 期望 bar2
	fmt.Println(tm.Get("foo", 5))   // 期望 bar2
	fmt.Println(tm.Get("foo", 0) == "") // 期望 true
}
', '数学', '中等', 217 WHERE NOT EXISTS (SELECT 1 FROM go_contents WHERE category = 'code' AND title = '时间基于的键值存储');
