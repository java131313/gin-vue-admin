CREATE TABLE IF NOT EXISTS rust_contents (id INTEGER PRIMARY KEY AUTOINCREMENT, category TEXT NOT NULL, title TEXT NOT NULL, summary TEXT DEFAULT '', content TEXT DEFAULT '', code TEXT DEFAULT '', tag TEXT DEFAULT '', difficulty TEXT DEFAULT '', sort INTEGER DEFAULT 0, created_at TEXT DEFAULT CURRENT_TIMESTAMP, updated_at TEXT DEFAULT CURRENT_TIMESTAMP);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (84, 0, '学Rust', 'Rust', '/rust', '', 'MagicStick', 0, '', 21);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (84, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (85, 84, 'Rust学习', 'RustStudy', '/rust/study', 'rust/study/index', 'Reading', 1, '', 1);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (85, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (86, 84, '内容管理', 'RustManage', '/rust/manage', 'rust/manage/index', 'Document', 1, 'rust:list', 2);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (86, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (87, 86, '新增内容', '', '', '', '', 2, 'rust:create', 0);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (87, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (88, 86, '编辑内容', '', '', '', '', 2, 'rust:update', 0);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (88, 1);
INSERT OR IGNORE INTO menus (id, parent_id, title, name, path, component, icon, type, perm, sort) VALUES (89, 86, '删除内容', '', '', '', '', 2, 'rust:delete', 0);
INSERT OR IGNORE INTO role_menus (menu_id, role_id) VALUES (89, 1);
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '变量与可变性', 'let 默认不可变、mut 可变、const 常量与变量遮蔽。', 'Rust 的变量默认不可变：let x = 5; 之后不能改 x，想改要加 mut：let mut x = 5。

const 是编译期常量，必须标注类型，如 const MAX: u32 = 100_000;（下划线只是分隔符，方便阅读）。

变量遮蔽（shadowing）：可以用同名 let 重新声明，类型还能变——let x = 5; let x = "五"; 是合法的，这在 Go 里不允许。', '', '入门', '', 1 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '变量与可变性');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '标量与复合数据类型', '整型/浮点/布尔/字符，以及元组 tuple 和数组 array。', '标量类型：有符号整型 i8~i128 和 isize，无符号 u8~u128 和 usize（长度同指针），浮点 f32/f64，布尔 bool，字符 char（4 字节 Unicode，能存中文和 emoji）。

复合类型：元组 let t = (1, "go", 3.0); 用 t.0 取值；数组 let a = [1, 2, 3]; 长度固定、类型一致，越界访问会 panic（而不是返回脏数据）。

整数除法向下取整；Debug 格式化 {:?} 可以打印几乎所有类型。', '', '入门', '', 2 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '标量与复合数据类型');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '控制流：if / loop / while / for', '条件不写括号，loop 可以返回值，for 遍历一切。', 'if 条件不写括号，且条件必须是 bool（不能像 C 那样拿整数当条件）。if 是表达式，可以赋值：let n = if x > 0 { "正" } else { "非正" };

三种循环：loop 无限循环（用 break 退出，break 还能带返回值）；while 条件循环；for 遍历迭代器——for i in 0..5 是 0 到 4，0..=5 包含 5。

没有 while i < n { i++ } 这种自增运算符，用 i += 1。', '', '入门', '', 3 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '控制流：if / loop / while / for');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '所有权 Ownership', 'Rust 最核心的机制：每个值只有一个所有者，移动即失效。', '每个值都有一个所有者；同一时间只能有一个所有者；所有者离开作用域，值被自动释放（不需要 GC，也没有 free）。

赋值或传参默认是「移动」（move）：let s2 = s1; 之后 s1 就失效了（编译错误），因为堆上的 String 所有权转移给了 s2。

想复制堆数据用 s1.clone()（深拷贝）；i32、bool、char 这类栈上小数据实现了 Copy trait，赋值是拷贝不会失效。

函数传参同样发生移动——这就是 Rust 记忆负担的来源，也是它内存安全的根基。', '', '核心', '', 4 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '所有权 Ownership');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '借用与引用', '& 不可变借用、&mut 可变借用，规则保证数据竞争在编译期被消灭。', '不想转移所有权，就「借用」：&String 是不可变引用，可以多个同时存在；&mut String 是可变引用，同一时间只能有一个，且不能与不可变引用共存。

这套规则在编译期就杜绝了数据竞争——这是 Rust 敢宣称「无畏并发」的底气。

引用生命周期不能超过被引用者（悬垂引用直接编译错误）。函数想修改实参，参数写成 &mut T，调用处传 &mut value。', '', '核心', '', 5 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '借用与引用');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '生命周期 Lifetime', '标注引用的存活范围，让编译器验证没有悬垂引用。', '生命周期注解 ''a 是写给编译器的「存活契约」：fn longest<''a>(x: &''a str, y: &''a str) -> &''a str 表示「两个参数和返回值活得一样久（取较短者）」。

大多数时候编译器能自动推断（生命周期省略规则），函数签名里的 &str 不用写注解；一旦多个引用纠缠在一起（如返回其中较长者），就需要显式标注。

结构体里存引用也必须标注：struct Excerpt<''a> { text: &''a str }。

初学阶段记住：''a 不改变任何运行行为，它只是让编译器帮你检查。', '', '进阶', '', 6 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '生命周期 Lifetime');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '结构体 Struct', '字段 + impl 方法块，derive 自动实现常用 trait。', '结构体把多个字段捆在一起：struct User { name: String, age: u32 }。实例化后可以用 .. 语法做「结构体更新」。

方法写在 impl 块里：第一个参数是 &self（只读）或 &mut self（可改）或 self（取走所有权）；没有 self 的是关联函数，用 User::new() 调用（类似静态方法）。

#[derive(Debug)] 自动生成调试打印；#[derive(Clone, PartialEq)] 等等同理——derive 是 Rust 的「样板代码消除器」。', '', '核心', '', 7 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '结构体 Struct');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '枚举与 match', '带数据的枚举 + 穷尽式 match，Rust 表达力的源泉。', 'Rust 的枚举每个变体可以携带不同类型和数量的数据：enum Msg { Quit, Move { x: i32, y: i32 }, Write(String) }——一个枚举顶 C 的 union+tag。

match 是穷尽式匹配：少一个分支编译不过；=> 右边是表达式可以直接返回值；| 合并多个模式，.. 匹配范围，_ 兜底。

if let 是单分支 match 的简写：if let Some(v) = opt { ... }。', '', '核心', '', 8 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '枚举与 match');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Option 与 Result', '用类型消灭空指针：Some/None 与 Ok/Err。', 'Rust 没有 null。可能缺席的值用 Option<T>：Some(值) 或 None；可能失败的操作返回 Result<T, E>：Ok(值) 或 Err(错误)。

取用方式：match、if let，或便捷方法 unwrap()（失败就 panic，测试用）、unwrap_or(默认值)、map、and_then。

Result 配合 ? 运算符是错误处理的黄金搭档：? 遇到 Err 直接提前返回给调用者。

编译器强制你处理 None/Err——忘记处理就是编译错误，这就是「把bug消灭在编译期」。', '', '核心', '', 9 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Option 与 Result');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Vec 与 HashMap', '两个最常用的集合：动态数组和哈希表。', 'Vec<T> 是动态数组：vec![1, 2, 3] 创建，push 追加，pop 弹出，迭代用 for x in &v（借用）或 v.into_iter()（取走所有权）。

HashMap<K, V> 需要 use std::collections::HashMap；插入 insert，取值 get 返回 Option<&V>；entry 接口做「没有就插入」：counts.entry(word).or_insert(0) += 1 是词频统计的招牌写法。

两者在堆上分配，所有权规则与其他类型一致。', '', '核心', '', 10 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Vec 与 HashMap');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'trait 特征', '定义共享行为，类似接口但能更精确地约束。', 'trait 定义一组方法的签名（可带默认实现），任何类型都能 impl 它——这是 Rust 的「接口」，也是泛型约束的基础。

trait 作参数：fn show(item: &impl Summary) 或更通用的 fn show<T: Summary>(item: &T)；多个约束用 +：T: Summary + Display。

与 Go interface 的关键区别：impl 写在类型外部（可以为别人的类型实现自己的 trait），且是静态分发（编译期单态化，零开销）。

常用标准 trait：Display（{} 打印）、Debug（{:?}）、Clone、Iterator、From/Into。', '', '进阶', '', 11 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'trait 特征');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '泛型 Generics', '一份代码适配多种类型，编译期单态化零开销。', '函数、结构体、枚举都可以带类型参数 <T>：fn max<T: PartialOrd>(a: T, b: T) -> T。约束写在 : 后面（叫 trait bound）。

编译器会为每种实际类型生成一份专属代码（单态化），所以泛型没有运行期开销——和 Go 的泛型字典传递策略不同，Rust 选的是速度。

std 库里到处是你已经在用的泛型：Vec<T>、Option<T>、Result<T, E>、HashMap<K, V>。', '', '进阶', '', 12 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '泛型 Generics');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '闭包与迭代器', '|x| 表达式、move 捕获，以及惰性而强大的迭代器链。', '闭包是可以存进变量的匿名函数：let add = |a: i32, b: i32| a + b; 类型通常可省略。闭包会捕获环境变量；move 关键字强制夺取所有权（线程场景必备）。

迭代器是惰性链式处理：iter().filter().map().collect()——不写中间循环，不分配临时数组，直到 collect/sum/for_each 才真正执行，且编译器优化后常常和手写循环一样快。

三个常用入口：iter()（借用）、iter_mut()（可变借用）、into_iter()（取走所有权）。', '', '进阶', '', 13 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '闭包与迭代器');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '错误处理：panic 与 ? 运算符', '不可恢复用 panic，可恢复用 Result + ? 逐级上传。', '两类错误：不可恢复的 bug 用 panic!（越界、unwrap 到 None 也是 panic）；可预期的失败返回 Result。

? 运算符只能用在返回 Result/Option 的函数里：let content = fs::read_to_string(path)?; 出错时立刻把 Err 返回给调用者，成功则取出 Ok 里的值——它消灭了层层叠叠的 if err != nil。

链式组合：fn read() -> Result<String, std::io::Error> { let a = fs::read_to_string("a.txt")?; Ok(a) }。

惯例：库代码用 Result 让调用者决定；应用顶层可以 unwrap/expect 快速失败。', '', '进阶', '', 14 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '错误处理：panic 与 ? 运算符');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Cargo 包管理与构建', 'Rust 的官方构建工具：new/build/run/test/add 五连。', 'cargo new hello 创建项目；cargo build 编译（--release 优化版）；cargo run 编译并运行；cargo test 跑测试；cargo check 只检查不生成产物（最快）。

依赖写在 Cargo.toml 的 [dependencies] 里，或者命令行 cargo add serde——版本号 "1.0" 表示兼容 1.x 的最新版（语义化版本）。

Cargo.lock 锁定精确版本，应用要提交它；crates.io 是官方仓库。

测试就写在源码里：#[cfg(test)] mod tests { #[test] fn it_works() { assert_eq!(2+2, 4); } }。', '', '工具链', '', 1 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'Cargo 包管理与构建');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'serde 序列化', 'derive 两个宏 + serde_json，Rust 的 JSON 事实标准。', 'serde 是 Rust 序列化生态的基石：给结构体加 #[derive(Serialize, Deserialize)]，就能和 JSON/YAML/TOML 互转。

serde_json::to_string(&obj) 序列化；serde_json::from_str::<T>(json) 反序列化（返回 Result）。

字段重命名 #[serde(rename = "userName")] 对接前端驼峰；#[serde(default)] 缺字段用默认值；Option 字段天然处理可空。

Playground 预装了 serde，下面的代码可以直接在线运行。', '', '序列化', '', 2 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'serde 序列化');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tokio 异步运行时', '#[tokio::main]、async/.await、spawn 并发任务。', 'Rust 的 async 只是状态机，需要运行时驱动——tokio 是事实标准。入口加 #[tokio::main]，main 就变成异步的。

async fn 返回 Future，.await 等待结果；tokio::spawn 把任务丢进线程池并发执行，返回 JoinHandle，await 它拿到结果。

tokio::time::sleep 是异步睡眠（不阻塞线程）；join! 宏同时等待多个 future；select! 谁先完成用谁。

与 Go goroutine 的差别：Rust 的 async 是「惰性的」——不 await/spawn 就不会执行。', '', '异步', '', 3 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tokio 异步运行时');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum Web 框架', 'tokio 生态的现代 Web 框架：Router + Handler + 提取器。', 'axum 是 tokio 团队官方的 Web 框架，基于 tower 中间件生态，写法现代：路由用 Router::new().route("/path", get(handler))，处理函数就是普通 async fn。

提取器（Extractor）从请求里拿数据：Path<i32> 路径参数、Query<T> 查询串、Json<T> 请求体、State<Arc<AppState>> 共享状态——全部靠类型驱动。

返回 String、Json<T>、(StatusCode, Json<T>) 都实现了 IntoResponse。

注意：Playground 未预装 axum，本页代码需要本地运行：cargo add axum tokio --features tokio/full。', '', 'Web', '', 4 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum Web 框架');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'reqwest HTTP 客户端', '发 HTTP 请求的事实标准，配合 tokio 使用。', 'reqwest 是 Rust 最常用的 HTTP 客户端：reqwest::get(url) 一行发请求；复杂的用 Client::builder() 定制超时、Header、代理。

