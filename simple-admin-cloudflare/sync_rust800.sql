INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'JoinSet 任务集合管理', '任务集合统一派生与收割', 'JoinSet 把多个 spawn 的任务收进同一集合统一管理，解决一堆 JoinHandle 散落各处难以收割、难以统一中止的问题。元素须同返回类型，可随循环不断 push。

收割用 join_next().await：谁先完成先返回谁，结果是 Option<Result<T, JoinError>>，集合空返回 None。与 join_all 按原顺序等全部不同，它按完成序收割，适合边完成边处理。

配套能力：abort_all 一键中止全部，detach_all 脱离集合继续跑。经典用法是配信号量做限并发爬虫：循环 push，join_next 腾位，集合长度就是并发水位。', 'use tokio::task::JoinSet;
use tokio::time::{sleep, Duration};

#[tokio::main]
async fn main() {
    let mut set = JoinSet::new();

    for i in 0..5u64 {
        set.spawn(async move {
            sleep(Duration::from_millis(50 * (5 - i))).await;
            (i, i * i)
        });
    }

    // 谁先完成就先收割谁，结果按完成顺序到达
    while let Some(res) = set.join_next().await {
        let (i, sq) = res.unwrap();
        println!("任务 {i} 完成，平方 = {sq}");
    }
    println!("全部结束");
}', '异步', '', 210 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'JoinSet 任务集合管理');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Semaphore 并发许可闸门', '许可计数控制并发上限', 'Semaphore 维护许可计数：acquire 拿走一个，Permit drop 时自动归还。计数设为 N 就是最多 N 个任务同时进入的闸门，常用于限制对数据库、下游 API 的并发冲击。

acquire_owned 配合 Arc<Semaphore> 把 Permit 带进 spawn 的任务，是异步限流标准姿势；try_acquire 非阻塞，拿不到走降级；available_permits 观测水位。

进阶：close 后新 acquire 立即失败，适合停机拒新活；forget 永久扣减许可，可动态收缩容量。它只管数量不管互斥，与锁不同。', 'use std::sync::Arc;
use tokio::sync::Semaphore;
use tokio::time::{sleep, Duration};

#[tokio::main]
async fn main() {
    let sem = Arc::new(Semaphore::new(3)); // 最多 3 个并发
    let mut handles = Vec::new();

    for i in 0..10 {
        let sem = sem.clone();
        handles.push(tokio::spawn(async move {
            let _permit = sem.acquire_owned().await.unwrap();
            println!("任务 {i} 获得许可");
            sleep(Duration::from_millis(100)).await;
        }));
    }

    for h in handles {
        h.await.unwrap();
    }
    println!("剩余许可: {}", sem.available_permits());
}', '并发', '', 211 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'Semaphore 并发许可闸门');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Notify 一次性与循环通知', '许可式唤醒，可存一次信号', 'Notify 是最轻量的任务通知原语：notified().await 等待，notify_one 唤醒一个等待者。关键语义是许可存储——notify_one 时无人在等，许可会存起来，下一个 notified() 立即返回，信号不丢。

notify_waiters 唤醒当前所有等待者但不存许可，之后再来等待的任务照样挂起。停机广播这类只通知在场者用它；单次握手用 notify_one。

典型用途：启动信号、single-flight 合并、完成通知。它不传数据，要带数据换 oneshot 或 watch；notified() 要先创建再 await，避免竞态漏通知。', 'use std::sync::Arc;
use tokio::sync::Notify;
use tokio::time::{sleep, Duration};

#[tokio::main]
async fn main() {
    let notify = Arc::new(Notify::new());

    // 先通知后等待：许可被存起来，notified() 立即返回
    notify.notify_one();
    notify.notified().await;
    println!("消费掉之前存储的一次许可");

    let n2 = notify.clone();
    tokio::spawn(async move {
        sleep(Duration::from_millis(100)).await;
        n2.notify_one();
    });

    println!("等待通知...");
    notify.notified().await;
    println!("被唤醒，程序结束");
}', '异步', '', 212 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'Notify 一次性与循环通知');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'task_local! 任务局部存储', '跟随任务而非线程的局部变量', 'thread_local! 在异步下不可靠：任务会在 worker 线程间迁移，.await 前后读到的线程局部值可能属于别人。task_local! 把值绑定在任务上，跟着任务走。

用法是静态声明加 scope 注入：REQUEST_ID.scope(42, fut).await，fut 内任意深度都能 REQUEST_ID.with 读到。未注入时 with 会 panic，try_with 返回 Result 更安全。

适合请求 ID、租户、tracing 上下文这类隐式参数，免去逐层传参。注意不跨 spawn 继承：tokio::spawn 的新任务有自己的空间，需取出再注入。', 'use tokio::task_local;

task_local! {
    static REQUEST_ID: u64;
}

async fn handle() {
    // 任意深度的 await 之后依然能取到
    tokio::task::yield_now().await;
    let id = REQUEST_ID.with(|v| *v);
    println!("当前请求 ID = {id}");
}

#[tokio::main]
async fn main() {
    REQUEST_ID.scope(42, handle()).await;

    let a = REQUEST_ID.scope(1, handle());
    let b = REQUEST_ID.scope(2, handle());
    tokio::join!(a, b); // 两个并发任务各自隔离
}', '异步', '', 213 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'task_local! 任务局部存储');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'spawn_blocking 与 block_in_place 对比', '两种阻塞安置方式的分工', '两者都防阻塞卡住 executor，机制不同。spawn_blocking 把闭包送到独立阻塞线程池（默认上限 512），返回 JoinHandle，结果稍后 await 收割，适合文件、加解密、同步 SDK。

block_in_place 就地声明：当前 worker 临时转阻塞，名下异步任务移交其他 worker。零往返、可借栈数据，但仅 multi_thread 可用，current_thread 下直接 panic。

选型：写库优先 spawn_blocking 以兼容单线程运行时；multi_thread 下短平快且要借用局部变量时用 block_in_place。', 'use tokio::time::{sleep, Duration};

fn heavy_compute() -> u64 {
    std::thread::sleep(Duration::from_millis(100)); // 模拟 CPU 密集或阻塞 IO
    42
}

#[tokio::main] // 默认 multi_thread 运行时
async fn main() {
    // 方式一：丢给阻塞线程池，拿回 JoinHandle
    let v = tokio::task::spawn_blocking(heavy_compute).await.unwrap();
    println!("spawn_blocking 结果: {v}");

    // 方式二：就地声明阻塞，当前 worker 的活移交他人
    let v2 = tokio::task::block_in_place(heavy_compute);
    println!("block_in_place 结果: {v2}");

    sleep(Duration::from_millis(10)).await;
}', '异步', '', 214 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'spawn_blocking 与 block_in_place 对比');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Runtime Builder 定制运行时', '手工构建运行时精细调参', '#[tokio::main] 只是 Builder 的语法糖，精细控制就手工构建：new_current_thread 单线程，new_multi_thread 多线程。嵌入已有应用、集成测试、一进程多运行时都走这条路。

常用旋钮：worker_threads 定 worker 数；enable_all 同开 time 与 IO 驱动，漏了 sleep 会 panic；thread_name 方便观测；on_thread_start 给每个 worker 做初始化。

block_on 是入口；运行时 drop 时直接丢弃异步任务，关机顺序要自己设计。测试常配 start_paused 用虚拟时钟。', 'fn main() {
    // 不用 #[tokio::main]，手工构建运行时
    let rt = tokio::runtime::Builder::new_current_thread()
        .enable_all() // 启用 time 与 IO 驱动
        .build()
        .expect("构建运行时失败");

    rt.block_on(async {
        let t = tokio::time::Instant::now();
        tokio::time::sleep(std::time::Duration::from_millis(50)).await;
        println!("单线程运行时睡醒了: {:?}", t.elapsed());
    });

    let rt2 = tokio::runtime::Builder::new_multi_thread()
        .worker_threads(2)
        .thread_name("my-worker")
        .enable_all()
        .build()
        .unwrap();
    rt2.block_on(async {
        println!("多线程运行时线程名: {:?}", std::thread::current().name());
    });
}', '工程', '', 215 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'Runtime Builder 定制运行时');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'LocalSet 与 !Send 任务', '单线程运行 !Send 任务', 'tokio::spawn 要求 Future: Send，因为任务可能被调度到任何 worker。Rc、RefCell 或某些 !Send 的 FFI 对象要用 spawn_local：任务保证只在当前线程执行，永不迁移。

spawn_local 的任务必须挂在 LocalSet 上，且运行时是 current_thread。驱动用 LocalSet::block_on(&rt, fut) 或 run_until(fut)。

代价：单线程无并行，CPU 密集任务会拖垮同线程所有任务。常见组合：!Send 子系统单独起一个 current_thread 线程加 LocalSet，用 channel 通信。', 'use std::rc::Rc;

fn main() {
    let rt = tokio::runtime::Builder::new_current_thread()
        .enable_all()
        .build()
        .unwrap();
    let local = tokio::task::LocalSet::new();

    local.block_on(&rt, async {
        let rc = Rc::new(7); // !Send，普通 spawn 会拒绝编译
        let mut handles = Vec::new();
        for _ in 0..3 {
            let rc = rc.clone();
            handles.push(tokio::task::spawn_local(async move {
                Rc::strong_count(&rc)
            }));
        }
        for h in handles {
            println!("strong_count = {}", h.await.unwrap());
        }
    });
}', '异步', '', 216 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'LocalSet 与 !Send 任务');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tokio 四种通道选型对比', '按消息语义选通道类型', 'tokio::sync 四种通道语义迥异。mpsc：多产单消，消息排队逐一消费，有界版自带背压，是任务分发主力。oneshot：一次性单发单收，常作请求-响应回执或取消回执，发送方 drop 会让接收方立刻报错。

broadcast：每条消息复制给所有订阅者，慢消费者会 Lagged 跳段，适合事件广播。watch：只保留最新值，读者永远看到最新状态，适合配置、健康状态这类覆盖式数据。

选型三问：消息能丢吗？要几份拷贝？消费者几个？能丢用 watch/broadcast，不能丢用 mpsc；多份拷贝用 broadcast。', '', '异步', '', 217 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tokio 四种通道选型对比');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'MissedTickBehavior 三种策略', '错过 tick 的三种补偿策略', 'interval 按周期发 tick，处理耗时超过周期就会错过节拍，MissedTickBehavior 决定补偿方式。Burst 是默认：欠下的 tick 立刻连发补齐，适合一次不能少的计数，但恢复瞬间有突发压力。

Delay 顺延节奏：下次触发从当前重新计时，保证间隔不小于周期，适合每完成一轮歇固定时间的轮询。Skip 跳过错过的拍子，对齐下一整周期，适合采样、心跳。

注意 interval 首次 tick 立即触发，不等一个周期，写测试常被绊倒。处理逻辑还应包 timeout，避免单轮卡死全部积压。', 'use tokio::time::{interval, Duration, MissedTickBehavior};

#[tokio::main]
async fn main() {
    let mut tick = interval(Duration::from_millis(50));
    tick.set_missed_tick_behavior(MissedTickBehavior::Delay);
    // Delay：错过就顺延，保证间隔不小于周期
    // Burst（默认）：补发欠下的 tick，可能瞬间连发
    // Skip：跳过错过的，对齐下一个整点

    for i in 0..5 {
        tick.tick().await;
        println!("第 {i} 次 tick");
        tokio::time::sleep(Duration::from_millis(120)).await; // 故意超过周期
    }
}', '异步', '', 218 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'MissedTickBehavior 三种策略');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'FuturesUnordered 动态并发集', '边完成边收割的动态 future 集', 'FuturesUnordered 是可增量添加 future 的集合，next().await 返回最先完成的结果。与 join_all 的关键区别：join_all 一次性给定、按原顺序等全部；它边跑边 push、按完成序收割。

内部基于 waker 注册而非轮询，只有完成的任务才被取出。元素类型须一致，异构 future 先 BoxFuture 擦除。while let Some(x) = set.next().await 到集合空自然结束。

经典模式是滑动窗口限并发：先塞 N 个，每收割一个补一个，窗口恒定，正好补上 buffer_unordered 不能动态追加的缺口。', 'use futures::stream::{FuturesUnordered, StreamExt};
use tokio::time::{sleep, Duration};

#[tokio::main]
async fn main() {
    let mut futs = FuturesUnordered::new();
    for i in 0..5u64 {
        futs.push(async move {
            sleep(Duration::from_millis(30 * (5 - i))).await;
            i
        });
    }

    // 完成的按先后被取出，不必等最慢的那个先出队
    while let Some(done) = futs.next().await {
        println!("完成: {done}");
    }
}', '异步', '', 219 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'FuturesUnordered 动态并发集');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'try_join! 遇错短路', '任一失败立即返回并取消其余', 'try_join! 并发驱动多个返回 Result 的 future：全部 Ok 得到 Ok((a, b, ...)) 元组；任一 Err 立即返回该 Err，其余未完成的 future 被直接 drop——drop 即取消，不再占资源。

与 join! 对照：join! 无论成败都等所有分支跑完。要短路选 try_join!，要全量结果（如批量收集错误）用 join! 再逐个检查。

要点：各分支错误类型须一致，异构错误用 anyhow 或枚举统一；分支表达式被 move 进宏，出错后捞不回来。tokio 与 futures 都有同名宏，语义一致。', 'use futures::try_join;
use tokio::time::{sleep, Duration};

async fn ok() -> Result<u32, String> {
    sleep(Duration::from_millis(50)).await;
    Ok(1)
}

async fn fail() -> Result<u32, String> {
    sleep(Duration::from_millis(10)).await;
    Err("出错了".to_string())
}

#[tokio::main]
async fn main() {
    let start = std::time::Instant::now();
    let r: Result<(u32, u32), String> = try_join!(ok(), fail());
    println!("结果: {:?}，耗时 {:?}", r, start.elapsed());
    // fail 先出错，立即返回 Err，ok 分支被 drop 取消
}', '异步', '', 220 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'try_join! 遇错短路');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'BoxFuture 类型擦除分发', '装箱擦除匿名 future 类型', '每个 async 块、async fn 的返回都是匿名类型，彼此不同，放不进同一个 Vec，也无法作为统一接口返回。BoxFuture<''a, T> 是官方解法，即 Pin<Box<dyn Future<Output = T> + Send + ''a>> 的别名。

转换只需 Box::pin(fut) 或 fut.boxed()。代价是一次堆分配加动态分发，换来异构任务同队列、插件化接口、递归异步等结构性能力，通常完全值得。

它是对象安全 async trait 的基石；热路径想省装箱可改枚举包裹或泛型静态分发，业务代码用 BoxFuture 就好。', 'use futures::future::{join_all, BoxFuture};

fn make_task(name: &''static str, ms: u64) -> BoxFuture<''static, String> {
    Box::pin(async move {
        tokio::time::sleep(std::time::Duration::from_millis(ms)).await;
        format!("{name} 完成")
    })
}

#[tokio::main]
async fn main() {
    // 不同类型的 async 块无法直接放进同一个 Vec，BoxFuture 做了类型擦除
    let tasks: Vec<BoxFuture<''static, String>> = vec![
        make_task("下载", 60),
        make_task("转码", 30),
        make_task("上传", 10),
    ];
    for r in join_all(tasks).await {
        println!("{r}");
    }
}', '异步', '', 221 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'BoxFuture 类型擦除分发');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'poll_fn 手写 Future', '闭包直接变 Future', 'poll_fn 把 FnMut(&mut Context) -> Poll<T> 闭包直接变成 Future，是理解 poll 模型最好的练手工具，也是把回调式 API 桥接成 async 的轻量手段。

闭包返回 Ready(v) 即完成；返回 Pending 前必须安排唤醒——cx.waker().wake_by_ref() 请求立刻再 poll，或把 waker 注册到外部事件源在就绪时唤醒。忘了唤醒任务就永远挂起，这是手写 Future 最常见的事故。

闭包捕获的环境就是 Future 的状态，等价于手写 struct 实现 Future 的字段；需要复杂状态机再升级为手写实现。', 'use futures::future::poll_fn;
use std::future::Future;
use std::pin::Pin;
use std::task::{Context, Poll};

#[tokio::main]
async fn main() {
    let mut polled = 0;
    let v = poll_fn(|cx: &mut Context<''_>| {
        polled += 1;
        if polled >= 3 {
            Poll::Ready(42)
        } else {
            cx.waker().wake_by_ref(); // 立刻请求再次 poll
            Poll::Pending
        }
    })
    .await;
    println!("被 poll 了 {polled} 次后得到 {v}");

    // 等价的 struct + impl Future 写法
    struct ThreePoll(u8);
    impl Future for ThreePoll {
        type Output = ();
        fn poll(mut self: Pin<&mut Self>, cx: &mut Context<''_>) -> Poll<()> {
            self.0 += 1;
            if self.0 >= 3 {
                Poll::Ready(())
            } else {
                cx.waker().wake_by_ref();
                Poll::Pending
            }
        }
    }
    ThreePoll(0).await;
    println!("手写 Future 也完成了");
}', '异步', '', 222 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'poll_fn 手写 Future');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '手写 Stream 实现', 'poll_next 产出异步序列', 'Stream 是异步版迭代器，核心只有 poll_next：Ready(Some(x)) 产出元素，Ready(None) 宣告结束，Pending 表示暂无数据、已在 waker 上挂号。

实现要点与 Future 一脉相承：返回 Pending 前必须保证将来被唤醒，通常存下 cx.waker() 等数据到达时 wake。始终返回 Ready 的流会饿死同任务其他分支，真实场景要配合 coop 或主动让出。

实现一次，StreamExt 上百个组合子（map、take、collect、buffer_unordered）全部免费获得。协议解码、分页拉取、消息订阅都可建模成 Stream。', 'use futures::stream::{Stream, StreamExt};
use std::pin::Pin;
use std::task::{Context, Poll};

struct Counter {
    next: u32,
    max: u32,
}

impl Stream for Counter {
    type Item = u32;
    fn poll_next(mut self: Pin<&mut Self>, _cx: &mut Context<''_>) -> Poll<Option<u32>> {
        if self.next >= self.max {
            Poll::Ready(None) // 流结束
        } else {
            let v = self.next;
            self.next += 1;
            Poll::Ready(Some(v))
        }
    }
}

#[tokio::main]
async fn main() {
    let s = Counter { next: 1, max: 6 };
    let collected: Vec<u32> = s.collect().await;
    println!("收集到: {:?}", collected);
}', '异步', '', 223 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '手写 Stream 实现');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tokio-util Framed 编解码器', '把字节流切成完整帧', 'TCP 给的是无边界字节流，业务要的是完整消息。Framed 把 AsyncRead+AsyncWrite 包装成 Stream + Sink 的帧流，粘包拆包交给 codec，业务只面对帧。

内置三个 codec：LinesCodec 按行切（文本协议）、LengthDelimitedCodec 长度前缀帧（二进制通用）、BytesCodec 原样透传。自定义协议实现 Decoder 与 Encoder 两个 trait 即可接入。

内部维护读缓冲，自动处理半个头、半个包的分片；写侧 send 自动 flush。配合 split 可把读写两半分给不同任务，是长连接服务的标准骨架。', '// 本地运行: cargo add tokio-util --features codec && cargo add tokio --features full futures
use futures::sink::SinkExt;
use futures::stream::StreamExt;
use tokio::net::TcpStream;
use tokio_util::codec::{Framed, LengthDelimitedCodec};

#[tokio::main]
async fn main() -> std::io::Result<()> {
    let stream = TcpStream::connect("127.0.0.1:9000").await?;
    // LengthDelimitedCodec：4 字节大端长度前缀，自动封帧解帧
    let mut framed = Framed::new(stream, LengthDelimitedCodec::new());

    framed.send("hello".into()).await?;
    while let Some(frame) = framed.next().await {
        let bytes = frame?;
        println!("收到一帧 {} 字节", bytes.len());
    }
    Ok(())
}', '工程', '', 224 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tokio-util Framed 编解码器');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '长度前缀帧协议', '长度头+载荷的通用帧格式', '在字节流上划消息边界，最通用的是长度前缀：固定字节数（常用 4 字节大端 u32）的长度头加该长度的载荷。接收方先读满头部，再按长度读满载荷，一帧即齐，天然支持二进制。

对比按分隔符切分：长度前缀不用转义载荷中的分隔符，也不用逐字节扫描。HTTP/2、gRPC 都属此类思路。

两个防御必须做：长度上限校验——攻击者发个 4GB 的头就能耗光内存，读载荷前先查范围；半包处理——read_exact 正好解决读满 N 字节。LengthDelimitedCodec 就是现成实现。', 'use tokio::io::{AsyncReadExt, AsyncWriteExt};

#[tokio::main]
async fn main() {
    let (mut tx, mut rx) = tokio::io::duplex(1024);

    // 编码：4 字节大端长度 + 载荷
    for msg in ["hello", "rust 帧协议"] {
        let payload = msg.as_bytes();
        tx.write_u32(payload.len() as u32).await.unwrap();
        tx.write_all(payload).await.unwrap();
    }
    drop(tx); // 关闭写端，读端随后收到 EOF

    // 解码：先读定长头部，再按长度读载荷
    loop {
        let len = match rx.read_u32().await {
            Ok(n) => n as usize,
            Err(_) => break,
        };
        let mut buf = vec![0u8; len];
        rx.read_exact(&mut buf).await.unwrap();
        println!("收到帧: {}", String::from_utf8_lossy(&buf));
    }
}', '工程', '', 225 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '长度前缀帧协议');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Bytes 与 BytesMut 零拷贝', '引用计数字节，切片零拷贝', '网络编程的高频成本是字节复制。Bytes 是引用计数共享的不可变字节串：clone 只加计数，slice 只移动指针和长度，都是 O(1)，一份底层内存可安全切给多个消费者。

BytesMut 是可变版：extend_from_slice、put_u32 正常写，split_to(n) 把前 n 字节零拷贝切走（攒够一帧切下来），freeze() 零成本转 Bytes 进入只读分发。

这套类型是 tokio 生态通用货币：Framed、hyper body 都建立在它上面。心智模型：写路径用 BytesMut 攒，读路径切 Bytes 传，全链路避免 to_vec。', 'use bytes::{BufMut, Bytes, BytesMut};

fn main() {
    // Bytes：不可变、可 O(1) 切片共享同一块内存
    let b = Bytes::from_static(b"hello world");
    let sub = b.slice(6..11); // 不复制，仅移动指针+长度
    println!("sub = {:?}, 相对偏移 = {}", sub, sub.as_ptr() as usize - b.as_ptr() as usize);

    let b2 = b.clone(); // 引用计数 +1，仍然零拷贝
    println!("clone 后 len 不变: {}", b2.len());

    // BytesMut：可变缓冲，split 零拷贝切分
    let mut buf = BytesMut::with_capacity(64);
    buf.put_u32(7);
    buf.extend_from_slice(b"abc");
    let head = buf.split_to(4); // 前 4 字节切走
    println!("head={:?} rest={:?}", &head[..], &buf[..]);
}', '性能', '', 226 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'Bytes 与 BytesMut 零拷贝');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Buf 与 BufMut 抽象', '字节游标读写抽象', 'bytes 还定义了两个 trait。Buf 是可读字节游标：remaining 报剩余量，chunk 拿当前连续切片，advance 前移；get_u8/get_u32 按大端读取并自动前移，解析协议头不用手工位移。

Buf 的杀手组合是 chain：把两个缓冲拼成一个逻辑 Buf，跨段读取透明完成，做头部+载荷零拷贝转发很顺手。BufMut 是对偶写接口：put_u32、put_slice，实现自动扩容。

看懂 Buf/BufMut 就看懂了 codec 的签名——Decoder::decode 收 &mut BytesMut 正是通过它们读写。解析协议优先用 get 系列而非手工下标。', '', '性能', '', 227 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'Buf 与 BufMut 抽象');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'crossbeam scope 借用线程', '子线程安全借用栈数据', 'std::thread::spawn 要求 ''static，借用 main 的局部数据只能 Arc 或 move 副本。crossbeam::scope 的作用域保证解决此问题：scope 闭包返回前所有 spawn 线程必已 join，借用不可能悬垂。

API 与 std 相似：scope(|s| s.spawn(|_| ...))，spawn 返回 ScopedJoinHandle 可 join 拿结果；子线程 panic 累积到 scope 返回的 Err，不会被吞。

典型场景：split_at_mut 拆段后多线程原地处理，零分配零拷贝。CPU 密集短时并行用它，IO 型并发交给 async。', 'fn main() {
    let mut data = vec![1, 2, 3, 4, 5, 6, 7, 8];
    let mid = data.len() / 2;
    let (left, right) = data.split_at_mut(mid);

    crossbeam::scope(|s| {
        s.spawn(|_| {
            for x in left.iter_mut() {
                *x *= 10;
            }
        });
        s.spawn(|_| {
            for x in right.iter_mut() {
                *x *= 100;
            }
        });
    })
    .unwrap(); // scope 返回时两个线程均已 join，借用安全

    println!("{:?}", data);
}', '并发', '', 228 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'crossbeam scope 借用线程');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'crossbeam select! 超时分支', '多路等待加超时与默认分支', 'std 的 mpsc 只有 recv_timeout，同时等多个通道只能轮询。crossbeam 的 select! 可同时阻塞在多个通道操作上：recv 与 send 分支可混合，谁就绪走谁，随机选择防饥饿。

两种特殊分支：default => 立即返回，整体变非阻塞探测；default(Duration) => 限时等待，超时走该分支，天然实现等消息但最多等 100ms。

配合 after(duration) 与 tick(duration) 还能把定时器变成通道操作塞进 select!，是线程世界的 tokio::select!。写工作线程的拉取循环（任务+停机+超时巡检）非常顺手。', '', '并发', '', 229 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'crossbeam select! 超时分支');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'parking_lot 锁为何更快', '更小更快的用户态锁', 'std 的 Mutex 封装 OS 原语且带中毒机制，结构偏大、lock 返回 Result。parking_lot 重写整套原语：Mutex 只占 1 个 usize，Guard 小一半；无争用纯用户态原子操作，争用时 futex 停车，更快更省内存。

API 差异：lock() 直接返回 Guard 没有 Result，因为没有中毒概念——panic 展开时锁照常释放，数据可能处于中间态，临界区 panic 安全要业务自己保证。

加分项：const fn 静态初始化、RwLock 公平性配置、Condvar 配 wait_while。std 与 parking_lot 锁互不兼容，别混用。', 'use std::sync::Arc;

fn main() {
    // Mutex 无中毒机制，lock 直接给 Guard
    let m = Arc::new(parking_lot::Mutex::new(0i32));
    let mut handles = Vec::new();
    for _ in 0..4 {
        let m = m.clone();
        handles.push(std::thread::spawn(move || {
            for _ in 0..1000 {
                *m.lock() += 1;
            }
        }));
    }
    for h in handles {
        h.join().unwrap();
    }
    println!("计数 = {}", *m.lock());

    let rw = parking_lot::RwLock::new(vec![1, 2, 3]);
    println!("读锁长度 = {}", rw.read().len());
}', '并发', '', 230 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'parking_lot 锁为何更快');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'DashMap 分片并发 Map', '分片锁实现的并发 Map', 'HashMap 外包一把 RwLock，所有读写抢同一把锁，核数越多越慢。DashMap 按 key 哈希分到几十个 shard，各自独立 RwLock：落在不同分片的操作完全并行，扩展性接近线性。

API 刻意模仿 std：insert/get/remove/entry 都在，guard 类型（Ref/RefMut）代替借用。遍历、len 等全局操作会短暂锁住所有分片，高频调用注意。

两个坑：持某 key 的 guard 再操作同分片另一 key 会死锁，处理完尽早 drop guard；entry 原子性最好，get 后 insert 的两步有竞态。读极多写极少考虑 ArcSwap。', '// 本地运行: cargo add dashmap
use dashmap::DashMap;
use std::sync::Arc;

fn main() {
    let map = Arc::new(DashMap::new());

    // 内部按 key 哈希分片，各分片独立加锁，写操作高度并行
    let mut handles = vec![];
    for t in 0..4u32 {
        let m = map.clone();
        handles.push(std::thread::spawn(move || {
            for i in 0..1000u32 {
                *m.entry(t * 1000 + i).or_insert(0) += 1;
            }
        }));
    }
    for h in handles {
        h.join().unwrap();
    }

    println!("总键数 = {}", map.len());
    println!("42 -> {:?}", map.get(&42).map(|v| *v));
}', '并发', '', 231 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'DashMap 分片并发 Map');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'flume 高性能通道', '线程与异步通吃的高性能通道', 'flume 是 MPMC 通道库：同一通道多生产者多消费者，API 与 std mpsc 几乎一致（bounded/unbounded/try_recv），性能对标甚至超过 crossbeam，MPMC 不需要额外包 Arc。

最独特的卖点是双模消费：开 async feature 后，同一 Receiver 既有阻塞 recv() 又有 recv_async() 返回 Future——一个通道同时服务线程池和 tokio 任务，做同步异步边界的桥接极方便。

适用：替换 std mpsc 获得 MPMC 与更好性能、给异步系统接同步生产端。纯异步系统内通信仍优先 tokio 自家通道。', '', '并发', '', 232 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'flume 高性能通道');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'rayon 全局池与自定义池', '定制 rayon 线程池的两种方式', 'rayon 默认全局池大小等于核数，首次使用并行迭代器时惰性创建。定制用 ThreadPoolBuilder：num_threads 定线程数，thread_name 起名方便 perf 辨认，stack_size 防深递归爆栈，start_handler 做初始化。

build_global() 替换全局池，进程只能成功一次，适合 main 开头调用；build() 建独立池，pool.install 把闭包含其中的并行迭代器送进该池执行，互不干扰，适合隔离不同负载。

线程数并非越多越好：CPU 密集等于核数即可，混入阻塞 IO 的 par_bridge 场景才加线程或隔离到独立池。', 'use rayon::prelude::*;

fn main() {
    // 方式一：替换全局池（整个进程生效，只能设置一次）
    rayon::ThreadPoolBuilder::new()
        .num_threads(4)
        .thread_name(|i| format!("rayon-worker-{i}"))
        .build_global()
        .unwrap();

    let sum: u64 = (0..1_000_000u64).into_par_iter().sum();
    println!("全局池求和: {sum}");

    // 方式二：独立池，不污染全局配置
    let pool = rayon::ThreadPoolBuilder::new().num_threads(2).build().unwrap();
    pool.install(|| {
        let ids: Vec<usize> = (0..8)
            .into_par_iter()
            .map(|_| rayon::current_thread_index().unwrap())
            .collect();
        println!("独立池线程编号: {:?}", ids);
    });
}', '并发', '', 233 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'rayon 全局池与自定义池');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'rayon 并行归约 fold/reduce', '分块 fold 再跨块 reduce', '并行归约把分块局部算+跨块合并模板化：reduce(identity, op) 中 identity 是惰性初始值闭包（每个分块一份，所以传闭包不是值），op 合并两个局部结果。op 必须满足结合律，否则分块顺序不同结果不同。

fold+reduce 组合更强：fold 先在每个分块内串行累积（局部 Vec、局部 HashMap），reduce 再合并分块产物，显著减少中间分配与合并次数。

现成 sum/product/min/max 是特化归约。注意与串行 fold 的差异：并行时每个工作线程都拿一份初始值，初始值在 rayon 里是工厂函数。', '', '性能', '', 234 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'rayon 并行归约 fold/reduce');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'rayon scope 借用并行', '作用域内借用式并行', 'rayon::scope 与 crossbeam::scope 同源：闭包里的 s.spawn 可借用栈上数据（含 &mut），scope 返回前保证全部子任务完成，借用安全由 API 结构保证。

区别在于执行机制：rayon 的任务进工作窃取调度器，空闲线程互相偷活，负载不均自动均衡；crossbeam 是一任务一线程。大量小任务选 rayon，少量重任务两者皆可。

典型用法：数据切成任意形状的块，每块 spawn 一个借用任务原地修改，配合 split_at_mut 或 chunks_mut 零拷贝分片。需要返回值用外层 &mut 收集，或改用 par_iter 更声明式。', 'fn main() {
    let mut v = vec![0u64; 4];
    let base = 100u64; // 被所有子任务借用

    rayon::scope(|s| {
        for (i, slot) in v.iter_mut().enumerate() {
            s.spawn(move |_| {
                *slot = base + i as u64 * i as u64;
            });
        }
    }); // 返回前保证全部完成

    println!("{:?}", v);
}', '并发', '', 235 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'rayon scope 借用并行');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'criterion 统计化基准', '带统计检验的基准框架', 'cargo 自带 bench 只报平均数，噪声一大结论就错。criterion 做统计化基准：预热后多次采样，估计耗时分布，与基线做显著性检验，告诉你改动是真快了 3% 还是噪声。

用法：dev-dependencies 加 criterion，Cargo.toml 注册 [[bench]] harness = false，bench 文件里 criterion_group! + criterion_main!；bench_with_input 可参数化多组输入。

报告输出 HTML 分布图与历史对比。测量纪律：固定 CPU 频率、关睿频；被测值用 black_box 包裹防常量折叠。', '// 本地运行: cargo add criterion --dev --features html_reports
// 并在 Cargo.toml 加: [[bench]] name = "my_bench" harness = false
use criterion::{black_box, criterion_group, criterion_main, Criterion};

fn fib(n: u64) -> u64 {
    match n {
        0 | 1 => n,
        _ => fib(n - 1) + fib(n - 2),
    }
}

fn bench_fib(c: &mut Criterion) {
    c.bench_function("fib 20", |b| b.iter(|| fib(black_box(20))));
}

criterion_group!(benches, bench_fib);
criterion_main!(benches);
// cargo bench 后打开 target/criterion/report/index.html 看分布与对比', '工程', '', 236 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'criterion 统计化基准');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '减少堆分配的实用手法', '高频路径少分配的实践清单', '分配器调用是隐形税，热循环里积少成多。手段按优先级：能复用就复用——循环外建缓冲，每轮 clear() 再用；能预分配就 with_capacity 一次到位；小数据用栈数组或 SmallVec 替代 Vec。

接口层也有学问：参数用 &str/&[u8] 而非 String/Vec，返回用 Cow 让多数不用改的路径零分配，迭代器链替代中途 collect，write! 写进复用缓冲替代 format!。

别凭感觉：dhat、heaptrack 先测出分配热点，改完用 criterion 验证。火力集中在每请求、每元素都跑的路径，错误路径不用管。', '', '性能', '', 237 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '减少堆分配的实用手法');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'SmallVec 栈上内联存储', '小数据放栈上的 Vec 替代', 'SmallVec<[T; N]> 声明内联容量 N 的向量：元素不超过 N 个时直接存在结构体里（栈上），零堆分配；超过 N 自动 spill 成普通堆 Vec，API 与 Vec 完全兼容。

适用画像是通常很短、偶尔变长的数据：URL 路径段、查询参数、小批量结果。多数请求不触发堆分配，尾延迟明显下降。spilled() 可观测是否已转移堆上。

代价：结构体本身体积变大 N 个元素，移动成本随之上升；spill 阈值编译期固定。与 arrayvec 的区别是后者定长不 spill。', '// 本地运行: cargo add smallvec
use smallvec::{smallvec, SmallVec};

fn main() {
    // 容量 8 以内直接放栈上，零堆分配
    let mut v: SmallVec<[u32; 8]> = smallvec![1, 2, 3];
    println!("栈上存储: spilled = {}", v.spilled());
    v.extend(4..=8);
    println!("8 个元素仍在栈上: spilled = {}", v.spilled());

    v.push(9); // 超过 8 自动 spill 到堆
    println!("第 9 个元素触发堆分配: spilled = {}", v.spilled());
    println!("len = {}, 内容 = {:?}", v.len(), v);
}', '性能', '', 238 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'SmallVec 栈上内联存储');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '容量规划减少 realloc', '一次到位避免倍增搬迁', 'Vec 增长靠倍增扩容：容量 4、8、16、32，每次扩容可能整体搬迁并复制全部元素。均摊复杂度虽 O(1)，但搬迁的 memcpy 与分配调用在热路径上完全可省。

已知规模就显式预分配：Vec/String/HashMap 都有 with_capacity(n)；流式场景用 reserve(additional) 在循环外按批补足。

两个免费午餐：collect 对 ExactSizeIterator（range、切片 iter）自动按精确大小预分配，extend 同理。反模式是 push_str 拼大字符串、逐条 insert 建大 HashMap——先算规模再动手。', '', '性能', '', 239 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '容量规划减少 realloc');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'mimalloc 替换全局分配器', '一行替换全局内存分配器', 'Rust 默认用系统分配器，多线程小对象高频分配下锁竞争明显。mimalloc 与 jemalloc 用线程本地缓存加分代小对象管理，常见 5%~20% 提升，改一行代码即可。

做法：加 mimalloc 依赖，然后 #[global_allocator] static GLOBAL: MiMalloc = MiMalloc;，之后进程内所有 Vec、String、Box 都走新分配器，业务零改动。

注意：mimalloc crate 含 C 源码，交叉编译工具链要齐；jemalloc 在 Linux 服务器久经考验且带调优参数；替换后用真实负载压测，巨大对象为主的负载收益有限。', '// 本地运行: cargo add mimalloc
use mimalloc::MiMalloc;

#[global_allocator]
static GLOBAL: MiMalloc = MiMalloc;

fn main() {
    // 之后所有分配都走 mimalloc，业务代码无需改动
    let mut v = Vec::new();
    for i in 0..100_000 {
        v.push(format!("item-{i}"));
    }
    println!("分配了 {} 个字符串，全局分配器已替换", v.len());
}', '性能', '', 240 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'mimalloc 替换全局分配器');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '零拷贝技术全景', '从应用到内核的零拷贝手段', '零拷贝分三层。应用内：避免不必要复制——切片借用代替 to_vec、Bytes 引用计数共享、Cow 延迟复制，这是 Rust 里收益最直接的一层。

内核层：传统读写路径数据在内核与用户缓冲间往返复制并伴随上下文切换，sendfile/splice 让数据在内核内直达 socket，io_uring 注册缓冲进一步省映射。文件服务器、代理的吞吐差距主要来自这层。

IO 层：DMA 与 Scatter-Gather 让网卡直接收集分散内存发送。建议：先用借用与 Bytes 消灭应用层拷贝，文件转发用 sendfile 封装，别急着上 mmap——页错误与 SIGBUS 处理有坑。', '', '性能', '', 241 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '零拷贝技术全景');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'fat LTO 与 thin LTO', '链接时优化的两种激进程度', '默认编译以 codegen unit 为单位并行优化，跨单元、跨 crate 的内联被切断。lto = "fat" 把所有 crate 合并做一次全程序优化，内联最彻底，代价是链接单线程、内存暴涨、编译时间可能翻倍。

lto = "thin" 是折中：保留分块并行但做跨块轻量优化，收益接近 fat 而耗时远低。配合 codegen-units = 1（crate 内不分块）效果再加码。

实测预期运行时 3%~10% 提升。建议 profile.release 固定开 thin，发布产物评估 fat；注意 LTO 拉长 CI 时间。', '# 本地运行: 写入 Cargo.toml 后 cargo build --release
[profile.release]
lto = "thin"       # fat = 全程序优化；thin = 分块并行，性价比高
codegen-units = 1  # 单代码单元，最大化 crate 内联
opt-level = 3

# 经验值：thin + codegen-units=1 是编译时间与运行性能的甜点
# fat 留给最终发布产物，CI 日常构建不必开', '性能', '', 242 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'fat LTO 与 thin LTO');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'std::process 捕获子进程输出', 'output 一次拿全子进程输出', 'Command 是同步子进程入口：new 指定程序，arg/args 传参，三种收割——status() 只等退出码；output() 把 stdout/stderr 全量收进 Output；spawn() 返回 Child 自行控制。

output() 两个前提：输出全进内存，狂吐日志会撑爆；等待期间当前线程阻塞。要流式处理用 spawn 加 Stdio::piped()，从 child.stdout 按行读。

细节：env 控环境变量，current_dir 定工作目录，kill 后仍需 wait 防僵尸。先查 status.success() 再取 stdout，失败时 stderr 是诊断关键。', '', '工程', '', 243 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'std::process 捕获子进程输出');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tokio::process 异步子进程', '不阻塞 executor 的子进程', 'API 与 std 几乎一致，但 wait() 和 output() 返回 Future：等待时任务挂起让出。管道实现 AsyncRead，可用 lines() 边产边消费，大输出不全进内存。

典型姿势：stdout(Stdio::piped()) 后 spawn，child.stdout 包 BufReader 逐行 await，配 select! 盯输出与超时，最后 wait() 拿退出码。

两个坑：默认 kill_on_drop(false)，丢弃 Child 会变孤儿，需要显式开；仍要 await wait 拿状态。CPU 密集后处理送 spawn_blocking。', '', '工程', '', 244 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tokio::process 异步子进程');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tokio::signal 优雅处理信号', '异步等待 Ctrl+C 与 SIGTERM', 'tokio::signal 把信号变成异步原语：ctrl_c() 跨平台等 SIGINT；unix::signal(SignalKind::terminate()) 注册 SIGTERM 等任意信号，返回的 Signal 实现 Stream，recv().await 逐个收。

与 select! 组合就是优雅停机触发器：等 Ctrl+C 或 SIGTERM 任一到达，然后广播停机、等任务收尾。K8s 滚动更新发的就是 SIGTERM，不接等于每次发布都硬杀。

纪律：信号到来只做发通知这类轻动作，真正清理放普通任务；注册了 ctrl_c 后默认终止行为被接管，别忘了设计退出路径。', '// 本地运行: cargo add tokio --features full，cargo run 后按 Ctrl+C 或 kill 观察
use tokio::signal;

#[tokio::main]
async fn main() {
    #[cfg(unix)]
    let mut term = signal::unix::signal(signal::unix::SignalKind::terminate())
        .expect("注册 SIGTERM 失败");

    tokio::select! {
        _ = signal::ctrl_c() => println!("收到 Ctrl+C，开始优雅关闭"),
        #[cfg(unix)]
        _ = term.recv() => println!("收到 SIGTERM，开始优雅关闭"),
    }
    println!("清理资源，保存状态...");
    tokio::time::sleep(std::time::Duration::from_millis(100)).await;
    println!("再见");
}', '工程', '', 245 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tokio::signal 优雅处理信号');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sysinfo 采集系统指标', '跨平台采集 CPU 内存进程', 'sysinfo 用一套 API 跨平台读系统状态：CPU 每核使用率与频率、内存/交换区、磁盘、网络收发，以及全量进程列表（pid、内存、CPU、命令行）。

使用模式是快照加刷新：System::new_all() 建全量快照，之后按需 refresh_cpu()、refresh_memory() 增量更新；CPU 使用率是两次采样差值，采样间隔太短数据无意义，通常一秒以上。

典型场景：agent 探针上报、自适应限流（负载高自动降并发）、CLI 显示资源占用。容器里读到的是宿主机数据，cgroup 限制要另查。', '', '工程', '', 246 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'sysinfo 采集系统指标');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '指数退避重试与抖动', '指数增长加抖动打散重试', '下游故障时固定间隔重试会让所有客户端在同一节拍一起撞墙，恢复瞬间形成同步风暴。指数退避让第 n 次等待 base * 2^n，间隔指数拉开；再加随机抖动把重试时刻打散，削平洪峰。

完整策略四要素：基数（如 50ms）、倍数、上限封顶（防无限增长）、最大次数或总时限。AWS 推荐的 full jitter 是 sleep = random(0, min(cap, base*2^n))。

前提是错误可重试：超时、503 值得重试，参数错误立刻失败。重试要与幂等配套，并统计重试率——重试率飙升本身是故障信号。', 'use tokio::time::{sleep, Duration};

async fn flaky(attempt: u32) -> Result<&''static str, &''static str> {
    if attempt >= 3 {
        Ok("成功")
    } else {
        Err("暂时失败")
    }
}

#[tokio::main]
async fn main() {
    let base = Duration::from_millis(50);
    for attempt in 0..6u32 {
        match flaky(attempt).await {
            Ok(v) => {
                println!("第 {attempt} 次尝试: {v}");
                break;
            }
            Err(e) => {
                let backoff = base * 2u32.pow(attempt); // 指数增长
                let jitter = Duration::from_millis((attempt as u64 * 37) % 30); // 伪随机抖动
                println!("{e}，等待 {:?} 后重试", backoff + jitter);
                sleep(backoff + jitter).await;
            }
        }
    }
}', '工程', '', 247 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '指数退避重试与抖动');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '幂等键与安全重试', '幂等键让重试安全', '网络重试天然存在：超时后你不知道请求到底执行没有。安全重试的前提是幂等——同一请求来 N 次与 1 次效果相同。GET 天然幂等，扣款下单这类写操作要靠幂等键补齐。

标准做法：客户端首次请求生成幂等键（UUID）随 Idempotency-Key 头发送，重试沿用同键；服务端以键去重——见过就直接返回首次结果，没见过才执行并记录。Stripe API 是教科书。

兜底：数据库唯一约束做最后防线，去重检查与写入要原子；幂等记录要有 TTL；键的粒度按业务操作而非 HTTP 请求。', '', '工程', '', 248 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '幂等键与安全重试');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Raft 共识算法速览', '选举+日志复制的一致性协议', 'Raft 解决多副本状态机一致：任意时刻只有一个 leader 接受写，把操作以日志条目复制给 follower，多数派落盘后才提交生效。三个子问题清晰分离：选举、复制、安全性。

选举：节点超时未收到心跳就发起投票，任期递增，多数票当选。复制：leader 追加条目并广播，多数派确认后提交。安全靠两条硬规则：只有含最新已提交条目的节点能当选；leader 只提交当前任期条目，共同防脑裂丢数据。

工程上不用手写：raft-rs、openraft 现成。理解 Raft 才能读懂 etcd、TiKV 的行为：为何少数派分区不可用、选主为何有抖动窗口。', '', '工程', '', 249 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'Raft 共识算法速览');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'fencing token 防过期持锁', '单调令牌防过期持锁写入', '分布式锁的经典死角：A 持锁后长时间 GC 停顿，锁超时，B 拿锁开始写；A 醒来仍以为持锁继续写——两个持锁者并发写入。超时只限制持锁时间，不能保证持锁者守规矩。

fencing token 补上这一刀：锁服务每次授锁发单调递增令牌，A 拿 33、B 拿 34；资源方记录已见最大令牌，令牌更小的写一律拒绝。A 醒来后令牌过期，写入被拒。

要点：令牌必须由锁服务统一发号（Redis INCR、etcd revision）；资源方必须配合校验，fencing 是锁协议与存储的合谋，单边做不了。', '', '工程', '', 250 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'fencing token 防过期持锁');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'rhai 嵌入式脚本', 'Rust 应用的嵌入式脚本引擎', 'rhai 是纯 Rust 的嵌入式脚本引擎，语法取 JS 与 Rust 之长，无 GC 依赖。宿主用 register_fn 暴露 Rust 函数、register_type_with_name 暴露结构体方法，脚本可直接操作宿主对象。

典型用途：业务规则外置（风控、计价公式改脚本不发版）、用户自定义扩展、游戏逻辑热更。脚本编译成 AST 后可缓存复用。

安全模型是强项：可限最大操作数、调用深度、字符串/数组大小，脚本死循环会被操作数上限掐断。与 Lua 对比：rhai 无 C 依赖、类型互通顺滑；要复用 Lua 生态再选 mlua。', '', '工程', '', 251 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'rhai 嵌入式脚本');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'libloading 运行时插件', 'dlopen 式运行时加载动态库', 'libloading 封装 dlopen 与 LoadLibrary：Library::new 加载动态库，get 按符号名取函数指针，实现运行时发现并加载插件。

本质仍是 unsafe 世界：符号真实签名编译器无从校验，声明错了就是 UB；Library 必须先于所有 Symbol 存活，顺序颠倒即悬垂；跨动态库只有 extern "C" ABI 稳定，传 String、Vec、trait 对象是 UB 高发区。

工程实践：接口用 C ABI 定义，首函数做 ABI 版本握手，复杂数据序列化成字节传递；要真正隔离不可信插件应升级到进程隔离或 WASM 沙箱。', '// 本地运行: cargo add libloading
// 插件侧: crate-type = ["cdylib"]，导出 #[no_mangle] pub extern "C" fn plugin_run() -> i32
use libloading::{Library, Symbol};

fn main() -> Result<(), Box<dyn std::error::Error>> {
    unsafe {
        // 库句柄必须比取出的符号活得久，声明顺序不能反
        let lib = Library::new("./libmyplugin.so")?;
        let run: Symbol<unsafe extern "C" fn() -> i32> = lib.get(b"plugin_run")?;
        println!("插件返回: {}", run());
    }
    Ok(())
}', '工程', '', 252 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'libloading 运行时插件');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'WASM 沙箱插件体系', '不可信插件的内存隔离沙箱', '动态库插件与宿主同地址空间，一个越界写就拖垮进程。WASM 沙箱换思路：插件编译成 wasm，由 wasmtime 等运行时执行——线性内存硬隔离，宿主不授权就碰不到系统能力，崩溃只返回 Trap 错误。

能力安全是精髓：默认无文件、无网络、无时钟，按 WASI 逐项授予；配燃料或 epoch 中断限指令数，恶意死循环也能强杀。多语言插件统一以 wasm 交付。

代价：宿主与插件间传数据要序列化过边界，热路径有损；调试不如 native。Envoy 扩展、Shopify Functions 都验证过这条路。', '', '工程', '', 253 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'WASM 沙箱插件体系');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '任务取消的三种姿势', 'drop、abort、协作信号三选一', 'Rust 异步取消的本质是 drop future：timeout 到点、select! 其他分支胜出时，输掉的分支就地析构，析构点就是取消点。注意：future 局部状态随之销毁，没机会做异步清理。

JoinHandle::abort 强制取消已派生任务，任务在下一个 await 点终止，JoinError::is_cancelled 为真。不等待配合，适合失控任务紧急制动。

协作式最可控：CancellationToken、watch 或 oneshot 让任务在 select! 里监听，收到后自己 flush、落盘再退出。生产主流是协作式为主、abort 加超时兜底。', 'use tokio::time::{sleep, timeout, Duration};

#[tokio::main]
async fn main() {
    // 1. timeout 包裹：到时 future 被 drop，即取消
    let r = timeout(Duration::from_millis(50), sleep(Duration::from_secs(10))).await;
    println!("timeout 超时: {}", r.is_err());

    // 2. JoinHandle::abort：强制取消已派生的任务
    let h = tokio::spawn(async {
        sleep(Duration::from_secs(10)).await;
    });
    h.abort();
    println!("被强制取消: {}", h.await.unwrap_err().is_cancelled());

    // 3. 协作式：收到信号后自己收尾退出
    let (tx, mut rx) = tokio::sync::oneshot::channel::<()>();
    let worker = tokio::spawn(async move {
        tokio::select! {
            _ = &mut rx => println!("worker 收到取消信号，清理后退出"),
            _ = sleep(Duration::from_secs(10)) => println!("不会走到这"),
        }
    });
    tx.send(()).unwrap();
    worker.await.unwrap();
}', '异步', '', 254 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '任务取消的三种姿势');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '有界队列与负载卸载', '满载即拒，别让队列无限长', '无界队列把过载变成内存问题：下游变慢，队列无限膨胀，延迟雪崩直至 OOM。有界 channel 让背压显性化，而满了怎么办有两种相反答案。

send().await 是反压：生产者挂起等空位，压力沿链路上传，适合内部流水线。try_send 失败即拒是负载卸载：网关对超额请求立刻返回 429 或降级，宁可快速失败也不排队等死，保护尾延迟。

设计准则：队列长度就是延迟预算（长度乘单条处理时间等于最坏排队延迟），按 P99 预算反推容量；卸载比例要暴露成指标，静默丢弃是事故温床。', 'use tokio::sync::mpsc;
use tokio::time::{sleep, Duration};

#[tokio::main]
async fn main() {
    let (tx, mut rx) = mpsc::channel::<u32>(2); // 容量只有 2

    // 策略一：try_send 满载即拒（负载卸载）
    let rejected = (0..6).filter(|&i| tx.try_send(i).is_err()).count();
    println!("发送 6 条，被拒 {rejected} 条");

    // 策略二：send().await 挂起生产者（反压）
    let producer = tokio::spawn(async move {
        for i in 10..14 {
            tx.send(i).await.unwrap(); // 队列满时在此等待空位
        }
    });

    while let Some(v) = rx.recv().await {
        println!("消费 {v}");
        sleep(Duration::from_millis(10)).await;
        if v == 13 {
            break;
        }
    }
    producer.await.unwrap();
}', '工程', '', 255 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '有界队列与负载卸载');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '异步 trait 对象安全方案', 'AFIT 与装箱的两条路线', 'Rust 1.75 起 trait 原生支持 async fn（AFIT），静态分发零开销。但 async fn 返回编译器生成的匿名 Future，类型随实现而变，含 async fn 的 trait 不满足对象安全，不能直接 dyn 做插件化集合。

出路两条：方法改签名返回 BoxFuture<''_, T>，手写 Box::pin 或用 async-trait 宏，代价是每次调用一次装箱加动态分发；或放弃 dyn 改泛型静态分发、枚举手工分发。

现代实践：crate 内部优先 AFIT+泛型；需要运行时插拔（插件、异构后端）才用 BoxFuture/async-trait。', 'use futures::future::{join_all, BoxFuture};

trait Store {
    // 对象安全写法：返回装箱的 Future
    fn load(&self, key: &''static str) -> BoxFuture<''_, String>;
}

struct Mem;
struct Disk;

impl Store for Mem {
    fn load(&self, key: &''static str) -> BoxFuture<''_, String> {
        Box::pin(async move { format!("内存命中 {key}") })
    }
}

impl Store for Disk {
    fn load(&self, key: &''static str) -> BoxFuture<''_, String> {
        Box::pin(async move {
            tokio::time::sleep(std::time::Duration::from_millis(10)).await;
            format!("磁盘读取 {key}")
        })
    }
}

#[tokio::main]
async fn main() {
    let stores: Vec<Box<dyn Store>> = vec![Box::new(Mem), Box::new(Disk)];
    let futs: Vec<_> = stores.iter().map(|s| s.load("config")).collect();
    for r in join_all(futs).await {
        println!("{r}");
    }
}', '异步', '', 256 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '异步 trait 对象安全方案');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '错误跨 await 传播要点', 'Result 随状态机穿过挂起点', 'async fn 返回 Result 后 ? 照常工作：错误被包进 Future 状态机，await 恢复后原样抛出，写法与同步无异。库层 thiserror 定义错误枚举，应用层 anyhow 聚合。

跨过 spawn 边界多一层：错误要穿过 JoinHandle 的 Result 外壳，即 Result<Result<T, E>, JoinError>，常写 handle.await?? 扁平化。

并发组合子要求错误类型统一：分支异构时先 map_err 成 anyhow::Error。易忘的一条：被取消的任务永远不返回 Err，超时取消与真实失败要在上层区分。', '', '异步', '', 257 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '错误跨 await 传播要点');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tokio::test 异步测试写法', '异步测试与虚拟时间', '#[tokio::test] 为每个测试单独构建运行时并 block_on。默认 current_thread，需要多线程调度加 flavor = "multi_thread"。

与 test-util 的 start_paused = true 组合是杀手特性：时钟冻结，sleep、timeout、interval 全部瞬间推进，等 30 秒超时的用例毫秒级跑完，限流与重试的单测因此可行。

实践：每个测试独立运行时，全局单例跨测试共享要小心；绑端口用端口 0 让系统分配；共享资源用 serial_test 串行化。断言超时行为直接依赖虚拟时钟，别用真实 sleep。', '', '工程', '', 258 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tokio::test 异步测试写法');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'loom 并发模型检查', '穷举线程交错找并发 bug', '无锁 bug 往往只在特定线程交错下现身，压测跑一夜也未必复现。loom 用模型检验：提供替身类型（loom::sync::Arc、atomic、thread），测试用 loom::model 包裹后系统性穷举所有调度交错逐一执行，直到找出违例或确认穷尽。

工程接法：真实类型与 loom 类型用 cfg(loom) 切换，同一份逻辑代码既跑普通测试又跑 loom 测试。