.get/.post 之后接 .json(&body) 发 JSON、.send() 发送、.json::<T>() 把响应反序列化成结构体（配合 serde）。

所有操作都是 async，要在 tokio 运行时里 .await。

注意：Playground 的沙箱禁止外网访问，下面的代码会演示错误处理分支——本地运行时就能真正请求成功。', '', '网络', '', 5 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'reqwest HTTP 客户端');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'clap 命令行解析', 'derive 宏生成 CLI：结构体即命令行说明书。', 'clap 的 derive 模式：给结构体加 #[derive(Parser)]，字段就是参数——#[arg(short, long)] 生成 -n/--name，类型自动校验，帮助文档自动生成。

子命令用 #[derive(Subcommand)] 的枚举。

Parser::parse() 读真实命令行；测试时用 try_parse_from(["prog", "--name", "x"]) 从数组解析——下面的在线示例就是这么演示的。', '', '工具链', '', 6 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'clap 命令行解析');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'thiserror 与 anyhow', '库用 thiserror 定义错误类型，应用用 anyhow 一路 ? 到底。', '手写 impl Display + impl Error 很啰嗦，两个库各管一段：

thiserror（库作者用）：#[derive(Error)] + #[error("消息 {0}")] 自动生成 Display 和 Error 实现，#[from] 自动转换底层错误。