代价是状态空间指数爆炸：loom 测试要把线程数、迭代次数压到最小（2~3 线程、几轮操作），它验证协议正确性不是性能。crossbeam、tokio 的原语都用 loom 回归。', '// 本地运行: cargo add loom --dev；此测试用 cargo test 运行
use loom::sync::atomic::AtomicUsize;
use loom::sync::Arc;
use loom::thread;
use std::sync::atomic::Ordering;

#[test]
fn two_threads_increment() {
    loom::model(|| {
        // loom 穷举所有线程交错来验证不变量
        let a = Arc::new(AtomicUsize::new(0));
        let b = a.clone();
        let t = thread::spawn(move || {
            b.fetch_add(1, Ordering::SeqCst);
        });
        a.fetch_add(1, Ordering::SeqCst);
        t.join().unwrap();
        assert_eq!(a.load(Ordering::SeqCst), 2);
    });
}

fn main() {
    println!("此文件的核心是 #[test]，用 cargo test 运行 loom 模型检验");
}', '并发', '', 259 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'loom 并发模型检查');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '广播通知式优雅停机', 'broadcast 发信号，JoinSet 收尾', '优雅停机是可复用三段式。发信号：broadcast::channel 作停机总线，每个任务持自己的 Receiver，select! 里业务分支与 rx.recv() 并列，信号一到停止拉新活。通知所有在场者正是 broadcast 的语义。

做收尾：任务收到信号后完成在手工作、flush 缓冲、落盘再退出——清理必须写在任务内部，外部 abort 进不来。主任务用 JoinSet::join_next 收齐全部退出。

兜底：收尾包总超时，超时后 abort_all 强杀；触发源接 SIGTERM/Ctrl+C，K8s 的优雅期就是总预算。', 'use tokio::sync::broadcast;
use tokio::task::JoinSet;
use tokio::time::{sleep, Duration};

#[tokio::main]
async fn main() {
    let (shutdown_tx, _) = broadcast::channel::<()>(8);
    let mut set = JoinSet::new();

    for id in 0..3 {
        let mut rx = shutdown_tx.subscribe();
        set.spawn(async move {
            loop {
                tokio::select! {
                    _ = rx.recv() => {
                        println!("worker {id}: 收到停机广播，保存状态后退出");
                        break;
                    }
                    _ = sleep(Duration::from_millis(50)) => {
                        println!("worker {id}: 处理一轮工作");
                    }
                }
            }
        });
    }

    sleep(Duration::from_millis(120)).await; // 模拟运行一段时间
    shutdown_tx.send(()).unwrap();

    while let Some(res) = set.join_next().await {
        res.unwrap(); // 等所有任务收尾
    }
    println!("全部任务已退出，进程安全结束");
}', '异步', '', 260 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '广播通知式优雅停机');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '配置热重载实现思路', '检测、校验、原子替换三步', '热重载骨架三步。检测变更：SIGHUP 信号、notify crate 监听文件、或定时轮询 mtime；K8s 常由 ConfigMap 挂载更新触发文件事件。

校验再替换：新配置解析失败必须保留旧配置并告警，绝不能半配置状态；全部通过后才替换。并发原语两种主流：watch channel 推给订阅任务（推模式，可触发重建连接池等反应），或 ArcSwap 原子换指针（拉模式，下次 load 自然拿到）。

难点在已派生状态：存量连接切不切新配置、旧限流桶计数继不继承，要在配置结构上显式标注哪些字段热更生效。', '', '工程', '', 261 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '配置热重载实现思路');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '连接池通用设计要点', '池参数与健康检查的平衡', '连接池用复用摊薄建连成本，参数围绕四个旋钮：max_size 防打爆下游（起点约核数乘 2 加有效 IO 并发，再压测修正）；min_idle 保热连接抗突发；acquire_timeout 让取不到快速失败；idle/max_lifetime 回收闲置与超龄连接，躲开对端静默断连。

健康检查时机是权衡：取出时检查保证即用但加延迟；归还时检查零取现成本但可能漏掉归还后死掉的连接，多数池偏后者靠 lifetime 兜底。

异步生态里 deadpool 走泛型 Manager 路线，bb8 是老牌；sqlx 自带池无需再包。监控至少要有：池大小、等待队列长度、获取耗时分布。', '', '工程', '', 262 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '连接池通用设计要点');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '非阻塞日志与丢弃策略', '队列化落盘，满了要可见地丢', '同步日志在高峰期是隐形瓶颈：写文件的系统调用与锁竞争让业务线程集体变慢，压测 QPS 天花板常是日志打出来的。解法是队列化：业务线程只把日志事件塞进内存队列，专用后台线程批量落盘。

tracing 生态标准件是 tracing-appender 的 non_blocking：包一层任意 writer 即得非阻塞写入。关键是队列满时的策略——默认丢弃新日志并计数，丢弃数要可观测；可见的丢弃比阻塞或 OOM 健康，但必须监控。

分级处理：debug/info 走非阻塞可丢，审计日志走独立阻塞通道保不丢；退出前 drop WorkerGuard 让后台 flush，否则末尾日志会丢。', '', '工程', '', 263 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '非阻塞日志与丢弃策略');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'CPU 亲和性与绑核', '绑核稳住缓存与延迟', '线程被调度器随意迁移的代价两层：L1/L2 缓存全冷、NUMA 跨节点访问。延迟敏感的服务把线程钉在固定核上（affinity）能显著稳定 P99。

Rust 用 core_affinity crate：core_ids() 枚举可用核，set_for_current 绑定当前线程；tokio 场景在 Builder 的 on_thread_start 钩子里给每个 worker 绑核，IO 与计算线程分组隔离。

配套：网卡中断亲和、与 cgroup cpuset 对齐；容器里先确认 cpuset 可见核列表，绑到容器外的核会静默失败。通用 Web 服务收益有限，网关、存储引擎才是主战场。', '', '性能', '', 264 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'CPU 亲和性与绑核');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'NUMA 非一致内存访问', '内存分节点的非一致访问', '多路服务器上每个 CPU 插座自带内存控制器，内存按节点划分：访问本节点快，跨节点走片间互联延迟高 30% 以上、带宽腰斩。NUMA 是线程在哪、内存在哪的物理现实。

Linux 默认 first-touch：哪个线程先写某页，页就分配在该线程所在节点。于是启动线程在主节点分配大缓冲、worker 却绑在另一节点成为经典隐形杀手——worker 全程远端访问。

排查与对策：numactl --hardware 看拓扑，numastat 看命中；numactl --membind 启动绑定；高性能服务按节点划分 worker 组，每组用自己的内存池，数据面全程节点本地。', '', '性能', '', 265 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'NUMA 非一致内存访问');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '对象池复用减少分配', '借出归还复用昂贵对象', '对象池把创建-销毁循环改成借出-归还：连接、大缓冲、编解码临时结构这类创建昂贵的对象，用完放回池子下次直接用。最小实现就是一个 Mutex<Vec<T>>：pop 借出、push 归还。

工程细节决定成败：归还时必须重置状态（清缓冲、复位游标），否则残留污染下一次；池要有上限防高峰膨胀后不缩；异常路径也要归还——用 RAII Guard 包装借用，drop 自动归还，panic 不泄漏。

竞争维度：全局池高核数下锁竞争显著，可演进为每线程池或无锁栈；tokio 任务跨线程迁移，thread_local 池对异步不适用。创建便宜的对象别上池。', '', '性能', '', 266 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '对象池复用减少分配');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '无锁 MPSC 队列原理', 'CAS 挂链的免锁队列', '多生产者单消费者队列可免锁：节点带 next 指针，生产者用一次 swap 原子地把自己挂到链表尾（拿到旧尾再补链接），并发挂链互不阻塞；消费者独占头指针批量收割。

魔鬼在细节：交换与链接是两步，消费者可能看到尾指针已更新但 next 未接上的中间态，需要自旋等待；写节点内容用 release 发布、读侧 acquire 配对，用错就读到半初始化数据。

内存回收是另一座山：节点何时能安全释放？hazard pointer、epoch 回收是答案，这也是别手写无锁的核心原因。生产用 crossbeam、flume 或 tokio mpsc，已被 loom 检验。', '', '并发', '', 267 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '无锁 MPSC 队列原理');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'RCU 读拷贝更新', '读写分离的无锁快照更新', 'RCU 为读极多、写极少场景做到极致：读者完全无锁读当前快照；写者复制一份数据，在新副本上修改，一次原子指针替换发布；旧版本等所有读者离开后再回收。

读者零开销来自把同步责任转嫁给写者与回收机制：Linux 内核用宽限期检测所有 CPU 经过静默状态后统一释放；用户态用引用计数或 epoch 代替——arc-swap 的 load 返回 Arc 快照，最后一个引用 drop 才释放。

适用：路由表、配置、权限规则、特性开关这类读百万次写一次的数据。写频繁时复制成本不可接受，退回 RwLock 或分片锁。', '', '并发', '', 268 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'RCU 读拷贝更新');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'select! biased 与轮询顺序', '固定分支顺序保取消优先', 'tokio::select! 默认每轮随机选分支起点轮询保证公平，防排前面的分支压制后面的。加 biased; 后严格自上而下：第一个就绪的分支永远胜出。

经典用途是优先级：把停机信号、取消令牌放第一分支，保证它不被繁忙的业务分支饿死——默认随机模式下业务一直就绪时，停机信号平均要等好几轮才被检查。

代价：biased 下靠后分支可能永远轮不到，只有分支间确有优先级才用，且要论证每个分支不会永久饥饿。futures 的 select! 默认要求 fused，两个宏别混淆。', 'use tokio::time::{sleep, Duration};

#[tokio::main]
async fn main() {
    // biased：每轮都从第一个分支开始检查
    for round in 0..3 {
        tokio::select! {
            biased;
            _ = async {} => println!("第 {round} 轮: 分支 A 永远先命中"),
            _ = async {} => println!("第 {round} 轮: 分支 B（biased 下轮不到）"),
        }
    }

    // 实战模式：取消信号置顶，优先于业务
    let (tx, rx) = tokio::sync::oneshot::channel::<()>();
    let h = tokio::spawn(async move {
        let mut rx = rx;
        loop {
            tokio::select! {
                biased;
                _ = &mut rx => {
                    println!("取消信号优先响应");
                    break;
                }
                _ = sleep(Duration::from_millis(10)) => println!("工作中"),
            }
        }
    });
    sleep(Duration::from_millis(25)).await;
    tx.send(()).unwrap();
    h.await.unwrap();
}', '异步', '', 269 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'select! biased 与轮询顺序');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'reserve 预占通道容量', '先占容量后发送消息', 'mpsc 的 send().await 把等容量与发送揉成一步。reserve().await 拆开：先异步等到空位拿到 Permit，Permit 在手期间该容量被独占，之后 permit.send(msg) 立即完成。

拆开的价值：把可能挂起的等待提前到消息构造之前，构造完立刻发出，缩小就绪到发出的延迟；转发器场景先占下游容量再拉上游数据，实现两端原子衔接。

配套：try_reserve 非阻塞探测；Permit drop 释放容量；reserve_many 一次占多个。有界通道的容量语义因此能玩出公平队列、批量转发等花样。', '', '异步', '', 270 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'reserve 预占通道容量');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'FusedFuture 与 select 循环', '完成态标记防重复 poll', '在 loop 里用 futures::select! 反复驱动同一批 future 有陷阱：已完成的 future 再被 poll 是契约违规。FusedFuture 加了 is_terminated()：完成后即熔断，poll 永远安全返回 Pending。

FutureExt::fuse() 一包装即获得该能力。select! 见到已熔断分支直接跳过，全部熔断时触发 complete 分支——是循环退出的干净条件。

注意 tokio::select! 不要求 fused（每轮重建 future 是常态），fused 是 futures 的世界观：长驻循环里 fuse 一次反复复用。', 'use futures::executor::block_on;
use futures::future::{self, FutureExt};
use futures::select;

fn main() {
    block_on(async {
        let mut a = future::ready(1u32).fuse();
        let mut b = future::lazy(|_| 2u32).fuse();

        loop {
            select! {
                v = a => println!("a 完成: {v}"),
                v = b => println!("b 完成: {v}"),
                complete => {
                    println!("所有 fused future 均已终结，退出循环");
                    break;
                }
            }
        }
    });
}', '异步', '', 271 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'FusedFuture 与 select 循环');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tokio::time::pause 虚拟时钟', '冻结时钟跑超时测试', 'test-util feature 提供时间控制：start_paused = true 冻结 tokio 时钟。冻结时当所有任务都在等定时器，运行时自动把时钟快进到最近的定时器——sleep 一小时的测试瞬间跑完。

手动控制用 advance().await 精确推进。注意只有 tokio 的定时器受影响，std 的 Instant 纹丝不动，断言别拿错时钟。

适用：超时、退避重试、interval、TTL——真实时间测要么慢要么 flaky，虚拟时钟下又快又确定。仅 current_thread 运行时能 pause。', '// 本地运行: cargo add tokio --features test-util,macros,rt
use tokio::time::{sleep, Duration, Instant};

#[tokio::main(flavor = "current_thread", start_paused = true)]
async fn main() {
    let start = Instant::now();

    let t = tokio::spawn(sleep(Duration::from_secs(3600)));
    tokio::task::yield_now().await;
    println!("挂起 1 小时 sleep 后虚拟时间: {:?}", start.elapsed());

    t.await.unwrap(); // 所有任务空闲时时钟自动快进，瞬间完成
    println!("1 小时的 sleep 实际耗时: {:?}", start.elapsed());
}', '异步', '', 272 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tokio::time::pause 虚拟时钟');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tokio 调度器工作窃取', '本地队列加随机偷取', 'multi_thread 运行时每个 worker 一个本地队列（默认容量 256）加全局注入队列。任务优先本地调度，本地空了取全局，再随机挑一个 worker 偷走一半排队任务——负载自动均衡。

两个反直觉细节：LIFO slot 让刚 spawn 的任务可能原地立即执行，缓存友好但造成同批任务不公平；本地队列满时新任务溢出到全局队列，全局竞争激烈是可观测的延迟来源。

实践含义：任务数不等于并行度，单个不 yield 的任务占死一个 worker。CPU 密集任务必须进 spawn_blocking 或 rayon——它们不遵守协作契约。', '', '异步', '', 273 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tokio 调度器工作窃取');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tokio::fs 的阻塞本质', '文件异步是阻塞池伪装', '网络 IO 有 epoll/io_uring 真异步，文件 IO 在多数平台没有通用异步接口。tokio::fs 的每个操作实际都转发到阻塞线程池执行，再用 oneshot 把结果送回，本质是 spawn_blocking 的语法糖。

成本模型因此确定：每次调用都有跨线程调度开销。小文件高频读写逐次 await 反而比 spawn_blocking 批量做更慢；大文件流式读写用它才划算，背压与组合性是真收益。

建议：批量文件操作整体包一个 spawn_blocking；流式拷贝用 tokio::io::copy；日志类高频小写入用专用线程加 channel 自攒批。', '', '异步', '', 274 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tokio::fs 的阻塞本质');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'ArcSwap 原子替换配置', '无锁读快照，整体换配置', 'ArcSwap<T> 内部是可原子替换的 Arc：读侧 load() 拿当前快照，无锁、比 RwLock 读便宜且不被写者阻塞；写侧 store() 整体替换指针，旧值随最后一个引用 drop 释放——用户态 RCU。

最适合读千次写一次的共享状态：运行时配置、路由表、特性开关。与 watch channel 的分野是拉 vs 推：ArcSwap 读者下次 load 自然看到新值，watch 主动通知且能触发重建连接池等反应。

细节：load 返回 Guard 借引用，跨 await 用 load_full 拿 Arc；并发写不互斥，读-改-写用 rcu 方法做 CAS 循环。', '// 本地运行: cargo add arc-swap
use arc_swap::ArcSwap;
use std::sync::Arc;

#[derive(Debug)]
struct Config {
    rate_limit: u32,
}

fn main() {
    let cfg = ArcSwap::from_pointee(Config { rate_limit: 100 });

    // 读侧：无锁，load 只是一次原子读
    let snapshot = cfg.load_full();
    println!("当前限流: {}", snapshot.rate_limit);

    // 写侧：整体替换，读者要么看到旧配置要么看到新配置
    cfg.store(Arc::new(Config { rate_limit: 200 }));
    println!("替换后: {}", cfg.load().rate_limit);

    // 旧快照依然有效（RCU 语义），使用中的线程不受影响
    println!("旧快照仍是: {}", snapshot.rate_limit);
}', '并发', '', 275 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'ArcSwap 原子替换配置');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '火焰图定位热点', '采样栈宽度的热点图', '性能优化第一定律是先测量。火焰图把采样调用栈聚合成图：每个方框是函数，宽度是占用 CPU 的比例，纵向是调用层级——一眼找到吃掉 40% CPU 的函数，而不是凭直觉猜。

Linux 标准链路是 perf record -g 加 FlameGraph 脚本；Rust 侧 cargo flamegraph 一键封装。关键配置：release 加 debug = true 保留符号，否则栈帧全是地址；macOS 用 samply 或 Instruments。

进阶是差分火焰图：优化前后各采一次，着色显示变化，验证改的函数真的不热了。采样频率默认 99Hz 足够，采样有开销，别在线上一高峰长采。', '# 本地运行:
# cargo install flamegraph
# Cargo.toml 里给 release 保留符号:
#   [profile.release]
#   debug = true
#
# 采样并生成 flamegraph.svg:
# cargo flamegraph --bin myapp
#
# 或手工 perf:
# perf record -g ./target/release/myapp
# perf script | stackcollapse-perf.pl | flamegraph.pl > out.svg
#
# macOS 替代: cargo install samply && samply record ./target/release/myapp', '工程', '', 276 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '火焰图定位热点');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'black_box 防优化作弊', '阻止编译器优化掉被测代码', '微基准最大的谎言来自优化器：被测表达式输入是常量、结果没真正使用，编译器会常量折叠甚至整段删除，测出的是编译器删代码的速度。

std::hint::black_box 是官方解法：以编译器屏障身份消费并产出值，向优化器宣称值被神秘使用，阻止常量传播与死代码消除。被测输入和输出都过一遍 black_box，基准才测到真实代码。

它是 hint 不是保证，运行时零成本。criterion 的 black_box 同理。宏基准（跑完整链路）不需要，越微观的基准越需要。', '', '性能', '', 277 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'black_box 防优化作弊');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'coop 预算与协作式调度', '预算耗尽强制让出防饿死', '协作式调度的死穴：永远立即就绪的任务（狂读始终有数据的 channel）会霸占线程，同线程任务全部饿死。tokio 的解法是 coop 预算：每个任务每轮调度有 128 次资源 poll 预算，耗尽后资源操作强制 Pending 并自我唤醒，调度器趁机切换。

IO、定时器、tokio channel 都接入了 coop，纯 tokio 原语搭的系统天然防饿死。但自己写的纯计算循环不受预算约束，必须手动插 yield_now().await 让出。

用 current_thread 运行时最直观看到饿死与恢复；任务延迟高的玄学问题，一半是某个任务长时间不 yield。', 'use tokio::sync::mpsc;
use tokio::time::{sleep, Duration};

#[tokio::main(flavor = "current_thread")] // 单线程下效果最直观
async fn main() {
    let (tx, mut rx) = mpsc::unbounded_channel::<u32>();
    for i in 0..20_000 {
        tx.send(i).unwrap();
    }
    drop(tx);

    let consumer = tokio::spawn(async move {
        let mut n = 0u32;
        while rx.recv().await.is_some() {
            n += 1; // 通道始终就绪；若无 coop 预算会独占线程
        }
        n
    });

    let ticker = tokio::spawn(async {
        for i in 0..3 {
            println!("ticker {i}: 依然被调度（coop 强制消费循环让出）");
            sleep(Duration::from_millis(5)).await;
        }
    });

    println!("共消费 {}", consumer.await.unwrap());
    ticker.await.unwrap();
}', '异步', '', 278 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'coop 预算与协作式调度');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'async Drop 难题与对策', '析构不能 await 的现实对策', 'Drop::drop 是同步函数，里面不能 .await——而异步资源清理恰恰需要异步：关 TLS 连接要发 close_notify、flush 缓冲要等 IO。这是异步 Rust 的结构性难题。

主流对策是显式关闭：提供 async fn close(self) 消费所有权，文档声明不调用则尽力而为。Drop 里仍能做的：spawn 清理任务（运行时须在，否则静默失败）或只做同步标记。

设计 API 时把必须 await 的清理挪到 close，Drop 降级为兜底告警。依赖取消时 drop 自动清理的代码，逐个确认清理逻辑容忍同步降级。', '', '异步', '', 279 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'async Drop 难题与对策');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '旋转数组', '将数组向右循环移动 k 个位置', '题意：把长度为 n 的数组向右循环移动 k 位，要求原地完成。例如 [1,2,3,4,5,6,7] 右移 3 位得到 [5,6,7,1,2,3,4]。

核心思路是三次翻转：先整体翻转，再分别翻转前 k 个和后 n-k 个元素。k 可能大于 n，先取模。时间复杂度 O(n)，空间复杂度 O(1)，是面试中最常考的数组原地操作技巧。', 'fn rotate(nums: &mut Vec<i32>, k: i32) {
    let n = nums.len();
    if n == 0 {
        return;
    }
    let k = (k as usize) % n;
    nums.reverse();
    nums[..k].reverse();
    nums[k..].reverse();
}

fn main() {
    let mut a = vec![1, 2, 3, 4, 5, 6, 7];
    rotate(&mut a, 3);
    println!("{:?}", a); // 期望 [5, 6, 7, 1, 2, 3, 4]

    let mut b = vec![-1, -100, 3, 99];
    rotate(&mut b, 2);
    println!("{:?}", b); // 期望 [3, 99, -1, -100]

    let mut c = vec![1, 2];
    rotate(&mut c, 5);
    println!("{:?}", c); // 期望 [2, 1]
}', '数组', '中等', 13 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '旋转数组');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '合并区间', '合并所有重叠的区间', '题意：给一组可能重叠的区间，合并所有重叠部分后返回。如 [[1,3],[2,6],[8,10]] 合并为 [[1,6],[8,10]]。

先按区间左端点排序，然后顺序扫描：若当前区间左端点不大于结果中最后一个区间的右端点，说明重叠，更新右端点为两者较大值；否则直接追加。排序 O(n log n)，扫描 O(n)，总复杂度 O(n log n)。', 'fn merge(mut intervals: Vec<Vec<i32>>) -> Vec<Vec<i32>> {
    intervals.sort_by_key(|x| x[0]);
    let mut out: Vec<Vec<i32>> = vec![];
    for iv in intervals {
        if let Some(last) = out.last_mut() {
            if iv[0] <= last[1] {
                last[1] = last[1].max(iv[1]);
                continue;
            }
        }
        out.push(iv);
    }
    out
}

fn main() {
    println!("{:?}", merge(vec![vec![1, 3], vec![2, 6], vec![8, 10], vec![15, 18]])); // 期望 [[1, 6], [8, 10], [15, 18]]
    println!("{:?}", merge(vec![vec![1, 4], vec![4, 5]])); // 期望 [[1, 5]]
    println!("{:?}", merge(vec![vec![1, 4], vec![0, 2]])); // 期望 [[0, 4]]
}', '数组', '中等', 14 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '合并区间');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '插入区间', '向有序无重叠区间列表插入新区间并合并', '题意：区间列表本身按左端点有序且互不重叠，插入一个新区间后仍保持有序不重叠。

利用已有序性一次遍历即可：先追加所有完全在新区间左侧（右端点小于新左端点）的区间；再用双指针式合并吃掉所有相交区间，左右端点分别取最小、最大；最后追加剩余区间。时间 O(n)，无需重新排序。', 'fn insert(intervals: Vec<Vec<i32>>, new_interval: Vec<i32>) -> Vec<Vec<i32>> {
    let mut out = vec![];
    let (mut s, mut e) = (new_interval[0], new_interval[1]);
    let mut i = 0;
    while i < intervals.len() && intervals[i][1] < s {
        out.push(intervals[i].clone());
        i += 1;
    }
    while i < intervals.len() && intervals[i][0] <= e {
        s = s.min(intervals[i][0]);
        e = e.max(intervals[i][1]);
        i += 1;
    }
    out.push(vec![s, e]);
    while i < intervals.len() {
        out.push(intervals[i].clone());
        i += 1;
    }
    out
}

fn main() {
    println!("{:?}", insert(vec![vec![1, 3], vec![6, 9]], vec![2, 5])); // 期望 [[1, 5], [6, 9]]
    println!("{:?}", insert(vec![vec![1, 2], vec![3, 5], vec![6, 7], vec![8, 10], vec![12, 16]], vec![4, 8])); // 期望 [[1, 2], [3, 10], [12, 16]]
    println!("{:?}", insert(vec![], vec![5, 7])); // 期望 [[5, 7]]
}', '数组', '中等', 15 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '插入区间');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '除自身以外数组的乘积', '返回每个元素除自身外所有数的乘积', '题意：返回数组 answer，其中 answer[i] 等于 nums 中除 nums[i] 外所有元素的乘积，要求 O(n) 且不能使用除法。

用左右两遍扫描：第一遍从左到右，out[i] 记录 i 左侧所有数的乘积；第二遍从右到左，用变量 right 累乘右侧乘积并乘进 out[i]。时间 O(n)，额外空间 O(1)（输出数组不计）。', 'fn product_except_self(nums: Vec<i32>) -> Vec<i32> {
    let n = nums.len();
    let mut out = vec![1i32; n];
    let mut left = 1;
    for i in 0..n {
        out[i] = left;
        left *= nums[i];
    }
    let mut right = 1;
    for i in (0..n).rev() {
        out[i] *= right;
        right *= nums[i];
    }
    out
}

fn main() {
    println!("{:?}", product_except_self(vec![1, 2, 3, 4])); // 期望 [24, 12, 6, 4]
    println!("{:?}", product_except_self(vec![-1, 1, 0, -3, 3])); // 期望 [0, 0, 9, 0, 0]
    println!("{:?}", product_except_self(vec![2, 3])); // 期望 [3, 2]
}', '数组', '中等', 16 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '除自身以外数组的乘积');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '螺旋矩阵', '按顺时针螺旋顺序输出矩阵所有元素', '题意：按顺时针螺旋顺序返回 m×n 矩阵的所有元素，从左上角开始。

维护上下左右四个边界，按右、下、左、上的顺序逐层剥离。每走完一条边收缩对应边界，注意只有在 top<bottom、left<right 时才走反向的两条边，避免单行或单列时元素被重复访问。时间 O(mn)，空间 O(1)。', 'fn spiral_order(m: Vec<Vec<i32>>) -> Vec<i32> {
    let (mut top, mut bottom) = (0i32, m.len() as i32 - 1);
    let (mut left, mut right) = (0i32, m[0].len() as i32 - 1);
    let mut out = vec![];
    while top <= bottom && left <= right {
        for j in left..=right {
            out.push(m[top as usize][j as usize]);
        }
        for i in (top + 1)..=bottom {
            out.push(m[i as usize][right as usize]);
        }
        if top < bottom {
            for j in (left..right).rev() {
                out.push(m[bottom as usize][j as usize]);
            }
        }
        if left < right {
            for i in (top + 1..bottom).rev() {
                out.push(m[i as usize][left as usize]);
            }
        }
        top += 1;
        bottom -= 1;
        left += 1;
        right -= 1;
    }
    out
}

fn main() {
    println!("{:?}", spiral_order(vec![vec![1, 2, 3], vec![4, 5, 6], vec![7, 8, 9]])); // 期望 [1, 2, 3, 6, 9, 8, 7, 4, 5]
    println!("{:?}", spiral_order(vec![vec![1, 2, 3, 4], vec![5, 6, 7, 8], vec![9, 10, 11, 12]])); // 期望 [1, 2, 3, 4, 8, 12, 11, 10, 9, 5, 6, 7]
    println!("{:?}", spiral_order(vec![vec![1, 2], vec![3, 4]])); // 期望 [1, 2, 4, 3]
}', '数组', '中等', 17 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '螺旋矩阵');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '矩阵置零', '元素为 0 则将其所在行列全部置 0', '题意：矩阵中某个元素为 0，就把它所在的整行整列都置 0，要求原地操作。