anyhow（应用作者用）：anyhow::Result<T> 是 Box<dyn Error> 的顺手封装，任何错误都能 ? 上传，anyhow!("...") 随手造错，context("说明") 给错误加一层上下文。

惯例：写库暴露具体错误类型（thiserror），写应用只管往上抛（anyhow）。', '', '错误处理', '', 7 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'thiserror 与 anyhow');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tracing 结构化日志', '比 println 专业的日志：级别、字段、跨异步追踪。', 'tracing 是现代 Rust 应用的日志标准：tracing::info!("消息") 打日志，info!(user_id = 42, "登录成功") 带结构化字段——机器可查，人也可读。

级别从低到高：trace / debug / info / warn / error。

输出由 subscriber 控制：tracing_subscriber::fmt::init() 输出到控制台；用环境变量 RUST_LOG=debug 控制级别。

span（跨度）能把一段异步流程的日志串起来，是排查微服务问题的利器。', '', '可观测', '', 8 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tracing 结构化日志');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sqlx 异步数据库', '编译期检查 SQL 的异步数据库库，支持 PG/MySQL/SQLite。', 'sqlx 是纯 Rust 的异步数据库库，支持 PostgreSQL / MySQL / SQLite，不需要 ORM 也能写得很舒服。

连接池：PgPool::connect("postgres://...").await；查询：sqlx::query!("SELECT id, name FROM users WHERE id = $1", id).fetch_one(&pool)——query! 宏在编译期连数据库校验 SQL 和类型，写错列名直接编译失败（需 DATABASE_URL 或离线模式）。