用第一行和第一列当作标记位：扫描时遇到 0 就在 m[0][j] 和 m[i][0] 打标记；首行、首列本身是否含 0 用两个布尔变量单独记录，避免标记被误用。第二遍根据标记置零，最后按布尔变量处理首行首列。时间 O(mn)，空间 O(1)。', 'fn set_zeroes(m: &mut Vec<Vec<i32>>) {
    let (rows, cols) = (m.len(), m[0].len());
    let (mut row0, mut col0) = (false, false);
    for i in 0..rows {
        for j in 0..cols {
            if m[i][j] == 0 {
                if i == 0 {
                    row0 = true;
                }
                if j == 0 {
                    col0 = true;
                }
                m[0][j] = 0;
                m[i][0] = 0;
            }
        }
    }
    for i in 1..rows {
        for j in 1..cols {
            if m[0][j] == 0 || m[i][0] == 0 {
                m[i][j] = 0;
            }
        }
    }
    if row0 {
        for j in 0..cols {
            m[0][j] = 0;
        }
    }
    if col0 {
        for i in 0..rows {
            m[i][0] = 0;
        }
    }
}

fn main() {
    let mut a = vec![vec![1, 1, 1], vec![1, 0, 1], vec![1, 1, 1]];
    set_zeroes(&mut a);
    println!("{:?}", a); // 期望 [[1, 0, 1], [0, 0, 0], [1, 0, 1]]

    let mut b = vec![vec![0, 1, 2, 0], vec![3, 4, 5, 2], vec![1, 3, 1, 5]];
    set_zeroes(&mut b);
    println!("{:?}", b); // 期望 [[0, 0, 0, 0], [0, 4, 5, 0], [0, 3, 1, 0]]
}', '数组', '中等', 18 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '矩阵置零');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '寻找重复数', '在 n+1 个 1..n 的数中找唯一重复数', '题意：n+1 个整数都在 1..n 范围内，只有一个数重复出现（可能重复多次），找出它，要求 O(1) 空间且不修改数组。

把数组看成链表：下标 i 指向 nums[i]，重复数意味着链表中存在环，环入口就是重复数。用 Floyd 快慢指针：先让快慢指针在环内相遇，再让一个指针从头、另一个从相遇点同速前进，再次相遇处即环入口。时间 O(n)，空间 O(1)。', 'fn find_duplicate(nums: Vec<i32>) -> i32 {
    let (mut slow, mut fast) = (0usize, 0usize);
    loop {
        slow = nums[slow] as usize;
        fast = nums[nums[fast] as usize] as usize;
        if slow == fast {
            break;
        }
    }
    let mut p = 0usize;
    while p != slow {
        p = nums[p] as usize;
        slow = nums[slow] as usize;
    }
    p as i32
}

fn main() {
    println!("{}", find_duplicate(vec![1, 3, 4, 2, 2])); // 期望 2
    println!("{}", find_duplicate(vec![3, 1, 3, 4, 2])); // 期望 3
    println!("{}", find_duplicate(vec![1, 1])); // 期望 1
}', '数组', '中等', 19 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '寻找重复数');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '最长连续序列', '找数组中最长连续整数序列的长度', '题意：找出数组中最长的连续整数序列长度，如 [100,4,200,1,3,2] 答案是 4（序列 1,2,3,4），要求 O(n)。

把所有数放进 HashSet，然后只从序列起点（即 x-1 不在集合中的 x）开始向后扩展计数。这样每个元素最多被访问两次，避免从中间元素重复扫描。时间 O(n)，空间 O(n)。', 'use std::collections::HashSet;

fn longest_consecutive(nums: Vec<i32>) -> i32 {
    let set: HashSet<i32> = nums.into_iter().collect();
    let mut best = 0;
    for &x in &set {
        if !set.contains(&(x - 1)) {
            let mut cur = x;
            while set.contains(&(cur + 1)) {
                cur += 1;
            }
            best = best.max(cur - x + 1);
        }
    }
    best
}

fn main() {
    println!("{}", longest_consecutive(vec![100, 4, 200, 1, 3, 2])); // 期望 4
    println!("{}", longest_consecutive(vec![0, 3, 7, 2, 5, 8, 4, 6, 0, 1])); // 期望 9
    println!("{}", longest_consecutive(vec![])); // 期望 0
}', '数组', '中等', 20 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '最长连续序列');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '二维矩阵搜索', '在行列均有序的矩阵中高效查找目标', '题意：矩阵每行从左到右递增，每列从上到下递增，判断 target 是否存在。

从右上角开始搜索：当前值等于 target 直接返回 true；大于 target 说明这一列剩下的都太大，左移一列；小于 target 说明这一行剩下的都太小，下移一行。每步排除一整行或一整列，时间 O(m+n)，空间 O(1)。', 'fn search_matrix(m: Vec<Vec<i32>>, target: i32) -> bool {
    let (mut i, mut j) = (0i32, m[0].len() as i32 - 1);
    while i < m.len() as i32 && j >= 0 {
        let v = m[i as usize][j as usize];
        if v == target {
            return true;
        } else if v > target {
            j -= 1;
        } else {
            i += 1;
        }
    }
    false
}

fn main() {
    let m = vec![
        vec![1, 4, 7, 11, 15],
        vec![2, 5, 8, 12, 19],
        vec![3, 6, 9, 16, 22],
        vec![10, 13, 14, 17, 24],
        vec![18, 21, 23, 26, 30],
    ];
    println!("{}", search_matrix(m.clone(), 5)); // 期望 true
    println!("{}", search_matrix(m, 20)); // 期望 false
    println!("{}", search_matrix(vec![vec![1, 2]], 3)); // 期望 false
}', '二分', '中等', 21 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '二维矩阵搜索');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '合并两个有序数组', '把 nums2 合并进 nums1 并保持有序', '题意：nums1 尾部留有足够空位（长度为 m+n），把有序的 nums2 合并进 nums1，整体仍有序，要求原地。

从后往前填：双指针分别指向两数组有效部分的末尾，谁大谁放到 nums1 的最后空位。倒序填充可以避免覆盖 nums1 中尚未处理的元素。时间 O(m+n)，空间 O(1)。', 'fn merge(nums1: &mut Vec<i32>, m: usize, nums2: Vec<i32>, n: usize) {
    let (mut i, mut j, mut k) = (m as i32 - 1, n as i32 - 1, m as i32 + n as i32 - 1);
    while j >= 0 {
        if i >= 0 && nums1[i as usize] > nums2[j as usize] {
            nums1[k as usize] = nums1[i as usize];
            i -= 1;
        } else {
            nums1[k as usize] = nums2[j as usize];
            j -= 1;
        }
        k -= 1; // i32 减到 -1 也不会溢出
    }
}

fn main() {
    let mut a = vec![1, 2, 3, 0, 0, 0];
    merge(&mut a, 3, vec![2, 5, 6], 3);
    println!("{:?}", a); // 期望 [1, 2, 2, 3, 5, 6]

    let mut b = vec![1];
    merge(&mut b, 1, vec![], 0);
    println!("{:?}", b); // 期望 [1]

    let mut c = vec![0];
    merge(&mut c, 0, vec![1], 1);
    println!("{:?}", c); // 期望 [1]
}', '数组', '简单', 22 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '合并两个有序数组');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '移动零', '所有 0 移到末尾且保持相对顺序', '题意：把数组中所有 0 移到末尾，保持非零元素相对顺序，要求原地操作。

快慢指针：slow 指向下一个非零元素应放的位置，fast 扫描全数组，遇到非零就与 slow 位置交换并前进 slow。交换法一趟同时完成覆盖与置零。时间 O(n)，空间 O(1)。', 'fn move_zeroes(nums: &mut Vec<i32>) {
    let mut slow = 0usize;
    for fast in 0..nums.len() {
        if nums[fast] != 0 {
            nums.swap(slow, fast);
            slow += 1;
        }
    }
}

fn main() {
    let mut a = vec![0, 1, 0, 3, 12];
    move_zeroes(&mut a);
    println!("{:?}", a); // 期望 [1, 3, 12, 0, 0]

    let mut b = vec![0];
    move_zeroes(&mut b);
    println!("{:?}", b); // 期望 [0]

    let mut c = vec![4, 2, 4, 0, 0, 3, 0, 5, 1, 0];
    move_zeroes(&mut c);
    println!("{:?}", c); // 期望 [4, 2, 4, 3, 5, 1, 0, 0, 0, 0]
}', '双指针', '简单', 23 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '移动零');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '加一', '给数组表示的大整数加一', '题意：非负整数按位存在数组里（最高位在前、无前导零），给它加一并返回新数组。

从末位开始模拟进位：遇到小于 9 的位直接加一并返回；等于 9 则置 0 继续向左进位；若最高位仍进位（如 999 变 1000），在头部插入 1。时间 O(n)，空间 O(1)（不计输出）。', 'fn plus_one(digits: Vec<i32>) -> Vec<i32> {
    let mut d = digits;
    for i in (0..d.len()).rev() {
        if d[i] < 9 {
            d[i] += 1;
            return d;
        }
        d[i] = 0;
    }
    d.insert(0, 1);
    d
}

fn main() {
    println!("{:?}", plus_one(vec![1, 2, 3])); // 期望 [1, 2, 4]
    println!("{:?}", plus_one(vec![4, 3, 2, 1])); // 期望 [4, 3, 2, 2]
    println!("{:?}", plus_one(vec![9, 9, 9])); // 期望 [1, 0, 0, 0]
}', '数组', '简单', 24 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '加一');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '杨辉三角', '生成杨辉三角的前 n 行', '题意：生成杨辉三角前 numRows 行，每个数等于它左上方与右上方两数之和。

逐行构造：每行首尾必为 1，中间元素 row[j] = 上一行[j-1] + 上一行[j]。直接利用已生成的行数据，无需阶乘公式。时间 O(n^2)，空间 O(1)（不计输出）。', 'fn generate(num_rows: i32) -> Vec<Vec<i32>> {
    let mut out: Vec<Vec<i32>> = vec![];
    for i in 0..num_rows as usize {
        let mut row = vec![1i32; i + 1];
        for j in 1..i {
            row[j] = out[i - 1][j - 1] + out[i - 1][j];
        }
        out.push(row);
    }
    out
}

fn main() {
    println!("{:?}", generate(5)); // 期望 [[1], [1, 1], [1, 2, 1], [1, 3, 3, 1], [1, 4, 6, 4, 1]]
    println!("{:?}", generate(1)); // 期望 [[1]]
    println!("{:?}", generate(3)); // 期望 [[1], [1, 1], [1, 2, 1]]
}', '数组', '简单', 25 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '杨辉三角');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '最长回文子串', '找字符串中最长的回文连续子串', '题意：返回字符串中最长的回文连续子串，如 babad 的答案是 bab 或 aba。

中心扩展法：回文串必有中心，枚举每个字符（奇数长度）和每对相邻字符（偶数长度）作为中心，向两边扩展直到字符不等，记录最长区间。时间 O(n^2)，空间 O(1)，比二维 DP 更省内存且常数更小。', 'fn expand(s: &[u8], mut l: i32, mut r: i32) -> (i32, i32) {
    while l >= 0 && r < s.len() as i32 && s[l as usize] == s[r as usize] {
        l -= 1;
        r += 1;
    }
    (l + 1, r - 1)
}

fn longest_palindrome(s: &str) -> String {
    if s.len() <= 1 {
        return s.to_string();
    }
    let b = s.as_bytes();
    let (mut start, mut end) = (0i32, 0i32);
    for i in 0..b.len() as i32 {
        let (l1, r1) = expand(b, i, i);
        let (l2, r2) = expand(b, i, i + 1);
        if r1 - l1 > end - start {
            start = l1;
            end = r1;
        }
        if r2 - l2 > end - start {
            start = l2;
            end = r2;
        }
    }
    s[start as usize..=end as usize].to_string()
}

fn main() {
    println!("{}", longest_palindrome("babad")); // 期望 bab（或 aba）
    println!("{}", longest_palindrome("cbbd")); // 期望 bb
    println!("{}", longest_palindrome("a")); // 期望 a
}', '字符串', '中等', 26 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '最长回文子串');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '最长公共前缀', '求字符串数组的最长公共前缀', '题意：求字符串数组中最长的公共前缀，不存在则返回空串。

以第一个字符串为候选前缀，逐个与其余字符串比较：只要对方不以该前缀开头，就删去前缀最后一个字符，直到匹配或前缀为空。每个字符最多被删除一次，总复杂度 O(S)，S 为所有字符串长度之和。', 'fn longest_common_prefix(strs: Vec<&str>) -> String {
    let mut prefix = strs[0].to_string();
    for s in &strs[1..] {
        while !s.starts_with(&prefix) {
            prefix.pop();
            if prefix.is_empty() {
                return prefix;
            }
        }
    }
    prefix
}

fn main() {
    println!("{}", longest_common_prefix(vec!["flower", "flow", "flight"])); // 期望 fl
    println!("{}", longest_common_prefix(vec!["dog", "racecar", "car"])); // 期望 空串
    println!("{}", longest_common_prefix(vec!["abc"])); // 期望 abc
}', '字符串', '简单', 27 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '最长公共前缀');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '有效括号', '判断括号字符串是否有效匹配', '题意：字符串只含 ()[]{} 六种括号，判断括号是否合法匹配（每种右括号都有对应左括号且顺序正确）。