配合 serde：#[derive(sqlx::FromRow)] 让查询结果直接映射到结构体。

注意：Playground 没有数据库也没有预装 sqlx，本页代码供本地学习。', '', '数据库', '', 9 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'sqlx 异步数据库');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'rayon 数据并行', '一行 par_iter() 把循环铺到所有 CPU 核心。', 'rayon 是 Rust 的数据并行库：把 iter() 换成 par_iter()，map/filter/sum 就自动分布到全局线程池的所有核心上——改动一行，多核加速。

背后是工作窃取（work-stealing）调度；数据竞争由所有权系统在编译期挡掉，所以敢叫「无畏并行」。

适合 CPU 密集的大集合计算；小数据量或 IO 密集不要用它（用 tokio）。

下面的示例在 Playground 可直接运行。', '', '并发', '', 10 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'rayon 数据并行');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', 'Hello Rust', '第一个 Rust 程序：println! 与格式化占位符。', 'println! 是宏不是函数（注意感叹号）；{} 是占位符，{变量名} 可以直接内嵌变量，{:?} 用 Debug 格式打印。

函数入口是 fn main()，语句以分号结尾。', '', '入门', '简单', 1 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = 'Hello Rust');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', 'FizzBuzz', '3 的倍数打 Fizz，5 的倍数打 Buzz，都是打 FizzBuzz。', '最经典的面试热身题。用 match 配元组 (n%3==0, n%5==0) 写最优雅；if-else 链也完全可以。

注意先判断「同时整除」的分支，否则会被 3 的分支截胡。', '', '算法', '简单', 2 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = 'FizzBuzz');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '两数之和', '数组中找两个数使其和为目标值，返回下标。', '哈希表一遍遍历：边扫边把「值 → 下标」存进 HashMap，每来一个数先查 target - num 是否已见过。

时间 O(n)，空间 O(n)；比双重循环的 O(n²) 快得多。', '', '算法', '简单', 3 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '两数之和');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '回文判断', '判断字符串是否回文（忽略大小写与非字母数字）。', '先过滤出字母数字并统一小写，然后双指针一头一尾向中间夹。

Rust 的 chars() 按 Unicode 字符迭代，比按下标切字节安全（中文不会切碎）。', '', '字符串', '简单', 4 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '回文判断');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '斐波那契数列', '迭代法与迭代器链两种写法，避免递归爆炸。', '递归 fib(n)=fib(n-1)+fib(n-2) 是 O(2^n)，n=50 就要算到天荒地老。

迭代法 O(n) 时间 O(1) 空间；(a, b) = (b, a+b) 同时赋值最顺手——Rust 里写 let (a, b) = (b, a + b)。

迭代器写法 (0..).scan 更「Rust」，体会惰性序列的魅力。', '', '算法', '简单', 5 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '斐波那契数列');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '阶乘计算', '递归与迭代两种写法，以及大数溢出的处理思路。', 'n! = 1×2×…×n。迭代版用 (1..=n).product() 一行搞定——Rust 迭代器有现成的 product 归约。

u64 最多存 20!；更大的需要大数库（如 num-bigint）。面试里常被追问溢出：要么换 u128，要么返回 Option 报告溢出（checked_mul）。', '', '算法', '简单', 6 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '阶乘计算');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '素数判断与筛选', '试除法判断素数，埃氏筛批量筛选。', '单个判断：试除到 √n 即可——如果 n 有大于 √n 的因子，必然配一个小于 √n 的因子。

批量筛选：埃拉托斯特尼筛法，把每个素数的倍数划掉，剩下的是素数，O(n log log n)。', '', '算法', '简单', 7 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '素数判断与筛选');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '反转字符串与单词', '字符级反转用 collect，单词级反转用 split + collect。', '字符反转：s.chars().rev().collect::<String>()——三件套链式调用。

按单词反转：split_whitespace() 切开（自动处理多个空格），rev() 倒序，collect::<Vec<_>>().join(" ") 拼回。

注意 Rust 字符串不能直接按下标取字符（UTF-8 变长），必须走 chars() 迭代。', '', '字符串', '简单', 8 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '反转字符串与单词');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '最大子数组和', 'Kadane 算法：局部最优接力，O(n) 一次扫描。', 'Kadane 算法：维护「以当前元素结尾的最大和」cur = max(x, cur + x)——前面的和是正资产就带上，是负资产就扔掉重开；全局答案取历史最大。

一次遍历 O(n) 时间 O(1) 空间，是动态规划「状态设计」的最小样板。', '', '算法', '中等', 9 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '最大子数组和');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '温度转换器', '摄氏华氏互转，封装成带方法的结构体。', '公式：F = C × 9/5 + 32；C = (F − 32) × 5/9。

练习点：把转换逻辑写成结构体的方法（impl + &self），用 {.:1} 控制小数位数，体会「数据 + 行为」的组织方式。', '', '入门', '简单', 10 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '温度转换器');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '单词频率统计', 'HashMap 计数 + 排序输出 TopN，文本处理标配。', '三步走：split_whitespace 切词 → entry().or_insert(0) 计数 → 收集成 Vec 按次数排序。

HashMap 遍历顺序是乱的，TopN 必须显式排序；sort_by 的闭包里 b.1.cmp(a.1) 是降序（b 在前）。

配合 chars().filter 清洗标点，就是一个小型文本分析器。', '', '算法', '中等', 11 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '单词频率统计');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '多线程并发计数', 'thread + Arc<Mutex> 安全共享，mpsc 通道传消息。', 'std::thread::spawn 开线程，闭包要 move 拿走数据；join() 等待结束。

多线程共享计数器：Arc<Mutex<i32>>——Arc 让多个线程持有同一份数据的引用计数，Mutex 保证同一时刻只有一个线程能改；lock().unwrap() 拿锁，离开作用域自动释放。

mpsc 通道（多生产者单消费者）是另一种思路：各线程把结果 send 进通道，主线程收——「用通信共享内存」而非「用锁共享内存」。', '', '并发', '中等', 12 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '多线程并发计数');