栈是天然解法：遇左括号入栈；遇右括号检查栈顶是否为对应左括号，是则弹出，否则匹配失败；扫描结束时栈必须为空。时间 O(n)，空间 O(n)，是括号类问题的入门模板。', 'fn is_valid(s: &str) -> bool {
    let mut stack: Vec<char> = vec![];
    for c in s.chars() {
        match c {
            ''('' | ''['' | ''{'' => stack.push(c),
            '')'' => {
                if stack.pop() != Some(''('') {
                    return false;
                }
            }
            '']'' => {
                if stack.pop() != Some(''['') {
                    return false;
                }
            }
            ''}'' => {
                if stack.pop() != Some(''{'') {
                    return false;
                }
            }
            _ => {}
        }
    }
    stack.is_empty()
}

fn main() {
    println!("{}", is_valid("()")); // 期望 true
    println!("{}", is_valid("()[]{}")); // 期望 true
    println!("{}", is_valid("(]")); // 期望 false
    println!("{}", is_valid("([)]")); // 期望 false
}', '栈', '简单', 28 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '有效括号');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '最长有效括号', '求最长有效括号子串的长度', '题意：只含 ( 和 ) 的字符串，求最长有效括号子串的长度，如 "(()" 答案是 2，")()())" 答案是 4。

栈中保存下标而非字符：初始压入 -1 作为基准。遇左括号压入其下标；遇右括号先弹栈，若栈空则把当前下标压入作为新基准，否则用当前下标减栈顶下标得到一段有效长度并更新答案。时间 O(n)，空间 O(n)。', 'fn longest_valid_parentheses(s: &str) -> i32 {
    let mut stack: Vec<i32> = vec![-1];
    let mut best = 0;
    for (i, c) in s.bytes().enumerate() {
        if c == b''('' {
            stack.push(i as i32);
        } else {
            stack.pop();
            if let Some(&top) = stack.last() {
                best = best.max(i as i32 - top);
            } else {
                stack.push(i as i32);
            }
        }
    }
    best
}

fn main() {
    println!("{}", longest_valid_parentheses("(()")); // 期望 2
    println!("{}", longest_valid_parentheses(")()())")); // 期望 4
    println!("{}", longest_valid_parentheses("")); // 期望 0
}', '栈', '困难', 29 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '最长有效括号');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '括号生成', '生成 n 对括号的所有有效组合', '题意：生成所有由 n 对括号组成的合法组合，如 n=3 共 5 种。

回溯构造：维护左右括号已用数量 open、close。只要 open<n 就能放左括号；只要 close<open 就能放右括号。长度达到 2n 时收集答案。合法前缀性质保证剪枝充分，合法组合总数为卡特兰数，时间 O(4^n / sqrt(n))。', 'fn generate_parenthesis(n: i32) -> Vec<String> {
    fn backtrack(cur: &mut String, open: i32, close: i32, n: i32, out: &mut Vec<String>) {
        if cur.len() == (2 * n) as usize {
            out.push(cur.clone());
            return;
        }
        if open < n {
            cur.push(''('');
            backtrack(cur, open + 1, close, n, out);
            cur.pop();
        }
        if close < open {
            cur.push('')'');
            backtrack(cur, open, close + 1, n, out);
            cur.pop();
        }
    }
    let mut out = vec![];
    backtrack(&mut String::new(), 0, 0, n, &mut out);
    out
}

fn main() {
    println!("{:?}", generate_parenthesis(3)); // 期望 ["((()))", "(()())", "(())()", "()(())", "()()()"]
    println!("{:?}", generate_parenthesis(1)); // 期望 ["()"]
    println!("{}", generate_parenthesis(4).len()); // 期望 14
}', '回溯', '中等', 30 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '括号生成');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '字母异位词分组', '把字母异位词分到同一组', '题意：把字符串数组中的字母异位词（字符种类与次数完全相同）分到一组，如 eat、tea、ate 同组。

异位词排序后必然得到同一个字符串，因此把每个字符串排序后的结果作为哈希表的 key，原字符串追加到对应 value 中，最后收集所有 value。时间 O(n·k log k)，k 为最长字符串长度，空间 O(n·k)。', 'use std::collections::HashMap;

fn group_anagrams(strs: Vec<&str>) -> Vec<Vec<String>> {
    let mut map: HashMap<String, Vec<String>> = HashMap::new();
    for s in strs {
        let mut key: Vec<char> = s.chars().collect();
        key.sort();
        let key: String = key.into_iter().collect();
        map.entry(key).or_default().push(s.to_string());
    }
    map.into_values().collect()
}

fn main() {
    let mut r = group_anagrams(vec!["eat", "tea", "tan", "ate", "nat", "bat"]);
    for g in r.iter_mut() {
        g.sort();
    }
    r.sort();
    println!("{:?}", r); // 期望 [["ate", "eat", "tea"], ["bat"], ["nat", "tan"]]
    println!("{:?}", group_anagrams(vec![""])); // 期望 [[""]]
    println!("{}", group_anagrams(vec!["a"]).len()); // 期望 1
}', '字符串', '中等', 31 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '字母异位词分组');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '实现strStr', '返回子串在主串中首次出现的位置', '题意：返回 needle 在 haystack 中首次出现的下标，不存在返回 -1，即经典子串查找（needle 为空返回 0）。

用 KMP 算法：先对 needle 构建最长公共前后缀表 pi；匹配失败时利用 pi 回退模式串指针而不重扫主串。主串指针全程不回退，时间 O(n+m)，空间 O(m)，优于暴力法的 O(nm)。', 'fn str_str(haystack: &str, needle: &str) -> i32 {
    let (h, n) = (haystack.as_bytes(), needle.as_bytes());
    if n.is_empty() {
        return 0;
    }
    let mut pi = vec![0usize; n.len()];
    let mut k = 0;
    for i in 1..n.len() {
        while k > 0 && n[i] != n[k] {
            k = pi[k - 1];
        }
        if n[i] == n[k] {
            k += 1;
        }
        pi[i] = k;
    }
    let mut q = 0;
    for (i, &c) in h.iter().enumerate() {
        while q > 0 && c != n[q] {
            q = pi[q - 1];
        }
        if c == n[q] {
            q += 1;
        }
        if q == n.len() {
            return (i + 1 - n.len()) as i32;
        }
    }
    -1
}

fn main() {
    println!("{}", str_str("sadbutsad", "sad")); // 期望 0
    println!("{}", str_str("leetcode", "leeto")); // 期望 -1
    println!("{}", str_str("hello", "ll")); // 期望 2
}', '字符串', '简单', 32 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '实现strStr');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '二进制求和', '以字符串形式计算两个二进制数之和', '题意：两个二进制字符串，返回它们的和（同样以二进制字符串表示），如 11 + 1 = 100。

模拟竖式加法：双指针从两串末尾对齐，逐位相加并处理进位，结果位依次追加到数组，最后反转拼接。循环条件要覆盖两串都结束后进位仍未消化完的情况。时间 O(max(m,n))，空间 O(1)（不计输出）。', 'fn add_binary(a: &str, b: &str) -> String {
    let (a, b) = (a.as_bytes(), b.as_bytes());
    let (mut i, mut j, mut carry) = (a.len() as i32 - 1, b.len() as i32 - 1, 0u8);
    let mut out = vec![];
    while i >= 0 || j >= 0 || carry > 0 {
        let mut sum = carry;
        if i >= 0 {
            sum += a[i as usize] - b''0'';
            i -= 1;
        }
        if j >= 0 {
            sum += b[j as usize] - b''0'';
            j -= 1;
        }
        out.push((b''0'' + sum % 2) as char);
        carry = sum / 2;
    }
    out.iter().rev().collect()
}

fn main() {
    println!("{}", add_binary("11", "1")); // 期望 100
    println!("{}", add_binary("1010", "1011")); // 期望 10101
    println!("{}", add_binary("0", "0")); // 期望 0
}', '字符串', '简单', 33 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '二进制求和');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '字符串压缩', '连续重复字符压缩为字符加次数', '题意：把字符数组原地压缩：连续重复字符替换为字符加出现次数（次数大于 1 才写），如 aabbccc 变 a2b2c3，返回新长度。

读写双指针：read 扫描并统计每段连续字符的个数，write 先写入字符，次数大于 1 时再把次数的每个数字字符写入。时间 O(n)，空间 O(1)，是双指针原地修改的经典练习。', 'fn compress(chars: &mut Vec<char>) -> i32 {
    let (mut read, mut write) = (0usize, 0usize);
    while read < chars.len() {
        let c = chars[read];
        let mut count = 0;
        while read < chars.len() && chars[read] == c {
            read += 1;
            count += 1;
        }
        chars[write] = c;
        write += 1;
        if count > 1 {
            for d in count.to_string().chars() {
                chars[write] = d;
                write += 1;
            }
        }
    }
    write as i32
}

fn main() {
    let mut a: Vec<char> = "aabbccc".chars().collect();
    let n = compress(&mut a);
    println!("{} {:?}", n, &a[..n as usize]); // 期望 6 [''a'', ''2'', ''b'', ''2'', ''c'', ''3'']

    let mut b: Vec<char> = "abccccdd".chars().collect();
    let n = compress(&mut b);
    println!("{} {:?}", n, &b[..n as usize]); // 期望 5 [''a'', ''b'', ''c'', ''4'', ''d'', ''2''] 的前 5 个

    let mut c: Vec<char> = "a".chars().collect();
    let n = compress(&mut c);
    println!("{} {:?}", n, &c[..n as usize]); // 期望 1 [''a'']
}', '双指针', '简单', 34 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '字符串压缩');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '解码字符串', '按 k[字符串] 规则解码嵌套编码串', '题意：编码规则为 k[字符串]，表示括号内字符串重复 k 次，规则可嵌套，如 3[a2[c]] 解码为 accaccacc。

用两个栈分别保存重复次数和已构造的外层字符串。遇数字累计 k；遇左括号把 k 和当前串入栈并清零；遇右括号弹栈，把当前串重复 k 次拼回外层；普通字符直接追加。时间 O(输出长度)，空间 O(嵌套深度)。', 'fn decode_string(s: &str) -> String {
    let mut num_stack: Vec<usize> = vec![];
    let mut str_stack: Vec<String> = vec![];
    let mut cur = String::new();
    let mut num = 0usize;
    for c in s.chars() {
        match c {
            ''0''..=''9'' => num = num * 10 + c.to_digit(10).unwrap() as usize,
            ''['' => {
                num_stack.push(num);
                str_stack.push(std::mem::take(&mut cur));
                num = 0;
            }
            '']'' => {
                let k = num_stack.pop().unwrap();
                let mut prev = str_stack.pop().unwrap();
                for _ in 0..k {
                    prev.push_str(&cur);
                }
                cur = prev;
            }
            _ => cur.push(c),
        }
    }
    cur
}

fn main() {
    println!("{}", decode_string("3[a]2[bc]")); // 期望 aaabcbc
    println!("{}", decode_string("3[a2[c]]")); // 期望 accaccacc
    println!("{}", decode_string("2[abc]3[cd]ef")); // 期望 abcabccdcdcdef
}', '栈', '中等', 35 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '解码字符串');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '编辑距离', '求单词变换的最少操作数', '题意：对两个单词，每次可以插入、删除或替换一个字符，求把 word1 变成 word2 的最少操作数，如 horse 到 ros 需要 3 步。

经典二维 DP：dp[i][j] 表示 word1 前 i 个字符到 word2 前 j 个字符的编辑距离。末位字符相等则继承 dp[i-1][j-1]；否则取删除（dp[i-1][j]）、插入（dp[i][j-1]）、替换（dp[i-1][j-1]）三者最小值加一。时间 O(mn)，空间可滚动优化到 O(n)。', 'fn min_distance(w1: &str, w2: &str) -> i32 {
    let (a, b) = (w1.as_bytes(), w2.as_bytes());
    let (m, n) = (a.len(), b.len());
    let mut dp = vec![vec![0i32; n + 1]; m + 1];
    for i in 0..=m {
        dp[i][0] = i as i32;
    }
    for j in 0..=n {
        dp[0][j] = j as i32;
    }
    for i in 1..=m {
        for j in 1..=n {
            dp[i][j] = if a[i - 1] == b[j - 1] {
                dp[i - 1][j - 1]
            } else {
                1 + dp[i - 1][j].min(dp[i][j - 1]).min(dp[i - 1][j - 1])
            };
        }
    }
    dp[m][n]
}

fn main() {
    println!("{}", min_distance("horse", "ros")); // 期望 3
    println!("{}", min_distance("intention", "execution")); // 期望 5
    println!("{}", min_distance("", "abc")); // 期望 3
}', '动态规划', '困难', 36 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '编辑距离');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '最长无重复字符的子串', '求最长不含重复字符的子串长度', '题意：求字符串中最长的不含重复字符的子串长度，如 abcabcbb 答案是 3（abc），pwwkew 答案是 3（wke）。

滑动窗口：哈希表记录每个字符最后出现的下标。右指针扫到重复字符时，左边界直接跳到该字符上次出现位置的下一位（取 max 防止左边界回退）；每步用窗口长度更新答案。每个字符只进出窗口一次，时间 O(n)，空间 O(字符集)。', 'use std::collections::HashMap;

fn length_of_longest_substring(s: &str) -> i32 {
    let mut last: HashMap<u8, usize> = HashMap::new();
    let (mut start, mut best) = (0usize, 0usize);
    for (i, c) in s.bytes().enumerate() {
        if let Some(&p) = last.get(&c) {
            if p >= start {
                start = p + 1;
            }
        }
        last.insert(c, i);
        best = best.max(i - start + 1);
    }
    best as i32
}

fn main() {
    println!("{}", length_of_longest_substring("abcabcbb")); // 期望 3
    println!("{}", length_of_longest_substring("bbbbb")); // 期望 1
    println!("{}", length_of_longest_substring("pwwkew")); // 期望 3
}', '滑动窗口', '中等', 37 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '最长无重复字符的子串');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '最小覆盖子串', '求包含 t 所有字符的最短子串', '题意：返回 s 中包含 t 所有字符（计次数）的最小子串，不存在返回空串，如 ADOBECODEBANC 对 ABC 答案是 BANC。

滑动窗口加计数数组：need 记录 t 中各字符还缺多少，count 记录总缺口数。右指针扩张窗口，命中缺失字符则缺口减一；缺口为零时收缩左边界并尽量更新最优解，直到不再覆盖。每个字符最多进出窗口一次，时间 O(n)，空间 O(字符集)。', 'fn min_window(s: &str, t: &str) -> String {
    let (b, tb) = (s.as_bytes(), t.as_bytes());
    let mut need = [0i32; 128];
    for &c in tb {
        need[c as usize] += 1;
    }
    let (mut left, mut count) = (0usize, tb.len() as i32);
    let (mut best_len, mut best_start) = (usize::MAX, 0usize);
    for right in 0..b.len() {
        let c = b[right] as usize;
        if need[c] > 0 {
            count -= 1;
        }
        need[c] -= 1;
        while count == 0 {
            if right - left + 1 < best_len {
                best_len = right - left + 1;
                best_start = left;
            }
            let l = b[left] as usize;
            need[l] += 1;
            if need[l] > 0 {
                count += 1;
            }
            left += 1;
        }
    }
    if best_len == usize::MAX {
        String::new()
    } else {
        s[best_start..best_start + best_len].to_string()
    }
}

fn main() {
    println!("{}", min_window("ADOBECODEBANC", "ABC")); // 期望 BANC
    println!("{}", min_window("aa", "aa")); // 期望 aa
    println!("{}", min_window("a", "aa")); // 期望 空串
}', '滑动窗口', '困难', 38 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '最小覆盖子串');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '除法求值', '根据已知除法等式推算查询的值', '题意：已知若干 a/b = v 的等式，回答若干除法查询，无法确定的返回 -1，如已知 a/b=2、b/c=3，则 a/c=6、b/a=0.5。

把变量建成无向带权图：边 a→b 权值为 v，反向边权值为 1/v；查询 a/c 就是从 a 到 c 的路径上权值的乘积。用 DFS 搜索路径并沿途累乘，访问集合防止绕环。单次查询 O(V+E)，工程上也可用带权并查集把查询降到近 O(1)。', 'use std::collections::HashMap;

fn calc_equation<''a>(
    equations: Vec<(&''a str, &''a str)>,
    values: Vec<f64>,
    queries: Vec<(&''a str, &''a str)>,
) -> Vec<f64> {
    let mut g: HashMap<&''a str, Vec<(&''a str, f64)>> = HashMap::new();
    for i in 0..equations.len() {
        let (a, b) = equations[i];
        let v = values[i];
        g.entry(a).or_default().push((b, v));
        g.entry(b).or_default().push((a, 1.0 / v));
    }
    fn dfs<''a>(
        g: &HashMap<&''a str, Vec<(&''a str, f64)>>,
        cur: &''a str,
        target: &''a str,
        seen: &mut Vec<&''a str>,
    ) -> f64 {
        if cur == target {
            return 1.0;
        }
        seen.push(cur);
        if let Some(edges) = g.get(cur) {
            for &(next, w) in edges {
                if !seen.contains(&next) {
                    let r = dfs(g, next, target, seen);
                    if r > 0.0 {
                        return r * w;
                    }
                }
            }
        }
        -1.0
    }
    let mut out = vec![];
    for &(a, b) in &queries {
        if !g.contains_key(a) || !g.contains_key(b) {
            out.push(-1.0);
        } else {
            out.push(dfs(&g, a, b, &mut vec![]));
        }
    }
    out
}

fn main() {
    let eq = vec![("a", "b"), ("b", "c")];
    let q = vec![("a", "c"), ("b", "a"), ("a", "e"), ("a", "a"), ("x", "x")];
    println!("{:?}", calc_equation(eq, vec![2.0, 3.0], q)); // 期望 [6.0, 0.5, -1.0, 1.0, -1.0]

    let eq2 = vec![("x", "x1"), ("x1", "x2")];
    println!("{:?}", calc_equation(eq2, vec![2.0, 3.0], vec![("x", "x2"), ("x2", "x")])); // 期望 [6.0, 0.16666666666666666]
}', '图', '中等', 39 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '除法求值');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '验证回文串II', '最多删除一个字符判断能否成回文', '题意：字符串最多允许删除一个字符，判断最终能否成为回文串，如 abca 删 b 或 c 后为回文，abc 不行。

双指针从两端向中间扫描，遇到第一对不等字符时，问题转化为：删掉左字符或删掉右字符后剩余区间是否为回文。两种情况各用一次 O(n) 验证，任一成立即可。总时间 O(n)，空间 O(1)。', 'fn valid_palindrome(s: &str) -> bool {
    let b = s.as_bytes();
    fn is_pal(b: &[u8], mut l: usize, mut r: usize) -> bool {
        while l < r {
            if b[l] != b[r] {
                return false;
            }
            l += 1;
            r -= 1;
        }
        true
    }
    let (mut l, mut r) = (0usize, b.len().saturating_sub(1));
    while l < r {
        if b[l] != b[r] {
            return is_pal(b, l + 1, r) || is_pal(b, l, r - 1);
        }
        l += 1;
        r -= 1;
    }
    true
}

fn main() {
    println!("{}", valid_palindrome("aba")); // 期望 true
    println!("{}", valid_palindrome("abca")); // 期望 true
    println!("{}", valid_palindrome("abc")); // 期望 false
}', '双指针', '简单', 40 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '验证回文串II');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '反转链表', '反转单链表并返回新头节点', '题意：反转单链表，返回新的头节点，如 1→2→3 变为 3→2→1。

迭代三指针：prev 指向已反转部分的头，cur 逐个摘链——先暂存 next，再把当前节点指向 prev，prev 与 cur 同步前进，循环结束时 prev 就是新头。Rust 中用 Option<Box<Node>> 配合 take() 可安全完成指针搬运。时间 O(n)，空间 O(1)。', '#[derive(Debug)]
struct ListNode {
    val: i32,
    next: Option<Box<ListNode>>,
}

fn from_vec(v: &[i32]) -> Option<Box<ListNode>> {
    let mut head = None;
    for &x in v.iter().rev() {
        head = Some(Box::new(ListNode { val: x, next: head }));
    }
    head
}

fn to_vec(mut h: Option<Box<ListNode>>) -> Vec<i32> {
    let mut out = vec![];
    while let Some(n) = h {
        out.push(n.val);
        h = n.next;
    }
    out
}

fn reverse_list(mut head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
    let mut prev = None;
    while let Some(mut node) = head {
        let next = node.next.take();
        node.next = prev;
        prev = Some(node);
        head = next;
    }
    prev
}

fn main() {
    println!("{:?}", to_vec(reverse_list(from_vec(&[1, 2, 3, 4, 5])))); // 期望 [5, 4, 3, 2, 1]
    println!("{:?}", to_vec(reverse_list(from_vec(&[1, 2])))); // 期望 [2, 1]
    println!("{:?}", to_vec(reverse_list(None))); // 期望 []
}', '链表', '简单', 41 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '反转链表');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '合并两个有序链表', '合并两条升序链表为新升序链表', '题意：合并两条升序链表，返回新的升序链表头，如 1→2→4 与 1→3→4 合并为 1→1→2→3→4→4。

递归分治：比较两条链表头节点，取较小者作为结果头，其余部分递归合并后挂到它的 next 上；一条为空时直接返回另一条。每层递归 O(1)，总时间 O(m+n)，递归深度 O(m+n)。', '#[derive(Debug)]
struct ListNode {
    val: i32,
    next: Option<Box<ListNode>>,
}

fn from_vec(v: &[i32]) -> Option<Box<ListNode>> {
    let mut head = None;
    for &x in v.iter().rev() {
        head = Some(Box::new(ListNode { val: x, next: head }));
    }
    head
}

fn to_vec(mut h: Option<Box<ListNode>>) -> Vec<i32> {
    let mut out = vec![];
    while let Some(n) = h {
        out.push(n.val);
        h = n.next;
    }
    out
}

fn merge_two(l1: Option<Box<ListNode>>, l2: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
    match (l1, l2) {
        (Some(mut a), Some(mut b)) => {
            if a.val <= b.val {
                a.next = merge_two(a.next.take(), Some(b));
                Some(a)
            } else {
                b.next = merge_two(Some(a), b.next.take());
                Some(b)
            }
        }
        (Some(a), None) => Some(a),
        (None, Some(b)) => Some(b),
        (None, None) => None,
    }
}

fn main() {
    let r = merge_two(from_vec(&[1, 2, 4]), from_vec(&[1, 3, 4]));
    println!("{:?}", to_vec(r)); // 期望 [1, 1, 2, 3, 4, 4]
    println!("{:?}", to_vec(merge_two(None, None))); // 期望 []
    println!("{:?}", to_vec(merge_two(None, from_vec(&[0])))); // 期望 [0]
}', '链表', '简单', 42 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '合并两个有序链表');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '环形链表检测', '判断链表中是否存在环', '题意：判断链表中是否存在环（某节点的 next 指回前面的节点）。

Floyd 判圈：快指针每次走两步、慢指针一步，若有环二者必在环内相遇；若快指针走到空则无环。Rust 中不便用 Box 构造循环引用，改用 Vec 加下标模拟链表，快慢指针即 Option<usize> 下标。时间 O(n)，空间 O(1)。', 'struct Node {
    val: i32,
    next: Option<usize>,
}

fn has_cycle(nodes: &[Node], head: Option<usize>) -> bool {
    let mut slow = head;
    let mut fast = head;
    loop {
        fast = fast.and_then(|i| nodes[i].next).and_then(|i| nodes[i].next);
        slow = slow.and_then(|i| nodes[i].next);
        if fast.is_none() {
            return false;
        }
        if fast == slow {
            return true;
        }
    }
}

fn main() {
    // 3 -> 2 -> 0 -> -4，尾节点 -4 指回下标 1（值 2），形成环
    let nodes = vec![
        Node { val: 3, next: Some(1) },
        Node { val: 2, next: Some(2) },
        Node { val: 0, next: Some(3) },
        Node { val: -4, next: Some(1) },
    ];
    println!("{}", has_cycle(&nodes, Some(0))); // 期望 true

    let chain = vec![Node { val: 1, next: Some(1) }, Node { val: 2, next: None }];
    println!("{}", has_cycle(&chain, Some(0))); // 期望 false

    let self_loop = vec![Node { val: 1, next: Some(0) }];
    println!("{}", has_cycle(&self_loop, Some(0))); // 期望 true
}', '链表', '简单', 43 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '环形链表检测');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '删除链表的倒数第N个节点', '删除链表倒数第 n 个节点', '题意：删除链表倒数第 n 个节点并返回头节点，如 1→2→3→4→5 删倒数第 2 个得 1→2→3→5。

先遍历一次求出长度 len，要删的就是正数第 len-n+1 个。引入哑节点 dummy 统一处理删除头节点的情况：指针走到第 len-n 个节点（待删节点的前驱），将其 next 跨过待删节点。时间 O(n)，空间 O(1)。也可用双指针一趟完成。', '#[derive(Debug)]
struct ListNode {
    val: i32,
    next: Option<Box<ListNode>>,
}

fn from_vec(v: &[i32]) -> Option<Box<ListNode>> {
    let mut head = None;
    for &x in v.iter().rev() {
        head = Some(Box::new(ListNode { val: x, next: head }));
    }
    head
}

fn to_vec(mut h: Option<Box<ListNode>>) -> Vec<i32> {
    let mut out = vec![];
    while let Some(n) = h {
        out.push(n.val);
        h = n.next;
    }
    out
}

fn remove_nth(head: Option<Box<ListNode>>, n: i32) -> Option<Box<ListNode>> {
    let mut len = 0;
    let mut cur = &head;
    while let Some(node) = cur {
        len += 1;
        cur = &node.next;
    }
    let mut dummy = Box::new(ListNode { val: 0, next: head });
    let mut cur: &mut ListNode = &mut dummy;
    for _ in 0..len - n {
        cur = cur.next.as_mut().unwrap();
    }
    let next = cur.next.as_mut().unwrap().next.take();
    cur.next = next;
    dummy.next
}

fn main() {
    println!("{:?}", to_vec(remove_nth(from_vec(&[1, 2, 3, 4, 5]), 2))); // 期望 [1, 2, 3, 5]
    println!("{:?}", to_vec(remove_nth(from_vec(&[1]), 1))); // 期望 []
    println!("{:?}", to_vec(remove_nth(from_vec(&[1, 2]), 1))); // 期望 [1]
}', '链表', '中等', 44 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '删除链表的倒数第N个节点');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '两两交换链表中的节点', '两两交换相邻节点并返回新头', '题意：两两交换链表中相邻的节点（交换节点本身而非值），返回新头，如 1→2→3→4 变为 2→1→4→3。

递归最简洁：取前两个节点 first、second，让 first.next 指向对剩余部分递归交换的结果，再把 second 提到最前指向 first。每个节点只处理一次，时间 O(n)，递归栈 O(n)。奇数个节点时最后一个自然保持不动。', '#[derive(Debug)]
struct ListNode {
    val: i32,
    next: Option<Box<ListNode>>,
}

fn from_vec(v: &[i32]) -> Option<Box<ListNode>> {
    let mut head = None;
    for &x in v.iter().rev() {
        head = Some(Box::new(ListNode { val: x, next: head }));
    }
    head
}

fn to_vec(mut h: Option<Box<ListNode>>) -> Vec<i32> {
    let mut out = vec![];
    while let Some(n) = h {
        out.push(n.val);
        h = n.next;
    }
    out
}

fn swap_pairs(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
    match head {
        Some(mut first) => match first.next.take() {
            Some(mut second) => {
                first.next = swap_pairs(second.next.take());
                second.next = Some(first);
                Some(second)
            }
            None => Some(first),
        },
        None => None,
    }
}

fn main() {
    println!("{:?}", to_vec(swap_pairs(from_vec(&[1, 2, 3, 4])))); // 期望 [2, 1, 4, 3]
    println!("{:?}", to_vec(swap_pairs(from_vec(&[1, 2, 3])))); // 期望 [2, 1, 3]
    println!("{:?}", to_vec(swap_pairs(None))); // 期望 []
}', '链表', '中等', 45 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '两两交换链表中的节点');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', 'K个一组翻转链表', '每 k 个节点一组翻转链表', '题意：每 k 个节点为一组翻转链表，不足 k 个的尾部保持原样，如 1→2→3→4→5 按 k=2 变为 2→1→4→3→5。

先探路：沿链表走 k 步，不足 k 个直接返回原头。够 k 个就原地翻转这 k 个节点，得到新段头 prev 和段尾 tail，tail 递归接上后续结果。每组恰好处理一次，时间 O(n)，递归深度 O(n/k)。', '#[derive(Debug)]
struct ListNode {
    val: i32,
    next: Option<Box<ListNode>>,
}

fn from_vec(v: &[i32]) -> Option<Box<ListNode>> {
    let mut head = None;
    for &x in v.iter().rev() {
        head = Some(Box::new(ListNode { val: x, next: head }));
    }
    head
}

fn to_vec(mut h: Option<Box<ListNode>>) -> Vec<i32> {
    let mut out = vec![];
    while let Some(n) = h {
        out.push(n.val);
        h = n.next;
    }
    out
}

fn reverse_k_group(head: Option<Box<ListNode>>, k: i32) -> Option<Box<ListNode>> {
    {
        let mut cur = &head;
        for _ in 0..k {
            match cur {
                Some(n) => cur = &n.next,
                None => return head,
            }
        }
    }
    let mut prev = None;
    let mut cur = head;
    for _ in 0..k {
        let mut node = cur.unwrap();
        let next = node.next.take();
        node.next = prev;
        prev = Some(node);
        cur = next;
    }
    let mut tail = prev.as_mut().unwrap();
    while tail.next.is_some() {
        tail = tail.next.as_mut().unwrap();
    }
    tail.next = reverse_k_group(cur, k);
    prev
}

fn main() {
    println!("{:?}", to_vec(reverse_k_group(from_vec(&[1, 2, 3, 4, 5]), 2))); // 期望 [2, 1, 4, 3, 5]
    println!("{:?}", to_vec(reverse_k_group(from_vec(&[1, 2, 3, 4, 5]), 3))); // 期望 [3, 2, 1, 4, 5]
    println!("{:?}", to_vec(reverse_k_group(from_vec(&[1, 2]), 3))); // 期望 [1, 2]
}', '链表', '困难', 46 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = 'K个一组翻转链表');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '回文链表', '判断链表是否前后对称', '题意：判断链表是否回文，即从头尾两端读值序列完全相同，如 1→2→2→1 是回文，1→2 不是。

把链表值收集到数组后用双指针从两端向中间比对，任一位置不等即返回 false。时间 O(n)，空间 O(n)。进阶做法是快慢指针找中点、反转后半段再逐一比较，可做到 O(1) 空间，但会修改原链表结构。', '#[derive(Debug)]
struct ListNode {
    val: i32,
    next: Option<Box<ListNode>>,
}

fn from_vec(v: &[i32]) -> Option<Box<ListNode>> {
    let mut head = None;
    for &x in v.iter().rev() {
        head = Some(Box::new(ListNode { val: x, next: head }));
    }
    head
}

fn to_vec(mut h: Option<Box<ListNode>>) -> Vec<i32> {
    let mut out = vec![];
    while let Some(n) = h {
        out.push(n.val);
        h = n.next;
    }
    out
}

fn is_palindrome(head: Option<Box<ListNode>>) -> bool {
    let vals = to_vec(head);
    let (mut l, mut r) = (0usize, vals.len().saturating_sub(1));
    while l < r {
        if vals[l] != vals[r] {
            return false;
        }
        l += 1;
        r -= 1;
    }
    true
}

fn main() {
    println!("{}", is_palindrome(from_vec(&[1, 2, 2, 1]))); // 期望 true
    println!("{}", is_palindrome(from_vec(&[1, 2]))); // 期望 false
    println!("{}", is_palindrome(from_vec(&[1]))); // 期望 true
}', '链表', '简单', 47 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '回文链表');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '奇偶链表', '奇数位节点在前偶数位在后重排', '题意：把链表按节点位置（1-based）重新排列：奇数位节点保持相对顺序排在前，偶数位节点排在后，如 1→2→3→4→5 变为 1→3→5→2→4。

核心观察是位置的奇偶性：先遍历收集所有奇数位的值，再收集偶数位的值，按序拼成新链表。更地道的做法是维护奇偶两条链的尾指针原地串接，同样 O(n) 时间、O(1) 空间；这里用数组模拟以突出位置奇偶这一关键点。', '#[derive(Debug)]
struct ListNode {
    val: i32,
    next: Option<Box<ListNode>>,
}

fn from_vec(v: &[i32]) -> Option<Box<ListNode>> {
    let mut head = None;
    for &x in v.iter().rev() {
        head = Some(Box::new(ListNode { val: x, next: head }));
    }
    head
}

fn to_vec(mut h: Option<Box<ListNode>>) -> Vec<i32> {
    let mut out = vec![];
    while let Some(n) = h {
        out.push(n.val);
        h = n.next;
    }
    out
}

fn odd_even_list(head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
    let vals = to_vec(head);
    let mut out: Vec<i32> = vec![];
    let mut i = 0;
    while i < vals.len() {
        out.push(vals[i]);
        i += 2;
    }
    let mut i = 1;
    while i < vals.len() {
        out.push(vals[i]);
        i += 2;
    }
    from_vec(&out)
}

fn main() {
    println!("{:?}", to_vec(odd_even_list(from_vec(&[1, 2, 3, 4, 5])))); // 期望 [1, 3, 5, 2, 4]
    println!("{:?}", to_vec(odd_even_list(from_vec(&[2, 1, 3, 5, 6, 4, 7])))); // 期望 [2, 3, 6, 7, 1, 5, 4]
    println!("{:?}", to_vec(odd_even_list(None))); // 期望 []
}', '链表', '中等', 48 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '奇偶链表');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '排序链表', '对链表进行 O(n log n) 排序', '题意：在 O(n log n) 时间、常数级额外空间（不计递归栈）内对链表升序排序。

链表天然适合归并排序：先数出长度，从中点断开成两半，递归排序，再合并两条有序链表。合并复用「合并两个有序链表」的递归写法。时间 O(n log n)，递归栈 O(log n)。数组排序常用的快排在链表上不稳定，归并是标准答案。', '#[derive(Debug)]
struct ListNode {
    val: i32,
    next: Option<Box<ListNode>>,
}

fn from_vec(v: &[i32]) -> Option<Box<ListNode>> {
    let mut head = None;
    for &x in v.iter().rev() {
        head = Some(Box::new(ListNode { val: x, next: head }));
    }
    head
}

fn to_vec(mut h: Option<Box<ListNode>>) -> Vec<i32> {
    let mut out = vec![];
    while let Some(n) = h {
        out.push(n.val);
        h = n.next;
    }
    out
}

fn split(head: &mut Option<Box<ListNode>>) -> Option<Box<ListNode>> {
    let mut count = 0;
    let mut cur = head.as_ref();
    while let Some(n) = cur {
        count += 1;
        cur = n.next.as_ref();
    }
    let mut slow = head.as_mut().unwrap();
    for _ in 0..count / 2 - 1 {
        slow = slow.next.as_mut().unwrap();
    }
    slow.next.take()
}

fn merge_two(l1: Option<Box<ListNode>>, l2: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
    match (l1, l2) {
        (Some(mut a), Some(mut b)) => {
            if a.val <= b.val {
                a.next = merge_two(a.next.take(), Some(b));
                Some(a)
            } else {
                b.next = merge_two(Some(a), b.next.take());
                Some(b)
            }
        }
        (Some(a), None) => Some(a),
        (None, Some(b)) => Some(b),
        (None, None) => None,
    }
}

fn sort_list(mut head: Option<Box<ListNode>>) -> Option<Box<ListNode>> {
    if head.is_none() || head.as_ref().unwrap().next.is_none() {
        return head;
    }
    let right = split(&mut head);
    merge_two(sort_list(head), sort_list(right))
}

fn main() {
    println!("{:?}", to_vec(sort_list(from_vec(&[4, 2, 1, 3])))); // 期望 [1, 2, 3, 4]
    println!("{:?}", to_vec(sort_list(from_vec(&[-1, 5, 3, 4, 0])))); // 期望 [-1, 0, 3, 4, 5]
    println!("{:?}", to_vec(sort_list(None))); // 期望 []
}', '链表', '中等', 49 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '排序链表');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '相交链表', '找出两条链表开始相交的节点', '题意：两条单链表可能相交于某个节点（节点引用相同），找出交点，没有则返回空。

双指针解法：p 走 A 链表，走完后接 B 的头；q 走 B，走完后接 A 的头。若相交，两指针走过 m+n 步后必在交点同步相遇；若不相交，会同时走到空。用 Vec 加下标模拟共享节点，即可安全表达「同一个节点」。时间 O(m+n)，空间 O(1)。', 'struct Node {
    val: i32,
    next: Option<usize>,
}

fn get_intersection(a_head: Option<usize>, b_head: Option<usize>, nodes: &[Node]) -> Option<usize> {
    let (mut p, mut q) = (a_head, b_head);
    while p != q {
        p = match p {
            Some(i) => nodes[i].next,
            None => b_head,
        };
        q = match q {
            Some(i) => nodes[i].next,
            None => a_head,
        };
    }
    p
}

fn main() {
    // A: 4 -> 1 -> 8 -> 4 -> 5；B: 5 -> 6 -> 1 ->(交于值 8 的节点)-> 4 -> 5
    let nodes = vec![
        Node { val: 4, next: Some(1) },
        Node { val: 1, next: Some(2) },
        Node { val: 8, next: Some(3) },
        Node { val: 4, next: Some(4) },
        Node { val: 5, next: None },
        Node { val: 5, next: Some(6) },
        Node { val: 6, next: Some(7) },
        Node { val: 1, next: Some(2) },
    ];
    let hit = get_intersection(Some(0), Some(5), &nodes);
    println!("{:?}", hit.map(|i| nodes[i].val)); // 期望 Some(8)

    let separate = vec![Node { val: 1, next: None }, Node { val: 2, next: None }];
    println!("{:?}", get_intersection(Some(0), Some(1), &separate)); // 期望 None

    let share = vec![Node { val: 7, next: None }];
    println!("{:?}", get_intersection(Some(0), Some(0), &share)); // 期望 Some(0)
}', '链表', '简单', 50 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '相交链表');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '二叉树的前中后序遍历', '递归实现二叉树三种深度优先遍历', '题意：分别按前序（根左右）、中序（左根右）、后序（左右根）输出二叉树所有节点值。

三种遍历只是访问根节点的时机不同，用同一个递归骨架即可：进入节点时记录是前序，左递归之后记录是中序，左右都递归完记录是后序。时间 O(n)，递归栈 O(h)，h 为树高。树用层序数组加堆式下标（左孩子 2i+1、右孩子 2i+2）构建。', '#[derive(Debug)]
struct TreeNode {
    val: i32,
    left: Option<Box<TreeNode>>,
    right: Option<Box<TreeNode>>,
}

fn build(v: &[Option<i32>], i: usize) -> Option<Box<TreeNode>> {
    if i >= v.len() {
        return None;
    }
    v[i].map(|x| Box::new(TreeNode { val: x, left: build(v, 2 * i + 1), right: build(v, 2 * i + 2) }))
}

fn preorder(t: &Option<Box<TreeNode>>, out: &mut Vec<i32>) {
    if let Some(n) = t {
        out.push(n.val);
        preorder(&n.left, out);
        preorder(&n.right, out);
    }
}

fn inorder(t: &Option<Box<TreeNode>>, out: &mut Vec<i32>) {
    if let Some(n) = t {
        inorder(&n.left, out);
        out.push(n.val);
        inorder(&n.right, out);
    }
}

fn postorder(t: &Option<Box<TreeNode>>, out: &mut Vec<i32>) {
    if let Some(n) = t {
        postorder(&n.left, out);
        postorder(&n.right, out);
        out.push(n.val);
    }
}

fn main() {
    let t1 = build(&[Some(1), Some(2), Some(3), Some(4), Some(5)], 0);
    let (mut a, mut b, mut c) = (vec![], vec![], vec![]);
    preorder(&t1, &mut a);
    inorder(&t1, &mut b);
    postorder(&t1, &mut c);
    println!("前序 {:?}", a); // 期望 [1, 2, 4, 5, 3]
    println!("中序 {:?}", b); // 期望 [4, 2, 5, 1, 3]
    println!("后序 {:?}", c); // 期望 [4, 5, 2, 3, 1]

    let t2 = build(&[Some(1), None, Some(2)], 0);
    let mut d = vec![];
    inorder(&t2, &mut d);
    println!("中序 {:?}", d); // 期望 [1, 2]

    let t3 = build(&[Some(7)], 0);
    let mut e = vec![];
    preorder(&t3, &mut e);
    println!("前序 {:?}", e); // 期望 [7]
}', '树', '简单', 51 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '二叉树的前中后序遍历');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '二叉树的层序遍历', '逐层输出二叉树节点值', '题意：逐层返回二叉树节点值，每层一个数组，如 [3,9,20,null,null,15,7] 返回 [[3],[9,20],[15,7]]。

BFS 队列：每轮先记录队列长度，一次性弹出这一层的所有节点并收集值，同时把子节点入队供下一轮处理。按层切分是层序遍历区别于普通 BFS 的关键。时间 O(n)，空间 O(w)，w 为最大层宽。', 'use std::collections::VecDeque;

#[derive(Debug)]
struct TreeNode {
    val: i32,
    left: Option<Box<TreeNode>>,
    right: Option<Box<TreeNode>>,
}

fn build(v: &[Option<i32>], i: usize) -> Option<Box<TreeNode>> {
    if i >= v.len() {
        return None;
    }
    v[i].map(|x| Box::new(TreeNode { val: x, left: build(v, 2 * i + 1), right: build(v, 2 * i + 2) }))
}

fn level_order<''a>(root: &''a Option<Box<TreeNode>>) -> Vec<Vec<i32>> {
    let mut out = vec![];
    let mut q: VecDeque<&''a Option<Box<TreeNode>>> = VecDeque::new();
    q.push_back(root);
    while !q.is_empty() {
        let mut level = vec![];
        for _ in 0..q.len() {
            let node = q.pop_front().unwrap();
            if let Some(n) = node {
                level.push(n.val);
                q.push_back(&n.left);
                q.push_back(&n.right);
            }
        }
        if !level.is_empty() {
            out.push(level);
        }
    }
    out
}

fn main() {
    let t1 = build(&[Some(3), Some(9), Some(20), None, None, Some(15), Some(7)], 0);
    println!("{:?}", level_order(&t1)); // 期望 [[3], [9, 20], [15, 7]]

    let t2 = build(&[Some(1)], 0);
    println!("{:?}", level_order(&t2)); // 期望 [[1]]

    let t3: Option<Box<TreeNode>> = None;
    println!("{:?}", level_order(&t3)); // 期望 []
}', '树', '中等', 52 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '二叉树的层序遍历');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '二叉树的最大深度', '求根到最远叶子的节点数', '题意：求二叉树的最大深度，即根节点到最远叶子节点的最长路径上的节点数。

递归定义即答案：空树深度为 0，非空树深度为 1 加上左右子树深度的较大者，自底向上天然分治。时间 O(n)，空间 O(h)，h 为树高。也可用 BFS 逐层计数实现。', '#[derive(Debug)]
struct TreeNode {
    val: i32,
    left: Option<Box<TreeNode>>,
    right: Option<Box<TreeNode>>,
}

fn build(v: &[Option<i32>], i: usize) -> Option<Box<TreeNode>> {
    if i >= v.len() {
        return None;
    }
    v[i].map(|x| Box::new(TreeNode { val: x, left: build(v, 2 * i + 1), right: build(v, 2 * i + 2) }))
}

fn max_depth(t: &Option<Box<TreeNode>>) -> i32 {
    match t {
        None => 0,
        Some(n) => 1 + max_depth(&n.left).max(max_depth(&n.right)),
    }
}

fn main() {
    let t1 = build(&[Some(3), Some(9), Some(20), None, None, Some(15), Some(7)], 0);
    println!("{}", max_depth(&t1)); // 期望 3

    let t2 = build(&[Some(1), None, Some(2)], 0);
    println!("{}", max_depth(&t2)); // 期望 2

    let t3: Option<Box<TreeNode>> = None;
    println!("{}", max_depth(&t3)); // 期望 0
}', '树', '简单', 53 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '二叉树的最大深度');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '对称二叉树', '判断二叉树是否关于中心轴镜像对称', '题意：判断二叉树是否关于中心轴镜像对称，如 [1,2,2,3,4,4,3] 对称，[1,2,2,null,3,null,3] 不对称。

转化为判断左右子树是否互为镜像：定义 mirror(a,b)，要求 a、b 值相等，且 a 的左子树与 b 的右子树镜像、a 的右子树与 b 的左子树镜像。两棵树同步递归推进。时间 O(n)，空间 O(h)。', '#[derive(Debug)]
struct TreeNode {
    val: i32,
    left: Option<Box<TreeNode>>,
    right: Option<Box<TreeNode>>,
}

fn build(v: &[Option<i32>], i: usize) -> Option<Box<TreeNode>> {
    if i >= v.len() {
        return None;
    }
    v[i].map(|x| Box::new(TreeNode { val: x, left: build(v, 2 * i + 1), right: build(v, 2 * i + 2) }))
}

fn is_symmetric(t: &Option<Box<TreeNode>>) -> bool {
    fn mirror(a: &Option<Box<TreeNode>>, b: &Option<Box<TreeNode>>) -> bool {
        match (a, b) {
            (None, None) => true,
            (Some(x), Some(y)) => {
                x.val == y.val && mirror(&x.left, &y.right) && mirror(&x.right, &y.left)
            }
            _ => false,
        }
    }
    match t {
        None => true,
        Some(n) => mirror(&n.left, &n.right),
    }
}

fn main() {
    let t1 = build(&[Some(1), Some(2), Some(2), Some(3), Some(4), Some(4), Some(3)], 0);
    println!("{}", is_symmetric(&t1)); // 期望 true

    let t2 = build(&[Some(1), Some(2), Some(2), None, Some(3), None, Some(3)], 0);
    println!("{}", is_symmetric(&t2)); // 期望 false

    let t3 = build(&[Some(1)], 0);
    println!("{}", is_symmetric(&t3)); // 期望 true
}', '树', '简单', 54 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '对称二叉树');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '翻转二叉树', '交换每个节点的左右子树', '题意：把二叉树每个节点的左右子树互换，返回翻转后的根，即著名的 Homebrew 面试题。

对每个节点交换其 left 与 right，然后递归翻转新的左右子树（先换后递归或先递归后换均可）。Rust 中用 std::mem::swap 一行完成交换，无需临时变量。时间 O(n)，空间 O(h)。', '#[derive(Debug)]
struct TreeNode {
    val: i32,
    left: Option<Box<TreeNode>>,
    right: Option<Box<TreeNode>>,
}

fn build(v: &[Option<i32>], i: usize) -> Option<Box<TreeNode>> {
    if i >= v.len() {
        return None;
    }
    v[i].map(|x| Box::new(TreeNode { val: x, left: build(v, 2 * i + 1), right: build(v, 2 * i + 2) }))
}

fn invert(t: &mut Option<Box<TreeNode>>) {
    if let Some(n) = t {
        std::mem::swap(&mut n.left, &mut n.right);
        invert(&mut n.left);
        invert(&mut n.right);
    }
}

fn preorder(t: &Option<Box<TreeNode>>, out: &mut Vec<i32>) {
    if let Some(n) = t {
        out.push(n.val);
        preorder(&n.left, out);
        preorder(&n.right, out);
    }
}

fn main() {
    let mut t1 = build(&[Some(4), Some(2), Some(7), Some(1), Some(3), Some(6), Some(9)], 0);
    invert(&mut t1);
    let mut a = vec![];
    preorder(&t1, &mut a);
    println!("{:?}", a); // 期望 [4, 7, 9, 6, 2, 3, 1]

    let mut t2 = build(&[Some(2), Some(1), Some(3)], 0);
    invert(&mut t2);
    let mut b = vec![];
    preorder(&t2, &mut b);
    println!("{:?}", b); // 期望 [2, 3, 1]

    let mut t3: Option<Box<TreeNode>> = None;
    invert(&mut t3);
    let mut c = vec![];
    preorder(&t3, &mut c);
    println!("{:?}", c); // 期望 []
}', '树', '简单', 55 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '翻转二叉树');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '验证二叉搜索树', '判断二叉树是否为合法 BST', '题意：判断二叉树是否合法二叉搜索树：左子树所有值严格小于根，右子树所有值严格大于根，且左右子树各自也是 BST。

常见错误是只比较父子节点。正确做法是自上而下传递开区间 (lo,hi)：节点值必须落在区间内，递归左子树时上界收紧为当前值，右子树时下界收紧。用 i64 避免节点值为 i32 边界时溢出。时间 O(n)，空间 O(h)。', '#[derive(Debug)]
struct TreeNode {
    val: i32,
    left: Option<Box<TreeNode>>,
    right: Option<Box<TreeNode>>,
}

fn build(v: &[Option<i32>], i: usize) -> Option<Box<TreeNode>> {
    if i >= v.len() {
        return None;
    }
    v[i].map(|x| Box::new(TreeNode { val: x, left: build(v, 2 * i + 1), right: build(v, 2 * i + 2) }))
}

fn is_valid_bst(t: &Option<Box<TreeNode>>) -> bool {
    fn check(t: &Option<Box<TreeNode>>, lo: i64, hi: i64) -> bool {
        match t {
            None => true,
            Some(n) => {
                let v = n.val as i64;
                v > lo && v < hi && check(&n.left, lo, v) && check(&n.right, v, hi)
            }
        }
    }
    check(t, i64::MIN, i64::MAX)
}

fn main() {
    let t1 = build(&[Some(2), Some(1), Some(3)], 0);
    println!("{}", is_valid_bst(&t1)); // 期望 true

    let t2 = build(&[Some(5), Some(1), Some(4), None, None, Some(3), Some(6)], 0);
    println!("{}", is_valid_bst(&t2)); // 期望 false

    let t3 = build(&[Some(1)], 0);
    println!("{}", is_valid_bst(&t3)); // 期望 true
}', '树', '中等', 56 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '验证二叉搜索树');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '路径总和', '判断是否存在根到叶路径和为 target', '题意：判断二叉树中是否存在从根到叶子的路径，路径上节点值之和等于 targetSum。

DFS 把目标值沿途减去当前节点值，走到叶子时检查剩余是否为 0。注意必须到叶子才算数，内部节点即使恰好凑够也不能提前返回。时间 O(n)，空间 O(h)。', '#[derive(Debug)]
struct TreeNode {
    val: i32,
    left: Option<Box<TreeNode>>,
    right: Option<Box<TreeNode>>,
}

fn build(v: &[Option<i32>], i: usize) -> Option<Box<TreeNode>> {
    if i >= v.len() {
        return None;
    }
    v[i].map(|x| Box::new(TreeNode { val: x, left: build(v, 2 * i + 1), right: build(v, 2 * i + 2) }))
}

fn has_path_sum(t: &Option<Box<TreeNode>>, sum: i32) -> bool {
    match t {
        None => false,
        Some(n) => {
            if n.left.is_none() && n.right.is_none() {
                return n.val == sum;
            }
            has_path_sum(&n.left, sum - n.val) || has_path_sum(&n.right, sum - n.val)
        }
    }
}

fn main() {
    let t1 = build(&[
        Some(5), Some(4), Some(8), Some(11), None, Some(13), Some(4),
        Some(7), Some(2), None, None, None, Some(1),
    ], 0);
    println!("{}", has_path_sum(&t1, 22)); // 期望 true（5+4+11+2）
    println!("{}", has_path_sum(&t1, 30)); // 期望 false

    let t2 = build(&[Some(1), Some(2), Some(3)], 0);
    println!("{}", has_path_sum(&t2, 5)); // 期望 false
}', '树', '简单', 57 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '路径总和');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '二叉树的最大路径和', '求任意节点间路径的最大节点值和', '题意：路径是任意节点间经过边相连、不重复经过节点的序列，求节点值之和最大的路径和，节点值可为负。

后序递归：dfs 返回以该节点为一端向下延伸的最大贡献，即自身值加上左右贡献中的较大者，负贡献按 0 计；同时用全局变量记录「左贡献 + 右贡献 + 自身值」的拐点路径和并取最大。每个节点访问一次，时间 O(n)，空间 O(h)。', '#[derive(Debug)]
struct TreeNode {
    val: i32,
    left: Option<Box<TreeNode>>,
    right: Option<Box<TreeNode>>,
}

fn build(v: &[Option<i32>], i: usize) -> Option<Box<TreeNode>> {
    if i >= v.len() {
        return None;
    }
    v[i].map(|x| Box::new(TreeNode { val: x, left: build(v, 2 * i + 1), right: build(v, 2 * i + 2) }))
}

fn max_path_sum(t: &Option<Box<TreeNode>>) -> i32 {
    fn dfs(t: &Option<Box<TreeNode>>, best: &mut i32) -> i32 {
        match t {
            None => 0,
            Some(n) => {
                let l = dfs(&n.left, best).max(0);
                let r = dfs(&n.right, best).max(0);
                *best = (*best).max(n.val + l + r);
                n.val + l.max(r)
            }
        }
    }
    let mut best = i32::MIN;
    dfs(t, &mut best);
    best
}

fn main() {
    let t1 = build(&[Some(1), Some(2), Some(3)], 0);
    println!("{}", max_path_sum(&t1)); // 期望 6

    let t2 = build(&[Some(-10), Some(9), Some(20), None, None, Some(15), Some(7)], 0);
    println!("{}", max_path_sum(&t2)); // 期望 42（15+20+7）

    let t3 = build(&[Some(-3)], 0);
    println!("{}", max_path_sum(&t3)); // 期望 -3
}', '树', '困难', 58 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '二叉树的最大路径和');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '二叉树的右视图', '输出从右侧能看到的每层节点', '题意：从二叉树的右侧看过去，按从上到下的顺序返回能看到的节点值，如 [1,2,3,null,5,null,4] 返回 [1,3,4]。

DFS 按先右后左的顺序遍历，当某节点深度等于结果数组当前长度时，说明它是该层第一个被访问的节点（即该层最右节点），记录下来。等价做法是 BFS 每层取最后一个节点。时间 O(n)，空间 O(h)。', '#[derive(Debug)]
struct TreeNode {
    val: i32,
    left: Option<Box<TreeNode>>,
    right: Option<Box<TreeNode>>,
}

fn build(v: &[Option<i32>], i: usize) -> Option<Box<TreeNode>> {
    if i >= v.len() {
        return None;
    }
    v[i].map(|x| Box::new(TreeNode { val: x, left: build(v, 2 * i + 1), right: build(v, 2 * i + 2) }))
}

fn right_side_view(root: &Option<Box<TreeNode>>) -> Vec<i32> {
    fn dfs(t: &Option<Box<TreeNode>>, depth: usize, out: &mut Vec<i32>) {
        if let Some(n) = t {
            if depth == out.len() {
                out.push(n.val);
            }
            dfs(&n.right, depth + 1, out);
            dfs(&n.left, depth + 1, out);
        }
    }
    let mut out = vec![];
    dfs(root, 0, &mut out);
    out
}

fn main() {
    let t1 = build(&[Some(1), Some(2), Some(3), None, Some(5), None, Some(4)], 0);
    println!("{:?}", right_side_view(&t1)); // 期望 [1, 3, 4]

    let t2 = build(&[Some(1), None, Some(3)], 0);
    println!("{:?}", right_side_view(&t2)); // 期望 [1, 3]

    let t3: Option<Box<TreeNode>> = None;
    println!("{:?}", right_side_view(&t3)); // 期望 []
}', '树', '中等', 59 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '二叉树的右视图');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '二叉树的最近公共祖先', '找两节点最近的公共祖先', '题意：给定二叉树中两个节点 p、q（保证都存在），找它们最近的公共祖先。

递归分三种情况：当前节点为空或等于 p、q 时直接返回；否则分别递归左右子树。若左右都返回非空，说明 p、q 分居两侧，当前节点即答案；只有一侧非空则把该侧结果向上传递。时间 O(n)，空间 O(h)。返回值用节点值简化 Rust 所有权处理。', '#[derive(Debug)]
struct TreeNode {
    val: i32,
    left: Option<Box<TreeNode>>,
    right: Option<Box<TreeNode>>,
}

fn build(v: &[Option<i32>], i: usize) -> Option<Box<TreeNode>> {
    if i >= v.len() {
        return None;
    }
    v[i].map(|x| Box::new(TreeNode { val: x, left: build(v, 2 * i + 1), right: build(v, 2 * i + 2) }))
}

fn lowest_common_ancestor(t: &Option<Box<TreeNode>>, p: i32, q: i32) -> Option<i32> {
    match t {
        None => None,
        Some(n) => {
            if n.val == p || n.val == q {
                return Some(n.val);
            }
            let l = lowest_common_ancestor(&n.left, p, q);
            let r = lowest_common_ancestor(&n.right, p, q);
            match (l, r) {
                (Some(_), Some(_)) => Some(n.val),
                (Some(x), None) => Some(x),
                (None, Some(x)) => Some(x),
                (None, None) => None,
            }
        }
    }
}

fn main() {
    let t1 = build(&[
        Some(3), Some(5), Some(1), Some(6), Some(2), Some(0), Some(8),
        None, None, Some(7), Some(4),
    ], 0);
    println!("{:?}", lowest_common_ancestor(&t1, 5, 1)); // 期望 Some(3)
    println!("{:?}", lowest_common_ancestor(&t1, 5, 4)); // 期望 Some(5)

    let t2 = build(&[Some(1), Some(2)], 0);
    println!("{:?}", lowest_common_ancestor(&t2, 1, 2)); // 期望 Some(1)
}', '树', '中等', 60 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '二叉树的最近公共祖先');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '爬楼梯', '每次爬 1 或 2 阶求方法总数', '题意：每次可以爬 1 或 2 阶，求爬到 n 阶共有多少种不同的方法。

到达第 i 阶的最后一步要么从 i-1 跨 1 阶、要么从 i-2 跨 2 阶，所以 dp[i] = dp[i-1] + dp[i-2]，本质就是斐波那契数列。用两个滚动变量即可把空间压到 O(1)。时间 O(n)。', 'fn climb_stairs(n: i32) -> i32 {
    let (mut a, mut b) = (1i64, 1i64);
    for _ in 0..n {
        let c = a + b;
        a = b;
        b = c;
    }
    a as i32
}

fn main() {
    println!("{}", climb_stairs(2)); // 期望 2（1+1 或 2）
    println!("{}", climb_stairs(3)); // 期望 3
    println!("{}", climb_stairs(5)); // 期望 8
}', '动态规划', '简单', 61 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '爬楼梯');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '打家劫舍', '不能偷相邻两家求最大金额', '题意：一排房屋各有现金，小偷不能偷相邻的两家，求能偷到的最大金额。

线性 DP：处理到第 i 家时状态分偷与不偷——偷则金额为「前一家不偷的金额」加当前值，不偷则取前一家两种状态的最大值。两个滚动变量即可。时间 O(n)，空间 O(1)。这是状态机 DP 的入门题。', 'fn rob(nums: Vec<i32>) -> i32 {
    let (mut skip, mut take) = (0, 0);
    for x in nums {
        let new_take = skip + x;
        skip = skip.max(take);
        take = new_take;
    }
    skip.max(take)
}

fn main() {
    println!("{}", rob(vec![1, 2, 3, 1])); // 期望 4（偷 1 和 3）
    println!("{}", rob(vec![2, 7, 9, 3, 1])); // 期望 12（偷 2、9、1）
    println!("{}", rob(vec![2, 1, 1, 2])); // 期望 4
}', '动态规划', '中等', 62 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '打家劫舍');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '打家劫舍II', '环形房屋条件下的最大偷窃金额', '题意：所有房屋围成一圈，其余规则同打家劫舍（不能偷相邻两家，首尾也算相邻），求最大金额。

环破坏了首尾不相邻的假设，拆成两个线性问题：不偷第一家（偷 1..n-1 号）与不偷最后一家（偷 0..n-2 号），分别用打家劫舍 I 求解并取最大值。n=1 时需特判直接返回。时间 O(n)，空间 O(1)。', 'fn rob_range(nums: &[i32]) -> i32 {
    let (mut skip, mut take) = (0, 0);
    for &x in nums {
        let t = skip + x;
        skip = skip.max(take);
        take = t;
    }
    skip.max(take)
}

fn rob(nums: Vec<i32>) -> i32 {
    let n = nums.len();
    if n == 0 {
        return 0;
    }
    if n == 1 {
        return nums[0];
    }
    rob_range(&nums[1..]).max(rob_range(&nums[..n - 1]))
}

fn main() {
    println!("{}", rob(vec![2, 3, 2])); // 期望 3（不能同时偷首尾两个 2）
    println!("{}", rob(vec![1, 2, 3, 1])); // 期望 4
    println!("{}", rob(vec![0])); // 期望 0
}', '动态规划', '中等', 63 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '打家劫舍II');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '最大乘积子数组', '求乘积最大的连续子数组', '题意：求数组中乘积最大的连续非空子数组的乘积，数组中可能含负数与 0。

负数会让最大值变最小、最小值变最大，因此同时维护以当前元素结尾的最大乘积 max_here 与最小乘积 min_here：每步取 x、max_here·x、min_here·x 三者的最大与最小分别更新，并用最大者刷新全局答案。时间 O(n)，空间 O(1)。', 'fn max_product(nums: Vec<i32>) -> i32 {
    let (mut max_here, mut min_here, mut best) = (nums[0], nums[0], nums[0]);
    for &x in &nums[1..] {
        let a = max_here * x;
        let b = min_here * x;
        max_here = x.max(a).max(b);
        min_here = x.min(a).min(b);
        best = best.max(max_here);
    }
    best
}

fn main() {
    println!("{}", max_product(vec![2, 3, -2, 4])); // 期望 6（子数组 [2,3]）
    println!("{}", max_product(vec![-2, 0, -1])); // 期望 0
    println!("{}", max_product(vec![-2, 3, -4])); // 期望 24（整个数组）
}', '动态规划', '中等', 64 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '最大乘积子数组');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '最长递增子序列', '求最长严格递增子序列的长度', '题意：求数组中最长严格递增子序列（不要求连续）的长度，如 [10,9,2,5,3,7,101,18] 答案是 4（2,3,7,18）。

贪心加二分：维护 tails 数组，tails[i] 表示长度为 i+1 的递增子序列的最小结尾值。每个元素用二分找到第一个不小于它的位置替换，找不到就追加——结尾越小，后续元素越容易接上。时间 O(n log n)，空间 O(n)，远优于 O(n^2) 的朴素 DP。', 'fn length_of_lis(nums: Vec<i32>) -> i32 {
    let mut tails: Vec<i32> = vec![];
    for x in nums {
        let i = tails.partition_point(|&t| t < x);
        if i == tails.len() {
            tails.push(x);
        } else {
            tails[i] = x;
        }
    }
    tails.len() as i32
}

fn main() {
    println!("{}", length_of_lis(vec![10, 9, 2, 5, 3, 7, 101, 18])); // 期望 4
    println!("{}", length_of_lis(vec![0, 1, 0, 3, 2, 3])); // 期望 4
    println!("{}", length_of_lis(vec![7, 7, 7, 7])); // 期望 1
}', '动态规划', '中等', 65 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '最长递增子序列');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '最长公共子序列', '求两字符串最长公共子序列长度', '题意：求两个字符串的最长公共子序列（字符顺序一致但不要求连续）的长度，如 abcde 与 ace 答案是 3。

二维 DP：dp[i][j] 表示 a 前 i 个字符与 b 前 j 个字符的 LCS 长度。末位字符相等则 dp[i][j] = dp[i-1][j-1]+1，否则取 dp[i-1][j] 与 dp[i][j-1] 的较大者。时间 O(mn)，空间可滚动压缩到 O(n)。它是编辑距离、diff 工具等问题的母体。', 'fn longest_common_subsequence(a: &str, b: &str) -> i32 {
    let (a, b) = (a.as_bytes(), b.as_bytes());
    let (m, n) = (a.len(), b.len());
    let mut dp = vec![vec![0i32; n + 1]; m + 1];
    for i in 1..=m {
        for j in 1..=n {
            dp[i][j] = if a[i - 1] == b[j - 1] {
                dp[i - 1][j - 1] + 1
            } else {
                dp[i - 1][j].max(dp[i][j - 1])
            };
        }
    }
    dp[m][n]
}

fn main() {
    println!("{}", longest_common_subsequence("abcde", "ace")); // 期望 3
    println!("{}", longest_common_subsequence("abc", "abc")); // 期望 3
    println!("{}", longest_common_subsequence("abc", "def")); // 期望 0
}', '动态规划', '中等', 66 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '最长公共子序列');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '不同路径', '网格中从左上到右下的路径总数', '题意：m×n 网格，机器人每次只能向右或向下走一格，求从左上角到右下角共有多少条不同路径。

DP：dp[j] 表示到达当前行第 j 列的路径数，等于上方（滚动前的 dp[j]）加左方（刚更新的 dp[j-1]）。首行首列都只有 1 种走法，用一行滚动数组即可。时间 O(mn)，空间 O(n)。也可用组合数 C(m+n-2, m-1) 直接计算。', 'fn unique_paths(m: i32, n: i32) -> i32 {
    let n = n as usize;
    let mut dp = vec![1i64; n];
    for _ in 1..m {
        for j in 1..n {
            dp[j] += dp[j - 1];
        }
    }
    dp[n - 1] as i32
}

fn main() {
    println!("{}", unique_paths(3, 7)); // 期望 28
    println!("{}", unique_paths(3, 2)); // 期望 3
    println!("{}", unique_paths(1, 1)); // 期望 1
}', '动态规划', '中等', 67 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '不同路径');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '不同路径II', '含障碍物网格的路径总数', '题意：网格中有障碍物（1 表示障碍、0 表示可走），求从左上到右下的路径总数。

在普通不同路径的 DP 上加障碍判断：障碍格的路径数直接为 0，其余格子仍是上方加左方。起点被堵则答案为 0。时间 O(mn)，空间 O(mn)，同样可以压缩到一行滚动数组。', 'fn unique_paths_with_obstacles(grid: Vec<Vec<i32>>) -> i32 {
    let (m, n) = (grid.len(), grid[0].len());
    let mut dp = vec![vec![0i64; n]; m];
    for i in 0..m {
        for j in 0..n {
            if grid[i][j] == 1 {
                continue;
            }
            if i == 0 && j == 0 {
                dp[0][0] = 1;
                continue;
            }
            let up = if i > 0 { dp[i - 1][j] } else { 0 };
            let left = if j > 0 { dp[i][j - 1] } else { 0 };
            dp[i][j] = up + left;
        }
    }
    dp[m - 1][n - 1] as i32
}

fn main() {
    println!("{}", unique_paths_with_obstacles(vec![vec![0, 0, 0], vec![0, 1, 0], vec![0, 0, 0]])); // 期望 2
    println!("{}", unique_paths_with_obstacles(vec![vec![0, 1], vec![0, 0]])); // 期望 1
    println!("{}", unique_paths_with_obstacles(vec![vec![1]])); // 期望 0
}', '动态规划', '中等', 68 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '不同路径II');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '零钱兑换', '凑成金额所需的最少硬币数', '题意：给硬币面额数组和总金额，每种硬币无限供应，求凑成总额所需的最少硬币数，无法凑出返回 -1。

完全背包求最小值：dp[i] 表示凑 i 元所需最少硬币数，dp[0]=0，其余初始化为 amount+1 充当正无穷；对每个金额枚举所有硬币做 min 转移。最终 dp[amount] 仍为正无穷则说明凑不出。时间 O(amount·k)，空间 O(amount)。', 'fn coin_change(coins: Vec<i32>, amount: i32) -> i32 {
    let amount = amount as usize;
    let mut dp = vec![amount + 1; amount + 1];
    dp[0] = 0;
    for i in 1..=amount {
        for &c in &coins {
            let c = c as usize;
            if c <= i {
                dp[i] = dp[i].min(dp[i - c] + 1);
            }
        }
    }
    if dp[amount] > amount {
        -1
    } else {
        dp[amount] as i32
    }
}

fn main() {
    println!("{}", coin_change(vec![1, 2, 5], 11)); // 期望 3（5+5+1）
    println!("{}", coin_change(vec![2], 3)); // 期望 -1
    println!("{}", coin_change(vec![1], 0)); // 期望 0
}', '动态规划', '中等', 69 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '零钱兑换');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '零钱兑换II', '凑成金额的硬币组合数', '题意：求凑成总金额的硬币组合数，每种硬币无限供应，组合不考虑顺序（1+2 与 2+1 算同一种）。

完全背包求方案数：dp[i] 为凑 i 元的组合数，dp[0]=1。关键在循环顺序——外层遍历硬币、内层正序遍历金额，保证每种组合只按固定硬币顺序被统计一次，避免排列造成的重复计数。时间 O(amount·k)，空间 O(amount)。', 'fn change(amount: i32, coins: Vec<i32>) -> i32 {
    let amount = amount as usize;
    let mut dp = vec![0i64; amount + 1];
    dp[0] = 1;
    for c in coins {
        for i in c as usize..=amount {
            dp[i] += dp[i - c as usize];
        }
    }
    dp[amount] as i32
}

fn main() {
    println!("{}", change(5, vec![1, 2, 5])); // 期望 4
    println!("{}", change(3, vec![2])); // 期望 0
    println!("{}", change(10, vec![10])); // 期望 1
}', '动态规划', '中等', 70 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '零钱兑换II');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '单词拆分', '判断字符串能否由字典单词拼接', '题意：判断字符串 s 能否由字典中的单词拼接而成，字典单词可重复使用，如 leetcode 可由 leet 和 code 拼出。

前缀 DP：dp[i] 表示 s 前 i 个字符能否被拼出。dp[0]=true，若存在 j<i 使 dp[j] 为真且 s[j..i] 在字典中，则 dp[i] 为真。字典放进 HashSet 让子串查找为 O(1)。时间 O(n^2·L)，空间 O(n)。', 'use std::collections::HashSet;

fn word_break(s: &str, dict: Vec<&str>) -> bool {
    let set: HashSet<&str> = dict.into_iter().collect();
    let n = s.len();
    let mut dp = vec![false; n + 1];
    dp[0] = true;
    for i in 1..=n {
        for j in 0..i {
            if dp[j] && set.contains(&s[j..i]) {
                dp[i] = true;
                break;
            }
        }
    }
    dp[n]
}

fn main() {
    println!("{}", word_break("leetcode", vec!["leet", "code"])); // 期望 true
    println!("{}", word_break("applepenapple", vec!["apple", "pen"])); // 期望 true
    println!("{}", word_break("catsandog", vec!["cats", "dog", "sand", "and", "cat"])); // 期望 false
}', '动态规划', '中等', 71 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '单词拆分');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '分割等和子集', '判断数组能否分成和相等的两份', '题意：判断数组能否分割成两个元素和相等的子集，如 [1,5,11,5] 可以（[1,5,5] 与 [11]）。

等价于能否选出和为 sum/2 的子集（sum 为奇数直接返回 false），即 0-1 背包可行性问题：dp[i] 表示和 i 能否凑出，每个数倒序枚举容量做或转移——倒序保证每个元素只被使用一次。时间 O(n·sum/2)，空间 O(sum/2)。它属于 NP 完全问题的伪多项式解法。', 'fn can_partition(nums: Vec<i32>) -> bool {
    let sum: i32 = nums.iter().sum();
    if sum % 2 != 0 {
        return false;
    }
    let target = (sum / 2) as usize;
    let mut dp = vec![false; target + 1];
    dp[0] = true;
    for x in nums {
        let x = x as usize;
        for i in (x..=target).rev() {
            dp[i] = dp[i] || dp[i - x];
        }
    }
    dp[target]
}

fn main() {
    println!("{}", can_partition(vec![1, 5, 11, 5])); // 期望 true
    println!("{}", can_partition(vec![1, 2, 3, 5])); // 期望 false
    println!("{}", can_partition(vec![1, 1])); // 期望 true
}', '动态规划', '困难', 72 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '分割等和子集');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '买卖股票的最佳时机', '一次买卖股票的最大利润', '题意：给定每天股价，最多完成一次买入和一次卖出（必须先买后卖），求最大利润。

一次遍历：维护扫描至今的最低价格，每天尝试「若今天卖出」用当前价减历史最低价更新答案。本质是把买入日交给历史最优、枚举所有卖出日。时间 O(n)，空间 O(1)。若价格下跌不止则答案为 0（可以不交易）。', 'fn max_profit(prices: Vec<i32>) -> i32 {
    let mut min_price = i32::MAX;
    let mut best = 0;
    for p in prices {
        min_price = min_price.min(p);
        best = best.max(p - min_price);
    }
    best
}

fn main() {
    println!("{}", max_profit(vec![7, 1, 5, 3, 6, 4])); // 期望 5（1 买 6 卖）
    println!("{}", max_profit(vec![7, 6, 4, 3, 1])); // 期望 0
    println!("{}", max_profit(vec![2, 4, 1])); // 期望 2
}', '动态规划', '简单', 73 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '买卖股票的最佳时机');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '最佳买卖股票时机含冷冻期', '含一天冷冻期的最大股票收益', '题意：可多次买卖股票，但卖出后的第二天为冷冻期不能买入，求最大收益。

三状态 DP：hold 表示持股，sold 表示今天刚卖出，rest 表示空仓且不在冷冻期。每天转移：hold 可从 rest 买入或继续持有；sold 由 hold 卖出得到；rest 取原 rest 与 sold（冷冻期结束）。最终答案为 sold 与 rest 的较大者。时间 O(n)，空间 O(1)。', 'fn max_profit(prices: Vec<i32>) -> i32 {
    let (mut hold, mut sold, mut rest) = (i32::MIN / 2, 0, 0);
    for p in prices {
        let new_hold = hold.max(rest - p);
        let new_sold = hold + p;
        let new_rest = rest.max(sold);
        hold = new_hold;
        sold = new_sold;
        rest = new_rest;
    }
    sold.max(rest)
}

fn main() {
    println!("{}", max_profit(vec![1, 2, 3, 0, 2])); // 期望 3（1 买 2 卖，冷冻后 0 买 2 卖）
    println!("{}", max_profit(vec![1])); // 期望 0
    println!("{}", max_profit(vec![2, 1, 4])); // 期望 3
}', '动态规划', '中等', 74 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '最佳买卖股票时机含冷冻期');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '跳跃游戏', '判断能否到达数组最后一个下标', '题意：数组每个元素表示站在该下标最多可向前跳的步数，从下标 0 出发，判断能否到达最后一个下标。

贪心维护当前能到达的最远下标 reach：顺序扫描，若当前下标 i 已超出 reach 说明前方断档，返回 false；否则用 i + nums[i] 刷新 reach。扫描结束即说明可达。时间 O(n)，空间 O(1)。跳跃游戏 II 则求最少跳数。', 'fn can_jump(nums: Vec<i32>) -> bool {
    let mut reach = 0usize;
    for (i, &x) in nums.iter().enumerate() {
        if i > reach {
            return false;
        }
        reach = reach.max(i + x as usize);
    }
    true
}

fn main() {
    println!("{}", can_jump(vec![2, 3, 1, 1, 4])); // 期望 true
    println!("{}", can_jump(vec![3, 2, 1, 0, 4])); // 期望 false（卡在下标 3）
    println!("{}", can_jump(vec![0])); // 期望 true
}', '贪心', '中等', 75 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '跳跃游戏');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '解码方法', '数字串按 1-26 映射字母的解码总数', '题意：数字字符串按 1→A、2→B……26→Z 解码，求共有多少种解码方法，如 226 可解为 BZ、VF、BBF 共 3 种。

斐波那契式 DP：dp[i] 为前 i 位的方法数。当前位非 0 时可单独解码，继承 dp[i-1]；与上一位组成 10 到 26 之间时可两位一起解码，再继承 dp[i-2]。两个滚动变量即可。要格外注意前导零与连续零：当前位为 0 时只能依附前一位。时间 O(n)，空间 O(1)。', 'fn num_decodings(s: &str) -> i32 {
    let b = s.as_bytes();
    let n = b.len();
    if n == 0 || b[0] == b''0'' {
        return 0;
    }
    let (mut prev2, mut prev1) = (1i64, 1i64);
    for i in 1..n {
        let mut cur = 0i64;
        if b[i] != b''0'' {
            cur += prev1;
        }
        let two = (b[i - 1] - b''0'') * 10 + (b[i] - b''0'');
        if (10..=26).contains(&two) {
            cur += prev2;
        }
        prev2 = prev1;
        prev1 = cur;
    }
    prev1 as i32
}

fn main() {
    println!("{}", num_decodings("12")); // 期望 2（AB 或 L）
    println!("{}", num_decodings("226")); // 期望 3
    println!("{}", num_decodings("06")); // 期望 0
}', '动态规划', '中等', 76 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '解码方法');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '接雨水', '计算下雨后柱状图能接多少水', '题意：柱状图每个柱宽为 1，给出各柱高度，求下雨后能接多少水，如 [0,1,0,2,1,0,1,3,2,1,2,1] 接 6。

双指针从两端夹击：谁矮就先结算谁——左指针处若低于 left_max 则可接 left_max 减当前高度的水，否则刷新 left_max。原理是较矮一侧的储水量只取决于该侧最大高度，与另一侧无关，因此可以安全地先结算。时间 O(n)，空间 O(1)，优于按列预处理的 O(n) 空间做法。', 'fn trap(height: Vec<i32>) -> i32 {
    let (mut l, mut r) = (0usize, height.len() - 1);
    let (mut left_max, mut right_max, mut water) = (0, 0, 0);
    while l < r {
        if height[l] < height[r] {
            if height[l] >= left_max {
                left_max = height[l];
            } else {
                water += left_max - height[l];
            }
            l += 1;
        } else {
            if height[r] >= right_max {
                right_max = height[r];
            } else {
                water += right_max - height[r];
            }
            r -= 1;
        }
    }
    water
}

fn main() {
    println!("{}", trap(vec![0, 1, 0, 2, 1, 0, 1, 3, 2, 1, 2, 1])); // 期望 6
    println!("{}", trap(vec![4, 2, 0, 3, 2, 5])); // 期望 9
    println!("{}", trap(vec![1, 0, 1])); // 期望 1
}', '双指针', '困难', 77 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '接雨水');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '全排列', '生成数组所有可能的全排列', '题意：给定无重复元素的数组，返回它的所有全排列，n 个数共 n! 种。

回溯模板：path 记录当前排列，used 标记已选元素。每步枚举未用过的元素加入 path 并递归，返回后撤销选择恢复现场。path 长度等于数组长度时收集答案。时间 O(n·n!)，递归栈 O(n)。这个模板与组合、子集问题一脉相承。', 'fn permute(nums: Vec<i32>) -> Vec<Vec<i32>> {
    fn backtrack(nums: &[i32], used: &mut Vec<bool>, path: &mut Vec<i32>, out: &mut Vec<Vec<i32>>) {
        if path.len() == nums.len() {
            out.push(path.clone());
            return;
        }
        for i in 0..nums.len() {
            if used[i] {
                continue;
            }
            used[i] = true;
            path.push(nums[i]);
            backtrack(nums, used, path, out);
            path.pop();
            used[i] = false;
        }
    }
    let mut out = vec![];
    let mut used = vec![false; nums.len()];
    backtrack(&nums, &mut used, &mut vec![], &mut out);
    out
}

fn main() {
    println!("{:?}", permute(vec![1, 2, 3])); // 期望 6 种排列
    println!("{:?}", permute(vec![0, 1])); // 期望 [[0, 1], [1, 0]]
    println!("{}", permute(vec![1, 2, 3, 4]).len()); // 期望 24
}', '回溯', '中等', 78 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '全排列');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '全排列II', '含重复元素数组的不重复全排列', '题意：数组中可能含重复元素，返回所有不重复的全排列，如 [1,1,2] 只有 3 种。

先排序让相同元素相邻，回溯时增加剪枝：若 nums[i]==nums[i-1] 且 i-1 尚未使用，则跳过 i。这保证相同值的元素按固定先后顺序被取用，同一排列只会生成一次。时间 O(n·n!)，空间 O(n)。', 'fn permute_unique(mut nums: Vec<i32>) -> Vec<Vec<i32>> {
    nums.sort();
    fn backtrack(nums: &[i32], used: &mut Vec<bool>, path: &mut Vec<i32>, out: &mut Vec<Vec<i32>>) {
        if path.len() == nums.len() {
            out.push(path.clone());
            return;
        }
        for i in 0..nums.len() {
            if used[i] {
                continue;
            }
            if i > 0 && nums[i] == nums[i - 1] && !used[i - 1] {
                continue;
            }
            used[i] = true;
            path.push(nums[i]);
            backtrack(nums, used, path, out);
            path.pop();
            used[i] = false;
        }
    }
    let mut out = vec![];
    let mut used = vec![false; nums.len()];
    backtrack(&nums, &mut used, &mut vec![], &mut out);
    out
}

fn main() {
    println!("{:?}", permute_unique(vec![1, 1, 2])); // 期望 [[1, 1, 2], [1, 2, 1], [2, 1, 1]]
    println!("{}", permute_unique(vec![1, 2, 3]).len()); // 期望 6
    println!("{}", permute_unique(vec![1, 1, 1]).len()); // 期望 1
}', '回溯', '中等', 79 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '全排列II');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '子集', '生成数组所有可能的子集', '题意：给定无重复数组，返回所有可能的子集（幂集），n 个元素共 2^n 个，含空集。

回溯的每个节点都是一个答案：进入递归就先记录当前 path，再从 start 起枚举后续元素逐个加入并递归。每个元素只有选与不选两种状态，天然对应一棵二叉决策树。时间 O(n·2^n)（输出本身就这么大），空间 O(n)。', 'fn subsets(nums: Vec<i32>) -> Vec<Vec<i32>> {
    fn backtrack(start: usize, nums: &[i32], path: &mut Vec<i32>, out: &mut Vec<Vec<i32>>) {
        out.push(path.clone());
        for i in start..nums.len() {
            path.push(nums[i]);
            backtrack(i + 1, nums, path, out);
            path.pop();
        }
    }
    let mut out = vec![];
    backtrack(0, &nums, &mut vec![], &mut out);
    out
}

fn main() {
    println!("{:?}", subsets(vec![1, 2, 3])); // 期望 8 个子集
    println!("{:?}", subsets(vec![0])); // 期望 [[], [0]]
    println!("{}", subsets(vec![]).len()); // 期望 1（只有空集）
}', '回溯', '中等', 80 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '子集');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '子集II', '含重复元素数组的不重复子集', '题意：数组中可能含重复元素，返回所有不重复的子集，如 [1,2,2] 共 6 个。

先排序，回溯时在同一层跳过与前一元素相同的选项（i>start 且 nums[i]==nums[i-1] 时 continue）。直观理解：相同值要么都不选、要么按顺序依次多选，这样每个多重集合只生成一次。时间 O(n·2^n)，空间 O(n)。', 'fn subsets_with_dup(mut nums: Vec<i32>) -> Vec<Vec<i32>> {
    nums.sort();
    fn backtrack(start: usize, nums: &[i32], path: &mut Vec<i32>, out: &mut Vec<Vec<i32>>) {
        out.push(path.clone());
        for i in start..nums.len() {
            if i > start && nums[i] == nums[i - 1] {
                continue;
            }
            path.push(nums[i]);
            backtrack(i + 1, nums, path, out);
            path.pop();
        }
    }
    let mut out = vec![];
    backtrack(0, &nums, &mut vec![], &mut out);
    out
}

fn main() {
    println!("{:?}", subsets_with_dup(vec![1, 2, 2])); // 期望 6 个子集
    println!("{:?}", subsets_with_dup(vec![0])); // 期望 [[], [0]]
    println!("{}", subsets_with_dup(vec![1, 1, 1]).len()); // 期望 4
}', '回溯', '中等', 81 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '子集II');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '组合总和', '找和为 target 的所有组合可重复选', '题意：从候选数组中找出所有和为 target 的组合，每个元素可以被无限次重复选取。

回溯时记录起点 start，每次从 start 开始枚举（允许重复选当前元素，下一层起点仍为 i）。剩余目标减到 0 时收集答案；当前元素大于剩余目标则跳过。若先排序还可在超出时直接 break 进一步剪枝。组合数为指数级，时间约 O(n^(target/min))。', 'fn combination_sum(candidates: Vec<i32>, target: i32) -> Vec<Vec<i32>> {
    fn backtrack(start: usize, cands: &[i32], remain: i32, path: &mut Vec<i32>, out: &mut Vec<Vec<i32>>) {
        if remain == 0 {
            out.push(path.clone());
            return;
        }
        for i in start..cands.len() {
            if cands[i] > remain {
                continue;
            }
            path.push(cands[i]);
            backtrack(i, cands, remain - cands[i], path, out);
            path.pop();
        }
    }
    let mut out = vec![];
    backtrack(0, &candidates, target, &mut vec![], &mut out);
    out
}

fn main() {
    println!("{:?}", combination_sum(vec![2, 3, 6, 7], 7)); // 期望 [[2, 2, 3], [7]]
    println!("{:?}", combination_sum(vec![2, 3, 5], 8)); // 期望 [[2, 2, 2, 2], [2, 3, 3], [3, 5]]
    println!("{:?}", combination_sum(vec![2], 1)); // 期望 []
}', '回溯', '中等', 82 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '组合总和');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '组合总和II', '每个数只用一次且结果不重复', '题意：候选数组中每个元素只能用一次（数组本身可含重复值），找出所有和为 target 的不重复组合。

先排序。回溯与组合总和类似，但下一层起点为 i+1（每个元素只用一次）；同层去重：i>start 且当前元素等于前一个时跳过。排序后当前元素大于剩余目标即可 break。时间复杂度与答案规模同级，空间 O(target/min)。', 'fn combination_sum2(mut candidates: Vec<i32>, target: i32) -> Vec<Vec<i32>> {
    candidates.sort();
    fn backtrack(start: usize, cands: &[i32], remain: i32, path: &mut Vec<i32>, out: &mut Vec<Vec<i32>>) {
        if remain == 0 {
            out.push(path.clone());
            return;
        }
        for i in start..cands.len() {
            if cands[i] > remain {
                break;
            }
            if i > start && cands[i] == cands[i - 1] {
                continue;
            }
            path.push(cands[i]);
            backtrack(i + 1, cands, remain - cands[i], path, out);
            path.pop();
        }
    }
    let mut out = vec![];
    backtrack(0, &candidates, target, &mut vec![], &mut out);
    out
}

fn main() {
    println!("{:?}", combination_sum2(vec![10, 1, 2, 7, 6, 1, 5], 8)); // 期望 [[1, 1, 6], [1, 2, 5], [1, 7], [2, 6]]
    println!("{:?}", combination_sum2(vec![2, 5, 2, 1, 2], 5)); // 期望 [[1, 2, 2], [5]]
    println!("{:?}", combination_sum2(vec![1, 1], 2)); // 期望 [[1, 1]]
}', '回溯', '中等', 83 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '组合总和II');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '电话号码的字母组合', '数字映射字母的所有组合', '题意：数字 2-9 各映射若干字母（电话键盘，如 2 对应 abc），返回数字串能拼出的所有字母组合。

回溯逐位展开：对当前数字映射的每个字母，加入 path 后递归处理下一位，结束后撤销。本质是多个集合的笛卡尔积枚举。组合总数为各数字字母数之积（最坏 4^n），时间 O(3^n·4^m)，n、m 为对应 3 字母和 4 字母键的个数。', 'fn letter_combinations(digits: &str) -> Vec<String> {
    if digits.is_empty() {
        return vec![];
    }
    let map = ["", "", "abc", "def", "ghi", "jkl", "mno", "pqrs", "tuv", "wxyz"];
    fn backtrack(i: usize, digits: &str, map: &[&str], path: &mut String, out: &mut Vec<String>) {
        if i == digits.len() {
            out.push(path.clone());
            return;
        }
        let d = (digits.as_bytes()[i] - b''0'') as usize;
        for c in map[d].chars() {
            path.push(c);
            backtrack(i + 1, digits, map, path, out);
            path.pop();
        }
    }
    let mut out = vec![];
    backtrack(0, digits, &map, &mut String::new(), &mut out);
    out
}

fn main() {
    println!("{:?}", letter_combinations("23")); // 期望 ["ad", "ae", "af", "bd", "be", "bf", "cd", "ce", "cf"]
    println!("{:?}", letter_combinations("9")); // 期望 ["w", "x", "y", "z"]
    println!("{:?}", letter_combinations("")); // 期望 []
}', '回溯', '中等', 84 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '电话号码的字母组合');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '单词搜索', '判断单词是否存在于字符网格路径中', '题意：判断单词能否在字符网格中沿上下左右相邻格子拼出，同一格子不能重复使用。

从每个格子出发做 DFS 回溯：第 k 步要求当前格字符等于 word 第 k 个字符且未被访问，标记后向四个方向递归，全部失败则撤销标记换下一个起点。时间 O(mn·4^L)，L 为单词长度。用 wrapping_sub 处理上边界下溢，配合越界检查安全返回。', 'fn exist(board: Vec<Vec<char>>, word: &str) -> bool {
    let (rows, cols) = (board.len(), board[0].len());
    let wb = word.as_bytes();
    let mut visited = vec![vec![false; cols]; rows];
    fn dfs(board: &Vec<Vec<char>>, visited: &mut Vec<Vec<bool>>, i: usize, j: usize, wb: &[u8], k: usize) -> bool {
        if k == wb.len() {
            return true;
        }
        if i >= board.len() || j >= board[0].len() || visited[i][j] || board[i][j] as u8 != wb[k] {
            return false;
        }
        visited[i][j] = true;
        let found = dfs(board, visited, i + 1, j, wb, k + 1)
            || dfs(board, visited, i.wrapping_sub(1), j, wb, k + 1)
            || dfs(board, visited, i, j + 1, wb, k + 1)
            || dfs(board, visited, i, j.wrapping_sub(1), wb, k + 1);
        visited[i][j] = false;
        found
    }
    for i in 0..rows {
        for j in 0..cols {
            if dfs(&board, &mut visited, i, j, wb, 0) {
                return true;
            }
        }
    }
    false
}

fn main() {
    let board = vec![
        vec![''A'', ''B'', ''C'', ''E''],
        vec![''S'', ''F'', ''C'', ''S''],
        vec![''A'', ''D'', ''E'', ''E''],
    ];
    println!("{}", exist(board.clone(), "ABCCED")); // 期望 true
    println!("{}", exist(board.clone(), "SEE")); // 期望 true
    println!("{}", exist(board, "ABCB")); // 期望 false
}', '回溯', '中等', 85 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '单词搜索');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '复原IP地址', '将数字串还原为所有合法 IP', '题意：把只含数字的字符串还原为所有可能的合法 IP 地址：四段，每段 0-255，且除 0 本身外不能有前导零。

回溯切分：每段尝试取 1 到 3 位，以 0 开头且长度大于 1 直接剪枝，数值超过 255 跳过。凑满 4 段且恰好用完整个字符串时，用点号拼接收集答案。段数固定为 4，每层最多 3 种取法，枚举总量很小。时间 O(1) 级常数，空间 O(1)。', 'fn restore_ip_addresses(s: &str) -> Vec<String> {
    let b = s.as_bytes();
    fn backtrack(start: usize, b: &[u8], path: &mut Vec<String>, out: &mut Vec<String>) {
        if path.len() == 4 {
            if start == b.len() {
                out.push(path.join("."));
            }
            return;
        }
        for len in 1..=3usize {
            if start + len > b.len() {
                break;
            }
            if b[start] == b''0'' && len > 1 {
                break;
            }
            let num: i32 = std::str::from_utf8(&b[start..start + len]).unwrap().parse().unwrap();
            if num > 255 {
                continue;
            }
            path.push(num.to_string());
            backtrack(start + len, b, path, out);
            path.pop();
        }
    }
    let mut out = vec![];
    backtrack(0, b, &mut vec![], &mut out);
    out
}

fn main() {
    println!("{:?}", restore_ip_addresses("25525511135")); // 期望 ["255.255.11.135", "255.255.111.35"]
    println!("{:?}", restore_ip_addresses("0000")); // 期望 ["0.0.0.0"]
    println!("{:?}", restore_ip_addresses("101023")); // 期望 ["1.0.10.23", "1.0.102.3", "10.1.0.23", "10.10.2.3", "102.0.2.3"]
}', '回溯', '中等', 86 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '复原IP地址');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', 'N皇后', '求 n 皇后问题的所有摆法', '题意：在 n×n 棋盘上放 n 个皇后使它们互不攻击（不同行、不同列、不同对角线），返回所有摆法的棋盘表示。

逐行回溯：cols[row]=col 表示第 row 行皇后放在第 col 列。每行尝试每一列，合法性要求新列与之前所有行的列不同，且行差不等于列差（不在同一对角线）。放满 n 行记录一种摆法。n=8 时共 92 解。时间 O(n!) 级别，空间 O(n)。', 'fn solve_n_queens(n: i32) -> Vec<Vec<String>> {
    let n = n as usize;
    fn backtrack(row: usize, n: usize, cols: &mut Vec<usize>, out: &mut Vec<Vec<String>>) {
        if row == n {
            let board: Vec<String> = cols
                .iter()
                .map(|&c| {
                    let mut s = String::new();
                    for j in 0..n {
                        s.push(if j == c { ''Q'' } else { ''.'' });
                    }
                    s
                })
                .collect();
            out.push(board);
            return;
        }
        for col in 0..n {
            let ok = cols
                .iter()
                .enumerate()
                .all(|(r, &c)| c != col && r.abs_diff(row) != c.abs_diff(col));
            if ok {
                cols.push(col);
                backtrack(row + 1, n, cols, out);
                cols.pop();
            }
        }
    }
    let mut out = vec![];
    backtrack(0, n, &mut vec![], &mut out);
    out
}

fn main() {
    println!("{:?}", solve_n_queens(4)); // 期望 [[".Q..", "...Q", "Q...", "..Q."], ["..Q.", "Q...", "...Q", ".Q.."]]
    println!("{}", solve_n_queens(1).len()); // 期望 1
    println!("{}", solve_n_queens(8).len()); // 期望 92
}', '回溯', '困难', 87 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = 'N皇后');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '无重叠区间', '求最少删除多少个区间使剩余不重叠', '题意：给一组区间，求最少删除多少个区间，能使剩余区间互不重叠。

等价于「最多能保留多少个互不重叠的区间」，即经典区间调度问题：按右端点排序，贪心保留每个右端点最小且与已选区间不冲突的区间——右端点越早，留给后面的空间就越大。删除数 = 总数 - 保留数。时间 O(n log n)，空间 O(1)。', 'fn erase_overlap_intervals(mut intervals: Vec<Vec<i32>>) -> i32 {
    let total = intervals.len() as i32;
    intervals.sort_by_key(|x| x[1]);
    let mut end = i32::MIN;
    let mut kept = 0;
    for iv in &intervals {
        if iv[0] >= end {
            kept += 1;
            end = iv[1];
        }
    }
    total - kept
}

fn main() {
    println!("{}", erase_overlap_intervals(vec![vec![1, 2], vec![2, 3], vec![3, 4], vec![1, 3]])); // 期望 1
    println!("{}", erase_overlap_intervals(vec![vec![1, 2], vec![1, 2], vec![1, 2]])); // 期望 2
    println!("{}", erase_overlap_intervals(vec![vec![1, 2], vec![2, 3]])); // 期望 0
}', '贪心', '中等', 88 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '无重叠区间');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '分发糖果', '满足邻居规则的最少糖果总数', '题意：n 个孩子站成一排各有评分，每人至少分一颗糖，评分比邻居高的孩子糖也必须更多，求最少需要多少颗糖。

两次贪心扫描：从左到右，若右边评分更高则其糖果数比左边多一；再从右到左对称处理。每个位置取两次结果的最大值，即同时满足左右两侧约束。时间 O(n)，空间 O(n)。', 'fn candy(ratings: Vec<i32>) -> i32 {
    let n = ratings.len();
    if n == 0 {
        return 0;
    }
    let mut candies = vec![1i32; n];
    for i in 1..n {
        if ratings[i] > ratings[i - 1] {
            candies[i] = candies[i - 1] + 1;
        }
    }
    for i in (0..n - 1).rev() {
        if ratings[i] > ratings[i + 1] {
            candies[i] = candies[i].max(candies[i + 1] + 1);
        }
    }
    candies.iter().sum()
}

fn main() {
    println!("{}", candy(vec![1, 0, 2])); // 期望 5（2,1,2）
    println!("{}", candy(vec![1, 2, 2])); // 期望 4（1,2,1）
    println!("{}", candy(vec![1, 3, 2, 2, 1])); // 期望 7
}', '贪心', '中等', 89 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '分发糖果');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '加油站', '判断能否绕环形加油站一圈', '题意：环形路线上 n 个加油站，gas[i] 是第 i 站的油量，cost[i] 是从 i 开到 i+1 的耗油，求能跑完一圈的起点下标，不存在返回 -1。

贪心加整体判断：先累计总盈余 total，若 total 为负必然无解。扫描时维护当前油箱 tank，一旦为负说明从原起点出发到不了 i+1，把起点改为 i+1 并清零重新累计。total 非负时该起点必然可行。时间 O(n)，空间 O(1)。', 'fn can_complete_circuit(gas: Vec<i32>, cost: Vec<i32>) -> i32 {
    let mut total = 0;
    let mut tank = 0;
    let mut start = 0;
    for i in 0..gas.len() {
        let diff = gas[i] - cost[i];
        total += diff;
        tank += diff;
        if tank < 0 {
            start = i + 1;
            tank = 0;
        }
    }
    if total >= 0 {
        start as i32
    } else {
        -1
    }
}

fn main() {
    println!("{}", can_complete_circuit(vec![1, 2, 3, 4, 5], vec![3, 4, 5, 1, 2])); // 期望 3
    println!("{}", can_complete_circuit(vec![2, 3, 4], vec![3, 4, 3])); // 期望 -1
    println!("{}", can_complete_circuit(vec![5, 1, 2, 3, 4], vec![4, 4, 1, 5, 1])); // 期望 4
}', '贪心', '中等', 90 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '加油站');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '划分字母区间', '划分字符串使同字母只出现在一段', '题意：把字符串划分成尽量多的片段，要求同一个字母最多出现在一个片段中，返回各片段长度，如 ababcbaca defegde hijhklij 分为 [9,7,8]。

先记录每个字母最后出现的下标。扫描时用 end 维护当前片段必须延伸到的最远位置（已遇字母最后出现位置的最大值），当扫描下标追上 end 时即可切分一段。时间 O(n)，空间 O(1)（字母表固定 26 个）。', 'fn partition_labels(s: &str) -> Vec<i32> {
    let b = s.as_bytes();
    let mut last = [0usize; 26];
    for (i, &c) in b.iter().enumerate() {
        last[(c - b''a'') as usize] = i;
    }
    let mut out = vec![];
    let (mut start, mut end) = (0usize, 0usize);
    for (i, &c) in b.iter().enumerate() {
        end = end.max(last[(c - b''a'') as usize]);
        if i == end {
            out.push((end - start + 1) as i32);
            start = i + 1;
        }
    }
    out
}

fn main() {
    println!("{:?}", partition_labels("ababcbacadefegdehijhklij")); // 期望 [9, 7, 8]
    println!("{:?}", partition_labels("eccbbbbdec")); // 期望 [10]
    println!("{:?}", partition_labels("a")); // 期望 [1]
}', '贪心', '中等', 91 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '划分字母区间');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '每日温度', '求每天之后需等几天才升温', '题意：给出每天的温度，对每一天求还要等多少天才会遇到更高的温度，不会升温记 0。

单调递减栈存下标：新温度高于栈顶温度时，栈顶那天的答案就是今天，弹出并结算，直到栈顶不低于当前温度，再把今天入栈。每个下标恰好进出栈各一次，时间 O(n)，空间 O(n)。这是单调栈的模板题。', 'fn daily_temperatures(t: Vec<i32>) -> Vec<i32> {
    let n = t.len();
    let mut out = vec![0i32; n];
    let mut stack: Vec<usize> = vec![];
    for i in 0..n {
        while let Some(&top) = stack.last() {
            if t[i] > t[top] {
                out[top] = (i - top) as i32;
                stack.pop();
            } else {
                break;
            }
        }
        stack.push(i);
    }
    out
}

fn main() {
    println!("{:?}", daily_temperatures(vec![73, 74, 75, 71, 69, 72, 76, 73])); // 期望 [1, 1, 4, 2, 1, 1, 0, 0]
    println!("{:?}", daily_temperatures(vec![30, 40, 50, 60])); // 期望 [1, 1, 1, 0]
    println!("{:?}", daily_temperatures(vec![90, 80])); // 期望 [0, 0]
}', '栈', '中等', 92 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '每日温度');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '下一个更大元素', '在另一数组中找每个数的下一个更大值', '题意：nums1 是 nums2 的子集，对 nums1 中每个元素，找它在 nums2 中右侧第一个比它大的值，不存在记 -1。

先对 nums2 跑一遍单调栈：栈内存放还没找到答案的元素，新元素比栈顶大就结算栈顶并把映射记入哈希表；之后按 nums1 的顺序查表输出。每个元素进出栈一次，时间 O(m+n)，空间 O(n)。', 'use std::collections::HashMap;

fn next_greater_element(nums1: Vec<i32>, nums2: Vec<i32>) -> Vec<i32> {
    let mut map = HashMap::new();
    let mut stack: Vec<i32> = vec![];
    for &x in &nums2 {
        while let Some(&top) = stack.last() {
            if x > top {
                map.insert(top, x);
                stack.pop();
            } else {
                break;
            }
        }
        stack.push(x);
    }
    nums1.iter().map(|x| *map.get(x).unwrap_or(&-1)).collect()
}

fn main() {
    println!("{:?}", next_greater_element(vec![4, 1, 2], vec![1, 3, 4, 2])); // 期望 [-1, 3, -1]
    println!("{:?}", next_greater_element(vec![2, 4], vec![1, 2, 3, 4])); // 期望 [3, -1]
    println!("{:?}", next_greater_element(vec![1, 3, 5, 2, 4], vec![6, 5, 4, 3, 2, 1, 7])); // 期望 [7, 7, 7, 7, 7]
}', '栈', '简单', 93 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '下一个更大元素');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '柱状图中最大的矩形', '求直方图中最大矩形面积', '题意：给定直方图各柱高度（柱宽为 1），求能勾勒出的最大矩形面积，如 [2,1,5,6,2,3] 答案是 10。

单调递增栈：每个柱子作为「最矮柱」时，宽度由左右两侧第一个更矮的柱子决定。新高度低于栈顶时不断弹栈结算：高为弹出柱的高度，宽为当前下标减新栈顶下标再减一（栈空则延伸到最左）。末尾补一个 0 高度强制清空栈。时间 O(n)，空间 O(n)。', 'fn largest_rectangle_area(heights: Vec<i32>) -> i32 {
    let n = heights.len();
    let mut stack: Vec<usize> = vec![];
    let mut best = 0;
    for i in 0..=n {
        let h = if i == n { 0 } else { heights[i] };
        while let Some(&top) = stack.last() {
            if heights[top] > h {
                let height = heights[top];
                stack.pop();
                let width = match stack.last() {
                    Some(&p) => i - p - 1,
                    None => i,
                };
                best = best.max(height * width as i32);
            } else {
                break;
            }
        }
        stack.push(i);
    }
    best
}

fn main() {
    println!("{}", largest_rectangle_area(vec![2, 1, 5, 6, 2, 3])); // 期望 10
    println!("{}", largest_rectangle_area(vec![2, 4])); // 期望 4
    println!("{}", largest_rectangle_area(vec![1])); // 期望 1
}', '栈', '困难', 94 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '柱状图中最大的矩形');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '简化路径', '将 Unix 风格路径化简为规范形式', '题意：把 Unix 风格的绝对路径化简：单个点表示当前目录，两个点表示上级目录，多个连续斜杠视为一个。

按斜杠切分后用栈处理：空串和单个点忽略；两个点弹栈（栈空时弹空也安全，因为根目录的上级仍是根）；普通目录名入栈。最后用斜杠拼接并补上开头的斜杠。时间 O(n)，空间 O(n)。', 'fn simplify_path(path: &str) -> String {
    let mut stack: Vec<&str> = vec![];
    for part in path.split(''/'') {
        match part {
            "" | "." => {}
            ".." => {
                stack.pop();
            }
            name => stack.push(name),
        }
    }
    format!("/{}", stack.join("/"))
}

fn main() {
    println!("{}", simplify_path("/home/")); // 期望 /home
    println!("{}", simplify_path("/home//foo/")); // 期望 /home/foo
    println!("{}", simplify_path("/home/user/Documents/../Pictures")); // 期望 /home/user/Pictures
    println!("{}", simplify_path("/../")); // 期望 /
}', '栈', '中等', 95 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '简化路径');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '数据流的中位数', '动态维护数据流并随时取中位数', '题意：设计数据结构，支持不断加入整数并随时返回当前所有数的中位数。

对顶堆：最大堆 lo 存较小的一半，最小堆 hi 存较大的一半，始终保持 lo 的长度等于 hi 或多一个。新元素先放进 lo，再把 lo 的堆顶挪到 hi；若 hi 更长则回挪一个，维持平衡。奇数个取 lo 堆顶，偶数个取两堆顶的平均。加入 O(log n)，查询 O(1)。Rust 的 BinaryHeap 是最大堆，用 Reverse 包装得到最小堆。', 'use std::cmp::Reverse;
use std::collections::BinaryHeap;

struct MedianFinder {
    lo: BinaryHeap<i32>,
    hi: BinaryHeap<Reverse<i32>>,
}

impl MedianFinder {
    fn new() -> Self {
        MedianFinder { lo: BinaryHeap::new(), hi: BinaryHeap::new() }
    }
    fn add_num(&mut self, num: i32) {
        self.lo.push(num);
        let top = self.lo.pop().unwrap();
        self.hi.push(Reverse(top));
        if self.hi.len() > self.lo.len() {
            let Reverse(v) = self.hi.pop().unwrap();
            self.lo.push(v);
        }
    }
    fn find_median(&self) -> f64 {
        if self.lo.len() > self.hi.len() {
            *self.lo.peek().unwrap() as f64
        } else {
            (*self.lo.peek().unwrap() + self.hi.peek().unwrap().0) as f64 / 2.0
        }
    }
}

fn main() {
    let mut mf = MedianFinder::new();
    mf.add_num(1);
    mf.add_num(2);
    println!("{}", mf.find_median()); // 期望 1.5
    mf.add_num(3);
    println!("{}", mf.find_median()); // 期望 2

    let mut mf2 = MedianFinder::new();
    for x in [5, 15, 1, 3] {
        mf2.add_num(x);
        println!("{}", mf2.find_median()); // 依次期望 5, 10, 5, 4
    }
}', '堆', '困难', 96 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '数据流的中位数');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '前K个高频元素', '返回数组中出现频率最高的 k 个数', '题意：返回数组中出现频率最高的 k 个元素，答案可任意顺序，如 [1,1,1,2,2,3] 取前 2 为 [1,2]。

哈希表统计词频后按频率降序排序取前 k，简单直接，时间 O(n log n)。进阶做法是用大小为 k 的最小堆把复杂度降到 O(n log k)，或用桶排序做到 O(n)。本题先用排序法展示核心思路。', 'use std::collections::HashMap;

fn top_k_frequent(nums: Vec<i32>, k: i32) -> Vec<i32> {
    let mut count = HashMap::new();
    for x in nums {
        *count.entry(x).or_insert(0) += 1;
    }
    let mut v: Vec<(i32, i32)> = count.into_iter().collect();
    v.sort_by_key(|&(_, c)| std::cmp::Reverse(c));
    v.iter().take(k as usize).map(|&(x, _)| x).collect()
}

fn main() {
    println!("{:?}", top_k_frequent(vec![1, 1, 1, 2, 2, 3], 2)); // 期望 [1, 2]
    println!("{:?}", top_k_frequent(vec![1], 1)); // 期望 [1]
    println!("{:?}", top_k_frequent(vec![4, 4, 4, 5, 5, 6], 2)); // 期望 [4, 5]
}', '堆', '中等', 97 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '前K个高频元素');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '合并K个升序链表', '用最小堆合并 k 条升序链表', '题意：合并 k 条升序链表为一条升序链表，如 [1,4,5]、[1,3,4]、[2,6] 合并为 [1,1,2,3,4,4,5,6]。

最小堆存各链表当前待处理元素（Reverse 包裹实现最小堆），每次弹出最小值放入答案，并把该链表下一个元素入堆，堆中始终最多 k 个元素。总元素 N 时时间 O(N log k)，空间 O(k)。用数组模拟链表以突出堆的用法。', 'use std::cmp::Reverse;
use std::collections::BinaryHeap;

fn merge_k_lists(lists: Vec<Vec<i32>>) -> Vec<i32> {
    let mut heap: BinaryHeap<Reverse<(i32, usize, usize)>> = BinaryHeap::new();
    for (i, list) in lists.iter().enumerate() {
        if let Some(&first) = list.first() {
            heap.push(Reverse((first, i, 0)));
        }
    }
    let mut out = vec![];
    while let Some(Reverse((v, i, j))) = heap.pop() {
        out.push(v);
        if j + 1 < lists[i].len() {
            heap.push(Reverse((lists[i][j + 1], i, j + 1)));
        }
    }
    out
}

fn main() {
    println!("{:?}", merge_k_lists(vec![vec![1, 4, 5], vec![1, 3, 4], vec![2, 6]])); // 期望 [1, 1, 2, 3, 4, 4, 5, 6]
    println!("{:?}", merge_k_lists(vec![])); // 期望 []
    println!("{:?}", merge_k_lists(vec![vec![], vec![1]])); // 期望 [1]
}', '堆', '困难', 98 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '合并K个升序链表');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '数组中的第K大元素', '返回数组中第 k 大的元素', '题意：返回数组中第 k 大的元素（按排序后的名次，不是第 k 个不同的值）。

维护一个大小为 k 的最小堆：遍历数组，元素入堆后若堆超过 k 个就弹出堆顶（即当前最小的候选），最终留在堆顶的就是第 k 大。时间 O(n log k)，空间 O(k)。另一种思路是快速选择，平均 O(n) 但需要原地修改数组。', 'use std::cmp::Reverse;
use std::collections::BinaryHeap;

fn find_kth_largest(nums: Vec<i32>, k: i32) -> i32 {
    let mut heap: BinaryHeap<Reverse<i32>> = BinaryHeap::new();
    for x in nums {
        heap.push(Reverse(x));
        if heap.len() > k as usize {
            heap.pop();
        }
    }
    heap.peek().unwrap().0
}

fn main() {
    println!("{}", find_kth_largest(vec![3, 2, 3, 1, 2, 4, 5, 5, 6], 4)); // 期望 4
    println!("{}", find_kth_largest(vec![3, 2, 1, 5, 6, 4], 2)); // 期望 5
    println!("{}", find_kth_largest(vec![1], 1)); // 期望 1
}', '堆', '中等', 99 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '数组中的第K大元素');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '搜索旋转排序数组', '在旋转过的升序数组中查找目标', '题意：升序数组在某点被旋转（如 [4,5,6,7,0,1,2]），要求 O(log n) 判断 target 的下标，不存在返回 -1。

二分每步必有一半是有序的：若左半有序（nums[lo] <= mid 值）且 target 落在左半区间则搜左半，否则搜右半；右半有序时同理。每次排除一半区间。时间 O(log n)，空间 O(1)。', 'fn search(nums: Vec<i32>, target: i32) -> i32 {
    let (mut lo, mut hi) = (0i32, nums.len() as i32 - 1);
    while lo <= hi {
        let mid = (lo + hi) / 2;
        let m = nums[mid as usize];
        if m == target {
            return mid;
        }
        if nums[lo as usize] <= m {
            if nums[lo as usize] <= target && target < m {
                hi = mid - 1;
            } else {
                lo = mid + 1;
            }
        } else {
            if m < target && target <= nums[hi as usize] {
                lo = mid + 1;
            } else {
                hi = mid - 1;
            }
        }
    }
    -1
}

fn main() {
    println!("{}", search(vec![4, 5, 6, 7, 0, 1, 2], 0)); // 期望 4
    println!("{}", search(vec![4, 5, 6, 7, 0, 1, 2], 3)); // 期望 -1
    println!("{}", search(vec![1], 0)); // 期望 -1
}', '二分', '中等', 100 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '搜索旋转排序数组');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '寻找峰值', '找出一个比相邻元素大的峰值下标', '题意：峰值是严格大于左右邻居的元素（数组边界外视为负无穷），数组中必有峰值，返回任意一个的下标，要求 O(log n)。

二分：比较 mid 与 mid+1。若 nums[mid] < nums[mid+1]，说明右侧呈上升趋势，右半必有峰值（一路递增到边界也算），搜右半；否则左半（含 mid）必有峰值。每步排除一半。时间 O(log n)，空间 O(1)。', 'fn find_peak_element(nums: Vec<i32>) -> i32 {
    let (mut lo, mut hi) = (0usize, nums.len() - 1);
    while lo < hi {
        let mid = (lo + hi) / 2;
        if nums[mid] < nums[mid + 1] {
            lo = mid + 1;
        } else {
            hi = mid;
        }
    }
    lo as i32
}

fn main() {
    println!("{}", find_peak_element(vec![1, 3, 20, 4, 1])); // 期望 2
    println!("{}", find_peak_element(vec![1, 2, 3, 1])); // 期望 2
    println!("{}", find_peak_element(vec![1, 2])); // 期望 1
}', '二分', '中等', 101 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '寻找峰值');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', 'x的平方根', '用二分求非负整数平方根取整', '题意：计算 x 的算术平方根并向下取整，只能使用加减乘除与比较运算，如 8 的答案是 2。

答案在 1 到 x/2 之间单调分布，二分查找最大的满足 mid 平方不超过 x 的整数：mid 平方不超过 x 则左边界右移记录候选，否则右边界左移。用 i64 计算防止 mid 平方溢出。时间 O(log x)，空间 O(1)。', 'fn my_sqrt(x: i32) -> i32 {
    if x < 2 {
        return x;
    }
    let x = x as i64;
    let (mut lo, mut hi) = (1i64, x / 2);
    while lo <= hi {
        let mid = (lo + hi) / 2;
        if mid * mid <= x {
            lo = mid + 1;
        } else {
            hi = mid - 1;
        }
    }
    hi as i32
}

fn main() {
    println!("{}", my_sqrt(4)); // 期望 2
    println!("{}", my_sqrt(8)); // 期望 2
    println!("{}", my_sqrt(2147483647)); // 期望 46340
}', '二分', '简单', 102 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = 'x的平方根');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '爱吃香蕉的珂珂', '求能在 h 小时内吃完的最小速度', '题意：珂珂每小时吃 speed 根香蕉，一堆不够吃也要花满一小时，求能在 h 小时内吃完所有香蕉堆的最小整数速度。

速度满足单调性：速度 v 可行则比 v 大的都可行，因此对答案二分。判定函数为各堆耗时之和，即每堆的 p 除以 v 向上取整，用 (p+v-1)/v 避免浮点误差。时间 O(n log M)，M 为最大堆的香蕉数，空间 O(1)。', 'fn min_eating_speed(piles: Vec<i32>, h: i32) -> i32 {
    let (mut lo, mut hi) = (1i64, *piles.iter().max().unwrap() as i64);
    while lo < hi {
        let mid = (lo + hi) / 2;
        let hours: i64 = piles.iter().map(|&p| (p as i64 + mid - 1) / mid).sum();
        if hours <= h as i64 {
            hi = mid;
        } else {
            lo = mid + 1;
        }
    }
    lo as i32
}

fn main() {
    println!("{}", min_eating_speed(vec![3, 6, 7, 11], 8)); // 期望 4
    println!("{}", min_eating_speed(vec![30, 11, 23, 4, 20], 5)); // 期望 30
    println!("{}", min_eating_speed(vec![30, 11, 23, 4, 20], 6)); // 期望 23
}', '二分', '中等', 103 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '爱吃香蕉的珂珂');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '排序数组中查找第一个和最后一个位置', '二分求目标值在数组中的起止下标', '题意：升序数组中找 target 第一次和最后一次出现的下标，不存在返回 [-1,-1]，要求 O(log n)。

两次二分：lower_bound(target) 找第一个大于等于 target 的位置，lower_bound(target+1) 减一得到最后一个等于 target 的位置。先检查第一个位置确实是 target，否则直接返回 [-1,-1]。时间 O(log n)，空间 O(1)。lower_bound 是二分边界处理的万能模板。', 'fn search_range(nums: Vec<i32>, target: i32) -> Vec<i32> {
    fn lower_bound(nums: &[i32], target: i32) -> i32 {
        let (mut lo, mut hi) = (0i32, nums.len() as i32);
        while lo < hi {
            let mid = (lo + hi) / 2;
            if nums[mid as usize] < target {
                lo = mid + 1;
            } else {
                hi = mid;
            }
        }
        lo
    }
    let first = lower_bound(&nums, target);
    if first == nums.len() as i32 || nums[first as usize] != target {
        return vec![-1, -1];
    }
    let last = lower_bound(&nums, target + 1) - 1;
    vec![first, last]
}

fn main() {
    println!("{:?}", search_range(vec![5, 7, 7, 8, 8, 10], 8)); // 期望 [3, 4]
    println!("{:?}", search_range(vec![5, 7, 7, 8, 8, 10], 6)); // 期望 [-1, -1]
    println!("{:?}", search_range(vec![], 0)); // 期望 [-1, -1]
}', '二分', '中等', 104 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '排序数组中查找第一个和最后一个位置');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '只出现一次的数字', '其余数都出现两次找出落单者', '题意：数组中除一个数字只出现一次外，其余每个数都恰好出现两次，找出那个落单的数，要求线性时间、常数空间。

异或运算三条性质：相同数异或为 0，0 与任何数异或等于其本身，且异或满足交换律与结合律。把所有数异或一遍，成对的全被抵消，剩下的就是只出现一次的数。时间 O(n)，空间 O(1)。', 'fn single_number(nums: Vec<i32>) -> i32 {
    nums.iter().fold(0, |acc, &x| acc ^ x)
}

fn main() {
    println!("{}", single_number(vec![2, 2, 1])); // 期望 1
    println!("{}", single_number(vec![4, 1, 2, 1, 2])); // 期望 4
    println!("{}", single_number(vec![1])); // 期望 1
}', '位运算', '简单', 105 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '只出现一次的数字');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '汉明距离', '求两整数二进制不同的位数', '题意：两个整数的汉明距离是它们二进制表示中对应位不同的位数，如 1（01）与 4（100）距离为 2。

先异或：x 与 y 异或结果的每个 1 位正好对应两数不同的位；再统计结果中 1 的个数。Rust 内置 count_ones 种群计数指令，一步完成统计。时间 O(1)（机器字长固定），空间 O(1)。', 'fn hamming_distance(x: i32, y: i32) -> i32 {
    (x ^ y).count_ones() as i32
}

fn main() {
    println!("{}", hamming_distance(1, 4)); // 期望 2
    println!("{}", hamming_distance(3, 1)); // 期望 1
    println!("{}", hamming_distance(0, 0)); // 期望 0
}', '位运算', '简单', 106 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '汉明距离');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '位1的个数', '统计整数二进制中 1 的个数', '题意：输入一个无符号整数，返回它二进制表示中 1 的个数（即汉明重量）。

Brian Kernighan 技巧：n & (n-1) 恰好消去 n 二进制最低位的那个 1，循环执行直到 n 为 0，执行次数就是 1 的个数。循环次数只与 1 的个数有关而非固定 32 次，比逐位检查更优。时间 O(1 的个数)，空间 O(1)。', 'fn hamming_weight(n: u32) -> i32 {
    let mut n = n;
    let mut count = 0;
    while n != 0 {
        n &= n - 1;
        count += 1;
    }
    count
}

fn main() {
    println!("{}", hamming_weight(11)); // 期望 3（1011）
    println!("{}", hamming_weight(128)); // 期望 1
    println!("{}", hamming_weight(4294967295)); // 期望 32
}', '位运算', '简单', 107 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '位1的个数');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '数字范围按位与', '求区间内所有数的按位与结果', '题意：给两个整数 left 和 right，求闭区间 [left,right] 内所有整数按位与的结果。

关键观察：区间内若某个二进制位在变化，按位与后该位必为 0，因此答案就是 left 与 right 的二进制公共前缀。不断同时右移直到两数相等，记录的移位次数就是公共后缀长度，最后左移回去即答案。时间 O(log n)，空间 O(1)。', 'fn range_bitwise_and(left: i32, right: i32) -> i32 {
    let mut shift = 0;
    let (mut l, mut r) = (left, right);
    while l < r {
        l >>= 1;
        r >>= 1;
        shift += 1;
    }
    l << shift
}

fn main() {
    println!("{}", range_bitwise_and(5, 7)); // 期望 4（101 & 110 & 111 = 100）
    println!("{}", range_bitwise_and(0, 0)); // 期望 0
    println!("{}", range_bitwise_and(1, 2147483647)); // 期望 0
}', '位运算', '中等', 108 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '数字范围按位与');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '快乐数', '判断平方和迭代最终能否到达 1', '题意：反复把一个正整数替换为其各位数字的平方和，最终能到达 1 的就是快乐数，否则陷入不含 1 的循环。

模拟迭代过程并用哈希集合记录出现过的数：到 1 返回 true，遇到重复说明进入环且环里没有 1，返回 false。可以证明所有不快乐数最终都进入 4 到 16 到 37 再到 4 的循环。空间可优化为快慢指针的 O(1)。时间复杂度与迭代步数同阶。', 'use std::collections::HashSet;

fn is_happy(n: i32) -> bool {
    let mut seen = HashSet::new();
    let mut n = n;
    while n != 1 && !seen.contains(&n) {
        seen.insert(n);
        let mut sum = 0;
        let mut x = n;
        while x > 0 {
            let d = x % 10;
            sum += d * d;
            x /= 10;
        }
        n = sum;
    }
    n == 1
}

fn main() {
    println!("{}", is_happy(19)); // 期望 true（19 到 82 到 68 到 100 到 1）
    println!("{}", is_happy(2)); // 期望 false
    println!("{}", is_happy(7)); // 期望 true
}', '数学', '简单', 109 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '快乐数');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '罗马数字转整数', '将罗马数字字符串转成整数', '题意：把罗马数字字符串转成整数，如 III 是 3、IV 是 4、MCMXCIV 是 1994。

规则：一般情况下小值符号在大值右边时直接累加；若当前符号的值小于右边符号的值，说明是减法组合（如 IV、IX、XL），就减去当前值。从左到右扫描一次即可，无需特判所有组合。时间 O(n)，空间 O(1)。', 'use std::collections::HashMap;

fn roman_to_int(s: &str) -> i32 {
    let map: HashMap<char, i32> = [(''I'', 1), (''V'', 5), (''X'', 10), (''L'', 50), (''C'', 100), (''D'', 500), (''M'', 1000)]
        .iter()
        .cloned()
        .collect();
    let vals: Vec<i32> = s.chars().map(|c| map[&c]).collect();
    let mut total = 0;
    for i in 0..vals.len() {
        if i + 1 < vals.len() && vals[i] < vals[i + 1] {
            total -= vals[i];
        } else {
            total += vals[i];
        }
    }
    total
}

fn main() {
    println!("{}", roman_to_int("III")); // 期望 3
    println!("{}", roman_to_int("IV")); // 期望 4
    println!("{}", roman_to_int("MCMXCIV")); // 期望 1994
}', '数学', '简单', 110 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '罗马数字转整数');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', 'LRU缓存', '实现最近最少使用缓存淘汰策略', '题意：设计 LRU 缓存，get 与 put 都要求 O(1)，容量满时淘汰最久未使用的项。

标准解法是哈希表加双向链表：哈希表 O(1) 定位节点，链表维护使用顺序，头插头删均 O(1)。这里用哈希表加 VecDeque 记录使用顺序演示同样的淘汰语义（retain 为 O(n)，工程中应换双向链表或 lru crate），put 已存在的键时更新值并刷新热度。

Rust 手写双向链表需要 Rc<RefCell> 或裸指针，面试说清思路、工程用成熟实现即可。', 'use std::collections::{HashMap, VecDeque};

struct LruCache {
    cap: usize,
    map: HashMap<i32, i32>,
    order: VecDeque<i32>,
}

impl LruCache {
    fn new(cap: usize) -> Self {
        LruCache { cap, map: HashMap::new(), order: VecDeque::new() }
    }
    fn get(&mut self, key: i32) -> i32 {
        if let Some(&v) = self.map.get(&key) {
            self.order.retain(|&k| k != key);
            self.order.push_back(key);
            v
        } else {
            -1
        }
    }
    fn put(&mut self, key: i32, value: i32) {
        if self.map.contains_key(&key) {
            self.map.insert(key, value);
            self.order.retain(|&k| k != key);
            self.order.push_back(key);
            return;
        }
        if self.map.len() == self.cap {
            let old = self.order.pop_front().unwrap();
            self.map.remove(&old);
        }
        self.map.insert(key, value);
        self.order.push_back(key);
    }
}

fn main() {
    let mut c = LruCache::new(2);
    c.put(1, 1);
    c.put(2, 2);
    println!("{}", c.get(1)); // 期望 1
    c.put(3, 3); // 淘汰最久未用的 2
    println!("{}", c.get(2)); // 期望 -1
    c.put(4, 4); // 淘汰 1
    println!("{}", c.get(1)); // 期望 -1
    println!("{}", c.get(3)); // 期望 3
    println!("{}", c.get(4)); // 期望 4

    let mut c2 = LruCache::new(2);
    c2.put(1, 1);
    c2.put(1, 10);
    c2.put(2, 2);
    println!("{}", c2.get(1)); // 期望 10
}', '设计', '困难', 111 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = 'LRU缓存');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'code', '最小栈', '实现 O(1) 取最小值的栈', '题意：设计一个栈，使 push、pop、top 和获取最小值的 getMin 操作都为 O(1)。

辅助栈法：主栈正常存数据；辅助栈 mins 与主栈等长，其栈顶始终是当前主栈的最小值。push 时把「新元素与旧最小值的较小者」压入辅助栈，pop 时两栈同步弹出，保证任意时刻 mins 栈顶有效。所有操作 O(1)，空间 O(n)。', 'struct MinStack {
    stack: Vec<i32>,
    mins: Vec<i32>,
}

impl MinStack {
    fn new() -> Self {
        MinStack { stack: vec![], mins: vec![] }
    }
    fn push(&mut self, x: i32) {
        let m = self.mins.last().copied().unwrap_or(i32::MAX).min(x);
        self.mins.push(m);
        self.stack.push(x);
    }
    fn pop(&mut self) {
        self.stack.pop();
        self.mins.pop();
    }
    fn top(&self) -> i32 {
        *self.stack.last().unwrap()
    }
    fn get_min(&self) -> i32 {
        *self.mins.last().unwrap()
    }
}

fn main() {
    let mut s = MinStack::new();
    s.push(-2);
    s.push(0);
    s.push(-3);
    println!("{}", s.get_min()); // 期望 -3
    s.pop();
    println!("{}", s.top()); // 期望 0
    println!("{}", s.get_min()); // 期望 -2

    let mut s2 = MinStack::new();
    s2.push(5);
    s2.push(5);
    s2.pop();
    println!("{}", s2.get_min()); // 期望 5
}', '设计', '简单', 112 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'code' AND title = '最小栈');
