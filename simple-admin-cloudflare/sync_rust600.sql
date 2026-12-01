INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '所有权移动 Move', '赋值传参默认移动所有权，原变量即刻失效', '在 Rust 中，赋值语句、函数传参、闭包捕获对大多数类型执行移动（Move）：所有权从原变量转移到新位置，原变量立即失效，再使用会报 E0382 错误。移动只复制栈上的指针、长度、容量等元数据，堆数据不发生拷贝，因此开销极小。

实现 Copy trait 的类型（如 i32、bool、char）是例外，赋值时按位复制而非移动。想强制复制可以显式调用 clone，但那是深拷贝，成本完全不同。

移动语义让 Rust 在编译期就杜绝了双重释放与悬垂指针，无需运行时垃圾回收。', 'fn main() {
    let s1 = String::from("hello");
    let s2 = s1;
    println!("s2 = {s2}");
    let v1 = vec![1, 2, 3];
    let v2 = v1;
    println!("v2 = {v2:?}, 长度 = {}", v2.len());
}', '所有权', '', 15 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '所有权移动 Move');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Copy 栈上复制语义', 'Copy 类型赋值按位复制，新旧变量都有效', '实现了 Copy trait 的类型在赋值、传参时执行按位复制，新旧绑定同时有效。整型、浮点、bool、char、以及元素全为 Copy 的数组与元组都实现了 Copy；不可变引用 &T 也是 Copy。

一个类型要实现 Copy，其所有字段必须都是 Copy，且不能实现 Drop。String、Vec<T> 因持有堆资源被排除在外。Copy 是 Clone 的子 trait，编译器自动为 Copy 类型提供浅拷贝语义的 clone。

是否 Copy 影响 API 设计：Copy 类型传值零心理负担，非 Copy 类型则优先考虑借用。', 'fn main() {
    let a: i32 = 42;
    let b = a;
    println!("a = {a}, b = {b}");

    let t = (1, true, ''x'');
    let u = t;
    println!("t 仍可用: {t:?}, u = {u:?}");

    let r = &a;
    let s = r;
    println!("r 与 s 都是引用: {} {}", *r, *s);
}', '所有权', '', 16 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Copy 栈上复制语义');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Clone 显式深拷贝', 'clone 显式深拷贝堆数据，成本清晰可见', 'Clone trait 定义了 clone() 与 clone_from() 两个方法：前者返回新实例，后者复用已有内存写入新值。String、Vec、HashMap 的 clone 会分配新堆缓冲区并逐元素复制，是真正意义的深拷贝。

与隐式发生的 Copy 不同，clone 是必须写出来的方法调用，因此阅读代码时能一眼看出哪里发生了可能昂贵的分配。这是 Rust 刻意的设计：昂贵操作显式化。

Clone 可以派生：#[derive(Clone)] 要求所有字段实现 Clone。clone_from 的默认实现是 *self = source.clone()，可以覆写以复用缓冲区减少分配。', '', '所有权', '', 17 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Clone 显式深拷贝');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Copy 与 Clone 派生规则', '派生条件：字段全 Copy 且未实现 Drop', '#[derive(Clone)] 要求结构体的每个字段都实现 Clone，派生出的 clone 逐字段克隆。#[derive(Copy)] 条件更苛刻：所有字段都是 Copy，且该类型自身没有实现 Drop trait，二者缺一不可。

Copy 在语义上是 Clone 的标记子 trait（trait Copy: Clone），表示复制就是简单按位拷贝。若类型需要自定义 clone 逻辑（如引用计数），就不要派生 Copy。

常见误区是以为加了 #[derive(Clone)] 就能 Copy。对小而纯值的类型（坐标、颜色、ID）两者都派生是惯用做法。', '', '所有权', '', 18 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Copy 与 Clone 派生规则');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '函数传参与所有权', '传值移动、传引用借用，三种传参方式', '函数参数是所有权转移的高发区：按值传参（s: String）把所有权移进函数，函数结束后值被 drop；传不可变引用（s: &String）只是借用，调用方仍拥有所有权；传可变引用（s: &mut String）允许函数修改但同样不夺取所有权。

需要消费值时才用按值传参，只读就用 &T，要修改就用 &mut T。传引用还能避免堆数据的重复分配。

Rust 不做隐式复制，每次传参的所有权去向都写在签名里，这让资源流向一目了然。', 'fn consume(s: String) -> usize {
    s.len()
}

fn inspect(s: &String) {
    println!("借用查看: {s}");
}

fn grow(s: &mut String) {
    s.push_str("!");
}

fn main() {
    let mut name = String::from("rust");
    inspect(&name);
    grow(&mut name);
    let n = consume(name);
    println!("长度 {n}");
}', '所有权', '', 19 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '函数传参与所有权');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '返回值转移所有权', '返回值把所有权交还调用者', '函数返回 String、Vec 等非 Copy 类型时，所有权从被调函数移交给调用者，这是 Rust 中归还数据的标准方式，例如 let s = make_string();。相比 C 中返回堆指针需要约定谁来 free，Rust 的所有权转移由类型系统强制，不可能出现责任不清。

反过来，返回局部变量的引用是编译错误（E0106/E0515），因为函数结束后局部变量即被销毁，引用必然悬垂。

需要输出多个值时，返回元组 (A, B) 或结构体即可，每个字段的所有权都随返回值一起转移。', '', '所有权', '', 20 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '返回值转移所有权');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '部分移动 Partial Move', '结构体字段可单独移出，其余仍可用', '对结构体按字段解构或访问时，可以只移动其中一个字段，这称为部分移动（partial move）。被移走的字段失效，其余字段仍然可用，但不能再把整个结构体当作一个整体使用或移动。

部分移动同样适用于元组和模式匹配：let Foo { a, .. } = foo 只取出 a。对实现了 Drop 的类型，部分移动被禁止，因为 drop 需要完整的值。

元组结构体的字段也能按下标单独移动，规则一致。', 'struct Pair {
    first: String,
    second: String,
}

fn main() {
    let p = Pair {
        first: String::from("左"),
        second: String::from("右"),
    };
    let f = p.first;
    println!("取出: {f}");
    println!("second 仍可用: {}", p.second);

    let (a, b) = (String::from("甲"), String::from("乙"));
    let x = a;
    println!("{x} 与 {}", b);
}', '所有权', '', 21 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '部分移动 Partial Move');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Drop trait 析构函数', 'Drop 在值离开作用域时自动执行清理', 'Drop trait 只有一个方法 drop(&mut self)，当值离开作用域时由编译器自动调用，用于释放文件句柄、锁、网络连接等资源，相当于 RAII 的析构函数。标准库的 String、File、MutexGuard 都依赖它。

drop 方法不能被手动显式调用（会报 E0040），想提前释放要用 std::mem::drop 函数。实现了 Drop 的类型不能同时实现 Copy。

析构发生在 panic 展开过程中也会执行，这正是 Rust 异常安全的基础。', 'struct Guard {
    name: &''static str,
}

impl Drop for Guard {
    fn drop(&mut self) {
        println!("{} 被清理", self.name);
    }
}

fn main() {
    let _a = Guard { name: "A" };
    let _b = Guard { name: "B" };
    println!("作用域结束，准备析构");
}', '所有权', '', 22 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Drop trait 析构函数');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '析构顺序规则', '局部变量逆序析构，结构体字段按声明顺序', '局部变量按声明的逆序 drop：后声明的先析构，这保证了依赖关系安全（后建的资源可能依赖先建的）。函数参数与局部变量一样参与逆序规则。

结构体自身的字段则按声明顺序依次 drop，与局部变量相反。元组按元素顺序，数组与 Vec 按元素从头到尾。

记住两条规则：局部变量后进先出，结构体字段先进先出。需要精确控制释放顺序时，可用 std::mem::drop 或拆分作用域。', 'struct Field(&''static str);

impl Drop for Field {
    fn drop(&mut self) {
        println!("字段 {} 析构", self.0);
    }
}

struct Both {
    first: Field,
    second: Field,
}

fn main() {
    let _x = Field("局部1");
    let _y = Field("局部2");
    let _b = Both {
        first: Field("结构体A"),
        second: Field("结构体B"),
    };
    println!("main 结束前");
}', '所有权', '', 23 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '析构顺序规则');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'mem::drop 提前释放', 'std::mem::drop 通过移动提前结束所有权', 'std::mem::drop 是一个普通函数，签名为 fn drop<T>(_x: T)，它按值取得所有权然后什么也不做，函数返回时参数被自动析构。于是调用 mem::drop(x) 就等效于把 x 的所有权移走并立刻释放。

典型用途是提前释放锁（MutexGuard）或文件句柄，缩小资源占用窗口，而无需引入额外的作用域块。它也可以结束一个借用所依附的值的生命周期。

对 Copy 类型调用 mem::drop 只会复制一份再丢弃，原变量仍然可用，通常没有意义。', 'use std::mem;

fn main() {
    let v = vec![1, 2, 3, 4];
    let total: i32 = v.iter().sum();
    println!("总和 {total}");
    mem::drop(v);
    println!("v 已提前释放");
    let n = 5;
    mem::drop(n);
    println!("n 是 Copy 类型，仍然可用: {n}");
}', '所有权', '', 24 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'mem::drop 提前释放');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '借用规则三条', '引用必须有效，读写不可同时存在', '借用检查器执行三条核心规则：第一，在任意时刻，一个值要么有任意多个不可变引用 &T，要么只有一个可变引用 &mut T，二者不能共存；第二，可变引用必须是独占的；第三，引用在其生命周期内必须始终指向有效数据，不能悬垂。

这些规则在编译期消除了数据竞争、迭代器失效和悬垂指针整类 bug，代价是有时需要重新组织代码。

规则约束的是同时活跃的引用集合，而不是引用的数量本身。', 'fn main() {
    let mut v = vec![1, 2, 3];
    let r1 = &v;
    let r2 = &v;
    println!("共享借用: {r1:?} {r2:?}");
    let r3 = &mut v;
    r3.push(4);
    println!("独占借用后: {r3:?}");
    println!("v 恢复可用: {v:?}");
}', '所有权', '', 25 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '借用规则三条');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '可变借用独占性', '同一时刻只允许一个可变引用存在', '&mut T 的独占性意味着：只要一个可变引用存活，就不能再创建任何其他引用（无论可变还是不可变），被借用的原变量也必须暂停使用。这从类型系统层面保证了写操作不会与任何读写并发冲突。

独占性带来的收益巨大：编译器可以放心优化，迭代器不会在遍历中被 push 导致的扩容悄悄失效，多线程下 &mut T 天然满足数据竞争自由（配合 Send）。

需要多处同时修改的场景，应改用索引、split_at_mut、Cell/RefCell 或锁，而不是绕过借用规则。', '', '所有权', '', 26 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '可变借用独占性');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'NLL 非词法生命周期', '借用存活到最后一次使用，而非作用域末尾', '非词法生命周期（Non-Lexical Lifetimes，NLL）自 Rust 2018 起成为默认行为：借用的存活区间从创建算到对该引用的最后一次使用，而不是词法作用域的右花括号。因此两段借用只要使用时间不重叠，就互不冲突。

经典例子：先 let r = &v 读取，最后一次使用 r 之后再 let m = &mut v，在旧规则下会报错，NLL 下合法。

NLL 还改进了条件分支中借用的合并分析。理解 NLL 的关键是把借用看作一段区间而非一个点。', 'fn main() {
    let mut v = vec![1, 2, 3];
    let first = &v[0];
    println!("第一次读取: {first}");
    let last = &mut v[2];
    *last += 10;
    println!("v = {v:?}");
    let x = v[0];
    let y = v[1];
    if x > 0 {
        let z = &mut v;
        z.push(x + y);
    }
    println!("最终 v = {v:?}");
}', '进阶', '', 27 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'NLL 非词法生命周期');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'reborrow 再借用', '&mut 可临时再借出生命周期更短的子借用', '再借用（reborrow）指从一个可变引用临时派生出新的引用：&mut *r 得到生命周期更短的可变借用，&*r 得到只读借用。再借用期间，原来的 &mut 被冻结，直到子借用结束才恢复使用。

调用接受 &mut T 参数的函数时，编译器会自动执行再借用，所以同一个 &mut 可以连续传给多个函数。

再借用也可用于把大结构体的某个字段借出去：let f = &mut s.field，原引用在 f 存活期间不可整体使用。', 'fn add_one(x: &mut i32) {
    *x += 1;
}

fn double(x: &mut i32) {
    *x *= 2;
}

fn main() {
    let mut n = 5;
    let r = &mut n;
    add_one(r);
    double(r);
    let inner: &mut i32 = &mut *r;
    *inner += 100;
    let read_only: &i32 = &*r;
    println!("r 指向 {read_only}");
    println!("n = {n}");
}', '进阶', '', 28 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'reborrow 再借用');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '悬垂引用预防', '生命周期检查在编译期拦截悬垂引用', '悬垂引用（dangling reference）指向已被释放的内存，是 C/C++ 中崩溃与漏洞的重灾区。Rust 借用检查器通过生命周期分析，保证任何引用的存活区间都不超过其指向数据的存活区间，从编译期根除悬垂。

典型被拦截的写法包括：返回指向局部变量的引用（E0515）、让引用比数据活得更久（E0597）、在容器扩容后继续使用旧元素引用。

如果实在需要先声明后填充，可以用 Option 占位，或调整声明顺序让数据先于引用创建。', '', '所有权', '', 29 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '悬垂引用预防');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '切片 &[T] 的本质', '切片是指向连续内存的胖指针视图', '切片 &[T] 是一个胖指针，内部包含指向连续元素的指针和元素个数两个字段，因此 size_of::<&[T]>() 是两个字（64 位平台 16 字节）。它不拥有数据，只是对数组、Vec 或字符串底层字节的借用视图。

通过 v[..]、v[a..b]、v[..n]、v[n..] 等范围语法创建切片，&v[..] 会把整个 Vec 变为切片。切片的长度在运行时才确定，属于动态尺寸类型（DST）。

切片以轻量借用避免了传整个 Vec 的所有权转移，是函数参数的最佳形态之一。', 'fn sum(slice: &[i32]) -> i32 {
    slice.iter().sum()
}

fn main() {
    let arr = [1, 2, 3, 4, 5];
    let v = vec![10, 20, 30, 40];
    println!("数组切片和: {}", sum(&arr[..]));
    println!("Vec 切片和: {}", sum(&v[1..3]));
    let s = &v[..];
    println!("len = {}, first = {:?}", s.len(), s.first());
}', '核心', '', 30 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '切片 &[T] 的本质');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '&str 字符串切片', '&str 是 UTF-8 字节序列的借用视图', '&str 本质是对 str 类型的切片引用，str 代表一段保证为合法 UTF-8 的字节序列。它是胖指针：包含数据指针与字节长度。字符串字面量的类型就是 &''static str，直接指向二进制中的静态数据。

String 拥有堆上的 UTF-8 缓冲区，&String 可以通过 Deref 自动转成 &str，所以函数参数写 &str 最通用——String 和字面量都能传。

str 是 DST，不能按值存放，只能以 &str、Box<str>、Rc<str> 等指针形式存在。', '', '核心', '', 31 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '&str 字符串切片');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '可变切片 &mut [T]', '独占修改连续区间，可拆分互不重叠两段', '&mut [T] 是对连续元素的可变借用，可以修改元素但不能改变长度。常用方法包括 fill、swap、reverse、sort、split_at_mut、chunks_mut。

split_at_mut(mid) 把切片分成互不重叠的两段可变借用，是绕过同时只能有一个 &mut 限制的官方手段，因为编译器能证明两半不相交。

Vec::as_mut_slice 或 &mut v[..] 都能从 Vec 得到可变切片；数组同理。', 'fn normalize(data: &mut [f64]) {
    if let Some(max) = data.iter().cloned().reduce(f64::max) {
        if max != 0.0 {
            for x in data.iter_mut() {
                *x /= max;
            }
        }
    }
}

fn main() {
    let mut scores = [3.0, 9.0, 6.0];
    normalize(&mut scores);
    println!("归一化: {scores:?}");
    let mut v = vec![1, 2, 3, 4];
    let (left, right) = v.split_at_mut(2);
    left[0] = 100;
    right[0] = 200;
    println!("v = {v:?}");
}', '核心', '', 32 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '可变切片 &mut [T]');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'String 堆分配字符串', 'String 是拥有所有权的可增长 UTF-8 缓冲', 'String 是堆分配的 UTF-8 字符串，内部由 Vec<u8> 加长度容量组成，保证内容永远是合法 UTF-8。创建方式有 String::new()、String::from("...")、"...".to_string()、format!(...)。

追加用 push_str(&str) 或 push(char)；len() 返回字节数，chars().count() 才是字符数。String 实现了 Deref<Target = str>，因此可以调用所有 str 方法。

String 实现了 Add<&str>，用 + 拼接时会移动左侧 String，这是常见的坑。', 'fn main() {
    let mut s = String::new();
    s.push_str("你好");
    s.push(''，'');
    s.push_str("Rust");
    println!("{s}");
    println!("字节数 {}，字符数 {}", s.len(), s.chars().count());
    println!("容量 {}", s.capacity());
    let hello = String::from("hello");
    let world = String::from(" world");
    let joined = hello + &world;
    println!("{joined}");
}', '核心', '', 33 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'String 堆分配字符串');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'String 与 &str 互转', '借用得 &str，分配得 String', '从 String 得到 &str 几乎零成本：&s、s.as_str()、或 s.as_ref() 都行，它们只是创建一个视图。从 &str 得到 String 必须分配堆内存并复制字节：String::from(s)、s.to_string()、s.to_owned() 效果相同。

&s[..] 得到的是 &str 切片；String::into_bytes 可以消费 String 得到 Vec<u8>，反之 String::from_utf8 把 Vec<u8> 校验后转回 String，返回 Result。

函数参数优先 &str，返回值在需要所有权时返回 String。', 'fn shout(s: &str) -> String {
    s.to_uppercase()
}

fn main() {
    let owned = String::from("rust");
    let view: &str = &owned;
    println!("视图: {view}");
    let back: String = view.to_string();
    println!("还原: {back}");
    println!("shout: {}", shout(&owned));
    let literal = "静态";
    let owned2 = literal.to_owned();
    println!("owned2 = {owned2}, literal 仍可用 = {literal}");
}', '核心', '', 34 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'String 与 &str 互转');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'OsString 与 OsStr', 'OsString 承载操作系统原生字符串', '文件路径、环境变量、命令行参数在操作系统层面不保证是 UTF-8：Unix 允许任意字节，Windows 用 UTF-16。std::ffi::OsString 与 OsStr 就是为此设计的原生字符串类型。

OsString 对应 String（拥有所有权），OsStr 对应 str（借用视图）。转换：to_str() 返回 Option<&str>，to_string_lossy() 把无效字符替换为 U+FFFD，into_string() 返回 Result。

env::args() 遇到非法 Unicode 会 panic，需要容忍时用 env::args_os()。', '', '核心', '', 35 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'OsString 与 OsStr');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Path 与 PathBuf', 'Path 家族负责跨平台路径操作', 'std::path::Path 是借用形式（类似 str），PathBuf 是拥有所有权的版本（类似 String），二者都建立在 OsStr 之上，因此能处理非 UTF-8 路径。

常用操作：join 拼接路径段、parent 取父目录、file_name 取文件名、file_stem 取去扩展名的主名、extension 取扩展名、exists/is_file/is_dir 查询状态。

Path::new 可以从字符串创建；display() 用于安全打印（替换非法字符）。路径拼接用 join 而非手写斜杠，保证跨平台。', 'use std::path::{Path, PathBuf};

fn main() {
    let mut p = PathBuf::from("data");
    p.push("logs");
    p.push("app.txt");
    println!("完整路径: {}", p.display());
    let path = Path::new("data/logs/app.txt");
    println!("父目录: {:?}", path.parent());
    println!("文件名: {:?}", path.file_name());
    println!("主名: {:?}", path.file_stem());
    println!("扩展名: {:?}", path.extension());
    let alt = path.with_extension("log");
    println!("换扩展名: {}", alt.display());
}', '核心', '', 36 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Path 与 PathBuf');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'UTF-8 编码本质', 'Rust 字符串保证 UTF-8，长度按字节计', 'Rust 的 String 与 str 强制保证内容为合法 UTF-8，非法字节序列在编译期或运行期校验时被拒绝（String::from_utf8 返回 Result）。UTF-8 是变长编码：ASCII 占 1 字节，中文通常 3 字节，emoji 可达 4 字节。

因此 s.len() 返回的是字节数而非字符数，"中".len() 是 3。char 类型是 Unicode 标量值（4 字节），但一个字符在字符串中可能占 1 到 4 字节。

按字节下标切片必须落在字符边界上，否则会 panic，可用 is_char_boundary 检查。', 'fn main() {
    let s = String::from("héllo 世界");
    println!("字节数: {}", s.len());
    println!("字符数: {}", s.chars().count());
    println!("下标 2 是否字符边界: {}", s.is_char_boundary(2));
    let h = &s[0..1];
    println!("首字节切片: {h}");
    for b in s.bytes().take(5) {
        print!("{b} ");
    }
    println!();
}', '核心', '', 37 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'UTF-8 编码本质');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'chars 与 bytes 迭代', 'bytes 逐字节，chars 解码为 Unicode 标量', 'str::bytes() 返回逐字节的 u8 迭代器，零解码成本，适合协议解析等只关心字节的场景；str::chars() 返回解码后的 char 迭代器，正确处理变长编码；char_indices() 同时给出每个 char 的字节偏移，适合定位切片位置。

chars().count() 是 O(n) 操作，大字符串频繁统计要考虑缓存。bytes 与 chars 都不能给出 grapheme（用户感知字符），那需要第三方 crate unicode-segmentation。

rev() 可以反转 chars 迭代器，实现按字符反转字符串。', 'fn main() {
    let s = "aé中";
    for b in s.bytes() {
        print!("{b} ");
    }
    println!();
    for c in s.chars() {
        print!("{c} ");
    }
    println!();
    for (i, c) in s.char_indices() {
        println!("字节偏移 {i}: {c}");
    }
    let reversed: String = s.chars().rev().collect();
    println!("反转: {reversed}");
}', '核心', '', 38 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'chars 与 bytes 迭代');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '字符串索引限制', '为什么 s[0] 不能编译', 'Rust 禁止对 String/str 使用整数下标（s[0] 编译错误），因为字符串是变长字节序列：下标到底指字节、char 还是 grapheme？三者结果不同，语义含糊，且字节索引 O(1) 而字符索引 O(n)，代价差异大。

正确姿势：按字节切片用 &s[0..4]（必须在字符边界）；按 char 取第 n 个用 s.chars().nth(n)（返回 Option<char>）；按字节范围安全取值用 s.get(0..4)（返回 Option<&str>，越界或边界不合法返回 None 而非 panic）。

性能敏感的查找应优先使用 bytes() 与 windows()。', '', '核心', '', 39 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '字符串索引限制');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '字符串拼接方式', '加号、push_str、format 等拼接手段', '字符串拼接有六种常见方式：String + &str（移动左侧 String）；push_str/push 原地追加，效率最高；format! 生成新 String，适合插值；vec.join(分隔符) 连接切片；concat() 无分隔连接；迭代器 collect::<String>() 聚合。

+ 运算符要求左侧是 String 且被移动，链式 a + b + c 会反复重新分配，热路径应避免。

追求极限性能时用 String::with_capacity 预分配再 push_str，或直接用 write! 宏写入 String（需 use std::fmt::Write）。', 'fn main() {
    let a = String::from("Hello");
    let b = a + ", ";
    let c = b + "Rust";
    println!("{c}");
    let mut s = String::with_capacity(32);
    s.push_str("甲");
    s.push(''、'');
    s.push_str("乙");
    println!("{s}");
    let parts = vec!["x", "y", "z"];
    println!("{}", parts.join("-"));
    let collected: String = ["a", "b", "c"].concat();
    println!("{collected}");
    let f = format!("{c} 与 {s}");
    println!("{f}");
}', '入门', '', 40 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '字符串拼接方式');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'format! 格式化宏', 'format! 生成 String 的格式化宏家族', 'format! 把格式化结果生成为 String；println!/eprintln!/write!/format_args! 共享同一套占位符语法。{} 调用 Display，{:?} 调用 Debug，{:#?} 美化输出，{:>8} 右对齐宽度 8，{:.3} 保留三位小数，{:04} 补零，{:x}/{:b} 十六进制/二进制。

参数可以按位置 {0}、按名称 {name}（自动捕获同名变量）引用，width$ 语法支持动态宽度。

格式化在编译期检查参数个数与类型，不匹配直接编译失败。', 'fn main() {
    let name = "Rust";
    let version = 1.85;
    println!("{name} 版本 {version}");
    println!("{0} 与 {0} 重复引用", name);
    println!("pi = {:.4}", std::f64::consts::PI);
    println!("右对齐 [{:>8}]", 42);
    println!("左对齐 [{:<8}]", 42);
    println!("补零 [{:05}]", 42);
    println!("十六进制 {:x} 二进制 {:b}", 255, 5);
    let v = vec![1, 2, 3];
    println!("调试 {:?} 美化 {:#?}", v, v);
}', '核心', '', 41 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'format! 格式化宏');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'format_args! 底层机制', '格式化宏的底层展开产物', 'println!("{}", x) 在宏展开后变成对 std::fmt::Arguments 的构造，核心宏是 format_args!。它把格式串解析为字面量片段与参数占位，参数以引用形式打包（因此不会移动值），最终交给 fmt::write 逐段渲染。

因为 Arguments 内部持有对参数的借用且生命周期极短，标准库刻意让它难以被存储或跨语句传递，防止悬垂。

write!(w, ...) 与 writeln! 把同样的机制接到任何实现 fmt::Write 或 io::Write 的目标上，避免中间 String 分配。', '', '进阶', '', 42 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'format_args! 底层机制');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '生命周期注解语法', '用 ''a 标注引用存活区间的关系', '生命周期注解形如 &''a T、&''a mut T，''a 是开发者起的名字，用尖括号在函数签名上声明：fn longest<''a>(x: &''a str, y: &''a str) -> &''a str。注解不改变任何运行时行为，只是向编译器描述这些引用之间的存活关系。

返回值上的 ''a 表示返回引用的存活期不超过参数中最短的那个。标注后借用检查器就能验证调用点的用法是否合法。

静态数据用 &''static str；结构体持有引用时同样要声明 struct S<''a> { r: &''a str }。', 'fn longest<''a>(x: &''a str, y: &''a str) -> &''a str {
    if x.len() >= y.len() {
        x
    } else {
        y
    }
}

fn main() {
    let s1 = String::from("long string");
    let result;
    {
        let s2 = String::from("xyz");
        result = longest(s1.as_str(), s2.as_str());
        println!("较长者: {result}");
    }
    println!("s1 仍存活: {s1}");
}', '所有权', '', 43 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '生命周期注解语法');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '生命周期省略三规则', '三条规则让常见签名免写生命周期', '生命周期省略规则一：每个引用形参各自获得独立的生命周期参数，fn f(x: &str, y: &str) 等价于 fn f<''a, ''b>(x: &''a str, y: &''b str)。

规则二：如果恰好只有一个输入生命周期，它被赋给所有输出引用，fn f(x: &str) -> &str 无需标注。规则三：方法中若存在 &self 或 &mut self，则 self 的生命周期被赋给所有输出引用。

三条规则按顺序套用，仍无法确定输出生命周期时才需要手动标注，否则编译器报 E0106。', 'fn first_word(s: &str) -> &str {
    match s.find('' '') {
        Some(i) => &s[..i],
        None => s,
    }
}

struct Parser {
    content: String,
}

impl Parser {
    fn head(&self) -> &str {
        self.content.get(..3).unwrap_or(&self.content)
    }
}

fn main() {
    let s = String::from("hello world");
    println!("首词: {}", first_word(&s));
    let p = Parser { content: String::from("abcdef") };
    println!("头部: {}", p.head());
}', '所有权', '', 44 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '生命周期省略三规则');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '结构体中的生命周期', '持有引用的结构体必须声明生命周期', '结构体只要包含引用字段，就必须在类型名后声明生命周期参数：struct Excerpt<''a> { part: &''a str }。这个 ''a 约束了：任何 Excerpt 实例的存活时间都不能超过它借用的字符串。

impl 块也要对应写 impl<''a> Excerpt<''a>，方法与泛型一样使用这个参数。

持有引用的结构体常用来做零拷贝解析器、视图对象。若不想被生命周期传染，可改为持有 String 等拥有所有权的字段，或用 Cow<str> 兼顾两者。', 'struct Excerpt<''a> {
    part: &''a str,
}

impl<''a> Excerpt<''a> {
    fn announce(&self) -> &str {
        self.part
    }
}

fn main() {
    let novel = String::from("第一章。 很久很久以前……");
    let first = novel.split(''。'').next().unwrap_or("");
    let excerpt = Excerpt { part: first };
    println!("摘录: {}", excerpt.announce());
    println!("长度: {}", excerpt.part.len());
}', '所有权', '', 45 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '结构体中的生命周期');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '''static 生命周期', '''static 表示贯穿整个程序的生命周期', '''static 是最长的生命周期，表示数据存活整个程序运行期。字符串字面量的类型是 &''static str，它们被编译进二进制；用 static 关键字声明的全局变量也是 ''static。

泛型约束 T: ''static 常被误解：它不是说 T 活得永久，而是说 T 不包含任何短于 ''static 的引用（即 T 可以安全地被 move 进线程或长期保存）。i32、String 都满足 T: ''static，&''a i32 不满足。

Box::leak 可以把堆数据泄漏成 &''static mut T，用于一次性全局初始化。', 'static GREETING: &str = "全局问候";

fn static_str() -> &''static str {
    "字面量也是 ''static"
}

fn require_static<T: ''static>(x: T) -> T {
    x
}

fn main() {
    println!("{GREETING}");
    println!("{}", static_str());
    let s = require_static(String::from("String 满足 ''static 约束"));
    println!("{s}");
    let leaked: &''static mut Vec<i32> = Box::leak(Box::new(vec![1, 2, 3]));
    leaked.push(4);
    println!("泄漏的静态: {leaked:?}");
}', '所有权', '', 46 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '''static 生命周期');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '多生命周期参数', '不同输入可用各自独立的生命周期', '当函数有多个引用参数且返回值只与其中一个相关时，应为它们声明不同的生命周期：fn pick<''a, ''b>(first: &''a str, _second: &''b str) -> &''a str。这样返回值只受 first 约束，second 可以随意短暂。

若全部参数共用一个 ''a，等于要求所有引用活得一样久，会不必要地限制调用方。

反过来，若返回值可能来自任一输入（如 longest），就必须共用一个生命周期，表示输出不超过所有输入中较短者。', 'fn pick<''a, ''b>(first: &''a str, second: &''b str) -> &''a str {
    println!("忽略 second: {second}");
    first
}

fn main() {
    let s1 = String::from("甲");
    let r;
    {
        let s2 = String::from("乙");
        r = pick(&s1, &s2);
    }
    println!("r 只依赖 s1: {r}");
}', '所有权', '', 47 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '多生命周期参数');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '生命周期 outlives 约束', '''a: ''b 读作 ''a 不短于 ''b', '生命周期约束 ''a: ''b 读作 "''a outlives ''b"，即 ''a 至少和 ''b 一样长。它常出现在函数签名：fn f<''a: ''b, ''b>(x: &''a str) -> &''b str 表示可以把长生命周期的引用缩短使用。

形式 T: ''a 是另一种约束，表示类型 T 内部所有引用的寿命都不短于 ''a，常用于 struct Foo<''a, T: ''a>。

约束让编译器能验证跨结构体的借用关系，例如一个结构体同时持有 &''a str 与嵌套引用时，需要声明它们之间的 outlives 关系才能通过检查。', '', '进阶', '', 48 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '生命周期 outlives 约束');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '生命周期子类型', '长生命周期可当作短生命周期使用', '生命周期之间存在子类型关系：若 ''long: ''short（''long 比 ''short 长），则 &''long T 是 &''short T 的子类型，可以安全地用在任何期望较短引用的地方。这就是子类型多态（subtyping）在生命周期上的体现。

实际效果：一个指向全局常量的 &''static str 可以传给任何期望 &str 的函数；局部变量借出的引用也能满足更短的需求。

但逆方向不成立——短引用不能当长引用用，这正是返回局部引用被拒绝的理论解释。', '', '进阶', '', 49 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '生命周期子类型');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '协变与逆变概念', '泛型对子类型的继承方向规则', '协变（covariant）：若 Cat 是 Animal 的子类型，则 F<Cat> 是 F<Animal> 的子类型。&T 对 T 协变、对所有生命周期协变，所以 &''static str 可当 &''a str 用。

逆变（contravariant）方向相反，函数参数的输入位置是逆变的。不变（invariant）则完全不允许替换：&mut T 对 T 不变——若允许协变，就能通过 &mut 写入错误子类型的值破坏内存安全，Box<T>、Vec<T> 同样对 T 不变。

理解变型有助于看懂 expected &mut A, found &mut B 这类编译错误的根源。', '', '进阶', '', 50 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '协变与逆变概念');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '函数指针 fn 类型', 'fn 类型是无捕获函数的指针类型', '函数指针类型写作 fn(i32) -> i32，它是实现了 Fn/FnMut/FnOnce 的具体类型，指向编译期确定的代码地址，大小等于一个机器字。任何顶层函数、关联函数都可强制转换为 fn 指针。

没有捕获环境的闭包也能无损转成 fn 指针：let f: fn(i32) -> i32 = |x| x + 1。有捕获的闭包不行。

fn 指针是 Copy 的，调用开销与普通函数几乎相同（间接跳转），常用于回调表、策略表。函数项类型与 fn 指针类型不同，前者每个函数唯一且零大小。', 'fn add(a: i32, b: i32) -> i32 {
    a + b
}

fn mul(a: i32, b: i32) -> i32 {
    a * b
}

fn apply(f: fn(i32, i32) -> i32, x: i32, y: i32) -> i32 {
    f(x, y)
}

fn main() {
    println!("{}", apply(add, 2, 3));
    println!("{}", apply(mul, 2, 3));
    let f: fn(i32, i32) -> i32 = |a, b| a - b;
    println!("{}", f(10, 4));
    let ops: [fn(i32, i32) -> i32; 3] = [add, mul, |a, b| a.max(b)];
    for op in ops {
        println!("{}", op(7, 5));
    }
}', '进阶', '', 51 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '函数指针 fn 类型');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '函数指针与闭包选型', '捕获与否决定分发方式', '选择依据是闭包是否捕获环境：无捕获闭包等价于函数指针，可零成本互转；有捕获闭包是匿名的独一无二类型，只能通过泛型参数 F: Fn(...)（静态分发、可内联）或 Box<dyn Fn(...)>（动态分发、可存集合）传递。

热路径优先泛型：编译器单态化后可内联，无间接调用。需要把多种行为存进同一个 Vec 或结构体字段时，用 Box<dyn Fn>。

fn 指针有个隐藏优势：它是普通具体类型，可以直接当结构体字段、可以 Copy，比 dyn 更轻。', '', '进阶', '', 52 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '函数指针与闭包选型');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '裸指针 const 与 mut', '*const T 与 *mut T 绕过借用检查', '裸指针 *const T（只读）与 *mut T（可写）不附带任何安全保证：可以为空、可以悬垂、可以别名，创建与拷贝都是安全操作，只有解引用必须放在 unsafe 块中。

通过 &x as *const T 或 std::ptr::addr_of! 创建。裸指针不受借用规则检查，常用于 FFI、侵入式数据结构、性能极限优化。

非必要不使用；即便在 unsafe 中也要人工维护别名与有效性约定，否则就是未定义行为。', 'fn main() {
    let x: i32 = 42;
    let p: *const i32 = &x;
    unsafe {
        println!("通过裸指针读取: {}", *p);
    }
    let mut y: i32 = 10;
    let q: *mut i32 = &mut y;
    unsafe {
        *q += 5;
        println!("写入后 y = {}", *q);
    }
    println!("y 现在为 {y}");
}', '进阶', '', 53 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '裸指针 const 与 mut');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '数组 [T; N] 深入', '长度属于类型，栈上定长分配', '数组类型 [T; N] 中 N 是类型的一部分：[i32; 3] 与 [i32; 4] 是两种不同类型，因此函数参数若要通用需用切片 &[i32]。数组在栈上连续分配（除非放进堆容器），大小编译期确定。

T: Copy 时数组也实现 Copy。数组实现了按值迭代的 IntoIterator（Rust 2021 起 for x in arr 移动元素）。

越界访问在运行期检查并 panic，编译器能静态判定时直接拒绝编译。多维数组写作 [[i32; 3]; 3]。', 'fn first_three(arr: [i32; 3]) -> i32 {
    arr[0] + arr[1] + arr[2]
}

fn main() {
    let a = [1, 2, 3];
    println!("a = {a:?}, len = {}", a.len());
    println!("和 = {}", first_three(a));
    println!("a 是 Copy，仍可用: {a:?}");
    let mut m = [[0; 3]; 2];
    m[1][2] = 9;
    println!("m = {m:?}");
    for x in a {
        print!("{x} ");
    }
    println!();
}', '集合', '', 54 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '数组 [T; N] 深入');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '数组初始化方式', '重复语法要求 Copy，from_fn 更通用', '[value; N] 快速创建填充数组，但要求 value 是 Copy 或常量表达式：[0; 100] 合法，[String::new(); 3] 报错，因为移动语义不允许同一个值被复制多份。内联 const 块 [const { String::new() }; 3]（1.79 起稳定）可以绕过。

通用替代是 std::array::from_fn(|i| ...)，用下标生成每个元素，支持任意类型。小数组也可用字面量 [a, b, c] 枚举。

从 Vec 转定长数组用 v.try_into()，失败时原 Vec 被退回 Err；长度已知时互转避免堆分配。', '', '集合', '', 55 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '数组初始化方式');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '数组与切片互转', '切片视图免费，反向转换需校验长度', '数组到切片零成本：&arr[..]、arr.as_slice()、或让 &arr 自动强转（unsizing）。切片可指向数组、Vec 或堆上任意连续区间。

反方向从 &[T] 到 [T; N] 需要确认长度：try_into() 返回 Result<[T; N], TryFromSliceError>，长度不符得到 Err；由于切片引用本身是 Copy，失败后原切片仍可继续使用，用 match 或 if let 处理即可避免 panic。

split_first/split_last/chunks 等切片方法在解析定长记录时很有用。', 'fn analyze(data: &[i32]) -> [i32; 3] {
    match <[i32; 3]>::try_from(data) {
        Ok(arr) => arr,
        Err(_) => {
            println!("长度 {} 不符，用切片前三个", data.len());
            let mut out = [0; 3];
            for (i, v) in data.iter().take(3).enumerate() {
                out[i] = *v;
            }
            out
        }
    }
}

fn main() {
    let a = [7, 8, 9];
    let slice: &[i32] = &a;
    println!("{:?}", analyze(slice));
    let short = [1, 2];
    println!("{:?}", analyze(&short));
}', '集合', '', 56 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '数组与切片互转');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Vec 内存三字段', 'Vec 由指针、长度、容量三元组构成', 'Vec<T> 本质是 (ptr, len, cap) 三元组：ptr 指向堆上的连续缓冲区，len 是当前元素个数，cap 是缓冲区容量。size_of::<Vec<T>>() 固定为 24 字节（64 位），与元素数量无关。

len 与 cap 分离使得摊销 O(1) 的 push 成为可能：容量足够时直接写入，不足时重新分配更大的缓冲区并搬移元素。

as_ptr() 可取裸指针，as_slice() 借出切片，into_boxed_slice() 收缩为精确大小的 Box<[T]>。spare_capacity_mut 可安全操作未初始化区域。', 'fn main() {
    let v: Vec<i32> = Vec::new();
    println!("len = {}, cap = {}", v.len(), v.capacity());
    let mut v = Vec::new();
    for i in 0..10 {
        v.push(i);
        println!("push {i}: len = {}, cap = {}", v.len(), v.capacity());
    }
    println!("vec 自身大小 {} 字节", std::mem::size_of::<Vec<i32>>());
    let s: &[i32] = v.as_slice();
    println!("切片前三个: {:?}", &s[..3]);
}', '集合', '', 57 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Vec 内存三字段');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Vec 扩容策略', '容量不足时倍增重分配并搬移', '当 push 使 len 达到 cap 时，Vec 会分配一块更大的新缓冲区（当前实现通常翻倍，零大小类型除外），把旧元素逐个搬移过去，再写入新元素。单次扩容是 O(n)，但均摊到每次 push 是 O(1)。

扩容瞬间所有指向旧缓冲区的引用、指针、迭代器全部失效，这就是遍历时禁止 push 的原因（借用检查器会直接拒绝）。

若知道大致元素数，用 with_capacity 一次分配到位，避免多次搬移；cap 只增不减，除非显式 shrink_to_fit。', '', '集合', '', 58 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Vec 扩容策略');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Vec::with_capacity 预分配', '预分配容量避免反复搬移', 'Vec::with_capacity(n) 在创建时就分配能容纳 n 个元素的缓冲区，之后的 n 次 push 不会触发重新分配。对大数据量构建是明显的性能优化。

reserve(additional) 保证至少还能再装 additional 个；reserve_exact 尽量精确（分配器可能仍多给）；shrink_to_fit 把容量收缩到与长度一致，释放多余内存。

capacity() 与 len() 的差值就是剩余空间。注意 with_capacity(0) 与 Vec::new() 一样不分配任何内存。', 'fn main() {
    let mut v: Vec<i32> = Vec::with_capacity(4);
    println!("初始 cap = {}", v.capacity());
    for i in 0..4 {
        v.push(i);
    }
    println!("装满后 len = {}, cap = {}", v.len(), v.capacity());
    v.reserve(8);
    println!("reserve 后 cap = {}", v.capacity());
    v.push(100);
    v.push(200);
    v.shrink_to_fit();
    println!("收缩后 len = {}, cap = {}", v.len(), v.capacity());
}', '集合', '', 59 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Vec::with_capacity 预分配');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Vec 插入删除成本', '尾部操作 O(1)，中间搬移 O(n)', 'Vec 尾部操作 push/pop 是摊销 O(1)；insert(i, x) 与 remove(i) 需要把 i 之后的所有元素整体搬移一位，是 O(n)。swap_remove(i) 用末尾元素填补空位，O(1) 但打乱顺序。

在头部频繁插删用 VecDeque（环形缓冲，两端 O(1)）；按 key 查找后删除用 HashMap 更合适；确实需要中间稳定指针或大量拼接才考虑 LinkedList。

remove 返回被删元素并转移所有权，swap_remove 同理；pop 返回 Option<T>。', '', '集合', '', 60 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Vec 插入删除成本');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Vec::drain 与 split_off', 'drain 取区间，split_off 拆尾部', 'drain(range) 移除并返回指定区间内所有元素的所有权，区间可以是 a..b、..、a.. 等形式，原 Vec 保留其余元素且容量不变。返回的 Drain 迭代器若被 drop 会删除剩余区间元素。

split_off(at) 把 at 之后的元素切成一个新 Vec 返回，原 Vec 缩短到 at；at 越界会 panic，可先与 len 取 min。

splice(range, iter) 用迭代器内容替换区间，集 drain 与 insert 于一身。', 'fn main() {
    let mut v = vec![1, 2, 3, 4, 5, 6, 7, 8];
    let tail = v.split_off(5);
    println!("v = {v:?}");
    println!("tail = {tail:?}");
    let drained: Vec<i32> = v.drain(1..3).collect();
    println!("取出的区间: {drained:?}");
    println!("剩余 v = {v:?}");
    let all: Vec<i32> = v.drain(..).collect();
    println!("全部取走: {all:?}，v 现在 len = {}", v.len());
}', '集合', '', 61 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Vec::drain 与 split_off');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Vec::retain 原地过滤', 'retain 原地保留满足条件的元素', 'retain(f) 遍历 Vec，只保留使谓词返回 true 的元素，其余原地删除，复杂度 O(n)，被删元素自动 drop。闭包参数是 &T，不能改变元素本身以外的结构。

它等价于 filter 后 collect 回新 Vec，但省掉一次分配与整体拷贝。类似还有 truncate(len)（截断到指定长度）与 clear()（清空）。

注意 retain 不会释放内存：容量保持不变，想回收多余内存需再调 shrink_to_fit。需要按条件移出元素时可用新版本的 extract_if。', '', '集合', '', 62 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Vec::retain 原地过滤');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'iter 与 into_iter 区别', '三种迭代器对应三种所有权', 'iter() 产生 &T，借用容器；iter_mut() 产生 &mut T，可修改元素；into_iter() 消费容器本身，产生 T（所有权转移）。for x in v 语法糖自动调用 into_iter，循环结束后 v 被移动。

选择原则：只读用 iter，修改用 iter_mut，需要拿走元素或容器不再使用就用 into_iter。collect::<Vec<_>>() 是 into_iter 的常见搭档。

数组在 2021 edition 起 into_iter 按值迭代；在共享引用上调用 into_iter 等价于 iter。', 'fn main() {
    let v = vec![String::from("a"), String::from("bb"), String::from("ccc")];
    for s in v.iter() {
        println!("引用: {s}");
    }
    println!("v 仍可用: {}", v.len());
    for s in v.into_iter() {
        println!("拿走: {s}");
    }
    let mut nums = vec![1, 2, 3];
    for n in nums.iter_mut() {
        *n *= 10;
    }
    println!("修改后: {nums:?}");
}', '集合', '', 63 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'iter 与 into_iter 区别');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'VecDeque 双端队列', '环形缓冲实现两端 O(1)', 'VecDeque<T> 是环形缓冲区实现的双端队列，push_front/pop_front/push_back/pop_back 全部摊销 O(1)，因为它让首尾指针环绕移动，不需要像 Vec 那样为头部插入搬移全部元素。

按索引访问仍是 O(1)（下标映射到环形位置），但中间插入删除依旧 O(n)。队列（FIFO）与栈（LIFO）两种用法都高效。

make_contiguous() 把环绕的数据整理成一段连续切片并返回 &mut [T]，as_slices() 返回组成队列的两段切片。', 'use std::collections::VecDeque;

fn main() {
    let mut q = VecDeque::new();
    q.push_back(1);
    q.push_back(2);
    q.push_front(0);
    println!("队列: {q:?}");
    while let Some(x) = q.pop_front() {
        print!("{x} ");
    }
    println!();
    let mut stack = VecDeque::new();
    stack.push_back(10);
    stack.push_back(20);
    println!("栈顶弹出: {:?}", stack.pop_back());
    let mut d = VecDeque::with_capacity(3);
    d.push_back(1);
    d.push_front(2);
    println!("len = {}, cap = {}", d.len(), d.capacity());
}', '集合', '', 64 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'VecDeque 双端队列');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'LinkedList 为何不常用', '缓存不友好，多数场景输给 Vec', 'std::collections::LinkedList 是双向链表，理论优势是 O(1) 的任意位置插入删除（拿到节点指针的前提下）。但 Rust 没有安全的方式长期持有节点指针（cursor API 至今仍不稳定），这个优势在标准库里几乎无法兑现。

链表的每个节点单独堆分配，遍历指针跳转频繁，缓存命中率远低于连续存储的 Vec；内存开销也更大（每个节点两个指针）。

实践结论：两端操作用 VecDeque，随机访问用 Vec，真需要链表特性时用 slab 或第三方 crate。官方文档也直言它多数时候不如 Vec。', '', '集合', '', 65 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'LinkedList 为何不常用');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'HashMap 哈希器', '默认 RandomState 防哈希洪水攻击', 'HashMap<K, V> 的完整签名是 HashMap<K, V, S = RandomState>，第三个参数是哈希器工厂。默认 RandomState 使用带随机种子的 SipHash，能在输入不可信时抵御 DoS 式的哈希碰撞攻击，但速度不是最快。

对整数键等可信输入，可换更快的哈希器（FxHasher、AHash 等第三方），方法是 HashMap::with_hasher 或指定第三个泛型参数。

自定义哈希器只需实现 std::hash::Hasher 的 write 与 finish 两个方法。键必须同时实现 Hash 与 Eq。', '', '集合', '', 66 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'HashMap 哈希器');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'HashMap entry API', 'entry 一次查找完成存在性分支', 'entry(key) 返回 Entry 枚举：Occupied（已存在）或 Vacant（空缺），把查找、分支、可能插入压缩成一次哈希查找。or_insert(v) 在空缺时插入并返回 &mut V；or_insert_with(f) 惰性计算默认值；or_default() 用 Default。

and_modify(f) 可以在已存在时先修改再链式 or_insert，是计数器的惯用写法。

相比 contains_key + insert 的两次查找，entry 更高效也更不易写错。键只在 Vacant 分支被移动。', 'use std::collections::HashMap;

fn main() {
    let text = "the quick brown fox jumps over the lazy dog the fox";
    let mut counts: HashMap<&str, u32> = HashMap::new();
    for word in text.split_whitespace() {
        *counts.entry(word).or_insert(0) += 1;
    }
    println!("the 出现 {} 次", counts["the"]);
    let mut scores: HashMap<String, Vec<i32>> = HashMap::new();
    scores.entry("alice".to_string()).or_default().push(10);
    scores
        .entry("alice".to_string())
        .and_modify(|v| v.push(20))
        .or_default();
    println!("alice: {:?}", scores["alice"]);
}', '集合', '', 67 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'HashMap entry API');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'HashMap 迭代方式', '四种迭代器与无序遍历', 'HashMap 提供 iter() 产出 (&K, &V)、iter_mut() 产出 (&K, &mut V)、into_iter() 消费映射产出 (K, V)、keys() 与 values() 只取键或值。遍历顺序任意，不能依赖。

解构写法 for (k, v) in &map 最常用；for (k, v) in &mut map 可同时改值。

需要有序遍历用 BTreeMap，或对键排序后取值：let mut ks: Vec<_> = map.keys().collect(); ks.sort();。get 返回 Option<&V>，配合 if let 避免 panic。', '', '集合', '', 68 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'HashMap 迭代方式');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'HashMap 与 BTreeMap 对比', '哈希表快而无序，B 树有序可查范围', 'HashMap 基于哈希表，平均查找/插入 O(1)，键只需 Hash + Eq，遍历时无序；BTreeMap 基于 B 树，操作 O(log n)，键只需 Ord（因此 f64 不行而元组可以），迭代天然按 key 升序。

选型：纯查找计数用 HashMap；需要范围查询（range）、有序输出、前缀扫描时用 BTreeMap。BTreeMap 的节点是数组块，缓存行为不差，有序场景代价可接受。

两者 API 高度相似（get/insert/remove/entry），互换成本低。', '', '集合', '', 69 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'HashMap 与 BTreeMap 对比');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'BTreeMap 范围查询', 'range 按区间高效遍历有序键', 'BTreeMap::range(min..max) 返回键落在区间内的迭代器，区间语法支持 1..5、1..=5、(Excluded(1), Included(5)) 等 bound 组合。底层沿 B 树直接定位到起点，复杂度是 O(log n + 命中数)，而非全表扫描。

first_key_value()/last_key_value() 取最小最大项，pop_first/pop_last 弹出。append(other) 把另一棵树的条目并入。

这些能力使它成为实现区间索引、时间窗口查询的顺手工具。', 'use std::collections::BTreeMap;

fn main() {
    let mut scores = BTreeMap::new();
    for (name, score) in [("alice", 88), ("bob", 72), ("carol", 95), ("dave", 60)] {
        scores.insert(score, name);
    }
    for (s, n) in scores.range(70..90) {
        println!("{s}: {n}");
    }
    println!("最低分: {:?}", scores.first_key_value());
    println!("最高分: {:?}", scores.last_key_value());
    if let Some((s, n)) = scores.pop_first() {
        println!("移除 {s}: {n}");
    }
    println!("剩余 {} 条", scores.len());
}', '集合', '', 70 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'BTreeMap 范围查询');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'HashSet 集合运算', '基于 HashMap 的集合与四种集合运算', 'HashSet<T> 内部是 HashMap<T, ()>，元素需 Hash + Eq。insert 返回 bool 表示是否真正插入（重复插入返回 false），contains 查询存在性，remove 删除。

集合运算一步到位：union 并集、intersection 交集、difference 差集、symmetric_difference 对称差，均返回惰性迭代器，可 collect 成新集合。

is_subset/is_superset/is_disjoint 做关系判断。需要有序集合时换 BTreeSet，其 range 方法支持区间过滤。', 'use std::collections::HashSet;

fn main() {
    let a: HashSet<i32> = [1, 2, 3, 4].into_iter().collect();
    let b: HashSet<i32> = [3, 4, 5, 6].into_iter().collect();
    let union: HashSet<_> = a.union(&b).copied().collect();
    let inter: HashSet<_> = a.intersection(&b).copied().collect();
    let diff: HashSet<_> = a.difference(&b).copied().collect();
    println!("并集 {} 个", union.len());
    println!("交集 {inter:?}");
    println!("差集 {diff:?}");
    println!("互斥: {}", a.is_disjoint(&b));
    let mut s = HashSet::new();
    println!("首次插入: {}", s.insert(1));
    println!("重复插入: {}", s.insert(1));
}', '集合', '', 71 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'HashSet 集合运算');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'BTreeSet 有序集合', '有序集合，支持范围与首尾操作', 'BTreeSet<T> 等价于 BTreeMap<T, ()>，元素只需实现 Ord，迭代永远按升序输出。除了 insert/remove/contains，还提供 first()/last() 取极值、pop_first()/pop_last() 弹出极值、range(a..b) 区间迭代。

replace(v) 在插入的同时返回被替换的旧值，适合键相同但负载不同的场景。

典型应用：去重并保持有序（collect 即成）、排行榜、时间序列窗口。与 HashSet 的取舍同 HashMap/BTreeMap 一致。', '', '集合', '', 72 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'BTreeSet 有序集合');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '元组类型与解构', '异构定长积类型，下标访问与解构', '元组 (T1, T2, ...) 把多个不同类型的值打包为一个值，长度固定、类型各自独立，是轻量的匿名结构体。访问用点加序号 t.0、t.1；解构 let (a, b) = t 可以按名拆开，也能忽略部分 (first, ..)。

空元组 () 是单元类型；单元素元组要写成 (x,) 以区别于括号表达式。

函数返回多个值时元组是最简单的载体。标准库为长度最多 12 的元组实现了 Debug、Clone 等常用 trait，超出可用嵌套元组。', '', '入门', '', 73 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '元组类型与解构');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '单元类型 () 的用途', '() 只有一个值，表示无信息', '单元类型 () 是只有唯一值 () 的类型，元组的零元情形。没有返回值的函数签名 fn f() 实际上是 fn f() -> () 的省略；if 不带 else 的分支也必须返回 ()。

语义是有值但无信息，区别于 never 类型的无值。它实现了 Copy、Clone、Eq 等几乎所有 trait。

用途：表示副作用函数的返回、作为 HashMap<K, ()> 的占位（等价于 HashSet）、泛型中标记无状态。线程 join 的返回值 Result<(), Box<dyn Any + Send>> 里也常见它的身影。', '', '入门', '', 74 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '单元类型 () 的用途');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'never 类型 !', '永不返回的类型，可强转为任何类型', 'never 类型 ! 表示这个表达式永远不会正常返回：return、break、continue、panic!、loop {}、std::process::exit 的类型都是 !。! 可以强制转换为任何类型，所以 match 某分支 panic 而其他分支返回 i32 时类型仍能统一。

loop 块的类型由其中的 break value 决定；没有 break 的 loop 类型是 !。

它让类型系统能精确表达此路不通，在 Result 的错误传播与 match 穷尽性检查中扮演重要角色。', 'fn main() {
    let x: i32 = loop {
        break 42;
    };
    println!("loop 值 {x}");
    let n = 5;
    let parity = match n % 2 {
        0 => "偶数",
        1 => "奇数",
        _ => unreachable!("取余结果不可能超过 1"),
    };
    println!("{parity}");
    let opt: Option<i32> = None;
    let v = opt.unwrap_or_else(|| -1);
    println!("v = {v}");
}', '类型系统', '', 75 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'never 类型 !');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'newtype 模式', '单字段元组结构体做零成本包装', 'newtype 模式用一个单字段元组结构体包装已有类型：struct Meters(f64)、struct UserId(u64)。编译后布局与被包装类型完全一致，零运行时开销，却在类型层面阻止了混用——Meters 与 Seconds 都是 f64 包装，但相加会编译错误。

它还绕过孤儿规则：想为 Vec<i32> 实现自己的 trait，可以先包装成 struct Wrapper(Vec<i32>)。

代价是必须手动转发需要的方法，或实现 Deref 透传；显示与调试要实现 Display/Debug 或 derive。', '#[derive(Debug, Clone, Copy, PartialEq)]
struct Meters(f64);

impl std::fmt::Display for Meters {
    fn fmt(&self, f: &mut std::fmt::Formatter<''_>) -> std::fmt::Result {
        write!(f, "{} m", self.0)
    }
}

impl std::ops::Add for Meters {
    type Output = Meters;
    fn add(self, rhs: Meters) -> Meters {
        Meters(self.0 + rhs.0)
    }
}

fn main() {
    let a = Meters(1.5);
    let b = Meters(2.25);
    println!("{} + {} = {}", a, b, a + b);
    println!("调试: {:?}", a);
    assert_eq!(a, Meters(1.5));
}', '类型系统', '', 76 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'newtype 模式');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '类型别名 type', 'type 起别名，不创造新类型', 'type Kilometers = u64 只是给已有类型起同义名，编译器视为同一类型：Kilometers 与 u64 可以互相赋值，没有 newtype 的类型隔离效果。

别名真正的价值在简化复杂类型：type Result<T> = std::result::Result<T, MyError>（标准库 io::Result 就是这么做的）；type Callback = Box<dyn Fn(i32) -> bool + Send> 让签名清爽。

与 newtype 的分工：想强制类型安全用 struct 包装，想减少书写噪音用 type。', '', '类型系统', '', 77 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '类型别名 type');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '结构体三种形态', '具名、元组、单元三种结构体形态', 'Rust 结构体有三种形态：具名字段 struct User { name: String, age: u32 }，字段有名字可乱序初始化；元组结构体 struct Color(u8, u8, u8)，按位置访问 .0/.1，常做 newtype；单元结构体 struct Marker;，零大小，常用于标记类型或携带 trait 实现。

三种都支持 impl 块与 derive。具名结构体的字段可分别设置可见性 pub；元组结构体的每个字段也可独立 pub。

模式匹配语法对应：S { x, .. }、S(a, b)、S。', 'struct Point {
    x: i32,
    y: i32,
}

struct Rgb(u8, u8, u8);

struct Marker;

impl Point {
    fn dist_sq(&self) -> i32 {
        self.x * self.x + self.y * self.y
    }
}

fn main() {
    let p = Point { x: 3, y: 4 };
    println!("距离平方 {}", p.dist_sq());
    let c = Rgb(255, 128, 0);
    println!("R={} G={} B={}", c.0, c.1, c.2);
    let _m = Marker;
    let Rgb(r, ..) = c;
    println!("只取 R: {r}");
}', '入门', '', 78 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '结构体三种形态');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '结构体更新语法', '..base 复用其余字段生成新实例', '结构体更新语法 let b = Point { x: 10, ..a } 用 a 的其余字段填充 b 未指定的字段。若字段类型不是 Copy，对应字段的所有权会从 a 移动到 b，之后 a 整体不可再用（部分移动规则）。

要求 ..base 与被创建值类型完全相同，且必须放在最后。

配合 Default 可写 S { x: 1, ..Default::default() }，只关心少数字段时特别好用。注意这与更新已有变量不同——更新语法总是创建新实例。', '', '入门', '', 79 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '结构体更新语法');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'PartialEq 派生与自定义', 'eq 比较，可派生也可手写定制', 'PartialEq 定义 fn eq(&self, other: &Self) -> bool，编译器据此提供 == 与 !=。#[derive(PartialEq)] 逐字段比较，任一字段不等即不等，所有字段需先实现 PartialEq。

手写 impl 可以实现业务语义：忽略大小写比较用户名、忽略时间戳比较配置等。子 trait Eq 额外声明自反性（a == a 恒真）。

注意 f64 只实现 PartialEq 不实现 Eq，因为 NaN != NaN。HashMap 的键要求 Eq，浮点键需包装类型。', '#[derive(Debug, PartialEq)]
struct Point {
    x: i32,
    y: i32,
}

struct UserName(String);

impl PartialEq for UserName {
    fn eq(&self, other: &Self) -> bool {
        self.0.eq_ignore_ascii_case(&other.0)
    }
}

fn main() {
    let a = Point { x: 1, y: 2 };
    let b = Point { x: 1, y: 2 };
    println!("派生比较: {}", a == b);
    let u1 = UserName(String::from("Alice"));
    let u2 = UserName(String::from("alice"));
    println!("忽略大小写: {}", u1 == u2);
    println!("NaN 自反: {}", f64::NAN == f64::NAN);
}', '类型系统', '', 80 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'PartialEq 派生与自定义');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Eq 与 NaN 陷阱', 'Eq 标记自反性，浮点因此被排除', 'Eq 是不含任何方法的标记 trait（trait Eq: PartialEq），它向编译器承诺相等关系满足自反性：对任意 a 都有 a == a。HashMap、BTreeMap 的键、以及 sort() 这类需要全序的算法都要求 Eq 或 Ord。

f64/f32 只实现 PartialEq，因为 NaN 不等于自身，破坏自反性；i32、String、bool 等都实现了 Eq。

浮点参与键或排序时的方案：用 ordered-float 之类的包装 crate，或先映射为整数，或自定义比较 sort_by(|a, b| a.total_cmp(b))。', '', '类型系统', '', 81 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Eq 与 NaN 陷阱');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'PartialOrd 与 Ord', '偏序允许不可比，全序要求可比', 'PartialOrd 定义 partial_cmp(&self, other) -> Option<Ordering>，None 表示两者不可比（典型是 NaN）；Ord 定义 cmp -> Ordering，要求全序且与 Eq 一致。

derive(PartialOrd, Ord) 按字段声明顺序做字典序比较，分不出再看下一个字段。

Ordering 枚举有 Less/Equal/Greater 三个值。sort() 需要 Ord，sort_by 只需返回 Ordering 的闭包。自定义 Ord 时必须保证与 Eq 一致，否则 BTreeMap 会出现逻辑错误。', '#[derive(Debug, PartialEq, Eq, PartialOrd, Ord)]
struct Version {
    major: u32,
    minor: u32,
}

fn main() {
    let v1 = Version { major: 1, minor: 9 };
    let v2 = Version { major: 2, minor: 0 };
    println!("v1 < v2: {}", v1 < v2);
    println!("cmp: {:?}", v1.cmp(&v2));
    let mut list = vec![
        Version { major: 1, minor: 10 },
        Version { major: 1, minor: 2 },
        Version { major: 0, minor: 9 },
    ];
    list.sort();
    for v in &list {
        println!("{}.{}", v.major, v.minor);
    }
}', '类型系统', '', 82 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'PartialOrd 与 Ord');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'sort 排序家族', 'sort 稳定，sort_unstable 快而不稳', 'sort() 是稳定排序（相等元素保持原相对顺序），需要 T: Ord，O(n log n)，会分配辅助内存；sort_unstable() 不稳定但更快、零分配，同样要求 Ord。

自定义比较用 sort_by(|a, b| a.score.cmp(&b.score)) 或 sort_by_key(|x| x.key)；键函数会被多次调用，昂贵时用 sort_by_cached_key 缓存。多级比较用 then_with 链式组合。

浮点排序用 sort_by(|a, b| a.total_cmp(b))；reverse() 原地反转。', 'fn main() {
    let mut v = vec![5, 2, 9, 1, 7, 2];
    v.sort();
    println!("升序: {v:?}");
    v.reverse();
    println!("降序: {v:?}");
    let mut words = vec!["banana", "fig", "apple", "kiwi"];
    words.sort_by_key(|w| w.len());
    println!("按长度: {words:?}");
    words.sort_by(|a, b| b.len().cmp(&a.len()).then_with(|| a.cmp(b)));
    println!("长度降序再字典序: {words:?}");
    let mut f = vec![3.5, 1.2, f64::NAN, 2.8];
    f.sort_by(|a, b| a.total_cmp(b));
    println!("浮点排序: {f:?}");
}', '集合', '', 83 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'sort 排序家族');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Display 与 Debug', 'Debug 给开发者，Display 给用户', 'Debug 面向开发者与调试：{:?} 输出结构体细节，{:#?} 美化多行输出，几乎所有类型都 derive(Debug)，它不做措辞与国际化设计。Display 面向最终用户：{} 输出，必须手写 fmt 方法，标准库故意不为任意类型自动提供，避免含义含糊。

实现 Display 后自动获得 ToString（to_string()）。

惯例：错误信息用 Display；日志、断言失败信息用 Debug。derive(Debug) 是结构体的标配，Display 按需实现。', 'use std::fmt;

#[derive(Debug)]
struct Product {
    name: String,
    price_cents: u32,
}

impl fmt::Display for Product {
    fn fmt(&self, f: &mut fmt::Formatter<''_>) -> fmt::Result {
        write!(f, "{}（{:.2} 元）", self.name, self.price_cents as f64 / 100.0)
    }
}

fn main() {
    let p = Product {
        name: String::from("机械键盘"),
        price_cents: 39900,
    };
    println!("Display: {p}");
    println!("Debug: {p:?}");
    println!("美化 Debug:");
    println!("{p:#?}");
    let s: String = p.to_string();
    println!("to_string 长度 {}", s.len());
}', '类型系统', '', 84 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Display 与 Debug');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Default 默认值', 'Default 提供类型的零值', 'Default trait 只有一个方法 default() -> Self，约定俗成返回零值：数值为 0、字符串为空、集合为空、Option 为 None。derive(Default) 要求所有字段实现 Default；枚举可在单元变体上标 #[default] 后 derive。

两大用法：与更新语法搭配 S { x: 1, ..Default::default() } 只设置关心的字段；泛型代码里 S::default() 创建空容器。

mem::take(&mut x) 用 Default 值替换并取走原值，是低成本的重置并取出。', '', '核心', '', 85 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Default 默认值');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'From 与 Into 转换', 'From 定义转换，Into 自动获得', '实现 From<A> for B 后，自动获得 B::from(a) 与 a.into() 两种调用形式（Into 由标准库 blanket impl 提供），还有错误类型的隐式传播：? 运算符在错误类型不同时自动调用 From::from。

惯例是只实现 From，让 Into 免费得到。转换必须零失败、零意外成本，否则应使用 TryFrom。

标准库内置大量 From：String: From<&str>、Vec<T>: From<[T; N]>、i64: From<i32>。实现 From 后，API 参数写 impl Into<T> 更易用。', 'struct Celsius(f64);

impl From<f64> for Celsius {
    fn from(v: f64) -> Self {
        Celsius(v)
    }
}

impl From<Celsius> for f64 {
    fn from(c: Celsius) -> Self {
        c.0
    }
}

fn print_temp(t: impl Into<Celsius>) {
    let c: Celsius = t.into();
    println!("{:.1} 摄氏度", c.0);
}

fn main() {
    let c: Celsius = 36.5.into();
    println!("体温 {:.1}", c.0);
    let f: f64 = Celsius::from(100.0).into();
    println!("沸点华氏 {:.1}", f * 9.0 / 5.0 + 32.0);
    print_temp(25.0);
}', '类型系统', '', 86 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'From 与 Into 转换');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'TryFrom 与 TryInto', '可能失败的转换返回 Result', 'TryFrom<A> for B 定义 fn try_from(a: A) -> Result<B, Self::Error>，用于可能失败的转换，配套 TryInto 提供 a.try_into()。典型代表：u8::try_from(300) 返回 Err（溢出），String::try_from(Vec<u8>) 校验 UTF-8。

与 From 的分工唯一标准：转换是否可能失败。可能失败就实现 TryFrom，绝不 panic。

Error 关联类型常取 std::num::TryFromIntError 或自定义错误。配合 ? 可以在函数中传播转换失败。', '', '类型系统', '', 87 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'TryFrom 与 TryInto');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'AsRef 与 AsMut', 'as_ref 廉价借用转换，常用于泛型入参', 'AsRef<T> 定义 as_ref(&self) -> &T，表示可廉价地以引用形式查看为 T，不分配不复制。String 实现 AsRef<str>、AsRef<[u8]>、AsRef<Path>；Vec<T> 实现 AsRef<[T]>。

最大用途是泛型函数参数：fn read(p: impl AsRef<Path>) 让 &str、String、PathBuf 都能传入，标准库 fs 模块全靠它。

AsMut 是可变版本。与 Deref 的区别：AsRef 是显式方法调用，Deref 参与自动解引用；Borrow 强调等价性（哈希一致），AsRef 只做转换。', '', '类型系统', '', 88 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'AsRef 与 AsMut');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Deref 解引用强制转换', 'deref 让智能指针透明访问内部值', 'Deref trait 的 deref(&self) -> &Target 告诉编译器 *x 如何取值。更重要的是它驱动解引用强制转换（deref coercion）：&String 自动变 &str、&Vec<T> 自动变 &[T]、&Box<T> 自动变 &T，方法调用时按此链式多步转换直到找到匹配方法。

这正是函数参数写 &str 就能同时接受 String 与字面量的原因。

自定义智能指针实现 Deref 后即获得透明访问内部值的能力。注意 Deref 应只用于指针型类型，官方明确反对用它模拟继承。', 'use std::ops::Deref;

struct MyBox<T>(T);

impl<T> Deref for MyBox<T> {
    type Target = T;
    fn deref(&self) -> &T {
        &self.0
    }
}

fn main() {
    let s = String::from("hello");
    let t: &str = &s;
    println!("deref 强转: {t}");
    println!("String 调 str 方法: {}", s.len());
    let b = MyBox(String::from("world"));
    println!("自定义指针: {}", *b);
    println!("继续强转: {}", b.len());
    let v = vec![1, 2, 3];
    let slice: &[i32] = &v;
    println!("Vec 强转切片: {slice:?}");
}', '类型系统', '', 89 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Deref 解引用强制转换');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'DerefMut 可变解引用', '可变解引用与写入目标', 'DerefMut 定义 deref_mut(&mut self) -> &mut Target，使 *x = value、x.push(...) 这类需要可变目标的写法成立。约定：实现 DerefMut 必须先实现 Deref，两者 Target 一致。

标准库的 String、Vec<T>、Box<T> 以及 RefCell 的 RefMut 守卫都实现了 DerefMut。

强转规则与 Deref 对称：&mut String 自动转 &mut str、&mut Vec<T> 转 &mut [T]。仅在确实表达智能指针拥有并管理目标时才实现它，普通包装类型用显式方法更清晰。', '', '类型系统', '', 90 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'DerefMut 可变解引用');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '运算符重载 Add', '运算符背后是 ops 模块的 trait', '每个运算符都对应 std::ops 中的一个 trait：+ 是 Add（方法 add），- 是 Sub，* 是 Mul，/ 是 Div，取负是 Neg，+= 是 AddAssign。它们都带关联类型 Output，impl Add for Point { type Output = Point; ... } 后 + 就能用于自定义类型。

默认按值取参（self, rhs），类型本身应实现 Copy 或接受所有权移动；标准库还为引用组合提供了转发实现，所以 &a + &b 常常也能用。

比较运算符不在 ops 里，走 PartialEq/PartialOrd；下标走 Index。', 'use std::ops::Add;

#[derive(Debug, Clone, Copy, PartialEq)]
struct Vec2 {
    x: f64,
    y: f64,
}

impl Add for Vec2 {
    type Output = Vec2;
    fn add(self, rhs: Vec2) -> Vec2 {
        Vec2 {
            x: self.x + rhs.x,
            y: self.y + rhs.y,
        }
    }
}

fn main() {
    let a = Vec2 { x: 1.0, y: 2.0 };
    let b = Vec2 { x: 3.0, y: -1.0 };
    let c = a + b;
    println!("a + b = {c:?}");
    assert_eq!(c, Vec2 { x: 4.0, y: 1.0 });
    let scaled = Vec2 { x: a.x * 2.0, y: a.y * 2.0 };
    println!("缩放 {scaled:?}");
}', '类型系统', '', 91 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '运算符重载 Add');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Index 索引运算符', 'Index 让自定义类型支持下标', 'Index<Idx> trait 定义 index(&self, index: Idx) -> &Self::Output，使 x[i] 语法可用于自定义类型；配套 IndexMut 支持 x[i] = v。下标的类型 Idx 是泛型参数，不一定是 usize：HashMap 用 K 做下标，切片用 Range。

vec[0] 展开为 *vec.index(0)，返回引用，需要值时再解引用或 clone。

越界行为由实现者决定：Vec 的 index 会 panic，而 get 返回 Option。自定义类型建议同时提供不 panic 的 get 方法，把 index 留给必须存在的场景。', '', '类型系统', '', 92 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Index 索引运算符');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '关联类型', 'trait 内的 type 由实现者指定', '关联类型把类型占位符写进 trait 体内：trait Iterator { type Item; fn next(&mut self) -> Option<Self::Item>; }。每个 impl 必须为 Item 指定一个具体类型，调用方通过 S::Item 引用。

与泛型参数 trait Foo<T> 的区别：泛型 trait 同一类型可有多个实现（impl Foo<i32>、impl Foo<String>），关联类型在一个 impl 中只能取一个值，因此 Iterator 用它。

关联类型让方法签名更简洁，且能参与 where 约束：T::Item: Debug。', 'trait Summary {
    type Output;
    fn summarize(&self) -> Self::Output;
}

struct Article {
    title: String,
    reads: u64,
}

impl Summary for Article {
    type Output = String;
    fn summarize(&self) -> String {
        format!("{}（{} 阅读）", self.title, self.reads)
    }
}

struct Counter(u64);

impl Summary for Counter {
    type Output = u64;
    fn summarize(&self) -> u64 {
        self.0 * 2
    }
}

fn main() {
    let a = Article {
        title: String::from("Rust 入门"),
        reads: 1024,
    };
    println!("{}", a.summarize());
    let c = Counter(21);
    println!("计数翻倍 {}", c.summarize());
}', '类型系统', '', 93 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '关联类型');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '泛型单态化', '泛型按具体类型展开为专用代码', '单态化（monomorphization）：编译器为泛型函数/结构体的每一种实际使用的具体类型组合生成一份专用机器码。fn max<T: PartialOrd>(a: T, b: T) 被以 i32 和 String 调用时，会产生两份各自优化的函数，调用处零虚表、零装箱。

好处是与手写特化等价的性能，且类型错误在编译期暴露；代价是编译时间变长、二进制体积膨胀。

控制体积的技巧：把不依赖 T 的逻辑抽到非泛型私有函数，泛型外壳只做类型转发；或对性能不敏感的路径改用 Box<dyn Trait>。', '', '进阶', '', 94 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '泛型单态化');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'const 泛型', '用常量值做泛型参数', 'const 泛型允许把常量值作为参数：fn sum<const N: usize>(arr: [i32; N]) -> i32，数组长度由此成为类型级信息，[T; N] 本身就是 const 泛型的产物。目前稳定的参数类型限 usize、u8~u128、i8~i128、bool、char。

典型应用：固定大小的矩阵/缓冲区算法、编译期确定容量的环形缓冲、避免堆分配的小数组处理。

泛型常量表达式（如 [T; N * 2]）尚未稳定，需要 feature(generic_const_exprs)。调用时可显式指定 sum::<5>(arr) 或让编译器推断。', 'fn sum<const N: usize>(arr: [i32; N]) -> i32 {
    let mut total = 0;
    let mut i = 0;
    while i < N {
        total += arr[i];
        i += 1;
    }
    total
}

fn first<const N: usize>(arr: &[i32; N]) -> Option<i32> {
    if N == 0 {
        None
    } else {
        Some(arr[0])
    }
}

fn main() {
    println!("{}", sum([1, 2, 3]));
    println!("{}", sum([10; 5]));
    let a: [i32; 0] = [];
    println!("空数组首元素 {:?}", first(&a));
    println!("首元素 {:?}", first(&[7, 8]));
}', '类型系统', '', 95 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'const 泛型');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'trait 对象 dyn', 'dyn Trait 用虚表实现动态分发', 'dyn Trait 是动态尺寸类型（DST），代表任何实现了该 trait 的类型，必须放在指针后面：&dyn Trait、Box<dyn Trait>、Rc<dyn Trait>。指针是胖指针，除数据地址外还带一个虚表（vtable）指针，方法调用经虚表间接跳转。

最大价值是异构集合：Vec<Box<dyn Speak>> 可以混存 Dog 与 Cat，运行时按各自实现发声。

代价是一次间接调用、无法内联，且要求 trait 对象安全。与泛型静态分发的取舍见泛型与 trait 对象选型。', 'trait Speak {
    fn speak(&self) -> String;
}

struct Dog;
struct Cat;

impl Speak for Dog {
    fn speak(&self) -> String {
        String::from("汪汪")
    }
}

impl Speak for Cat {
    fn speak(&self) -> String {
        String::from("喵喵")
    }
}

fn main() {
    let animals: Vec<Box<dyn Speak>> = vec![Box::new(Dog), Box::new(Cat)];
    for a in &animals {
        println!("{}", a.speak());
    }
    let fat: &dyn Speak = &Dog;
    println!("单个 trait 对象: {}", fat.speak());
    println!("胖指针大小 {} 字节", std::mem::size_of_val(&fat));
}', '类型系统', '', 96 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'trait 对象 dyn');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '对象安全规则', '能做成 dyn 的 trait 需满足的条件', '一个 trait 能成为 dyn Trait（对象安全）需满足：所有方法要么不引用 Self 类型本身，要么以 Self: Sized 约束排除；方法不能是泛型的（泛型无法进虚表）；trait 不继承自 Sized；没有关联常量，关联类型在使用处必须已指定。

典型反例：Clone（clone 返回 Self）不是对象安全的，所以 Vec<Box<dyn Clone>> 不存在；标准库解法是新定义一个对象安全的克隆子 trait。

遇到非对象安全时，常用策略是把泛型方法拆到单独 trait，或把返回 Self 改为返回 Box<Self>。', '', '进阶', '', 97 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '对象安全规则');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'impl Trait 参数与返回值', '参数位是匿名泛型，返回位隐藏类型', '参数位置的 impl Trait 是匿名泛型的语法糖：fn f(x: impl Into<String>) 等价于 fn f<T: Into<String>>(x: T)，调用方可以传任意满足约束的类型，每个调用点独立单态化。

返回位置的 impl Trait 表示返回某个实现了该 trait 的具体类型，但对调用者隐藏：fn iter() -> impl Iterator<Item = i32>。编译器知道确切类型，调用方只能用 trait 能力，复杂迭代器链类型不必写出来。

注意返回 impl Trait 在单一函数内只能返回同一种具体类型，分支返回不同类型要用 Box<dyn>。', 'fn double_input(x: impl Into<i64>) -> i64 {
    x.into() * 2
}

fn evens(limit: i32) -> impl Iterator<Item = i32> {
    (0..limit).filter(|x| x % 2 == 0)
}

fn pick(flag: bool) -> Box<dyn Iterator<Item = i32>> {
    if flag {
        Box::new(0..3)
    } else {
        Box::new(10..13)
    }
}

fn main() {
    println!("{}", double_input(21_i32));
    println!("{}", double_input(21_i64));
    for x in evens(10) {
        print!("{x} ");
    }
    println!();
    for x in pick(false) {
        print!("{x} ");
    }
    println!();
}', '类型系统', '', 98 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'impl Trait 参数与返回值');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '泛型与 trait 对象选型', '静态分发快而耦合，动态分发活而灵活', '泛型（含 impl Trait）走静态分发：编译期确定类型，可内联、零间接调用，但每种类型生成一份代码，且调用方与具体类型在编译期耦合，无法做异构集合。

dyn Trait 走动态分发：一次虚表跳转的微小开销，换来运行期多态——Vec<Box<dyn Handler>>、跨 crate 插件、隐藏实现细节降低编译耦合。

经验法则：单一类型的高频路径用泛型；需要混合类型集合、运行期才知道具体类型、或作为稳定 ABI 边界时用 dyn。两者还可混合：用 enum 代替 dyn 也是常见零成本方案。', '', '进阶', '', 99 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '泛型与 trait 对象选型');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'where 子句', 'where 子句让复杂约束更清晰', 'where 子句把 trait 约束从尖括号里搬出来：fn process<T, F>(data: T, f: F) -> bool where T: Clone + Send, F: Fn(&T) -> bool，比全塞在参数列表里易读，是复杂签名的标准写法。

它还能约束关联类型：where T: Iterator, T::Item: Debug，以及 for<''a> F: Fn(&''a str) 这类高阶生命周期约束。

impl 块与结构体定义同样支持 where。技巧：约束超过两三个就换 where；纯生命周期约束保持原位即可。', '', '类型系统', '', 100 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'where 子句');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'HRTB 高阶生命周期', 'for<''a> 表示对任意生命周期成立', '高阶生命周期约束（HRTB）写作 for<''a> F: Fn(&''a str) -> &''a str，含义是对任意生命周期 ''a，F 都满足该 Fn 签名，而不是存在某个特定 ''a。它主要用于闭包与函数指针的签名描述。

常见误区：F: Fn(&str) -> &str 中的 &str 会自动被解释为 HRTB，所以多数时候你已经在用它。显式写出 for<''a> 的场景：需要区分参数与返回值同寿命还是各自独立。

闭包捕获环境后引用寿命由环境决定，想要 HRTB 行为可把闭包显式标注为 fn 指针类型。', 'fn apply_trim<F>(f: F, input: &str) -> usize
where
    F: for<''a> Fn(&''a str) -> &''a str,
{
    f(input).len()
}

fn main() {
    let trim_fn: fn(&str) -> &str = |s| s.trim();
    println!("{}", apply_trim(trim_fn, "   hello   "));
    println!("{}", apply_trim(str::trim, "  rust  "));
    let first_word: fn(&str) -> &str = |s| {
        let idx = s.find('' '').unwrap_or(s.len());
        s.split_at(idx).0
    };
    println!("{}", apply_trim(first_word, "hi there"));
}', '进阶', '', 101 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'HRTB 高阶生命周期');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Box 堆分配', 'Box 把值独占放到堆上', 'Box<T> 是独占所有权的堆指针：Box::new(x) 把 x 移到堆上，Box 本身留在栈上（8 字节）。移动 Box 只复制指针，不复制堆数据；离开作用域时连同堆数据一起 drop。

三大用途：递归类型打破无限大小（enum List { Cons(i32, Box<List>), Nil }）；大值转移避免栈拷贝；trait 对象 Box<dyn Trait>。

*box 解引用移动或读取，box.as_ref() 借用。Box::leak 放弃所有权换 &''static mut T；Box<[T]> 与 Box<str> 是切片与字符串的堆拥有形态。', '', '所有权', '', 102 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Box 堆分配');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Rc 共享所有权', 'Rc 引用计数实现共享所有权', 'Rc<T>（reference counting）让多个所有者共享同一份堆数据：clone() 只把计数加一（不复制数据），最后一个 Rc drop 时才真正释放。strong_count 查询强引用数。

仅用于单线程：Rc 不实现 Send/Sync，跨线程要用 Arc<T>（原子计数，略慢）。获取内部可变性的标准搭配是 Rc<RefCell<T>>。

循环引用（A 持有 B、B 持有 A）会让计数永不归零造成内存泄漏，解法是用 std::rc::Weak：弱引用不阻止释放，upgrade() 尝试临时升级。', '', '所有权', '', 103 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Rc 共享所有权');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'RefCell 内部可变性', '运行期借用检查的内部可变性', 'RefCell<T> 把借用检查从编译期推迟到运行期：borrow() 获取 Ref<T>（只读）、borrow_mut() 获取 RefMut<T>（可写），规则与 &T/&mut T 相同，但违反时不是编译错误而是运行期 panic（BorrowError/BorrowMutError）。

它是内部可变性：即使持有不可变引用也能修改内部值，编译器对外的不可变承诺由运行期计数保证。

try_borrow/try_borrow_mut 返回 Result 避免 panic。RefCell 不实现 Sync，仅单线程；典型组合 Rc<RefCell<T>> 构建可共享可修改的图结构。', '', '所有权', '', 104 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'RefCell 内部可变性');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Cell 与 Copy 类型', 'Cell 为 Copy 类型提供无句柄内部可变', 'Cell<T> 与 RefCell 同为内部可变性容器，但只适用于 Copy 类型（或移动整值）：get() 直接返回副本，set(v) 整体替换，没有 Ref/RefMut 借用句柄，因此也不可能触发借用 panic。

还提供 take()（用默认值换出）、replace(v)（换入并返回旧值）、update(f)（原地变换）。

零运行时计数开销、无 panic 路径，比 RefCell 更轻。限制是 T 必须 Copy 才能 get；对 String 这类类型请用 RefCell。Cell 与 RefCell 一样 !Sync，限单线程。', '', '所有权', '', 105 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Cell 与 Copy 类型');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Send 与 Sync 标记', 'Send 可跨线程转移，Sync 可共享引用', 'Send 标记类型可以安全地把所有权转移到另一个线程（如通过 thread::spawn 或 channel 发送）；Sync 标记 &T 可以安全地跨线程共享，即 T 的并发只读不会出问题。两者都是 auto trait，编译器按字段自动推导。

推论：T: Sync 蕴含 &T: Send。String、Vec、Arc<Mutex<T>> 都是 Send + Sync；Rc、RefCell、Cell 因单线程设计而非 Sync；裸指针 *const T 两者都不是。

绝大多数情况不需要手写实现；unsafe impl Send 是编写并发原语时的专家操作，写错即数据竞争。', '', '进阶', '', 106 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Send 与 Sync 标记');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Sized 与 DST', '默认 T: Sized，DST 需指针承载', 'Rust 中每个具体类型默认满足 Sized——编译期可知大小。str、[T]、dyn Trait 是常见的动态尺寸类型（DST），大小要到运行期才知道，因此不能直接按值使用，只能藏在指针后面：&str、Box<dyn Trait>、Arc<[T]>。

指向 DST 的引用是胖指针（数据地址 + 长度或虚表）。

泛型参数 T 隐含 T: Sized 约束，处理 DST 的 API 要显式放宽：fn debug_it<T: ?Sized + Debug>(x: &T)。?Sized 是唯一带 ? 前缀的放宽约束。', '', '类型系统', '', 107 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Sized 与 DST');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'ZST 零大小类型', '零大小类型不占运行时内存', '零大小类型（ZST）指 size_of::<T>() == 0 的类型：单元类型 ()、单元结构体 struct Marker;、PhantomData<T>、以及不含字段的枚举变体。它们只承载编译期信息，运行时完全消失。

常见应用：HashMap<K, ()> 的 value、迭代器类型、marker trait 的载体。

ZST 与泛型配合实现零成本抽象：struct Iter<''a, T> 里的 PhantomData<&''a T> 不占空间却参与类型检查。对 ZST 取地址会得到一个悬空但良构的指针（如 0x1），这是合法的实现细节。', '', '类型系统', '', 108 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'ZST 零大小类型');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'PhantomData 幻影类型', '幻影字段标记未使用的类型参数', '当结构体声明了泛型参数却没有字段真正使用它时，编译器会报 unused type parameter 错误，PhantomData<T> 就是标准解法：struct Slice<''a, T> { ptr: *const T, _mark: PhantomData<&''a T> }。

它除了消除错误，还向编译器传递语义：方差（对 T 协变还是不变）、drop check 行为（是否拥有 T）、以及 auto trait 推导（PhantomData<Rc<T>> 让整体 !Send）。

零大小、零开销。手写迭代器、FFI 包装、把裸指针包装成安全类型时几乎必用。', '', '类型系统', '', 109 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'PhantomData 幻影类型');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '尺寸与对齐', 'size_of 与 align_of 看内存布局', 'std::mem::size_of::<T>() 返回类型占用的字节数，align_of::<T>() 返回对齐要求（地址必须是它的倍数）。结构体大小通常是字段大小加填充后向最大对齐取整，编译器（repr(Rust)）还会自动重排字段减少填充。

repr(C) 强制按 C 规则布局（不重排），是 FFI 必需；repr(transparent) 让单字段包装类型与内部类型布局一致。

DST 用 size_of_val(&x)。指针与 usize 同宽；bool 是 1 字节；Option<i32> 是 8 字节，而 Option<&T> 利用空指针优化仍为 8 字节。', '', '类型系统', '', 110 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '尺寸与对齐');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'mem 模块工具函数', 'swap、replace、take 玩转所有权', 'std::mem 提供一组零成本的所有权操作函数：swap(a, b) 交换两个值；replace(dst, new) 写入新值并返回旧值；take(dst) 用 Default 值替换并取走原值。

size_of/align_of 查询布局；forget(x) 泄漏内存（不是 UB，是 safe 函数）；transmute 位级重解释（unsafe，最后手段）。

replace/take 与 Option 配合常见于取出再处理：if let Some(v) = mem::take(&mut slot) { ... }，避免 clone。', '', '进阶', '', 111 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'mem 模块工具函数');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'as 类型转换', 'as 做原始类型间有损转换', 'as 是 Rust 的显式类型转换运算符，主要覆盖数值与指针：u32 as u8（截断高位）、i8 as u8（位模式不变）、f64 as i32（向零取整，溢出饱和）、*const T as usize。

它不做检查：300u16 as u8 静默得到 44，可能完全不是预期值。安全转换用 From（保证无损）与 TryFrom（可能失败返回 Err）。

as 还能做 unsizing 强转（&String as &str 走 deref、&T as *const T）。数值转换的默认规则在 Rust 参考里有精确表格，涉及溢出时建议先查表。', '', '类型系统', '', 112 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'as 类型转换');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'grapheme 字素簇', '用户感知字符需第三方库切分', 'Unicode 中用户看到的一个字符（grapheme cluster，字素簇）可能由多个 char 组成：e 加组合重音符是两个标量值；emoji 家庭组合用 ZWJ 连接多个 emoji；国旗是两个区域指示符；键帽 emoji 是数字加 U+20E3。

因此 chars().count() 经常与用户感知的字数不符，按 char 反转字符串甚至会拆散组合序列。

std 不提供字素切分（需要完整 Unicode 表），标准做法是 unicode-segmentation crate 的 s.graphemes(true)。显示宽度还要 east-asian-width 类库。', '', '进阶', '', 113 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'grapheme 字素簇');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '生命周期常见错误', '借用报错的模式与破解思路', '高频借用错误：E0106 返回引用缺生命周期标注——先想返回值是否真的该借自参数；E0597 引用的数据活得不够久——把数据声明移到引用之前，或改为返回拥有所有权的值。

循环里边迭代边 push 触发 E0502——改用索引循环或先收集；闭包捕获后外层还要用——加 move 或先 clone；&mut 传进函数后还想用——靠自动 reborrow 或显式 &mut *r。

通用破解思路按优先级：缩短借用的活跃区间、返回值改为 String/Vec 等拥有类型、Clone 一份、用索引代替引用、必要时 Rc<RefCell<T>>。', '', '所有权', '', 114 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '生命周期常见错误');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Box<T> 基础用法', '堆分配指针的基本用法与自动释放', 'Box<T> 把值分配到堆上，栈上只保存一个 8 字节的指针。用 Box::new(value) 创建，离开作用域时自动释放堆内存，无需手动 free。

Box 实现了 Deref 和 DerefMut，可以用 *b 读写内部值，也能直接调用内部值的方法（自动解引用）。Box 可以像普通值一样移动和传参。

典型用途：数据很大想放堆上（如大数组）、递归类型、trait 对象 Box<dyn Trait>。注意 Box 的 clone 是深拷贝，会复制整份堆数据，不是共享。', '', '智能指针', '', 115 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Box<T> 基础用法');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Box 与递归类型', '用 Box 给递归类型一个确定大小', 'Rust 编译期必须知道每个类型的大小。链表这类递归结构如果直接内嵌自身，大小就是无穷的，编译会报 E0072（递归类型无限大小）。

把递归字段包进 Box<List> 后，指针大小固定为 8 字节，整个类型大小随之确定。Box 是表达树、链表等递归结构最常用的手段。

经典模式：enum List { Cons(i32, Box<List>), Nil }，Nil 是终止节点。构造时逐层 Box::new，析构时编译器自动递归释放内存。', 'enum List {
    Cons(i32, Box<List>),
    Nil,
}

use List::{Cons, Nil};

fn sum(list: &List) -> i32 {
    match list {
        Cons(v, next) => v + sum(next),
        Nil => 0,
    }
}

fn main() {
    let list = Cons(1, Box::new(Cons(2, Box::new(Cons(3, Box::new(Nil))))));
    println!("sum = {}", sum(&list));
}', '智能指针', '', 116 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Box 与递归类型');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Rc 引用计数', '单线程共享所有权的计数指针', 'Rc<T>(Reference Counted)让多个指针共享同一份堆数据，内部维护计数器：Rc::clone 加一，Rc 离开作用域减一，归零时释放数据。

用 Rc::strong_count(&rc) 可查看当前计数。注意 Rc::clone 只复制指针并增加计数，开销极小，不像深拷贝那样复制数据。

Rc 只能用于单线程，跨线程要用 Arc。Rc 也不允许修改内部数据（不可变共享），需要修改时配合 RefCell 组成 Rc<RefCell<T>>。', 'use std::rc::Rc;

fn main() {
    let a = Rc::new(String::from("hello"));
    println!("count = {}", Rc::strong_count(&a));

    let b = Rc::clone(&a);
    {
        let c = Rc::clone(&a);
        println!("count = {}", Rc::strong_count(&a));
        println!("c = {}", c);
    }

    println!("after drop: count = {}", Rc::strong_count(&a));
    println!("a = {}, b = {}", a, b);
}', '智能指针', '', 117 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Rc 引用计数');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'RefCell 运行时借用检查', '违反借用规则会 panic 而非编译错误', 'RefCell 的借用规则与普通引用一致：同一时刻要么多个不可变借用，要么一个可变借用。区别在于检查时机——编译期 vs 运行时。

如果已经持有 borrow() 再调用 borrow_mut()，程序立即 panic，信息类似 already borrowed: BorrowMutError。用 try_borrow / try_borrow_mut 可返回 Result 避免 panic。

常见坑：在一个表达式里同时 borrow 和 borrow_mut，例如 cell.borrow_mut().push(cell.borrow().len()) 会 panic。应把借用拆到不同作用域，或用 drop(v) 提前释放守卫。', '', '智能指针', '', 118 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'RefCell 运行时借用检查');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Rc 与 RefCell 组合', '单线程可共享可修改的标准组合', 'Rc 提供共享但不可变，RefCell 提供可修改但不共享，组合成 Rc<RefCell<T>> 就得到「多方可读写的共享数据」，这是单线程 Rust 中最常见的模式。

使用时先 Rc::clone 分发所有权，修改端调用 borrow_mut()，读取端调用 borrow()。整个结构只能在单线程使用。

典型例子：多个对象共同持有一个可变状态（如多个 Widget 共享同一个环境）、图的节点互指。跨线程版本则换成 Arc<Mutex<T>>。', 'use std::cell::RefCell;
use std::rc::Rc;

fn main() {
    let counter = Rc::new(RefCell::new(0));

    let c1 = Rc::clone(&counter);
    let c2 = Rc::clone(&counter);

    *c1.borrow_mut() += 1;
    *c2.borrow_mut() += 10;
    *counter.borrow_mut() += 100;

    println!("counter = {}", counter.borrow());
}', '智能指针', '', 119 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Rc 与 RefCell 组合');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Arc 原子引用计数', '可跨线程共享的线程安全计数指针', 'Arc<T>(Atomic Reference Counted)与 Rc 功能相同，但计数器用原子操作更新，因此可以安全地跨线程共享，代价是原子操作比 Rc 的普通计数略慢。

thread::spawn 要求闭包是 ''static，配合 move 闭包把 Arc::clone 出的句柄移入线程，多个线程即可读取同一份数据。

Arc 同样是不可变共享。要在多线程下修改数据，需要 Arc<Mutex<T>> 或 Arc<RwLock<T>>。单线程场景请用 Rc，避免无谓的原子开销。', 'use std::sync::Arc;
use std::thread;

fn main() {
    let data = Arc::new(vec![1, 2, 3, 4, 5]);
    let mut handles = vec![];

    for i in 0..3 {
        let d = Arc::clone(&data);
        handles.push(thread::spawn(move || {
            println!("thread {} sees {:?}", i, d);
        }));
    }

    for h in handles {
        h.join().unwrap();
    }

    println!("count = {}", Arc::strong_count(&data));
}', '智能指针', '', 120 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Arc 原子引用计数');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Mutex 互斥锁', '同一时刻只允许一个线程访问数据', 'Mutex<T> 保护内部数据：调用 lock() 获得 MutexGuard，拿到后才能读写；Guard 离开作用域自动解锁（RAII），不需要手动 unlock。

lock() 返回 Result：如果持有锁的线程 panic 了，锁会「中毒」，lock 返回 Err，可以 unwrap 或处理 PoisonError。

注意同一线程对未释放的 Mutex 二次 lock 会死锁。锁的粒度要小，避免在持锁期间做 IO 或调用未知代码。', 'use std::sync::{Arc, Mutex};
use std::thread;

fn main() {
    let counter = Arc::new(Mutex::new(0));
    let mut handles = vec![];

    for _ in 0..10 {
        let c = Arc::clone(&counter);
        handles.push(thread::spawn(move || {
            let mut num = c.lock().unwrap();
            *num += 1;
        }));
    }

    for h in handles {
        h.join().unwrap();
    }

    println!("result = {}", *counter.lock().unwrap());
}', '智能指针', '', 121 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Mutex 互斥锁');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'RwLock 读写锁', '读共享写独占的并发控制锁', 'RwLock<T> 允许多个读锁并存，但写锁独占：read() 返回 RwLockReadGuard，write() 返回 RwLockWriteGuard，都有 RAII 自动释放。

适合读多写少的场景，例如配置、缓存。写锁等待时新的读请求也可能被阻塞，要警惕写饥饿与持锁时间过长。

与 Mutex 一样 read/write 返回 Result 以处理中毒。高并发下 std 的实现性能不足时，可考虑 parking_lot 或锁分片。', '', '智能指针', '', 122 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'RwLock 读写锁');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Arc 与 Mutex 组合模式', '多线程共享可变状态的标准配方', 'Arc<Mutex<T>> 是多线程共享可变数据的标准模式：Arc 负责跨线程共享所有权，Mutex 负责互斥访问，两者缺一不可。

每个线程拿到 Arc::clone 的句柄，进入临界区前 lock().unwrap()，操作完 Guard 自动释放。锁内代码尽量短。

变体：读多写少用 Arc<RwLock<T>>；简单计数可用 AtomicUsize 等原子类型替代，开销更小且免锁。', 'use std::sync::{Arc, Mutex};
use std::thread;

fn main() {
    let scores = Arc::new(Mutex::new(vec![0; 3]));

    let mut handles = vec![];
    for id in 0..3 {
        let s = Arc::clone(&scores);
        handles.push(thread::spawn(move || {
            for _ in 0..100 {
                s.lock().unwrap()[id] += 1;
            }
        }));
    }

    for h in handles {
        h.join().unwrap();
    }

    println!("{:?}", scores.lock().unwrap());
}', '智能指针', '', 123 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Arc 与 Mutex 组合模式');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Weak 弱引用', '不增加计数的弱引用防止循环', 'Weak<T> 是 Rc/Arc 的弱引用版本：通过 Rc::downgrade 创建，不增加强计数，因此不会阻止数据被释放。

数据是否存活由强计数决定；弱引用访问前必须 upgrade()，返回 Option<Rc<T>>——数据已释放则为 None。

典型用途：父持子用 Rc，子指父用 Weak，打破引用循环；缓存中保存 Weak，对象无人使用时自动失效。', 'use std::rc::{Rc, Weak};

fn main() {
    let strong = Rc::new(5);
    let weak: Weak<i32> = Rc::downgrade(&strong);

    println!("strong = {}", Rc::strong_count(&strong));
    println!("weak = {}", Rc::weak_count(&strong));
    println!("upgrade = {:?}", weak.upgrade());

    drop(strong);
    println!("after drop: {:?}", weak.upgrade());
}', '智能指针', '', 124 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Weak 弱引用');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '引用循环与内存泄漏', 'Rc 循环引用导致泄漏与 Weak 破解', 'Rc 的释放依赖计数归零。如果两个 Rc 互相引用（A 持有 B，B 持有 A），计数永远不为零，内存泄漏——这在 Rust 里是安全的逻辑错误，不是 UB。

经典场景：双向链表、父子节点互指。mem::drop 无法解决，因为 drop 只减少自己持有的那份计数。

破解方法：把「回指」方向改成 Weak。原则是所有权构成有向无环图，反向引用一律用 Weak<T>，访问时 upgrade() 并处理 None 分支。', '', '智能指针', '', 125 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '引用循环与内存泄漏');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Cow 写时克隆', '读取零拷贝修改才克隆的策略', 'Cow<''a, B>(Clone on Write)是枚举：Borrowed(&''a B) 或 Owned(B::Owned)。读取时零拷贝借用，需要修改时才克隆为拥有所有权的版本。

典型签名 fn normalize(s: &str) -> Cow<str>：不需要修改的路径返回 Cow::Borrowed，避免分配；需要修改时用 to_mut() 触发克隆。

标准库很多 API 返回 Cow，如 String::from_utf8_lossy、Path::to_string_lossy。写处理字符串的可复用函数时，Cow 能显著减少分配。', 'use std::borrow::Cow;

fn remove_spaces(input: &str) -> Cow<str> {
    if input.contains('' '') {
        Cow::Owned(input.replace('' '', ""))
    } else {
        Cow::Borrowed(input)
    }
}

fn main() {
    let a = remove_spaces("no_space");
    let b = remove_spaces("has space");
    println!("{} borrowed={}", a, matches!(a, Cow::Borrowed(_)));
    println!("{} owned={}", b, matches!(b, Cow::Owned(_)));
}', '智能指针', '', 126 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Cow 写时克隆');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Pin 与自引用', '钉住内存位置支撑自引用结构', '自引用结构（字段指向自身另一字段）移动后会悬空。普通 Rust 值都可移动，Pin<P> 通过「钉住」指针来承诺：被钉住的值在 Drop 前不会被移动。

Pin 是库级概念，核心 API 有 Pin::new、Box::pin；只有类型未实现 Unpin 时 Pin 才有约束力，而绝大多数类型自动实现 Unpin，Pin 对它们无效果。

日常很少直接写 Pin，但异步生态无处不在：async fn 生成的 Future 是自引用状态机，executor poll 的正是 Pin<&mut F>。', '', '进阶', '', 127 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Pin 与自引用');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Deref 与 DerefMut', '解引用强制转换背后的 trait', '*d 实际调用 Deref::deref(&self) -> &Target。实现 Deref 后 &Box<T> 可自动转成 &T，这叫 deref coercion（解引用强制转换），String 能传给 &str 参数就靠它。

DerefMut 对应可变场景 *d = v。强制转换按链路进行：&&String -> &String -> &str，方法调用时编译器自动插入 & 与 *。

注意：不要滥用 Deref 模拟继承，它会带来意外转换和方法遮蔽。智能指针、newtype 包装类型才是正当用途。', 'use std::ops::{Deref, DerefMut};

struct MyBox<T>(T);

impl<T> Deref for MyBox<T> {
    type Target = T;
    fn deref(&self) -> &T {
        &self.0
    }
}

impl<T> DerefMut for MyBox<T> {
    fn deref_mut(&mut self) -> &mut T {
        &mut self.0
    }
}

fn show(s: &str) {
    println!("{s}");
}

fn main() {
    let b = MyBox(String::from("hello deref"));
    show(&b); // &MyBox<String> 自动转成 &str
    let mut v = MyBox(vec![1, 2]);
    v.push(3); // 通过 DerefMut 调用 Vec 的方法
    println!("{:?}", *v);
}', '智能指针', '', 128 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Deref 与 DerefMut');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Box 与 trait 对象', 'Box<dyn Trait> 实现运行期多态', 'Box<dyn Trait> 是 trait 对象：胖指针包含数据指针加 vtable（虚函数表）指针，调用方法时动态分派，运行时决定调用哪个实现。

当需要把不同类型的值放进同一个集合（如 Vec<Box<dyn Animal>>），或函数要返回多种类型之一时，trait 对象是唯一选择。

代价：失去内联与静态分派优化、只能调用 trait 声明的方法。能静态分派（泛型加 impl Trait）时优先泛型，需要异构集合时再用 dyn。', '', '智能指针', '', 129 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Box 与 trait 对象');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '智能指针选型', '按场景选择 Box Rc Arc 与锁', '单一所有权、需要堆分配或递归/trait 对象：Box<T>。单线程共享只读：Rc<T>。跨线程共享只读：Arc<T>。

需要修改：单线程用 Cell（Copy 小类型）或 RefCell（一般类型），与共享组合成 Rc<RefCell<T>>；多线程用 Arc<Mutex<T>> 或 Arc<RwLock<T>>。

读多写少的惰性克隆场景考虑 Cow；打破引用循环用 Weak。原则：先用最简单的所有权（直接持有、借用），不够再逐级加智能指针。', '', '智能指针', '', 130 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '智能指针选型');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Option 的 map 与 map_or', '不拆包也能变换 Option 里的值', 'map 把 Option<T> 变成 Option<U>：Some 值经过闭包变换，None 原样保留，避免嵌套 match。map_or(default, f) 一步到位：Some 用 f，None 返回 default。

map_or_else(default_fn, f) 的默认值用闭包惰性计算，默认值昂贵时用它可以避免白算。

链式 a.map(f).map(g) 等价于 a.map(|x| g(f(x)))；但如果 f 本身返回 Option，应改用 and_then 压平，否则会嵌套两层。', 'fn expensive_default() -> i32 {
    println!("computing default...");
    -1
}

fn main() {
    let name: Option<String> = Some("rust".to_string());
    let len = name.map(|s| s.len());
    println!("{:?}", len); // Some(4)

    let none: Option<String> = None;
    println!("{:?}", none.map(|s| s.len())); // None

    let a = Some(3).map_or(0, |x| x * 10);
    let b: Option<i32> = None;
    let c = b.map_or(0, |x| x * 10);
    println!("a = {a}, c = {c}");

    let d = b.map_or_else(|| expensive_default(), |x| x);
    println!("d = {d}");
}', '错误处理', '', 131 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Option 的 map 与 map_or');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Option 的 and_then 链式', '返回 Option 的函数链式压平', 'and_then(f) 要求 f: FnOnce(T) -> Option<U>，self 是 Some 就继续、None 就短路，把「每一步都可能失败」的链条写成一条线，避免 Option<Option<T>>。

对比：map 的闭包返回 U，and_then 的闭包返回 Option<U>。链上任何一步为 None，整体就是 None。

and_then 还有 Result 版本，错误类型需一致。实际函数内部也常与 ? 配合：用 ? 展开后再组合调用。', 'fn find_user(id: u32) -> Option<String> {
    if id == 1 { Some("alice".into()) } else { None }
}

fn find_email(user: &str) -> Option<String> {
    if user == "alice" { Some("a@x.com".into()) } else { None }
}

fn main() {
    let email = find_user(1)
        .and_then(|u| find_email(&u))
        .map(|e| e.to_uppercase());
    println!("{:?}", email); // Some("A@X.COM")

    let miss = find_user(2).and_then(|u| find_email(&u));
    println!("{:?}", miss); // None
}', '错误处理', '', 132 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Option 的 and_then 链式');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Option 的 or 与 unwrap_or 家族', '提供后备值的各种姿势', 'or(opt2)：self 是 None 时返回 opt2（立即求值）；or_else(f) 惰性生成后备。unwrap_or(v) 直接取值或默认值；unwrap_or_else(f) 惰性；unwrap_or_default() 用 Default。

取引用时配合 as_ref()：opt.as_ref().unwrap_or(&default)。Result 同样存在 or / unwrap_or 系列。

选择原则：默认值便宜用 unwrap_or，昂贵或有副作用用 _else 版本，类型实现了 Default 时用 _default 最简洁。', 'fn main() {
    let a: Option<i32> = None;
    println!("{}", a.or(Some(2)).unwrap()); // 2

    let b: Option<i32> = None;
    println!("{}", b.unwrap_or(10)); // 10

    let c: Option<String> = None;
    println!("''{}''", c.unwrap_or_default()); // 空串

    let d: Option<String> = None;
    let v = d.unwrap_or_else(|| {
        println!("lazy compute");
        "fallback".to_string()
    });
    println!("{v}");
}', '错误处理', '', 133 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Option 的 or 与 unwrap_or 家族');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Option 的 take 与 replace', '取出所有权留下 None 或新值', 'take() 把 Option<T> 的值移出，原位置留下 None，等价于 mem::replace(&mut opt, None)。常用于「消费一次即失效」的状态字段。

replace(v) 用新值替换并返回旧值：let old = opt.replace(new)。配合结构体的 Option 字段可实现 take 语义的状态机。

对非 Option 类型，std::mem::take(&mut v) 用 Default 替换并返回旧值，mem::replace(&mut v, new) 则更通用。', '', '错误处理', '', 134 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Option 的 take 与 replace');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Option 的 as_ref 与 as_mut', '把 Option<T> 变成 Option<&T> 再借用', 'match 或 unwrap 会消耗 Option<T> 的所有权。as_ref() 得到 Option<&T>，as_mut() 得到 Option<&mut T>，只借用不拿走，原 Option 保持可用。

典型场景：只想读一下值但之后还要用 opt；在 &self 方法里访问 Option 字段。as_deref() 更进一步，把 Option<String> 变成 Option<&str>。

反向操作：Option<&T> 对 Copy 类型用 copied() 得到 Option<T>，对可克隆类型用 cloned() 克隆出 owned 版本。', '', '错误处理', '', 135 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Option 的 as_ref 与 as_mut');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Option 的 zip 与 flatten', '组合两个 Option 或压平嵌套', 'zip(other)：两个都是 Some 时返回 Some((a, b))，任一为 None 则 None，适合「两个都有效才有意义」的场景，如同时取宽高。

flatten() 把 Option<Option<T>> 压平成 Option<T>，常出现在 map 返回 Option 之后，比手写两层 match 清爽。

transpose() 在 Option<Result<T, E>> 与 Result<Option<T>, E> 之间转换，是与 ? 配合处理「可选且可能失败」的利器。', 'fn main() {
    let a = Some(2);
    let b = Some(3);
    println!("{:?}", a.zip(b)); // Some((2, 3))
    println!("{:?}", Some(2).zip(None::<i32>)); // None

    let nested: Option<Option<i32>> = Some(Some(5));
    println!("{:?}", nested.flatten()); // Some(5)

    let pairs = [(Some(1), Some(2)), (Some(3), None)];
    let summed: Vec<i32> = pairs
        .into_iter()
        .filter_map(|(x, y)| x.zip(y).map(|(m, n)| m + n))
        .collect();
    println!("{:?}", summed); // [3]
}', '错误处理', '', 136 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Option 的 zip 与 flatten');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Result 的 map_err', '统一转换错误类型', 'map_err(f) 只对 Err 生效：f: FnOnce(E) -> F，把错误变换成另一个类型；Ok 分支原样通过。最常用于把底层错误统一成自定义错误类型。

典型链：do_io().map_err(|e| MyError::Io(e))?。若已为底层错误实现 From，用 ? 自动转换即可省略 map_err。

相反方向是 map（变换 Ok 值）。两者串联 result.map(f).map_err(g) 可同时处理两个分支。', 'use std::num::ParseIntError;

#[derive(Debug)]
struct AppError(String);

fn parse_positive(s: &str) -> Result<u32, AppError> {
    let n: u32 = s
        .parse()
        .map_err(|e: ParseIntError| AppError(format!("parse fail: {e}")))?;
    if n == 0 {
        return Err(AppError("must be positive".into()));
    }
    Ok(n)
}

fn main() {
    println!("{:?}", parse_positive("42"));
    println!("{:?}", parse_positive("abc"));
    println!("{:?}", parse_positive("0"));
}', '错误处理', '', 137 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Result 的 map_err');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Result 的 or_else 恢复', 'Err 时尝试后备方案', 'or_else(f)：self 为 Err 时用 f(err) 生成新的 Result，常用于「主路径失败就降级」：读缓存失败读磁盘、主服务器失败切备机。

f 的返回错误类型可以不同，因此 or_else 也能顺带转换错误类型。or(r2) 是立即求值版本。

对比 map_err：map_err 只改错误不做恢复；or_else 可以尝试另一条路让整体变回 Ok。链式 or_else 可实现多级降级。', '', '错误处理', '', 138 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Result 的 or_else 恢复');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Result 的 and 组合', '短路式合并两个 Result', 'and(other)：self 为 Ok 时返回 other，为 Err 时直接返回自己的 Err。两个 Result 的错误类型必须相同，任一步失败整体失败。

and_then(f) 是函数版：f: FnOnce(T) -> Result<U, E>，把多个易失败步骤串成一条链，任一失败即短路，错误原样上传。

实际开发中 ? 往往更直观：先 a()? 再 b()?。and/and_then 适合在不能写语句的闭包或简洁表达式里使用。', '', '错误处理', '', 139 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Result 的 and 组合');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Result 的 ok 与 transpose', 'Result 与 Option 互相转换', 'ok() 丢弃错误信息：Ok(v) 变 Some(v)，Err 变 None；err() 相反取错误侧。适合错误信息无用、只关心成功值的场景。

transpose() 双向转换 Result<Option<T>, E> 与 Option<Result<T, E>>，在迭代 Option<Result> 或给 ? 铺路时非常关键。

典型写法：opt_result.transpose()? 一步得到 Option<T>，同时处理「可能没有」和「可能失败」两种情况。', 'fn main() {
    let r: Result<i32, String> = Ok(3);
    println!("{:?}", r.ok()); // Some(3)

    let e: Result<i32, String> = Err("bad".into());
    println!("{:?}", e.ok()); // None

    let x: Option<Result<i32, String>> = Some(Ok(1));
    let y: Result<Option<i32>, String> = x.transpose();
    println!("{:?}", y); // Ok(Some(1))

    let back: Option<Result<i32, String>> = y.transpose();
    println!("{:?}", back);
}', '错误处理', '', 140 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Result 的 ok 与 transpose');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'ok_or 与 ok_or_else', '把 None 升级成带错误信息的 Err', 'Option 没有错误信息，ok_or(e) 把 None 变成 Err(e)、Some 变成 Ok：opt.ok_or("missing")? 是函数里最常见的写法之一。

ok_or_else(f) 惰性构造错误，错误构造昂贵（分配字符串、格式化）时用。思路与 unwrap_or 家族一致：便宜立即求值，昂贵用闭包。

配合 ? 可把「查不到」自然纳入错误流：let user = map.get(&id).ok_or(AppError::NotFound)?;', '', '错误处理', '', 141 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'ok_or 与 ok_or_else');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '? 运算符与 From 转换', '? 自动做错误类型的 From 转换', 'expr? 等价于 match expr { Ok(v) => v, Err(e) => return Err(e.into()) }。关键在 .into()：? 会自动调用 From::from 把底层错误转成函数声明的错误类型。

因此要在一个函数里用 ? 传播多种错误，只需让函数错误类型为每种底层错误实现 From。std 内置恒等转换 From<T> for T。

Box<dyn Error> 几乎能为任何 std 错误提供 From，所以 fn main() -> Result<(), Box<dyn Error>> 是快速写原型的利器。', 'use std::error::Error;
use std::num::ParseIntError;

fn sum_two(a: &str, b: &str) -> Result<i32, ParseIntError> {
    let x: i32 = a.parse()?; // parse 错误自动向上传播
    let y: i32 = b.parse()?;
    Ok(x + y)
}

fn main() -> Result<(), Box<dyn Error>> {
    println!("{}", sum_two("1", "2")?);
    match sum_two("1", "x") {
        Ok(v) => println!("{v}"),
        Err(e) => println!("error: {e}"),
    }
    Ok(())
}', '错误处理', '', 142 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '? 运算符与 From 转换');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '? 在 Option 中的使用', 'Option 链里同样可以用问号', '在返回 Option 的函数中，? 作用于 Option：Some(v) 展开为 v，None 直接 return None。这让可选值的链式查找写得像普通代码。

注意返回类型必须匹配：返回 Result 的函数不能对 Option 用 ?（先用 ok_or 转成 Result），反之亦然。

闭包里也能用 ?，只要闭包返回 Option/Result。惯用法：迭代器 map 出 Option 后 collect 成 Option<Vec<_>>，任一步 None 则整体 None。', 'fn first_char(s: &str) -> Option<char> {
    s.chars().next()
}

fn parse_head_digit(s: &str) -> Option<u32> {
    let c = first_char(s)?;
    c.to_digit(10)
}

fn main() {
    println!("{:?}", parse_head_digit("7abc")); // Some(7)
    println!("{:?}", parse_head_digit("xyz")); // None
    println!("{:?}", parse_head_digit("")); // None

    let v: Option<Vec<i32>> = ["1", "2", "3"]
        .iter()
        .map(|s| s.parse().ok())
        .collect();
    println!("{:?}", v); // Some([1, 2, 3])
}', '错误处理', '', 143 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '? 在 Option 中的使用');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '自定义错误类型三件套', 'Display Error From 一个不能少', '规范的自定义错误类型做三件事：实现 Display（给人看的消息）、实现 std::error::Error（标记为错误、可进错误链）、为底层错误实现 From（让 ? 自动转换）。

枚举是组织错误的好方式：每个变体对应一类失败，如 Io(std::io::Error)、Parse(ParseIntError)，各写一个 From 转换。

不想手写可用 thiserror 派生这些样板（库代码常用）；应用层常用 anyhow 直接装箱。理解三件套后再用宏才不会心虚。', 'use std::fmt;
use std::num::ParseIntError;

#[derive(Debug)]
enum MyError {
    Empty,
    Parse(ParseIntError),
}

impl fmt::Display for MyError {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        match self {
            MyError::Empty => write!(f, "input is empty"),
            MyError::Parse(e) => write!(f, "parse error: {e}"),
        }
    }
}

impl std::error::Error for MyError {}

impl From<ParseIntError> for MyError {
    fn from(e: ParseIntError) -> Self {
        MyError::Parse(e)
    }
}

fn parse(s: &str) -> Result<i32, MyError> {
    if s.is_empty() {
        return Err(MyError::Empty);
    }
    Ok(s.parse()?) // ParseIntError 自动转 MyError
}

fn main() {
    println!("{:?}", parse("12"));
    println!("{:?}", parse(""));
    println!("{}", parse("ab").unwrap_err());
}', '错误处理', '', 144 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '自定义错误类型三件套');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'std::error::Error trait', '错误类型的统一接口', 'Error trait 只要求 Debug + Display，本身几乎没有强制方法；source(&self) -> Option<&(dyn Error + ''static)> 返回底层原因，默认 None。

它是生态的通用货币：Box<dyn Error>、anyhow、各种错误报告器都依赖它。实现了 Error，你的错误就能进入一切通用错误处理设施。

对象安全：dyn Error 可直接用；跨线程场景用 Box<dyn Error + Send + Sync>。自定义错误时顺手实现 Error，成本极低收益很大。', '', '错误处理', '', 145 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'std::error::Error trait');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '错误链与 source 方法', '像剥洋葱一样打印错误原因链', '底层错误被包进上层错误后，通过 source() 形成一条链：应用错误 -> IO 错误 -> 更底层原因。打印整条链能保留全部上下文。

遍历方式：let mut cur = err.source(); while let Some(e) = cur { 打印; cur = e.source(); }。anyhow 的 {:#} 格式化就是自动打印这条链。

实现 source 时要返回真正的底层错误引用；thiserror 会自动识别名为 source 的字段，或可用 #[source] 标注。', 'use std::error::Error;
use std::fmt;

#[derive(Debug)]
struct DbError;

impl fmt::Display for DbError {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        write!(f, "database connection failed")
    }
}

impl Error for DbError {
    fn source(&self) -> Option<&(dyn Error + ''static)> {
        Some(&InnerError)
    }
}

#[derive(Debug)]
struct InnerError;

impl fmt::Display for InnerError {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        write!(f, "timeout after 3s")
    }
}

impl Error for InnerError {}

fn main() {
    let err: Box<dyn Error> = Box::new(DbError);
    println!("error: {err}");
    let mut cur = err.source();
    while let Some(e) = cur {
        println!("caused by: {e}");
        cur = e.source();
    }
}', '错误处理', '', 146 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '错误链与 source 方法');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '库的错误处理策略', '库应暴露精确可匹配的错误类型', '库的调用者需要程序化地处理错误（重试、降级、提示），所以库应定义自己的具体错误枚举，而不是返回 Box<dyn Error> 或 String。

每个公共 API 的 Err 类型要文档化；为底层错误实现 From 方便调用方用 ?；实现 std::error::Error 以便组合进更大的系统。

经典参考是 std::io::Error 的结构化设计：用 kind() 返回 ErrorKind 枚举，调用方可以 match 后精确响应，而不是解析字符串。', '', '错误处理', '', 147 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '库的错误处理策略');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '应用的错误处理策略', '应用层用统一错误向上汇报', '应用（二进制）的顶层只负责把错误报告给人，不需要被程序化匹配，因此常用 anyhow::Result<T> 统一装箱，到处用 ? 传播，最后由 main 打印。

在边界处添加上下文：用 .context("reading config") 之类的标注说明「当时在做什么」，比裸错误信息有用得多。

原则：库用具体类型，应用用 anyhow；在库与应用的边界做一次类型收敛；只有不可恢复的 bug 才交给 panic。', '', '错误处理', '', 148 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '应用的错误处理策略');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'panic 的本质', 'panic 是不可恢复错误的失控信号', 'panic! 表示程序遇到了无法继续的 bug（数组越界、unwrap 一个 None）。默认行为是展开栈（unwind），沿途调用 Drop，并打印位置与回溯（设 RUST_BACKTRACE=1 看完整栈）。

panic 不该用于普通错误输入——那是 Result 的职责。约定：库尽量返回 Result，panic 留给「违反契约」的程序错误。

panic 信息包含文件与行号，调试时配合 backtrace 定位。展开过程是线程级的：一个线程 panic 不影响其他线程。', '', '错误处理', '', 149 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'panic 的本质');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'unwind 与 abort 策略', 'panic 的两种收尾方式', 'unwind（默认）：panic 后逐帧展开调用栈，执行沿途 Drop，资源被正常清理，线程 panic 可被 join 观察到。abort：立即终止整个进程，不做清理，二进制更小更快。

在 Cargo.toml 里写 [profile.release] panic = "abort" 可切换；FFI 边界、嵌入式常用 abort。注意 abort 模式下 catch_unwind 失效。

持锁线程 panic 会让 Mutex 中毒，之后 lock 返回 Err；这是 unwind 语义下保护数据一致性的机制。', '', '错误处理', '', 150 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'unwind 与 abort 策略');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'catch_unwind 捕获 panic', '在指定边界拦住 panic 继续运行', 'std::panic::catch_unwind(f) 执行闭包并返回 Result：闭包 panic 时捕获为 Err(Box<dyn Any>)，进程得以继续。常用于测试框架、FFI 边界、插件隔离。

它不是常规错误处理手段，滥用会破坏 panic 的「程序有 bug」语义。跨边界的闭包需 UnwindSafe，可变引用会自动不满足，可用 AssertUnwindSafe 明确表态。

配合 std::panic::set_hook 可自定义 panic 时的输出（如上报崩溃日志），hook 在展开前执行。', 'use std::panic::{catch_unwind, AssertUnwindSafe};

fn may_panic(v: i32) {
    if v < 0 {
        panic!("negative input: {v}");
    }
    println!("ok: {v}");
}

fn main() {
    let r1 = catch_unwind(|| may_panic(1));
    println!("r1 ok? {}", r1.is_ok());

    let r2 = catch_unwind(AssertUnwindSafe(|| may_panic(-1)));
    match r2 {
        Ok(()) => println!("no panic"),
        Err(e) => println!("caught panic: {:?}", e.downcast_ref::<String>()),
    }

    println!("program continues");
}', '错误处理', '', 151 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'catch_unwind 捕获 panic');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'expect 与 unwrap 的选择', 'unwrap 加一句上下文就是 expect', 'unwrap() 在 Err/None 时 panic，信息只有 called unwrap on an Err value；expect("msg") 会先打印你的消息，定位问题时天壤之别。

经验法则：测试、示例、原型随意 unwrap；生产代码中「逻辑上不可能失败」的地方用 expect 写明为什么不可能；可能失败的输入一律走 Result。

expect 的消息写「期望什么为真」而非「发生了什么」，例如 expect("config must exist after init")。对 Option 同理。', 'fn main() {
    let v: Result<i32, _> = "42".parse();
    let n = v.expect("hardcoded number should parse");
    println!("{n}");

    let maybe: Option<i32> = Some(7);
    println!("{}", maybe.expect("must exist"));

    // 可能失败的输入走 Result 而不是 expect
    let user_input = "100";
    match user_input.parse::<u32>() {
        Ok(n) => println!("parsed {n}"),
        Err(e) => eprintln!("bad input: {e}"),
    }
}', '错误处理', '', 152 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'expect 与 unwrap 的选择');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '错误处理反模式', '这些写法让错误难以排查', '反模式一：对用户输入到处 unwrap/expect；反模式二：用 String 当错误类型（丢失结构与链）；反模式三：let _ = result 静默吞掉错误。

反模式四：把 panic 当流程控制（用 catch_unwind 接业务错误）；反模式五：map_err(|_| MyError) 丢弃原始错误，丢失 source 链。

替代方案：错误类型结构化（枚举加 source）、边界处补 context、必须忽略错误时写明注释并考虑记录日志。', '', '错误处理', '', 153 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '错误处理反模式');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'From 与 Into 错误转换', '实现 From 让 ? 自动转换错误', 'From<T> for E 定义 T 到 E 的转换，Into 是它的镜像（实现 From 自动获得 Into）。? 运算符正是调用 From::from 完成错误类型统一。

为每个底层错误实现一次 From，整个函数里的 ? 就畅通无阻。std 提供恒等的 From<T> for T，所以同类型转换自动成立。

Into 也常用于 API 设计：fn new(name: impl Into<String>) 同时接受 &str 和 String，让调用方更灵活。', 'use std::io;
use std::num::ParseIntError;

#[derive(Debug)]
enum AppError {
    Io(io::Error),
    Parse(ParseIntError),
}

impl From<io::Error> for AppError {
    fn from(e: io::Error) -> Self {
        AppError::Io(e)
    }
}

impl From<ParseIntError> for AppError {
    fn from(e: ParseIntError) -> Self {
        AppError::Parse(e)
    }
}

fn read_number(s: &str) -> Result<i32, AppError> {
    let n: i32 = s.parse()?; // ParseIntError -> AppError
    Ok(n)
}

fn main() {
    println!("{:?}", read_number("7"));
    println!("{:?}", read_number("x"));
}', '错误处理', '', 154 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'From 与 Into 错误转换');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Iterator trait 与 next 方法', '一切迭代从 next 开始', 'Iterator trait 只有一个必需方法：fn next(&mut self) -> Option<Self::Item>。每次调用推进一格，耗尽后返回 None。for 循环就是反复调用 next 的语法糖。

Item 是关联类型，决定迭代产出的元素类型。next 返回 Option 而非 panic，天然表达「迭代结束」。

手动调用 next 需要迭代器绑定为 mut。标准迭代器遵循 fuse 约定：返回 None 后再调用应继续返回 None。', 'fn main() {
    let v = vec![10, 20, 30];
    let mut it = v.iter();

    println!("{:?}", it.next()); // Some(10)
    println!("{:?}", it.next()); // Some(20)
    println!("{:?}", it.next()); // Some(30)
    println!("{:?}", it.next()); // None

    // for 循环背后的等价展开
    let mut it2 = v.iter();
    while let Some(x) = it2.next() {
        println!("{x}");
    }
}', '核心', '', 155 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Iterator trait 与 next 方法');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '迭代器适配器的惰性', 'map filter 不消费就什么都不做', 'map、filter、take 等适配器是惰性的：只是包装出新迭代器并记录变换逻辑，不消费任何元素，直到被 next、collect 等驱动才逐个计算。

这意味着可以零成本描述无限序列的处理管线；也意味着只写 v.iter().map(...) 而不消费，会一行代码都不执行（编译器给 unused 警告）。

惰性还带来融合优化：整条适配器链常在一次遍历中完成，中间不产生临时集合。要立即执行副作用时用 for_each 或 collect。', '', '核心', '', 156 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '迭代器适配器的惰性');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '消费适配器', '真正驱动迭代器运行的终结方法', '消费适配器（consuming adaptor）会吃掉迭代器并产出结果：collect、sum、count、fold、any、all、find、for_each、max、min、position 等。

它们内部就是循环调用 next。调用后迭代器被 move 掉，不能再用，除非重新创建。

写链式代码时最后必须落到一个消费适配器，否则整条链不会执行。常见 bug 就是只写了 map 忘了 collect 或 for 循环。', '', '核心', '', 157 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '消费适配器');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'collect 收集到各种集合', '一个方法收集成 Vec String Map', 'collect<B: FromIterator<Item>> 把迭代器收集成任意实现了 FromIterator 的集合：Vec、VecDeque、HashMap、BTreeMap、String、HashSet 等，目标类型由上下文推断。

收集 Result/Option 有特殊行为：Iterator<Item = Result<T, E>> 可 collect 成 Result<Vec<T>, E>，遇错短路，是批量解析的神器。

类型推断失败时用 turbofish：collect::<Vec<_>>()。String 可由 char 或 &str 的迭代收集。', 'use std::collections::{HashMap, HashSet};

fn main() {
    let v = vec![1, 2, 3];

    let doubled: Vec<i32> = v.iter().map(|x| x * 2).collect();
    println!("{:?}", doubled);

    let chars: String = [''r'', ''u'', ''s'', ''t''].iter().collect();
    println!("{chars}");

    let pairs = vec![("a", 1), ("b", 2)];
    let map: HashMap<&str, i32> = pairs.into_iter().collect();
    println!("{:?}", map.get("a"));

    let parsed: Result<Vec<i32>, _> = ["1", "2", "x"]
        .iter()
        .map(|s| s.parse::<i32>())
        .collect();
    println!("{:?}", parsed);

    let set: HashSet<i32> = [1, 1, 2, 3].into_iter().collect();
    println!("set len = {}", set.len());
}', '核心', '', 158 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'collect 收集到各种集合');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '自定义迭代器实现', '实现 next 打造自己的迭代器', '任何类型实现 Iterator 即可获得全部适配器方法（默认方法都基于 next）。只需定义 Item 关联类型并实现 next。

经典例子：斐波那契迭代器，内部保存当前状态，next 里检查并推进。结构体本身即状态机，可以随时被 take、zip、sum 组合。

如果迭代器支持双端，可实现 DoubleEndedIterator(next_back) 从而能用 rev()；长度已知则实现 ExactSizeIterator。', 'struct Fib {
    a: u64,
    b: u64,
    left: usize,
}

impl Iterator for Fib {
    type Item = u64;

    fn next(&mut self) -> Option<u64> {
        if self.left == 0 {
            return None;
        }
        self.left -= 1;
        let cur = self.a;
        let next = self.a + self.b;
        self.a = self.b;
        self.b = next;
        Some(cur)
    }
}

fn fib(n: usize) -> Fib {
    Fib { a: 0, b: 1, left: n }
}

fn main() {
    let v: Vec<u64> = fib(10).collect();
    println!("{:?}", v);
    println!("sum of first 20 fib = {}", fib(20).sum::<u64>());
}', '核心', '', 159 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '自定义迭代器实现');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'into_iter 三种获取方式', 'into_iter iter iter_mut 的区别', 'IntoIterator 的 into_iter() 按值消费容器，产出拥有所有权的元素（Vec<T> 产出 T），多用于 for 循环与需要拿走元素的场景。

iter() 产出 &T（借用），iter_mut() 产出 &mut T（可变借用，可原地修改）。这三者是进入迭代世界的三大入口。

for x in &v 等价于 v.iter()，for x in &mut v 等价于 v.iter_mut()，for x in v 等价于 v.into_iter()。数组自 2021 版起 into_iter 也按值。', 'fn main() {
    let v = vec![1, 2, 3];

    let mut v2 = v.clone();
    for x in v2.iter_mut() {
        *x *= 10;
    }
    println!("{:?}", v2);

    let sum: i32 = v.iter().sum();
    println!("sum = {sum}, v still usable: {:?}", v);

    let owned: Vec<String> = vec!["a".to_string(), "b".to_string()];
    for s in owned.into_iter() {
        println!("own {s}"); // s 是 String，不是 &String
    }
}', '核心', '', 160 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'into_iter 三种获取方式');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'iter 与 iter_mut 与 into_iter', '借用还是移动 按需求选择入口', '选择标准：只读用 iter()（产出 &T）；原地修改用 iter_mut()（产出 &mut T）；需要拿走所有权（元素非 Copy 且原容器不再使用）用 into_iter()。

性能上 iter 配合 copied()/cloned() 与 into_iter 差别不大，但 into_iter 少一次克隆，处理 String、Vec 等 owned 元素时更直接。

常见错误：for x in v 之后还想用 v（已被 move），编译器会建议改用 &v 或 v.iter()。反之只需读时不必 into_iter。', '', '核心', '', 161 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'iter 与 iter_mut 与 into_iter');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'enumerate 带索引迭代', '同时拿到下标和元素', 'enumerate() 把迭代器变成 (usize, Item) 的序列，从 0 开始计数，常用于需要下标的场景：带行号打印、按位置取模处理、构造以索引为键的 Map。

它只是轻量适配器，每次 next 附带一个计数，开销极小。zip(0..) 也能达到类似效果，但 enumerate 更语义化。

注意索引类型固定是 usize，且永远从 0 递增，与元素内容无关；配合 skip 也不会改变计数起点。', '', '核心', '', 162 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'enumerate 带索引迭代');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'zip 合并迭代器', '两个迭代器齐头并进', 'zip(other) 把两个迭代器配成对，产出 (a, b)，长度以较短者为准，短的耗尽就结束。常用于并行遍历两个切片、把键和值缝合成对。

经典用法：keys.zip(values).collect::<HashMap<_,_>>() 一步建表；(1..).zip(names) 给序列编号。

zip 是惰性的且只求值到较短序列为止，配合无限迭代器 (0..).zip(v) 是安全惯用法。', 'use std::collections::HashMap;

fn main() {
    let names = ["alice", "bob", "carol"];
    let scores = [90, 85, 77];

    let table: HashMap<&str, i32> = names.into_iter().zip(scores).collect();
    println!("{:?}", table.get("bob"));

    for (i, name) in (1..).zip(names) {
        println!("{i}. {name}");
    }

    let short = [1, 2];
    let long = ["a", "b", "c"];
    let pairs: Vec<_> = short.into_iter().zip(long).collect();
    println!("{:?}", pairs); // 只有两对
}', '核心', '', 163 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'zip 合并迭代器');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'chain 与 cycle', '串联两个序列或无限循环重复', 'chain(other) 把迭代器接在另一个后面，先走完 self 再走 other，适合拼接多个来源再统一处理。

cycle() 让迭代器无限循环重复，必须配合 take 等短路操作，否则永不停止。注意 cycle 会缓存原序列，要求迭代器可克隆。

两者结合可做轮询调度：workers.cycle().take(n) 均匀分配任务；zip 两个不同周期的序列生成排班表。', '', '核心', '', 164 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'chain 与 cycle');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'take 与 skip', '取前 N 个或跳过前 N 个', 'take(n) 只取前 n 个元素，之后返回 None，是把无限迭代器（cycle、repeat、0..）变成有限的安全闸门。

skip(n) 丢弃前 n 个，常用于「跳过表头」「跳过已处理页」。两者都是惰性适配器，可与其他适配器任意串联。

take_while(f)/skip_while(f) 是按条件版本：遇到第一个不满足的元素就停止或开始。注意 take(0) 是空迭代器。', '', '核心', '', 165 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'take 与 skip');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'step_by 步进', '每隔 N 个取一个元素', 'step_by(n) 从第一个元素开始，每隔 n-1 个取一个（步长为 n），如 (0..10).step_by(2) 产出 0、2、4、6、8。

n 必须大于等于 1，step_by(0) 会 panic。常用于采样、跳行读取、降采样展示。

手写替代：(0..).filter(|i| i % n == 0) 也能采样，但 step_by 更直接且不消耗中间元素。切片采样用 v.iter().step_by(k)。', '', '核心', '', 166 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'step_by 步进');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'fold 折叠', '带初始值的通用累积器', 'fold(init, f) 是最通用的消费适配器：f(acc, item) 逐个吸收元素，acc 类型任意，初值由 init 提供。sum、product、count 都是 fold 的特化。

因为 acc 类型任意，fold 可以构建任何东西：求和、拼接字符串、累加进 HashMap、实现手写状态机。

fold 立即求值且消耗迭代器。如果不需要初值、直接用首元素起步，用 reduce 更语义化。', 'fn main() {
    let v = [1, 2, 3, 4, 5];

    let sum = v.iter().fold(0, |acc, x| acc + x);
    println!("sum = {sum}");

    let product = v.iter().fold(1, |acc, x| acc * x);
    println!("product = {product}");

    let s = ["a", "b", "c"].iter().fold(String::new(), |mut acc, x| {
        if !acc.is_empty() {
            acc.push(''-'');
        }
        acc.push_str(x);
        acc
    });
    println!("{s}");

    let counts = ["a", "b", "a"].iter().fold(
        std::collections::HashMap::new(),
        |mut m, w| {
            *m.entry(w).or_insert(0) += 1;
            m
        },
    );
    println!("{:?}", counts);
}', '核心', '', 167 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'fold 折叠');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'reduce 归约', '无初值 用首元素当种子', 'reduce(f) 与 fold 类似但没有初值：用第一个元素作为种子，从第二个开始两两合并，返回 Option——空迭代器归约为 None。

适合「元素类型即累积类型」的场景：求 max、min、最长字符串，不必像 fold 那样造一个假初值。

空集合语义要注意：sum 空集合返回 0，而 reduce 返回 None，需要 unwrap_or 或 ? 处理。', 'fn main() {
    let v = [5, 1, 9, 3];
    let max = v.iter().reduce(|a, b| if a > b { a } else { b });
    println!("{:?}", max); // Some(9)

    let empty: Vec<i32> = vec![];
    println!("{:?}", empty.iter().reduce(|a, b| a.max(b))); // None

    let longest = ["rs", "rust", "go"]
        .iter()
        .reduce(|a, b| if a.len() >= b.len() { a } else { b })
        .unwrap();
    println!("longest = {longest}");
}', '核心', '', 168 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'reduce 归约');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'scan 带状态映射', '携带内部状态的惰性 map', 'scan(init, f) 是带状态的 map：f(state, item) 返回 Option<B>，None 会让迭代器就此终止，Some 则产出并继续，state 在闭包间持续演化。

典型用途：累加前缀和、运行计数、生成有内部状态的序列。与 fold 的区别：scan 是惰性适配器（产出序列），fold 是消费器（产出单值）。

state 的所有权在闭包间 move 进 move 出，可以用任意类型，如计数器、元组、HashMap。', 'fn main() {
    let v = [1, 2, 3, 4, 5];

    let prefix: Vec<i32> = v
        .iter()
        .scan(0, |acc, x| {
            *acc += x;
            Some(*acc)
        })
        .collect();
    println!("prefix sums = {:?}", prefix);

    // scan 返回 None 时迭代提前终止
    let stopped: Vec<i32> = [1, 2, 3, 100]
        .iter()
        .scan(0, |acc, x| {
            *acc += x;
            if *acc > 10 { None } else { Some(*acc) }
        })
        .collect();
    println!("{:?}", stopped); // [1, 3, 6]

    let fib: Vec<u64> = (0..10)
        .scan((0u64, 1u64), |(a, b), _| {
            let cur = *a;
            let next = *a + *b;
            *a = *b;
            *b = next;
            Some(cur)
        })
        .collect();
    println!("{:?}", fib);
}', '核心', '', 169 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'scan 带状态映射');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'flat_map 展平映射', 'map 之后再拍平一层', 'flat_map(f) 要求 f 返回一个可迭代对象（IntoIterator），它把每个元素映射成序列，再把所有序列首尾相接成一个流。

等价于 map(f).flatten()。经典场景：一行拆成多个词、一个数字展开成它的倍数列表、树节点展开子节点。

与 filter_map 区分：filter_map 的闭包返回 Option（零或一个），flat_map 的闭包返回迭代器（零或多个）。', 'fn main() {
    let lines = ["hello world", "rust is fun", "hello rust"];

    let words: Vec<&str> = lines.iter().flat_map(|l| l.split('' '')).collect();
    println!("{:?}", words);

    let expanded: Vec<i32> = [1, 2, 3].iter().flat_map(|&x| [x, x * 10]).collect();
    println!("{:?}", expanded); // [1, 10, 2, 20, 3, 30]

    let ranges: Vec<i32> = (1..4).flat_map(|n| 1..=n).collect();
    println!("{:?}", ranges); // [1, 1, 2, 1, 2, 3]
}', '核心', '', 170 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'flat_map 展平映射');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'flatten 展平嵌套', '把嵌套的迭代器序列拍平一层', 'flatten() 作用于「元素本身是可迭代对象」的迭代器：Iter<Item = Vec<T>>、Iter<Item = Option<T>>、Iter<Item = Result<T, E>> 都可被拍平一层。

对于 Option：Some(x) 贡献一个元素，None 贡献零个，效果等同 filter_map(identity)。Result 同理，但 Err 会被静默丢弃，小心吞错。

只能拍一层；Vec<Vec<Vec<T>>> 需要连续 flatten 两次，或用 flat_map 组合控制层次。', '', '核心', '', 171 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'flatten 展平嵌套');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'filter_map 过滤映射', '一步完成 map 加 filter', 'filter_map(f) 的闭包返回 Option<B>：Some 产出、None 丢弃，把「转换加过滤」合成一次遍历，比 map().filter().map(unwrap) 干净高效。

最典型场景：解析并丢弃失败项 lines.filter_map(|l| l.parse().ok())；从枚举序列中只提取某类变体的数据。

与 flat_map 的边界：产出数量是 0 或 1 用 filter_map，0 或多个用 flat_map。', 'fn main() {
    let inputs = ["1", "x", "3", "yy", "5"];

    let nums: Vec<i32> = inputs.iter().filter_map(|s| s.parse().ok()).collect();
    println!("{:?}", nums); // [1, 3, 5]

    #[derive(Debug)]
    enum Event {
        Click(u32),
        Key(char),
    }
    let events = [Event::Click(3), Event::Key(''a''), Event::Click(7)];
    let clicks: Vec<u32> = events
        .iter()
        .filter_map(|e| match e {
            Event::Click(n) => Some(*n),
            Event::Key(_) => None,
        })
        .collect();
    println!("{:?}", clicks);
}', '核心', '', 172 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'filter_map 过滤映射');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'peekable 可窥视迭代器', '不消费地看一眼下一个元素', 'peekable() 包装出 Peekable<I>，新增 peek() 方法：返回 Option<&Item>，看一眼但不推进；下次 next 才真正消费。

适用于「需要根据下一个元素决定当前怎么处理」的解析场景：手写简易 lexer/parser、处理连续分隔符。

peek 返回引用，注意与 next 的可变借用不要重叠。Peekable 在底层迭代器可克隆时也实现 Clone。', 'fn main() {
    let data = "a,,bb,ccc";
    let mut it = data.chars().peekable();

    let mut tokens = Vec::new();
    let mut cur = String::new();

    while let Some(c) = it.next() {
        if c == '','' {
            tokens.push(std::mem::take(&mut cur));
            // 窥视：连续逗号则补空字段
            while it.peek() == Some(&'','') {
                it.next();
                tokens.push(String::new());
            }
        } else {
            cur.push(c);
        }
    }
    tokens.push(cur);
    println!("{:?}", tokens);
}', '核心', '', 173 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'peekable 可窥视迭代器');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'once 与 repeat 与 empty', '三个构造函数造特殊迭代器', 'std::iter::once(x) 产出恰好一个元素；repeat(x) 无限重复同一元素（需配合 take）；empty() 产出空迭代器，常用于泛型代码中提供「空实现」。

once 常与 chain 配合在开头或结尾插入元素；repeat 与 zip 配合生成固定值列。

repeat_with(f) 每次调用闭包生成新值，适合随机数流等「重复但每步不同」的场景。这些函数返回具体类型，方便类型标注。', 'use std::iter::{empty, once, repeat};

fn main() {
    let v: Vec<i32> = once(42).chain([1, 2]).collect();
    println!("{:?}", v); // [42, 1, 2]

    let stars: String = repeat(''*'').take(5).collect();
    println!("{stars}");

    let none: Vec<i32> = empty().collect();
    println!("{:?}", none);

    let mut n = 0;
    let seq: Vec<i32> = std::iter::repeat_with(|| {
        n += 1;
        n * n
    })
    .take(5)
    .collect();
    println!("{:?}", seq); // [1, 4, 9, 16, 25]
}', '核心', '', 174 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'once 与 repeat 与 empty');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'any 与 all 短路判断', '存在性与全称判断 遇答案即停', 'any(f)：存在任一元素满足即返回 true，剩余元素不再检查；all(f)：全部满足才 true，遇到第一个不满足就停。两者都是短路消费。

空迭代器上 any 返回 false，all 返回 true（vacuous truth，空真），写断言时要留意这个边界。

f 接收 Item 按值传递；对 iter() 产生的引用序列，用 |x| *x % 2 == 0 或 |&&x| 模式匹配解引用。', '', '核心', '', 175 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'any 与 all 短路判断');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'find 与 position 定位', '找第一个满足的元素或其下标', 'find(f) 返回第一个满足谓词的元素的引用 Option<&Item>（iter 时）；find_map(f) 是加强版，闭包返回 Option，找第一个 Some 并取出值。

position(f) 返回满足条件的第一个下标 Option<usize>；rposition 从尾部找（需 DoubleEndedIterator 加 ExactSizeIterator）。

注意 find 消耗迭代器直到命中；在 find 之后继续使用迭代器，只能看到剩余的元素。', 'fn main() {
    let v = [3, 7, 10, 15, 22];

    let first_even = v.iter().find(|x| *x % 2 == 0);
    println!("{:?}", first_even); // Some(10)

    let idx = v.iter().position(|x| *x > 8);
    println!("{:?}", idx); // Some(2)

    let words = ["hi", "rust", "ok"];
    let long = words.iter().find_map(|w| {
        if w.len() > 2 { Some(w.to_uppercase()) } else { None }
    });
    println!("{:?}", long); // Some("RUST")

    // find 之后迭代器只剩后续元素
    let mut it = v.iter();
    it.find(|x| **x == 7);
    println!("rest: {:?}", it.collect::<Vec<_>>()); // [10, 15, 22]
}', '核心', '', 176 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'find 与 position 定位');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'sum 与 product 聚合', '数值迭代的快捷求和求积', 'sum() 与 product() 是针对数值类型的消费适配器，内部就是 fold(0, +) 与 fold(1, *)，空迭代器分别返回 0 和 1。

返回类型由上下文推断：let s: u32 = v.iter().sum();。整数溢出在 debug 模式会 panic（release 环绕），大数据注意用 u64 或 i128。

妙用：Iterator<Item = Option<i32>> 可以 sum 成 Option<i32>，遇 None 整体 None；Result 版本遇 Err 短路，处理批量解析很方便。', 'fn main() {
    let v = [1, 2, 3, 4, 5];
    let s: i32 = v.iter().sum();
    let p: i32 = v.iter().product();
    println!("sum = {s}, product = {p}");

    let empty: Vec<i32> = vec![];
    let z: i32 = empty.iter().sum();
    println!("empty sum = {z}"); // 0

    // Option 语义：任一 None 则整体 None
    let a: Option<i32> = [Some(1), Some(2)].into_iter().sum();
    let b: Option<i32> = [Some(1), None].into_iter().sum();
    println!("{:?} {:?}", a, b);

    // Result 语义：任一 Err 则短路
    let c: Result<i32, std::num::ParseIntError> =
        ["1", "2", "3"].iter().map(|s| s.parse::<i32>()).sum();
    println!("{:?}", c);
}', '核心', '', 177 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'sum 与 product 聚合');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'min 与 max 与 max_by_key', '各种姿势找最值', 'min()/max() 要求 Item: Ord，返回 Option，空集为 None。浮点数没有 Ord，要用 min_by(|a, b| a.partial_cmp(b).unwrap()) 或 fold 加 f64::max。

min_by_key(f)/max_by_key(f) 按派生键比较，如按长度取最长字符串；min_by(f) 传自定义比较闭包。

元素相等时 max_by_key 返回最后一个。只要键不要元素时，可用 iter.map(f).max() 组合。', '', '核心', '', 178 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'min 与 max 与 max_by_key');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'sort 与 sort_by', '切片排序的两大入口', 'sort() 原地升序排序，要求 T: Ord，是稳定排序（相等元素保持原相对顺序），O(n log n)，会分配少量内存。降序用 sort_by(|a, b| b.cmp(a))。

sort_by(f) 接受比较闭包，返回 Ordering（用 a.cmp(b)）；排浮点用 partial_cmp().unwrap()。

它们是切片方法（不是迭代器适配器），直接对数组或 Vec 调用。多关键字排序用 then 串联比较。', 'fn main() {
    let mut v = vec![5, 1, 4, 1, 5, 9, 2, 6];
    v.sort();
    println!("{:?}", v);

    let mut desc = vec![3, 1, 2];
    desc.sort_by(|a, b| b.cmp(a));
    println!("{:?}", desc);

    let mut names = vec!["charlie", "al", "bobby"];
    names.sort_by(|a, b| a.len().cmp(&b.len()).then(a.cmp(b)));
    println!("{:?}", names);

    let mut floats = vec![2.5f64, 1.0, 3.7];
    floats.sort_by(|a, b| a.partial_cmp(b).unwrap());
    println!("{:?}", floats);
}', '核心', '', 179 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'sort 与 sort_by');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'sort_by_key 与 sort_unstable', '按键排序与更快的不稳定排序', 'sort_by_key(f) 直接给出键：v.sort_by_key(|x| x.age)，比 sort_by 更不易写错；键计算昂贵时用 sort_by_cached_key，它会先缓存所有键。

sort_unstable / sort_unstable_by / sort_unstable_by_key 不保证相等元素的相对顺序，但不分配内存、通常更快，只关心值序时应优先。

选择原则：默认 sort；追求性能且不需要稳定性用 unstable 版本；按「是否需要派生键」在 sort_by 与 sort_by_key 之间选。', '', '核心', '', 180 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'sort_by_key 与 sort_unstable');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'binary_search 二分查找', '在已排序切片中 O(log n) 查找', 'binary_search(&x) 在已排序切片中查找，返回 Result：找到为 Ok(下标)，未找到为 Err(应插入的位置)。前提是切片有序，否则结果未定义。

配套 binary_search_by(f) 与 binary_search_by_key(k, f)，比较闭包与 sort_by 系列一致。partition_point(f) 按谓词找分界点，更适合范围查询。

二分返回的是任意一个相等元素的下标，不保证是第一个；要查区间可用 partition_point 做两次定位。', 'fn main() {
    let v = [1, 3, 5, 7, 9];

    match v.binary_search(&5) {
        Ok(i) => println!("found at {i}"),
        Err(i) => println!("insert at {i}"),
    }

    match v.binary_search(&4) {
        Ok(i) => println!("found at {i}"),
        Err(i) => println!("4 should insert at {i}"),
    }

    let words = ["apple", "banana", "cherry"];
    let idx = words.binary_search(&"banana").unwrap();
    println!("idx = {idx}");

    // partition_point：第一个不满足条件的下标
    let p = v.partition_point(|&x| x < 6);
    println!("partition at {p}, tail = {:?}", &v[p..]);
}', '核心', '', 181 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'binary_search 二分查找');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'dedup 相邻去重', '原地移除连续重复元素', 'dedup() 是 Vec 的方法：原地删除相邻的重复元素，只保留一个。注意它只处理「相邻」重复，乱序数组先 sort 再 dedup 才是完全去重。

dedup_by(same) 用自定义相等谓词；dedup_by_key(key) 按键判重，例如按忽略大小写去重。

它不去重非相邻元素也不统计次数；需要计数可用迭代器手写分组，或引入 itertools 的 dedup。Vec::dedup 是 O(n) 原地操作，无额外分配。', '', '核心', '', 182 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'dedup 相邻去重');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'windows 滑动窗口', '以重叠窗口遍历切片', 'windows(n) 产出长度为 n 的所有连续窗口（切片引用），相邻窗口重叠 n-1 个元素：对 [1,2,3] 调 windows(2) 得到 [1,2]、[2,3]。

n 必须大于等于 1；n 为 0 会 panic，n 大于切片长度则产出空迭代器。典型应用：滑动平均、相邻差分、n-gram。

窗口是 &[T] 借用，不能修改原数据；要修改相邻元素得用索引循环或其他手段。', 'fn main() {
    let v = [1, 2, 3, 4, 5];

    for w in v.windows(2) {
        println!("{:?} diff = {}", w, w[1] - w[0]);
    }

    let avg: Vec<f64> = v
        .windows(3)
        .map(|w| w.iter().sum::<i32>() as f64 / 3.0)
        .collect();
    println!("moving avg = {:?}", avg);

    let text: Vec<char> = "rust".chars().collect();
    let bigrams: Vec<String> = text.windows(2).map(|w| w.iter().collect()).collect();
    println!("{:?}", bigrams);
}', '核心', '', 183 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'windows 滑动窗口');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'chunks 与 chunks_exact 分块', '把切片切成互不重叠的块', 'chunks(n) 产出互不重叠的长度为 n 的块，最后一块可能不足 n：[1,2,3,4,5].chunks(2) 得到 [1,2]、[3,4]、[5]。

chunks_exact(n) 保证每块恰好 n 个，余数通过 remainder() 单独拿到，适合处理需要固定块大小的二进制协议。

n 必须大于 0。相关方法：chunks_mut 可变版本、split_at 手动二分、array_chunks 产出定长数组引用。', 'fn main() {
    let v = [1, 2, 3, 4, 5, 6, 7];

    for c in v.chunks(3) {
        println!("{:?}", c); // [1,2,3] [4,5,6] [7]
    }

    let mut exact = v.chunks_exact(3);
    for c in &mut exact {
        println!("exact {:?}", c);
    }
    println!("remainder {:?}", exact.remainder()); // [7]

    // 实用：两两分组
    let kv = ["a", "1", "b", "2"];
    let pairs: Vec<(&str, &str)> = kv.chunks_exact(2).map(|c| (c[0], c[1])).collect();
    println!("{:?}", pairs);
}', '核心', '', 184 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'chunks 与 chunks_exact 分块');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'split 系列分割', '按谓词把切片或字符串切开', '切片有 split(f)、splitn(n, f)、rsplit(f)、split_inclusive(f)、split_first()/split_last()，都返回迭代器，f 是判断「分隔元素」的谓词。

字符串更常用 str::split（接受 char/str/闭包）、split_whitespace（按空白且跳过空段）、split_terminator（去掉末尾空段）、lines（按行，兼容 
）。

区别要点：split 会保留空段（"a,,b" 分出三个元素），split_whitespace 不会；处理文本时不确定就用 split_whitespace。', '', '核心', '', 185 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'split 系列分割');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '迭代器零成本抽象', '迭代器链编译成等价手写循环', '迭代器适配器链经过内联和优化，通常与手写 for 循环性能相当甚至更优（边界检查可被消除），这就是「零成本抽象」：不用不付费，用了也不多付。

原因是适配器只是状态机结构体，next 链被完全内联，LLVM 能看到整条流水线做循环融合。

代价在编译期：超长泛型链增加编译时间与二进制体积；Box<dyn Iterator> 动态分派会失去这些优化。性能敏感处用基准测试实测，别凭感觉。', '', '进阶', '', 186 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '迭代器零成本抽象');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'mod 模块声明', '用 mod 组织代码命名空间', 'mod 定义模块：内联写法 mod foo { ... } 直接在文件里建命名空间；文件写法 mod foo; 告诉编译器去 foo.rs 或 foo/mod.rs 加载代码。

模块构成树：crate 根（lib.rs/main.rs）是根模块，模块可无限嵌套。每个模块是独立命名空间，可以定义同名函数互不冲突。

mod 只负责「把代码纳入树」，可见性另由 pub 控制；不写 pub 的项只在模块内部（及其子模块）可见。', 'mod math {
    pub fn add(a: i32, b: i32) -> i32 {
        a + b
    }

    pub mod geometry {
        pub fn circle_area(r: f64) -> f64 {
            std::f64::consts::PI * r * r
        }
    }
}

fn main() {
    println!("{}", math::add(2, 3));
    println!("{:.2}", math::geometry::circle_area(1.0));
}', '模块', '', 187 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'mod 模块声明');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'pub 可见性控制', '默认私有 pub 逐项开放', 'Rust 中所有项（函数、结构体、常量、模块）默认私有，只能被当前模块及其子模块访问。加 pub 后对整个 crate（若是 lib 根则对外部）可见。

结构体的 pub 是字段级的：struct 本身标 pub 不代表字段可访问，每个字段要单独标 pub。枚举的变体随枚举本身一起公开。

原则是「最小可见性」：只把必须暴露的 API 标 pub，其余保持私有，模块内部实现才能自由重构。', '', '模块', '', 188 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'pub 可见性控制');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'pub(crate) 与受限可见性', '精确控制可见范围的 pub 变体', 'pub(crate) 让项在整个 crate 内可见，但对库的外部使用者隐藏，是应用内部共享工具函数的最佳选择。

更细粒度：pub(in crate::path) 只在指定模块子树可见；pub(super) 只对父模块可见；pub(self) 等价于私有。

受限可见性让「crate 内部公共、外部不可见」成为可能，避免把内部实现细节泄漏成事实上的公共 API。', '', '模块', '', 189 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'pub(crate) 与受限可见性');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'use 导入与 as 重命名', '缩短路径与解决命名冲突', 'use 把路径中的项引入当前作用域，之后可用短名访问：use std::collections::HashMap。也可导入模块本身、trait、枚举变体（use MyEnum::*）。

as 重命名解决冲突或简化长名：use std::io::Result as IoResult。嵌套路径可用大括号合并：use std::{fs::File, io::Read}。

use 同样遵循可见性：只能导入你有权访问的项。pub use 可重导出，形成对外的「门面」。', 'use std::collections::HashMap;
use std::fmt::Result as FmtResult;
use std::{io, num::ParseIntError};

fn main() {
    let mut m = HashMap::new();
    m.insert("k", 1);
    println!("{:?}", m.get("k"));

    let _f: FmtResult = Ok(());
    let _e: io::Error = io::Error::new(io::ErrorKind::Other, "demo");
    let _p: Option<ParseIntError> = "x".parse::<i32>().err();
    println!("imports ok");
}', '模块', '', 190 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'use 导入与 as 重命名');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'self super crate 路径', '三种相对路径定位模块项', 'self 指当前模块，super 指父模块（类似文件系统的 ..），crate 指 crate 根。它们都是路径前缀，用于 use 或直接调用。

示例：在 mod a 内，super::helper() 调根模块函数；crate::utils::log() 从根开始定位，不受当前位置影响。

推荐风格：对外接口用 crate:: 开头的绝对路径，模块内部互相引用用 super/self，避免深层 ../../.. 地狱。', 'fn root_helper() -> i32 {
    1
}

mod a {
    pub fn call_root() -> i32 {
        super::root_helper() + self::own()
    }

    pub fn own() -> i32 {
        10
    }

    pub mod b {
        pub fn up_two() -> i32 {
            super::own() + crate::root_helper()
        }
    }
}

fn main() {
    println!("{}", a::call_root()); // 11
    println!("{}", a::b::up_two()); // 11
}', '模块', '', 191 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'self super crate 路径');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '包与 crate 结构', 'package crate module 三层关系', 'package 是 Cargo 的管理单元（Cargo.toml 加若干 crate）；crate 是编译单元，分 lib（库）与 bin（二进制），一个 package 可同时包含两者。

crate 根是编译入口文件：lib.rs 或 main.rs，模块树从这里生长，src 下的每个文件都是一个模块文件。

模块系统是「编译期组织结构」，与文件系统对应但有规则：必须写 mod 声明才建立父子关系，文件存在不等于已挂载。', '', '模块', '', 192 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '包与 crate 结构');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'lib.rs 与 main.rs', '库根与二进制根的分工', 'src/lib.rs 是库的 crate 根：库的全部公共 API 从这里暴露（pub）。src/main.rs 是二进制的 crate 根，包含 fn main。

惯例：逻辑尽量写进 lib，binary 只做参数解析和调用库函数——这样库可被单元测试、被其他 crate 复用。

同一 package 里 main.rs 通过包名 use 自己的 lib：use my_package::foo。一个 package 还能有多个 bin（src/bin/*.rs）。', '', '模块', '', 193 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'lib.rs 与 main.rs');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '模块文件组织', 'foo.rs 与 foo/mod.rs 两种挂载方式', 'mod foo; 会去 src/foo.rs 或 src/foo/mod.rs 找模块文件（两者只能存其一，否则编译报错）。foo 的子模块放在 src/foo/ 目录下。

例：根里写 mod network; 对应 src/network.rs，其内写 mod server; 对应 src/network/server.rs。目录结构即模块树。

大型项目建议入口文件保持薄，按领域划分子模块；mod.rs 与同名 .rs 两种风格选其一，团队统一即可。', '', '模块', '', 194 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '模块文件组织');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '可见性规则详解', '私有项对子模块可见 对外封闭', '核心规则：项对定义它的模块及其所有后代模块可见。即子模块可以访问父模块的私有项，但父模块不能访问子模块的私有项。

这意味着「私有」不是文件级而是模块树级：mod tests 里可以直接测父模块的私有函数，这正是单元测试常用的原理。

跨模块访问私有项会报 E0603。组合 pub、pub(crate)、pub(super) 可以精确绘制可见边界。', 'mod outer {
    fn private_fn() -> i32 {
        7
    }

    pub mod inner {
        pub fn via_parent() -> i32 {
            // 子模块可以访问父模块的私有项
            super::private_fn()
        }
    }

    pub fn call() -> i32 {
        inner::via_parent()
    }
}

fn main() {
    println!("{}", outer::call());
    // println!("{}", outer::private_fn()); // 错误：私有
}', '模块', '', 195 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '可见性规则详解');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'prelude 预导入', '每个文件自动可用的常用名字', 'std::prelude 自动导入到每个模块：Option、Result、Vec、String、Box、Clone、Iterator、Drop 等常用 trait 与类型，无需手写 use。

所以可以直接写 Vec::new()、impl Iterator、format!，但 HashMap 不在 prelude，必须手动 use std::collections::HashMap。

第三方 crate 也常提供自己的 prelude 模块，惯例是 use xxx::prelude::* 一键导入常用 trait。自定义 prelude 可用 pub use 重导出实现。', '', '模块', '', 196 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'prelude 预导入');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'cfg 条件编译', '按平台与 feature 裁剪代码', '#[cfg(...)] 属性让代码按条件参与编译：#[cfg(target_os = "linux")]、#[cfg(unix)]、#[cfg(debug_assertions)]、#[cfg(feature = "xxx")]。

cfg 可作用于函数、模块、结构体字段、impl 块乃至语句；cfg! 宏返回 bool 用于运行时分支，但两个分支的代码都要能编译。

feature 在 Cargo.toml 的 [features] 定义，用 cargo build --features xxx 启用。常见模式：#[cfg(test)] mod tests 只在测试时编译。', 'fn platform() -> &''static str {
    #[cfg(target_os = "macos")]
    {
        return "macos";
    }
    #[cfg(target_os = "linux")]
    {
        return "linux";
    }
    #[cfg(not(any(target_os = "macos", target_os = "linux")))]
    {
        "other"
    }
}

fn main() {
    println!("running on {}", platform());

    if cfg!(debug_assertions) {
        println!("debug build");
    } else {
        println!("release build");
    }
}', '模块', '', 197 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'cfg 条件编译');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '嵌套模块与重导出', 'pub use 打造扁平的门面 API', '深层嵌套模块（a::b::c::Thing）对调用者不友好。pub use 可以把深层项重导出到浅层，让外部用 crate::Thing 直接访问。

这是「门面模式」：内部模块随便拆，入口 lib.rs 用 pub use 统一暴露，隐藏内部组织，重构内部结构不破坏公共 API。

重导出也是选择性的：只 pub use 稳定项，实验性模块不导出。rustdoc 文档会按重导出位置组织，更清晰。', 'mod internals {
    pub mod engine {
        pub struct Engine {
            pub power: u32,
        }
    }
}

// 重导出：外部无需知道 internals::engine 这层
pub use internals::engine::Engine;

fn main() {
    let e = Engine { power: 100 };
    println!("power = {}", e.power);
}', '模块', '', 198 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '嵌套模块与重导出');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'macro_rules! 入门', '声明宏的基本骨架', 'macro_rules! 名 { (匹配器) => { 转码器 }; } 定义声明宏。调用时 名!(实参)，编译器按匹配器捕获片段，填入转码器展开成代码。

片段分类器：$x:expr（表达式）、$x:ident（标识符）、$x:ty（类型）、$x:literal（字面量）、$x:stmt（语句）等，决定能匹配什么语法。

宏在编译期展开，展开结果就是普通 Rust 代码。宏内定义的变量有局部 hygiene，不会污染调用处作用域。', 'macro_rules! say_hello {
    () => {
        println!("hello from macro!");
    };
}

macro_rules! double {
    ($x:expr) => {
        $x * 2
    };
}

fn main() {
    say_hello!();
    println!("{}", double!(21));
    println!("{}", double!(3 + 4)); // expr 是整体，结果为 14
}', '宏', '', 199 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'macro_rules! 入门');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '宏匹配器与转码器', '模式匹配语法片段再展开', '一个宏可写多条规则，从上到下尝试匹配：()、($x:expr)、($x:expr, $y:expr) 分别处理零参、单参、双参，类似函数重载。

匹配器里 $name:fragment 捕获片段，转码器里用 $name 引用。片段类型有 expr、ident、ty、pat、path、stmt、tt（任意 token 树）等十几种。

tt 最灵活，能吃下任意 token 序列，配合递归可实现复杂 DSL；expr 最安全但后面只能跟 => 、 或 ;。', '', '宏', '', 200 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '宏匹配器与转码器');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '宏重复模式', '重复块匹配可变参数', '$( ... )* 表示「重复零次或多次」，$( ... )+ 至少一次，$( ... )? 零或一次。重复块里的 $x 在转码器中也要放在对应的 $( )* 里逐个展开。

经典例子是 vec! 的实现思路：匹配逗号分隔的 $x:expr 重复，转码成 push 序列。分隔符可自定义：$($x:expr),* 匹配逗号列表。

常见技巧 $(,)? 允许调用方写尾逗号。注意匹配与转码两侧的重复次数必须对应，否则编译报错。', 'macro_rules! print_all {
    ($($x:expr),*) => {
        $(
            println!("value = {}", $x);
        )*
    };
}

macro_rules! make_vec {
    ($($x:expr),* $(,)?) => {{
        let mut v = Vec::new();
        $( v.push($x); )*
        v
    }};
}

fn main() {
    print_all!(1, "two", 3.0);

    let v = make_vec![1, 2, 3,]; // 允许尾逗号
    println!("{:?}", v);

    let empty: Vec<i32> = make_vec![];
    println!("{:?}", empty);
}', '宏', '', 201 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '宏重复模式');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '宏与函数的区别', '编译期展开对运行期调用', '函数在运行期调用，参数类型固定；宏在编译期展开成代码，可接受任意 token 树、可变参数，甚至生成新的语法结构（如 println! 解析格式化字符串）。

宏能做函数做不到的事：变长参数、编译期字符串处理（concat!）、按调用点信息展开（file!、line!）、derive 生成 impl。

代价：错误信息差（展开后报错难读）、调试难、编译变慢。经验法则：能用函数就别用宏。', '', '宏', '', 202 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '宏与函数的区别');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'derive 派生宏', '自动实现常用 trait', '#[derive(Debug, Clone, PartialEq)] 是编译器内置的派生宏，为结构体/枚举自动生成 trait 实现，省去手写样板代码。

常用内建 derive：Debug、Clone、Copy、PartialEq/Eq、PartialOrd/Ord、Hash、Default。规则：所有字段都实现了该 trait 才能 derive。

第三方 derive（如 serde 的 Serialize）是过程宏，编译期读取字段结构生成代码。derive 只能用于自定义类型，一次可逗号列出多个。', '', '宏', '', 203 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'derive 派生宏');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '三种过程宏', '三种过程宏形态概览', '过程宏用 Rust 代码操作 TokenStream 生成代码，必须定义在 proc-macro crate 中。三种形态：function-like（像 my_macro!() 一样调用）、derive（#[derive(MyTrait)]，可附辅助属性）、attribute（#[my_route] 标注任意函数或结构体）。

derive 宏输入是带 derive 的类型定义，输出是 impl 块；attribute 宏接管整个被标注项；function-like 输入任意 token 序列。

写过程宏通常配合 syn（解析）与 quote（生成）。日常以使用为主，理解三种形态有助于读懂报错和选择工具。', '', '宏', '', 204 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '三种过程宏');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'vec! 与 format!', '最常用的两个标准宏', 'vec![1, 2, 3] 创建 Vec；vec![值; 长度] 重复填充，如 vec![0; 100]。比 Vec::new 加 push 简洁，内部直接初始化，效率高。

format! 用 println! 同款语法生成 String：{} 走 Display、{:?} 走 Debug、{:.2} 精度、{:>8} 对齐、{name} 捕获变量。format_args! 是它们的底层。

相关输出宏：print!/println! 到 stdout，eprint!/eprintln! 到 stderr；write!/writeln! 写入 fmt::Formatter 或 io::Write。', 'fn main() {
    let v = vec![1, 2, 3];
    let zeros = vec![0; 5];
    println!("{:?} {:?}", v, zeros);

    let name = "rust";
    let s = format!("{name} version {major}.{minor}", major = 1, minor = 85);
    println!("{s}");

    let table = format!("{:<6} | {:>6}", "name", "score");
    let row = format!("{:<6} | {:>6.1}", "alice", 91.5);
    println!("{table}");
    println!("{row}");

    let debug = format!("{:?}", vec![1, 2]);
    println!("{debug}");
}', '宏', '', 205 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'vec! 与 format!');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'assert 断言宏家族', 'assert eq debug_assert 各就各位', 'assert!(cond) 条件为假即 panic；assert_eq!(a, b)/assert_ne! 失败时额外打印左右值，信息友好。三者都可附自定义消息：assert!(x > 0, "x 必须为正")。

debug_assert! 系列只在 debug 编译生效，release 中被完全移除，适合放昂贵的不变量检查。

测试中常用 assert!(matches!(...)) 断言枚举形态；断言 panic 本身用 #[should_panic]。失败信息含文件行号，是排查利器。', '', '宏', '', 206 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'assert 断言宏家族');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'matches! 宏', '一行判断值是否匹配某模式', 'matches!(value, pattern) 展开成 match value { pattern => true, _ => false }，把「是不是这种形态」的判断写成布尔表达式。

模式可以是任意 match 模式：枚举变体、范围、守卫，如 matches!(x, 1..=10)、matches!(opt, Some(v) if v > 3)。

配合迭代器尤其好用：filter(|e| matches!(e, Event::Click(_)))。但如果需要绑定值继续使用，就用 if let 而不是 matches!。', '#[derive(Debug)]
enum Msg {
    Quit,
    Move { x: i32, y: i32 },
    Text(String),
}

fn main() {
    let m = Msg::Move { x: 1, y: 2 };
    println!("{}", matches!(m, Msg::Move { .. })); // true
    println!("{}", matches!(m, Msg::Quit)); // false

    let n = 8;
    println!("{}", matches!(n, 1..=10)); // true
    println!("{}", matches!(Some(n), Some(v) if v > 5)); // true

    let msgs = [Msg::Quit, Msg::Text("hi".into()), Msg::Quit];
    let quits = msgs.iter().filter(|m| matches!(m, Msg::Quit)).count();
    println!("quit count = {quits}");
}', '宏', '', 207 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'matches! 宏');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'include_str! 与 env!', '把文件与环境变量编进二进制', 'include_str!("path") 在编译期把文件内容读成 &''static str 嵌入二进制；include_bytes! 读成 &[u8]。路径相对当前源文件，文件变更会触发重编译。

env!("NAME") 读取编译时环境变量（不存在则编译错误）；option_env! 返回 Option 容忍缺失。常用于嵌入版本号、构建信息。

相关编译期宏：file!() 当前文件、line!() 行号、column!() 列号、module_path!() 模块路径，打日志和定位错误很有用。', '', '宏', '', 208 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'include_str! 与 env!');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'concat! 与 stringify! 与 line!', '编译期字符串拼装工具', 'concat!(a, b, ...) 把多个字面量在编译期拼成一个 &''static str，零运行期成本，适合拼 SQL 前缀、路径、版本号。

stringify!($tokens) 把任意 token 转成字符串字面量，常用于宏里生成字段名、错误消息：stringify!(my_field) 得到 "my_field"。

配套：line!()、column!()、file!() 报告编译位置；module_path!() 给模块路径。它们都在编译期求值，日志库的实现离不开它们。', 'macro_rules! field_name {
    ($f:ident) => {
        stringify!($f)
    };
}

macro_rules! log {
    ($msg:expr) => {
        println!("[{}:{}] {}", file!(), line!(), $msg)
    };
}

fn main() {
    const GREETING: &str = concat!("hello", ", ", "rust", "!");
    println!("{GREETING}");

    println!("{}", field_name!(user_name)); // user_name

    log!("something happened");

    const HERE: &str = concat!(file!(), ":", line!());
    println!("compiled at {HERE}");
}', '宏', '', 209 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'concat! 与 stringify! 与 line!');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '文档注释与 doctest', '/// 写文档 代码块即测试', '/// 是项级文档注释，//! 是模块/crate 级文档（写在文件顶部）。支持 Markdown，被 rustdoc 提取生成 API 文档（cargo doc）。

文档注释里的 ```rust 代码块会被 cargo test 当作 doctest 运行：既验证示例正确，又防止文档过时。隐藏行用 # 前缀（如 # fn main() {）。

惯例：每个 pub API 写「功能说明 + # Examples + # Errors/# Panics」。doctest 失败即测试失败，CI 中跑 cargo test --doc。', '', '进阶', '', 210 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '文档注释与 doctest');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'clippy 与 rustfmt', '两大官方工具保障代码质量', 'cargo clippy 是官方 linter，700 多条 lint 覆盖风格、性能、复杂度问题，如 needless_borrow、redundant_closure、collapsible_if。可用 #[allow(clippy::xxx)] 局部豁免，#[warn]/#[deny] 调整级别。

cargo fmt 自动格式化，配置写在 rustfmt.toml：max_width（默认 100）、edition、use_small_heuristics 等。团队应统一配置并入版本库。

推荐 CI 组合：cargo fmt --check、cargo clippy -- -D warnings、cargo test，三条守住质量基本盘。', '', '进阶', '', 211 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'clippy 与 rustfmt');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'thread::spawn 创建线程', 'spawn 派生 OS 线程，返回 JoinHandle', 'thread::spawn 接受一个 FnOnce 闭包，立即创建一个新的 OS 线程并发执行，返回 JoinHandle<T>。T 是闭包返回值的类型，之后通过 join() 取回。

spawn 不会等待线程结束，主线程与子线程并发推进。若主线程先跑完，整个进程退出，未完成的子线程会被直接终止，没有收尾机会。

每个 std 线程对应一个真实的 OS 线程，创建与切换都有成本，默认栈约 2MB，因此不适合直接创建成千上万个线程——那是异步任务或线程池的领域。', 'use std::thread;

fn main() {
    let handle = thread::spawn(|| {
        println!("子线程运行中");
        42
    });
    println!("主线程继续执行");
    let result = handle.join().unwrap();
    println!("子线程返回: {result}");
}', '并发', '', 212 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'thread::spawn 创建线程');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'join 等待与返回值', 'join 阻塞等待线程结束并取回返回值', 'JoinHandle::join 阻塞当前线程直到目标线程结束。闭包的返回值被包在 Result<T, Box<dyn Any + Send>> 中：正常结束是 Ok，线程内 panic 则是 Err。

join 同时建立了 happens-before 关系：子线程中写入的数据，对 join 返回之后的代码保证可见，无需额外同步手段。

不调用 join 就丢弃 JoinHandle，线程会 detach 继续运行，进程退出时随之消亡。想要确定性的收尾，就必须显式 join 或用 channel 等信号。', 'use std::thread;

fn main() {
    let handles: Vec<_> = (1..=3)
        .map(|i| thread::spawn(move || i * 10))
        .collect();
    let mut sum = 0;
    for h in handles {
        sum += h.join().unwrap();
    }
    println!("sum = {sum}");
}', '并发', '', 213 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'join 等待与返回值');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'spawn 闭包的 ''static 约束', '''static 要求：闭包不得借用短命数据', 'thread::spawn 的闭包必须满足 ''static：捕获的数据要么被 move 拥有，要么是 ''static 引用。因为子线程可能比创建它的函数活得更久，借用栈上局部变量会造成悬垂引用。

直接借用局部变量会触发 E0373/E0597，编译器会提示加上 move 关键字。move 把变量所有权整体移入闭包，原作用域不能再使用该变量。

确实想借用局部数据时，应改用 thread::scope 作用域线程——它在编译期保证所有子线程在作用域结束前被 join，借用因此安全。', 'use std::thread;

fn main() {
    let name = String::from("Rust");
    let handle = thread::spawn(move || {
        println!("hello, {name}");
    });
    handle.join().unwrap();
    // name 已被 move 进线程，这里不能再使用
}', '并发', '', 214 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'spawn 闭包的 ''static 约束');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'scope 作用域线程', 'thread::scope 让线程安全借用局部数据', 'std::thread::scope（1.63 稳定）创建一个作用域，其中 s.spawn 启动的线程可以直接借用作用域外的局部变量。编译器保证 scope 返回之前所有派生线程都已结束。

scope 会自动 join 每一个线程；若某线程 panic 且未被捕获，panic 会传播到调用 scope 的线程。

典型场景：把一个大切片分块，多个线程各拿一段 &mut 切片并行处理，结束后汇总——全程零拷贝，不需要 Arc 也不需要 clone。', 'use std::thread;

fn main() {
    let mut data = vec![1, 2, 3];
    let extra = 100;
    thread::scope(|s| {
        s.spawn(|| println!("读到 extra = {extra}"));
        s.spawn(|| data.push(4));
    });
    println!("scope 结束后 data = {data:?}");
}', '并发', '', 215 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'scope 作用域线程');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Builder 配置线程', 'Builder 设置线程名与栈大小', 'thread::Builder::new() 提供创建前的配置：.name("worker-1") 设置的名称会出现在 panic 信息和 thread::current().name() 中，排查多线程日志时非常有用。

.stack_size(bytes) 指定线程栈大小。深度递归或大型栈上数组可能撑爆默认栈；嵌入式或海量线程场景则希望缩小栈以省内存。

Builder 的 spawn 返回 io::Result<JoinHandle> 而非直接返回句柄——线程创建可能失败（如资源耗尽），这种方式让调用方有机会显式处理。', 'use std::thread;

fn main() {
    let handle = thread::Builder::new()
        .name("worker-1".into())
        .stack_size(2 * 1024 * 1024)
        .spawn(|| {
            println!("当前线程名: {:?}", thread::current().name());
        })
        .unwrap();
    handle.join().unwrap();
}', '并发', '', 216 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Builder 配置线程');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '子线程 panic 的捕获', '线程内 panic 不扩散，join 返回 Err', '子线程中 panic 默认只终止该线程自己，不影响其他线程与主线程。panic 的值被保存在 JoinHandle 里，join() 返回 Err(Box<dyn Any + Send>)。

可以用 downcast_ref::<&str>() 或 downcast_ref::<String>() 从 Err 中取出 panic 消息，用于日志记录或恢复逻辑。

注意：若以 panic = "abort" 策略编译（常见于 release profile 优化），任何线程 panic 都会直接终止整个进程，join 也就无从捕获。', 'use std::thread;

fn main() {
    let handle = thread::spawn(|| -> i32 {
        panic!("子线程出错了");
    });
    match handle.join() {
        Ok(v) => println!("成功: {v}"),
        Err(_) => println!("捕获到子线程的 panic"),
    }
}', '并发', '', 217 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '子线程 panic 的捕获');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '主线程退出与子线程', '进程随 main 返回而终止，子线程被强杀', 'Rust 进程的生命周期以 main 线程为准：main 返回后进程立即退出，所有仍在运行的子线程被操作系统直接回收——没有析构、没有清理机会。

因此后台线程若想跑完，必须 join，或至少等它自己结束。直接丢弃 JoinHandle 的 detach 方式，只适合「丢了也不心疼」的守护型工作。

想让子线程拥有完整生命周期，常见做法是用 channel 通知完成：主线程收到全部完成信号后再退出，而不是靠 sleep 猜时间。', '', '并发', '', 218 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '主线程退出与子线程');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'sleep 与 yield_now', 'sleep 挂起线程，yield_now 礼貌让出 CPU', 'thread::sleep(d) 让当前线程挂起至少 d 时长，期间不占用 CPU。实际唤醒受系统调度影响，只会更晚不会更早，别拿它当精确计时器。

thread::yield_now() 提示调度器「我现在可以等，把 CPU 让给别人」，线程保持就绪状态，通常很快又被调度回来，常用于自旋等待的退避。

两者都不是同步原语：sleep 不能代替锁或 channel 保证正确性。靠 sleep 对齐时序的程序，本质上是还没暴露的竞态条件。', 'use std::thread;
use std::time::{Duration, Instant};

fn main() {
    let start = Instant::now();
    thread::sleep(Duration::from_millis(100));
    println!("sleep 实际耗时: {:?}", start.elapsed());

    for i in 0..3 {
        println!("主动让出 CPU 第 {i} 次");
        thread::yield_now();
    }
}', '并发', '', 219 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'sleep 与 yield_now');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'current 与线程 ID', 'thread::current 获取当前线程句柄与 ID', 'thread::current() 返回当前线程的 Thread 句柄，可读取 .id()（进程内唯一的 ThreadId）和 .name()。日志里常用线程 ID 区分输出来源。

Thread 句柄的另一用途是 park/unpark：把 A 线程的句柄交给 B，B 就能精确唤醒 A，构成一对一的轻量通知。

ThreadId 不保证按顺序分配，线程结束后 ID 理论上可能被重用，不要把它当持久标识存数据库或做长期 key。', 'use std::thread;

fn main() {
    println!("主线程 id = {:?}", thread::current().id());
    let h = thread::spawn(|| {
        let cur = thread::current();
        println!("子线程 id = {:?}, 名字 = {:?}", cur.id(), cur.name());
    });
    h.join().unwrap();
}', '并发', '', 220 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'current 与线程 ID');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '并发与并行的区别', '并发是结构，并行是执行', '并发（concurrency）是一种程序结构：把问题拆成多个可独立推进的任务，它们交替进展，单核机器上也能并发。并行（parallelism）是执行方式：多个任务同一时刻真正同时运行，需要多核硬件。

一个单线程异步程序高度并发却零并行；四个线程跑满四核是并行，但若彼此毫无交互，也未必是好的并发设计。

Rust 的类型系统同时服务两者：Send/Sync 保证跨线程内存安全，Future/await 提供单线程高并发的任务结构。先想清楚要哪个，再选工具。', '', '核心', '', 221 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '并发与并行的区别');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Send：可跨线程转移', 'Send 表示所有权可安全移到另一线程', 'Send 是一个 unsafe 自动标记 trait：T: Send 意味着 T 的值可以被移动到另一个线程而不引入数据竞争。thread::spawn、tokio::spawn 的闭包都要求捕获的类型 Send。

绝大多数类型天然 Send：基本类型、String、Vec、Arc、Mutex。著名反例是 Rc——它的引用计数非原子，两个线程同时 clone/drop 会竞争，所以 Rc 是 !Send。

裸指针 *const T / *mut T 也是 !Send，编译器无法判断指针背后数据的线程安全性，需要人工用 unsafe impl 声明（并对此负责）。', '', '并发', '', 222 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Send：可跨线程转移');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Sync：可跨线程共享', 'Sync 表示 &T 可安全共享给多线程', 'T: Sync 的含义是：多个线程同时持有 &T 是安全的，即「共享引用」没有线程风险。可以等价记作 &T: Send。

String、i32、Mutex<T> 都是 Sync；Cell<T>、RefCell<T> 不是——它们的内部可变性没有任何同步措施，两个线程同时访问会在逻辑上竞争。

Mutex<T> 的 Sync 很精妙：它允许 &Mutex<T> 跨线程共享，但想碰里面的 T 必须走 lock，把「共享」转回「独占」。Sync 与内部可变性的配合，构成 Rust 并发安全的基石。', '', '并发', '', 223 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Sync：可跨线程共享');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Send/Sync 自动推导', '编译器按字段自动推导 Send 与 Sync', 'Send 和 Sync 是 auto trait：编译器检查结构体的所有字段，若全部 Send 则结构体自动 Send，Sync 同理，无需手写任何 impl。

只要有一个字段是 !Send（比如包含 Rc），整个结构体就自动变成 !Send。这也是「在结构体里塞一个 PhantomData<Rc<()>> 就能禁止跨线程」这一技巧的原理。

可用断言函数做编译期验证：fn assert_send<T: Send>() {} 然后调用 assert_send::<MyType>()。trait 对象想跨线程，记得写成 Box<dyn Trait + Send + Sync>。', '', '进阶', '', 224 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Send/Sync 自动推导');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'unsafe impl Send 场景', '包装裸指针与 FFI 时手动声明线程安全', '与 C 库交互时，句柄常是不透明裸指针。裸指针默认 !Send，但底层资源可能确实线程安全（如某些 C 库的 connection 对象），这时需要 unsafe impl Send for MyHandle {}。

写之前必须读外部文档确认两件事：对象能否跨线程移动（决定 Send）？能否被多线程同时访问（决定 Sync）？很多句柄只允许移动不允许共享，那就只 impl Send。

写错不会被编译器发现，数据竞争会在运行时才表现为诡异 bug。原则：能用 safe 包装（如把指针塞进 Mutex）就不要手写 unsafe impl。', '', '进阶', '', 225 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'unsafe impl Send 场景');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'mpsc channel 收发', 'mpsc::channel 提供线程间消息队列', 'std::sync::mpsc::channel() 创建一对 (Sender, Receiver)。MPSC 意为多生产者单消费者：send 把值的所有权转移到通道，recv 阻塞等待并取出，天然完成线程间的所有权传递。

通道是泛型且类型安全的：两端类型由首次使用推断，发送与接收类型不一致会编译报错。

std 的 mpsc 通道是无界的、按需增长，发送永不因「满了」而阻塞——这也意味着失控的生产者可能耗尽内存。需要背压时应改用 sync_channel。', 'use std::sync::mpsc;
use std::thread;

fn main() {
    let (tx, rx) = mpsc::channel();
    thread::spawn(move || {
        for i in 0..3 {
            tx.send(format!("消息 {i}")).unwrap();
        }
    });
    for _ in 0..3 {
        println!("收到: {}", rx.recv().unwrap());
    }
}', '并发', '', 226 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'mpsc channel 收发');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'try_recv 非阻塞接收', 'try_recv 立即返回，空与断开用枚举区分', 'recv() 是阻塞的，try_recv() 则立即返回 Result：Ok(v) 取到消息；Err(TryRecvError::Empty) 暂时没消息但发送方还活着；Err(TryRecvError::Disconnected) 所有发送端都已 drop。

非阻塞轮询适合「边干别的边瞄一眼」的事件循环。但纯忙轮询会烧 CPU，应配合 sleep 或 park 做退避。

还有 recv_timeout(d)：最多等待 d，超时返回 Err(Timeout)。它是阻塞与轮询之间的折中，常用于「等一会，等不到就走」的场景。', 'use std::sync::mpsc;
use std::thread;
use std::time::Duration;

fn main() {
    let (tx, rx) = mpsc::channel();
    thread::spawn(move || {
        thread::sleep(Duration::from_millis(100));
        tx.send(1).unwrap();
    });
    loop {
        match rx.try_recv() {
            Ok(v) => {
                println!("收到 {v}");
                break;
            }
            Err(mpsc::TryRecvError::Empty) => {
                println!("暂时没消息，先去干别的");
                thread::sleep(Duration::from_millis(30));
            }
            Err(mpsc::TryRecvError::Disconnected) => {
                println!("发送方已断开");
                break;
            }
        }
    }
}', '并发', '', 227 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'try_recv 非阻塞接收');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'channel 迭代器接收', 'Receiver 可直接 for 循环消费', 'Receiver 实现了 Iterator：for msg in rx 会不断 recv，直到所有 Sender 都被 drop、通道断开时迭代自然结束，循环退出。

这个模式把「结束信号」编码进了通道生命周期：发送方完成后 drop sender，接收方的 for 循环自动收尾，不需要额外的退出标志位。

注意迭代是阻塞式的：通道为空时 for 循环会挂起等待。想非阻塞地批量收取，可以用 try_iter()，它把当前已排队的消息取完即止。', 'use std::sync::mpsc;
use std::thread;

fn main() {
    let (tx, rx) = mpsc::channel();
    thread::spawn(move || {
        for i in 1..=5 {
            tx.send(i).unwrap();
        }
        // tx 在此 drop，通道断开，迭代随之结束
    });
    let sum: i32 = rx.iter().sum();
    println!("sum = {sum}");
}', '并发', '', 228 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'channel 迭代器接收');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '克隆 Sender 多生产者', 'Sender 可克隆，多个线程共发一条通道', 'std mpsc 的 Sender<T> 实现了 Clone，每克隆一次就多一个生产者。各线程拿一个克隆体发送，接收端按到达顺序收到所有消息。

每个 Sender 独立 drop。只有当原始 sender 和所有克隆体全部 drop 后，接收端 recv 才返回 Disconnected、迭代才结束。

常见坑：在主线程留了一个 tx 忘记 drop，导致接收端永远等不到断开信号、程序挂起。显式 drop(tx) 关闭原始端是个好习惯。', 'use std::sync::mpsc;
use std::thread;

fn main() {
    let (tx, rx) = mpsc::channel();
    for id in 0..3 {
        let tx = tx.clone();
        thread::spawn(move || {
            tx.send((id, id * 100)).unwrap();
        });
    }
    drop(tx); // 关闭原始发送端
    let mut results: Vec<_> = rx.iter().collect();
    results.sort();
    for (id, v) in results {
        println!("生产者 {id} 发来 {v}");
    }
}', '并发', '', 229 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '克隆 Sender 多生产者');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'channel 断开与关闭', '任一端 drop 都会让另一端收到信号', '通道生命周期由两端的 drop 决定：所有 Sender drop 后，Receiver 再 recv 得到 Err(Disconnected)；Receiver drop 后，send 返回 Err(SendError<T>)，消息随错误一起归还给你。

这些错误不是异常而是正常控制流，常用于优雅的关停协议：主线程 drop sender，worker 的 for msg in rx 循环耗尽后自然退出。

SendError<T> 里带着没发出去的值，可以选择重试或落盘。断开检测也是一种「对端已死」的探活手段。', 'use std::sync::mpsc;

fn main() {
    let (tx, rx) = mpsc::channel::<i32>();
    drop(rx);
    match tx.send(1) {
        Ok(()) => println!("发送成功"),
        Err(e) => println!("接收端已关闭，发送失败: {e}"),
    }

    let (tx2, rx2) = mpsc::channel::<i32>();
    tx2.send(1).unwrap();
    drop(tx2);
    println!("第一条: {:?}", rx2.recv());
    println!("通道断开后: {:?}", rx2.recv());
}', '并发', '', 230 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'channel 断开与关闭');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'sync_channel 有界通道', 'sync_channel 容量满时 send 阻塞', 'mpsc::sync_channel(n) 创建容量为 n 的有界通道。缓冲区满时 send 阻塞，直到接收方取走元素——发送速率被消费速率钳制，这就是背压（backpressure）。

容量 0 是特殊的 rendezvous 模式：send 必须等到 recv 就绪才完成，两个线程在交接点会合，类似手递手传递。

有界通道用内存上限换确定性：无论生产者多快，缓冲最多占 n 个元素。系统设计中它是防止 OOM 的第一道闸门。', 'use std::sync::mpsc;
use std::thread;
use std::time::Duration;

fn main() {
    let (tx, rx) = mpsc::sync_channel(2); // 容量 2
    let producer = thread::spawn(move || {
        for i in 1..=4 {
            println!("生产 {i}");
            tx.send(i).unwrap(); // 满了会阻塞
            thread::sleep(Duration::from_millis(10));
        }
    });
    while let Ok(v) = rx.recv() {
        println!("消费 {v}");
    }
    producer.join().unwrap();
}', '并发', '', 231 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'sync_channel 有界通道');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'crossbeam 通道概念', 'crossbeam-channel：更快更全的通道库', 'crossbeam-channel 是事实上的标准通道库，修正了 std mpsc 的几个痛点：无界与有界统一 API、Sender 和 Receiver 都可克隆（真正的 MPMC）、性能更好。

它提供 select! 宏，可以同时等待多个通道的收发事件，还能与超时组合，这是 std 完全没有的能力。

选型经验：简单的一对一通信 std 就够用；需要多消费者、select 多路复用或极致性能时换 crossbeam。两者 API 几乎一致，迁移成本极低。', '', '进阶', '', 232 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'crossbeam 通道概念');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'crossbeam select! 多路', 'select! 同时等待多个通道事件', 'crossbeam 的 select! 宏模仿 Go 的 select：同时监听多个 recv/send 操作，哪个先就绪就执行哪个分支；全部未就绪则阻塞，还能配 default 做非阻塞尝试、default(timeout) 做限时等待。

它解决「一个线程要响应多个事件源」的问题：比如同时监听任务队列和停止信号，不必轮询，也不必为每个通道单独开线程。

注意多个分支同时就绪时是随机选择的，不保证优先级。对公平性敏感的场景要自己加权，或拆成两层 select 表达优先顺序。', '', '进阶', '', 233 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'crossbeam select! 多路');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Mutex 的 lock 与 Guard', 'lock 返回守卫，数据只能经守卫访问', 'std 的 Mutex<T> 把数据包在锁里面，lock() 成功返回 MutexGuard<T>。对数据的任何读写都必须经过守卫的 Deref/DerefMut——编译器强制「先加锁后访问」。

lock() 返回 LockResult：若有线程持锁 panic 会「中毒」，此时返回 Err(PoisonError)。多数代码直接 unwrap，或用 into_inner 取出数据继续。

Mutex<T> 本身就提供内部可变性，T 不需要再包 Cell/RefCell。跨线程共享单值的标准配方就是 Arc<Mutex<T>>。', 'use std::sync::{Arc, Mutex};
use std::thread;

fn main() {
    let list = Arc::new(Mutex::new(Vec::new()));
    let mut handles = vec![];
    for i in 0..3 {
        let list = Arc::clone(&list);
        handles.push(thread::spawn(move || {
            list.lock().unwrap().push(i);
        }));
    }
    for h in handles {
        h.join().unwrap();
    }
    let mut v = list.lock().unwrap().clone();
    v.sort();
    println!("共享 Vec = {v:?}");
}', '并发', '', 234 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Mutex 的 lock 与 Guard');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Mutex 中毒机制', '持锁 panic 使锁中毒，可检测可恢复', '线程在持有 MutexGuard 时 panic，互斥锁进入「中毒」状态：数据可能处于不一致的中间态。之后任何 lock() 都返回 Err(PoisonError)，把决策权交给你。

三种应对：unwrap 让错误传播（快速失败）；e.into_inner() 取出守卫继续使用（信任数据或自行校验）；平时用 mutex.is_poisoned() 监控健康度。

RwLock 有相同机制。中毒是 std 特有的保守设计，parking_lot 等库默认不中毒——它认为 panic 后继续使用也合理，这是设计哲学的分歧。', 'use std::sync::{Arc, Mutex};
use std::thread;

fn main() {
    let m = Arc::new(Mutex::new(0));
    let m2 = Arc::clone(&m);
    let h = thread::spawn(move || {
        let _guard = m2.lock().unwrap();
        panic!("持锁时 panic");
    });
    let _ = h.join();
    println!("is_poisoned = {}", m.is_poisoned());
    let guard = m.lock().unwrap_or_else(|e| {
        println!("检测到中毒，仍然取到数据");
        e.into_inner()
    });
    println!("value = {}", *guard);
}', '进阶', '', 235 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Mutex 中毒机制');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'MutexGuard 释放时机', '守卫 drop 即解锁，作用域决定临界区', 'MutexGuard 实现了 Drop：离开作用域（或被 mem::drop）时自动解锁。临界区 = 守卫活着的范围，这是 RAII 在并发中的典型应用——「忘记解锁」在 Rust 里不可能发生。

一个隐蔽的坑：临时表达式的守卫会活到语句结束。if let Some(x) = m.lock().unwrap().pop() 中锁会活满整个 if 块；在 async 中写 m.lock().unwrap() 后接 .await，锁会跨过 await 点。

想尽早释放就显式 drop(guard)，或给临界区套一个 {} 块。锁持有时间越短，并发度越高。', 'use std::sync::Mutex;

fn main() {
    let m = Mutex::new(0);
    {
        let mut g = m.lock().unwrap();
        *g += 1;
        println!("持锁中: {}", *g);
    } // g 在此 drop，锁自动释放
    let g2 = m.lock().unwrap(); // 不会死锁
    println!("再次加锁: {}", *g2);
}', '并发', '', 236 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'MutexGuard 释放时机');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'RwLock 读写并发', 'RwLock 允许多个读者或一个写者', 'RwLock<T> 区分两种守卫：read() 拿共享读锁，可同时存在多个；write() 拿独占写锁，与任何读、写互斥。读多写少的共享数据用它比 Mutex 并发度更高。

与 Mutex 一样，守卫 drop 自动释放，也存在中毒机制。读锁返回 RwLockReadGuard，写锁返回 RwLockWriteGuard，都通过 Deref 访问数据。

注意读锁不等于免费：大量读线程排队获取与释放仍有原子开销，且读者过多可能饿死写者（取决于平台策略）。写频繁的场景 Mutex 往往反而更快。', 'use std::sync::{Arc, RwLock};
use std::thread;

fn main() {
    let data = Arc::new(RwLock::new(String::from("初始")));
    let mut handles = vec![];
    for i in 0..3 {
        let d = Arc::clone(&data);
        handles.push(thread::spawn(move || {
            let r = d.read().unwrap();
            println!("读者 {i} 看到: {}", *r);
        }));
    }
    for h in handles {
        h.join().unwrap();
    }
    {
        let mut w = data.write().unwrap();
        w.push_str(" + 更新");
    }
    println!("最终: {}", data.read().unwrap());
}', '并发', '', 237 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'RwLock 读写并发');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '读写锁的写饥饿', '持续读流量可能让写者永远排队', '若读请求源源不断，写者每次尝试 write() 都发现有活跃读者而被迫等待——这就是写饥饿（writer starvation）。std 不保证公平策略，具体行为因平台而异。

缓解办法：读操作尽量短，拿到需要的数据立刻放锁；把「读-改-写」合并成一次 write 而不是 read+write 两步；竞争实在激烈时干脆换回 Mutex。

另一极端是写者优先策略造成读者饥饿。parking_lot::RwLock 提供 fair 模式，用一点吞吐换确定性。选型前先想清楚你的读写比例和延迟要求。', '', '进阶', '', 238 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '读写锁的写饥饿');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '死锁的四个条件', '互斥、占有等待、不剥夺、循环等待', '死锁发生需要四个条件同时成立：互斥（资源一次只能一个持有者）、占有且等待（拿着 A 等 B）、不可剥夺（锁不能被强行抢走）、循环等待（存在 A→B→A 的依赖环）。

破坏任意一个即可预防。工程上最可操作的是破坏「循环等待」：给所有锁定义全局顺序，所有人都按同一顺序加锁，环就不可能出现。

其余手段：缩短持锁时间压缩「占有等待」的窗口；用 try_lock 加超时实现可剥夺；设计上减少锁数量，优先无锁结构或消息传递。', '', '并发', '', 239 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '死锁的四个条件');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '固定锁顺序防死锁', '所有线程按相同顺序加锁', '两个线程分别按 A→B 和 B→A 的顺序拿锁，就可能互相等待形成死锁。修法简单：约定全局锁顺序（按地址或固定编号），所有代码路径都从小到大加锁。

银行转账是经典案例：从 X 转 Y 时先锁 id 较小者再锁较大者，无论转账方向如何顺序都一致，循环等待被打破。

锁多了维护顺序约定容易遗漏，可以封装「一次 lock 多把」的函数集中管理；测试阶段还可以借助 parking_lot 的 deadlock 检测功能抓死锁。', 'use std::sync::{Arc, Mutex};
use std::thread;

fn main() {
    let a = Arc::new(Mutex::new(1));
    let b = Arc::new(Mutex::new(2));
    let mut handles = vec![];
    for i in 0..2 {
        let a = Arc::clone(&a);
        let b = Arc::clone(&b);
        handles.push(thread::spawn(move || {
            // 两个线程都按 a -> b 的固定顺序加锁
            let ga = a.lock().unwrap();
            let gb = b.lock().unwrap();
            println!("线程 {i}: {} + {} = {}", *ga, *gb, *ga + *gb);
        }));
    }
    for h in handles {
        h.join().unwrap();
    }
}', '进阶', '', 240 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '固定锁顺序防死锁');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '锁粒度设计', '大锁简单低并发，小锁复杂高并发', '锁粒度指一把锁保护多少数据。一把大锁（整个 HashMap 一把锁）实现简单、几乎无死锁风险，但所有线程互相排队；细粒度（每个桶一把锁、分片 sharding）并发高，但复杂度和死锁风险同步上升。

经验法则：先粗后细。先用一把 Mutex 跑通并测出基线，profiling 证明锁是瓶颈后再拆分，例如把 map 分成 N 个 shard，key 哈希到对应分片各自加锁。

还要看持锁成本：锁内只做纯内存操作，网络、磁盘 IO 一律移到锁外，否则粒度切得再细也救不了吞吐。', '', '进阶', '', 241 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '锁粒度设计');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '缩小临界区', '锁内只做必要操作，快进快出', '临界区是持锁执行的代码段，越短越好。常见反模式：持锁做 IO、持锁调用不确定的回调、持锁克隆大对象——每一项都会把全部竞争线程拖住。

改造手法：先在锁内取出需要的少量数据（或用 mem::take/swap 换出所有权）立即放锁，再慢慢处理；确实需要写回时再短暂加锁。

Rust 的作用域天然配合这一模式：给临界区套一个 {} 块，守卫出块即释放。代码结构直接体现锁的边界，code review 时一眼可查。', '', '进阶', '', 242 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '缩小临界区');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Condvar 条件变量', 'Condvar 让线程等待条件成立再醒来', 'Condvar 与 Mutex 配对使用：线程在条件不满足时 wait，释放锁并挂起；另一线程改变条件后 notify_one 或 notify_all 唤醒等待者，避免轮询烧 CPU。

wait 必须在持锁状态下调用：它原子地完成「释放锁 + 睡眠」，醒来时重新拿锁再返回守卫。标准写法是 while !条件 { guard = cvar.wait(guard).unwrap() }。

为什么必须配锁？没有锁，「检查条件」和「挂起」之间条件可能被别的线程改掉，通知就丢了。锁把检查与等待连成一个不可分割的整体。', 'use std::sync::{Arc, Condvar, Mutex};
use std::thread;
use std::time::Duration;

fn main() {
    let pair = Arc::new((Mutex::new(false), Condvar::new()));
    let p2 = Arc::clone(&pair);
    let consumer = thread::spawn(move || {
        let (lock, cvar) = &*p2;
        let mut ready = lock.lock().unwrap();
        while !*ready {
            ready = cvar.wait(ready).unwrap();
        }
        println!("消费者: 收到就绪信号");
    });
    thread::sleep(Duration::from_millis(100));
    let (lock, cvar) = &*pair;
    *lock.lock().unwrap() = true;
    cvar.notify_one();
    println!("生产者: 已通知");
    consumer.join().unwrap();
}', '并发', '', 243 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Condvar 条件变量');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Condvar 与虚假唤醒', 'wait 可能无故醒来，必须用 while 复检', '操作系统允许条件变量在没有 notify 的情况下返回（spurious wakeup，虚假唤醒），POSIX 与 Windows 都可能发生。所以 wait 返回不代表条件成立。

正确姿势永远是用 while 循环包裹 wait：醒来后重新检查条件，不成立就继续睡。用 if 是经典 bug，平时不发作，压力下必然爆发。

std 还提供 wait_while(guard, |g| 条件) 把循环封装进去，以及 wait_timeout 做限时等待。notify_one 只唤醒一个等待者，多消费者场景要防「醒了但条件已被别人抢走」。', '', '进阶', '', 244 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Condvar 与虚假唤醒');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Barrier 屏障同步', 'Barrier 让 N 个线程齐步进入下阶段', 'Barrier::new(n) 创建一个需要 n 个线程会合的屏障：前 n-1 个调用 wait() 的线程阻塞，第 n 个到达时全部放行。适合「所有线程完成阶段一后同时开始阶段二」。

wait 返回 BarrierWaitResult，is_leader() 标识谁是最后到达者，常用于选出一个线程做汇总、打印这类只该发生一次的工作。

屏障是可复用的：一轮放行后自动重置，下一阶段的 wait 继续生效。「map 全部完成才 reduce」、并行迭代的轮次同步都是典型用法。', 'use std::sync::{Arc, Barrier};
use std::thread;

fn main() {
    let barrier = Arc::new(Barrier::new(3));
    let mut handles = vec![];
    for i in 0..3 {
        let b = Arc::clone(&barrier);
        handles.push(thread::spawn(move || {
            println!("线程 {i} 到达屏障");
            let idx = b.wait();
            println!("线程 {i} 通过屏障 (is_leader = {})", idx.is_leader());
        }));
    }
    for h in handles {
        h.join().unwrap();
    }
}', '并发', '', 245 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Barrier 屏障同步');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'OnceLock 一次性初始化', 'OnceLock 保证全局值只初始化一次', 'OnceLock<T> 是一个只能写一次的共享槽位：get_or_init 首次调用时执行初始化闭包，后续调用直接返回缓存引用；set 尝试写入，已初始化则返回 Err 并退回值。

相对老的 Once + static mut 方案，OnceLock 完全 safe，初始化闭包还能捕获环境。多线程同时 get_or_init 时只有一个线程执行初始化，其余阻塞等结果。

它解决「编译期算不出来、又想只算一次」的全局配置问题：数据库连接信息、编译好的正则、大型查找表都适用。', 'use std::sync::OnceLock;

static CONFIG: OnceLock<String> = OnceLock::new();

fn main() {
    let v = CONFIG.get_or_init(|| {
        println!("初始化只发生一次");
        String::from("配置值")
    });
    println!("v = {v}");
    let again = CONFIG.get().unwrap();
    println!("again = {again}");
    let set_result = CONFIG.set(String::from("新值"));
    println!("二次 set 成功? {}", set_result.is_ok());
}', '并发', '', 246 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'OnceLock 一次性初始化');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'LazyLock 惰性初始化', 'LazyLock 首次解引用时自动初始化', 'LazyLock<T, F>（1.80 稳定）把初始化闭包存进静态变量，第一次 deref 时执行并缓存，之后都是零成本访问，写法比 OnceLock 更声明式。

与 OnceLock 的区别：LazyLock 初始化自动触发、不可失败（闭包直接返回 T）、不支持 set；OnceLock 提供显式的 set/get_or_init 控制。

初始化闭包 panic 会导致每次访问都重新 panic。需要可失败初始化时，用 LazyLock<Result<T, E>> 包住错误。', 'use std::sync::LazyLock;

static GREETING: LazyLock<String> = LazyLock::new(|| {
    println!("LazyLock 首次访问时初始化");
    String::from("hello lazy")
});

fn main() {
    println!("main 开始（尚未初始化）");
    println!("第一次访问: {}", GREETING.len());
    println!("第二次访问: {}", GREETING.len());
}', '并发', '', 247 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'LazyLock 惰性初始化');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '原子类型家族', 'atomic 模块提供无锁基本类型', 'std::sync::atomic 为整型与布尔提供原子版本：AtomicBool、AtomicIsize/Usize、AtomicI8 到 I64、U8 到 U64、AtomicPtr<T> 等。所有操作保证不可分割。

与 Mutex 不同，原子类型不需要锁：CPU 用 LOCK 前缀指令保证单条操作的原子性，开销远小于互斥锁，适合计数器、标志位、状态字。

它们都是内部可变的：store/load/fetch_add 等方法只需 &self，因此可以直接放进 static 或 Arc 里跨线程共享，无需再包一层锁。', '', '并发', '', 248 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '原子类型家族');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'AtomicBool 标志位', 'AtomicBool 实现无锁停止信号', 'AtomicBool 最常见的用途是跨线程标志：主线程 store(true) 表示「该停了」，worker 循环里 load() 检查。相比 Mutex<bool> 省去锁开销，意图也更清晰。

注意它只保证单次读写的原子性。多个原子变量组合出的「状态机」需要内存序保证可见性顺序，复杂状态建议用 AtomicUsize 编码或直接用锁。

优雅停机、懒初始化完成标记、killswitch 都是典型场景。纯标志用 Relaxed 序通常足够；涉及「标志 + 数据」的发布模式必须用 Release/Acquire。', 'use std::sync::atomic::{AtomicBool, Ordering};
use std::sync::Arc;
use std::thread;
use std::time::Duration;

fn main() {
    let stop = Arc::new(AtomicBool::new(false));
    let s = Arc::clone(&stop);
    let worker = thread::spawn(move || {
        let mut n = 0u64;
        while !s.load(Ordering::Relaxed) {
            n += 1;
        }
        println!("worker 停止，循环了 {n} 次");
    });
    thread::sleep(Duration::from_millis(50));
    stop.store(true, Ordering::Relaxed);
    worker.join().unwrap();
}', '并发', '', 249 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'AtomicBool 标志位');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'fetch_add 原子计数', 'fetch_add 一步完成读改写并回旧值', 'fetch_add(n, order) 原子地把值加 n 并返回加之前的旧值。整个读-改-写是一条不可分割的 CPU 指令，多线程并发执行也不会丢更新——这正是普通 *c += 1 做不到的。

同族方法：fetch_sub、fetch_max/fetch_min、fetch_and/or/xor/nand。想要新值就拿旧值 +1。需要条件更新时用 compare_exchange。

经典用途：请求计数、ID 发号器（fetch_add(1) 的返回值即全局唯一序号）、引用计数的底层实现。纯计数场景 Relaxed 序已足够。', 'use std::sync::atomic::{AtomicUsize, Ordering};
use std::sync::Arc;
use std::thread;

fn main() {
    let counter = Arc::new(AtomicUsize::new(0));
    let mut handles = vec![];
    for _ in 0..4 {
        let c = Arc::clone(&counter);
        handles.push(thread::spawn(move || {
            for _ in 0..10_000 {
                c.fetch_add(1, Ordering::Relaxed);
            }
        }));
    }
    for h in handles {
        h.join().unwrap();
    }
    println!("结果 = {}", counter.load(Ordering::Relaxed));
}', '并发', '', 250 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'fetch_add 原子计数');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Ordering 五种内存序', '内存序控制原子操作的可见性保证', '现代 CPU 和编译器会重排内存操作，单线程无感，多线程下可能读到「过时」或「乱序」的值。Ordering 告诉编译器与 CPU：这条原子操作需要多强的顺序保证。

五种：Relaxed 只保证原子性；Acquire 用于读，其后的操作不许重排到它前面；Release 用于写，之前的操作不许重排到它后面；AcqRel 读写双向；SeqCst 最强，保证全局单一顺序。

选错是未定义行为级别的 bug 温床。经验：纯计数用 Relaxed；发布数据用 Release/Acquire 配对；拿不准就 SeqCst——正确优先于快。', '', '进阶', '', 251 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Ordering 五种内存序');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Relaxed 序适用场景', 'Relaxed 只要原子性，不要顺序', 'Relaxed 是最弱也最便宜的内存序：保证这次读写不可分割、值最终可见，但不约束它与其他内存操作的先后。别的线程可能晚很久才看到你的写入。

适用面窄但确实存在：纯计数器（QPS 统计、进度计数）——值本身正确即可，不依赖它同步其他数据；以及自旋等待中「无关紧要的试探读」。

红线：绝不能用 Relaxed 做「标志位 + 数据」的发布协议。先写数据再 Relaxed 置标志，另一个线程看到标志后读数据，可能读到旧值——这是教程里最常见的错误示范。', '', '进阶', '', 252 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Relaxed 序适用场景');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Acquire/Release 配对', 'Release 发布、Acquire 订阅建立同步', 'Release 写与 Acquire 读构成 synchronizes-with 关系：若线程 B 用 Acquire 读到线程 A 用 Release 写入的值，那么 A 在 Release 之前的所有写入，对 B 在 Acquire 之后的读全部可见。

这就是消息传递的内存序基础：先写数据（Relaxed 即可），再 Release 写标志；对方 Acquire 读标志成功后读数据，保证是新值。互斥锁的实现底层正是这个配对。

注意方向性：写方 Release、读方 Acquire，缺一个就退化成 Relaxed；方向写反则完全没有同步作用。', 'use std::sync::atomic::{AtomicBool, AtomicUsize, Ordering};
use std::thread;

fn main() {
    let ready = AtomicBool::new(false);
    let data = AtomicUsize::new(0);

    thread::scope(|s| {
        s.spawn(|| {
            data.store(42, Ordering::Relaxed);
            ready.store(true, Ordering::Release); // 发布
        });
        s.spawn(|| {
            while !ready.load(Ordering::Acquire) {
                std::hint::spin_loop();
            }
            // Acquire 保证看到 Release 之前的 data 写入
            println!("data = {}", data.load(Ordering::Relaxed));
        });
    });
}', '进阶', '', 253 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Acquire/Release 配对');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'SeqCst 顺序一致性', 'SeqCst 提供全局统一的观察顺序', 'SeqCst（顺序一致）在 Acquire/Release 基础上再加一条：所有 SeqCst 操作在所有线程眼中按同一个全局顺序发生，执行可排成一条公认的时间线。

Acquire/Release 只保证两两同步，多个线程可能观察到不同的「先后」——SeqCst 消除分歧。经典反例 store buffering：两线程各自 Release 写标志再 Acquire 读对方标志，可能都读到 0；SeqCst 则不会。

代价是 x86 上 SeqCst 的 store 需要 MFENCE 级指令，比 Release 贵。建议默认 SeqCst 写对，profiling 证明有热点再降级。', '', '进阶', '', 254 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'SeqCst 顺序一致性');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'CAS compare_exchange', 'CAS 比较并交换，无锁算法的基石', 'compare_exchange(current, new, success_order, failure_order) 原子地执行「若当前值等于 current 就换成 new」。返回 Ok(旧值) 表示成功，Err(实际值) 表示被别人抢先，拿实际值重试。

典型模式是 CAS 循环：load 读初值 → 计算新值 → compare_exchange 尝试提交 → 失败则根据 Err 返回的最新值重算再试。无锁栈、无锁队列全靠它。

compare_exchange_weak 允许伪失败但循环里更快；strong 版保证值相等必成功。注意失败序不能强于成功序，也不能是 Release。', 'use std::sync::atomic::{AtomicUsize, Ordering};
use std::thread;

fn main() {
    let max = AtomicUsize::new(0);
    thread::scope(|s| {
        for v in [3usize, 17, 9, 42, 25] {
            let max = &max;
            s.spawn(move || {
                let mut cur = max.load(Ordering::Relaxed);
                while v > cur {
                    match max.compare_exchange_weak(
                        cur, v, Ordering::SeqCst, Ordering::Relaxed,
                    ) {
                        Ok(_) => break,
                        Err(actual) => cur = actual,
                    }
                }
            });
        }
    });
    println!("max = {}", max.load(Ordering::SeqCst));
}', '进阶', '', 255 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'CAS compare_exchange');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'CAS 的 ABA 问题', '值变回去不等于中间没动过', 'ABA：线程读到值 A，准备 CAS 成 C；期间别的线程把它改成 B 又改回 A。CAS 看到「还是 A」就成功提交，但中间状态可能已被破坏——比如无锁栈的栈顶指针指回旧节点，而那个节点已被释放复用。

内存回收是 ABA 的重灾区：指针值相同不代表是同一个对象。解法包括给指针配版本号（tagged pointer，每次修改版本 +1，比较时连同版本一起比），以及 epoch、hazard pointer 这类延迟回收方案。

64 位平台上 AtomicUsize 拆一半做计数是常见 trick；跨平台的完整方案直接用 crossbeam-epoch 这类库，别徒手造。', '', '进阶', '', 256 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'CAS 的 ABA 问题');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '无锁栈 Treiber 概念', 'Treiber Stack 用 CAS 循环推弹栈顶', 'Treiber Stack 是最经典的无锁结构：维护一个原子栈顶指针。push 先建好新节点，然后 CAS 循环：读栈顶 → 让新节点的 next 指向它 → CAS 把栈顶换成新节点，失败说明有人插队，重读重试。

pop 对称：读栈顶 → CAS 把它换成它的 next。整个结构不需要任何锁，高竞争下吞吐远超 Mutex<Vec>。

难点不在算法在内存安全：pop 下来的节点何时能释放？别的线程可能正拿着它的指针。Rust 里通常借助 crossbeam-epoch 延迟回收，手写 unsafe 版本适合学习而非生产。', '', '进阶', '', 257 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '无锁栈 Treiber 概念');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '数据竞争 vs 竞态条件', 'data race 是 UB，竞态条件是逻辑错', '数据竞争（data race）：两个线程同时访问同一内存、至少一个是写、且没有同步——这是 Rust/C++ 内存模型里的未定义行为。Rust 的 Send/Sync 体系在编译期就杜绝了它。

竞态条件（race condition）是逻辑层面的时序依赖：比如「先查余额再扣款」两步之间被别人插足。它不一定违反内存安全（每个操作都有锁保护，整体仍可能错），但结果依赖调度运气。

Rust 帮你消灭了前者，后者仍是设计者的责任：把「检查 + 动作」放进同一临界区、用原子复合操作、或用消息传递替代共享状态。', '', '核心', '', 258 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '数据竞争 vs 竞态条件');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'false sharing 伪共享', '不同变量同住一条缓存行的隐形竞争', 'CPU 缓存以 64 字节缓存行为单位做一致性同步。两个线程各写各的变量，但变量恰好在同一条缓存行上，一致性协议会让这行在两个核之间反复失效、来回传输——性能雪崩，逻辑却完全正确。

诊断特征：线程数增加，吞吐反而下降。修复方法是让高频写的变量独占缓存行：#[repr(align(64))] 包装、padding 填充，或干脆各线程写本地变量最后汇总。

AtomicUsize 计数器数组是经典翻车现场——十六个计数器挤在两三条缓存行上。crossbeam 的 CachePadded 就是专门干这个的。', '', '进阶', '', 259 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'false sharing 伪共享');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '自旋锁 SpinLock 实现', '用 AtomicBool 加 CAS 手写一把锁', '自旋锁是最小的锁实现：一个 AtomicBool 表示「是否被持有」，lock 用 compare_exchange 抢（false→true 成功），抢不到就 spin_loop 原地转圈；unlock 直接 store(false, Release)。

Acquire 成功序 + Release 释放序构成正确的同步：临界区里的写入，对下一个拿到锁的线程保证可见。

自旋锁只在临界区极短、核数充足时优于互斥锁——等待线程不睡眠，干烧 CPU。真实项目请用 parking_lot::Mutex 或 spin crate，手写版的价值在于理解锁的本质。', 'use std::sync::atomic::{AtomicBool, AtomicUsize, Ordering};
use std::sync::Arc;
use std::thread;

struct SpinLock {
    locked: AtomicBool,
}

impl SpinLock {
    fn new() -> Self {
        SpinLock { locked: AtomicBool::new(false) }
    }
    fn lock(&self) {
        while self
            .locked
            .compare_exchange_weak(false, true, Ordering::Acquire, Ordering::Relaxed)
            .is_err()
        {
            std::hint::spin_loop();
        }
    }
    fn unlock(&self) {
        self.locked.store(false, Ordering::Release);
    }
}

fn main() {
    let lock = Arc::new(SpinLock::new());
    let counter = Arc::new(AtomicUsize::new(0));
    let mut handles = vec![];
    for _ in 0..4 {
        let lock = Arc::clone(&lock);
        let counter = Arc::clone(&counter);
        handles.push(thread::spawn(move || {
            for _ in 0..1000 {
                lock.lock();
                counter.fetch_add(1, Ordering::Relaxed);
                lock.unlock();
            }
        }));
    }
    for h in handles {
        h.join().unwrap();
    }
    println!("counter = {}", counter.load(Ordering::Relaxed));
}', '进阶', '', 260 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '自旋锁 SpinLock 实现');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'park 与 unpark 泊车', '线程级的一对一停车与唤醒', 'thread::park() 把当前线程挂起（「泊车」），直到别的线程对它持有的 Thread 句柄调用 unpark()。每个线程有一个「令牌」：unpark 先到时令牌存起来，下一次 park 立即返回，不会丢。

相比 Condvar，park/unpark 不需要锁和共享状态，是一对一精确唤醒的轻量原语。thread::current() 的句柄可以发给任何想唤醒它的人。

注意令牌只有一位：多次 unpark 只累积一次放行。park_timeout 可做限时等待。很多调度器（包括 tokio 的 worker 线程）底层就用它做休眠与唤醒。', 'use std::thread;
use std::time::Duration;

fn main() {
    let worker = thread::spawn(|| {
        println!("worker: 等待信号");
        thread::park();
        println!("worker: 被唤醒，开始工作");
    });
    thread::sleep(Duration::from_millis(100));
    println!("main: 发送唤醒");
    worker.thread().unpark();
    worker.join().unwrap();
}', '并发', '', 261 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'park 与 unpark 泊车');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'thread_local! 线程局部存储', '每个线程一份独立副本', 'thread_local! 声明的静态变量在每个线程中各初始化一份，互不干扰。通过 KEY.with(|v| ...) 闭包访问，天然线程安全——根本不存在共享，也就不需要同步。

典型用途：每线程缓存（随机数生成器、正则实例）、避免 Arc<Mutex> 的开销、以及不想跨线程传递的上下文。线程退出时对应副本被销毁。

Cell/RefCell 常与之搭配（线程内借用即可）。注意值不能跨线程取引用，with 闭包外拿不到；初始化是惰性的，首次 with 才执行。', 'use std::cell::Cell;
use std::thread;

thread_local! {
    static COUNTER: Cell<u32> = const { Cell::new(0) };
}

fn bump() {
    COUNTER.with(|c| c.set(c.get() + 1));
}

fn main() {
    let handles: Vec<_> = (0..3)
        .map(|id| {
            thread::spawn(move || {
                for _ in 0..id + 1 {
                    bump();
                }
                COUNTER.with(|c| println!("线程 {id} 计数 = {}", c.get()))
            })
        })
        .collect();
    for h in handles {
        h.join().unwrap();
    }
    COUNTER.with(|c| println!("主线程计数 = {}", c.get()));
}', '并发', '', 262 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'thread_local! 线程局部存储');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '手写线程池思路', '任务队列加 worker 循环的组装', '最小线程池三件套：一个任务队列（mpsc channel 即可）、N 个 worker 线程循环 recv 并执行任务、一个关停机制（drop sender 或发送毒药丸消息）。

《Rust 程序设计语言》最终章的 ThreadPool 是标准教材：Job = Box<dyn FnOnce() + Send>，消息 enum 区分 NewJob/Terminate，接收端包在 Arc<Mutex<Receiver>> 里共享。

生产环境直接用 rayon（CPU 密集）或 spawn_blocking（阻塞操作）。手写一遍的价值在于理解工作分发、优雅关停与生命周期。', '', '进阶', '', 263 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '手写线程池思路');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'rayon par_iter 深入', 'par_iter 把迭代器拆到多核执行', 'rayon 的 par_iter/into_par_iter 把集合切成块，分发给线程池并行处理。map/filter/sum 等适配器语义与串行迭代器一致，但执行顺序不保证。

使用前提：闭包必须 Send + Sync（会跨线程），数据只读共享或按块独占。归约类操作（sum/fold/reduce）由 rayon 自动合并各线程的局部结果。

适合 CPU 密集的大数据量任务：单元素开销要大于调度开销才有收益。几百个元素的小 vec 用 par_iter 反而更慢——判断标准永远是 benchmark。', 'use rayon::prelude::*;

fn main() {
    let v: Vec<u64> = (1..=1000).collect();
    let sum: u64 = v.par_iter().sum();
    println!("sum = {sum}");

    let squares: Vec<u64> = (1..=10).into_par_iter().map(|x| x * x).collect();
    println!("squares = {squares:?}");
}', '并发', '', 264 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'rayon par_iter 深入');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'rayon par_bridge 桥接', '普通迭代器一键转并行', '并非所有迭代器都能高效并行切分。par_bridge 把任意普通 Iterator 包成并行迭代器：内部用一个 channel 把元素分发给 rayon 线程池，适合「上游串行、处理并行」的场景。

典型例子：filter 之后的迭代器失去了精确长度（IndexedParallelIterator 需要长度切分）；或从文件逐行读取后想并行解析，par_bridge 都能接住。

代价是每个元素过一次 channel，有同步开销，且整体速率受最慢线程影响。能精确分块的场景优先 par_iter 或 (0..n).into_par_iter()。', 'use rayon::prelude::*;

fn main() {
    let total: u32 = (1..=100u32)
        .filter(|n| n % 2 == 0)
        .par_bridge()
        .map(|n| n * n)
        .sum();
    println!("total = {total}");
}', '进阶', '', 265 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'rayon par_bridge 桥接');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'ThreadPoolBuilder 定制', '定制 rayon 全局池：线程数与命名', 'rayon 默认全局池大小等于 CPU 核数。ThreadPoolBuilder 的 num_threads(n) 可覆盖默认值，thread_name 回调给 worker 命名，panic 时一眼认出是哪个池。

build_global 每个进程只能调一次，第二次返回 Err。想建多个隔离池（IO 池与计算池分开），用 build() 拿到 ThreadPool 实例，再 pool.install(|| ...) 在其中执行并行代码。

在 tokio 程序里用 rayon 建议自建池隔离，避免 CPU 密集任务挤占异步运行时的 worker。', 'use rayon::prelude::*;

fn main() {
    rayon::ThreadPoolBuilder::new()
        .num_threads(4)
        .thread_name(|i| format!("rayon-worker-{i}"))
        .build_global()
        .unwrap();

    let v: Vec<u64> = (1..=100).collect();
    let sum: u64 = v.par_iter().sum();
    println!("4 线程池中计算 sum = {sum}");

    let ids: Vec<String> = (0..8)
        .into_par_iter()
        .map(|_| rayon::current_thread_index().unwrap().to_string())
        .collect();
    println!("参与线程: {ids:?}");
}', '进阶', '', 266 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'ThreadPoolBuilder 定制');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'rayon 工作窃取', '空闲线程偷任务，负载自动均衡', 'work stealing 是 rayon 的调度核心：每个 worker 有自己的本地任务队列（双端队列），干完自己的活就去别的线程队列尾部「偷」一半任务来执行。

相比中心化任务队列，窃取大幅减少锁竞争：本地 push/pop 基本无锁，只有偷的时候才有同步。任务生成快的线程不会拖累慢的，负载自动均衡。

这也解释了 rayon 递归并行（par_iter 里再 par_iter）为什么高效：新任务进本地队列，闲线程自然来偷。写并行算法时把任务切小切碎，窃取机制才有发挥空间。', '', '进阶', '', 267 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'rayon 工作窃取');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'async fn 的本质', 'async fn 是返回 Future 的普通函数', 'async fn foo() -> T 编译后等价于 fn foo() -> impl Future<Output = T>：函数体被改写成状态机，调用时不执行任何代码，只构造并返回这个 Future。

「async」不产生线程、不注册事件、不做任何调度——它只是告诉编译器：这个函数体内允许使用 .await。执行与否、在哪执行，全由调用方把 Future 交给哪个执行器决定。

这一设计让 async 零成本：不被 poll 的 Future 就是一段没跑的数据。也因此，理解 Future 的 poll 模型是理解整个异步生态的钥匙。', '', '核心', '', 268 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'async fn 的本质');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '.await 挂起点', '.await 驱动子 Future 并允许让出', '表达式 x.await 的含义：轮询 x 这个 Future；返回 Ready(v) 就拿 v 继续；返回 Pending，当前任务让出执行权，等 x 内部登记的唤醒源触发后再从这一点恢复。

所以 await 点是异步函数的可中断点：执行器只在这类位置切换任务。两个 await 之间的代码是一段同步执行的原子片段，同一任务不会被其他任务打断。

没有 await 的 async fn 会在第一次 poll 时一口气跑完。await 不是语法糖版的 sleep，它是任务之间协作的让渡点。', 'use std::future::Future;
use std::pin::pin;
use std::task::{Context, Poll, Waker};

async fn add(a: i32, b: i32) -> i32 {
    a + b
}

async fn demo() -> i32 {
    println!("第一个 await 之前");
    let x = add(1, 2).await; // 挂起点（此处立即就绪）
    println!("拿到 x = {x}");
    x + 10
}

// 仅供演示：循环 poll 直到就绪的最小执行器
fn block_on<F: Future>(fut: F) -> F::Output {
    let mut fut = pin!(fut);
    let waker = Waker::noop();
    let mut cx = Context::from_waker(waker);
    loop {
        match fut.as_mut().poll(&mut cx) {
            Poll::Ready(v) => return v,
            Poll::Pending => std::thread::yield_now(),
        }
    }
}

fn main() {
    println!("结果 = {}", block_on(demo()));
}', '异步', '', 269 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '.await 挂起点');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Future trait 与 poll', 'Future 只有一个核心方法 poll', 'Future 是异步的根基 trait：type Output 是完成时的产出；fn poll(self: Pin<&mut Self>, cx: &mut Context) -> Poll<Output> 是唯一驱动方法。

poll 返回 Ready(v) 表示完成，Pending 表示「现在没结果，等通知」。契约要求：返回 Pending 前必须通过 cx.waker() 登记唤醒句柄，否则这个 Future 可能永远不再被轮询。

Future 是惰性的：没人 poll 就不推进。执行器的全部工作就是反复 poll 就绪任务——async 状态机、tokio 调度，底层都是这一个方法。', 'use std::future::Future;
use std::pin::Pin;
use std::task::{Context, Poll, Waker};

// 手写一个永远立即就绪的 Future
struct Ready<T>(Option<T>);

impl<T: Unpin> Future for Ready<T> {
    type Output = T;
    fn poll(mut self: Pin<&mut Self>, _cx: &mut Context<''_>) -> Poll<T> {
        Poll::Ready(self.0.take().expect("只能 poll 一次"))
    }
}

fn main() {
    let waker = Waker::noop();
    let mut cx = Context::from_waker(waker);
    let mut fut = Box::pin(Ready(Some(42)));
    match fut.as_mut().poll(&mut cx) {
        Poll::Ready(v) => println!("got {v}"),
        Poll::Pending => println!("pending"),
    }
}', '异步', '', 270 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Future trait 与 poll');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'async 状态机', '编译器把 async fn 改写成状态机', '编译器把 async fn 的函数体切成以 await 为边界的若干状态，每个状态保存「恢复执行所需的局部变量」。生成的匿名类型是一个 enum，每个变体对应一个暂停点。

poll 第一次被调用从头执行，遇到 Pending 的 await 就把现场（跨 await 存活的局部变量）存入自身并返回 Pending；下次 poll 从上次的变体继续。这本质上就是编译器帮你写的协程。

这解释了三个现象：Future 的大小取决于最大状态里存活变量的总量；跨 await 持有非 Send 类型会让整个 Future 变 !Send；状态内的自引用导致它必须 !Unpin。', '', '进阶', '', 271 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'async 状态机');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Executor 执行器', '执行器负责反复 poll 就绪任务', 'Future 自己不会动，执行器（executor）才是发动机：它维护任务队列，循环取出任务、构造 Context 与 Waker、调用 poll；Ready 的任务完成，Pending 的任务等 Waker 唤醒后重新入队。

标准库刻意不提供执行器。futures::executor::block_on 是最小实现；tokio、smol 是生产级选择，多线程执行器还负责把任务分发到线程池。

理解执行器的最佳练习是手写 block_on：对立即就绪的 Future，noop Waker 加循环 poll 就够；要支持真异步，则需要 parker/epoll 与 Waker 配合。', '', '异步', '', 272 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Executor 执行器');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Waker 唤醒机制', 'Waker 是任务就绪后的回调句柄', 'Waker 是执行器发给 Future 的「叫醒服务」句柄。Future 返回 Pending 前，应把 waker.clone() 存进它等待的事件源（定时器堆、IO 注册表）；事件就绪时调用 wake()，执行器收到信号便重新调度该任务。

一次 wake 对应一次重新 poll。wake 消耗句柄，wake_by_ref 不消耗。底层可用 RawWaker 构造，futures 的 arc_wake 提供安全封装。

正确唤醒是隐形契约：忘记 wake 任务永久挂起，多余 wake 只是空转。写自定义 Future 时，「Waker 存哪、何时 wake」是唯一要设计的协议。', '', '异步', '', 273 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Waker 唤醒机制');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Pin 为何必要', 'Pin 保证自引用状态机不被移动', 'async 状态机里可以存在自引用：一个局部变量持有同状态另一变量的地址。普通 Rust 类型移动后指针失效，但 Future 在两次 poll 之间可能被移动（塞进 Vec、移到堆上），自引用就悬垂了。

Pin<P> 是指针包装：一旦用 Box::pin 等方式固定住值，API 契约保证它不再被移动——除非类型实现 Unpin，声明「移动我无所谓」。

所以 poll 的签名是 self: Pin<&mut Self>：Future 实现者拿不到可自由移动的 &mut，能读写字段但不许挪位置。日常代码只需会 Box::pin，手写 pin 投影是库作者的事。', '', '进阶', '', 274 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Pin 为何必要');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Unpin 与 pin 投影', 'Unpin 声明可移动，投影处理字段', 'Unpin 是自动 trait，标记「移动我不破坏任何不变量」。几乎所有普通类型都是 Unpin；async 生成的 Future 默认 !Unpin。T: Unpin 时 Pin<&mut T> 可安全转回 &mut T，pin 形同虚设。

结构体包装 Future 字段时，需要把外层的 Pin<&mut Self>「投影」成字段的 Pin<&mut Field>：手写要 unsafe，正确性靠不变量维护。

pin-project(-lite) 宏自动生成安全投影，并强制 Unpin 一致性（外层 Unpin 当且仅当所有 #[pin] 字段 Unpin），tokio 内部大量使用。', '', '进阶', '', 275 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Unpin 与 pin 投影');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'impl Future 返回值', 'impl Trait 隐藏匿名 Future 类型', 'async fn 的返回类型是编译器生成的匿名状态机，写不出名字，签名上等价于 -> impl Future<Output = T>：手写 impl Future 返回 async 块是常见技巧。

impl Future 的价值在灵活组合：不同分支返回不同类型 Future 时，要么 Box<dyn Future> 统一，要么用 Either 包装。两个分支各返回一个 async 块会报错，因为它们的类型不同。

库 API 中返回 impl Future 比 async fn 更灵活（调用方能看到是否 Send 等 auto trait），也是 AFIT 稳定前的主流写法。', 'use std::future::Future;
use std::pin::pin;
use std::task::{Context, Poll, Waker};

fn make_adder(a: i32) -> impl Future<Output = i32> {
    async move { a + 100 }
}

fn block_on<F: Future>(fut: F) -> F::Output {
    let mut fut = pin!(fut);
    let waker = Waker::noop();
    let mut cx = Context::from_waker(waker);
    loop {
        match fut.as_mut().poll(&mut cx) {
            Poll::Ready(v) => return v,
            Poll::Pending => std::thread::yield_now(),
        }
    }
}

fn main() {
    let fut = make_adder(1);
    println!("future 已创建但尚未执行");
    println!("block_on 结果 = {}", block_on(fut));
}', '异步', '', 276 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'impl Future 返回值');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'async 块表达式', 'async {} 就地创建匿名 Future', 'async move { ... } 是表达式级的 async：不定义函数，就地生成一个 Future。捕获规则与闭包一致，async move 把环境变量所有权移入。

典型用途：给 tokio::spawn 传任务体（spawn 要求 ''static，几乎总是 async move）；在测试里包一小段异步逻辑；配合 Box::pin 动态构造分支不同的 Future。

async 块捕获 &self 时要小心生命周期：它产生的 Future 借用环境，不能交给要求 ''static 的 spawn。这时要么 move 克隆所需字段，要么用 Arc 共享。', 'use std::future::Future;
use std::pin::pin;
use std::task::{Context, Poll, Waker};

fn block_on<F: Future>(fut: F) -> F::Output {
    let mut fut = pin!(fut);
    let waker = Waker::noop();
    let mut cx = Context::from_waker(waker);
    loop {
        match fut.as_mut().poll(&mut cx) {
            Poll::Ready(v) => return v,
            Poll::Pending => std::thread::yield_now(),
        }
    }
}

fn main() {
    let name = String::from("Rust");
    let fut = async move {
        format!("hello, {name}")
    };
    println!("block_on 返回: {}", block_on(fut));
}', '异步', '', 277 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'async 块表达式');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Future 的惰性', 'Future 不 poll 不执行', '创建 Future 只是构造了一个状态机对象，函数体一行都不会跑——这与 JS Promise「创建即启动」根本不同。必须把 Future 交给执行器（.await、spawn、block_on）才开始推进。

惰性的好处：组合零成本，可以先把一堆 Future 拼装成 join/select 结构再统一驱动；不想要的 Future 直接 drop，无副作用。

由此产生经典 bug：let handle = some_async_fn(); 然后继续走，以为任务在后台跑——其实什么都没发生。另一个推论：drop 一个运行中的 Future 就是取消它（在下一个 await 点生效）。', 'use std::future::Future;
use std::pin::pin;
use std::task::{Context, Poll, Waker};

fn block_on<F: Future>(fut: F) -> F::Output {
    let mut fut = pin!(fut);
    let waker = Waker::noop();
    let mut cx = Context::from_waker(waker);
    loop {
        match fut.as_mut().poll(&mut cx) {
            Poll::Ready(v) => return v,
            Poll::Pending => std::thread::yield_now(),
        }
    }
}

fn main() {
    let fut = async {
        println!("【Future 内部】开始执行了");
        7
    };
    println!("future 已创建，但上面的打印还没出现");
    let v = block_on(fut);
    println!("被 poll 之后才执行，结果 = {v}");
}', '异步', '', 278 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Future 的惰性');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'trait 中的 async fn', '原生 AFIT 与对象安全的取舍', 'Rust 1.75 起支持在 trait 里直接写 async fn（async fn in trait，AFIT）：编译器为每个实现生成返回 impl Future 的方法，静态分发场景开箱即用。

但带 async fn 的 trait 默认不是 dyn 兼容（对象不安全）：每个实现的 Future 类型不同，vtable 无法抹平。需要 Box<dyn Trait> 时，要让方法返回 BoxFuture<''_, T> 手动擦除。

公开 trait 还要注意 Send 边界：AFIT 生成的 Future 是否 Send 取决于实现，跨线程 spawn 时需要 where 子句或宏钉死。', '', '异步', '', 279 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'trait 中的 async fn');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'async-trait 宏', 'async-trait 宏用 Box 换对象安全', '#[async_trait] 宏把 trait 里的 async fn 改写成返回 Pin<Box<dyn Future<Output = T> + Send>>：每次调用堆分配一个 Future，换来 dyn Trait 可用与 Send 保证。

用法是在 trait 与 impl 上都加 #[async_trait]，之后照常写 async fn，Box<dyn Trait> 也能用了。不需要 Send 时用 #[async_trait(?Send)]。

代价是每次调用一次 Box 分配与动态分发。原生 AFIT 稳定后，纯静态分发场景可以不再依赖它。', '', '进阶', '', 280 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'async-trait 宏');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'tokio 两种运行时', '单线程与多线程两种调度器', 'tokio 分两种 flavor：current_thread 单线程跑所有任务，适合配合 LocalSet 跑 !Send Future；multi_thread 是默认的多线程工作窃取调度器，worker 数默认为 CPU 核数。

可并行、核多选 multi_thread；测试或 !Send 资源选 current_thread。spawn 在两种模式下都要求 Send + ''static。

手写用 Runtime::new() 或 Builder::new_current_thread().enable_all().build()，enable_all 打开 IO 与定时器。', '', '异步', '', 281 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'tokio 两种运行时');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '#[tokio::main] 宏参数', 'flavor 与 worker_threads 控制运行时', '#[tokio::main] 把 async main 包进一个同步 main：内部构建运行时并 block_on 你的函数体。默认 flavor = "multi_thread"。

常用参数：flavor = "current_thread" 切单线程；worker_threads = 4 指定线程数；start_paused 配合 tokio::time 冻结测试时间。

等价手写：Builder::new_multi_thread().enable_all().build()?.block_on(...)。理解这层展开有助于排查「运行时里再建运行时」的报错。', '#[tokio::main(flavor = "current_thread")]
async fn main() {
    println!("运行在单线程运行时上");
    let v = tokio::spawn(async { 40 + 2 }).await.unwrap();
    println!("任务结果 = {v}");
}', '异步', '', 282 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '#[tokio::main] 宏参数');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'tokio::spawn 派生任务', 'spawn 把 Future 交给运行时并发执行', 'tokio::spawn(fut) 要求 Future: Send + ''static，把它变成独立任务立即调度，返回 JoinHandle<T>。任务不是 OS 线程，调度与切换在用户态完成，极轻量。

handle.await 取回 Result<T, JoinError>：任务 panic 或被 abort 都是 Err。不 await 句柄任务就在后台跑（detach），运行时关闭会终止未完成者。

要求 Send 是因为 multi_thread 下任务会跨 worker 迁移；!Send 任务用 spawn_local 配合 LocalSet。', 'use std::time::Duration;

#[tokio::main]
async fn main() {
    let mut handles = vec![];
    for i in 1..=3u64 {
        handles.push(tokio::spawn(async move {
            tokio::time::sleep(Duration::from_millis(10 * i)).await;
            i * 10
        }));
    }
    for h in handles {
        println!("拿到 {}", h.await.unwrap());
    }
}', '异步', '', 283 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'tokio::spawn 派生任务');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'tokio 任务的 ''static', 'spawn 的 Future 不能借用栈数据', 'tokio::spawn 要求 Future: ''static，理由与 thread::spawn 相同：任务可能比创建它的函数活得久，借用栈引用会悬垂。闭包捕获要 move，借用 &self、&str 参数会编译失败。

应对模式：把需要的字段 clone 或包 Arc 后 move 进去；String 替代 &str；确实需要借用就不 spawn——直接在原地 .await，或用 join!/select! 并发而不派生新任务。

「借用跨 spawn」是新手最高频的编译错误之一。记住：spawn 是所有权边界，进去的东西必须能独立存活。', '', '异步', '', 284 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'tokio 任务的 ''static');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'JoinHandle 与 abort', 'JoinHandle 可等待、可中止、可分离', 'tokio 的 JoinHandle 三合一：await 它取结果（Result<T, JoinError>）；abort() 请求取消——任务在下一个 .await 让出点被丢弃，不是立即杀死；丢掉句柄则任务 detach 后台运行。

取消的本质是 drop Future：状态机析构，局部变量正常 drop，但「取消点之后」的代码不会执行。清理逻辑要放在析构函数或作用域守卫里，而不是被取消的代码路径上。

JoinError 用 is_cancelled()/is_panic() 区分死因。运行时关闭时，未完成的任务直接终止，不会等它们。', 'use std::time::Duration;

#[tokio::main]
async fn main() {
    let handle = tokio::spawn(async {
        loop {
            tokio::time::sleep(Duration::from_millis(10)).await;
            println!("任务运行中...");
        }
    });
    tokio::time::sleep(Duration::from_millis(35)).await;
    handle.abort();
    match handle.await {
        Ok(_) => println!("正常结束"),
        Err(e) if e.is_cancelled() => println!("任务已被取消"),
        Err(e) => println!("其他错误: {e}"),
    }
}', '异步', '', 285 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'JoinHandle 与 abort');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'tokio::join! 并发等待', 'join! 在一个任务内并发驱动多个 Future', 'tokio::join!(a, b, c) 同时轮询多个 Future，全部完成才返回各自的 Output 元组。它在当前任务内并发而非并行，适合同时推进几件互不依赖的事。

与 spawn 的区别：join! 不派生新任务，Future 不需要 Send + ''static，可以借用局部变量；但任一 Future 慢会拖住整体返回，且各分支没有独立的取消与错误处理。

注意 join! 不提供「一个失败提前返回」：想首个完成就用 select!，批量同构任务用 futures::future::join_all。总耗时是 max 而非 sum——这正是并发与顺序 await 的差别。', 'use std::time::Duration;
use tokio::time::sleep;

async fn task(name: &str, ms: u64) -> String {
    sleep(Duration::from_millis(ms)).await;
    format!("{name} 完成({ms}ms)")
}

#[tokio::main]
async fn main() {
    let start = std::time::Instant::now();
    let (a, b, c) = tokio::join!(
        task("A", 50),
        task("B", 30),
        task("C", 20),
    );
    println!("{a} / {b} / {c}");
    println!("总耗时约: {:?}", start.elapsed());
}', '异步', '', 286 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'tokio::join! 并发等待');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'tokio::select! 多路复用', 'select! 竞速多个分支，先到先得', 'tokio::select! 同时驱动多个分支的 Future，第一个完成的分支执行对应代码块，其余分支的 Future 被 drop（取消）。常用于「响应或超时」「数据或关停信号」二选一。

分支模式可以解构结果，如 Some(v) = rx.recv() => ...；还有 else 分支处理所有模式都不匹配的情况；biased; 关键字让分支按书写顺序轮询（默认随机轮询保证公平）。

重大警告：每个分支必须是取消安全的（cancel safe）——被 drop 不能丢数据。tokio 的 recv、sleep 是取消安全的；而「读到一半」的 framed read 这类操作可能不安全。', 'use std::time::Duration;
use tokio::time::sleep;

#[tokio::main]
async fn main() {
    let (tx, mut rx) = tokio::sync::mpsc::channel::<&str>(4);
    tokio::spawn(async move {
        sleep(Duration::from_millis(30)).await;
        tx.send("数据到了").await.unwrap();
    });

    tokio::select! {
        Some(msg) = rx.recv() => println!("分支1: 收到 {msg}"),
        _ = sleep(Duration::from_millis(500)) => println!("分支2: 超时了"),
    }
}', '异步', '', 287 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'tokio::select! 多路复用');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'tokio::time::sleep', 'sleep 挂起任务而不阻塞线程', 'tokio::time::sleep(d).await 把当前任务挂起 d，期间 worker 线程去跑别的任务——这与 std::thread::sleep 阻塞整个 OS 线程有本质区别。异步代码里用错后者是头号事故。

实现上 sleep 基于运行时的时间轮：到期由定时器驱动唤醒任务，默认精度毫秒级，有更高分辨率需求要自己评估。

配套 API：sleep_until(deadline) 睡到绝对时刻；测试里用 time::pause() 和 advance() 虚拟时间快进，超时测试不必真等。', 'use std::time::{Duration, Instant};

#[tokio::main]
async fn main() {
    let start = Instant::now();
    tokio::time::sleep(Duration::from_millis(100)).await;
    println!("睡了 {:?}", start.elapsed());
    println!("sleep 期间线程可以去跑别的任务，不阻塞 OS 线程");
}', '异步', '', 288 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'tokio::time::sleep');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'tokio::time::timeout 超时', 'timeout 给 Future 包一层截止期限', 'timeout(d, fut).await 返回 Result<T, Elapsed>：d 内完成得 Ok，超时返回 Err(Elapsed)，此时 fut 被 drop（取消）。它是给任何异步操作加保险丝的标准做法。

注意超时是「包装取消」不是「杀线程」：fut 在下一个 poll 边界被丢弃。若 fut 内部有不可取消的操作（已发出的写请求），超时返回不代表对端没收到。

嵌套 timeout 时内层先生效。与 select! 加 sleep 分支相比，timeout 更简洁且语义明确；Elapsed 只说明超时，不包含 fut 自身的错误。', 'use std::time::Duration;
use tokio::time::{sleep, timeout};

async fn slow() -> &''static str {
    sleep(Duration::from_millis(200)).await;
    "slow 完成"
}

#[tokio::main]
async fn main() {
    match timeout(Duration::from_millis(50), slow()).await {
        Ok(v) => println!("成功: {v}"),
        Err(_) => println!("超时了，future 被丢弃"),
    }
    match timeout(Duration::from_millis(500), slow()).await {
        Ok(v) => println!("成功: {v}"),
        Err(_) => println!("超时"),
    }
}', '异步', '', 289 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'tokio::time::timeout 超时');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'tokio::time::interval', 'interval 按固定周期 tick', 'interval(period) 返回定时器，tick().await 每个周期返回一次：第一次立即完成，之后按周期对齐。适合做心跳、定时采集、限流窗口。

关键在 MissedTickBehavior：任务被别的逻辑占住错过节拍时，Burst（默认，补发欠下的 tick）、Delay（顺延，实际周期变长）、Skip（跳过，对齐下一个整点）三种策略语义完全不同。

监控类任务用 Skip 避免补发风暴；计费、日志窗口用 Delay 保证间隔。period 最小 1ms，过密的周期会被合并。', 'use std::time::Duration;
use tokio::time::{interval, MissedTickBehavior};

#[tokio::main]
async fn main() {
    let mut ticker = interval(Duration::from_millis(30));
    ticker.set_missed_tick_behavior(MissedTickBehavior::Skip);
    for i in 0..5 {
        ticker.tick().await;
        println!("第 {i} 次 tick");
    }
}', '异步', '', 290 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'tokio::time::interval');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'tokio mpsc 有界通道', 'tokio mpsc：异步世界的有界队列', 'tokio::sync::mpsc::channel(cap) 创建有界通道：send 是异步的，缓冲满时挂起等待（背压内建）；recv 返回 Option<T>，所有 Sender drop 后收到 None，天然结束循环。

Sender 可 clone 成多生产者，Receiver 单消费者。unbounded_channel 提供无界版本（send 不挂起），但失去背压可能 OOM，要慎用。

与 std mpsc 的区别不只是异步化：std 无界、tokio 默认有界——这是设计哲学的进步，强迫你想清楚容量。try_send/try_recv 用于不能挂起的上下文。', 'use std::time::Duration;

#[tokio::main]
async fn main() {
    let (tx, mut rx) = tokio::sync::mpsc::channel::<u32>(2);
    let producer = tokio::spawn(async move {
        for i in 1..=5 {
            tx.send(i).await.unwrap(); // 满了会挂起等待
            println!("发送 {i}");
        }
    });
    while let Some(v) = rx.recv().await {
        println!("收到 {v}");
        tokio::time::sleep(Duration::from_millis(10)).await;
    }
    producer.await.unwrap();
}', '异步', '', 291 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'tokio mpsc 有界通道');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'tokio oneshot 单发通道', 'oneshot：一次性的值交接', 'oneshot::channel 只传一次值：Sender::send 消耗自身，Receiver await 一次。典型用途是「请求-响应」配对的回程票：把 tx 随请求发出去，处理方算完 send 回来。

错误语义清晰：接收方先 drop，send 返回 Err（值被退回）；发送方没 send 就 drop，rx.await 返回 Err(RecvError)。可据此实现可靠的取消与存活检测。

它比 mpsc 更轻：无缓冲管理，就是一次所有权转移。配合 select! 可以实现「结果或取消」的双等待。', '#[tokio::main]
async fn main() {
    let (tx, rx) = tokio::sync::oneshot::channel::<String>();
    tokio::spawn(async move {
        tx.send("一次性的结果".to_string()).unwrap();
    });
    match rx.await {
        Ok(v) => println!("收到: {v}"),
        Err(_) => println!("发送方提前 drop 了"),
    }
}', '异步', '', 292 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'tokio oneshot 单发通道');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'tokio broadcast 广播', 'broadcast：一写多读的订阅频道', 'broadcast::channel(cap) 支持多个 Receiver 各自收到全部消息（发布订阅）。tx.subscribe() 或 rx.resubscribe() 增加订阅者，每个订阅者独立游标。

通道是环形缓冲：订户消费太慢，落后的消息会被覆盖，recv 返回 Err(RecvError::Lagged(n)) 告知丢了多少条——这是与 mpsc 的本质区别，广播宁可丢也不让生产者等。

所有订阅者都 drop 后 send 返回 Err。聊天室、配置变更通知、行情推送都是它的主场，容量决定能容忍多大的消费延迟。', 'use std::time::Duration;

#[tokio::main]
async fn main() {
    let (tx, _) = tokio::sync::broadcast::channel::<&str>(8);
    let mut rx1 = tx.subscribe();
    let mut rx2 = tx.subscribe();
    tokio::spawn(async move {
        for msg in ["开盘", "涨停", "收盘"] {
            tx.send(msg).unwrap();
            tokio::time::sleep(Duration::from_millis(10)).await;
        }
    });
    let h1 = tokio::spawn(async move {
        while let Ok(m) = rx1.recv().await {
            println!("订阅者1: {m}");
        }
    });
    let h2 = tokio::spawn(async move {
        while let Ok(m) = rx2.recv().await {
            println!("订阅者2: {m}");
        }
    });
    h1.await.unwrap();
    h2.await.unwrap();
}', '异步', '', 293 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'tokio broadcast 广播');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'tokio watch 观察通道', 'watch：只保留最新值的观察通道', 'watch::channel(init) 是一对「最新值」通道：send 覆盖旧值（无队列），Receiver 通过 borrow() 随时读当前值，changed().await 等待下一次变更。

与 broadcast 的区别：watch 只关心最新状态（中间值被合并），broadcast 关心每条消息。配置热更新、关机信号适合 watch；事件流适合 broadcast。

rx.borrow_and_update() 读取并标记已见；wait_for(|v| 条件) 可以等到满足条件的值出现。Sender 侧 send_replace 无论有无接收者都成功。', 'use std::time::Duration;

#[tokio::main]
async fn main() {
    let (tx, mut rx) = tokio::sync::watch::channel(0i32);
    let watcher = tokio::spawn(async move {
        while rx.changed().await.is_ok() {
            println!("观察到新值: {}", *rx.borrow());
        }
        println!("发送端已关闭，观察者退出");
    });
    for i in 1..=3 {
        tx.send(i).unwrap();
        tokio::time::sleep(Duration::from_millis(20)).await;
    }
    drop(tx);
    watcher.await.unwrap();
}', '异步', '', 294 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'tokio watch 观察通道');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'tokio::sync::Mutex', 'tokio Mutex：守卫可跨 await 的异步锁', 'tokio 的 Mutex 是异步感知的：lock().await 等待时不阻塞线程，而是挂起任务。守卫 MutexGuard 是 Send 的，可以持有它跨过 await——std Mutex 的守卫做不到（会让 Future 变 !Send）。

代价是比 std Mutex 重得多的开销：每次加锁都可能经历任务调度。经验法则：只在「必须持锁跨 await」时用 tokio Mutex；纯同步的短临界区用 std Mutex 更快。

它提供 try_lock 做非阻塞尝试，也有 into_inner/get_mut 等绕过等待的访问。注意它没有中毒机制，持锁 panic 后锁直接释放。', 'use std::sync::Arc;
use tokio::sync::Mutex;

#[tokio::main]
async fn main() {
    let counter = Arc::new(Mutex::new(0));
    let mut handles = vec![];
    for _ in 0..5 {
        let c = Arc::clone(&counter);
        handles.push(tokio::spawn(async move {
            let mut g = c.lock().await;
            *g += 1;
        }));
    }
    for h in handles {
        h.await.unwrap();
    }
    println!("counter = {}", *counter.lock().await);
}', '异步', '', 295 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'tokio::sync::Mutex');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'spawn_blocking 阻塞任务', '把阻塞操作转移到专用线程池', '异步运行时的铁律是 worker 线程不能阻塞。文件 IO、同步库调用、CPU 密集计算都会卡住整个 executor——spawn_blocking 把这些代码丢进专门的阻塞线程池执行，返回 JoinHandle。

阻塞池与核心 worker 隔离：默认上限很大（512 线程），因为它假设线程大多在睡眠等待。返回值照旧 .await 取回。

使用信号：代码里有 std::fs、std::net、rusqlite、复杂计算，就该包 spawn_blocking。另一个工具 block_in_place 会原地转换当前线程角色，但只能在 multi_thread 运行时用。', '#[tokio::main]
async fn main() {
    let result = tokio::task::spawn_blocking(|| {
        // 模拟 CPU 密集或阻塞操作
        let mut sum = 0u64;
        for i in 0..1_000_000 {
            sum += i;
        }
        sum
    })
    .await
    .unwrap();
    println!("blocking 任务结果 = {result}");
}', '异步', '', 296 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'spawn_blocking 阻塞任务');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '异步任务 vs OS 线程', '任务轻在内存与切换成本', 'OS 线程：MB 级栈、内核调度、上下文切换微秒级，数千个就到瓶颈。异步任务：KB 级状态机、用户态调度、切换只是函数调用，单机轻松百万级并发。

但轻量有代价：异步要求全链路非阻塞，一个阻塞调用污染整个运行时；栈被状态机化后调试栈不直观；生态上每个同步库都要找异步替代品或 spawn_blocking。

结论不是「异步取代线程」：CPU 密集用线程（rayon），IO 密集高并发用异步，两者混布（异步壳 + 阻塞池）才是生产常态。', '', '核心', '', 297 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '异步任务 vs OS 线程');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'epoll 与 io_uring', '内核事件通知是异步 IO 的底座', 'Linux 的 epoll：把成千上万个 socket 注册进一个 epoll 实例，epoll_wait 一次系统调用拿回所有就绪事件，避免每连接一线程。macOS/BSD 对应 kqueue，Windows 是 IOCP。

io_uring 更进一步：提交与完成两个共享环形队列，请求丢进队列由内核异步执行，完成后收割，系统调用和拷贝都大幅减少。epoll 只是「就绪通知」，读写仍同步做；io_uring 才是真正的异步 IO。

tokio 在 Linux 用 epoll，mio 是这些机制的跨平台抽象。理解就绪模型，才能理解「注册 Waker、事件来了 wake」的桥接逻辑。', '', '进阶', '', 298 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'epoll 与 io_uring');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Reactor 与 Proactor', '两种事件驱动架构', 'Reactor（反应堆）：事件源就绪后通知你，由你执行实际 IO。epoll/kqueue 模型：epoll_wait 返回「这个 socket 可读了」，然后你自己 read。tokio、mio、Netty 都是 Reactor。

Proactor（前摄器）：你把整个 IO 操作（连缓冲区一起）委托给系统，完成后通知你结果。Windows IOCP 与 Linux io_uring 是代表。

区别影响抽象设计：Reactor 的 Future 是「等就绪再自己干」，Proactor 是「已提交等完成」。io_uring 兴起后，trait 设计也在向缓冲区所有权转移演进。', '', '进阶', '', 299 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Reactor 与 Proactor');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'block_in_place 用法', 'block_in_place 原地切换执行模式', 'block_in_place 告诉运行时「我要在当前线程阻塞」：multi_thread 调度器把该线程标记为阻塞，手上其他任务移交别的 worker，然后你安心阻塞。

与 spawn_blocking 的区别：不切线程、无调度开销，但仅限 multi_thread，current_thread 下直接 panic。频繁阻塞还是应该入阻塞池。

嵌套运行时问题（block_on 里再 block_on 会 panic）也常用它解决：block_in_place(|| Handle::current().block_on(fut))。', '', '进阶', '', 300 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'block_in_place 用法');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Stream 异步流', 'Stream 是异步版的 Iterator', 'Stream trait（futures-rs 定义）：poll_next(cx) -> Poll<Option<Item>>，把 Iterator 的 next 变成异步轮询。Some(v) 是元素，None 是结束，Pending 是「还没到」。

它有整套适配器：map/filter/take/chunks 和 next().await。异步通道、interval、TCP 帧流都可抽象成 Stream。

std 尚未内置 Stream，事实标准是 futures::Stream。poll 模型与 Future 同构，只是产出从一个值变成一串值。', '', '异步', '', 301 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Stream 异步流');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'futures::stream 工具集', 'stream::iter 与适配器实战', 'futures::stream 是 Stream 工具箱：iter(vec) 集合变流、once(fut) 单元素流、pending() 永不结束、empty() 空流、unfold 状态生成流、poll_fn 手写底层。

map/filter 接收异步闭包（闭包返回 Future），take_while、skip、chain 与迭代器神似；收集用 collect::<Vec<_>>().await 或 for_each。

stream::iter 配合 buffer_unordered 是批量任务并发的惯用组合。调试时用 .enumerate().inspect() 观察元素。', 'use futures::stream::{self, StreamExt};

#[tokio::main]
async fn main() {
    let v = stream::iter(vec![1, 2, 3, 4, 5])
        .map(|x| x * 10)
        .filter(|x| async move { *x > 20 })
        .collect::<Vec<_>>()
        .await;
    println!("结果 = {v:?}");
}', '异步', '', 302 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'futures::stream 工具集');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'buffer_unordered 限流', 'buffer_unordered：固定并发度的执行', 'stream::iter(tasks).map(耗时操作).buffer_unordered(n) 是最实用的并发模式：同时驱动最多 n 个 Future，任一完成立刻补位下一个，结果按完成顺序（unordered）流出。

对比：join_all 一次性全部并发（千个任务就千个并发，可能打爆下游）；buffered(n) 限流但按提交顺序输出（队头阻塞）；buffer_unordered(n) 限流加无序，吞吐最好。

「n」就是你的并发预算：对第三方 API 限流、数据库连接池大小、带宽保护都靠它控制。配合 timeout 可以给每个任务单独上保险丝。', 'use futures::stream::{self, StreamExt};
use std::time::Duration;

#[tokio::main]
async fn main() {
    let start = std::time::Instant::now();
    let results: Vec<_> = stream::iter(1..=6u64)
        .map(|i| async move {
            tokio::time::sleep(Duration::from_millis(50)).await;
            i
        })
        .buffer_unordered(3) // 最多 3 个并发
        .collect()
        .await;
    println!("结果 = {results:?}");
    println!("6 个任务 x 50ms，并发 3，总耗时 {:?}", start.elapsed());
}', '进阶', '', 303 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'buffer_unordered 限流');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'join_all 批量并发', 'join_all：等一整批 Future 全部完成', 'futures::future::join_all(vec_of_futures) 并发驱动整个 Vec，全部完成后按原顺序返回结果 Vec。任务已收集好、彼此独立时最顺手。

内部把所有 Future 组织成树形轮询，比逐个 await 快得多（总耗时约等于最慢者）。但它没有并发上限——一万个任务就一万个并发 Future，下游（API/DB）可能被打爆，这时换 buffer_unordered。

想「任一完成就处理」用 FuturesUnordered（它本身就是一个可动态 push 的无序并发集合）；想「首个成功就返回」用 select_ok。', 'use futures::future::join_all;
use std::time::Duration;

#[tokio::main]
async fn main() {
    let futs: Vec<_> = (1..=5u64)
        .map(|i| async move {
            tokio::time::sleep(Duration::from_millis(i * 10)).await;
            i * i
        })
        .collect();
    let results = join_all(futs).await;
    println!("全部完成: {results:?}");
}', '异步', '', 304 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'join_all 批量并发');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '取消安全性', '取消安全：被 drop 的 Future 不丢状态', 'Rust 异步的取消 = drop Future：select! 超时、abort、连接断开都会触发。取消安全的 Future（sleep、mpsc recv）被 drop 不留后遗症；不安全的（read_exact 读到一半）被 drop 后，已读的数据就丢了。

判断标准：Future 在 Pending 时被 drop，是否丢失已发生操作的成果？read_exact 可能已把部分字节写进缓冲区并推进游标，取消后无处找回。

防御手法：select 分支只用取消安全的操作；必须取消不安全的操作时，把它放进独立任务用 channel 传结果，取消只丢「等待」不丢「数据」。', '', '进阶', '', 305 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '取消安全性');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '背压 backpressure', '下游跟不上时，让上游慢下来', '生产快消费慢而没有缓冲上限，队列就无限膨胀直至 OOM。背压是让「快的一方被迫等」的机制：有界 channel 的 send 挂起、buffer_unordered 的 n 上限、TCP 的滑动窗口，都是同一思想。

设计要点：每一跳都要有界。无界队列 = 把内存当队列，延迟悄悄恶化且没有任何信号；有界队列满时的「挂起等待 / 直接拒绝 / 丢弃最旧」是三种明确的策略选择。

tokio 生态里 mpsc::channel(cap) 默认有界正是为此。监控队列水位（len/capacity）是发现背压瓶颈的第一手指标。', '', '进阶', '', 306 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '背压 backpressure');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'async 与线程选型', 'IO 密集选异步，CPU 密集选线程', '异步的收益在「大量并发等待」：万个连接同时挂着，线程模型要万个线程，异步只要少量 worker。典型主场：网络服务、代理、爬虫、聊天室。

线程的主场：CPU 密集（计算本身就把核占满，调度换不来吞吐）、重度依赖同步生态（大量阻塞库）、以及逻辑简单又要真正并行的批处理。数据并行直接用 rayon，不需要 async。

混合架构最常见：tokio 跑 IO 编排，CPU 重的部分丢 rayon 池或 spawn_blocking。别为了 async 而 async——一个内部 CLI 工具用同步代码反而更好维护。', '', '核心', '', 307 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'async 与线程选型');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '持锁跨 await 陷阱', '锁跨 await：隐患与解法', 'std::sync::Mutex 的守卫不是 Send 且会阻塞线程：持着它跨 await，轻则 Future 变 !Send 无法 spawn，重则整个 worker 线程被锁卡死——同线程其他任务全部遭殃。

解法按优先级：1) 重构让锁在 await 前释放；2) 用 tokio::sync::Mutex（允许跨 await 但有开销）；3) 改成 channel 消息传递，从设计上消灭锁。

审查代码时搜「guard 变量后面还有没有 .await」是最直接的排雷方式。clippy 的 await_holding_lock 系列 lint 能自动抓一部分。', '', '进阶', '', 308 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '持锁跨 await 陷阱');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '异步中的阻塞调用', '一个阻塞调用拖垮整个运行时', '在 async 任务里调用 std::thread::sleep、std::fs、reqwest::blocking 或重 CPU 循环，会把当前 worker 线程占住：该线程上排队的所有任务全部延迟，严重时服务假死。

规则：任何超过微秒级的阻塞，要么换异步版本（tokio::fs、tokio::net、tokio::time），要么 spawn_blocking 隔离。同步库没有异步替代时（如某些数据库驱动），阻塞池是标准出口。

tokio 不会自动杀死不让出的任务，但 tokio-console 和指标能看到 worker 繁忙度，压测时务必观察。', '', '进阶', '', 309 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '异步中的阻塞调用');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'yield_now 避免饥饿', '主动让出，给同线程任务机会', '单线程（current_thread）运行时上，一个不含 await 的长时间计算循环会独占线程，其他任务饿死。tokio::task::yield_now().await 把任务重新排到队尾，让出执行权。

它也能缓解 multi_thread 下「长任务霸占 worker」，但注意 yield 不保证别的任务立刻跑（取决于队列策略），更不能替代真正的并发拆分。

经验：长循环里每 N 次迭代 yield 一次；能用 interval 或超时切分的就别写死循环。tokio 的 coop（协作式调度预算）已自动给 IO、定时器类资源加让出点，纯计算循环仍需手动。', 'use std::time::Duration;

#[tokio::main(flavor = "current_thread")]
async fn main() {
    let ticker = tokio::spawn(async {
        tokio::time::sleep(Duration::from_millis(20)).await;
        println!("计时任务得以运行");
    });

    // 不让出的话，current_thread 运行时下别的任务会饿死
    for i in 0..100_000 {
        if i % 10_000 == 0 {
            tokio::task::yield_now().await;
        }
    }
    println!("计算循环结束");
    ticker.await.unwrap();
}', '进阶', '', 310 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'yield_now 避免饥饿');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '异步递归 Box 化', '递归 async fn 必须 Box::pin 打断类型', 'async fn 直接递归调用自己会编译失败（E0733）：状态机类型包含自身，大小无穷。解法是把递归调用包一层 Box::pin，让递归发生在堆指针之后。

两种写法：函数返回 Pin<Box<dyn Future<Output = T>>>，函数体内 Box::pin(async move { ... f(n-1).await ... })；或用 async_recursion 宏（内部同样 Box 化），签名保持 async fn 不变。

递归很深时每层都嵌套一层 Future 状态机：极深递归改成迭代加显式栈，或 stream 化。树遍历、分页拉取是常见的递归异步场景。', 'use std::future::Future;
use std::pin::{pin, Pin};
use std::task::{Context, Poll, Waker};

fn factorial(n: u64) -> Pin<Box<dyn Future<Output = u64>>> {
    Box::pin(async move {
        if n <= 1 {
            1
        } else {
            n * factorial(n - 1).await
        }
    })
}

fn block_on<F: Future>(fut: F) -> F::Output {
    let mut fut = pin!(fut);
    let waker = Waker::noop();
    let mut cx = Context::from_waker(waker);
    loop {
        match fut.as_mut().poll(&mut cx) {
            Poll::Ready(v) => return v,
            Poll::Pending => std::thread::yield_now(),
        }
    }
}

fn main() {
    println!("5! = {}", block_on(factorial(5)));
}', '进阶', '', 311 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '异步递归 Box 化');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'fs::read_to_string 读文件', '一次性把文本文件读进 String', 'std::fs::read_to_string(path) 是最简单的读文件方式：打开、读取全部内容、关闭一步到位，返回 io::Result<String>。路径可以是 &str、String 或 &Path。

它要求内容是合法 UTF-8，否则返回 InvalidData 错误。二进制数据请改用 fs::read，返回 Vec<u8>。

注意这个函数会把整个文件载入内存，处理 GB 级日志时应改用 BufReader 按行流式读取，避免内存暴涨。', 'use std::env;
use std::fs;

fn main() {
    let path = env::temp_dir().join("gva_demo_read.txt");
    fs::write(&path, "第一行内容，直接全部读入内存").unwrap();

    let text = fs::read_to_string(&path).unwrap();
    println!("读到 {} 字节: {}", text.len(), text);

    let bytes = fs::read(&path).unwrap();
    println!("read 返回 Vec<u8>，长度 {}", bytes.len());

    fs::remove_file(&path).unwrap();
}', '文件IO', '', 312 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'fs::read_to_string 读文件');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'fs::write 写文件', '一次性写入，自动创建或截断', 'std::fs::write(path, contents) 把字符串或字节切片整体写入文件：文件不存在则创建，存在则截断后覆盖，返回 io::Result<()>。

参数 contents 只需实现 AsRef<[u8]>，所以 &str、String、Vec<u8>、&[u8] 都能直接传，不需要额外转换。

它等价于 File::create 加 write_all。频繁追加日志不该用它（每次都会清空），应配合 OpenOptions 的 append 模式或 BufWriter。', 'use std::env;
use std::fs;

fn main() {
    let path = env::temp_dir().join("gva_demo_write.txt");

    fs::write(&path, "hello rust file").unwrap();
    println!("写入完成: {}", path.display());

    let back = fs::read_to_string(&path).unwrap();
    assert_eq!(back, "hello rust file");
    println!("读回校验成功，共 {} 字节", back.len());

    fs::remove_file(&path).unwrap();
}', '文件IO', '', 313 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'fs::write 写文件');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'File::open 打开文件', '只读打开，错误按 ErrorKind 分类', 'File::open(path) 以只读方式打开文件，返回 io::Result<File>；对应的 File::create 以只写方式创建或截断文件。File 同时实现 Read、Write、Seek 三个 trait。

打开失败时不要只会 unwrap：通过 err.kind() 匹配 ErrorKind::NotFound、PermissionDenied 等变体，可以给出友好提示或走降级逻辑。

File 的读写都是无缓冲的，直接对应系统调用。做批量读写时应套一层 BufReader 或 BufWriter，显著减少 syscall 次数。', 'use std::env;
use std::fs::File;
use std::io::Read;

fn main() {
    let path = env::temp_dir().join("gva_demo_open.txt");
    std::fs::write(&path, "file open demo").unwrap();

    let mut file = File::open(&path).unwrap();
    let mut buf = String::new();
    file.read_to_string(&mut buf).unwrap();
    println!("内容: {}", buf);

    let missing = path.with_extension("not_exist");
    let err = File::open(&missing).unwrap_err();
    println!("错误种类: {}", err.kind());

    std::fs::remove_file(&path).unwrap();
}', '文件IO', '', 314 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'File::open 打开文件');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'OpenOptions 灵活打开', '链式配置读写创建追加截断', 'OpenOptions 用建造者模式精细控制打开方式：read/write/create/append/truncate/create_new 等开关，最后调 open(path) 得到 io::Result<File>。

append(true) 与 write(true) 的区别：append 每次写入都定位到文件末尾，多进程同时写也不互相覆盖；write 从当前位置写，可能覆盖已有内容。

create_new(true) 要求文件必须不存在，存在即报错，适合抢占式创建（如锁文件），比先 exists 再 create 的竞态写法安全。', 'use std::env;
use std::fs::OpenOptions;
use std::io::Write;

fn main() {
    let path = env::temp_dir().join("gva_demo_append.log");
    let _ = std::fs::remove_file(&path);

    for i in 1..=3 {
        let mut f = OpenOptions::new()
            .create(true)
            .append(true)
            .open(&path)
            .unwrap();
        writeln!(f, "第 {} 条日志", i).unwrap();
    }

    let content = std::fs::read_to_string(&path).unwrap();
    println!("追加模式保留了全部内容:");
    println!("{}", content.trim_end());

    std::fs::remove_file(&path).unwrap();
}', '文件IO', '', 315 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'OpenOptions 灵活打开');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'BufReader 缓冲读取', '8KB 缓冲大幅减少系统调用', 'BufReader<R> 包装任何 Read 实现，内部维护一块默认 8KB 的缓冲区。read 时先填满缓冲区，后续小读取直接从内存返回，把成千上万次系统调用压缩成少量几次。

它额外实现 BufRead trait，提供 lines()、read_line()、read_until() 等按行/按分隔符读取的方法，是处理日志、CSV、协议文本的标准工具。

用法就是 BufReader::new(file)。注意不要把 BufReader 拆开再重组（比如传引用给别的函数后再读），缓冲区内未消费的数据会丢。', 'use std::fmt::Write as _;
use std::io::{BufRead, BufReader, Cursor};

fn main() {
    let mut text = String::new();
    for i in 1..=5 {
        writeln!(text, "第 {} 行数据", i).unwrap();
    }

    let reader = BufReader::new(Cursor::new(text));
    let mut count = 0;
    for line in reader.lines() {
        let line = line.unwrap();
        count += 1;
        println!("读到: {}", line);
    }
    println!("共 {} 行", count);
}', '文件IO', '', 316 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'BufReader 缓冲读取');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'BufWriter 缓冲写入', '攒批写盘，显式 flush 更可靠', 'BufWriter<W> 是写方向的缓冲：write 先写入内存缓冲区，攒满 8KB 才真正落盘，把大量小写入合并成少数系统调用，写密集场景提速明显。

drop 时会自动 flush，但错误会被静默吞掉。重要数据应在结束前显式调用 flush() 并处理 Result，确保数据真正写出、错误可见。

stdout 在终端下是行缓冲的（遇换行自动 flush），重定向到文件时变为块缓冲。相关类型 LineWriter 提供强制行缓冲能力。', 'use std::env;
use std::fs::File;
use std::io::{BufWriter, Write};

fn main() {
    let path = env::temp_dir().join("gva_demo_bufwriter.txt");

    {
        let file = File::create(&path).unwrap();
        let mut writer = BufWriter::new(file);
        for i in 1..=1000 {
            writeln!(writer, "记录 {}", i).unwrap();
        }
        writer.flush().unwrap();
        println!("已显式 flush");
    }

    let meta = std::fs::metadata(&path).unwrap();
    println!("文件大小 {} 字节", meta.len());
    std::fs::remove_file(&path).unwrap();
}', '文件IO', '', 317 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'BufWriter 缓冲写入');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '按行读取 lines 与 read_line', '两种逐行处理方式的取舍', 'BufRead::lines() 返回迭代器，每项是 io::Result<String>，自动去掉行尾的换行符（以及 CRLF 的 回车符），最适合 for line in reader.lines() 逐行处理。

read_line(&mut String) 则把一行追加到已有 String（保留换行符），返回读到的字节数，0 表示 EOF。复用同一个 String 可以省去每行一次的分配。

还需要按任意字节分隔（如 0 字节、逗号）时用 read_until(b''|'', &mut Vec<u8>)。超大文件务必逐行处理而不是 read_to_string 全量读入。', 'use std::io::{BufRead, BufReader, Cursor};

fn main() {
    let mut text = String::new();
    for word in ["苹果", "香蕉", "橙子"] {
        text.push_str(word);
        text.push(char::from(10));
    }

    let mut reader = BufReader::new(Cursor::new(text));

    let mut first = String::new();
    let n = reader.read_line(&mut first).unwrap();
    println!("read_line 读了 {} 字节: {}", n, first.trim_end());

    for line in reader.lines() {
        println!("lines 读到: {}", line.unwrap());
    }
}', '文件IO', '', 318 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '按行读取 lines 与 read_line');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Seek 随机访问', 'Start/Current/End 三种定位', 'Seek trait 提供流内定位：seek(SeekFrom::Start(n)) 跳到绝对位置，SeekFrom::Current(n) 相对当前位置（可为负），SeekFrom::End(n) 相对末尾。返回值是新位置（u64）。

stream_position() 返回当前位置，等价于 seek(SeekFrom::Current(0)) 但不移动。File 和 Cursor 都实现了 Seek。

典型用途：读文件头后跳回开头重读、解析二进制格式的偏移表、跳过固定长度的记录。注意 seek 超过文件末尾不报错，写时才真正扩展文件。', 'use std::io::{Cursor, Read, Seek, SeekFrom};

fn main() {
    let mut cur = Cursor::new(b"0123456789".to_vec());

    cur.seek(SeekFrom::Start(3)).unwrap();
    let mut buf = [0u8; 2];
    cur.read_exact(&mut buf).unwrap();
    println!("从 3 读 2 字节: {}", String::from_utf8_lossy(&buf));

    cur.seek(SeekFrom::Current(2)).unwrap();
    println!("当前位置: {}", cur.stream_position().unwrap());

    cur.seek(SeekFrom::End(-2)).unwrap();
    let mut tail = String::new();
    cur.read_to_string(&mut tail).unwrap();
    println!("末尾 2 字节: {}", tail);
}', '文件IO', '', 319 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Seek 随机访问');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '分块流式读取', 'read 循环处理任意大的数据', 'Read::read(&mut [u8]) 是最底层的读取方法：往缓冲区里填数据，返回 Ok(n) 表示实际读到 n 字节，Ok(0) 表示 EOF。n 可能小于缓冲区长度，不能假设一次填满。

流式处理的模式是：分配固定大小缓冲区，循环 read，处理 buf[..n]，直到 n 为 0。内存占用恒定为缓冲区大小，可以处理任意大的文件或网络流。

想要更省事：read_to_end 读进 Vec、read_to_string 读进 String、take(n) 限制总量。但超大输入请坚持用固定缓冲循环或 BufReader。', 'use std::io::{Cursor, Read};

fn main() {
    let data: Vec<u8> = (0..100u8).cycle().take(10_000).collect();
    let mut reader = Cursor::new(data);

    let mut buf = [0u8; 1024];
    let mut total = 0usize;
    let mut chunks = 0usize;
    loop {
        let n = reader.read(&mut buf).unwrap();
        if n == 0 {
            break;
        }
        total += n;
        chunks += 1;
    }
    println!("分 {} 块读完 {} 字节", chunks, total);
}', '文件IO', '', 320 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '分块流式读取');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'read_exact 精确读取', '读不满就报 UnexpectedEof', 'read_exact(&mut buf) 保证把缓冲区完全填满才返回 Ok(())，内部自动循环调用 read。数据不足时返回 ErrorKind::UnexpectedEof 错误，是解析二进制格式的首选。

对比 read：read 返回读到的字节数、可能短读，需要调用方自己循环；read_exact 把这个循环收进标准库，语义更安全。

解析协议头的典型流程：read_exact 读定长头部，按头部里的长度字段再 read_exact 读变长主体。配合 take(n) 还能防止恶意长度字段撑爆内存。', 'use std::io::{Cursor, Read};

fn main() {
    let mut reader = Cursor::new(b"HEADER012345".to_vec());

    let mut header = [0u8; 6];
    reader.read_exact(&mut header).unwrap();
    println!("头部: {}", String::from_utf8_lossy(&header));

    let mut rest = Vec::new();
    reader.read_to_end(&mut rest).unwrap();
    println!("剩余 {} 字节", rest.len());

    let mut short = Cursor::new(vec![1u8, 2]);
    let mut need = [0u8; 8];
    let err = short.read_exact(&mut need).unwrap_err();
    println!("数据不足时报错: {}", err.kind());
}', '文件IO', '', 321 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'read_exact 精确读取');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '路径拼接与拆解', 'join 拼接，file_name 等拆解', '拼接用 join（返回新 PathBuf）或 push（原地修改）。重要陷阱：join 的参数若是绝对路径，会直接替换掉整个前缀，Path::new("/a").join("/b") 结果是 "/b"。

拆解方法对应路径的各个部分：file_name() 取最后一段、file_stem() 去后缀、extension() 取扩展名、parent() 取父目录、ancestors() 逐级向上。

改造路径：with_extension("json") 换后缀，with_file_name 换文件名。它们返回 Option<&OsStr> 或 PathBuf，根目录没有 file_name。', 'use std::path::Path;

fn main() {
    let p = Path::new("/var/log/app/server.log");

    println!("file_name: {:?}", p.file_name());
    println!("file_stem: {:?}", p.file_stem());
    println!("extension: {:?}", p.extension());
    println!("parent: {:?}", p.parent());

    let joined = Path::new("/tmp").join("a").join("b.txt");
    println!("拼接: {}", joined.display());

    println!("换后缀: {}", p.with_extension("txt").display());
}', '文件IO', '', 322 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '路径拼接与拆解');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'canonicalize 规范化路径', '解析符号链接得到绝对路径', 'fs::canonicalize(path) 返回绝对路径并解析掉所有 .、.. 与符号链接，等价于 C 的 realpath。典型用途：比较两个路径是否指向同一文件、把用户输入的路径收拢到安全目录内做校验。

关键限制：路径必须真实存在，否则返回 NotFound 错误。想规范化一个还没创建的路径行不通，需要手动处理或用 1.79 稳定的 std::path::absolute（不解析符号链接、不要求存在）。

安全场景（防目录穿越攻击）中，先 canonicalize 再检查是否以预期根目录开头，是标准做法。', '', '文件IO', '', 323 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'canonicalize 规范化路径');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'read_dir 遍历目录', '迭代器逐项返回 DirEntry', 'fs::read_dir(path) 返回 io::Result<ReadDir>，ReadDir 是迭代器，每项为 io::Result<DirEntry>——读取过程中单个条目也可能出错，所以是双层 Result。

DirEntry 提供 file_name()（OsString）、path()（完整 PathBuf）、file_type()（是否目录/文件/符号链接）。file_type 在多数平台不需要额外系统调用，比 metadata 便宜。

注意不递归、顺序不保证（非字典序），需要排序就收集到 Vec 后 sort。递归遍历要自己写或借助 walkdir crate。', 'use std::env;
use std::fs;

fn main() {
    let dir = env::temp_dir().join("gva_demo_readdir");
    fs::create_dir_all(&dir).unwrap();
    fs::write(dir.join("a.txt"), "a").unwrap();
    fs::write(dir.join("b.txt"), "bb").unwrap();
    fs::create_dir(dir.join("sub")).unwrap();

    for entry in fs::read_dir(&dir).unwrap() {
        let entry = entry.unwrap();
        let kind = if entry.file_type().unwrap().is_dir() {
            "目录"
        } else {
            "文件"
        };
        println!("{}: {}", kind, entry.file_name().to_string_lossy());
    }

    fs::remove_dir_all(&dir).unwrap();
}', '文件IO', '', 324 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'read_dir 遍历目录');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '手写递归遍历目录', 'WalkDir 的核心思想自己动手', '递归遍历就是 read_dir 加自调用：对每个条目判断 is_dir，是目录就递归进入。二十行代码即可实现，这正是 walkdir crate 的核心逻辑。

生产级遍历要考虑更多：符号链接成环导致死循环（默认不跟随链接）、权限错误不应中断全程、需要控制最大深度、按内容过滤。walkdir 的 WalkDir::new(root).max_depth(n).follow_links(false) 都处理好了。

超大目录树可以把任务丢给 rayon 并行处理。注意遍历时目录可能被其他进程修改，结果只是快照，不要假设稳定性。', 'use std::env;
use std::fs;
use std::path::Path;

fn walk(dir: &Path, depth: usize) {
    for entry in fs::read_dir(dir).unwrap() {
        let entry = entry.unwrap();
        let path = entry.path();
        let indent = "  ".repeat(depth);
        if path.is_dir() {
            println!("{}[目录] {}", indent, entry.file_name().to_string_lossy());
            walk(&path, depth + 1);
        } else {
            println!("{}[文件] {}", indent, entry.file_name().to_string_lossy());
        }
    }
}

fn main() {
    let root = env::temp_dir().join("gva_demo_walk");
    fs::create_dir_all(root.join("x/y")).unwrap();
    fs::write(root.join("top.txt"), "t").unwrap();
    fs::write(root.join("x/inner.txt"), "i").unwrap();

    walk(&root, 0);

    fs::remove_dir_all(&root).unwrap();
}', '文件IO', '', 325 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '手写递归遍历目录');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'env::args 命令行参数', '第一个元素永远是程序名', 'std::env::args() 返回 Args 迭代器，逐项给出 String 类型的命令行参数。注意第 0 项是程序自身的路径名（不保证是完整路径），真正的用户参数从第 1 项开始。

常见用法：args().nth(1) 取第一个参数，args().skip(1).collect() 跳过程序名收集全部。迭代器只能消费一次，需要多次使用就先 collect 成 Vec。

重要陷阱：args() 遇到非法 UTF-8 参数会直接 panic。参数可能来自不可控来源时（如文件名），应改用 args_os() 得到 OsString。', 'use std::env;

fn main() {
    let args: Vec<String> = env::args().collect();
    println!("参数个数(含程序名): {}", args.len());
    for (i, arg) in args.iter().enumerate() {
        println!("argv[{}] = {}", i, arg);
    }

    match env::args().nth(1) {
        Some(first) => println!("第一个参数: {}", first),
        None => println!("没有参数，试试 cargo run -- hello world"),
    }
}', '标准库', '', 326 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'env::args 命令行参数');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'args_os 与 OsString', '非 UTF-8 参数的安全处理', 'Unix 的文件名和参数本质是任意字节序列，不保证 UTF-8。env::args_os() 返回 ArgsOs 迭代器，每项是 OsString——平台原生的字符串类型，能无损保存任何参数。

OsString 转 String 的三个途径：into_string() 返回 Result（保留原始数据）、to_string_lossy() 有损替换非法序列、as_os_str() 只借用。传给 Path::new 或 PathBuf::from 则完全无损。

经验：文件路径一律走 OsString/PathBuf 链路；确认参数是标志、数字这类必然 ASCII 的内容时才用 args()。', '', '标准库', '', 327 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'args_os 与 OsString');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'env::var 环境变量', 'Result 区分未设置与非 UTF-8', 'env::var(key) 返回 Result<String, VarError>，错误分两种：NotPresent（变量不存在）和 NotUnicode（值不是合法 UTF-8）。匹配这两种情况能给出精确诊断。

只关心存在性用 var_os(key)，返回 Option<OsString>。set_var/remove_var 修改整个进程的环境，多线程下有竞争风险（Rust 2024 已标记为 unsafe）。

配置读取常见模式：env::var("PORT").ok().and_then(|s| s.parse().ok()).unwrap_or(8080)，失败自动回退默认值。', 'use std::env;

fn main() {
    match env::var("HOME") {
        Ok(v) => println!("HOME = {}", v),
        Err(env::VarError::NotPresent) => println!("HOME 未设置"),
        Err(env::VarError::NotUnicode(_)) => println!("HOME 不是合法 UTF-8"),
    }

    let missing = env::var("GVA_DEMO_DEFINITELY_NOT_EXIST");
    println!("不存在变量的结果: {:?}", missing);

    println!("PATH 存在: {}", env::var_os("PATH").is_some());
}', '标准库', '', 328 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'env::var 环境变量');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'current_dir 当前目录', '进程级状态，相对路径的基准', 'env::current_dir() 返回 io::Result<PathBuf>，是进程当前的绝对工作目录，所有相对路径都基于它解析。它可能在程序运行中被外部改变（其他线程、某些库），不要缓存后长期使用。

set_current_dir(path) 改变整个进程的工作目录。多线程程序里这是危险操作——其他线程正在用的相对路径会突然改变指向，库代码绝不应该调用它。

稳健做法：启动时用 current_dir 解析出需要的绝对路径存起来，之后全部使用绝对路径，不依赖进程状态。', '', '标准库', '', 329 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'current_dir 当前目录');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'env::consts 平台常量', '编译期确定的操作系统与架构', 'std::env::consts 提供编译期确定的常量：OS（如 "linux"、"macos"）、ARCH（如 "x86_64"、"aarch64"）、FAMILY（"unix"/"windows"），以及 EXE_SUFFIX、DLL_PREFIX 等命名规则。

它们是 const，值由编译目标决定，交叉编译时反映的是目标平台而非运行平台。日志里打印 OS/ARCH 是排查线上问题的第一步。

与 cfg!(target_os = "linux") 的区别：consts 是普通字符串值，运行时可比较；cfg! 是编译期布尔，配合 #[cfg] 可以整块裁掉不适用的代码。', 'fn main() {
    println!("操作系统: {}", std::env::consts::OS);
    println!("CPU 架构: {}", std::env::consts::ARCH);
    println!("平台族: {}", std::env::consts::FAMILY);
    println!("动态库前缀: {:?}", std::env::consts::DLL_PREFIX);
    println!("动态库后缀: {:?}", std::env::consts::DLL_SUFFIX);
    println!("可执行后缀: {:?}", std::env::consts::EXE_SUFFIX);
}', '标准库', '', 330 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'env::consts 平台常量');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '手工解析命令行参数', '不用 clap 也能写小型 CLI', '小工具没必要引入 clap：skip(1) 拿到参数列表，用 while 循环加 match 处理即可。要同时支持短选项 -o 和长选项 --output，匹配模式写 "-o" | "--output"。

两种取值风格：空格分隔（--output file.txt，匹配后 i += 1 取下一个）和等号分隔（--output=file.txt，用 split_once(''='') 拆）。健壮的解析器还要处理未知参数报错、-- 之后全是位置参数。

解析结果收敛进一个 Config 结构体，业务代码只面对它。参数一多（子命令、嵌套、自动生成 help）就该换 clap，手写成本会指数上升。', 'use std::env;

struct Config {
    verbose: bool,
    output: String,
}

fn parse_args(args: &[String]) -> Result<Config, String> {
    let mut cfg = Config {
        verbose: false,
        output: String::from("out.txt"),
    };
    let mut i = 0;
    while i < args.len() {
        match args[i].as_str() {
            "-v" | "--verbose" => cfg.verbose = true,
            "-o" | "--output" => {
                i += 1;
                if i >= args.len() {
                    return Err(String::from("--output 缺少值"));
                }
                cfg.output = args[i].clone();
            }
            other => return Err(format!("未知参数: {}", other)),
        }
        i += 1;
    }
    Ok(cfg)
}

fn main() {
    let args: Vec<String> = env::args().skip(1).collect();
    let demo: Vec<String> = if args.is_empty() {
        vec![String::from("-v"), String::from("-o"), String::from("demo.txt")]
    } else {
        args
    };

    match parse_args(&demo) {
        Ok(c) => println!("verbose={} output={}", c.verbose, c.output),
        Err(e) => println!("解析失败: {}", e),
    }
}', '标准库', '', 331 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '手工解析命令行参数');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Read trait 与扩展方法', '一个 read 方法派生全家桶', 'Read 只有一个必需方法 read(&mut [u8]) -> io::Result<usize>，其余全是基于它的默认扩展：read_to_end、read_to_string、read_exact、take、chain、bytes 等。

实现者遍布标准库：File、Cursor、TcpStream、stdin、&[u8] 等。泛型函数接受 impl Read 或 R: Read，就能同时吃文件、网络、内存数据。

自定义类型实现 Read 只需写好 read：从缓冲区拷数据、返回实际读到多少、EOF 返回 0。返回 Ok(0) 的语义要想清楚，它会被调用方当成流结束。', 'use std::io::{Cursor, Read};

fn main() {
    let mut cur = Cursor::new(b"hello read trait".to_vec());
    let mut s = String::new();
    cur.read_to_string(&mut s).unwrap();
    println!("read_to_string: {}", s);

    let mut limited = Cursor::new(b"1234567890".to_vec()).take(4);
    let mut buf = String::new();
    limited.read_to_string(&mut buf).unwrap();
    println!("take(4) 限制: {}", buf);

    let bytes: Vec<u8> = Cursor::new(vec![65u8, 66, 67])
        .bytes()
        .map(|b| b.unwrap())
        .collect();
    println!("bytes 迭代: {:?}", bytes);
}', '标准库', '', 332 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Read trait 与扩展方法');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Write trait 写接口', 'write_all 与 flush 的正确姿势', 'Write 的必需方法是 write(&[u8]) -> io::Result<usize> 和 flush()。write 可能只写一部分（返回实际字节数），多数场景应用 write_all——循环写直到全部完成或出错。

write!/writeln! 宏能向任何 Write 写入格式化文本，条件是 use std::io::Write 在作用域内。同一套格式化代码既能写文件、网络，也能写 Vec<u8>。

Vec<u8> 实现了 Write（写入即追加），是内存拼协议包的利器。flush 语义依赖实现：File 是空操作，BufWriter 才真正刷缓冲。', 'use std::io::Write;

fn main() {
    let mut buf: Vec<u8> = Vec::new();
    buf.write_all(b"write_all ").unwrap();
    write!(buf, "格式化数字 {}", 42).unwrap();
    writeln!(buf, " 并换行").unwrap();

    let text = String::from_utf8(buf).unwrap();
    println!("缓冲区内容: {}", text.trim_end());

    let mut counted = Vec::new();
    let n = counted.write(b"abc").unwrap();
    println!("write 返回字节数: {}", n);
}', '标准库', '', 333 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Write trait 写接口');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'BufRead trait', 'fill_buf 与 consume 的零拷贝视角', 'BufRead 在 Read 之上提供缓冲视角：fill_buf() 返回内部缓冲区中未消费数据的切片（不拷贝），consume(n) 标记消费掉 n 字节。这两个方法配合可以在不分配内存的情况下扫描数据。

面向使用者的扩展方法：lines() 按行、read_line 读一行进 String、read_until(b''|'', &mut vec) 读到指定字节、split(b'','') 按字节切分成迭代器。

按分隔符处理协议（如以空行结尾的消息头）时，read_until 比 lines 更通用。想完全避免每行分配，就用 fill_buf/consume 手动扫描，性能上限最高。', '', '文件IO', '', 334 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'BufRead trait');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'stdin 交互输入', '锁句柄读取，EOF 返回 0', 'io::stdin() 返回全局 Stdin 句柄，内部带互斥锁，每次 read_line 都要抢锁。循环读多行时先 stdin.lock() 拿到 StdinLock，既提速又保证读到的是连续输入。

read_line(&mut buf) 阻塞等待一行，返回 Ok(0) 表示 EOF（管道输入结束或用户按 Ctrl+D/Ctrl+Z）。读整个输入用 stdin.read_to_string，适合处理管道数据。

交互程序打印提示符后要 flush stdout，否则提示可能还留在缓冲区里用户看不到。逐行命令行循环 = lock + read_line + 处理 + 清 buf。', 'use std::io::{self, BufRead, Write};

fn main() {
    print!("请输入一行(直接回车结束): ");
    io::stdout().flush().unwrap();

    let stdin = io::stdin();
    let mut line = String::new();
    let n = stdin.lock().read_line(&mut line).unwrap();
    if n == 0 {
        println!("(EOF，Playground 无交互输入)");
    } else {
        println!("你输入了: {}", line.trim_end());
    }
}', '标准库', '', 335 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'stdin 交互输入');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'stdout 缓冲与 flush', 'print 无换行时记得手动刷新', 'print!/println! 写向全局 stdout。终端下 stdout 是行缓冲：遇到换行自动 flush；print! 不带换行，输出可能滞留缓冲区，交互提示场景必须手动 io::stdout().flush()。

输出被重定向到文件或管道时，stdout 变成块缓冲（约 8KB），实时性更差。日志、进度条等需要立即可见的信息应走 stderr（eprintln!），stderr 无缓冲、永远即时。

高频输出（如打印十万行）用 writeln!(io::stdout().lock(), ...) 或 BufWriter 包住 stdout，避免每行一次的锁与系统调用。', '', '标准库', '', 336 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'stdout 缓冲与 flush');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'io::copy 流拷贝', '一行代码搬运两个流', 'std::io::copy(&mut reader, &mut writer) 把 reader 的数据全部搬进 writer，返回 io::Result<u64>（拷贝的总字节数）。内部用合理的缓冲区循环，比自己写循环更可靠。

典型场景：文件复制（File 到 File）、HTTP 响应落盘（网络流到 File）、解压流透传。配合 take(n) 可以限制最大拷贝量，防止磁盘被写爆。

copy 不追求极限性能（无 sendfile/splice 零拷贝），普通业务足够。极限拷贝场景用 fs::copy（文件专用，走系统优化路径）或专门的异步方案。', 'use std::io::{self, Cursor, Read};

fn main() {
    let src = b"stream copy demo data";
    let mut reader = Cursor::new(src.to_vec());
    let mut writer: Vec<u8> = Vec::new();

    let n = io::copy(&mut reader, &mut writer).unwrap();
    println!("拷贝 {} 字节", n);
    assert_eq!(writer, src);

    let mut limited = Cursor::new(b"abcdef".to_vec()).take(3);
    let mut out = Vec::new();
    io::copy(&mut limited, &mut out).unwrap();
    println!("限制拷贝: {}", String::from_utf8_lossy(&out));
}', '标准库', '', 337 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'io::copy 流拷贝');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Cursor 内存流', '让 Vec 拥有文件一样的能力', 'Cursor<T> 给内存数据（Vec<u8>、&[u8]、String 等 AsRef<[u8]> 类型）加上位置指针，使其同时实现 Read、Write、Seek——行为像文件，但一切都在内存里。

它是单元测试的神器：解析函数接受 impl Read，测试时用 Cursor::new(测试数据) 喂进去，完全不需要创建临时文件。协议解析、反序列化测试都靠它。

写方向同样可用：Cursor::new(Vec::new()) 一边 write 一边用 position() 观察进度，set_position 可覆盖已写区域。get_ref() 取出内部数据。', 'use std::io::{Cursor, Read, Seek, SeekFrom, Write};

fn main() {
    let mut cur = Cursor::new(Vec::new());
    cur.write_all(b"memory stream").unwrap();
    println!("写完位置: {}", cur.position());

    cur.set_position(0);
    let mut s = String::new();
    cur.read_to_string(&mut s).unwrap();
    println!("读回: {}", s);

    cur.seek(SeekFrom::Start(7)).unwrap();
    let mut tail = String::new();
    cur.read_to_string(&mut tail).unwrap();
    println!("从 7 开始: {}", tail);
}', '标准库', '', 338 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Cursor 内存流');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'SystemTime 系统时间', '日历时间，会被对时影响', 'SystemTime::now() 读取系统时钟，表示现实世界的时间点（类似 time.time()）。两个 SystemTime 可比较，duration_since 求差得到 Duration。

关键特性：系统时钟会被 NTP 校时、管理员调整，可能向前或向后跳变。所以测量代码耗时绝不能用 SystemTime——跳变会得到负数差（duration_since 返回 Err）或虚假值。

它的用途是「需要日历语义」的场景：生成时间戳、设置文件过期时间、与外部系统交换时间。duration_since(UNIX_EPOCH) 得到 Unix 时间戳。', 'use std::time::{Duration, SystemTime};

fn main() {
    let now = SystemTime::now();
    let later = now + Duration::from_secs(3600);

    println!("now <= later: {}", now <= later);
    let diff = later.duration_since(now).unwrap();
    println!("差值: {} 秒", diff.as_secs());

    match now.duration_since(SystemTime::UNIX_EPOCH) {
        Ok(d) => println!("距 Unix 纪元约 {} 秒", d.as_secs()),
        Err(_) => println!("系统时钟早于 1970 年"),
    }
}', '标准库', '', 339 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'SystemTime 系统时间');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Instant 精确计时', '单调时钟，测耗时的唯一选择', 'Instant::now() 返回单调时钟的当前读数——只增不减，不受 NTP 校时影响。这是测量耗时、实现超时、限流的唯一正确工具。

用法极简：let start = Instant::now(); 干活; let cost = start.elapsed() 得到 Duration。Instant 之间可以相减（duration_since、checked_duration_since），也支持与 Duration 加减。

Instant 是平台不透明值：不能转成日历时间、不能序列化后跨进程比较、两次程序运行之间没有意义。要展示用 Duration（{:?} 自动选合适单位）。', 'use std::time::{Duration, Instant};

fn main() {
    let start = Instant::now();

    let mut sum: u64 = 0;
    for i in 0..1_000_000u64 {
        sum = sum.wrapping_add(i);
    }

    let cost = start.elapsed();
    println!("sum = {}", sum);
    println!("耗时: {:?} ({} 微秒)", cost, cost.as_micros());

    let deadline = start + Duration::from_millis(10);
    println!("是否已过截止点: {}", Instant::now() >= deadline);
}', '标准库', '', 340 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Instant 精确计时');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Duration 时长运算', '秒纳秒双字段，运算全家桶', 'Duration 表示一段时间长度，内部是 u64 秒加 u32 纳秒。构造用 from_secs、from_millis、from_nanos、from_secs_f64 等；读取用 as_secs、as_millis、subsec_nanos。

支持完整算术：加减、乘除整数、div_duration_f64 求比例。普通减法下溢会 panic，checked_sub/saturating_sub 更安全。

常用常量 Duration::ZERO、MAX。它是 Copy 类型随便传；显示用 {:?}（如 1.5s、320ms），标准库自动挑选单位。', 'use std::time::Duration;

fn main() {
    let a = Duration::from_millis(1500);
    let b = Duration::from_secs(2);

    println!("a = {:?}, b = {:?}", a, b);
    println!("a + b = {:?}", a + b);
    println!("b - a = {:?}", b - a);
    println!("b * 3 = {:?}", b * 3);
    println!("a 的秒部分: {}, 不足一秒的纳秒: {}", a.as_secs(), a.subsec_nanos());
    println!("a 总毫秒: {}", a.as_millis());
    println!("下溢保护: {:?}", a.checked_sub(b));
}', '标准库', '', 341 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Duration 时长运算');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'UNIX_EPOCH 时间戳', 'duration_since 换 Unix 秒数', 'SystemTime::UNIX_EPOCH 是 1970-01-01 00:00:00 UTC。now().duration_since(UNIX_EPOCH) 得到其后的 Duration，as_secs/as_millis 即秒级与毫秒级时间戳。

反向构造：UNIX_EPOCH + Duration::from_secs(ts)。duration_since 返回 Result——系统时钟早于 1970 会得 Err，直接 unwrap 有线上风险。

毫秒时间戳（13 位）与秒级（10 位）混用是常见 bug 源，对接外部系统先确认单位。', 'use std::time::{Duration, SystemTime, UNIX_EPOCH};

fn main() {
    let now = SystemTime::now();
    let since = now.duration_since(UNIX_EPOCH).unwrap();

    println!("秒级时间戳: {}", since.as_secs());
    println!("毫秒时间戳: {}", since.as_millis());

    let ts = 1_000_000u64;
    let past = UNIX_EPOCH + Duration::from_secs(ts);
    println!("时间戳 {} 距纪元 {} 秒", ts, past.duration_since(UNIX_EPOCH).unwrap().as_secs());
}', '标准库', '', 342 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'UNIX_EPOCH 时间戳');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '格式化占位符语法', '{} 家族的类型与进制选择', 'format! 家族的占位符由冒号后的类型后缀决定：{} 是 Display（面向用户），{:?} 是 Debug（面向开发者），{:x}/{:X} 十六进制，{:b} 二进制，{:o} 八进制，{:e} 科学计数，{:p} 指针地址。

位置参数 {0} {1} 允许重复使用同一个实参，且 2021 起支持直接捕获作用域变量：println!("{x}") 自动引用局部变量 x，告别冗余实参列表。

# 标志给进制加前缀（{:#x} 输出 0x2a，{:#b} 输出 0b101010），+ 强制显示正号，_ 不支持千分位（需手写或 num-format crate）。', 'fn main() {
    let n = 42;
    println!("十进制: {}", n);
    println!("二进制: {:b}", n);
    println!("八进制: {:o}", n);
    println!("十六进制: {:x} / {:X}", n, n);
    println!("带前缀: {:#x} / {:#b}", n, n);
    println!("科学计数: {:e}", 12345.6789);
    println!("正号: {:+}", n);
    println!("指针: {:p}", &n);

    let (a, b) = (1, 2);
    println!("位置参数复用: {0} 和 {1}，再看 {0}", a, b);
}', '标准库', '', 343 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '格式化占位符语法');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '填充对齐与宽度', '尖括号定方向，任意字符填充', '对齐三兄弟：{:>8} 右对齐、{:<8} 左对齐、{:^8} 居中，数字 8 是最小宽度（内容超宽不截断）。默认数字右对齐、字符串左对齐，显式指定更可控。

填充字符放在对齐符前：{:0>8} 用 0 左填充（常见的前导零编号）、{:*<6} 用星号右填充、{:～^9} 用波浪号居中填充。任何字符都能当填充物。

{:08} 是数字补零的简写。打印表格时对每列固定宽度并对齐，无需任何第三方库；宽度也可来自参数（{:>width$}），实现动态列宽。', 'fn main() {
    println!("{:>10}", "右对齐");
    println!("{:<10}", "左对齐");
    println!("{:^10}", "居中");

    println!("{:0>8}", 42);
    println!("{:*<8}", "pad");
    println!("{:*^9}", 7);
    println!("{:08}", 42);

    for i in 1..=3 {
        println!("|{:>4}|{:^4}|{:<4}|", i * 111, i, i * 11);
    }
}', '标准库', '', 344 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '填充对齐与宽度');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '浮点精度控制', '点号后数字管小数位', '{:.2} 表示保留两位小数（四舍五入），{:.0} 取整显示，{:.6} 高精度。精度与宽度可组合：{:8.2} 总宽 8 含两位小数，{:08.3} 补零到宽 8。

精度对字符串同样有效：{:.3} 把字符串截断到前 3 个字符（按 char 计数，不会切开 UTF-8），做超长省略显示很方便。

注意浮点格式化用的是精确的十进制转换算法（Ryū/Grisu 系），{:.2} 显示 2.675 得到 2.67 这类结果是二进制浮点的固有表示误差，不是格式化 bug。', 'fn main() {
    let pi = std::f64::consts::PI;
    println!("默认: {}", pi);
    println!("两位: {:.2}", pi);
    println!("六位: {:.6}", pi);
    println!("取整: {:.0}", pi);

    println!("宽 8 精 2: {:8.2}", pi);
    println!("补零: {:08.3}", pi);

    let s = "abcdefg";
    println!("字符串截断: {:.3}", s);
    println!("百分比: {:.1}%", 0.856 * 100.0);
}', '标准库', '', 345 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '浮点精度控制');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '命名参数与动态宽度', 'width$ 让格式随运行时变化', '命名参数 println!("{name} 今年 {age} 岁", name = n, age = a) 让长格式串可读性大增；配合变量捕获甚至不用显式传参。

宽度、精度都可以是运行时值：{:>width$} 从名为 width 的实参取宽度，{:.*} 从位置实参取精度（精度实参在前、值在后），{:.*} 的命名版是 {:.prec$}。做报表列宽自适应、用户可选小数位时必用。

命名实参可以混在格式串任意位置：{value:>width$.prec$} 同时指定命名值、命名宽度、命名精度，一条语句搞定全部动态格式。', 'fn main() {
    let name = "Rust";
    let year = 2015;
    println!("{name} 诞生于 {year} 年");

    println!("{lang} edition {ver}", lang = "Rust", ver = 2021);

    let w = 10;
    println!("{:>width$}", 42, width = w);
    println!("{:*^width$}", "中", width = 9);

    let p = 3;
    println!("动态精度: {:.*}", p, std::f64::consts::PI);
    println!("{value:>width$.prec$}", value = 3.14159265, width = 10, prec = 3);
}', '标准库', '', 346 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '命名参数与动态宽度');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '漂亮打印 {:#?}', '井号让 Debug 多行展开', '任何 derive(Debug) 的类型都能用 {:#?} 打印：井号标志让输出多行缩进展开，嵌套结构逐层呈现，调试复杂结构体、解析树、配置对象时比单行 {:?} 直观十倍。

配套技巧：调试宏 dbg!(expr) 会打印文件、行号、表达式源码和值到 stderr 并返回原值，可以包在表达式中间，比临时插 println! 更快。

生产日志不建议依赖 Debug 格式（不稳定、可能泄露字段），面向用户的输出实现 Display，面向机器的用 serde 序列化成 JSON。', '#[derive(Debug)]
struct Point {
    x: i32,
    y: i32,
}

#[derive(Debug)]
struct Line {
    from: Point,
    to: Point,
    label: String,
}

fn main() {
    let line = Line {
        from: Point { x: 0, y: 0 },
        to: Point { x: 3, y: 4 },
        label: String::from("对角线"),
    };

    println!("单行: {:?}", line);
    println!("多行展开:");
    println!("{:#?}", line);

    let doubled = dbg!(21) * 2;
    println!("doubled = {}", doubled);
}', '标准库', '', 347 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '漂亮打印 {:#?}');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '自定义 Display', '给类型写面向用户的输出', '实现 fmt::Display 只需一个方法 fmt(&self, f: &mut fmt::Formatter) -> fmt::Result，体内用 write!(f, ...) 写内容。所有 {} 占位符最终都调用它。

Formatter 上能读取用户的格式要求：f.width()、f.precision()、f.alternate()（# 标志），专业实现会尊重这些参数，比如精度控制小数位。

实现后自动获得 ToString（to_string() 方法）。惯例：Display 面向用户、简洁；排错信息留给可自动派生的 Debug。', 'use std::fmt;

struct Celsius(f64);

impl fmt::Display for Celsius {
    fn fmt(&self, f: &mut fmt::Formatter<''_>) -> fmt::Result {
        match f.precision() {
            Some(p) => write!(f, "{:.p$}°C", self.0, p = p),
            None => write!(f, "{}°C", self.0),
        }
    }
}

struct Point {
    x: i32,
    y: i32,
}

impl fmt::Display for Point {
    fn fmt(&self, f: &mut fmt::Formatter<''_>) -> fmt::Result {
        write!(f, "({}, {})", self.x, self.y)
    }
}

fn main() {
    let t = Celsius(36.567);
    println!("默认: {}", t);
    println!("精度生效: {:.1}", t);
    println!("to_string: {}", t.to_string());
    println!("点: {}", Point { x: 3, y: 4 });
}', '标准库', '', 348 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '自定义 Display');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'size_of 与 align_of', '编译期获取类型尺寸与对齐', 'std::mem::size_of::<T>() 返回类型占用的字节数，align_of::<T>() 返回对齐要求，都是 const fn，可用于常量表达式和数组长度。size_of_val(&v) 对值取尺寸（适合 dyn 类型）。

结构体尺寸不是字段简单相加：编译器按对齐插入填充。u8 + i32 的结构体是 8 字节而非 5（i32 需 4 字节对齐，整体补齐）。调整字段顺序（大的在前）常能省内存。

#[repr(C)] 按 C 规则布局（FFI 必备），#[repr(packed)] 取消填充（可能产生未对齐访问）。普通 Rust 结构体字段顺序编译器可自由重排。', 'use std::mem::{align_of, size_of, size_of_val};

fn main() {
    println!("i32: {} 字节, 对齐 {}", size_of::<i32>(), align_of::<i32>());
    println!("i64: {} 字节, 对齐 {}", size_of::<i64>(), align_of::<i64>());
    println!("usize: {} 字节", size_of::<usize>());
    println!("bool: {} 字节, char: {} 字节", size_of::<bool>(), size_of::<char>());

    struct Mixed {
        a: u8,
        b: i32,
    }
    let m = Mixed { a: 1, b: 2 };
    println!("Mixed(u8+i32) = {} 字节(含填充), a={} b={}", size_of::<Mixed>(), m.a, m.b);

    let v = vec![1u8, 2, 3];
    println!("Vec 栈上部分: {} 字节", size_of_val(&v));
}', '标准库', '', 349 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'size_of 与 align_of');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'mem::swap 与 mem::replace', '不克隆也能交换与换出', 'mem::swap(&mut a, &mut b) 交换两个值，内部按位移动、零拷贝零分配，比 std::mem::replace 来回倒腾优雅。slice 的 swap 方法就是基于它。

mem::replace(&mut dst, new_val) 用新值替换并返回旧值的所有权——这在借用规则下原本不可能（移动会留下空洞），mem 用 unsafe 保证安全。

典型场景：双缓冲交换（swap 两个 Vec 避免重新分配）、取出资源同时放入占位值、实现 take/replace 语义的智能指针。两者都是零成本抽象，编译后就是几条 mov。', 'fn main() {
    let mut a = String::from("苹果");
    let mut b = String::from("香蕉");
    std::mem::swap(&mut a, &mut b);
    println!("交换后: a={} b={}", a, b);

    let mut slot = String::from("旧值");
    let old = std::mem::replace(&mut slot, String::from("新值"));
    println!("replace 返回 {}, slot 现在是 {}", old, slot);

    let mut nums = vec![3, 1, 2];
    nums.sort();
    let first = std::mem::replace(&mut nums[0], 99);
    println!("取走 {} 放入 99: {:?}", first, nums);
}', '标准库', '', 350 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'mem::swap 与 mem::replace');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'mem::take 取走默认值', 'Default 换出，零成本搬家', 'mem::take(&mut x) 等价于 mem::replace(&mut x, Default::default())：用类型的默认值换出原值的所有权。String 变空串、Vec 变空数组、Option 变 None、数字变 0。

杀手锏场景：循环里反复处理并转移一个大 Vec/String。take 出来处理，原变量留下空壳下次复用容量——避免 clone（全量拷贝）也避免 Option 包一层的啰嗦。

要求类型实现 Default。自定义结构体 derive(Default) 后即可享受。注意 take 出的值与原变量再无关系，修改互不影响。', 'fn main() {
    let mut s = String::from("重要数据");
    let taken = std::mem::take(&mut s);
    println!("取走: {}, 原变量空了: ''{}''", taken, s);
    assert!(s.is_empty());

    let mut opt = Some(42);
    let v = std::mem::take(&mut opt);
    println!("Option 取走 {:?}, 现在是 {:?}", v, opt);

    let mut v = vec![1, 2, 3];
    let owned = std::mem::take(&mut v);
    println!("Vec 取走 {:?}, 原 Vec 长度 {}", owned, v.len());
}', '标准库', '', 351 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'mem::take 取走默认值');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'mem::forget 忘记释放', '泄漏内存但不构成 UB', 'mem::forget(value) 消费值但不运行 Drop：堆内存被「遗忘」而泄漏。这与 C 的内存泄漏一样只是浪费，不是未定义行为——Rust 的安全性承诺不包含防泄漏（ManuallyDrop 同理）。

正当用途：把所有权移交给 C（FFI 中忘记 Box 防止 Rust 侧释放）、实现自定义资源管理协议、与 ManuallyDrop 配合做手工生命周期控制。

日常代码几乎不需要它。想要「跳过 Drop 提前析构」是反模式；想防止析构运行，先反思所有权设计。forget 自 1.0 起是 safe 函数，泄漏安全是深思熟虑的语言决策。', 'fn main() {
    let s = String::from("被遗忘的字符串");
    let len = s.len();
    let addr = s.as_ptr();
    std::mem::forget(s);
    println!("已 forget：{} 字节堆内存泄漏(地址 {:?})", len, addr);
    println!("泄漏是安全的——只是浪费，不是 UB");

    let boxed = Box::new(123);
    std::mem::forget(boxed);
    println!("Box 同样可以被遗忘");
}', '标准库', '', 352 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'mem::forget 忘记释放');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'MaybeUninit 未初始化内存', '安全地延迟初始化', 'MaybeUninit<T> 表示「可能已初始化也可能没有」的内存，是处理未初始化内存的唯一正确工具。旧的 mem::uninitialized() 已废弃——对 bool、引用等类型直接构成 UB。

工作流：uninit() 创建，write(value) 写入并拿到 &mut T，最后 unsafe { assume_init() } 取出；批量初始化数组用 uninit_array。

典型用户：FFI 输出参数、高性能预分配数组、自定义集合的内部实现。assume_init 是 unsafe——由调用者保证确实写入过。', '', '标准库', '', 353 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'MaybeUninit 未初始化内存');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'std::ptr 裸指针简介', '不保证有效的内存地址', '*const T 与 *mut T 是裸指针：只做地址记录，不携带所有权、生命周期、有效性任何保证。创建指针（引用 as 转换）是 safe 的，解引用才需要 unsafe。

裸指针可以悬空、为空、未对齐、指向已释放内存——编译器一概不管，正确性全靠程序员。这与引用形成根本对比：引用在类型系统层面杜绝了这些问题。

常用工具：read/read_unaligned/write/copy/nonoverlapping_copy 等 unsafe 函数操作内存；NonNull<T> 是非空指针包装（FFI 与集合实现常用）；null()/dangling() 构造特殊指针。', '', '标准库', '', 354 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'std::ptr 裸指针简介');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'with_capacity 预分配', '消灭增长途中的重新分配', 'Vec::with_capacity(n) 一次性分配 n 个元素的容量。不给容量时 Vec 从 0 开始倍增增长（0→4→8→16...），push 一千次会触发约十次重新分配加整体搬移，元素越大越疼。

已知最终大小时预分配是免费午餐：容量到位后 push 永不重分配。String 与 HashMap 也有 with_capacity。

相关工具：reserve(n) 保证剩余容量、reserve_exact 精确分配、capacity() 查看、shrink_to_fit 释放多余容量。迭代器场景 collect 会利用 size_hint 自动预分配。', 'fn main() {
    let mut v = Vec::with_capacity(1000);
    println!("初始容量: {}, 长度: {}", v.capacity(), v.len());
    for i in 0..1000 {
        v.push(i);
    }
    println!("装满后容量仍是: {}", v.capacity());

    let mut grow: Vec<i32> = Vec::new();
    for i in 0..1000 {
        grow.push(i);
    }
    println!("自动增长的最终容量: {} (大于 1000)", grow.capacity());

    let mut s = String::with_capacity(64);
    s.push_str("预分配字符串");
    println!("String 容量: {}", s.capacity());
}', '标准库', '', 355 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'with_capacity 预分配');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '第一个单元测试', '#[test] 函数 panic 即失败', '在函数上加 #[test]，cargo test 就会编译并运行它：正常返回即通过，panic（含 assert 失败）即失败。测试由内置 test harness 驱动，自动发现、并行执行、汇总报告。

每个 #[test] 函数必须是独立的最小验证单元。测试名就是文档，用动词短语命名：add_works、rejects_negative、empty_input_returns_none。

Playground 上点 Test 按钮即可运行。断言失败时输出左值右值对比（assert_eq!），配合 --nocapture 可看到测试里的 println!。', 'fn add(a: i32, b: i32) -> i32 {
    a + b
}

fn main() {
    println!("2 + 3 = {}", add(2, 3));
    println!("点击 Playground 的 Test 按钮运行测试");
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn add_works() {
        assert_eq!(add(2, 3), 5);
    }

    #[test]
    fn add_negative() {
        assert_eq!(add(-1, 1), 0);
    }
}', '测试', '', 356 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '第一个单元测试');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'cfg(test) 测试模块', '测试代码不进发布产物', '惯例是把测试放进 #[cfg(test)] mod tests 模块：cfg(test) 使该模块只在 cargo test 时编译，cargo build 的产物完全不含测试代码，零成本。

mod tests 里 use super::* 引入被测代码。因为是子模块，它能访问父模块的私有函数——单元测试就是要能测私有实现细节，这是与集成测试的本质区别。

大型项目的测试模块可以拆分：mod tests 内再按主题分函数组。辅助构造函数、假数据生成器直接放模块内，不必污染正式代码。', 'fn normalize(name: &str) -> String {
    name.trim().to_lowercase()
}

fn greet(name: &str) -> String {
    format!("你好, {}", normalize(name))
}

fn main() {
    println!("{}", greet("  Rust  "));
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn 私有函数也能测() {
        assert_eq!(normalize("  AbC "), "abc");
    }

    #[test]
    fn 公开行为() {
        assert_eq!(greet("rust"), "你好, rust");
    }
}', '测试', '', 357 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'cfg(test) 测试模块');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'assert 断言家族', '三个宏覆盖绝大多数断言', 'assert!(cond) 断言条件为真；assert_eq!(a, b) 断言相等并打印左右值；assert_ne!(a, b) 断言不等。三者都接受尾随自定义消息：assert_eq!(a, b, "上下文 {}", extra)。

assert_eq/ne 要求类型实现 PartialEq + Debug，失败时输出左右对比。浮点数不要直接 assert_eq!，用 (a - b).abs() < 1e-9 判断。

断言宏在非测试代码中同样可用（参数校验、不变量检查），debug_assert! 系列只在 debug 构建生效，发布版零开销。', 'fn is_even(n: i32) -> bool {
    n % 2 == 0
}

fn main() {
    assert!(is_even(4));
    assert_eq!(2 + 2, 4);
    assert_ne!(1, 2);
    assert_eq!(String::from("ab"), "ab".to_string(), "自定义消息也支持");
    println!("所有断言通过");
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn assert_family() {
        assert!(is_even(0));
        assert_eq!(is_even(3), false);
        assert_ne!(is_even(7), is_even(8));
    }
}', '测试', '', 358 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'assert 断言家族');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'should_panic 崩溃测试', '验证错误输入确实 panic', '#[should_panic] 标注的测试反转预期：函数 panic 才算通过，正常返回反而失败。用于验证「非法输入必须 panic」的 API 契约（如除零、越界、违反前置条件）。

加 expected = "子串" 可断言 panic 消息包含该子串，防止「因错误的原因 panic」的假阳性。子串匹配而非全等，措辞微调不会破坏测试。

注意它只能测 panic，测不了返回 Err 的错误路径（那是 Result 断言的活）；与返回 Result 的测试函数不要混用。', 'fn divide(a: i32, b: i32) -> i32 {
    if b == 0 {
        panic!("除数不能为零");
    }
    a / b
}

fn main() {
    println!("10 / 2 = {}", divide(10, 2));
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    #[should_panic(expected = "除数不能为零")]
    fn zero_divisor_panics() {
        divide(1, 0);
    }

    #[test]
    #[should_panic]
    fn any_panic_accepted() {
        divide(5, 0);
    }
}', '测试', '', 359 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'should_panic 崩溃测试');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Result 返回值测试', '用问号传播代替 unwrap', '测试函数可以返回 Result<(), E>（E 需实现 Debug）：返回 Ok(()) 通过，返回 Err 失败。最大好处是测试体内可以用 ? 传播错误，一串准备操作不用每个都 unwrap。

失败输出也更友好：Err 的 Debug 直接展示，而不是 unwrap 的冗长 panic 栈。返回类型随意，Result<(), Box<dyn Error>>、Result<(), String> 都行。

与 should_panic 互斥：一个验证「不 panic 地走通流程」，一个验证「必须 panic」，语义相反，不能叠加在同一函数上。', 'fn parse_port(s: &str) -> Result<u16, std::num::ParseIntError> {
    s.parse::<u16>()
}

fn main() {
    println!("{:?}", parse_port("8080"));
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn valid_port() -> Result<(), String> {
        let p = parse_port("8080").map_err(|e| e.to_string())?;
        assert_eq!(p, 8080);
        Ok(())
    }

    #[test]
    fn invalid_port_is_err() {
        assert!(parse_port("not_a_port").is_err());
        assert!(parse_port("99999").is_err());
    }
}', '测试', '', 360 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Result 返回值测试');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'ignore 忽略测试', '慢测试默认跳过按需运行', '#[ignore] 让测试默认被跳过——适合耗时测试（大数据量、真实网络、外部服务）。普通 cargo test 只跑非 ignore 的，保证反馈速度。

需要时手动运行：cargo test -- --ignored 只跑被忽略的；cargo test -- --include-ignored 全部一起跑。ignore 可加原因说明：#[ignore = "依赖外部网络"]，团队沟通更清晰。

ignore 不是「坏了先跳过」的垃圾桶——真正失效的测试应修复或删除。它只应用于「正确但昂贵」的验证，且 CI 里应有定期跑 --ignored 的任务。', 'fn heavy_compute() -> u64 {
    (0..1_000_000u64).sum()
}

fn main() {
    println!("结果: {}", heavy_compute());
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn fast_test() {
        assert_eq!(2 + 2, 4);
    }

    #[test]
    #[ignore]
    fn slow_test() {
        assert_eq!(heavy_compute(), 499_999_500_000);
    }

    #[test]
    #[ignore = "演示：需要外部资源"]
    fn needs_network() {
        panic!("默认不会执行");
    }
}', '测试', '', 361 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'ignore 忽略测试');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '测试过滤与 --exact', '按名字子串只跑相关测试', 'cargo test 后面跟的字符串是测试名过滤器：cargo test db 只跑名字含 db 的测试（包括模块路径，如 tests::db_connect）。多模块大项目里这是日常提速手段。

默认子串匹配，cargo test connect 会同时命中 db_connect 和 cache_connect。精确命中单个：cargo test tests::db_connect -- --exact，完整路径加 --exact 双保险。

-- 是分隔符：之前是 cargo 参数，之后传给测试二进制。常用组合：cargo test 名字 -- --nocapture --exact。', 'fn main() {
    println!("过滤: cargo test db");
    println!("精确: cargo test tests::db_connect -- --exact");
}

#[cfg(test)]
mod tests {
    #[test]
    fn db_connect() {
        assert!(true);
    }

    #[test]
    fn db_disconnect() {
        assert!(true);
    }

    #[test]
    fn cache_hit() {
        assert!(true);
    }
}', '测试', '', 362 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '测试过滤与 --exact');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '集成测试 tests 目录', 'tests/ 下每个文件独立成 crate', 'Cargo 项目的 tests/ 目录专放集成测试：每个 .rs 文件被编译成独立 crate、独立测试二进制。它们只能访问库的公开 API，验证的是「用户视角」的端到端行为。

文件内不再需要 #[cfg(test)]（整个文件就是测试代码），写普通 #[test] 函数即可。tests/api_test.rs、tests/cli_test.rs 按主题分文件，各自编译互不影响。

共享辅助代码放进 tests/common/mod.rs，各测试文件 mod common; 引入。注意必须是 mod.rs，直接放 common.rs 会被当成测试 crate。', '', '测试', '', 363 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '集成测试 tests 目录');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '文档测试 doctest', '文档里的代码也会被运行', '文档注释 /// 中缩进的代码块（三个反引号围栏）会被 cargo test 当作文档测试编译运行。文档示例永远真实可用，杜绝「文档代码早过时」的常见问题。

代码块可带属性：ignore（不编译不运行）、no_run（只编译不执行，适合演示网络/文件操作）、should_panic。行首加 # 的空行内容会被隐藏（样例里隐藏繁琐的 use 和 main）。

文档测试对 lib 最有价值：示例通常写 use my_crate::xxx 然后调用。这里示例自包含（函数就地定义），在任何环境都能通过。', '/// 把摄氏度转换为华氏度。
///
/// # 示例
///
/// ```
/// fn c2f(c: f64) -> f64 {
///     c * 9.0 / 5.0 + 32.0
/// }
///
/// assert_eq!(c2f(100.0), 212.0);
/// assert_eq!(c2f(0.0), 32.0);
/// ```
fn c2f(c: f64) -> f64 {
    c * 9.0 / 5.0 + 32.0
}

fn main() {
    println!("100°C = {}°F", c2f(100.0));
}', '测试', '', 364 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '文档测试 doctest');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'cargo test --lib 与 --test', '精确控制跑哪一类测试', 'cargo test 默认跑全部：单元测试、每个 tests/*.rs 集成测试、文档测试。目标多了编译慢，用标志精确控制。

--lib 只跑库里的单元测试；--test 名字 只跑指定集成测试文件（cargo test --test api_test 即 tests/api_test.rs）；--bins 跑二进制内测试；--doc 只跑文档测试。

改一个函数后 cargo test --lib 秒出结果，提交前再全量跑——这是大项目的标准节奏。还能叠加过滤：cargo test --lib parser:: 只跑 lib 中 parser 模块。', '', '测试', '', 365 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'cargo test --lib 与 --test');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'nocapture 与测试线程', '控制输出显示与并行度', '测试二进制的输出默认被捕获：通过的测试不显示任何 println!，只有失败的才展示。--nocapture 关闭捕获，所有输出实时可见，调试测试行为时必备。

测试默认多线程并行（线程数等于 CPU 核数），--test-threads=N 调整，=1 即串行。共享全局资源（环境变量、固定端口、同一文件）的测试并行时会互相踩踏，串行或加锁是解法。

环境变量 RUST_TEST_THREADS 效果相同，适合写进 CI 配置。另一个实用参数 --show-output 让通过的测试也显示输出。', '', '测试', '', 366 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'nocapture 与测试线程');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'benchmark 与 criterion', '两种性能测试方案', '标准库内置 #[bench] 基于 #![feature(test)]，仅限 nightly：函数接收 &mut Bencher，b.iter(|| 代码) 自动多次迭代求平均。

稳定版的事实标准是 criterion.rs：统计上严谨的采样、离群点检测、HTML 报告、历史对比回归检测。cargo add --dev criterion 后在 benches/ 目录写基准。

基准测试的黄金法则：测 release 构建、隔离无关代码（criterion 的 black_box 防优化掉）、多次运行看分布而非单次。微基准数字别太当真，端到端 profile 更可靠。', '', '测试', '', 367 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'benchmark 与 criterion');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'profile release 配置', 'Cargo.toml 里的构建档位', '[profile.dev] 与 [profile.release] 控制两种构建档位。常用键：opt-level、debug、overflow-checks、debug-assertions、incremental、lto、panic、strip。

release 默认 opt-level=3、关闭调试断言与溢出检查；dev 相反。常见调优：release 加 debug = 1 保留行号，便于线上符号化。

精细控制：[profile.dev.package."*"] opt-level = 2 让不变的依赖享受优化、本 crate 保持快速编译；工作区可用 inherits 继承档位。', '', '工程', '', 368 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'profile release 配置');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'opt-level 优化级别', '0 到 3 之外还有 s 和 z', 'opt-level 接受 0（不优化，编译最快）、1（轻度）、2（适中）、3（激进，release 默认）。"s" 优化体积、"z" 更极致的体积优化（禁用循环展开等），嵌入式和 WASM 常用。

权衡的本质：优化级别越高，编译越慢、二进制可能越大、调试越困难（变量被优化掉、单步乱跳）。日常开发用 0，压测性能必须 3，否则数据毫无意义。

实用组合：dev 保持 opt-level=0 快速迭代，但 [profile.dev.package."*"] opt-level=2 把依赖编译快些——业务代码改动频繁需要快编译，依赖不变可以享受优化。', '', '工程', '', 369 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'opt-level 优化级别');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'LTO 链接时优化', '跨 crate 内联的代价与收益', 'LTO（Link Time Optimization）让优化跨越 crate 边界：默认每个 crate 单独优化，跨 crate 调用无法内联；开启后链接阶段做全局优化。

lto = "thin" 是性价比之选（并行、增量友好）；lto = "fat"（或 true）最彻底但慢；默认只做有限局部优化。发布想榨性能就开 thin。

LTO 显著拉长链接时间，只建议在发布构建开启。配合 codegen-units = 1 与 panic = "abort" 是极限性能三件套。', '', '工程', '', 370 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'LTO 链接时优化');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'codegen-units 代码单元', '并行度与优化质量的旋钮', 'codegen-units 决定把 crate 拆成多少个 LLVM 模块并行编译。单元多→编译快但优化差（单元间不能内联）；单元少→优化好但并行度低。

默认值：dev 是 256（疯狂并行求快），release 是 16（平衡）。追求极限 release 性能时设 codegen-units = 1，让所有代码在一个单元里充分内联，代价是编译时间大增。

它与 incremental 编译相互作用：增量编译本身就会切分单元。调试「为什么 release 比 dev 慢」的玄学问题时，codegen-units 与 opt-level 是首要检查项。', '', '工程', '', 371 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'codegen-units 代码单元');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'workspace 工作区', '多 crate 共享一套构建', '工作区把多个相关 crate 组织在一个仓库：[workspace] members = ["crate-a", "crate-b"]。所有成员共享一个 target/ 目录和一份 Cargo.lock，依赖只编译一次。

常用命令：cargo build --workspace 构建全部；cargo test -p crate-a 只测某成员。成员间用 path 依赖互相引用：{ path = "../crate-a" }。

拆 crate 的最大收益是编译速度——改动只重编受影响的 crate，其余复用缓存。大型项目按领域拆 crate 是 Rust 的标准组织方式。', '', '工程', '', 372 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'workspace 工作区');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '虚拟清单根包', '只有 workspace 没有 package', '根 Cargo.toml 可以只写 [workspace] 不写 [package]，称为虚拟清单（virtual manifest）：根目录本身不是包，纯粹是组织容器。成员各自独立发布、独立版本。

虚拟清单可配 default-members 指定默认构建范围（不写则全部）；resolver = "2" 显式选用新版特性解析器（edition 2021 的成员自动用 v2，虚拟清单需手动指定避免警告）。

与「根包加 members」模式相比，虚拟清单适合成员平级、无「主 crate」的仓库；后者适合有一个明显主包、其余是辅助工具的场景。', '', '工程', '', 373 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '虚拟清单根包');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'workspace.dependencies 共享依赖', '一处定义版本，全成员继承', '根 [workspace.dependencies] 定义 serde = { version = "1", features = ["derive"] }，成员写 serde.workspace = true 即可继承——版本、特性、来源统一。

价值：多成员大仓不会出现同一依赖多版本并存的分裂，升级只改一处。成员仍可追加特性：{ workspace = true, features = ["rc"] }。

同样可共享的还有 [workspace.lints]（统一 lint 配置）与 [workspace.package]（统一 version、edition、license 等）。', '', '工程', '', 374 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'workspace.dependencies 共享依赖');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'features 特性开关', '条件编译的可选功能块', '[features] 定义命名开关：default = ["std"] 是默认特性，fancy = [] 是可选特性。代码里 #[cfg(feature = "fancy")] 或 cfg!(feature = "fancy") 按开关裁剪代码。

启用方式：cargo build --features fancy、--all-features、--no-default-features；依赖方写 features = ["fancy"]。特性应满足加法性——开启只增不改，互不冲突。

特性是编译期的：不同特性集产出不同二进制。整个依赖图的特性会合并成并集启用，不是各编一份。', '#[cfg(feature = "fancy")]
fn banner() -> &''static str {
    "fancy 模式：启用全部装饰"
}

#[cfg(not(feature = "fancy"))]
fn banner() -> &''static str {
    "普通模式（默认）"
}

fn main() {
    println!("{}", banner());
    println!("Cargo.toml 写 [features] fancy = [] 后可启用");
    println!("命令: cargo run --features fancy");
}', '工程', '', 375 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'features 特性开关');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '可选依赖 optional', '依赖即特性，不用就不编译', '依赖标记 optional = true 后变成可选：serde = { version = "1", optional = true }。不启用时完全不下载编译，启用方式是在 [features] 里引用：json = ["dep:serde"]。

dep: 语法（1.60+）显式关联依赖与特性，并抑制同名隐式特性（json = ["serde"] 的旧写法会自动生成叫 serde 的特性，泄露实现细节）。

可选依赖的价值：库的基础功能保持轻量，重型能力（异步运行时、TLS、压缩）做成特性按需取用。看一个 crate 的 features 列表就知道它的模块化程度。', '', '工程', '', 376 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '可选依赖 optional');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'default-features 关闭默认特性', '剪掉用不到的依赖分支', '依赖写 default-features = false 关闭默认特性集，再按需 features = [...] 精确启用。reqwest = { default-features = false, features = ["json", "rustls-tls"] } 是经典写法。

动机：默认特性常含重型依赖（OpenSSL、原生 TLS），剪掉后编译时间、二进制体积、交叉编译难度齐降，WASM 与嵌入式场景几乎是强制操作。

注意它不向下传递：你关了直接依赖的默认特性，依赖的依赖若没关仍会引入。排查用 cargo tree -e features 看特性来源。', '', '工程', '', 377 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'default-features 关闭默认特性');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'cfg 条件编译联动', 'feature 与 target_os 的组合拳', 'cfg 条件不止 feature：target_os、target_arch、unix/windows、debug_assertions、test 等都可组合，支持 any/all/not 运算：#[cfg(all(unix, feature = "simd"))]。

cfg! 宏在表达式位置返回编译期布尔，适合小分支；#[cfg] 属性整块裁剪代码（不参与的代码甚至不类型检查）。两者混用：属性裁函数，cfg! 选常量。

build.rs 可打印 cargo:rustc-cfg=xxx 定义自定义条件（需配合 check-cfg 声明），实现「探测到某系统库才启用某功能」的高级联动。', '#[cfg(unix)]
fn platform_hint() -> &''static str {
    "类 Unix：可用 signals 与 epoll"
}

#[cfg(windows)]
fn platform_hint() -> &''static str {
    "Windows：可用 IOCP"
}

fn main() {
    println!("{}", platform_hint());

    if cfg!(debug_assertions) {
        println!("调试构建");
    } else {
        println!("发布构建");
    }

    if cfg!(feature = "fancy") {
        println!("fancy 已启用");
    } else {
        println!("fancy 未启用");
    }

    println!("指针宽度: {} 位", usize::BITS);
}', '工程', '', 378 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'cfg 条件编译联动');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Cargo.toml 元数据', 'package 表的完整字段清单', '[package] 核心字段：name（crates.io 唯一）、version、edition、description、license（SPDX 标识如 "MIT OR Apache-2.0"）、repository、readme。

发布相关：keywords（最多 5 个，提升搜索）、categories（分类）、exclude/include（控制打包内容）、rust-version（声明 MSRV）。

[package.metadata] 是自由扩展区：docs.rs 构建配置（all-features = true 等）与各工具私有配置都放这里。', '', '工程', '', 379 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Cargo.toml 元数据');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '发布内容 exclude 与 include', '控制 .crate 里装什么', 'cargo publish 打包的是 git 追踪的文件（受 .gitignore 影响），再叠加 package.exclude（排除列表）或 include（白名单，优先级更高）。两者同时存在时 include 胜出。

该排除的：测试数据大件、CI 配置、内部文档、示例的生成产物。该保留的：LICENSE、README（readme 字段引用的文件会强制包含）。

验证命令：cargo package --list 列出将打包的文件，cargo package 在 target/package 生成 .crate 并试编译。发布前跑一次，避免「发布后发现漏文件/多文件」。', '', '工程', '', 380 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '发布内容 exclude 与 include');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'semver 语义化版本', '主版本号承载破坏性承诺', '语义化版本 MAJOR.MINOR.PATCH：破坏性 API 变更升主版本、向后兼容的新功能升次版本、兼容的 bug 修复升补丁。Rust 生态严格遵循，1.0 之前（0.x）规则特殊：0.MINOR 即可破坏。

Cargo.toml 里 version = "1.2.3" 实际是 ^1.2.3（兼容范围 >=1.2.3, <2.0.0）；~1.2.3 只允许补丁级；=1.2.3 精确锁定。Cargo.lock 记录解析出的确切版本保证可复现。

库作者的责任：公开 API 的任何破坏（改签名、删类型、改行为语义）都要升主版本。破坏性变更前先 #[deprecated] 过渡是社区美德。', '', '工程', '', 381 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'semver 语义化版本');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'cargo add 与 remove', '命令行管理依赖不再手改', 'cargo add serde 自动查最新版写入 [dependencies]；--features derive 顺带开特性、--dev 写入 dev-dependencies、--build 写入 build-dependencies。

cargo remove serde 删除依赖。两者都会校验 crate 是否存在、智能合并已有特性，比手编辑 TOML 少了拼错字段、版本格式错误的风险（它们源自 cargo-edit，现已并入官方）。

配套命令：cargo add 支持一次加多个、cargo rm 是 remove 的别名。IDE 之外管理依赖的推荐姿势。', '', '工具链', '', 382 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'cargo add 与 remove');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'cargo update 与 outdated', '在兼容范围内升级依赖', 'cargo update 按 Cargo.toml 的兼容范围把 Cargo.lock 升级到最新匹配版本（"1.2" 范围内的最新 1.x）。cargo update -p serde 只升级指定包，--precise 1.0.190 锁到确切版本。

它不越界：主版本 1 永远不会升成 2，想跨主版本要改 Cargo.toml 后重新解析。cargo update 后务必跑测试——兼容范围内也可能引入行为变化。

cargo outdated（第三方子命令）列出「当前 / 兼容最新 / 最新」三栏对比，一眼看清哪些依赖落后了几个主版本。', '', '工具链', '', 383 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'cargo update 与 outdated');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'cargo tree 依赖树', '看清依赖从哪来、重了几份', 'cargo tree 以树状图展示整个依赖图，定位「这个包到底是谁拉进来的」。大项目依赖图上几百个 crate，肉眼维护 Cargo.lock 是不可能的。

逆向查询是高频操作：cargo tree -i tokio 显示谁依赖了 tokio（-i 即 invert），想砍掉一个依赖前先看它的逆向依赖。--depth 1 只看直接依赖，快速过一遍。

--duplicates 列出被引入多个版本的包（同一库 0.8 和 1.0 并存），是二进制膨胀和类型不匹配的元凶；-e features 展示特性传播路径，排查特性泄漏。', '', '工具链', '', 384 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'cargo tree 依赖树');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'cargo publish 发布流程', '从 dry-run 到 yank 的全流程', '发布前置：cargo login 配置 crates.io token；[package] 补齐 description、license；cargo publish --dry-run 完整演练（打包、验证编译、上传模拟）。

正式发布 cargo publish。注意：版本一经发布不可修改或删除——发现问题的补救是 cargo yank --vers x.y.z（让新版本解析跳过它，已锁定旧版的人不受影响），然后发修复版。

发布后 crates.io 即时可见，docs.rs 自动排队构建文档（失败可在 crate 页面查看构建日志），crates.io 页面显示 README 与元数据。', '', '工具链', '', 385 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'cargo publish 发布流程');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'docs.rs 与徽章', '文档站与 README 名片', 'docs.rs 为每个已发布的 crate 自动构建并托管 rustdoc 文档，URL 规则 docs.rs/crate名/版本。构建环境无网络，需要网络生成文档的 crate 要在 [package.metadata.docs.rs] 配置 features 或 target。

README 徽章是开源名片：crates.io 版本徽章、docs.rs 文档徽章、CI 状态徽章、license 徽章，shields.io 提供生成器。徽章链接让读者一秒判断项目活跃度与质量。

保持徽章诚实的习惯：CI 徽章对应的分支真的在跑测试；版本徽章用动态 shields 而非手写死数字。', '', '工具链', '', 386 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'docs.rs 与徽章');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'cargo doc 文档生成', 'rustdoc 把注释变成网站', 'cargo doc 为当前 crate 及全部依赖生成 HTML 文档到 target/doc，--open 自动打开浏览器，--no-deps 只生成自己的（大项目提速明显）。

文档注释两个层级：/// 写在项上描述它，//! 写在文件/模块顶部描述整体。rustdoc 支持 Markdown 全部语法，段落间空行分段。

强大的 intra-doc 链接：文档里写 [`Config`]、[`Config::new`] 自动链接到对应条目，rustdoc 会在构建时检查链接有效性（断链给警告），重构改名不会悄悄产生死链。', '', '工具链', '', 387 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'cargo doc 文档生成');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'doc(alias) 与 doc(hidden)', '搜索别名与文档可见性控制', '#[doc(alias = "gcd")] 给条目标注搜索别名：用户搜 gcd 能找到名叫 greatest_common_divisor 的函数。中文项目可以给英文函数加中文别名，docs.rs 搜索同样生效。

#[doc(hidden)] 把公开条目从文档中隐藏——注意它仍然是公开 API（隐藏不等于私有），滥用会让用户困惑。合理用途：宏展开产生的辅助项、按特性拆分的重复条目。

相关属性：#[doc(cfg(feature = "x"))] 在文档上标注「需要某特性」（nightly）；文档注释里的 # 标题约定俗成：# 示例、# 错误、# Panics、# Safety。', '/// 计算两个数的最大公约数。
#[doc(alias = "gcd")]
#[doc(alias = "最大公约数")]
pub fn greatest_common_divisor(a: u64, b: u64) -> u64 {
    if b == 0 {
        a
    } else {
        greatest_common_divisor(b, a % b)
    }
}

#[doc(hidden)]
pub fn internal_helper(x: u64) -> u64 {
    x.wrapping_mul(2)
}

fn main() {
    println!("gcd(12, 18) = {}", greatest_common_divisor(12, 18));
    println!("helper = {}", internal_helper(21));
}', '工具链', '', 388 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'doc(alias) 与 doc(hidden)');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'clippy lint 分类', 'correctness 到 nursery 的分层', 'cargo clippy 是官方 linter，lint 按严格度分层：correctness（几乎必是真 bug，默认 deny）、suspicious、style、complexity、perf、pedantic（需手动开）、nursery（实验性）、restriction、cargo。

开启更多：cargo clippy -- -W clippy::pedantic。--fix 自动应用可机修的建议，约七成 lint 支持。

团队落地：CI 跑 -D warnings 把警告变错误；pedantic 新项目开启、老项目渐进；不认可的 lint 用注解局部放行并注释原因。', '', '工具链', '', 389 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'clippy lint 分类');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'clippy 注解控制', 'allow warn deny expect 四级', 'lint 级别可用属性精细控制：#[allow(clippy::lint名)] 放行、#[warn] 降级警告、#[deny] 升级错误、#[expect]（1.81+）「期待触发，没触发反而报警」——重构清理用 expect 比 allow 更安全。

作用域自由：函数级、模块级、crate 级（文件顶部 #![allow(...)]）。粒度越小越好——crate 级放行等于永久放弃检查。

抑制时写明理由（上方注释说明为什么这里是有意为之），这是给未来的维护者（包括三个月后的自己）留的线索。clippy::all 不含 pedantic，别指望一个 allow 全静默。', '#![allow(clippy::pedantic)]

fn takes_ref(v: &Vec<i32>) -> usize {
    v.len()
}

#[allow(clippy::ptr_arg)]
fn explicit_allow(v: &Vec<i32>) -> i32 {
    v.iter().sum()
}

fn main() {
    let v = vec![1, 2, 3];
    println!("len = {}", takes_ref(&v));
    println!("sum = {}", explicit_allow(&v));
    println!("pedantic 已在 crate 级放行");
}', '工具链', '', 390 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'clippy 注解控制');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'rustfmt.toml 配置', '团队统一的格式化规则', 'rustfmt 默认配置即社区标准，要定制就在项目根放 rustfmt.toml（或 .rustfmt.toml）：max_width（默认 100）、tab_spaces（默认 4）、hard_tabs、newline_style。

进阶项：import_granularity（合并 use）、group_imports（std/外部/本地分组）、reorder_modules 等；标注 nightly 的选项在稳定版会被忽略。

cargo fmt 全量格式化，-- --check 只检查不修改（CI 用）。格式化交给工具、评审专注逻辑，是 Rust 社区的共识基础设施。', '', '工具链', '', 391 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'rustfmt.toml 配置');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'rustup 工具链切换', 'stable beta nightly 并存', 'rustup 管理多工具链：toolchain install nightly 安装、default stable 设全局默认、run nightly cargo build 单次使用、update 全部升级。

目录级覆盖：rustup override set nightly 在当前目录固定使用，离开即失效；团队共享用 rust-toolchain.toml（写进仓库，进目录自动切换）。

三条通道：stable 六周一版用于生产；beta 是下一个 stable 的候选；nightly 每日构建、含未稳定特性（#![feature]），仅用于试验与 Miri 等特定工具。', '', '工具链', '', 392 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'rustup 工具链切换');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'rustup 组件与目标', 'component add 与 target add', '组件（component）是工具链的附加件：rustup component add clippy rustfmt 装 lint 与格式化；rust-src 提供标准库源码（Miri 必需）；llvm-tools 支撑覆盖率分析。

目标（target）是编译产物架构：rustup target add aarch64-apple-darwin、wasm32-unknown-unknown 等；target list 查看已装。

两者都能写进 rust-toolchain.toml 的 components/targets 字段，团队同步一次到位，CI 复用同一份声明。', '', '工具链', '', 393 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'rustup 组件与目标');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '交叉编译 target', '一条命令编出别的平台', '纯 Rust 项目极简：rustup target add 目标名，再 cargo build --release --target 同名目标。前提是装好对应链接器——这是最常踩的坑。

链接器在 .cargo/config.toml 配置：[target.aarch64-unknown-linux-gnu] linker = "aarch64-linux-gnu-gcc"。

含 C 依赖（如 openssl-sys）时需要完整的交叉 C 工具链，复杂度陡增。社区方案 cross（容器化交叉编译）与 cargo-zigbuild（用 Zig 当链接器）能大幅简化。', '', '工具链', '', 394 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '交叉编译 target');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'edition 版本差异', '四年一版的语言方言', 'edition 是兼容性机制：2015（初始）、2018（模块改革、async/await）、2021（闭包按字段捕获、数组 IntoIterator）、2024（gen 块、unsafe_op_in_unsafe_fn、更严 static mut 规则）。

关键承诺：不同 edition 的 crate 可以互相依赖——edition 只影响当前 crate 的语法解析，不影响 ABI 与互操作，升级可逐 crate 渐进进行。

迁移用 cargo fix --edition 自动改写大部分不兼容语法。新项目 cargo new 默认最新 edition；老项目不升级也能永远编译。', '', '工程', '', 395 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'edition 版本差异');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'MSRV 最小支持版本', 'rust-version 声明兼容底线', 'rust-version = "1.70" 声明 crate 能编译的最低 Rust 版本，即 MSRV。Cargo 1.56+ 支持该字段，版本不满足时给出清晰报错而非莫名编译失败。

声明即承诺：CI 应加一个 MSRV 任务（用 rustup 装该版本跑 cargo check/test），否则声明会腐烂。依赖也可能抬升你的实际 MSRV——锁依赖时注意它们的 rust-version。

升不升 MSRV 是发布策略问题：跟随最新版能用上新特性，抬高底线会抛弃老用户（Linux 发行版、保守企业环境）。社区惯例是升 MSRV 算 minor 变更即可接受。', '', '工程', '', 396 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'MSRV 最小支持版本');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '二进制瘦身', 'strip、panic=abort 与 opt-level=z', 'Rust 默认 release 二进制偏大（含调试符号与 unwinding 表）。三板斧写进 [profile.release]：strip = "symbols" 去符号表、panic = "abort" 去掉 unwinding 代码（代价是不能 catch_unwind）、opt-level = "z" 体积优先优化。

进一步：lto = true 去重跨 crate 代码、codegen-units = 1 让优化器看到全图。

最后手段是 UPX 压缩可执行文件（运行时自解压），体积再减近一半，但增加启动耗时且易触发杀软误报，发布场景谨慎使用。', '', '工具链', '', 397 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '二进制瘦身');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '编译速度优化', '增量、mold 链接器与 sccache', '编译慢的排查起点：cargo build --timings 生成 HTML 报告找出瓶颈 crate。最常见元凶是巨型依赖树、proc-macro 密集（serde derive 等）、单 crate 过大。

立竿见影：换链接器（Linux 用 mold、lld 居中）——链接常占编译时间三成；sccache 做编译缓存，CI 与大团队收益巨大；dev 档保持默认的高 codegen-units。

结构性优化：拆 workspace 让改动局部化、cargo check 代替 build 快速验证、砍掉用不到的依赖特性。增量编译 dev 默认开启，不要关。', '', '工具链', '', 398 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '编译速度优化');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'unsafe 五大能力', 'unsafe 块解锁的五件事', 'unsafe 块精确解锁五种能力：解引用裸指针、调用 unsafe 函数、读取或修改可变静态变量（static mut）、实现 unsafe trait、访问 union 的字段。除此之外与普通代码无异——借用检查、类型检查全部照常。

unsafe 不是「关闭安全检查」，而是「程序员向编译器担保这五件事的正确性」。块应缩到最小：能一行不三行，把不变量论证写在 SAFETY 注释里。

五大能力的共同点是「编译器无法自动验证」，而非「一定危险」。std 内部大量使用 unsafe（Vec、String、切片），但都被封装成安全 API——这是 Rust unsafe 哲学的范本。', 'fn main() {
    // 能力 1：解引用裸指针
    let x = 42;
    let raw = &x as *const i32;
    unsafe {
        println!("解引用裸指针: {}", *raw);
    }

    // 能力 2：调用 unsafe 函数
    unsafe fn shout(n: i32) -> i32 {
        n * 10
    }
    unsafe {
        println!("调用 unsafe fn: {}", shout(5));
    }

    // 能力 5：访问 union 字段
    union Bits {
        i: i32,
        f: f32,
    }
    let u = Bits { i: 1_065_353_216 };
    unsafe {
        println!("union 按 f32 读: {}", u.f);
    }

    // 能力 3(static mut) 与能力 4(unsafe trait) 见单独条目
}', '工程', '', 399 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'unsafe 五大能力');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '裸指针解引用', '*const 与 *mut 的正确打开方式', '裸指针通过 as 从引用创建：let p = &x as *const i32。创建、传递、比较都是 safe 的，解引用 *p 才需要 unsafe 块——因为编译器无法保证指针仍然有效。

指针的有效性责任全在程序员：不能悬空（指向已释放内存）、不能越界、mut 指针写入时不能有活跃的其他引用、要满足对齐要求。违反任何一条即 UB，即使「看起来能跑」。

常用方法：offset/add/sub 算术、read/write 读写、as_ref() 转回 Option<&T>（安全侧检查非空）。实践中裸指针主要用于 FFI、数据结构内部实现，业务代码几乎不该出现。', 'fn main() {
    let mut x = 10i32;
    let raw: *mut i32 = &mut x;

    unsafe {
        *raw += 5;
        println!("通过裸指针读到: {}", *raw);
    }

    println!("x 现在是: {}", x);

    let null_ptr: *const i32 = std::ptr::null();
    println!("空指针 is_null: {}", null_ptr.is_null());
    unsafe {
        assert!(null_ptr.as_ref().is_none()); // as_ref 是 unsafe：需保证指针有效或为 null
    }
}', '工程', '', 400 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '裸指针解引用');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'unsafe fn 与安全抽象', '危险封装成安全接口的艺术', 'unsafe fn 声明「调用者必须满足某些条件否则 UB」的函数，调用点必须包 unsafe 块。2024 edition 起函数体内做危险操作同样需显式 unsafe 块。

黄金模式是安全抽象：内部用 unsafe 实现，对外暴露 safe API，由实现者担保「无论调用者怎么用这个 safe 接口都不可能 UB」。Vec 的 push、split_at_mut 都是范本。

写 unsafe fn 必须在文档里写 # Safety 段，逐条列出调用者需保证的前置条件。审核 unsafe 代码就是审核这些条件是否被每个调用点满足。', 'unsafe fn divide_unchecked(a: i32, b: i32) -> i32 {
    a / b
}

fn safe_divide(a: i32, b: i32) -> Option<i32> {
    if b == 0 {
        None
    } else {
        Some(unsafe { divide_unchecked(a, b) })
    }
}

fn main() {
    println!("{:?}", safe_divide(84, 2));
    println!("{:?}", safe_divide(1, 0));
    println!("unsafe 被封装在安全接口内");
}', '工程', '', 401 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'unsafe fn 与安全抽象');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'static mut 静态可变', '能不用就不用，用就有规则', 'static mut 声明进程级可变全局变量，读写必须 unsafe——它绕过借用检查，多线程同时访问即数据竞争（UB），是五大能力中最危险的。

现代替代方案几乎总是更好：计数用 AtomicU32/AtomicUsize；复杂数据用 Mutex/RwLock 包进 static（配 LazyLock 延迟初始化）；只初始化一次的场景 OnceLock 完美胜任。

2024 edition 起对 static mut 取引用（static_mut_refs）默认拒绝编译，addr_of_mut!/addr_of! 是合规的取地址方式。老代码见到 static mut，第一反应应是重构掉。', 'static mut COUNTER: u32 = 0;

fn main() {
    unsafe {
        let p = std::ptr::addr_of_mut!(COUNTER);
        *p += 1;
        *p += 41;
        println!("counter = {}", *std::ptr::addr_of!(COUNTER));
    }

    use std::sync::atomic::{AtomicU32, Ordering};
    static SAFE: AtomicU32 = AtomicU32::new(0);
    SAFE.fetch_add(42, Ordering::Relaxed);
    println!("原子版本: {}", SAFE.load(Ordering::Relaxed));
    println!("真实项目请用原子类型或 Mutex 替代 static mut");
}', '工程', '', 402 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'static mut 静态可变');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'unsafe trait 实现', 'Send 与 Sync 背后的契约', 'unsafe trait 表示「实现这个 trait 需要满足编译器无法验证的契约」。标准库里 Send 和 Sync 就是 unsafe trait：实现者担保跨线程传递/共享的安全性，编译器信任这个担保。

写 unsafe impl 时，你就在为整个类型系统的安全背书：给非线程安全类型错误地 impl Send，用户代码将能合法地制造数据竞争——锅在实现者。

自定义场景：为 FFI 包装类型声明线程安全性、为自定义同步原语实现契约。方法本身可以不是 unsafe（如 Send 没有任何方法），unsafe 标在 impl 的担保行为上。', 'use std::sync::atomic::{AtomicUsize, Ordering};

unsafe trait AtomicLike: Send + Sync {
    fn load_relaxed(&self) -> usize;
}

struct Counter(AtomicUsize);

// SAFETY: 内部只有原子类型，跨线程访问安全
unsafe impl AtomicLike for Counter {
    fn load_relaxed(&self) -> usize {
        self.0.load(Ordering::Relaxed)
    }
}

fn main() {
    let c = Counter(AtomicUsize::new(7));
    println!("load: {}", AtomicLike::load_relaxed(&c));
    println!("unsafe trait 的担保由实现者书写");
}', '工程', '', 403 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'unsafe trait 实现');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'union 联合体', 'C 风格内存重叠的合法形式', 'union 让多个字段共享同一块内存（大小取最大字段、对齐取最严字段）。写入一个字段后读取另一个，得到的是按目标类型重新解释的字节——读字段必须 unsafe，因为编译器不知道哪个字段是「活的」。

字段限制：必须是 Copy 类型或包 ManuallyDrop（防止 Drop 语义歧义）。没有「当前活跃字段」的运行时标记——这正是它与 enum 的本质区别。

主战场是 FFI：C 的 union、硬件寄存器、某些协议的类型双关。纯 Rust 代码里需要「多类型之一」请用 enum（带判别符、编译器检查），union 几乎不该出现。', 'union IntOrFloat {
    i: i32,
    f: f32,
}

fn main() {
    let u = IntOrFloat { i: 1_065_353_216 };
    unsafe {
        println!("按 i32 读: {}", u.i);
        println!("按 f32 重解释: {}", u.f);
    }

    let v = IntOrFloat { f: 1.0 };
    unsafe {
        println!("1.0f32 的位模式: {}", v.i);
    }
    println!("union 不做任何运行时检查");
}', '工程', '', 404 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'union 联合体');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'unsafe 边界设计', '把危险关进最小的笼子', 'unsafe 工程的第一原则：最小化 unsafe 块并外层包 safe API。审核面越小，正确性论证越可行。std 的 Vec 是教科书：unsafe 全在内部指针操作上，用户只见 safe 方法。

每个 unsafe 块配 SAFETY 注释：写明依赖哪些不变量（指针非空、长度正确、无数据竞争）、这些不变量由谁在哪保证。没有注释的 unsafe 等于没有说明书的危险化学品。

验证工具链：Miri 跑测试查 UB、cargo-geiger 统计依赖树 unsafe 用量、code review 对 unsafe 块提高审查等级。新贡献者提交的 unsafe 应当默认拒绝，除非论证充分。', '', '工程', '', 405 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'unsafe 边界设计');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'FFI extern C', '与 C 世界互操作的最小单元', 'extern "C" fn 定义使用 C 调用约定的函数（可被 C 调用）；extern 块声明要链接的外部 C 符号（2024 edition 起需写 unsafe extern）。

#[no_mangle] pub extern "C" fn 是导出三件套：no_mangle 阻止符号名修饰，让 C 链接器按原名找到。类型映射用 core::ffi：c_int、c_char、c_void 等，指针用 *const/*mut。

内存与所有权必须人工约定：谁分配谁释放。调用外部函数一律 unsafe——C 不检查契约；字符串要过 CString/CStr，不能传含 0 字节的 str。', 'extern "C" fn add(a: i32, b: i32) -> i32 {
    a + b
}

#[no_mangle]
pub extern "C" fn rust_multiply(a: i32, b: i32) -> i32 {
    a * b
}

fn main() {
    let f: extern "C" fn(i32, i32) -> i32 = add;
    println!("函数指针调用: {}", f(2, 3));
    println!("no_mangle 导出: {}", rust_multiply(6, 7));
    println!("C ABI 稳定，可被 C/C++ 直接链接");
}', '工程', '', 406 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'FFI extern C');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'bindgen 绑定生成', '从 C 头文件自动产 FFI', '手写大型 C 库的绑定（几百个函数与结构体）不现实。bindgen 解析 C 头文件，自动生成 Rust 的 extern 声明、类型与常量——通常由 build.rs 驱动，输出到 OUT_DIR 再 include!。

配置要点：allowlist 限定生成范围（否则把系统头文件全卷进来）、blocklist 排除冲突项。生成代码放在 -sys 命名的 crate（如 libgit2-sys）是生态惯例。

反向需求（把 Rust 库给 C 用）对应 cbindgen：扫描 #[no_mangle] extern 函数生成 .h 头文件。两者构成 Rust 与 C 双向桥接的标准基建。', '', '工程', '', 407 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'bindgen 绑定生成');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'Miri 检测 UB', 'unsafe 代码的试金石', 'Miri 是 nightly 的 Rust 解释器（rustup +nightly component add miri），解释执行 MIR 检测未定义行为：越界访问、悬垂指针、未初始化内存读取、违反 &mut 唯一性的别名违规、数据竞争。

用法：cargo +nightly miri run、cargo +nightly miri test。解释执行慢百倍以上，但能抓到普通测试「碰巧没炸」、Release 模式才爆炸的深层 UB。

写了 unsafe 就应过 Miri，这是社区公认的验收线。局限：不支持所有系统调用与 FFI，并发检测基于调度枚举而非真实并行。', '', '工具链', '', 408 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'Miri 检测 UB');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', '内联汇编 asm!', '稳定版的最后一根撬棍', 'std::arch::asm!（1.59 稳定）嵌入汇编：asm!("nop") 最简单；in(reg) 绑定输入、out(reg) 拿输出、lateout 区分提前写入；options(pure, nomem) 声明无副作用换取优化空间。

汇编会严重阻碍优化（编译器保守对待），且完全平台相关（x86_64 与 aarch64 语法两码事）。能用 intrinsics、原子操作、标准库解决就不要写汇编。

正当场景：读取 CPU 时间戳（rdtsc）、特权指令、操作系统内核开发、极限优化的热循环。业务代码出现 asm! 几乎总是设计失误的信号。', '', '工程', '', 409 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = '内联汇编 asm!');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'basics', 'SIMD 向量指令', '一条指令处理八个数', 'SIMD（单指令多数据）用 128/256/512 位宽寄存器并行处理多元素。三条路线：编译器自动向量化（永远先试）；std::arch intrinsics（稳定但 unsafe 且绑架构）；std::simd（可移植，仍在 nightly）。

用 intrinsics 要做特性检测：编译期 #[cfg(target_feature = "avx2")] 或运行时 is_x86_feature_detected! 分派，否则老 CPU 上非法指令崩溃。

经验：先自动向量化加 benchmark；不够上 std::simd；极致场景（编解码、密码学）才手写 intrinsics。', '', '标准库', '', 410 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'basics' AND title = 'SIMD 向量指令');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum Router 嵌套 nest', 'nest 把子路由挂到路径前缀下', 'Router::nest("/api", sub) 把子 Router 的全部路由挂到前缀下：子路由写 /users，实际匹配 /api/users。nest 只影响路径匹配，不改变状态与中间件归属。

子 Router 可以继续 nest 形成多级结构；子 Router 自己的 fallback 只作用于该前缀下的未匹配路径（axum 0.7 起生效）。

注意子 Router 的 state 类型要与父级一致；想复用一批 handler 又不加前缀时，应该用 merge 而不是 nest。', '// 本地运行: cargo add axum tokio --features tokio/full
use axum::{routing::get, Router};

async fn index() -> &''static str { "api root" }
async fn users() -> &''static str { "user list" }
async fn user_detail() -> &''static str { "user 42" }

#[tokio::main]
async fn main() {
    let api = Router::new()
        .route("/", get(index))
        .route("/users", get(users))
        .route("/users/{id}", get(user_detail));

    let app = Router::new().nest("/api", api);

    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    println!("listening on http://127.0.0.1:3000");
    axum::serve(listener, app).await.unwrap();
}', 'Web', '', 11 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum Router 嵌套 nest');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum 路由合并 merge', 'merge 平铺合并多个 Router', 'Router::merge 把两个路由表平铺合并，路径原样保留、不加前缀。常用于组合按模块拆分的多个 Router（user_routes、order_routes），以及接入第三方 Router（如 Swagger UI、健康检查组件）。

同一路径同一方法在两边都注册会直接 panic，合并前先规划好路径空间；整个 Router 也只能保留一个 fallback。

经验法则：对外有统一前缀（/api/v1）用 nest，内部模块化组装用 merge，两者可以混用。', '', 'Web', '', 12 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum 路由合并 merge');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum State 共享状态', 'with_state 注入全局共享状态', 'Router::with_state(state) 注入全局状态，handler 用 State<AppState> 提取。要求状态实现 Clone，axum 内部按引用共享，clone 只是 Arc 计数加一。

典型 AppState 装数据库连接池（sqlx::PgPool）、Redis 客户端、配置结构等；这些类型自身已是 Arc 包装，可直接放进结构体。

State 是 FromRequestParts 型提取器，参数位置任意但惯例放最前；请求级的临时数据（如已认证用户）用 Extension 而不是 State。', '// 本地运行: cargo add axum tokio --features tokio/full
use axum::{extract::State, routing::get, Router};
use std::sync::{atomic::{AtomicU64, Ordering}, Arc};

#[derive(Clone)]
struct AppState { counter: Arc<AtomicU64> }

async fn count(State(state): State<AppState>) -> String {
    let n = state.counter.fetch_add(1, Ordering::SeqCst) + 1;
    format!("第 {} 次访问", n)
}

#[tokio::main]
async fn main() {
    let state = AppState { counter: Arc::new(AtomicU64::new(0)) };
    let app = Router::new().route("/count", get(count)).with_state(state);
    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    axum::serve(listener, app).await.unwrap();
}', 'Web', '', 13 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum State 共享状态');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum Arc 共享数据', '多线程下共享数据的正确姿势', 'axum 在多线程 tokio 运行时下并发执行 handler，共享状态必须 Send + Sync + Clone，所以几乎总是 Arc<T>：只读数据直接 Arc<Config>。

可变共享用 Arc<tokio::sync::Mutex<T>>（锁守卫可跨 await）或 Arc<std::sync::Mutex<T>>（临界区极短、不跨 await 时更快）；纯计数用 AtomicU64 无锁最省。

sqlx::PgPool、redis::Client、reqwest::Client 内部已实现共享语义，Clone 即共享，不要再手动包一层 Arc。', '', '异步', '', 14 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum Arc 共享数据');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum 提取器执行顺序', '参数从左到右，body 型只能最后一个', 'handler 的参数从左到右依次提取，任一失败立即返回对应 rejection（400/415/422），后面的提取器不再执行。

关键规则：除最后一个参数外，其余提取器必须实现 FromRequestParts（只读 parts 不碰 body）；最后一个实现 FromRequest，可以消费 body（Json、Form、String、Bytes、Multipart）。

把 Json 放在 Query 前面会编译报错，报错信息里的 trait bound（FromRequestParts is not satisfied）就是在提示顺序问题。', '// 本地运行: cargo add axum tokio serde --features tokio/full,serde/derive
use axum::{extract::{Path, Query, State}, routing::get, Router};
use serde::Deserialize;

#[derive(Deserialize)]
struct Pager { page: Option<u32> }

async fn handler(
    State(name): State<String>,   // 1. 先取状态
    Path(id): Path<u64>,          // 2. 再解析路径
    Query(p): Query<Pager>,       // 3. 再解析查询串
) -> String {
    format!("state={}, id={}, page={:?}", name, id, p.page)
}

#[tokio::main]
async fn main() {
    let app = Router::new()
        .route("/u/{id}", get(handler))
        .with_state("demo".to_string());
    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    axum::serve(listener, app).await.unwrap();
}', 'Web', '', 15 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum 提取器执行顺序');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum Json 提取与响应', 'Json 提取请求体并序列化响应', 'Json<T> 提取器读取整个 body 并用 serde_json 反序列化，要求 Content-Type 为 application/json 否则 415；解析失败按类型返回 400 或 422（JsonRejection 细分缺字段、类型错误等）。

响应侧返回 Json(data) 自动序列化并设置 content-type: application/json，T 只需实现 serde::Serialize。

body 默认受 DefaultBodyLimit 2MB 限制；Json 是消费 body 的提取器，必须放在 handler 参数的最后一位。', '// 本地运行: cargo add axum tokio serde --features tokio/full,serde/derive
use axum::{routing::post, Json, Router};
use serde::{Deserialize, Serialize};

#[derive(Deserialize)]
struct CreateUser { name: String, age: u8 }

#[derive(Serialize)]
struct UserReply { id: u64, name: String }

async fn create(Json(input): Json<CreateUser>) -> Json<UserReply> {
    Json(UserReply { id: 1, name: input.name })
}

#[tokio::main]
async fn main() {
    let app = Router::new().route("/users", post(create));
    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    axum::serve(listener, app).await.unwrap();
}', 'Web', '', 16 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum Json 提取与响应');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum Form 表单处理', '解析 urlencoded 表单提交', 'Form<T> 解析 application/x-www-form-urlencoded 编码（内部用 serde_urlencoded），HTML 的 form 标签默认提交就是这个格式；它消费 body，必须放参数最后。

字段类型自动从字符串解析（u32、bool、Option 等），解析失败返回 400（FormRejection）。

文件上传或二进制内容不能用 Form，要用 multipart/form-data 配 Multipart 提取器；GET 请求的查询串则用 Query，三者分工明确。', '', 'Web', '', 17 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum Form 表单处理');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum Query 查询参数', '查询串映射到强类型结构体', 'Query<T> 用 serde_urlencoded 解析 URL 查询串：?q=rust&page=2 映射到结构体字段，数字自动转型，Option<T> 表示可缺省。

缺少必填字段或类型错误返回 400（QueryRejection），可换 Result<Query<T>, QueryRejection> 自定义错误响应。

重复键（?tag=a&tag=b）标准 Query 不支持 Vec，需换 axum_extra::extract::Query（基于 serde_html_form）；复杂嵌套参数建议改 POST + Json。', '// 本地运行: cargo add axum tokio serde --features tokio/full,serde/derive
use axum::{extract::Query, routing::get, Router};
use serde::Deserialize;

#[derive(Deserialize)]
struct Search {
    q: String,
    page: Option<u32>,
    size: Option<u32>,
}

async fn search(Query(s): Query<Search>) -> String {
    format!("关键词={} 页={} 每页={}",
        s.q, s.page.unwrap_or(1), s.size.unwrap_or(20))
}

#[tokio::main]
async fn main() {
    let app = Router::new().route("/search", get(search));
    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    axum::serve(listener, app).await.unwrap();
}', 'Web', '', 18 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum Query 查询参数');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum Path 路径参数', '路径参数提取与类型转换', 'Path<T> 提取路径参数：单参数写 Path<u64>，多参数用元组 Path<(u64, String)>、结构体或 HashMap<String, String>。

路径段必须能解析成声明的类型：/users/abc 配 Path<u64> 返回 400（PathRejection），所以 ID 类型要在路由层就想清楚。

Path 属于 parts 型提取器，不消费 body，可与 Json 等任意组合；通配段 {*rest} 提取剩余全部路径。', '', 'Web', '', 19 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum Path 路径参数');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum 请求头提取', 'HeaderMap 与强类型头部提取', 'HeaderMap 提取器拿到全部请求头，适合遍历或键不固定的场景；取单个头用 headers.get(http::header::AUTHORIZATION)，HeaderValue 转字符串要处理 to_str 的失败。

强类型方案是 axum_extra::TypedHeader 加 headers crate：TypedHeader<Authorization<Bearer>>、TypedHeader<UserAgent> 自动解析并校验格式。

自定义认证头建议封装成 FromRequestParts 提取器，handler 签名直接声明用户类型，鉴权逻辑从业务代码里消失。', '', 'Web', '', 20 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum 请求头提取');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum 自定义提取器 FromRequest', '实现 FromRequest 定制提取逻辑', '自定义提取器两条路：FromRequestParts（读 headers/uri/extensions，不消费 body，可与其他提取器并存）和 FromRequest（消费 body，只能放最后）。

关联类型 Rejection: IntoResponse 决定提取失败返回什么；实现里通过 parts.headers、parts.extensions 取数据，还能拿到 state 参数查缓存。

最典型应用是认证：从 Authorization 解析出 CurrentUser，handler 直接声明 user: CurrentUser，未认证请求根本进不了 handler。', '// 本地运行: cargo add axum tokio --features tokio/full
use axum::{
    extract::FromRequestParts,
    http::{request::Parts, StatusCode},
    routing::get, Router,
};

struct CurrentUser(String);

impl<S: Send + Sync> FromRequestParts<S> for CurrentUser {
    type Rejection = StatusCode;

    async fn from_request_parts(parts: &mut Parts, _state: &S) -> Result<Self, Self::Rejection> {
        let auth = parts.headers.get("authorization")
            .and_then(|v| v.to_str().ok())
            .ok_or(StatusCode::UNAUTHORIZED)?;
        Ok(CurrentUser(auth.trim_start_matches("Bearer ").to_string()))
    }
}

async fn me(user: CurrentUser) -> String {
    format!("当前令牌: {}", user.0)
}

#[tokio::main]
async fn main() {
    let app = Router::new().route("/me", get(me));
    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    axum::serve(listener, app).await.unwrap();
}', 'Web', '', 21 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum 自定义提取器 FromRequest');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum 中间件 from_fn', '函数式中间件拦截请求响应', 'middleware::from_fn 接受一个 async 函数 fn(Request, Next) -> Response：next.run(req).await 放行请求，前后可插入计时、日志、鉴权、改写响应头。

Router::layer 全局生效，route_layer 只作用于已注册的路由，nest 的子 Router 也可各自挂载。

多个中间件是洋葱模型：后注册的先执行请求阶段、后执行响应阶段；需要访问应用状态时用 from_fn_with_state。', '// 本地运行: cargo add axum tokio --features tokio/full
use axum::{
    extract::Request,
    middleware::{self, Next},
    response::Response, routing::get, Router,
};
use std::time::Instant;

async fn log_time(req: Request, next: Next) -> Response {
    let start = Instant::now();
    let path = req.uri().path().to_string();
    let resp = next.run(req).await;
    println!("{} 耗时 {:?} 状态 {}", path, start.elapsed(), resp.status());
    resp
}

#[tokio::main]
async fn main() {
    let app = Router::new()
        .route("/hello", get(|| async { "hello" }))
        .layer(middleware::from_fn(log_time));
    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    axum::serve(listener, app).await.unwrap();
}', 'Web', '', 22 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum 中间件 from_fn');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum 中间件共享状态', 'from_fn_with_state 注入状态', '中间件要访问数据库或配置时，用 middleware::from_fn_with_state(state.clone(), auth_fn)，中间件函数第一个参数即可声明 State<AppState>。

典型鉴权中间件流程：从 header 取 token、查 Redis 或 DB 验证、把用户信息塞进 request.extensions_mut().insert(user)，handler 用 Extension<User> 取出。

注意它注入的 state 与 Router::with_state 相互独立，两边要传同一个实例；0.7 起 Next 不再带泛型参数。', '', 'Web', '', 23 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum 中间件共享状态');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum fallback 404 处理', 'fallback 统一接管 404', 'Router::fallback(handler) 处理所有未匹配路径，默认是空 body 的 404；换成自定义 handler 可返回统一 JSON 错误结构，与业务错误格式一致。

fallback 里照样能用 State、HeaderMap 等提取器；nest 的子 Router 拥有自己的 fallback，只兜该前缀下的路径。

axum 0.8 新增 method_not_allowed_fallback：路径存在但方法不对时返回自定义 405，两者配合可完全接管错误响应。', '// 本地运行: cargo add axum tokio serde_json --features tokio/full
use axum::{http::StatusCode, response::IntoResponse, routing::get, Json, Router};
use serde_json::json;

async fn not_found() -> impl IntoResponse {
    (StatusCode::NOT_FOUND, Json(json!({ "code": 404, "msg": "接口不存在" })))
}

#[tokio::main]
async fn main() {
    let app = Router::new()
        .route("/", get(|| async { "home" }))
        .fallback(not_found);
    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    axum::serve(listener, app).await.unwrap();
}', 'Web', '', 24 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum fallback 404 处理');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum 自定义错误响应', '实现 IntoResponse 统一错误格式', '把业务错误收敛成一个 AppError（用 thiserror 定义），为它实现 IntoResponse：内部按错误类别映射 StatusCode 并输出统一 JSON（code/msg/trace_id）。

handler 返回 Result<impl IntoResponse, AppError>，用 ? 直接传播；为 sqlx::Error 等底层错误实现 From 自动转换，错误处理集中在边界。

切记不要把内部细节（SQL 语句、堆栈）返回给客户端：日志里记详细、响应给模糊，这是安全基线。', '// 本地运行: cargo add axum tokio serde_json --features tokio/full
use axum::{
    http::StatusCode,
    response::{IntoResponse, Response},
    routing::get, Json, Router,
};
use serde_json::json;

struct AppError(String);

impl IntoResponse for AppError {
    fn into_response(self) -> Response {
        let body = Json(json!({ "code": 500, "msg": self.0 }));
        (StatusCode::INTERNAL_SERVER_ERROR, body).into_response()
    }
}

async fn fail() -> Result<&''static str, AppError> {
    Err(AppError("数据库连接失败".into()))
}

#[tokio::main]
async fn main() {
    let app = Router::new().route("/fail", get(fail));
    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    axum::serve(listener, app).await.unwrap();
}', 'Web', '', 25 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum 自定义错误响应');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum SSE 流式推送', 'Sse 包装 Stream 实现服务端推送', 'axum::response::sse::Sse 包装 Stream<Item=Result<Event, E>>，响应 text/event-stream 逐条推送；Event 支持 data/event/id/retry 字段。

keep_alive(KeepAlive::default()) 定期发注释行心跳，防止 Nginx 等代理因静默断连。

数据源常用 tokio::sync::broadcast（配 tokio-stream 的 BroadcastStream）或 futures::stream::unfold 生成；浏览器 EventSource 断线自动重连。', '// 本地运行: cargo add axum tokio futures --features tokio/full
use axum::{response::sse::{Event, KeepAlive, Sse}, routing::get, Router};
use futures::stream::{self, Stream};
use std::{convert::Infallible, time::Duration};

async fn sse_handler() -> Sse<impl Stream<Item = Result<Event, Infallible>>> {
    let stream = stream::unfold(0u64, |n| async move {
        tokio::time::sleep(Duration::from_secs(1)).await;
        let ev = Event::default().event("tick").data(format!("第 {} 秒", n));
        Some((Ok(ev), n + 1))
    });
    Sse::new(stream).keep_alive(KeepAlive::default())
}

#[tokio::main]
async fn main() {
    let app = Router::new().route("/sse", get(sse_handler));
    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    axum::serve(listener, app).await.unwrap();
}', '网络', '', 26 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum SSE 流式推送');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum WebSocket 实战', 'WebSocketUpgrade 升级与收发', '开启 feature ws 后用 WebSocketUpgrade 提取器完成协议升级，on_upgrade 回调里拿到 WebSocket 句柄。

循环 socket.recv() 收 Message（Text/Binary/Ping/Pong/Close），socket.send() 回消息；0.8 里 Text 载荷是 Utf8Bytes，String 调 .into() 转换。

生产要点：配合 tokio::sync::broadcast 做群聊分发、定期 Ping 保活、发送失败即退出循环清理连接；鉴权放在 Upgrade 之前的提取器里完成。', '// 本地运行: cargo add axum --features ws && cargo add tokio --features full
use axum::{
    extract::ws::{Message, WebSocket, WebSocketUpgrade},
    response::Response, routing::get, Router,
};

async fn ws_handler(ws: WebSocketUpgrade) -> Response {
    ws.on_upgrade(handle_socket)
}

async fn handle_socket(mut socket: WebSocket) {
    while let Some(Ok(msg)) = socket.recv().await {
        if let Message::Text(text) = msg {
            let reply = format!("服务器回显: {}", text);
            if socket.send(Message::Text(reply.into())).await.is_err() {
                break;
            }
        }
    }
    println!("连接关闭");
}

#[tokio::main]
async fn main() {
    let app = Router::new().route("/ws", get(ws_handler));
    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    axum::serve(listener, app).await.unwrap();
}', '网络', '', 27 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum WebSocket 实战');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum multipart 文件上传', 'Multipart 逐字段解析上传', '开启 feature multipart 后，Multipart 提取器按 boundary 逐段解析：next_field() 循环取字段，field.name()、file_name() 读元信息，bytes()/text() 读内容。

大文件别用 bytes() 全量读进内存，用 field.chunk() 流式写入 tokio::fs::File，边收边落盘。

默认 body 上限 2MB，上传场景务必加 DefaultBodyLimit::max(...) 调大；多文件就是多个字段，逐一循环处理即可。', '// 本地运行: cargo add axum --features multipart && cargo add tokio --features full
use axum::{extract::{DefaultBodyLimit, Multipart}, routing::post, Router};

async fn upload(mut form: Multipart) -> String {
    let mut out = String::new();
    while let Ok(Some(field)) = form.next_field().await {
        let name = field.name().unwrap_or("unknown").to_string();
        let filename = field.file_name().map(|s| s.to_string());
        let size = field.bytes().await.map(|b| b.len()).unwrap_or(0);
        out.push_str(&format!("字段 {} 文件名 {:?} 大小 {}B; ", name, filename, size));
    }
    out
}

#[tokio::main]
async fn main() {
    let app = Router::new()
        .route("/upload", post(upload))
        .layer(DefaultBodyLimit::max(10 * 1024 * 1024));
    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    axum::serve(listener, app).await.unwrap();
}', 'Web', '', 28 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum multipart 文件上传');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum 静态文件服务', 'ServeDir 托管前端静态资源', 'tower-http 的 fs feature 提供 ServeDir/ServeFile：nest_service("/static", ServeDir::new("static")) 把目录挂到前缀下。

ServeDir 自带 Range、条件请求支持；not_found_service 可自定义 404 页；SPA 应用常见做法是 fallback_service(ServeDir::new("dist")) 兜底前端路由。

缓存策略用 SetResponseHeaderLayer 加 Cache-Control；与动态路由混部时注意静态前缀不要与 API 路径重叠。', '// 本地运行: cargo add axum tokio tower-http --features tokio/full,tower-http/fs
use axum::Router;
use tower_http::services::ServeDir;

#[tokio::main]
async fn main() {
    // 先在当前目录创建 static/index.html
    let app = Router::new()
        .nest_service("/static", ServeDir::new("static"))
        .fallback(axum::routing::get(|| async { "动态 404" }));
    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    axum::serve(listener, app).await.unwrap();
}', 'Web', '', 29 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum 静态文件服务');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum 优雅关闭', '收到信号后等存量请求完成', 'axum::serve(...).with_graceful_shutdown(fut) 在 future 完成后停止接受新连接，并等待进行中的请求处理完再退出进程。

fut 通常监听 tokio::signal::ctrl_c()，生产环境还要监听 Unix 的 SIGTERM（signal::unix::signal(SignalKind::terminate())），用 tokio::select! 二选一。

K8s 滚动更新先发 SIGTERM，不处理就会截断在途请求；等待没有上限，超长任务要配合 preStop 钩子或自行加超时强制退出。', '// 本地运行: cargo add axum tokio --features tokio/full
use axum::{routing::get, Router};

async fn shutdown_signal() {
    tokio::signal::ctrl_c().await.expect("监听 Ctrl+C 失败");
    println!("收到退出信号，等待存量请求处理完...");
}

#[tokio::main]
async fn main() {
    let app = Router::new().route("/", get(|| async { "ok" }));
    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    axum::serve(listener, app)
        .with_graceful_shutdown(shutdown_signal())
        .await
        .unwrap();
    println!("服务已退出");
}', 'Web', '', 30 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum 优雅关闭');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum 请求超时 TimeoutLayer', '超时自动返回 408', 'tower-http 的 timeout feature 提供 TimeoutLayer::new(Duration)：超时未完成直接返回 408 Request Timeout，handler 的 future 被 drop 取消。

挂在全局 layer 保护所有接口；导出报表等慢接口应单独放宽，做法是拆两个 Router 分别挂不同超时再 merge。

超时被 drop 意味着 handler 里的 DB 事务、锁都会随 future 取消而释放，但已发出的副作用不会回滚，写接口要设计幂等。', '// 本地运行: cargo add axum tokio tower-http --features tokio/full,tower-http/timeout
use axum::{routing::get, Router};
use std::time::Duration;
use tower_http::timeout::TimeoutLayer;

async fn slow() -> &''static str {
    tokio::time::sleep(Duration::from_secs(5)).await;
    "太慢了"
}

#[tokio::main]
async fn main() {
    let app = Router::new()
        .route("/slow", get(slow))
        .layer(TimeoutLayer::new(Duration::from_secs(2))); // 2 秒后返回 408
    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    axum::serve(listener, app).await.unwrap();
}', 'Web', '', 31 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum 请求超时 TimeoutLayer');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum 响应压缩 CompressionLayer', '按 Accept-Encoding 自动压缩', 'tower-http 的 compression feature：CompressionLayer::new() 按客户端 Accept-Encoding 自动选择 gzip/br/zstd/deflate，handler 完全无感。

compress_when 可自定义条件：小于 1KB 不压、只压 text/json 类型，避免小响应越压越大、二进制重复压缩。

SSE、WebSocket 等流式端点不要压缩（缓冲会破坏实时性），把 layer 只挂在需要的子路由上；算法按 feature 开启，如 compression-gzip。', '', 'Web', '', 32 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum 响应压缩 CompressionLayer');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum TraceLayer 访问日志', '请求日志与 tracing 打通', 'TraceLayer::new_for_http() 为每个请求创建 tracing span，记录 method/path/状态码/延迟，输出走 tracing 事件体系，格式由 subscriber 决定。

make_span_with、on_response、on_failure 可定制级别与字段（比如 5xx 记 ERROR）；配合 tracing_subscriber::fmt 与 EnvFilter 按 RUST_LOG 环境变量过滤。

它替代手写访问日志中间件，且与整个 tower 生态（tonic、hyper 服务）通用。', '// 本地运行: cargo add axum tokio tower-http tracing tracing-subscriber --features tokio/full,tower-http/trace
use axum::{routing::get, Router};
use tower_http::trace::TraceLayer;

#[tokio::main]
async fn main() {
    tracing_subscriber::fmt()
        .with_max_level(tracing::Level::DEBUG)
        .init();

    let app = Router::new()
        .route("/", get(|| async { "ok" }))
        .layer(TraceLayer::new_for_http());

    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    tracing::info!("listening on 3000");
    axum::serve(listener, app).await.unwrap();
}', 'Web', '', 33 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum TraceLayer 访问日志');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum 项目分层结构', 'handler/service/repo 三层拆分', '推荐三层：handler/ 只做参数提取与响应组装（薄控制器），service/ 承载业务规则（纯 Rust 类型，可脱离 HTTP 单测），repo/ 封装 sqlx 查询。

AppState 持有 PgPool 与各 service 句柄，通过 State 注入；按领域垂直分模块（user/{handler,service,repo}.rs）优于按层横切的大文件。

错误用 thiserror 在每层定义、handler 边界统一 IntoResponse；配置集中 config.rs 从环境变量加载，main.rs 只负责组装。', '', 'Web', '', 34 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum 项目分层结构');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum route_layer 路由组中间件', '只作用于已注册路由的中间件', 'route_layer(layer) 只作用于调用它之前已注册的路由，之后新增的不受影响——这正是它与 layer() 的区别（layer 作用于全部路由，包括后续添加的）。

典型用法：公开路由正常注册，受保护的一组注册后 route_layer(middleware::from_fn(auth))，同一 Router 内形成两个安全域。

配合 nest 可给整个子系统统一鉴权；注意 route_layer 不影响 fallback，未匹配路径不会被中间件拦截。', '', 'Web', '', 35 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum route_layer 路由组中间件');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum 响应构建 IntoResponse', '一切返回值皆可 IntoResponse', 'handler 的返回值都要实现 IntoResponse：内置实现覆盖 &str/String（200 text/plain）、Json、Html、StatusCode、(StatusCode, T) 与 (HeaderMap, T) 元组。

自定义类型实现该 trait 可统一响应包装（如 ApiOk<T> 或全站 {code, data} 结构），新类型自动获得响应能力。

只需附加状态码或头部而不改主体时实现 IntoResponseParts；响应构建全部发生在类型系统内，没有运行时反射开销。', '// 本地运行: cargo add axum tokio --features tokio/full
use axum::{
    http::StatusCode,
    response::{Html, IntoResponse},
    routing::get, Router,
};

struct ApiOk<T>(T);
impl<T: IntoResponse> IntoResponse for ApiOk<T> {
    fn into_response(self) -> axum::response::Response {
        (StatusCode::OK, self.0).into_response()
    }
}

async fn text() -> &''static str { "纯文本" }
async fn html() -> Html<&''static str> { Html("<h1>标题</h1>") }
async fn custom() -> ApiOk<&''static str> { ApiOk("包装响应") }

#[tokio::main]
async fn main() {
    let app = Router::new()
        .route("/text", get(text))
        .route("/html", get(html))
        .route("/custom", get(custom));
    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    axum::serve(listener, app).await.unwrap();
}', 'Web', '', 36 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum 响应构建 IntoResponse');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum 请求体大小限制', '默认 2MB，可全局或按路由调整', 'axum 对消费 body 的提取器默认施加 2MB 上限（DefaultBodyLimit），超限返回 413 Payload Too Large。

调整方式：.layer(DefaultBodyLimit::max(10 * 1024 * 1024))，或 DefaultBodyLimit::disable() 完全放开（公网慎用）。

可以精细到路由级：只对 /upload 放大限制；该限制作用于 Json/Form/Bytes/String/Multipart 等所有缓冲型提取器，是防大包攻击的第一道闸。', '', 'Web', '', 37 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum 请求体大小限制');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum 0.8 路径参数语法', '0.8 用花括号声明路径参数', 'axum 0.8 把路径参数语法从 :id 改为 {id}、通配从 *rest 改为 {*rest}；旧写法启动即 panic 并提示迁移（底层换成了 matchit 0.8）。

Path 提取方式不变：Path<u64>、Path<(u64, String)> 或结构体均可。

通配段必须位于路径末尾；路由注册冲突（同优先级重叠）会在构建 Router 时直接 panic，上线前把 app 构建跑一遍即可发现。', '// 本地运行: cargo add axum tokio --features tokio/full
use axum::{extract::Path, routing::get, Router};

async fn user(Path(id): Path<u64>) -> String {
    format!("用户 {}", id)
}

async fn files(Path(path): Path<String>) -> String {
    format!("文件路径 {}", path)
}

#[tokio::main]
async fn main() {
    let app = Router::new()
        .route("/users/{id}", get(user))      // 0.8 新语法
        .route("/files/{*path}", get(files)); // 通配剩余路径
    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    axum::serve(listener, app).await.unwrap();
}', 'Web', '', 38 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum 0.8 路径参数语法');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'actix-web App 与 HttpServer', '工厂闭包 + worker 的启动模型', 'actix-web 的模型：HttpServer::new(工厂闭包) 为每个 worker 线程创建一个独立 App，bind 后 run 启动；workers(n) 控制线程数，默认等于 CPU 核数。

路由两种风格：#[get("/path")] 属性宏加 .service()，或运行时 .route("/", web::get().to(handler))。

跨 worker 共享的数据要在工厂闭包外创建（如 Data::new(pool)）再 move 进闭包，闭包内创建则每个 worker 各一份。', '// 本地运行: cargo add actix-web
use actix_web::{get, web, App, HttpServer, Responder};

#[get("/")]
async fn index() -> impl Responder { "hello actix" }

#[get("/users/{id}")]
async fn user(path: web::Path<u64>) -> impl Responder {
    format!("user {}", path.into_inner())
}

#[actix_web::main]
async fn main() -> std::io::Result<()> {
    HttpServer::new(|| App::new().service(index).service(user))
        .bind(("127.0.0.1", 8080))?
        .workers(2)
        .run()
        .await
}', 'Web', '', 39 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'actix-web App 与 HttpServer');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'actix-web 提取器体系', 'web::Path/Query/Json 提取', 'actix-web 提取器：web::Path<T>、web::Query<T>、web::Json<T>、web::Form<T>、web::Data<T>（应用状态）、HttpRequest（原始请求访问）。

自定义提取实现 FromRequest trait（返回 Future 的异步解析）；Json 可用 app_data(JsonConfig) 调整大小上限与错误响应格式。

与 axum 概念一一对应，但 actix 的提取器不要求 body 型放最后；错误处理统一走 ResponseError trait 自定义。', '// 本地运行: cargo add actix-web serde --features serde/derive
use actix_web::{post, web, App, HttpServer, Responder};
use serde::Deserialize;

#[derive(Deserialize)]
struct Login { user: String, pass: String }

#[post("/login")]
async fn login(body: web::Json<Login>) -> impl Responder {
    format!("用户 {} 尝试登录", body.user)
}

#[actix_web::main]
async fn main() -> std::io::Result<()> {
    HttpServer::new(|| App::new().service(login))
        .bind(("127.0.0.1", 8080))?
        .run()
        .await
}', 'Web', '', 40 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'actix-web 提取器体系');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'actix-web 中间件', 'wrap 注册 Logger 与函数中间件', 'actix-web 4 提供 middleware::from_fn 写函数式中间件（签名 fn(ServiceRequest, Next)），简单场景不必手写 Transform/Middleware trait。

常用内置：Logger（访问日志）、NormalizePath、Compress；App::wrap(...) 注册，后注册的在外层先执行请求阶段。

需要作用域隔离时用 web::scope("/api").wrap(...)；actix-web-lab 提供 from_fn_with_state 等更多实验性组件。', '// 本地运行: cargo add actix-web env_logger
use actix_web::{middleware::Logger, App, HttpServer};

#[actix_web::main]
async fn main() -> std::io::Result<()> {
    env_logger::init_from_env(env_logger::Env::new().default_filter_or("info"));
    HttpServer::new(|| {
        App::new()
            .wrap(Logger::default())
            .route("/", actix_web::get().to(|| async { "ok" }))
    })
    .bind(("127.0.0.1", 8080))?
    .run()
    .await
}', 'Web', '', 41 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'actix-web 中间件');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'actix-web 与 axum 对比', '生态位与选型对比', '两者性能同档（TechEmpower 均前列），差异在生态位：axum 是 tokio 官方系，Router 即 tower Service，中间件直接复用 tower/tower-http/tonic 全套。

actix-web 历史更久、API 自成体系（有 actor 基因），提取器与中间件和 tower 不互通，生态组件需要 actix 专版。

选型建议：新项目且需要 gRPC、复杂中间件组合选 axum；团队已有 actix 积累或偏爱其宏路由风格则继续 actix。', '', 'Web', '', 42 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'actix-web 与 axum 对比');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'actix-web 应用状态 Data', 'Data 注入应用级共享状态', 'actix 用 app_data(Data::new(state)) 注入状态，handler 以 web::Data<T> 提取；Data 内部是 Arc 封装，clone 廉价。

关键坑：Data::new 必须写在 HttpServer::new 的工厂闭包外，否则每个 worker 各建一份，内存态计数、缓存互相不可见。

可变状态内部包 Mutex/RwLock；与 axum 的差异是 actix 没有 with_state 类型校验，多个 Data<T> 按类型区分注入。', '', 'Web', '', 43 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'actix-web 应用状态 Data');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'warp Filter 组合子', '一切皆 Filter 的组合式路由', 'warp 把路由建模为 Filter 组合子：warp::path!("hello" / String) 匹配路径并提取，warp::get() 限定方法，body::json() 解析请求体。

Filter 的输出是元组，多个 Filter 用 and/or 组合成整棵路由树，类型即路由表，没有独立的 handler 注册机制。

最后 warp::serve(routes).run(addr) 启动；逻辑全部内联在组合子链上，小服务极简洁，大项目要自行封装函数分层。', '// 本地运行: cargo add warp tokio --features tokio/full
use warp::Filter;

#[tokio::main]
async fn main() {
    let hello = warp::path!("hello" / String)
        .map(|name| format!("你好, {}!", name));

    let add = warp::path!("add" / u64 / u64)
        .map(|a: u64, b: u64| format!("和为 {}", a + b));

    let routes = warp::get().and(hello.or(add));
    warp::serve(routes).run(([127, 0, 0, 1], 3030)).await;
}', 'Web', '', 44 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'warp Filter 组合子');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'warp and 与 or', '串联与分支两大组合子', 'and 顺序串联：两边都匹配才通过，输出元组拼接（path、query、body 依次提取后合在一起）。

or 提供分支：第一个 Filter 被 reject 则尝试第二个，两边输出类型必须一致（不一致时用 map 归一化）；reject 信息会累积用于最终 404。

recover 把 Rejection 转成响应，可做统一错误页；理解 reject 机制是调试 warp 路由不生效的关键。', '// 本地运行: cargo add warp tokio --features tokio/full
use warp::{Filter, Rejection, Reply};

async fn recover_404(_: Rejection) -> Result<impl Reply, warp::reject::Infallible> {
    Ok(warp::http::StatusCode::NOT_FOUND)
}

#[tokio::main]
async fn main() {
    let a = warp::path("a").map(|| "A 分支");
    let b = warp::path("b").map(|| "B 分支");
    let routes = a.or(b).recover(recover_404);
    warp::serve(routes).run(([127, 0, 0, 1], 3030)).await;
}', 'Web', '', 45 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'warp and 与 or');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'salvo 框架概览', '国产全家桶 Web 框架', 'Salvo 是国产开源框架：tokio 之上自研 core，Handler trait 加 #[handler] 宏，Router 支持路径参数与过滤器式匹配。

内置组件齐全：salvo-oapi 自动生成 OpenAPI、salvo-static 静态文件、salvo-limit 限流、salvo-cors、salvo-jwt-auth 等，中文文档与社区活跃。

性能在 TechEmpower 榜单靠前；API 心智接近 axum 但更像开箱即用的全家桶，适合想要中文生态与内置件的团队。', '', 'Web', '', 46 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'salvo 框架概览');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'poem 与 rocket 概览', '两个特色框架的定位', 'poem：模块化设计，Endpoint trait 统一抽象，poem-openapi 用宏从代码生成 OpenAPI 文档，内置 CORS/Session/静态文件，风格介于 axum 与全家桶之间。

rocket：宏驱动代表作，#[get("/user/<id>")] 声明式路由，请求守卫（Request Guards）把认证写进参数类型，编译期检查强；0.5 起基于 tokio 全面 async。

两者生态都不如 axum 大：rocket 适合快速 CRUD 与原型，poem 适合文档驱动的 API 项目。', '', 'Web', '', 47 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'poem 与 rocket 概览');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'hyper 底层 Client', 'hyper-util legacy 客户端', 'hyper 1.x 大重构：只保留 HTTP 协议核心，高层 Client 移到 hyper-util 的 legacy 模块（Client::builder(TokioExecutor).build_http()），TLS 由 hyper-rustls 提供 connector。

服务端用 hyper::server::conn::http1::Builder 加 service_fn，IO 类型需要 TokioIo 适配 tokio。

axum 与 reqwest 都建立在 hyper 之上；直接用 hyper 能拿到极致控制（连接池参数、底层 IO），代价是样板代码明显增多。', '// 本地运行: cargo add hyper@1 hyper-util http-body-util bytes tokio --features tokio/full,hyper/client,hyper/http1,hyper-util/client,hyper-util/client-legacy,hyper-util/tokio
use bytes::Bytes;
use http_body_util::{BodyExt, Full};
use hyper_util::{client::legacy::Client, rt::TokioExecutor};

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let client: Client<_, Full<Bytes>> =
        Client::builder(TokioExecutor::new()).build_http();

    let res = client.get("http://example.com/".parse()?).await?;
    println!("状态码: {}", res.status());

    let body = res.into_body().collect().await?.to_bytes();
    println!("正文 {} 字节", body.len());
    Ok(())
}', '网络', '', 48 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'hyper 底层 Client');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'hyper 与 axum 的关系', 'hyper/tower/axum 分层', '分层理解：hyper 负责 HTTP/1.1、HTTP/2 的编解码与连接管理；tower 定义 Service/Layer 抽象；axum 在其上提供路由、提取器、响应转换。

axum::serve 内部跑的就是 hyper 的 http1/http2 连接循环，Router 本身实现了 tower::Service 所以能直接交出去。

排查问题按层定位：TLS、连接断流看 hyper 层配置；中间件顺序看 tower；路由与参数看 axum。升级 axum 大版本常伴随 hyper/tower 联动升级。', '', '网络', '', 49 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'hyper 与 axum 的关系');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tower Service trait', 'Service 与 Layer 两大 trait', 'tower 的核心是两个 trait：Service<Request>（poll_ready 表达背压 + call 返回 Future）与 Layer<S>（把内层 Service 包装成新 Service）。

所有中间件（超时、重试、限流、日志）都是 Service 套 Service；axum 的 Router、tonic 的服务端都建立在这套抽象上。

自定义中间件实现 Layer 与 Service 两个结构即可接入任何 tower 兼容框架，一次编写到处复用。', '// 本地运行: cargo add tower tokio --features tokio/full
use std::future::Future;
use std::pin::Pin;
use std::task::{Context, Poll};
use tower::{Layer, Service, ServiceBuilder, ServiceExt};

#[derive(Clone)]
struct AddLog<S> { inner: S }

impl<S, Req> Service<Req> for AddLog<S>
where
    S: Service<Req> + Clone + Send + ''static,
    S::Future: Send + ''static,
    Req: Send + ''static,
{
    type Response = S::Response;
    type Error = S::Error;
    type Future = Pin<Box<dyn Future<Output = Result<S::Response, S::Error>> + Send>>;

    fn poll_ready(&mut self, cx: &mut Context<''_>) -> Poll<Result<(), S::Error>> {
        self.inner.poll_ready(cx)
    }

    fn call(&mut self, req: Req) -> Self::Future {
        let fut = self.inner.call(req);
        Box::pin(async move {
            let resp = fut.await?;
            println!("请求处理完成");
            Ok(resp)
        })
    }
}

struct AddLogLayer;
impl<S> Layer<S> for AddLogLayer {
    type Service = AddLog<S>;
    fn layer(&self, inner: S) -> Self::Service { AddLog { inner } }
}

#[tokio::main]
async fn main() {
    let svc = tower::service_fn(|name: String| async move { format!("hello {}", name) });
    let mut svc = ServiceBuilder::new().layer(AddLogLayer).service(svc);
    let out = svc.ready().await.unwrap()
        .call("tower".to_string()).await.unwrap();
    println!("{}", out);
}', '网络', '', 50 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tower Service trait');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tower Layer 组合原理', '洋葱模型的类型级叠加', 'ServiceBuilder::new().layer(A).layer(B).service(svc) 生成嵌套类型 A(B(svc))：请求先过 A 再过 B，响应反向，即洋葱模型。

类型层面每层都是具体泛型，编译期展开零虚调用；层序敏感——TimeoutLayer 放外层会连重试一起掐断，放内层只约束单次调用。

调试组合顺序问题时可用 std::any::type_name 打印嵌套结构；需要抹平类型用 tower::util::BoxService 或 BoxCloneService。', '', '网络', '', 51 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tower Layer 组合原理');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tower-http 中间件全家桶', '官方 HTTP 中间件库', 'tower-http 是官方 HTTP 中间件库，按 feature 引入：trace（日志）、compression（压缩）、cors、timeout、limit（请求体限制）、fs（ServeDir）、set-header、catch-panic、request-id 等。

axum、tonic 服务端可直接 .layer(...) 使用。

基线四件套：TraceLayer + CompressionLayer + TimeoutLayer + CorsLayer，再按业务加限流与认证。', '', 'Web', '', 52 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tower-http 中间件全家桶');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tower 并发与负载控制', '并发限制与过载保护', 'tower 内置治理组件：ConcurrencyLimitLayer 限制同时在处理的请求数（超出排队），RateLimitLayer 限制每秒请求数，BufferLayer 提供有界队列与独立 worker。

LoadShedLayer 在下游未就绪时直接拒绝而不是排队——与 ConcurrencyLimit 组合构成舱壁模式：宁可快速失败，也不让队列无限膨胀拖垮内存。

这些保护的是系统整体；按用户/IP 维度的限流交给 tower-governor，两者互补。', '', '异步', '', 53 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tower 并发与负载控制');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'HTTP 方法与幂等性', '安全与幂等决定重试行为', '安全方法（不改变资源）：GET/HEAD/OPTIONS；幂等方法（重复执行效果相同）：GET/PUT/DELETE；POST/PATCH 不幂等。

幂等性决定基础设施行为：网关与客户端只应自动重试幂等请求；POST 防重靠业务幂等键（Idempotency-Key 请求头 + 服务端去重记录），支付类接口必做。

方法不匹配时服务器应返回 405 并带 Allow 头列出可用方法；PUT 语义是全量替换，PATCH 才是部分更新。', '', '网络', '', 54 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'HTTP 方法与幂等性');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'HTTP 状态码语义', '状态码表达错误大类', '2xx 成功：200、201 已创建、204 无内容、206 部分内容；3xx 重定向：301 永久、302 临时、304 缓存协商有效。

4xx 客户端错误：400 参数错、401 未认证（不知道你是谁）、403 已认证但无权限、404、405、409 冲突、413 过大、422 语义校验失败、429 限流；5xx：500、502 上游异常、503 不可用、504 网关超时。

401 与 403 最常混淆：401 应触发登录流程，403 应提示无权限。API 设计里状态码表达大类，body 业务码表达细目。', '', '网络', '', 55 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'HTTP 状态码语义');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'HTTP 内容协商', 'Accept 与 Vary 的协商机制', '客户端用 Accept: application/json;q=0.9, text/html;q=0.8 声明偏好（q 为权重），服务端据此选择表示形式，无法满足时返回 406 Not Acceptable。

Accept-Encoding（gzip/br）与 Accept-Language 同理；响应必须带 Vary: Accept 告知缓存按请求头分键，否则 CDN 会把 JSON 错发给浏览器。

API 版本也可借媒体类型协商：Accept: application/vnd.acme.v2+json，GitHub API 即此风格。', '', '网络', '', 56 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'HTTP 内容协商');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'REST API 版本策略', '路径版本为主流方案', '主流做法：路径版本 /v1/users——直观、可路由、CDN 与网关规则简单，绝大多数公司采用。

Header 版本（Accept 媒体类型或 X-Api-Version）URL 干净、同一资源多版本共存优雅，但可发现性差、调试要带头；查询参数 ?v=1 简单但不利于缓存键与语义表达。

经验：URI 只放大版本（破坏性变更才 +1），兼容性演进靠新增可选字段与废弃周期公告，避免版本爆炸。', '', 'Web', '', 57 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'REST API 版本策略');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'REST 分页设计', 'offset 与 cursor 两种模式', 'offset/limit：简单、可跳页、能给总数，但深翻页慢（OFFSET 逐行扫描）且数据变动会导致重复或漏项。

游标（cursor/keyset）：以排序键为界 WHERE id < ? ORDER BY id DESC LIMIT n，稳定且 O(1)，代价是不能跳页；响应给 next_cursor（常 base64 编码），Twitter/Slack 风格。

实践：管理后台用 offset，信息流用 cursor；排序键必须有索引且唯一，常用 id 或 created_at+id 复合。', '', 'Web', '', 58 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'REST 分页设计');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'REST 错误格式设计', 'RFC 7807 与业务码设计', '统一错误体三要素：机器可读 code（如 USER_NOT_FOUND）、人类可读 message、可选 details（字段级校验错误数组）。

业界标准是 RFC 7807：Content-Type application/problem+json，字段 type/title/status/detail/instance，可与自有格式并存或二选一。

必须带 trace_id/request_id 方便对日志；HTTP 状态码表达类别、body 业务码表达细分，两者不互相替代；错误消息要面向调用方可展示，内部细节只进日志。', '', 'Web', '', 59 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'REST 错误格式设计');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'HATEOAS 与成熟度模型', 'Richardson 成熟度模型 L3', 'Richardson 成熟度模型分四级：L0 单端点 POST 一切（SOAP 风）、L1 引入资源概念、L2 用好 HTTP 动词与状态码、L3 HATEOAS。

HATEOAS：响应内嵌超媒体链接（如 HAL 格式的 _links 字段列出 self、next 等链接），客户端跟随链接导航而非硬编码 URL，服务端得以自由演进路由。

现实是多数公开 API 停在 L2；L3 的价值在需要超长期演进的内部系统，代价是响应膨胀与客户端复杂度上升。', '', 'Web', '', 60 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'HATEOAS 与成熟度模型');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'utoipa 生成 OpenAPI 文档', '宏标注生成 OpenAPI 文档', 'utoipa 用宏从代码生成 OpenAPI 3：handler 上标 #[utoipa::path(get, path=..., responses(...))]，结构体 derive ToSchema，再用 #[derive(OpenApi)] 汇总 paths 与 components。

ApiDoc::openapi() 得到文档对象，直接作为 JSON 路由返回即可；配 utoipa-swagger-ui 的 SwaggerUi 一行挂载交互式文档页面。

文档与代码同源不漂移；支持 axum/actix 等多种框架，feature axum_extras 提供路径参数语法适配。', '// 本地运行: cargo add axum tokio serde utoipa --features tokio/full,serde/derive
use axum::{routing::get, Json, Router};
use serde::Serialize;
use utoipa::OpenApi;

#[derive(Serialize, utoipa::ToSchema)]
struct Todo { id: u64, title: String }

/// 获取待办列表
#[utoipa::path(get, path = "/todos", responses((status = 200, body = [Todo])))]
async fn list() -> Json<Vec<Todo>> {
    Json(vec![Todo { id: 1, title: "写文档".into() }])
}

#[derive(OpenApi)]
#[openapi(paths(list), components(schemas(Todo)))]
struct ApiDoc;

#[tokio::main]
async fn main() {
    let app = Router::new()
        .route("/todos", get(list))
        .route("/api-docs/openapi.json", get(|| async { Json(ApiDoc::openapi()) }));
    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    axum::serve(listener, app).await.unwrap();
}', 'Web', '', 61 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'utoipa 生成 OpenAPI 文档');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'aide 与 OpenAPI 文档', '零注解自动收集 schema', 'aide 走零注解路线：用 aide::axum::routing 的包装函数注册路由，schemars 自动从类型推导 schema，请求/响应文档在注册时自动收集。

ApiRouter 可与原生 axum Router 互转，支持渐进迁移；文档端点由 aide 生成，配 aide-swagger 或 aide-scalar 展示。

对比选型：utoipa 显式宏控制力强、对类型无侵入；aide 全自动但要求路由都走它的注册函数；aide 默认输出 OpenAPI 3.1。', '', 'Web', '', 62 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'aide 与 OpenAPI 文档');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'jsonwebtoken 签发与校验', 'encode/decode 签发与校验', 'jsonwebtoken crate：encode(&Header::default(), &claims, &EncodingKey::from_secret(secret)) 签出 token；Claims 常规字段 sub/exp/iat，exp 为秒级时间戳。

decode::<Claims>(token, &DecodingKey, &Validation::default()) 校验签名与过期时间，失败返回细分错误变体。

HS256 对称密钥适合单体；RS256/EdDSA 非对称适合多服务；Validation 里应显式锁定算法，防 alg 混淆攻击。', '// 本地运行: cargo add jsonwebtoken serde --features serde/derive
use jsonwebtoken::{decode, encode, DecodingKey, EncodingKey, Header, Validation};
use serde::{Deserialize, Serialize};

#[derive(Debug, Serialize, Deserialize)]
struct Claims { sub: String, exp: usize }

fn main() {
    let secret = b"my-secret-key";
    let claims = Claims {
        sub: "user-42".into(),
        exp: 9999999999, // 过期时间戳
    };
    let token = encode(&Header::default(), &claims, &EncodingKey::from_secret(secret)).unwrap();
    println!("token: {}", token);

    let data = decode::<Claims>(
        &token,
        &DecodingKey::from_secret(secret),
        &Validation::default(),
    ).unwrap();
    println!("校验通过: {:?}", data.claims);
}', '安全', '', 63 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'jsonwebtoken 签发与校验');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'JWT 刷新令牌方案', '双 token 与轮换检测', '双 token 方案：access token 短寿命（15 分钟）无状态校验；refresh token 长寿命（7~30 天）是随机串，只存哈希于 DB/Redis，放 HttpOnly+Secure Cookie。

刷新接口用 refresh 换新的 access，并做 rotation：旧 refresh 立即作废、签发新 refresh；若检测到已作废的 refresh 被再次使用，视为泄露，吊销该用户全部会话。

退出登录 = 删除服务端 refresh 记录；纯 JWT 无法主动失效的短板由短寿命 access 兜底。', '', '安全', '', 64 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'JWT 刷新令牌方案');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'argon2 密码哈希', 'argon2id 内存困难型哈希', 'argon2id 是当前密码存储首选（内存困难型，抗 GPU/ASIC 破解）：Argon2::default().hash_password(pwd, &SaltString) 输出 PHC 格式字符串，算法、参数、盐、哈希全在一串里，整串存库一列即可。

校验：PasswordHash::new(存储串) 解析后 verify_password；盐用 SaltString::generate(&mut OsRng) 每条随机生成。

参数 m（内存 KiB）/t（迭代次数）/p（并行度）可调；登录接口故意耗时几十毫秒是特性，天然抗在线爆破。', '// 本地运行: cargo add argon2
use argon2::{
    password_hash::{rand_core::OsRng, PasswordHash, PasswordHasher, PasswordVerifier, SaltString},
    Argon2,
};

fn main() {
    let password = b"my-secret-password";
    let salt = SaltString::generate(&mut OsRng);

    let argon2 = Argon2::default();
    let hash = argon2.hash_password(password, &salt).unwrap().to_string();
    println!("PHC 哈希: {}", hash);

    let parsed = PasswordHash::new(&hash).unwrap();
    let ok = argon2.verify_password(b"my-secret-password", &parsed).is_ok();
    println!("校验结果: {}", ok);
}', '安全', '', 65 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'argon2 密码哈希');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'bcrypt 密码哈希', '老牌算法的用法与局限', 'bcrypt 是老牌选择：bcrypt::hash(pwd, DEFAULT_COST) 生成哈希（cost 从 12 起步、随硬件上调），verify(pwd, &hash) 校验，输出串自带版本/cost/盐。

局限：输入超 72 字节被静默截断（需预哈希规避）、内存占用小导致抗专用硬件能力弱于 argon2id。

存量系统大量 bcrypt 哈希可继续用并渐进迁移；新系统直接上 argon2id。两者都远胜 MD5/SHA-256 这类快哈希，后者绝不应用于密码。', '', '安全', '', 66 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'bcrypt 密码哈希');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Session 会话管理方案', '服务端会话与 tower-sessions', '服务端会话模式：登录成功生成高熵 session id，会话状态存 Redis/DB，浏览器 Cookie 只带 sid（HttpOnly+Secure+SameSite=Lax）。

tower-sessions crate 提供 axum 集成与内存/Redis/sqlx 等多种 store；多实例部署必须换共享 store，内存版仅限开发。

与 JWT 对比：可即时注销、权限变更立即生效、服务端完全可控；代价是存储与每次查询。单体或内部系统用 session 往往比 JWT 更简单安全。', '', '安全', '', 67 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'Session 会话管理方案');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'OAuth2 授权码流程', '授权码 + PKCE 流程', '授权码流程：客户端把用户重定向到授权端点（带 client_id/redirect_uri/scope/state）→ 用户登录同意 → 回调带一次性 code → 后端携 code+client_secret 调 token 端点换 access_token（OIDC 另有 id_token）→ 携 token 调资源 API。

state 参数防 CSRF；公共客户端（SPA/移动 App）必须加 PKCE 防授权码截获。

Rust 生态：oauth2 crate 实现流程，openidconnect crate 处理 OIDC 与 id_token 校验。', '', '安全', '', 68 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'OAuth2 授权码流程');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Basic Auth 认证实现', 'base64 编码不等于加密', 'Authorization: Basic 后跟 base64(user:pass)——注意 base64 只是编码不是加密，等同明文传输，必须只在 HTTPS 下使用。

适用场景：内部工具、健康检查端点、Webhook 的简单鉴权；浏览器自带登录弹窗支持。

实现要点：提取头 → 解码 → 与凭据做常量时间比较（防时序侧信道）；axum 可用 axum-extra 的 TypedHeader<Authorization<Basic>>，或用中间件统一拦截。', '// 本地运行: cargo add axum tokio base64 --features tokio/full
use axum::{
    extract::Request, http::StatusCode,
    middleware::{self, Next}, response::Response,
    routing::get, Router,
};
use base64::{engine::general_purpose::STANDARD, Engine as _};

async fn basic_auth(req: Request, next: Next) -> Result<Response, StatusCode> {
    let ok = req.headers()
        .get("authorization")
        .and_then(|v| v.to_str().ok())
        .and_then(|v| v.strip_prefix("Basic "))
        .and_then(|b| STANDARD.decode(b).ok())
        .map(|raw| raw == b"admin:123456")
        .unwrap_or(false);

    if ok { Ok(next.run(req).await) } else { Err(StatusCode::UNAUTHORIZED) }
}

#[tokio::main]
async fn main() {
    let app = Router::new()
        .route("/", get(|| async { "机密内容" }))
        .layer(middleware::from_fn(basic_auth));
    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    axum::serve(listener, app).await.unwrap();
}', '安全', '', 69 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'Basic Auth 认证实现');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'RBAC 角色权限模型', '用户-角色-权限三表模型', '经典三表：users、roles、permissions（权限 = 资源+动作，如 user:read），加 user_role、role_permission 两张关联表；用户权限 = 其所有角色的权限并集。

请求时中间件取出用户角色集，与路由所需权限比对；支持角色继承（admin 继承 editor）可减少配置量。

RBAC 是管理后台标配（GVA、若依皆此模型）；行级数据权限它表达不了，需要附加 owner_id/部门 scope 字段或升级到 ABAC。', '', '安全', '', 70 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'RBAC 角色权限模型');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'ABAC 属性访问控制', '属性组合的策略判定', 'ABAC 用属性组合表达策略：主体属性（部门/职级）、资源属性（密级/owner/租户）、环境属性（时间/IP/设备），策略形如「财务角色 且 工作时间 且 资源密级不高于 2 才允许读」。

表达力远超 RBAC，天然支持多租户与数据权限；代价是策略难审计、判定性能需要缓存。

Rust 落地：oso（Polar 策略语言）、casbin 的 ABAC 与 keyMatch 模式；简单场景自己写策略函数加单元测试往往更实际。', '', '安全', '', 71 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'ABAC 属性访问控制');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'casbin-rs 权限框架', 'Enforcer 模型加策略判定', 'casbin-rs 是 Casbin 的 Rust 实现：模型文件定义 request/policy/role/matcher 四段，策略存 CSV 或数据库 adapter，Enforcer::new(model, adapter) 之后 enforce((sub, obj, act)) 返回是否放行。

支持 ACL、RBAC（含角色继承与 domain 多租户）、ABAC、RESTful 路径匹配（keyMatch）。

生产环境用 sqlx/sea-orm adapter 持久化策略，配合 watcher 做多实例策略同步；热点判定结果可加缓存。', '// 本地运行: cargo add casbin tokio --features tokio/full
use casbin::{CoreApi, Enforcer, FileAdapter};

const MODEL: &str = r#"
[request_definition]
r = sub, obj, act
[policy_definition]
p = sub, obj, act
[role_definition]
g = _, _
[policy_effect]
e = some(where (p.eft == allow))
[matchers]
m = g(r.sub, p.sub) && r.obj == p.obj && r.act == p.act
"#;

const POLICY: &str = "p, admin, data1, read
p, admin, data1, write
g, alice, admin
";

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let dir = std::env::temp_dir();
    let model_path = dir.join("rbac_model.conf");
    let policy_path = dir.join("rbac_policy.csv");
    std::fs::write(&model_path, MODEL)?;
    std::fs::write(&policy_path, POLICY)?;

    let mut e = Enforcer::new(
        model_path.to_str().unwrap(),
        FileAdapter::new(policy_path.to_str().unwrap()),
    ).await?;

    println!("alice 读: {:?}", e.enforce(("alice", "data1", "read"))?);
    println!("alice 写: {:?}", e.enforce(("alice", "data1", "write"))?);
    println!("bob 读:   {:?}", e.enforce(("bob", "data1", "read"))?);
    Ok(())
}', '安全', '', 72 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'casbin-rs 权限框架');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'axum CORS 跨域配置', 'CorsLayer 白名单配置', '同源策略是浏览器行为：跨源 fetch 需要服务端通过 Access-Control-Allow-* 头显式许可；非简单请求会先发 OPTIONS 预检，CorsLayer 自动应答。

tower-http 的 CorsLayer：allow_origin/allow_methods/allow_headers 逐项配置；开发期用 Any 方便，生产必须改白名单。

硬规则：allow_credentials(true) 时 origin 不能用 Any（规范禁止），要逐域列出；CORS 不是安全边界，服务端鉴权该做还得做。', '// 本地运行: cargo add axum tokio tower-http --features tokio/full,tower-http/cors
use axum::{routing::get, Router};
use tower_http::cors::{Any, CorsLayer};

#[tokio::main]
async fn main() {
    let cors = CorsLayer::new()
        .allow_origin(Any)
        .allow_methods(Any)
        .allow_headers(Any);

    let app = Router::new()
        .route("/api/data", get(|| async { "跨域数据" }))
        .layer(cors);

    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    axum::serve(listener, app).await.unwrap();
}', '安全', '', 73 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'axum CORS 跨域配置');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tower-governor 限流', 'governor 令牌桶按 IP 限流', 'tower-governor 基于 governor 令牌桶按 key 限流：GovernorConfigBuilder 的 per_second 定速率、burst_size 定突发容量，GovernorLayer 挂载后超限自动 429 并带 Retry-After。

默认按对端 IP 限流，axum 侧需用 into_make_service_with_connect_info::<SocketAddr>() 提供连接信息。

0.6 起构造改为 GovernorLayer::new(config)；按用户 ID 限流可自定义 KeyExtractor。', '// 本地运行: cargo add axum tokio tower_governor@0.4 --features tokio/full
use axum::{routing::get, Router};
use std::net::SocketAddr;
use std::sync::Arc;
use tower_governor::{governor::GovernorConfigBuilder, GovernorLayer};

#[tokio::main]
async fn main() {
    let conf = Arc::new(
        GovernorConfigBuilder::default()
            .per_second(1)   // 每秒补 1 个令牌
            .burst_size(3)   // 桶容量 3，允许短时突发
            .finish()
            .unwrap(),
    );

    let app = Router::new()
        .route("/", get(|| async { "ok" }))
        .layer(GovernorLayer { config: conf });

    let listener = tokio::net::TcpListener::bind("127.0.0.1:3000").await.unwrap();
    axum::serve(listener, app.into_make_service_with_connect_info::<SocketAddr>())
        .await
        .unwrap();
}', '安全', '', 74 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tower-governor 限流');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '令牌桶与漏桶限流', '令牌桶与漏桶的原理差异', '令牌桶：令牌以恒定速率注入桶（桶容量即突发上限），请求取到令牌才放行——既限制平均速率又允许合理突发，governor、tower-governor 都是它的实现。

漏桶：请求先进队列、以恒定速率流出，流量更平滑但不允许突发，Nginx limit_req 默认即此行为。

滑动窗口计数实现最简单但窗口边界有 2 倍突刺问题；分布式限流用 Redis+Lua 原子扣减（或 redis-cell 模块），单实例用内存桶即可。', 'use std::sync::Arc;
use std::time::{Duration, Instant};
use tokio::sync::Mutex;

struct TokenBucket {
    tokens: f64,
    capacity: f64,
    rate: f64, // 每秒补充的令牌数
    last: Instant,
}

impl TokenBucket {
    fn new(capacity: f64, rate: f64) -> Self {
        Self { tokens: capacity, capacity, rate, last: Instant::now() }
    }

    fn try_acquire(&mut self) -> bool {
        let now = Instant::now();
        self.tokens = (self.tokens + now.duration_since(self.last).as_secs_f64() * self.rate)
            .min(self.capacity);
        self.last = now;
        if self.tokens >= 1.0 {
            self.tokens -= 1.0;
            true
        } else {
            false
        }
    }
}

#[tokio::main]
async fn main() {
    let bucket = Arc::new(Mutex::new(TokenBucket::new(3.0, 1.0)));

    let mut handles = vec![];
    for i in 1..=6 {
        let b = bucket.clone();
        handles.push(tokio::spawn(async move {
            let ok = b.lock().await.try_acquire();
            println!("请求 {}: {}", i, if ok { "放行" } else { "被限流" });
        }));
    }
    for h in handles { h.await.unwrap(); }

    tokio::time::sleep(Duration::from_secs(2)).await;
    let ok = bucket.lock().await.try_acquire();
    println!("2 秒后重试: {}", if ok { "放行" } else { "被限流" });
}', '安全', '', 75 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '令牌桶与漏桶限流');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'CSRF 攻击与防护', 'SameSite 与 Token 双防线', 'CSRF 原理：浏览器跨站发请求时会自动携带目标站 Cookie，攻击者诱导用户点击链接即以其身份发出请求。

防护三件套：SameSite=Lax/Strict 让跨站请求不带 Cookie（现代浏览器默认 Lax）；关键操作加 CSRF Token（服务端下发、请求带回比对，即同步器/双重提交模式）；校验 Origin/Referer 兜底。

用 Authorization Bearer 头的纯 API 天然免疫（浏览器不会自动带这个头）；GET 永不改变服务端状态是底线。', '', '安全', '', 76 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'CSRF 攻击与防护');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'XSS 与 SQL 注入防护', '编码输出与参数化查询', 'XSS：不可信内容输出前按上下文编码（HTML/属性/JS/URL 规则各不同），CSP 头限制脚本来源，Cookie 加 HttpOnly 防窃取；富文本用 ammonia 做白名单过滤。

SQL 注入：sqlx 一律用 bind 参数（query 宏里的 $1 占位符），sea-orm/diesel 查询构造器天然参数化；绝不 format! 拼接 SQL 字符串。

动态 ORDER BY/GROUP BY 字段名无法参数化，用枚举白名单映射；命令注入同理：Command 传参数数组而不是拼 shell 字符串。', '', '安全', '', 77 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'XSS 与 SQL 注入防护');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '安全响应头配置', 'HSTS/CSP 等基线头部', '基线安全头：Strict-Transport-Security 强制 HTTPS、X-Content-Type-Options: nosniff、X-Frame-Options: DENY（或 CSP 的 frame-ancestors）防点击劫持。

Content-Security-Policy 限制脚本/样式来源，是 XSS 的第二道墙；另有 Referrer-Policy 等辅助头。

tower-http 的 SetResponseHeaderLayer 逐条添加，或用 from_fn 中间件统一注入；CSP 上线先用 Report-Only 模式观察误伤。', '', '安全', '', 78 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '安全响应头配置');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'rustls 与 openssl 选型', '纯 Rust 与 C 绑定的取舍', 'rustls：纯 Rust 实现，无 C 依赖与内存安全隐患，仅支持 TLS 1.2/1.3 的强密码套件，交叉编译与静态链接（musl、scratch 镜像）极省心。

openssl crate：绑定系统 OpenSSL，算法最全（含国密改造版）、有 FIPS 认证版本，合规场景必选，但要处理系统库依赖与交叉编译。

reqwest/tonic/hyper-rustls 都用 feature 切换（rustls-tls vs native-tls）；默认建议 rustls，只有合规或国密需求才选 openssl。', '', '安全', '', 79 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'rustls 与 openssl 选型');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'TLS 证书加载配置', 'axum-server 加载 PEM 证书', 'axum-server 让 HTTPS 最简单：RustlsConfig::from_pem_file 接收证书链与私钥两个 PEM 路径，bind_rustls 启动，自动通过 ALPN 协商 HTTP/1.1 与 H2。

测试证书用 openssl 命令或 rcgen crate 自签；生产用 ACME（Let''s Encrypt）自动签发续期，Rust 有 instant-acme 可用。

多域名用 SNI resolver 按域名选证书；纯内网服务也可把 TLS 终止在网关上，后端走明文。', '// 本地运行: cargo add axum axum-server tokio --features tokio/full
use axum::{routing::get, Router};
use axum_server::tls_rustls::RustlsConfig;

#[tokio::main]
async fn main() {
    // 先生成自签证书:
    // openssl req -x509 -newkey rsa:2048 -keyout key.pem -out cert.pem -days 365 -nodes -subj "/CN=localhost"
    let config = RustlsConfig::from_pem_file("cert.pem", "key.pem")
        .await
        .expect("加载证书失败");

    let app = Router::new().route("/", get(|| async { "https ok" }));

    axum_server::bind_rustls("127.0.0.1:3443".parse().unwrap(), config)
        .serve(app.into_make_service())
        .await
        .unwrap();
}', '安全', '', 80 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'TLS 证书加载配置');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'WebSocket 协议握手', 'Upgrade 握手与帧协议', 'WebSocket 从 HTTP/1.1 升级开始：客户端发 Connection: Upgrade、Upgrade: websocket、Sec-WebSocket-Key（16 字节随机 base64）。

服务端回 101 Switching Protocols，Sec-WebSocket-Accept = base64(SHA1(key + 固定 GUID))，此后同一 TCP 连接切换为帧协议。

帧含 opcode（1 文本/2 二进制/8 关闭/9 Ping/10 Pong）、掩码、变长长度；wss:// 是 TLS 版本；单连接全双工，帧头仅 2~14 字节。', '', '网络', '', 81 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'WebSocket 协议握手');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'SSE 服务端推送原理', 'text/event-stream 单向推送', 'SSE 就是普通 HTTP 长响应：Content-Type 为 text/event-stream，服务端持续写事件块——data: 行承载数据、event: 命名事件、id: 断点序号、retry: 重连间隔，事件之间用空行分隔。

浏览器 EventSource API 自动重连并回带 Last-Event-ID，服务端可据此补发漏掉的事件。

相比 WebSocket：单向（服务端到客户端）、文本协议、过代理与防火墙友好、HTTP/2 下共享连接无并发上限问题；通知、进度、行情推送首选，双向交互才需要 WS。', '', '网络', '', 82 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'SSE 服务端推送原理');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '长轮询 Long Polling', 'HTTP 模拟推送的降级方案', '长轮询：客户端发请求后服务端 hold 住，有数据立即返回，超时（如 30 秒）返回空响应，客户端马上再发下一轮——用普通 HTTP 模拟推送效果。

优点是兼容性极强（任何代理/防火墙都能过）、实现简单；缺点是每事件至少一次请求往返，海量挂起连接必须靠异步框架支撑（tokio 轻松万级并发挂起）。

现代用法是作为 SSE/WebSocket 的降级兜底；前提是其挂起期间不占用线程，同步框架慎用。', '', '网络', '', 83 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '长轮询 Long Polling');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tonic gRPC 快速上手', 'proto 契约 + HTTP/2', 'gRPC = HTTP/2 + protobuf + 强契约 IDL：proto 定义 service/rpc/message，tonic-build（0.13 起拆为 tonic-prost-build）在 build.rs 生成服务端 trait 与客户端 stub。

服务端实现生成的 Greeter trait，Server::builder().add_service(...).serve(addr)；客户端 GreeterClient::connect 直连。

四种调用模式、拦截器、metadata、超时都是一等公民；微服务内部通信首选，跨语言只认 proto 契约。', '// 本地运行: cargo add tonic@0.12 prost@0.13 tokio --features tokio/full
// 另需: cargo add tonic-build@0.12 --build
// build.rs 内容: fn main() { tonic_build::compile_protos("proto/greeter.proto").unwrap(); }
// proto/greeter.proto:
//   syntax = "proto3";
//   package greeter;
//   service Greeter { rpc SayHello (HelloRequest) returns (HelloReply); }
//   message HelloRequest { string name = 1; }
//   message HelloReply { string message = 1; }

use tonic::{transport::Server, Request, Response, Status};

pub mod greeter {
    tonic::include_proto!("greeter");
}

use greeter::greeter_server::{Greeter, GreeterServer};
use greeter::{HelloReply, HelloRequest};

#[derive(Default)]
struct MyGreeter;

#[tonic::async_trait]
impl Greeter for MyGreeter {
    async fn say_hello(&self, req: Request<HelloRequest>) -> Result<Response<HelloReply>, Status> {
        let name = req.into_inner().name;
        Ok(Response::new(HelloReply { message: format!("你好, {}!", name) }))
    }
}

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let addr = "127.0.0.1:50051".parse()?;
    println!("gRPC 服务监听 {}", addr);
    Server::builder()
        .add_service(GreeterServer::new(MyGreeter))
        .serve(addr)
        .await?;
    Ok(())
}', '微服务', '', 84 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tonic gRPC 快速上手');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'protobuf proto3 语法', '字段编号即协议', 'proto3 要点：字段编号（tag）即线上协议，一经发布不可修改、不可复用，删除字段用 reserved 保住编号与名称防止误用。

类型：string/int32/int64/uint64/bool/bytes/double 等标量、repeated（数组）、map、enum（首值必须为 0，建议加 _UNSPECIFIED）、oneof（互斥且省空间）、嵌套 message。

零值字段不参与编码，所以 proto3 默认没有字段存在性语义；需要区分「未设置」与「零值」时用 optional 关键字或 google.protobuf 包装类型。', '// 本地运行: 保存为 proto/user.proto，配合 prost-build 或 tonic-build 生成 Rust 代码
syntax = "proto3";

package user;

enum Role {
  ROLE_UNSPECIFIED = 0;
  ROLE_ADMIN = 1;
  ROLE_MEMBER = 2;
}

message User {
  int64 id = 1;
  string name = 2;
  string email = 3;
  Role role = 4;
  repeated string tags = 5;
  map<string, string> labels = 6;

  oneof contact {
    string phone = 7;
    string wechat = 8;
  }
}

message GetUserRequest { int64 id = 1; }
message GetUserReply { User user = 1; }

service UserService {
  rpc GetUser (GetUserRequest) returns (GetUserReply);
}', '微服务', '', 85 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'protobuf proto3 语法');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'prost 代码生成', 'proto 编译为纯 Rust 结构体', 'prost 把 .proto 编译成纯 Rust：结构体 derive Message，encode/decode 高效无反射；prost-build 在 build.rs 里 compile_protos(protos, includes) 驱动生成。

生成文件默认在 OUT_DIR，用 include_proto!("包名") 引入；prost-types 提供 Timestamp 等标准类型。

tonic-build 在 prost 之上生成 service 的 client/server 胶水代码；只处理消息不需要 RPC 时，单用 prost 即可。', '// 本地运行: cargo add prost && cargo add prost-build --build
// build.rs:
fn main() -> std::io::Result<()> {
    prost_build::Config::new()
        .out_dir("src/gen") // 默认是 OUT_DIR，这里显式指定便于查看
        .compile_protos(&["proto/user.proto"], &["proto"])?;
    Ok(())
}

// src/main.rs（proto 需含 message User，见 proto3 语法条目）:
pub mod gen {
    include!(concat!(env!("CARGO_MANIFEST_DIR"), "/src/gen/user.rs"));
}

fn main() {
    use prost::Message;
    let u = gen::User {
        id: 1,
        name: "小明".into(),
        email: String::new(),
        role: 1,
        tags: vec!["vip".into()],
        labels: Default::default(),
        contact: None,
    };
    let bytes = u.encode_to_vec();
    println!("编码后 {} 字节", bytes.len());
    let back = gen::User::decode(&bytes[..]).unwrap();
    println!("解码: id={} name={}", back.id, back.name);
}', '微服务', '', 86 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'prost 代码生成');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tonic 四种调用模式', '一元/服务端流/客户端流/双向', 'unary：普通一问一答。server streaming：proto 里写 returns (stream T)，服务端 trait 生成关联类型 XxxStream，返回 Box::pin 的 Stream（try_stream! 最顺手）。

client streaming：参数是 Streaming<T>，循环 .message().await? 逐条收取；客户端 send 后调 complete。

bidi streaming：双向独立读写，适合实时协作；四种模式都可叠加 metadata、超时与拦截器，底层是 HTTP/2 流。', '// 本地运行: cargo add tonic@0.12 tokio async-stream futures --features tokio/full
// proto 中定义: rpc LotsOfReplies (HelloRequest) returns (stream HelloReply);
// 服务端实现的核心片段：

use async_stream::try_stream;
use futures::Stream;
use std::pin::Pin;
use tonic::{Request, Response, Status};

// trait 生成的关联类型长这样：
type LotsOfRepliesStream =
    Pin<Box<dyn Stream<Item = Result<HelloReply, Status>> + Send>>;

async fn lots_of_replies(
    &self,
    _req: Request<HelloRequest>,
) -> Result<Response<Self::LotsOfRepliesStream>, Status> {
    let s = try_stream! {
        for i in 0..5 {
            tokio::time::sleep(std::time::Duration::from_millis(100)).await;
            yield HelloReply { message: format!("第 {} 条", i) };
        }
    };
    Ok(Response::new(Box::pin(s)))
}
// HelloRequest/HelloReply 由 include_proto! 生成', '微服务', '', 87 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tonic 四种调用模式');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tonic Interceptor 拦截器', '同步鉴权拦截器', 'tonic::service::Interceptor 是同步函数 fn call(&mut self, Request<()>) -> Result<Request<()>, Status>，在消息反序列化前执行，适合鉴权、租户校验、访问日志。

服务端用 GreeterServer::with_interceptor(svc, ic) 挂到单个服务，或 InterceptorLayer 全局生效；客户端 Channel 同样支持，可统一注入 token。

它不能 await；查库等异步鉴权改用 tower Layer（tonic 服务本质是 tower Service）。', '// 本地运行: cargo add tonic@0.12 tokio --features tokio/full
use tonic::{service::Interceptor, Request, Status};

#[derive(Clone, Default)]
struct AuthInterceptor;

impl Interceptor for AuthInterceptor {
    fn call(&mut self, req: Request<()>) -> Result<Request<()>, Status> {
        match req.metadata().get("authorization") {
            Some(v) if v == "Bearer secret-token" => Ok(req),
            _ => Err(Status::unauthenticated("令牌缺失或无效")),
        }
    }
}

// 挂载方式：
// Server::builder()
//     .add_service(GreeterServer::with_interceptor(MyGreeter::default(), AuthInterceptor))
//     .serve(addr)
//     .await?;', '微服务', '', 88 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tonic Interceptor 拦截器');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tonic metadata 元数据', '请求头式元数据传递', 'metadata 等价于 HTTP 头：MetadataMap 的键是小写 ASCII，值分 Ascii 与 Binary 两类（-bin 后缀的键承载二进制值）。

服务端用 req.metadata().get("x-tenant") 读取；客户端 request.metadata_mut().insert(...) 写入；响应头与 trailers（grpc-status 所在）也可读写。

认证 token、request-id、租户 ID 都经这里传递；与 Interceptor 配合就是 gRPC 版的中间件鉴权体系。', '// 本地运行: cargo add tonic@0.12 tokio --features tokio/full
use std::str::FromStr;
use tonic::{metadata::MetadataValue, Request};

fn read_meta<T>(req: &Request<T>) {
    if let Some(tenant) = req.metadata().get("x-tenant") {
        println!("租户: {}", tenant.to_str().unwrap_or("?"));
    }
    if let Some(auth) = req.metadata().get("authorization") {
        println!("认证: {}", auth.to_str().unwrap_or("?"));
    }
}

fn main() {
    let mut req = Request::new(());
    req.metadata_mut().insert("x-tenant", MetadataValue::from_static("acme"));
    req.metadata_mut().insert(
        "authorization",
        MetadataValue::from_str("Bearer token123").unwrap(),
    );
    read_meta(&req);
}', '微服务', '', 89 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tonic metadata 元数据');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tonic 超时与取消', 'grpc-timeout 与 DeadlineExceeded', '客户端：request.set_timeout(Duration) 把截止时长写进 grpc-timeout 头传给服务端，超时返回 Code::DeadlineExceeded；也可用 tower 的 TimeoutLayer 包住 Channel。

服务端没有内置超时，用 tower::timeout::TimeoutLayer 作为 layer 挂载；客户端取消（drop future）会关闭对应 HTTP/2 流，服务端 future 随之被 drop。

重试只对 UNAVAILABLE、DeadlineExceeded 等瞬时错误进行，且必须考虑幂等。', '// 本地运行: cargo add tonic@0.12 tower tokio --features tokio/full
use std::time::Duration;
use tonic::Request;

// 客户端：给单次调用设置超时（类型来自 include_proto! 生成的模块）
// async fn call(client: &mut greeter_client::GreeterClient<Channel>) {
//     let mut req = Request::new(HelloRequest { name: "rust".into() });
//     req.set_timeout(Duration::from_secs(2)); // 超时返回 DeadlineExceeded
//     match client.say_hello(req).await {
//         Ok(resp) => println!("响应: {:?}", resp.into_inner().message),
//         Err(e) => println!("错误码: {:?} 信息: {}", e.code(), e.message()),
//     }
// }

// 服务端：全局超时用 tower layer
// Server::builder()
//     .layer(tower::timeout::TimeoutLayer::new(Duration::from_secs(5)))
//     .add_service(GreeterServer::new(MyGreeter))
//     .serve(addr)
//     .await?;

fn main() {
    let _req: Request<()> = Request::new(());
    println!("通过 Request::set_timeout 设置每次调用的截止时间");
}', '微服务', '', 90 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tonic 超时与取消');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tonic 健康检查与反射', '健康检查协议与服务反射', '健康检查：tonic-health 实现标准 grpc.health.v1 协议，health_reporter() 返回 (reporter, service)，reporter.set_serving::<GreeterServer<_>>() 标记就绪；K8s gRPC 探针直接依赖它。

反射：tonic-reflection 注册构建期生成的 FileDescriptorSet（build.rs 配 file_descriptor_set_path），grpcurl、Postman 无需 proto 文件即可探索调用。

两者各占一行 add_service，是生产 gRPC 标配。', '', '微服务', '', 91 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tonic 健康检查与反射');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tonic Status 错误处理', 'Code 语义与统一映射', '所有 rpc 返回 Result<Response<T>, Status>：Status::new(Code::NotFound, "用户不存在")，或 Status::invalid_argument(...) 等便捷构造。

常用码：InvalidArgument 参数错、Unauthenticated 未认证、NotFound、AlreadyExists、ResourceExhausted 限流、Unavailable 可重试、DeadlineExceeded 超时。

实践上集中实现 From<AppError> for Status 统一映射，避免每个 handler 手写。', '', '微服务', '', 92 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tonic Status 错误处理');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'protobuf 设计最佳实践', '兼容性三铁律与 buf 工具', '兼容性三铁律：字段编号只增不改不复用（删字段用 reserved）；只新增可选字段，不改已有字段的类型与编号；包名带版本（acme.user.v1）让大版本可并行部署。

风格约定：枚举首值 XXX_UNSPECIFIED=0；请求/响应独立 message（GetXxxRequest/Reply）便于各自演进；分页结构、错误详情、时间类型（Timestamp）全公司统一。

工具链：buf lint 检查风格、buf breaking 在 CI 拦截破坏性变更；大列表用流式 rpc 代替巨型 message。', '', '微服务', '', 93 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'protobuf 设计最佳实践');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'rdkafka 生产者用法', 'FutureProducer 发送确认', 'rust-rdkafka 是 librdkafka 的 Rust 封装（需系统装 C 库）：FutureProducer 配 ClientConfig 的 bootstrap.servers 创建，FutureRecord::to(topic).key(k).payload(p) 构造消息。

send 返回的 future 等待 broker 确认，拿到分区与偏移；消息 key 决定分区路由，相同 key 进同一分区保证有序。

可靠性配置：acks=all、enable.idempotence=true（幂等生产者防重）、message.timeout.ms 控制最长等待。', '// 本地运行: cargo add rdkafka tokio --features tokio/full（需要系统安装 librdkafka）
use rdkafka::config::ClientConfig;
use rdkafka::producer::{FutureProducer, FutureRecord};
use std::time::Duration;

#[tokio::main]
async fn main() {
    let producer: FutureProducer = ClientConfig::new()
        .set("bootstrap.servers", "localhost:9092")
        .set("message.timeout.ms", "5000")
        .create()
        .expect("创建生产者失败");

    let record = FutureRecord::to("orders")
        .key("user-42")
        .payload(r#"{"order_id":1001,"amount":99.5}"#);

    match producer.send(record, Duration::from_secs(0)).await {
        Ok(delivery) => println!("发送成功: {:?}", delivery),
        Err((e, _msg)) => println!("发送失败: {}", e),
    }
}', '微服务', '', 94 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'rdkafka 生产者用法');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Kafka 消费组与偏移提交', '分区分配与手动提交', '消费组（group.id 相同即同组）内分区自动分配：一个分区同一时刻只归组内一个消费者，扩容消费者超过分区数会闲置。

auto.offset.reset 决定无提交记录时从 earliest 还是 latest 开始；enable.auto.commit=false 改手动提交：业务处理成功后 commit_message，得到 at-least-once；先提交后处理则是 at-most-once。

StreamConsumer 的 recv() 是异步流式拉取；重平衡会暂停消费，处理逻辑要容忍重复消息（幂等消费）。', '// 本地运行: cargo add rdkafka tokio --features tokio/full
use rdkafka::config::ClientConfig;
use rdkafka::consumer::{CommitMode, Consumer, StreamConsumer};
use rdkafka::message::Message;

#[tokio::main]
async fn main() {
    let consumer: StreamConsumer = ClientConfig::new()
        .set("bootstrap.servers", "localhost:9092")
        .set("group.id", "order-workers")
        .set("enable.auto.commit", "false")
        .set("auto.offset.reset", "earliest")
        .create()
        .expect("创建消费者失败");

    consumer.subscribe(&["orders"]).expect("订阅失败");

    loop {
        match consumer.recv().await {
            Ok(msg) => {
                let payload = msg.payload_view::<str>().and_then(|p| p.ok()).unwrap_or("");
                println!("分区 {} 偏移 {} 内容 {}", msg.partition(), msg.offset(), payload);
                // 业务处理成功后再提交偏移，保证 at-least-once
                consumer.commit_message(&msg, CommitMode::Async).expect("提交失败");
            }
            Err(e) => println!("消费错误: {}", e),
        }
    }
}', '微服务', '', 95 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'Kafka 消费组与偏移提交');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'lapin RabbitMQ 客户端', '纯 Rust AMQP 客户端', 'lapin 是纯 Rust 的 AMQP 0-9-1 客户端：Connection::connect 建立连接，create_channel 开信道，声明 exchange/queue（durable）并绑定。

basic_publish 发送时设 delivery_mode 为 2（持久化消息），返回的 PublisherConfirm 再 await 一次可等 broker confirm。

消费用 basic_consume 得到 Consumer（Stream），处理成功 ack、失败 nack；死信队列加 TTL 兜底失败消息。', '// 本地运行: cargo add lapin tokio --features tokio/full
use lapin::{options::*, types::FieldTable, BasicProperties, Connection, ConnectionProperties};

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let conn = Connection::connect("amqp://127.0.0.1:5672", ConnectionProperties::default()).await?;
    let channel = conn.create_channel().await?;

    channel
        .queue_declare(
            "tasks",
            QueueDeclareOptions { durable: true, ..Default::default() },
            FieldTable::default(),
        )
        .await?;

    channel
        .basic_publish(
            "", "tasks",
            BasicPublishOptions::default(),
            b"发送一封邮件",
            BasicProperties::default().with_delivery_mode(2), // 持久化消息
        )
        .await?
        .await?; // 等待 broker confirm

    println!("消息已投递");
    Ok(())
}', '微服务', '', 96 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'lapin RabbitMQ 客户端');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'async-nats 消息客户端', '轻量 pub/sub 与 JetStream', 'NATS 是轻量消息系统，核心模型是主题 pub/sub：主题支持通配（greet.* 单级、 greet.> 多级）；async-nats connect 后 publish/subscribe，Subscriber 实现 Stream 直接循环消费。

内置 request/reply 模式（自动建 inbox 收件箱），适合微服务间 RPC 式调用。

JetStream 在其上提供持久化、消费位点管理、至少一次投递与回放；相比 Kafka 更轻，适合微服务内部事件总线与控制面。', '// 本地运行: cargo add async-nats tokio futures --features tokio/full
use futures::StreamExt;

#[tokio::main]
async fn main() -> Result<(), async_nats::Error> {
    let client = async_nats::connect("127.0.0.1:4222").await?;

    let mut sub = client.subscribe("greet.>").await?; // > 匹配任意后缀

    client
        .publish("greet.rust", "来自 NATS 的问候".into())
        .await?;
    client.flush().await?;

    while let Some(msg) = sub.next().await {
        println!("主题 {} 内容 {}", msg.subject, String::from_utf8_lossy(&msg.payload));
        break;
    }
    Ok(())
}', '微服务', '', 97 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'async-nats 消息客户端');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'reqwest ClientBuilder 配置', 'Client 全局复用与参数', 'Client 应全局只建一个并复用（内部维护连接池），不要每个请求新建；clone 很便宜，本质是 Arc 计数加一。

ClientBuilder 常用项：default_headers、user_agent、timeout、connect_timeout、pool_max_idle_per_host、proxy、danger_accept_invalid_certs（仅调试）。

用 .get(url).build() 可只构造 Request 不发送，便于单测与查看将发出的请求。', 'use reqwest::Client;
use std::time::Duration;

#[tokio::main]
async fn main() -> Result<(), reqwest::Error> {
    let client = Client::builder()
        .user_agent("rust-learning/1.0")
        .connect_timeout(Duration::from_secs(3))
        .timeout(Duration::from_secs(10))
        .pool_max_idle_per_host(8)
        .build()?;

    println!("Client 构建成功（clone 只是 Arc 计数 +1）");
    let _c2 = client.clone();

    // 只构造请求不发送，离线也能运行
    let req = client.get("https://httpbin.org/get").build()?;
    println!("请求方法: {} URL: {}", req.method(), req.url());
    Ok(())
}', '网络', '', 98 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'reqwest ClientBuilder 配置');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'reqwest 连接池复用', '每请求新建 Client 是大忌', 'Client 内部是 hyper 连接池：按 host 复用 keep-alive 连接，省掉重复的 TCP 与 TLS 握手。

每个请求新建 Client 会重复握手、耗尽临时端口、拖垮延迟——这是压测吞吐上不去最常见的元凶。

pool_max_idle_per_host 控制每主机空闲连接数（默认无限），pool_idle_timeout 默认 90 秒回收；高并发调大每主机连接数，记得 Client 全局共享。', '', '网络', '', 99 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'reqwest 连接池复用');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'reqwest 超时体系', '连接/整体/读取三层超时', 'reqwest 有三层超时：connect_timeout 只管建连；timeout 覆盖从发出到读完 body 的全程；read_timeout 约束两次读到数据的间隔。

关键事实：reqwest 默认没有任何超时！生产代码必须显式设置，否则一个挂死的连接就能拖垮整个服务。

超时错误用 err.is_timeout() 判定后可安全重试幂等请求；流式下载时注意整体 timeout 会掐断长下载，应改用 read_timeout。', 'use reqwest::Client;
use std::time::Duration;

#[tokio::main]
async fn main() {
    let client = Client::builder()
        .connect_timeout(Duration::from_secs(2))
        .timeout(Duration::from_secs(5))
        .build()
        .unwrap();

    // httpbin 延迟 10 秒返回，必然触发 5 秒整体超时
    match client.get("https://httpbin.org/delay/10").send().await {
        Ok(resp) => println!("状态: {}", resp.status()),
        Err(e) if e.is_timeout() => println!("请求超时（符合预期）: {}", e),
        Err(e) => println!("其他错误（沙箱无网络也属正常）: {}", e),
    }
}', '网络', '', 100 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'reqwest 超时体系');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'reqwest 重试策略', '指数退避只重试幂等请求', 'reqwest 自身不带重试：手写循环加指数退避（间隔按 2 的 n 次幂增长再加随机抖动），是标准做法。

只重试幂等请求（GET/PUT/DELETE）与瞬时错误：is_connect、is_timeout、5xx、429；429 与 503 要尊重 Retry-After 头。

设重试预算（最多 3 次、总时长上限）防止故障时重试放大流量；生产可用 reqwest-retry 中间件替代手写。', 'use std::time::Duration;

#[tokio::main]
async fn main() {
    let client = reqwest::Client::new();
    let url = "https://httpbin.org/status/200";

    let mut attempt = 0u32;
    let max_attempts = 3;

    let result = loop {
        attempt += 1;
        match client.get(url).timeout(Duration::from_secs(3)).send().await {
            Ok(resp) if resp.status().is_success() => break Ok(resp.status()),
            Ok(resp) => {
                eprintln!("第 {} 次尝试状态 {}", attempt, resp.status());
                if attempt >= max_attempts { break Err(format!("状态 {}", resp.status())); }
            }
            Err(e) => {
                eprintln!("第 {} 次尝试错误 {}", attempt, e);
                if attempt >= max_attempts { break Err(e.to_string()); }
            }
        }
        let backoff = Duration::from_millis(100 * 2u64.pow(attempt));
        println!("等待 {:?} 后重试", backoff);
        tokio::time::sleep(backoff).await;
    };

    println!("最终结果: {:?}", result);
}', '网络', '', 101 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'reqwest 重试策略');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'reqwest-middleware 中间件', '重试与日志中间件链', 'reqwest-middleware 给 reqwest 加上中间件链：ClientBuilder::new(client).with(组件).build()，请求按链序经过各中间件。

生态组件：reqwest-retry 提供 RetryTransientMiddleware 配 ExponentialBackoff 策略（自动区分瞬时错误）、reqwest-tracing 记录 tracing span。

自定义实现 Middleware trait 的 handle(req, extensions, next) 即可插入签名、缓存等逻辑，与手写循环相比更可组合。', '// 本地运行: cargo add reqwest reqwest-middleware reqwest-retry tokio --features tokio/full
use reqwest_middleware::ClientBuilder;
use reqwest_retry::{policies::ExponentialBackoff, RetryTransientMiddleware};

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let retry_policy = ExponentialBackoff::builder()
        .retry_bounds(std::time::Duration::from_millis(200), std::time::Duration::from_secs(2))
        .build_with_max_retries(3);

    let client = ClientBuilder::new(reqwest::Client::new())
        .with(RetryTransientMiddleware::new_with_policy(retry_policy))
        .build();

    let resp = client.get("https://httpbin.org/status/503").send().await?;
    println!("重试后的最终状态: {}", resp.status());
    Ok(())
}', '网络', '', 102 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'reqwest-middleware 中间件');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'reqwest 流式下载', 'chunk 循环边下边写盘', '大文件下载别用 resp.bytes() 全量进内存：resp.chunk() 循环读一块写一块，内存恒定；开启 stream feature 则可用 bytes_stream() 配 StreamExt。

写盘用 tokio::fs::File 加 write_all；content_length() 给出总大小可算进度条；取消下载直接 drop 掉 future 即可。

配合 read_timeout（而非整体 timeout）约束读速，避免慢连接永久占用。', 'use tokio::io::AsyncWriteExt;

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let url = "https://httpbin.org/bytes/102400";
    let resp = match reqwest::get(url).await {
        Ok(r) => r,
        Err(e) => {
            println!("网络不可用（沙箱环境正常现象）: {}", e);
            return Ok(());
        }
    };

    println!("总大小: {:?} 字节", resp.content_length());
    let mut resp = resp;
    let path = std::env::temp_dir().join("dl.bin");
    let mut file = tokio::fs::File::create(&path).await?;
    let mut total = 0usize;

    while let Some(chunk) = resp.chunk().await? {
        file.write_all(&chunk).await?;
        total += chunk.len();
    }
    println!("下载完成，共 {} 字节，存于 {}", total, path.display());
    Ok(())
}', '网络', '', 103 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'reqwest 流式下载');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'reqwest multipart 上传', 'multipart::Form 构造上传', 'reqwest::multipart::Form 构造 multipart/form-data：text(k, v) 加普通字段，part(name, Part) 加文件字段。

Part::bytes(数据).file_name("a.txt").mime_str("text/plain")? 精确控制文件名与类型；Part::stream 可流式上传大文件不占内存。

.send() 前 reqwest 自动设置 boundary 与 Content-Type；配合流式与进度回调可做大文件上传器。', 'use reqwest::multipart::{Form, Part};

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let part = Part::bytes(b"hello upload".to_vec())
        .file_name("hello.txt")
        .mime_str("text/plain")?;

    let form = Form::new()
        .text("desc", "演示文件")
        .part("file", part);

    match reqwest::Client::new()
        .post("https://httpbin.org/post")
        .multipart(form)
        .send()
        .await
    {
        Ok(resp) => println!("上传状态: {}", resp.status()),
        Err(e) => println!("网络不可用（沙箱正常）: {}", e),
    }
    Ok(())
}', '网络', '', 104 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'reqwest multipart 上传');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'reqwest 代理与 Cookie', 'Proxy 与 Cookie 管理', '代理：Proxy::http/https/all 按协议分流，basic_auth 给代理认证，no_proxy 排除内网地址；抓包调试配 mitmproxy 时加 danger_accept_invalid_certs(true)（仅限调试）。

Cookie 两种用法：开 cookies feature 后 cookie_store(true) 自动管理会话 Cookie；手动场景直接设 Cookie 头或用 cookie::Jar。

环境变量 HTTP_PROXY/HTTPS_PROXY 也会被 reqwest 自动读取。', 'use reqwest::{Client, Proxy};

#[tokio::main]
async fn main() -> Result<(), reqwest::Error> {
    let client = Client::builder()
        // 所有 http 请求走本地代理（如 mitmproxy / clash）
        .proxy(Proxy::http("http://127.0.0.1:7890")?)
        .build()?;

    let req = client
        .get("http://example.com/")
        .header("Cookie", "session=abc123; theme=dark") // 手动携带 Cookie
        .build()?;

    println!("将经由代理发送: {} {}", req.method(), req.url());
    println!("Cookie 头: {:?}", req.headers().get("cookie").unwrap());
    Ok(())
}', '网络', '', 105 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'reqwest 代理与 Cookie');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'async-graphql 概念', '单端点精确取数的 API 范式', 'GraphQL：单一 /graphql 端点，客户端用查询语言精确声明所需字段与嵌套，一次请求取齐数据，解决 REST 的多端点往返与 over-fetching。

async-graphql 是主流实现：#[Object] 宏把 struct 方法暴露为字段，Query/Mutation/Subscription 三类根，Schema::build(...).finish() 构建；async_graphql_axum 提供 axum 集成与 Playground。

DataLoader 防 N+1；Schema 自描述可内省出文档；缓存与字段级鉴权比 REST 复杂是主要代价。', '', 'Web', '', 106 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'async-graphql 概念');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'WebAssembly 与 wasm-bindgen', 'Rust 跑在浏览器里', 'Rust 编译到 wasm32-unknown-unknown 目标得到 .wasm；wasm-bindgen 生成 JS 胶水代码，#[wasm_bindgen] 标注的函数可直接被前端 import 调用。

wasm-pack build --target web 一键产出 npm 风格包；前端 init() 后即可当普通模块用，字符串等类型自动转换。

适合把解析器、压缩、加密、游戏逻辑等 CPU 密集代码跑在浏览器；服务端场景另有 wasmtime 运行时与 WASI 标准。', '// 本地运行: cargo add wasm-bindgen && cargo install wasm-pack
// 编译: wasm-pack build --target web
use wasm_bindgen::prelude::*;

#[wasm_bindgen]
pub fn greet(name: &str) -> String {
    format!("你好, {}! 来自 Rust/WASM", name)
}

#[wasm_bindgen]
pub fn fib(n: u32) -> u64 {
    let (mut a, mut b) = (0u64, 1u64);
    for _ in 0..n {
        let t = a + b;
        a = b;
        b = t;
    }
    a
}
// JS 侧用法:
// import init, { greet, fib } from ''./pkg/demo.js'';
// await init();
// console.log(greet(''world''), fib(50));', 'Web', '', 107 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'WebAssembly 与 wasm-bindgen');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'AWS Lambda Rust 运行时', '毫秒级冷启动的无服务器', 'AWS 官方 lambda_runtime crate：handler 是 async fn(LambdaEvent<T>) -> Result<R, Error>，serde 自动处理事件 JSON 与响应序列化。

cargo lambda 工具负责本地构建打包（zig 交叉编译到 arm64），cargo lambda build 产出可直接上传的 bootstrap。

Rust 冷启动仅几毫秒、内存占用极低，单位成本优于 Node/Java；API Gateway、SQS、EventBridge 等事件类型由 aws_lambda_events crate 提供。', '// 本地运行: cargo add lambda_runtime serde_json tokio --features tokio/full
// 部署: cargo install cargo-lambda && cargo lambda build --release --arm64
use lambda_runtime::{service_fn, Error, LambdaEvent};
use serde_json::{json, Value};

async fn handler(event: LambdaEvent<Value>) -> Result<Value, Error> {
    let name = event.payload["name"].as_str().unwrap_or("world");
    Ok(json!({ "message": format!("hello {}", name) }))
}

#[tokio::main]
async fn main() -> Result<(), Error> {
    lambda_runtime::run(service_fn(handler)).await
}', '微服务', '', 108 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'AWS Lambda Rust 运行时');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'HTTP/2 与 HTTP/3 演进', '多路复用到 QUIC 的演进', 'HTTP/2：二进制分帧，单 TCP 连接内多路复用多个 stream，HPACK 头部压缩，解决 HTTP/1.1 应用层队头阻塞与头部冗余；gRPC 依赖它的流与 trailer 能力。

但 TCP 层队头阻塞仍在（一个丢包全连接等待）。HTTP/3 改跑 QUIC（UDP 之上）：各流独立互不阻塞、TLS 1.3 内建支持 0-RTT、连接以 CID 标识切换网络不中断。

浏览器侧 H3 流量占比已相当高；Rust 有 quinn（QUIC 实现）、h3 crate，reqwest 也在实验性支持 HTTP/3；内网服务用 H2 已足够。', '', '网络', '', 109 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'HTTP/2 与 HTTP/3 演进');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '反向代理与负载均衡', 'TLS 终止与 L4/L7 调度', '反向代理作为统一入口：TLS 终止、按域名/路径路由、压缩缓存、WAF 与限流；代表有 Nginx/Caddy/Envoy，Rust 实现有 Cloudflare 开源的 Pingora 与 sozu。

负载均衡分 L4（TCP 透传，快但不感知 HTTP）与 L7（按路径/header 路由）；算法有轮询、最少连接、一致性哈希（会话亲和场景）。

后端获取真实客户端 IP 靠 X-Forwarded-For/Forwarded 头：axum 用 ConnectInfo<SocketAddr> 拿直连 IP，只在信任代理链时才解析 XFF——直接信任客户端自报的 XFF 是常见安全错误。', '', '网络', '', 110 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '反向代理与负载均衡');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sqlx query! 编译期检查', '宏在编译期连库校验 SQL 与类型', 'query!("SELECT id, name FROM users WHERE id = $1", 1i64) 不只是执行 SQL：sqlx 在编译时连接真实数据库，把语句发给服务器解析，校验表、列、参数类型是否真实存在，并把结果集映射成一个编译器生成的匿名结构体，字段名与类型完全对齐。

列的类型自动推导：TEXT 对应 String、INT8 对应 i64；可空列会映射成 Option<T>，如果忘了这一点会在编译期直接报错提示你加 Option。

相比运行时才知道 SQL 写错的 query 函数，宏把数据库 schema 变成了类型系统的一部分，重构表结构后跑一遍 cargo check 就能找出所有受影响的调用点。', '// 本地运行: cargo add sqlx --features runtime-tokio,postgres,macros
use sqlx::PgPool;

#[tokio::main]
async fn main() -> Result<(), sqlx::Error> {
    // 编译时需要 DATABASE_URL 指向真实数据库（或 .sqlx 离线缓存）
    let pool = PgPool::connect("postgres://postgres:postgres@localhost/demo").await?;

    let row = sqlx::query!("SELECT id, name FROM users WHERE id = $1", 1i64)
        .fetch_one(&pool)
        .await?;

    println!("id={} name={}", row.id, row.name); // 字段直接来自查询结果
    Ok(())
}', '数据库', '', 111 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'sqlx query! 编译期检查');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sqlx 离线模式 SQLX_OFFLINE', '无数据库也能编译 query! 宏', 'query! 宏默认要求编译机能连上数据库，CI 构建和 Docker 打包时这是常见痛点。解决方法是离线模式：先在能连库的环境执行 cargo sqlx prepare，sqlx 会把每条 SQL 的元数据（列名、类型、可空性）序列化成 JSON 存进 .sqlx/ 目录。

把 .sqlx/ 提交进版本库后，设环境变量 SQLX_OFFLINE=true，宏就不再连库，直接从缓存读取元数据完成类型检查。

典型流程：本地开发保持连库实时校验；CI 里用离线模式编译。注意每次修改 SQL 或表结构后都要重新执行 cargo sqlx prepare，否则编译会因缓存与代码不一致而报错。', '// 本地运行: cargo install sqlx-cli && cargo sqlx prepare
// 先在有数据库的机器上执行 cargo sqlx prepare，生成 .sqlx/ 并提交
// 之后 CI 中无需数据库即可编译：
//   SQLX_OFFLINE=true cargo build --release

fn main() {
    println!("SQLX_OFFLINE=true 时 query! 宏从 .sqlx/*.json 读取查询元数据");
    println!("cache miss 会报 error: failed to read query data，提示重新 prepare");
}', '数据库', '', 112 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'sqlx 离线模式 SQLX_OFFLINE');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sqlx query_as 与 FromRow', 'derive 宏把行映射为业务结构体', '运行时查询不想用编译期宏时，sqlx::query_as::<_, User>("SELECT ...") 可以把结果行直接映射成自定义结构体，前提是 User 实现了 FromRow trait。

给结构体加 #[derive(sqlx::FromRow)] 即可获得默认实现：按字段名匹配列名，类型走 Decode + Type 约束。字段名对不上可用 #[sqlx(rename = "user_name")] 指定列名。

FromRow 是逐行反射式映射，比 query! 少了编译期校验，但换来零数据库依赖的编译体验，且同一个结构体可以服务多条不同 SQL，是业务代码里最常见的组合。', '// 本地运行: cargo add sqlx --features runtime-tokio,sqlite
use sqlx::FromRow;

#[derive(FromRow, Debug)]
struct User {
    id: i64,
    name: String,
    email: Option<String>, // 可空列必须是 Option
}

#[tokio::main]
async fn main() -> Result<(), sqlx::Error> {
    let pool = sqlx::SqlitePool::connect("sqlite::memory:").await?;
    sqlx::query("CREATE TABLE users (id INTEGER PRIMARY KEY, name TEXT NOT NULL, email TEXT)")
        .execute(&pool).await?;
    sqlx::query("INSERT INTO users (name, email) VALUES (?, ?)")
        .bind("alice").bind("a@ex.com").execute(&pool).await?;

    let users: Vec<User> = sqlx::query_as::<_, User>("SELECT * FROM users ORDER BY id")
        .fetch_all(&pool).await?;
    println!("{:?}", users);
    Ok(())
}', '数据库', '', 113 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'sqlx query_as 与 FromRow');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sqlx 连接池 PgPoolOptions', 'max_connections 与超时参数调优', 'PgPool::connect 是便捷入口，生产环境更常用 PgPoolOptions 精细控制：max_connections 限制池大小（默认 10，通常设为数据库 max_connections 除以实例数再留余量），min_connections 维持热连接避免冷启动。

acquire_timeout 控制取连接的等待上限（默认 30 秒），超时返回 PoolTimedOut 错误而不是无限阻塞；idle_timeout 与 max_lifetime 负责回收闲置和超龄连接，避免拿到被服务端断开的僵尸连接。

Pool 内部是 Arc，clone 几乎零成本，直接作为 axum 的 State 传给每个 handler 即可，无需再包一层 Arc。', '// 本地运行: cargo add sqlx --features runtime-tokio,postgres
use std::time::Duration;
use sqlx::postgres::PgPoolOptions;

#[tokio::main]
async fn main() -> Result<(), sqlx::Error> {
    let pool = PgPoolOptions::new()
        .max_connections(20)
        .min_connections(2)
        .acquire_timeout(Duration::from_secs(3))
        .idle_timeout(Duration::from_secs(600))
        .max_lifetime(Duration::from_secs(1800))
        .connect("postgres://postgres:postgres@localhost/demo")
        .await?;

    println!("池大小上限: {}", pool.size());
    let n: (i64,) = sqlx::query_as("SELECT 1").fetch_one(&pool).await?;
    println!("select 1 => {}", n.0);
    Ok(())
}', '数据库', '', 114 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'sqlx 连接池 PgPoolOptions');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sqlx 事务管理', 'begin、commit 与 drop 即回滚', 'pool.begin().await 开启事务，返回 Transaction 对象。事务内执行 SQL 时把 &mut *tx 传给 execute 系列方法（0.7 起需要显式解引用成连接）。

提交调用 tx.commit().await；不显式提交而直接 drop 掉 Transaction，sqlx 会自动发出 ROLLBACK，即使中途 return Err 或 panic 展开也不会留下半提交状态，这是它比手写 BEGIN/COMMIT 安全的核心原因。

事务可以嵌套：在 Transaction 上再 begin 会创建 savepoint，内层失败只回滚到保存点。跨函数传事务时用泛型 Executor 或直接传 &mut Transaction<''_, Postgres>。', '// 本地运行: cargo add sqlx --features runtime-tokio,postgres
use sqlx::PgPool;

async fn transfer(pool: &PgPool, from: i64, to: i64, amount: i64) -> Result<(), sqlx::Error> {
    let mut tx = pool.begin().await?;

    sqlx::query("UPDATE accounts SET balance = balance - $1 WHERE id = $2")
        .bind(amount).bind(from)
        .execute(&mut *tx).await?;

    sqlx::query("UPDATE accounts SET balance = balance + $1 WHERE id = $2")
        .bind(amount).bind(to)
        .execute(&mut *tx).await?;

    tx.commit().await?; // 任一步出错提前 return，tx 被 drop 自动回滚
    Ok(())
}

fn main() {
    println!("transfer 演示了 sqlx 事务：begin -> execute(&mut *tx) -> commit");
}', '数据库', '', 115 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'sqlx 事务管理');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sqlx-cli 迁移管理', 'migrate run 按序执行版本化 SQL', 'sqlx-cli 是官方命令行工具：cargo install sqlx-cli 安装后，sqlx migrate add create_users 会生成 migrations/20240101xxxxxx_create_users.sql，把 DDL 写进去即可。

sqlx migrate run 按文件名顺序执行未跑过的迁移，并在数据库的 _sqlx_migrations 表里记录版本与校验和；revert 回滚最后一个带 down 段的迁移（文件里用 -- Add Migration / -- Revert Migration 分段）。

程序内嵌迁移用 sqlx::migrate!("./migrations") 宏，把 SQL 文件编译进二进制，启动时调 .run(&pool) 自动补齐——部署单二进制应用时非常顺手。checksum 不匹配会直接报错，禁止悄悄改过已执行的迁移。', '// 本地运行: cargo add sqlx --features runtime-tokio,postgres,macros,migrate
use sqlx::PgPool;

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let pool = PgPool::connect("postgres://postgres:postgres@localhost/demo").await?;

    // migrations/ 目录下的 .sql 文件在编译期被打包进二进制
    sqlx::migrate!("./migrations").run(&pool).await?;

    println!("迁移完成，_sqlx_migrations 表记录了已执行版本");
    Ok(())
}', '数据库', '', 116 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'sqlx-cli 迁移管理');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sqlx LISTEN NOTIFY', 'PgListener 接收 PostgreSQL 通知', 'PostgreSQL 的 LISTEN/NOTIFY 提供轻量级发布订阅：PgListener::connect 建立专用连接后，listener.listen("events") 订阅频道，之后循环 listener.recv().await 就能拿到 PgNotification，含 channel、payload 和发送方进程号。

任何会话执行 NOTIFY events, ''payload'' 或 SELECT pg_notify(''events'', ''...'')，订阅者几乎实时收到。适合缓存失效广播、任务队列唤醒、进度推送等场景。

注意通知不持久化：没有订阅者在线时发出的通知会丢失，需要可靠投递还是要用队列表或消息中间件。连接断开需重连并重新 LISTEN，sqlx 的 PgListener 会自动重连并恢复订阅。', '// 本地运行: cargo add sqlx --features runtime-tokio,postgres
use sqlx::postgres::PgListener;

#[tokio::main]
async fn main() -> Result<(), sqlx::Error> {
    let mut listener =
        PgListener::connect("postgres://postgres:postgres@localhost/demo").await?;
    listener.listen("events").await?;
    println!("已订阅 events 频道，等待通知...");

    loop {
        let n = listener.recv().await?;
        println!("收到: channel={} payload={}", n.channel(), n.payload());
    }
}', '数据库', '', 117 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'sqlx LISTEN NOTIFY');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sqlx SQLite 与 MySQL 差异', '占位符、自增与类型系统的坑', 'sqlx 用统一 API 屏蔽了三库差异，但 SQL 方言差异仍在：占位符 PostgreSQL 用 $1、$2，MySQL 和 SQLite 用 ?；绑定参数顺序都必须与出现次序一致。

自增主键：MySQL 用 AUTO_INCREMENT，SQLite 用 INTEGER PRIMARY KEY AUTOINCREMENT，PostgreSQL 用 SERIAL/IDENTITY 且取回插入 ID 要 RETURNING id，而 MySQL 用 last_insert_id()。

类型系统差异更大：SQLite 是动态类型（TEXT/INTEGER/REAL/BLOB），布尔存成 0/1；MySQL 的 DATETIME 不带时区；PostgreSQL 类型最严格。跨库项目建议把 SQL 按库分开维护，或用 sea-orm 这类抽象层。', '// 本地运行: cargo add sqlx --features runtime-tokio,sqlite
#[tokio::main]
async fn main() -> Result<(), sqlx::Error> {
    // SQLite 与 MySQL 都用 ? 占位符，只有 PostgreSQL 是 $1
    let pool = sqlx::SqlitePool::connect("sqlite::memory:").await?;
    sqlx::query("CREATE TABLE t (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT)")
        .execute(&pool).await?;

    let r = sqlx::query("INSERT INTO t (name) VALUES (?)")
        .bind("alice").execute(&pool).await?;
    // SQLite/MySQL 取自增 ID 的方式；PostgreSQL 要在 SQL 里写 RETURNING id
    println!("last_insert_rowid = {}", r.last_insert_rowid());
    Ok(())
}', '数据库', '', 118 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'sqlx SQLite 与 MySQL 差异');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sqlx QueryBuilder 动态 SQL', '运行时拼接带绑定的安全 SQL', '筛选条件可选、排序字段动态的场景，写死一条 SQL 不现实。sqlx::QueryBuilder 让你分段拼装：先 push 固定前缀，再按条件 push 片段并用 push_bind 追加参数，占位符编号自动维护，杜绝注入。

push_values 批量展开多行 VALUES，适合批量插入；build() 生成可执行的 Query，build_query_as::<T>() 则直接映射结构体。

对比字符串 format! 拼 SQL，QueryBuilder 所有用户输入都走绑定参数；对比 query! 宏，它牺牲编译期校验换取灵活性，两者常在同个项目里分工使用。', '// 本地运行: cargo add sqlx --features runtime-tokio,postgres
use sqlx::{Postgres, QueryBuilder};

#[derive(Debug, sqlx::FromRow)]
struct User { id: i64, name: String, age: i32 }

async fn search(pool: &sqlx::PgPool, name: Option<&str>, min_age: Option<i32>)
    -> Result<Vec<User>, sqlx::Error>
{
    let mut qb: QueryBuilder<Postgres> =
        QueryBuilder::new("SELECT id, name, age FROM users WHERE 1=1");
    if let Some(n) = name {
        qb.push(" AND name LIKE ").push_bind(format!("%{n}%"));
    }
    if let Some(a) = min_age {
        qb.push(" AND age >= ").push_bind(a);
    }
    qb.push(" ORDER BY id LIMIT 50");
    qb.build_query_as::<User>().fetch_all(pool).await
}

fn main() { println!("QueryBuilder 按条件动态拼接并自动编号占位符"); }', '数据库', '', 119 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'sqlx QueryBuilder 动态 SQL');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sqlx fetch 流式读取', 'fetch 返回 Stream 边读边处理', 'fetch_all 把整个结果集物化成 Vec，千万行表直接内存爆炸。query 的 fetch(&pool) 返回一个实现 Stream trait 的流，行数据按数据库游标一批批到达，配合 futures::StreamExt 的 while let Some(row) = stream.next().await 逐行消费。

流式读取期间底层连接被独占借用，直到流结束才归还池——大结果集处理慢会拖住一个连接，必要时给连接池留出余量。

按块处理可用 fetch_many，它产出 Either<QueryResult, Row>，既能拿到每行也能拿到执行统计。导数据、ETL、大表遍历都应优先流式而非 fetch_all。', '// 本地运行: cargo add sqlx futures --features sqlx/runtime-tokio,sqlx/postgres
use futures::TryStreamExt;
use sqlx::Row;

#[tokio::main]
async fn main() -> Result<(), sqlx::Error> {
    let pool = sqlx::PgPool::connect("postgres://postgres:postgres@localhost/demo").await?;

    let mut rows = sqlx::query("SELECT id, name FROM users ORDER BY id").fetch(&pool);
    let mut count = 0u64;
    while let Some(row) = rows.try_next().await? {
        let name: String = row.get("name");
        count += 1;
        if count <= 3 { println!("row: {name}"); }
    }
    println!("共流式读取 {count} 行，内存占用恒定");
    Ok(())
}', '数据库', '', 120 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'sqlx fetch 流式读取');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sea-orm 实体 Entity', 'DeriveEntityModel 定义表映射', 'sea-orm 的实体三件套由 #[derive(DeriveEntityModel)] 一次生成：Entity 单元结构体代表表本身，Model 结构体代表一行数据，Column 枚举代表每个列。表名默认取模块名，主键用 #[sea_orm(primary_key)] 标注。

Column 枚举自动生成列名映射，写查询时用 Column::Name.eq("alice") 表达 WHERE name = ''alice''，全部编译期检查，重构列名一处改全项目跟着报错。

实体通常放在独立 crate（entity/）里由 sea-orm-cli generate entity 从现有数据库反向生成，也可手写。它和 Model 分离的设计让 ActiveModel（可编辑态）与 Model（只读快照）职责分明。', '// 本地运行: cargo add sea-orm --features sqlx-sqlite,runtime-tokio
use sea_orm::entity::prelude::*;

#[derive(Clone, Debug, PartialEq, DeriveEntityModel)]
#[sea_orm(table_name = "users")]
pub struct Model {
    #[sea_orm(primary_key)]
    pub id: i32,
    pub name: String,
    pub email: Option<String>,
}

#[derive(Copy, Clone, Debug, EnumIter, DeriveRelation)]
pub enum Relation {}

impl ActiveModelBehavior for ActiveModel {}

fn main() {
    use sea_orm::IdenStatic;
    println!("表名: {}", <Entity as EntityTrait>::table_name());
    println!("列名: {}", Column::Name.as_str());
}', '数据库', '', 121 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'sea-orm 实体 Entity');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sea-orm ActiveModel', 'Set 标记改动字段的写入模型', 'ActiveModel 是 sea-orm 的写入载体：每个字段是 ActiveValue，只有被 Set 标记的字段才会出现在最终 SQL 里，未动的字段生成 UPDATE 时不触碰，避免整行覆盖。

从已有 Model 调 .into_active_model() 变成可编辑态；新建则字段逐个 Set。insert(entity)、update(entity) 返回执行结果，update 后 ActiveModel 上的值会同步数据库生成的默认值。

删除用 entity::Model 直接 .delete(db) 或 Entity::delete_by_id(1).exec(db)。Set/Unchanged/NotSet 三态设计是 sea-orm 区别于 sqlx 手写 UPDATE 的核心便利，部分更新不用再手写只含变更列的 SQL。', '// 本地运行: cargo add sea-orm --features sqlx-sqlite,runtime-tokio
use sea_orm::{entity::*, query::*, Database, Set};

mod user {
    use sea_orm::entity::prelude::*;
    #[derive(Clone, Debug, PartialEq, DeriveEntityModel)]
    #[sea_orm(table_name = "users")]
    pub struct Model {
        #[sea_orm(primary_key)]
        pub id: i32,
        pub name: String,
    }
    #[derive(Copy, Clone, Debug, EnumIter, DeriveRelation)]
    pub enum Relation {}
    impl ActiveModelBehavior for ActiveModel {}
}

#[tokio::main]
async fn main() -> Result<(), DbErr> {
    let db = Database::connect("sqlite::memory:").await?;
    db.execute(sea_orm::Statement::from_string(
        sea_orm::DatabaseBackend::Sqlite,
        "CREATE TABLE users (id INTEGER PRIMARY KEY, name TEXT NOT NULL)".to_owned(),
    )).await?;

    let am = user::ActiveModel { name: Set("alice".into()), ..Default::default() };
    let res = user::Entity::insert(am).exec(&db).await?;
    println!("插入 id={}", res.last_insert_id);
    Ok(())
}', '数据库', '', 122 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'sea-orm ActiveModel');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sea-orm 查询构建器', 'find、filter 与 order_by 链式组合', 'Entity::find() 返回 Select 构建器：.filter(Column::Age.gte(18)) 追加条件（多次调用默认 AND，or 用 Condition::any()），.order_by_desc(Column::Id) 排序，.paginate(db, 20) 得到 Paginator 用 fetch_page(0) 取页。

查询结果三选一：one(db) 返回 Option<Model>、all(db) 返回 Vec<Model>、into_tuple() 只要部分列的元组。只取单列用 find().select_only().column(Column::Name).into_tuple::<String>()。

复杂条件用 Condition::all().add(...).add(Option 条件) 组合，sea-orm 会忽略 None 项，天然支持动态筛选。生成的 SQL 可通过 .build(DbBackend::Postgres).to_string() 打印调试。', '// 本地运行: cargo add sea-orm --features sqlx-sqlite,runtime-tokio
use sea_orm::{prelude::*, Condition, Database, Set};

mod user {
    use sea_orm::entity::prelude::*;
    #[derive(Clone, Debug, PartialEq, DeriveEntityModel)]
    #[sea_orm(table_name = "users")]
    pub struct Model {
        #[sea_orm(primary_key)]
        pub id: i32,
        pub name: String,
    }
    #[derive(Copy, Clone, Debug, EnumIter, DeriveRelation)]
    pub enum Relation {}
    impl ActiveModelBehavior for ActiveModel {}
}

#[tokio::main]
async fn main() -> Result<(), DbErr> {
    let db = Database::connect("sqlite::memory:").await?;
    db.execute(sea_orm::Statement::from_string(
        sea_orm::DatabaseBackend::Sqlite,
        "CREATE TABLE users (id INTEGER PRIMARY KEY, name TEXT NOT NULL)".to_owned(),
    )).await?;

    for n in ["alice", "bob", "carol"] {
        user::Entity::insert(user::ActiveModel {
            name: Set(n.into()), ..Default::default()
        }).exec(&db).await?;
    }

    let hits = user::Entity::find()
        .filter(Condition::all().add(user::Column::Name.contains("o")))
        .order_by_desc(user::Column::Id)
        .all(&db).await?;
    println!("匹配 {} 条: {:?}", hits.len(),
        hits.iter().map(|u| u.name.as_str()).collect::<Vec<_>>());
    Ok(())
}', '数据库', '', 123 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'sea-orm 查询构建器');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sea-orm 关联 Relation', 'find_with_related 自动 JOIN 加载', '在实体里用 #[derive(DeriveRelation)] 声明关联：#[sea_orm(has_many = "super::post::Entity")] 表示一对多，BelongsTo 配 #[sea_orm(from = "Column::UserId", to = "user::Column::Id")] 定义外键指向。

查询时 find_with_related(post::Entity).all(db) 一次查出父子两层，返回 Vec<(user::Model, Vec<post::Model>)>；find_also_related 用于 BelongsTo/HasOne，返回 (A, Option<B>)。

也可用 find_linked 走 Related trait 手动 join。相比 sqlx 手写 JOIN 再手工组装嵌套结构，sea-orm 把对象图加载变成了声明式 API，代价是实体间需要互相引用定义。', '', '数据库', '', 124 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'sea-orm 关联 Relation');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sea-orm 迁移 MigratorTrait', 'Rust 代码描述 schema 演进', 'sea-orm 的迁移写在 migration/ crate 里：每个迁移实现 MigrationTrait 的 up/down 两个方法，用 SchemaManager 的 create_table / alter_table 以 Rust DSL 描述变更，方言无关，同一套代码可跑 SQLite 和 PostgreSQL。

Migrator 结构体实现 MigratorTrait，migrations() 返回按序排列的迁移列表；程序启动时 Migrator::up(db, None).await 应用全部未执行迁移，状态记录在 seaql_migrations 表。

sea-orm-cli migrate init/generate 生成骨架，migrate up/down/status 命令管理。相比 sqlx 的纯 SQL 文件，sea-orm 迁移能复用 Rust 类型与逻辑（如批量数据修正），但复杂 DDL 仍可 exec_stmt 直接执行 SQL。', '', '数据库', '', 125 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'sea-orm 迁移 MigratorTrait');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sea-orm 对比 sqlx 选型', 'ORM 抽象与手写 SQL 的取舍', 'sqlx 是编译期校验的 SQL 工具箱：你写 SQL，它保证类型对齐。控制力最强、性能可预测、学习成本低，但 CRUD 样板多，实体映射和关联加载都要自己动手。

sea-orm 构建在 sqlx 之上，提供实体、ActiveModel、关联加载、方言无关迁移等 ORM 能力，适合 CRUD 密集的后台系统与需要多数据库支持的项目；代价是抽象层带来生成 SQL 不可控、复杂查询仍需 fallback 到手写。

经验法则：报表、ETL、极致性能路径用 sqlx 手写；管理后台、领域模型明确的业务用 sea-orm；两者可共存——sea-orm 的 db 连接能直接执行原生 Statement 拿回强类型结果。', '', '数据库', '', 126 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'sea-orm 对比 sqlx 选型');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'diesel schema! 与 DSL', '编译期类型安全查询构建', 'diesel 的核心是 diesel::table! 宏：table! { users (id) { id -> Int4, name -> Varchar, } } 声明表结构后，diesel DSL 让 SQL 成为类型安全的 Rust 表达式——users.filter(name.eq("alice")).order(id.desc())。

查询用 diesel::query_dsl 系列方法组合，load::<User>(&mut conn) 执行并映射。所有拼接在编译期检查列存在性与类型匹配，schema 变更后 cargo check 直接指出全部受影响代码。

多表 join 用 join(users::table.on(...))，select 指定列子集。diesel 是同步库，阻塞 IO 需要放进 spawn_blocking 或用 diesel-async；它的类型体操较重，编译慢是常见吐槽点。', '// 本地运行: cargo add diesel --features sqlite,r2d2
diesel::table! {
    users (id) {
        id -> Integer,
        name -> Text,
    }
}

use diesel::prelude::*;

#[derive(Queryable, Debug)]
struct User { id: i32, name: String }

fn main() -> QueryResult<()> {
    let mut conn = SqliteConnection::establish(":memory:")?;
    diesel::sql_query("CREATE TABLE users (id INTEGER PRIMARY KEY, name TEXT NOT NULL)")
        .execute(&mut conn)?;
    diesel::sql_query("INSERT INTO users (name) VALUES (''alice''), (''bob'')")
        .execute(&mut conn)?;

    use self::users::dsl::*;
    let list: Vec<User> = users.filter(name.ne("")).load(&mut conn)?;
    println!("{:?}", list);
    Ok(())
}', '数据库', '', 127 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'diesel schema! 与 DSL');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'diesel Insertable 插入', 'derive 宏生成安全 INSERT', '#[derive(Insertable)] 加 #[diesel(table_name = users)] 让结构体变成可插入载体：字段名对应列名，跳过主键等自增字段只需不定义它们。new_user.into(users).values(&new_user) 生成 INSERT。

批量插入直接传切片：insert_into(users).values(&vec_of_new_users)，diesel 展开成多行 VALUES。PostgreSQL 下可 .returning(User::as_returning()) 取回完整行（含数据库生成的默认值）。

可选字段用 Option<T>：None 时该列不出现在 INSERT 中，落库为 DEFAULT。update 侧对应 #[derive(AsChangeset)]，同样只更新 Set 了的字段语义，与 sea-orm 的 ActiveValue 思路异曲同工。', '// 本地运行: cargo add diesel --features sqlite
diesel::table! {
    users (id) {
        id -> Integer,
        name -> Text,
    }
}

use diesel::prelude::*;

#[derive(Queryable, Debug)]
struct User {
    id: i32,
    name: String,
}

#[derive(Insertable)]
#[diesel(table_name = users)]
struct NewUser<''a> {
    name: &''a str, // 不含自增 id，只插入 name 列
}

fn main() -> QueryResult<()> {
    let mut conn = SqliteConnection::establish(":memory:")?;
    diesel::sql_query(
        "CREATE TABLE users (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL)")
        .execute(&mut conn)?;

    diesel::insert_into(users::table)
        .values(&[NewUser { name: "alice" }, NewUser { name: "bob" }])
        .execute(&mut conn)?;

    use users::dsl::*;
    let all: Vec<User> = users.order(id.asc()).load(&mut conn)?;
    println!("{:?}", all);
    Ok(())
}', '数据库', '', 128 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'diesel Insertable 插入');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'diesel Queryable 与可查询派生', '行到结构体的映射规则', '#[derive(Queryable)] 按位置把结果行映射到结构体字段，顺序必须与 select 的列顺序严格一致——这是 diesel 最常见的坑，列序错了会得到类型错误或错位数据。字段类型必须实现 FromSqlRow。

更稳的做法是 #[derive(QueryableByName)] 配合 #[diesel(sql_type = Integer)] 按列名映射，用于 sql_query 原生 SQL；或 select 时显式列清单 (id, name) 与结构体一一对应。

嵌套结构用 #[diesel(embed)] 支持 Joined 查询的扁平结果映射。Queryable 只管「读出」，写入走 Insertable/AsChangeset，读写模型分离让 diesel 结构体通常拆得很细。', '', '数据库', '', 129 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'diesel Queryable 与可查询派生');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'diesel r2d2 连接池', '同步生态的池化方案', 'diesel 自带 r2d2 集成：实现 ConnectionManager<PgConnection> 后 r2d2::Pool::builder().max_size(16).build(manager) 得到池，conn.get() 借出连接（PooledConnection，实现 DerefMut 到 Connection），用完 drop 自动归还。

池大小按 (CPU 核数 * 2) + 磁盘数 的经验值起步，再按压测调整；r2d2 的 connection_timeout 控制借出等待，超时返回错误而不是死等。

diesel 2.x 起也提供死掉的 mobc/deadpool-diesel 等替代池。在 tokio 应用里使用 r2d2 借出的连接做阻塞查询必须包 spawn_blocking，否则占住 worker 线程拖垮整个运行时。', '// 本地运行: cargo add diesel r2d2 --features diesel/sqlite,diesel/r2d2
use diesel::prelude::*;
use diesel::r2d2::{ConnectionManager, Pool};

fn main() -> Result<(), Box<dyn std::error::Error>> {
    let manager = ConnectionManager::<SqliteConnection>::new(":memory:");
    let pool = Pool::builder().max_size(4).build(manager)?;

    let mut conn = pool.get()?; // 从池中借出，drop 时归还
    diesel::sql_query("CREATE TABLE t (id INTEGER PRIMARY KEY)").execute(&mut conn)?;
    println!("池内连接数: {}", pool.state().connections);
    Ok(())
}', '数据库', '', 130 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'diesel r2d2 连接池');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'diesel 迁移与 diesel_cli', 'migration run 维护 schema 版本', 'diesel_cli 是 diesel 官方工具：diesel migration generate create_users 生成 migrations/时间戳_create_users/{up.sql, down.sql} 两个文件，分别写建表与回滚 SQL；diesel migration run 执行并记录到 __diesel_schema_migrations 表。

diesel print-schema 能从现有数据库反向生成 schema.rs，配合 #[derive(...)] 结构体快速起步；diesel setup 会创建数据库并跑初始迁移。

程序内嵌迁移用 embed_migrations!() 宏把 migrations 目录编进二进制，启动时 conn.run_pending_migrations(MIGRATIONS) 自动补齐，与 sqlx::migrate! 思路一致。up.sql 一旦被应用就不要再改，校验和会不匹配。', '', '数据库', '', 131 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'diesel 迁移与 diesel_cli');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'diesel-async 异步支持', 'AsyncConnection 接入 tokio', 'diesel 本体是同步的，diesel-async 在其上提供 AsyncPgConnection / AsyncMysqlConnection / AsyncSqliteConnection，查询方法换成 await 版本：users.load(&mut conn).await、conn.transaction(|conn| async move {...}).await。

连接池配套 deadpool 或 bb8：AsyncDieselConnectionManager 建池后 pool.get() 得到异步连接。注意 diesel-async 的 transaction 闭包签名与同步版不同，闭包内错误会导致自动回滚。

2.2 起 diesel 官方同步 API 与 diesel-async 共享同一 schema!/DSL，代码迁移成本低。高并发 Web 服务选 diesel-async，简单脚本或桌面工具直接用同步 diesel 更省事。', '', '数据库', '', 132 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'diesel-async 异步支持');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'rusqlite 嵌入式 SQLite', '进程内零依赖的 SQL 引擎', 'rusqlite 是 SQLite 的 Rust 绑定，bundled feature（rusqlite = { features = ["bundled"] }）把 SQLite C 源码静态编译进来，无需系统安装，交叉编译友好。

核心 API：Connection::open(path) 打开库文件，prepare(sql) 预编译语句，query_map(params![...], |row| ...) 遍历映射行，execute 执行无返回语句。params! 宏构造参数数组，命名参数用 &[(":name", &value)]。

它是同步阻塞 API，在 tokio 里要用 tokio-rusqlite 或 spawn_blocking。适合桌面应用本地存储、CLI 工具缓存、单元测试替身数据库——整个数据库就是一个文件，备份就是 cp。', '// 本地运行: cargo add rusqlite --features bundled
use rusqlite::{params, Connection};

fn main() -> rusqlite::Result<()> {
    let conn = Connection::open("demo.db")?;
    conn.execute("CREATE TABLE IF NOT EXISTS users (id INTEGER PRIMARY KEY, name TEXT)", [])?;
    conn.execute("INSERT INTO users (name) VALUES (?1)", params!["alice"])?;
    let id = conn.last_insert_rowid();

    let name: String = conn.query_row(
        "SELECT name FROM users WHERE id = ?1", params![id], |r| r.get(0))?;
    println!("id={id} name={name}");
    Ok(())
}', '数据库', '', 133 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'rusqlite 嵌入式 SQLite');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'rusqlite 事务与回滚', 'unchecked_transaction 与 RAII 提交', 'conn.transaction() 返回 Transaction，内部执行 BEGIN；drop 时的默认行为由 DropBehavior 决定，默认是 Rollback——不显式 commit() 就自动回滚，与 sqlx 的语义一致。

Transaction 实现了 Deref 到 Connection，所以 prepare/execute 照常用；commit() 消费掉事务对象完成提交。需要嵌套保存点时调 transaction 内部的 savepoint()，对应 SQLite 的 SAVEPOINT 语法。

并发写入注意 SQLite 单写者特性：WAL 模式（PRAGMA journal_mode=WAL）允许读写并发但写仍串行，写冲突返回 SQLITE_BUSY，可设 busy_timeout 让 SQLite 自动重试等待。', '// 本地运行: cargo add rusqlite --features bundled
use rusqlite::{params, Connection};

fn main() -> rusqlite::Result<()> {
    let mut conn = Connection::open_in_memory()?;
    conn.execute("CREATE TABLE accounts (id INTEGER PRIMARY KEY, balance INTEGER)", [])?;
    conn.execute("INSERT INTO accounts VALUES (1, 100), (2, 100)", [])?;

    {
        let tx = conn.transaction()?;
        tx.execute("UPDATE accounts SET balance = balance - 50 WHERE id = 1", [])?;
        tx.execute("UPDATE accounts SET balance = balance + 50 WHERE id = 2", [])?;
        tx.commit()?; // 若这里 panic 或提前返回，drop 自动回滚
    }

    let sum: i64 = conn.query_row("SELECT SUM(balance) FROM accounts", [], |r| r.get(0))?;
    println!("总额不变: {sum}");
    Ok(())
}', '数据库', '', 134 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'rusqlite 事务与回滚');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'rusqlite 内存数据库测试', 'open_in_memory 做测试替身', 'Connection::open_in_memory() 创建纯内存 SQLite 库，进程结束即消失，是单元测试的理想数据库：不依赖外部环境、每次全新、速度极快。共享内存库可用 file::memory:?cache=shared 加 URI 打开标志让多个连接看同一库。

测试套路：写一个 fn setup() -> Connection 建表并插入种子数据，每个 #[test] 拿全新连接，天然隔离，不需要清理逻辑。

迁移函数可以直接复用生产的 migrations SQL 在内存库上跑一遍，顺带验证迁移脚本正确性。相比 mock 掉数据访问层，用真实 SQLite 能覆盖 SQL 语法错误这类 mock 测不出的问题。', '// 本地运行: cargo add rusqlite --features bundled
use rusqlite::Connection;

// 每个测试拿一个全新内存库：隔离、无需清理、速度极快
fn setup() -> Connection {
    let conn = Connection::open_in_memory().unwrap();
    conn.execute(
        "CREATE TABLE users (id INTEGER PRIMARY KEY, name TEXT NOT NULL)", [])
        .unwrap();
    conn.execute("INSERT INTO users (name) VALUES (''seed'')", []).unwrap();
    conn
}

fn count_users(conn: &Connection) -> i64 {
    conn.query_row("SELECT COUNT(*) FROM users", [], |r| r.get(0)).unwrap()
}

#[test]
fn seed_exists() {
    assert_eq!(count_users(&setup()), 1);
}

#[test]
fn insert_isolated() {
    let conn = setup();
    conn.execute("INSERT INTO users (name) VALUES (''extra'')", []).unwrap();
    assert_eq!(count_users(&conn), 2); // 不受其他测试影响
}', '数据库', '', 135 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'rusqlite 内存数据库测试');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'PostgreSQL JSONB 操作', '文档型字段与 GIN 索引', 'PostgreSQL 的 JSONB 列把半结构化数据纳入关系库：Rust 侧用 serde_json::Value 映射（sqlx 需 json feature），sqlx 里 query!("SELECT meta FROM t") 直接得到 Value；diesel 用 #[sqlx/json] 或 diesel 的 Jsonb 类型。

SQL 侧操作符：-> 取 JSON 元素（返回 jsonb）、->> 取文本、@> 包含判断（WHERE meta @> ''{"vip": true}''）、jsonb_set 局部更新。对 JSONB 列建 GIN 索引后 @> 查询可走索引。

设计原则：频繁过滤、参与 JOIN 的字段仍应提升为独立列，JSONB 留给真正的弹性 schema（配置、扩展属性）。写入时把整个 Value bind 进去，局部更新优先用 jsonb_set 而不是读改写。', '// 本地运行: cargo add sqlx serde_json --features sqlx/runtime-tokio,sqlx/postgres,sqlx/json
use serde_json::{json, Value};

#[tokio::main]
async fn main() -> Result<(), sqlx::Error> {
    let pool = sqlx::PgPool::connect("postgres://postgres:postgres@localhost/demo").await?;
    let meta = json!({"vip": true, "tags": ["rust", "db"]});

    sqlx::query("INSERT INTO events (meta) VALUES ($1)").bind(&meta).execute(&pool).await?;

    let row: (Value,) = sqlx::query_as(
        "SELECT meta FROM events WHERE meta @> $1").bind(json!({"vip": true}))
        .fetch_one(&pool).await?;
    println!("匹配行 meta = {}", row.0);
    Ok(())
}', '数据库', '', 136 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'PostgreSQL JSONB 操作');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'PostgreSQL 数组类型', 'TEXT[] 与 ANY 查询映射', 'PostgreSQL 原生数组类型（TEXT[]、INT8[] 等）在 sqlx 中直接映射为 Vec<String>、Vec<i64>，无需额外 feature：bind 一个 Vec 写入数组列，读出也是 Vec。

查询数组内容用 ANY：WHERE id = ANY($1) 传 Vec<i64> 相当于 IN 列表，且是一条绑定参数搞定，比动态拼 (1,2,3) 优雅；数组重叠判断用 &&、包含用 @>。

diesel 对数组支持需要 #[derive(...)] 之外手写 FromSqlRow/AsExpression 或用 diesel 的 Array 类型，体验不如 sqlx 顺滑。数组列适合标签、ID 列表这类「查包含」场景，需要按元素 JOIN 或高频单元素更新时应拆关联表。', '// 本地运行: cargo add sqlx --features runtime-tokio,postgres
#[tokio::main]
async fn main() -> Result<(), sqlx::Error> {
    let pool = sqlx::PgPool::connect("postgres://postgres:postgres@localhost/demo").await?;

    // Vec<i64> 直接绑定为 BIGINT[]；ANY 相当于参数化的 IN 列表
    let ids: Vec<i64> = vec![1, 2, 3];
    let rows: Vec<(i64, String)> = sqlx::query_as(
        "SELECT id, name FROM users WHERE id = ANY($1) ORDER BY id")
        .bind(&ids).fetch_all(&pool).await?;
    println!("命中 {} 行", rows.len());

    // 数组列读出也是 Vec
    let (tags,): (Vec<String>,) =
        sqlx::query_as("SELECT ARRAY[''rust'',''db'']::TEXT[]").fetch_one(&pool).await?;
    println!("tags = {:?}", tags);
    Ok(())
}', '数据库', '', 137 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'PostgreSQL 数组类型');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'PostgreSQL 全文检索', 'tsvector 与 tsquery 排序搜索', 'PostgreSQL 全文检索基于 tsvector（文档的词典化表示）与 tsquery（查询表达式）：WHERE to_tsvector(''english'', body) @@ to_tsquery(''rust & database'')，匹配度排序用 ts_rank。

实践要点：给表达式建 GIN 索引 CREATE INDEX ON docs USING GIN (to_tsvector(''english'', body))，否则全表扫描；ts_headline 生成高亮摘要片段。

中文分词是短板：内置词典不支持中文，常用 zhparser 扩展或 pg_jieba，简单场景可用 pg_trgm 三元组模糊匹配代替。应用侧通过 sqlx 的 bind 传 tsquery 字符串，注意 to_tsquery 语法严格，用户输入建议用 plainto_tsquery 自动清洗。', '', '数据库', '', 138 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'PostgreSQL 全文检索');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'PostgreSQL UUID 类型', 'gen_random_uuid 与 uuid crate 映射', 'PostgreSQL 的 UUID 类型在 sqlx 里映射 uuid::Uuid（需 uuid feature），diesel 用 diesel::pg::data_types::PgUuid 或 uuid feature 直接映射 uuid::Uuid。

生成策略两派：数据库侧 DEFAULT gen_random_uuid()（PG13+ 内置，无需 uuid-ossp 扩展），插入后 RETURNING id 取回；应用侧 Uuid::new_v4() 生成后 bind 写入，便于写入前就知道主键。

UUID 主键的坑：v4 随机分布导致 B-tree 索引插入随机 IO 与膨胀，高写入表建议 UUIDv7（时间有序）或 ULID。排序、范围查询语义都要想清楚，不要拿 UUID 当自增 ID 用。', '', '数据库', '', 139 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'PostgreSQL UUID 类型');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'PostgreSQL 时间类型映射', 'TIMESTAMPTZ 是唯一正确答案', 'PostgreSQL 时间类型在 sqlx 中的映射（chrono feature）：TIMESTAMP → NaiveDateTime、TIMESTAMPTZ → DateTime<Utc>、DATE → NaiveDate、TIME → NaiveTime、INTERVAL → PgInterval。

黄金法则：一律用 TIMESTAMPTZ 存时间。它内部存 UTC 秒数，展示时按会话时区转换，彻底回避夏令时和时区错乱；TIMESTAMP（不带时区）把解释责任推给应用，跨时区部署必出 bug。

写入时 chrono::Utc::now() 直接 bind；读取后在前端或展示层转本地时区。diesel 同样支持 chrono feature。高精度需求注意 PostgreSQL 时间精度是微秒，Rust 纳秒部分会被截断。', '', '数据库', '', 140 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'PostgreSQL 时间类型映射');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'MySQL 特性与注意点', 'utf8mb4、DATETIME 与绑定差异', 'sqlx 连 MySQL 用 MySqlPool，占位符是 ? 而非 $1。字符集必须 utf8mb4（utf8 在 MySQL 里是残缺的 3 字节实现，存不下 emoji），建表时指定 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci。

时间类型 DATETIME 不存时区，TIMESTAMP 存 UTC 但范围只到 2038 年；与 Rust chrono 映射时要明确约定应用层统一 UTC。UNSIGNED 整数映射到 Rust 无符号类型，sqlx 严格校验，i64 读 BIGINT UNSIGNED 会报类型不匹配。

其他坑：MySQL 默认事务隔离是可重复读（PostgreSQL 是读已提交）；INSERT ... ON DUPLICATE KEY UPDATE 对应 PG 的 ON CONFLICT；last_insert_id 取回自增主键而非 RETURNING。', '', '数据库', '', 141 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'MySQL 特性与注意点');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'redis crate 异步命令', 'MultiplexedConnection 与 Cmd 管道', 'redis crate 的核心类型：Client::open(url) 建客户端，get_multiplexed_async_connection() 得到多路复用连接——单条 TCP 上并发派发命令，天然适合 tokio 共享，clone 后各任务直接用。

命令通过 AsyncCommands trait 的类型安全方法调用：conn.get::<_, Option<String>>("key").await；或通用 redis::cmd("SET").arg(k).arg(v).query_async(&mut conn).await。

返回值类型由你标注的目标类型决定（FromRedisValue 解码），类型不匹配运行时才报错。错误处理注意 RedisError 覆盖网络与协议两类。旧版连接池模型已被多路复用取代，新项目不要再抄 get_async_connection 的老代码。', '// 本地运行: cargo add redis --features tokio-comp
use redis::AsyncCommands;

#[tokio::main]
async fn main() -> redis::RedisResult<()> {
    let client = redis::Client::open("redis://127.0.0.1/")?;
    let mut conn = client.get_multiplexed_async_connection().await?;

    conn.set::<_, _, ()>("greeting", "hello redis").await?;
    let v: Option<String> = conn.get("greeting").await?;
    println!("读到: {:?}", v);
    Ok(())
}', '缓存', '', 142 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'redis crate 异步命令');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'deadpool-redis 连接池', '池化 ConnectionManager 管理连接', 'deadpool-redis 在 redis crate 之上提供池化：Config::from_url(url).create_pool(Some(Runtime::Tokio1)) 建池，pool.get().await 借出连接（Deref 到 MultiplexedConnection），drop 归还。池自动处理断线重建与健康检查。

配置项：max_size 池上限、timeouts.wait/create/recycle 各类超时、connection 的 database 编号。get 超时返回 PoolError::Timeout，配合重试逻辑使用。

注意多路复用连接本身可并发，很多场景一个全局 MultiplexedConnection 就够，池的价值主要在多 database、故障隔离与连接数控制。bb8-redis 与 fred 是替代方案，fred 自带池且 API 更现代。', '// 本地运行: cargo add deadpool-redis redis
use deadpool_redis::{Config, Runtime};
use redis::AsyncCommands;

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let cfg = Config::from_url("redis://127.0.0.1/");
    let pool = cfg.create_pool(Some(Runtime::Tokio1))?;

    let mut conn = pool.get().await?;
    conn.set::<_, _, ()>("pool_key", 42).await?;
    let v: i64 = conn.get("pool_key").await?;
    println!("池中执行 get => {v}");
    Ok(())
}', '缓存', '', 143 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'deadpool-redis 连接池');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'redis Hash List ZSet 操作', '常用数据结构命令速查', 'Hash：hset(key, field, value) 存对象字段，hget_all(key) 返回 HashMap<String, String>，适合用户资料这类结构化缓存。整对象序列化成 JSON 存 String 与拆 Hash 各有取舍：后者支持字段级更新。

List：lpush/rpush 双侧进出，lrange(key, 0, -1) 取全部，blpop 阻塞弹出实现简易队列。ZSet：zadd(key, member, score) 带分值成员，zrangebyscore / zrevrangebyscore 按分值区间取，排行榜、延迟队列的标准载体。

过期时间 expire(key, seconds) 或 set_ex 写入即带 TTL；ttl(key) 查剩余秒数，返回 -1 表示永不过期。记得给所有缓存 key 设 TTL，无过期策略的缓存是内存泄漏的头号来源。', '// 本地运行: cargo add redis --features tokio-comp
use redis::AsyncCommands;

#[tokio::main]
async fn main() -> redis::RedisResult<()> {
    let client = redis::Client::open("redis://127.0.0.1/")?;
    let mut c = client.get_multiplexed_async_connection().await?;

    c.hset::<_, _, _, ()>("user:1", "name", "alice").await?;
    c.hset::<_, _, _, ()>("user:1", "age", 30).await?;
    let all: std::collections::HashMap<String, String> = c.hgetall("user:1").await?;
    println!("hash => {all:?}");

    c.zadd::<_, _, _, ()>("rank", "alice", 100.0).await?;
    c.zadd::<_, _, _, ()>("rank", "bob", 85.0).await?;
    let top: Vec<String> = c.zrevrange("rank", 0, 9).await?;
    println!("排行榜: {top:?}");
    Ok(())
}', '缓存', '', 144 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'redis Hash List ZSet 操作');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'redis 发布订阅', 'PubSub 独立连接监听频道', 'redis 的 Pub/Sub 需要专用连接：client.get_async_pubsub() 后 pubsub.subscribe("news").await，然后 pubsub.on_message() 返回消息流，next().await 逐条取 Msg（含 channel 与 payload）。

发布侧就是普通命令 PUBLISH channel message，任何客户端都能发。订阅连接断开重连后需重新 SUBSCRIBE，多路复用连接不支持订阅模式（订阅会改变连接状态），这也是要单独开连接的原因。

与 PG 的 LISTEN/NOTIFY 一样，Redis Pub/Sub 是 fire-and-forget：没有订阅者时消息直接丢弃。要持久化与消费组语义请用 Redis Stream（XADD/XREADGROUP）或专业消息队列。', '// 本地运行: cargo add redis tokio --features redis/tokio-comp,redis/aio,tokio/full
use futures::StreamExt;

#[tokio::main]
async fn main() -> redis::RedisResult<()> {
    let client = redis::Client::open("redis://127.0.0.1/")?;
    let mut pubsub = client.get_async_pubsub().await?;
    pubsub.subscribe("news").await?;
    println!("已订阅 news");

    let mut stream = pubsub.on_message();
    while let Some(msg) = stream.next().await {
        let payload: String = msg.get_payload()?;
        println!("{}: {}", msg.get_channel_name(), payload);
    }
    Ok(())
}', '缓存', '', 145 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'redis 发布订阅');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'redis 管道 pipeline', '一次往返批量执行多条命令', 'pipeline 把多条命令打包成一次 RTT 发送：redis::pipe().atomic()（等价 MULTI/EXEC 事务）或普通 pipe()，链式 .cmd("SET").arg(k).arg(v).ignore() 追加，最后 .query_async(&mut conn) 一次执行。

.ignore() 丢弃该命令的返回值；不带 ignore 的命令结果按序返回，用元组或 Vec 接收。批量初始化一万个 key 时，pipeline 能把网络往返从一万次压到个位数，吞吐提升数十倍。

atomic() 模式对应 Redis 事务：命令排队后原子执行，中途不会被其他客户端插入，但 Redis 事务不支持回滚已入队命令（出错继续执行）。需要条件逻辑用 Lua 脚本 EVAL 更可靠。', '// 本地运行: cargo add redis --features tokio-comp
#[tokio::main]
async fn main() -> redis::RedisResult<()> {
    let client = redis::Client::open("redis://127.0.0.1/")?;
    let mut conn = client.get_multiplexed_async_connection().await?;

    let (a, b): (i64, i64) = redis::pipe()
        .atomic()
        .cmd("INCR").arg("counter:a")
        .cmd("INCR").arg("counter:b")
        .query_async(&mut conn).await?;
    // 多条命令一次网络往返；返回值按命令顺序排列
    println!("pipeline 原子执行: a={a} b={b}");
    Ok(())
}', '缓存', '', 146 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'redis 管道 pipeline');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '旁路缓存模式', 'Cache Aside 读穿写删的组合', 'Cache Aside（旁路缓存）是应用最广泛的缓存模式：读路径先查缓存，miss 则查库并回填缓存；写路径先更新数据库，再删除缓存（注意是删除而非更新）。

为什么写后删缓存而不是更新缓存：更新缓存在并发写下会出现旧值覆盖新值的竞态；删除后下一次读自然回填最新值。先写库再删缓存的顺序把不一致窗口压到最小（删失败可依赖 TTL 兜底）。

残留问题：删缓存失败、读写并发时读到旧值回填。缓解手段：删缓存失败进重试队列、延迟双删（写后隔几百毫秒再删一次）、关键数据设较短 TTL。绝大多数业务系统用这一个模式就够了。', '// 本地运行: cargo add redis tokio --features redis/tokio-comp,tokio/full
use redis::AsyncCommands;

async fn get_user(
    conn: &mut redis::aio::MultiplexedConnection,
    id: u64,
) -> redis::RedisResult<String> {
    let key = format!("user:{id}");
    // 1. 先查缓存
    if let Some(hit) = conn.get::<_, Option<String>>(&key).await? {
        return Ok(hit);
    }
    // 2. miss：查库（此处用假数据代替）
    let from_db = format!("user-{id}-from-db");
    // 3. 回填缓存并设 TTL（生产环境 TTL 加随机抖动防雪崩）
    let _: () = redis::pipe()
        .cmd("SET").arg(&key).arg(&from_db)
        .cmd("EXPIRE").arg(&key).arg(300)
        .query_async(conn).await?;
    Ok(from_db)
}

#[tokio::main]
async fn main() -> redis::RedisResult<()> {
    let client = redis::Client::open("redis://127.0.0.1/")?;
    let mut conn = client.get_multiplexed_async_connection().await?;
    println!("第一次(回源): {}", get_user(&mut conn, 1).await?);
    println!("第二次(缓存): {}", get_user(&mut conn, 1).await?);
    Ok(())
}', '缓存', '', 147 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '旁路缓存模式');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '写穿与写回缓存', 'Write Through 与 Write Back 取舍', 'Write Through（写穿）：写操作先写缓存，由缓存层同步落库，两者都成功才返回。一致性最强，读永远命中新值，代价是每次写双倍延迟，适合读多写少且一致性敏感的场景。

Write Back（写回）：写只进缓存即返回，缓存异步批量刷到库。写延迟最低、能合并写，但宕机会丢未落库数据，Redis 主从切换也可能丢，只用于可容忍丢失的数据（计数、会话）。

与 Cache Aside 对比：旁路模式缓存故障不影响写库，写穿/写回把缓存变成了写路径上的关键组件。工程上纯写穿/写回较少独立使用，多作为存储引擎（如 InnoDB buffer pool）内部机制理解。', '', '缓存', '', 148 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '写穿与写回缓存');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '缓存穿透击穿雪崩', '三大经典问题的防御组合拳', '穿透：查询一定不存在的数据（恶意随机 id），缓存永不命中，压力直达数据库。对策：布隆过滤器拦截不存在的 key、缓存空值（短 TTL 如 60 秒）、入口参数校验。

击穿：某个热点 key 恰好在高并发下过期，大量请求同时回源。对策：互斥重建（SETNX 抢锁，只放一个请求去查库，其余短暂等待后读新缓存）、热点 key 逻辑过期（异步刷新不过期）。

雪崩：大量 key 同一时间过期（如批量预热都设 3600 秒），或 Redis 整体宕机。对策：TTL 加随机抖动（3600±300 秒）、Redis 高可用集群、服务降级与限流兜底。三种问题症状相似（DB 压力骤增），定位时先看命中率曲线。', '', '缓存', '', 149 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '缓存穿透击穿雪崩');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'mongodb crate 基础操作', 'Document 与 Collection 的异步 API', '官方 mongodb crate 是异步的：Client::with_uri_str(url) 建客户端（内部自带连接池，clone 共享），db.collection::<Document>("users") 拿到集合句柄，泛型参数决定文档映射类型。

写入：insert_one(doc! {"name": "alice", "age": 30})，doc! 宏构造 BSON 文档；查询 find(filter).await 返回游标，用 TryStreamExt::try_next 迭代；find_one(doc! {"name": "alice"}) 取单条。更新用 update_one(filter, doc! {"$set": {...}})。

CRUD 直接用 BSON Document 灵活但无类型安全；生产代码更常用 collection::<MyStruct> 配合 serde 派生，读写自动序列化。索引创建走 create_index，复合索引与 TTL 索引都在 IndexModel 里配置。', '// 本地运行: cargo add mongodb tokio --features tokio/full
use mongodb::{bson::doc, Client};

#[tokio::main]
async fn main() -> mongodb::error::Result<()> {
    let client = Client::with_uri_str("mongodb://localhost:27017").await?;
    let col = client.database("demo").collection::<mongodb::bson::Document>("users");

    col.insert_one(doc! {"name": "alice", "age": 30}).await?;
    let found = col.find_one(doc! {"name": "alice"}).await?;
    println!("查到: {:?}", found);
    Ok(())
}', '数据库', '', 150 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'mongodb crate 基础操作');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'bson 文档与序列化', 'BSON 类型系统与 serde 桥接', 'BSON 是 MongoDB 的二进制 JSON 超集：比 JSON 多出 ObjectId、DateTime（UTC 毫秒）、Decimal128、Binary 等类型。bson crate 的 Bson 枚举对应全部类型，doc! 宏快速构造文档。

与 serde 集成：bson::to_document(&my_struct) 把派生 Serialize 的结构体转文档，bson::from_document 反向还原。ObjectId 字段配 #[serde(with = "bson::oid::serde")] 处理 JSON 与 BSON 表示差异。

时间字段注意：BSON DateTime 是 UTC 毫秒，chrono::DateTime<Utc> 经 bson::DateTime::from_chrono 转换。Rust 的 u64、无符号大整数超出 BSON int64 范围会序列化失败，模型设计时避开。', '', '数据库', '', 151 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'bson 文档与序列化');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'MongoDB 聚合管道', 'aggregate 多阶段流水线', '聚合管道把处理拆成有序阶段：$match 过滤、$group 分组聚合、$sort 排序、$project 投影、$lookup 关联（相当于弱版 JOIN）、$unwind 展开数组。每阶段输出作为下一阶段输入，类似 Unix 管道。

Rust 侧 col.aggregate(vec![doc! {"$match": {...}}, doc! {"$group": {"_id": "$city", "total": {"$sum": 1}}}]) 执行，结果游标逐条取 Document。

性能要点：$match 尽量放最前面先缩小数据集（能走索引），$limit 早截断；explain("executionStats") 分析执行计划。复杂聚合建议先在 mongosh 里调通再翻译到 Rust，管道顺序不同性能可差百倍。', '', '数据库', '', 152 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'MongoDB 聚合管道');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'ClickHouse 客户端', 'clickhouse crate 的列式交互', 'ClickHouse 是列式 OLAP 库，官方 clickhouse crate 走 HTTP 接口：Client::default().with_url("http://localhost:8123").with_database("demo")，query("SELECT ...").fetch::<Row>().await 返回行流。

行类型用 serde 派生映射，Row 上加 #[derive(serde::Deserialize)]；插入用 client.insert("table").await 拿到 Insert 句柄，write(row) 逐条缓冲后 end() 提交，内部走 Native 格式批量插入，吞吐极高。

使用要点：ClickHouse 按列存储，SELECT 只取需要的列；写入攒批（万级行一次 insert）而不是逐条；它是分析库不是 OLTP，UPDATE/DELETE 是重量级异步 mutation，业务状态别放里面。', '', '数据库', '', 153 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'ClickHouse 客户端');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'Elasticsearch 客户端概念', 'REST 请求体驱动的搜索引擎', 'elasticsearch crate 是官方客户端，本质是强类型的 REST 封装：Elasticsearch::new(Transport::single_node(url)?)，索引文档 client.index(IndexParts::IndexId("posts", id)).body(doc).send().await，检索 client.search(...).body(json!({"query": {...}}))。

查询体就是 Elasticsearch DSL 的 JSON：match、term、bool（must/should/filter）、聚合 aggs，serde_json::json! 宏拼请求体，响应反序列化为自定义结构体。

设计认知：ES 是近实时搜索引擎（refresh 默认 1 秒可见），不是主存储；写入先落主库再同步 ES（binlog/消息队列）。中文搜索配 IK 分词器。替代客户端：opensearch crate（AWS 分叉）API 几乎一致。', '', '数据库', '', 154 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'Elasticsearch 客户端概念');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'TDengine 客户端', '时序数据库的超级表模型', 'TDengine 是国产时序数据库，核心模型：一个数据采集点一张子表，超级表（STable）定义结构模板加 TAGS（设备 ID、位置等静态标签），查询按 TAGS 聚合切分。

Rust 接入用 taos crate：taos_query::prelude 提供同步/异步连接，执行 SQL 风格语句（INSERT INTO d1001 USING meters TAGS(...) VALUES(...)），查询结果按行迭代。也支持原生 schemaless 写入（InfluxDB 行协议兼容）。

时序库特性影响用法：数据按时间主键写入，乱序与更新有约束；内置降采样、滑动窗口（INTERVAL 子句）、TTL 自动过期。适用面是物联网、监控指标，别拿它做通用业务库。', '', '数据库', '', 155 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'TDengine 客户端');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'rust-s3 与对象存储', 'S3 协议客户端通吃各家实现', 'rust-s3 crate（crate 名 s3）用 S3 协议操作对象存储：Bucket::new("my-bucket", Region::Custom { region, endpoint }, credentials) 构造，endpoint 指向 AWS、MinIO、阿里云 OSS 或腾讯 COS 的 S3 兼容网关即可通吃。

核心操作：bucket.put_object("path/file.txt", bytes).await 上传，get_object 下载，list(prefix, ...) 按前缀列举，presigned_url 生成临时授权链接给前端直传。

AWS 官方 SDK 是 aws-sdk-s3（体积大、功能全、支持新特性如 S3 Express），rust-s3 轻量且兼容实现广。选型：纯 AWS 环境用官方 SDK，需要兼容多家私有化对象存储用 rust-s3。大文件记得用 multipart 分片上传。', '', '数据库', '', 156 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'rust-s3 与对象存储');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'etcd-client 基础用法', 'put get delete 与事务', 'etcd-client 是官方维护的 gRPC 客户端：Client::connect(["http://localhost:2379"], None).await 建连（内部 channel 支持多 endpoint 故障转移），kv 操作走 client.put(k, v, None)、get(k, None)、delete(k, None)。

选项结构体控制行为：PutOptions::new().with_lease(id) 绑定租约，GetOptions::new().with_prefix() 前缀扫描（服务发现的注册表就靠它），with_revision 读历史版本。

事务 txn(Txn::new().when(vec![比较条件]).and_then(vec![操作]).or_else(...)) 实现 CAS：比较版本号或值，满足则执行一组操作，是分布式锁与选主的原语。响应里的 header.revision 是全局逻辑时钟，乐观并发控制常基于它。', '// 本地运行: cargo add etcd-client tokio --features tokio/full
use etcd_client::{Client, GetOptions};

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let mut client = Client::connect(["http://localhost:2379"], None).await?;
    client.put("config/app", "v1", None).await?;

    let resp = client.get("config/", Some(GetOptions::new().with_prefix())).await?;
    for kv in resp.kvs() {
        println!("{} = {}", String::from_utf8_lossy(kv.key()), String::from_utf8_lossy(kv.value()));
    }
    Ok(())
}', '数据库', '', 157 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'etcd-client 基础用法');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'etcd 租约 Lease', 'TTL 租约绑定 key 自动过期', '租约是 etcd 的 TTL 机制：client.lease_grant(10, None) 申请一个 10 秒租约，返回的 lease_id 通过 PutOptions::with_lease 绑到一个或多个 key 上；租约到期，所有绑定的 key 自动删除。

服务注册模式：实例启动时 grant 租约 + put 注册信息，然后循环 lease_keep_alive(lease_id) 续租；实例宕机停止续租，key 到期消失，注册表自动干净——无需心跳探测逻辑。

租约过期 ≠ 立即删除的精确语义要注意：keep_alive 流断开后续租停止，实际删除发生在 TTL 到期时。lease_time_to_live 查询剩余时间，lease_revoke 主动撤销。锁、选主、临时节点都构建在租约之上。', '// 本地运行: cargo add etcd-client tokio --features tokio/full
use etcd_client::{Client, PutOptions};

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let mut client = Client::connect(["http://localhost:2379"], None).await?;

    // 申请 10 秒租约并绑定到 key：服务注册的标准姿势
    let lease = client.lease_grant(10, None).await?;
    let id = lease.id();
    client.put("svc/node1", "10.0.0.1:8080",
        Some(PutOptions::new().with_lease(id))).await?;
    println!("已注册，租约 id={id}");

    // 后台续租保活
    let (_id, mut ka, mut stream) = client.lease_keep_alive(id).await?;
    ka.keep_alive().await?;
    if let Some(resp) = stream.message().await? {
        println!("续租成功，TTL={}s", resp.ttl());
    }

    client.lease_revoke(id).await?; // 撤销租约，绑定的 key 随之删除
    println!("已撤销租约");
    Ok(())
}', '数据库', '', 158 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'etcd 租约 Lease');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'etcd Watch 监听', '变更事件流驱动配置热更新', 'client.watch("config/", Some(WatchOptions::new().with_prefix())).await 返回 (watcher, stream)，stream.message().await 逐批产出 WatchResponse，每个事件含 type（PUT/DELETE）与 kv（键、值、版本号）。

版本机制是精髓：响应带 header.revision，watch 可用 with_start_revision(rev + 1) 从上次断点续传，服务重启不丢变更；watch 进度通过 progress_notify 定期推送。

典型应用：配置中心热更新（watch 到变更重建内存配置）、服务发现（watch 注册表前缀维护本地节点列表）、分布式锁唤醒。注意 watch 大量 key 时的事件风暴，以及 compaction 后过老 revision 会返回 ErrCompacted，需要全量重同步。', '', '数据库', '', 159 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'etcd Watch 监听');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'etcd 分布式锁', '基于租约与事务的互斥', 'etcd 分布式锁的标准实现：先 lease_grant 拿租约，然后 put 锁 key（如 /locks/mylock/{lease_id}）并用 with_prev_kv 判断是否已存在；更完备的算法配合事务：比较「该前缀下是否存在版本更小的 key」，不存在则获锁，存在则 watch 前一个持有者的 key 删除事件排队等待。

锁必须绑定租约：持锁者宕机，租约到期锁 key 自动释放，避免死锁。获锁后业务执行时间可能超过 TTL，需要后台任务定期 keep_alive 续租。

现成方案：etcd-client 本身不含锁实现，可参照官方并发包语义自实现，或用 lock API（部分版本提供 client.lock/unlock）。对比 Redis SETNX 锁：etcd 有会话与 watch 语义，锁可靠性更高，代价是延迟与复杂度。', '', '数据库', '', 160 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'etcd 分布式锁');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'serde 自定义 Serialize', '手动实现序列化控制输出', 'derive 不够用时（字段重命名规则复杂、输出格式依状态而变），手动实现 Serialize trait：fn serialize<S: Serializer>(&self, s: S) 里调用 serializer.serialize_struct("Name", 2) 拿到序列化器，逐字段 serialize_field，最后 end()。

更常见的是局部自定义：#[serde(serialize_with = "path::to::fn")] 指定单个字段的序列化函数，签名是 fn(&T, S) -> Result<S::Ok, S::Error>，比如把 DateTime 输出成时间戳秒数。

还有 #[serde(with = "module")] 同时指定序列化与反序列化模块（模块内提供 serialize/deserialize 两函数），标准库场景如 serde::de::value、时间戳模块都可复用这个模式。理解 Serializer trait 的关联类型设计是读懂 serde 源码的钥匙。', 'use serde::{Serialize, Serializer};

// 字段级自定义序列化：把秒级时间戳输出为毫秒
fn ts_to_millis<S: Serializer>(secs: &i64, s: S) -> Result<S::Ok, S::Error> {
    s.serialize_i64(secs * 1000)
}

#[derive(Serialize)]
struct Event {
    name: String,
    #[serde(serialize_with = "ts_to_millis")]
    at: i64, // 存储用秒，输出用毫秒
}

fn main() {
    let e = Event { name: "deploy".into(), at: 1_700_000_000 };
    let json = serde_json::to_string(&e).unwrap();
    println!("{json}"); // {"name":"deploy","at":1700000000000}
}', '序列化', '', 161 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'serde 自定义 Serialize');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'serde untagged 枚举', '无标签枚举按内容自动匹配', '#[serde(untagged)] 让枚举序列化时不带任何类型标签，反序列化时按变体声明顺序逐个尝试，第一个匹配成功的胜出：

#[serde(untagged)] enum Value { Int(i64), Text(String) } 能同时接住 42 和 "hello"。常用于对接不规范的外部 API——同一个字段有时返回数字有时返回字符串。

陷阱：变体顺序即优先级，String 放最前会吞掉一切（数字也能进 String 视格式而定）；所有变体都失败时报错信息含糊（did not match any variant），调试时给枚举加 Debug 打印或用 serde_json::Value 中转定位。

API 设计建议：自己的协议尽量用带标签枚举（自描述、报错清晰），untagged 留给迁就外部世界。', 'use serde::Deserialize;

#[derive(Deserialize, Debug)]
#[serde(untagged)]
enum Id {
    Num(u64),
    Text(String),
}

fn main() {
    let a: Id = serde_json::from_str("42").unwrap();
    let b: Id = serde_json::from_str(r#""abc-123""#).unwrap();
    println!("{a:?} / {b:?}"); // Num(42) / Text("abc-123")
}', '序列化', '', 162 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'serde untagged 枚举');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'serde tagged 枚举', '内部标签与相邻标签的线格式', 'serde 枚举四种线格式：默认外部标签 {"Variant": {...}}；#[serde(tag = "type")] 内部标签 {"type": "Variant", ...}（要求变体是结构体或单元，不能是 newtype 包标量）；#[serde(tag = "t", content = "c")] 相邻标签 {"t": "Variant", "c": {...}}；untagged 无标签。

对接前端 TypeScript 常用内部标签：JSON 里一个 type 字段判别，TS 侧写 discriminated union 一一对应，axum 请求体直接按 type 路由到变体。

带 tag 的枚举要求自描述格式（JSON/YAML 可以，bincode 等二进制格式不支持内部标签，会运行时报错）。跨格式通用性要求高时选相邻标签或外部标签。', '', '序列化', '', 163 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'serde tagged 枚举');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'serde flatten 展平', '嵌套结构平铺进同一层 JSON', '#[serde(flatten)] 把嵌套结构体的字段平铺到父级同一层：

struct Page { total: u64, #[serde(flatten)] data: Vec<Item> } 序列化成 {"total": 3, "data": [...]}——若 data 是 struct 则其字段直接混入父对象。对接「字段平铺」的外部 API 响应特别有用。

两个经典用法：flatten 一个 HashMap<String, Value> 收集所有未声明的额外字段（配合 deny_unknown_fields 语义要小心）；flatten 另一结构体复用公共字段（审计字段 created_at 等）。

性能注意：flatten 反序列化走 Content 缓冲中间表示，比直接映射慢且内存翻倍，热路径上的大列表慎用。flatten 与 untagged 组合的报错信息会非常模糊，排障先拆开测。', 'use serde::{Deserialize, Serialize};

#[derive(Serialize, Deserialize, Debug)]
struct Base { id: u64, created_at: String }

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    #[serde(flatten)]
    base: Base, // id/created_at 平铺进同一层
}

fn main() {
    let u = User { name: "alice".into(),
        base: Base { id: 1, created_at: "2024-01-01".into() } };
    let s = serde_json::to_string(&u).unwrap();
    println!("{s}"); // {"name":"alice","id":1,"created_at":"2024-01-01"}
    let back: User = serde_json::from_str(&s).unwrap();
    println!("{back:?}");
}', '序列化', '', 164 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'serde flatten 展平');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'serde skip_serializing_if', '条件跳过字段精简输出', '#[serde(skip_serializing_if = "Option::is_none")] 让 None 字段不出现在输出里——API 响应瘦身、PATCH 语义表达（缺省字段 = 不修改）的标准做法。任何 fn(&T) -> bool 都能用，如 String 空串跳过写 "is_empty"。

相关属性家族：#[serde(skip)] 序列化与反序列化都忽略（反序列化用 Default 填充）；#[serde(skip_serializing)] 只跳输出（密码哈希不入响应）；#[serde(skip_deserializing)] 只跳输入（服务端生成字段如 id）；#[serde(default)] 缺字段时用默认值兜底。

skip 与 default 常成对出现：skip_serializing_if 输出时不给、default 读入时容忍缺失，两个方向合起来构成优雅的向前兼容。注意 skip_serializing_if 的路径要写函数指针形式（如 Option::is_none），不要带括号调用。', 'use serde::Serialize;

#[derive(Serialize)]
struct Resp {
    id: u64,
    #[serde(skip_serializing_if = "Option::is_none")]
    nickname: Option<String>,
    #[serde(skip_serializing_if = "String::is_empty")]
    bio: String,
}

fn main() {
    let r = Resp { id: 1, nickname: None, bio: String::new() };
    println!("{}", serde_json::to_string(&r).unwrap()); // 只有 {"id":1}
}', '序列化', '', 165 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'serde skip_serializing_if');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'serde_json Value 与 json! 宏', '动态 JSON 树的万能容器', 'serde_json::Value 是动态 JSON 值枚举（Null/Bool/Number/String/Array/Object），字段结构不确定、透传第三方响应时它是救星。json! 宏以字面量语法构造 Value，支持内嵌表达式：json!({"name": name, "tags": ["a", "b"]})。

Value 访问：v["key"] 索引（缺失返回 Null 不 panic）、v.get("key") 返回 Option、v.as_str()/as_u64()/as_array() 安全转型。点路径取值可配合指针语法 v.pointer("/a/b/0")。

类型互转：serde_json::to_value(&struct) 结构体转 Value，from_value::<T>(v) 转回。性能提示：Value 是堆分配大户，纯透传可以用 RawValue（borrow 原始字符串零解析），大流量网关场景的优化点。', 'use serde_json::{json, Value};

fn main() {
    let mut v: Value = json!({"user": {"name": "alice", "tags": ["rust"]}});
    v["user"]["age"] = json!(30);

    println!("name = {}", v["user"]["name"].as_str().unwrap());
    println!("age  = {}", v.pointer("/user/age").unwrap());
    println!("{}", serde_json::to_string_pretty(&v).unwrap());
}', '序列化', '', 166 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'serde_json Value 与 json! 宏');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'serde_urlencoded 表单编解码', 'query string 与结构体互转', 'serde_urlencoded 处理 application/x-www-form-urlencoded 格式：to_string(&params) 把结构体编码成 a=1&b=hello%20world（自动百分号编码），from_str::<T>("a=1&b=x") 反向解析。

它是 axum/warp 的 Query<T> 提取器底层实现：GET /search?q=rust&page=2 自动映射到 struct { q: String, page: u32 }。手写 HTTP 客户端拼 query string 时也用它代替手工拼接。

限制：只支持扁平结构（一层字段），嵌套对象、数组的编码规则各家不一致——数组字段（tag=a&tag=b）需要用 serde_html_form 或 serde_qs（支持 a[0]=1 风格）处理。数字字段来自 URL 时都是字符串解析，类型不匹配报 invalid type。', '// 本地运行: cargo add serde_urlencoded serde --features serde/derive
use serde::{Deserialize, Serialize};

#[derive(Serialize, Deserialize, Debug)]
struct Query { q: String, page: u32 }

fn main() {
    let s = serde_urlencoded::to_string(Query { q: "rust 教程".into(), page: 2 }).unwrap();
    println!("编码: {s}");

    let q: Query = serde_urlencoded::from_str("q=axum&page=3").unwrap();
    println!("解码: {q:?}");
}', '序列化', '', 167 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'serde_urlencoded 表单编解码');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'serde_yaml 与 toml 配置格式', '人类友好配置的双雄', 'serde_yaml 用 YAML、toml crate 用 TOML，两者都是 serde 格式实现：from_str::<T> / to_string(&t) 与 JSON 用法完全对称。配置文件选型的实质是格式选型：YAML 支持注释、层级靠缩进（易错但表达力强），是 K8s/CI 生态标准；TOML 语法严格直白（Cargo.toml 同款），适合扁平配置。

常见坑：YAML 的隐式类型转换（yes/no/on/off 会被解析成布尔、1.0 与 "1.0" 有别），TOML 的日期类型会映射到 toml::value::Datetime 而非 String。

注意 serde_yaml 原仓库已归档停止维护，新项目可关注 serde_yml 分叉或 saphyr；toml crate 由 toml-rs 维护，活跃度高。多格式配置统一走 serde 结构体，换格式零业务改动。', '// 本地运行: cargo add serde serde_yaml toml --features serde/derive
use serde::{Deserialize, Serialize};

#[derive(Serialize, Deserialize, Debug)]
struct App {
    name: String,
    port: u16,
    debug: bool,
}

fn main() {
    let yaml = "name: demo\nport: 8080\ndebug: true\n";
    let a: App = serde_yaml::from_str(yaml).unwrap();
    println!("YAML 解析: {a:?}");

    let t = toml::to_string(&a).unwrap();
    println!("TOML 输出:\n{t}");
    let back: App = toml::from_str(&t).unwrap();
    assert_eq!(back.port, 8080);
}', '工程', '', 168 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'serde_yaml 与 toml 配置格式');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'serde_bytes 字节处理', 'Vec<u8> 的高效序列化通道', 'serde 默认把 Vec<u8> 序列化成数字数组 [104,101,108]，JSON 里又慢又占空间。serde_bytes 提供 ByteBuf/Bytes 包装与 #[serde(with = "serde_bytes")] 属性，让字节在支持二进制的格式（bincode/MessagePack）里走原生字节通道，JSON 里则按 base64 之外的字节数组优化路径处理。

用法：#[serde(with = "serde_bytes")] payload: Vec<u8>，或类型直接用 ByteBuf（可变）与 Bytes（借用零拷贝，反序列化自带自描述生命周期的格式时避免分配）。

典型场景：序列化结构体里带图片、加密负载、压缩数据。JSON 场景下字节字段若要与前端互通，通常还是显式 base64（base64 crate 编码后按 String 处理），serde_bytes 优化的是二进制格式链路。', '', '序列化', '', 169 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'serde_bytes 字节处理');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'bincode 二进制序列化', '紧凑无自描述的高性能格式', 'bincode 是 serde 生态最常用的二进制格式：serialize(&t) 输出紧凑字节流（字段按声明顺序、无字段名、无类型信息），deserialize::<T>(&bytes) 还原。体积比 JSON 小 3-10 倍，速度高一个数量级。

2.x 版本引入配置 API：bincode::config::standard().with_big_endian() 控制字节序与整数编码（varint 变长压缩小整数），编解码函数改为 encode_to_vec / decode_from_slice。

关键认知：bincode 无自描述，读写双方必须共享同一 Rust 类型定义，字段顺序、类型改了就解不开旧数据——适合进程间通信、缓存、同版本服务间传输，不适合长期持久化与跨语言。跨版本演进需求选 protobuf（prost）或带 schema 演进的格式。', '// 本地运行: cargo add bincode@2 --features serde && cargo add serde --features derive
use serde::{Deserialize, Serialize};

#[derive(Serialize, Deserialize, Debug, PartialEq)]
struct Point {
    x: i32,
    y: i32,
    label: String,
}

fn main() {
    let p = Point { x: 3, y: -7, label: "偏移点".into() };

    // bincode 2.x 配置式 API：标准配置（小端 + varint 变长整数）
    let cfg = bincode::config::standard();
    let bytes = bincode::serde::encode_to_vec(&p, cfg).unwrap();
    println!("编码后 {} 字节", bytes.len());

    let (back, used): (Point, usize) =
        bincode::serde::decode_from_slice(&bytes, cfg).unwrap();
    println!("解码消费 {used} 字节 => {back:?}");
    assert_eq!(p, back);
}', '序列化', '', 170 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'bincode 二进制序列化');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'postcard 嵌入式序列化', 'no_std 环境的 serde 格式', 'postcard 是为嵌入式/no_std 设计的 serde 二进制格式：零依赖、无堆分配（序列化到调用方提供的 &mut [u8] 缓冲），to_slice(&value, &mut buf) 编码，from_bytes::<T>(&bytes) 解码。

与 bincode 相比：postcard 默认 varint 变长编码更小、明确支持 no_std、提供 CRC 与 COBS 帧封装等传输辅助（experimental feature）；性能相近，生态定位是单片机与微控制器间通信。

使用场景：串口/蓝牙/LoRa 上的传感器数据、嵌入式设备与上位机协议。std 环境下也能用且完全兼容，如果你的协议未来可能下沉到嵌入式端，postcard 是提前布局的选择。', '', '序列化', '', 171 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'postcard 嵌入式序列化');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'rmp-serde MessagePack', '跨语言的二进制 JSON', 'MessagePack 是「二进制版 JSON」的跨语言标准：有自描述类型信息（区分 string/int/map），但去掉了冗余文本。rmp-serde 是 serde 实现：to_vec(&t) / from_slice::<T>(&bytes)。

与 bincode 的关键区别：MessagePack 数据自带结构（字段名以 map key 存在），读写双方不需要共享类型定义，跨语言（Go/Python/JS 都有成熟库）与版本演进友好；体积比 bincode 略大（字段名也要存），比 JSON 仍小不少。

Redis 存对象、跨语言 RPC、日志传输都是它的甜点位。rmp_serde::to_vec_named 用字段名编码（可读性好），默认 to_vec 用数组编码（更紧凑但要求字段顺序一致），选哪个影响兼容性要团队统一。', '', '序列化', '', 172 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'rmp-serde MessagePack');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'serde 性能调优', '零拷贝、RawValue 与预分配', 'serde 性能三板斧：一是借用反序列化——字段声明为 &''a str / &''a [u8]（配合 #[serde(borrow)]），反序列化直接引用输入字节零分配，输入生命周期约束是代价。

二是跳过解析：serde_json::value::RawValue 以 &str 保存原始 JSON 片段（需 raw_value feature），网关透传场景只解析 envelope 不动 payload；三是序列化侧避免中间 Value，直接 Serialize 到输出流（serde_json::to_writer 到 io::Write 或 Vec）。

测量先行：criterion 跑基准，火焰图确认热点在解析还是分配。其他手段：容量预分配（from_str 前预估 Vec 容量）、避免 flatten（Content 缓冲）、大结构考虑 simd-json 直接替换解析器（兼容 serde，解析提速 2-4 倍）。', '', '序列化', '', 173 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'serde 性能调优');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'validator 派生校验', 'derive 宏声明式字段规则', 'validator crate 用属性宏声明校验规则：#[derive(Validate)] 后字段上标注 #[validate(length(min = 1, max = 50))]、#[validate(email)]、#[validate(range(min = 1, max = 120))]、#[validate(url)]、#[validate(regex(path = *RE))]，调 instance.validate() 返回 Result<(), ValidationErrors>。

跨字段逻辑用 #[validate(schema(function = "check_password_match", skip_on_field_errors = false))] 或自定义 #[validate(custom(function = "fn"))]；嵌套结构体加 #[validate(nested)] 递归校验。

与 axum 集成：handler 里 Json(payload) 拿到后手动 validate，或封装成提取器（validify、axum-valid crate 自动在提取阶段校验并返回 422）。错误结构 ValidationErrors 按字段分组，含 code/message/params，可直接映射成前端表单错误。', '// 本地运行: cargo add validator --features derive
use validator::Validate;

#[derive(Validate, Debug)]
struct RegisterForm {
    #[validate(length(min = 3, max = 20))]
    username: String,
    #[validate(email)]
    email: String,
    #[validate(range(min = 18, max = 120))]
    age: u8,
}

fn main() {
    let bad = RegisterForm {
        username: "ab".into(),
        email: "not-an-email".into(),
        age: 15,
    };
    if let Err(errors) = bad.validate() {
        for (field, errs) in errors.field_errors() {
            let codes: Vec<_> = errs.iter().map(|e| e.code.as_ref()).collect();
            println!("字段 {field} 不通过: {codes:?}");
        }
    }

    let good = RegisterForm {
        username: "alice".into(),
        email: "a@ex.com".into(),
        age: 20,
    };
    println!("合法输入校验: {:?}", good.validate());
}', '工程', '', 174 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'validator 派生校验');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'garde 校验库', '新一代 derive 校验的严谨设计', 'garde 是较新的校验库，与 validator 同类但设计更严谨：#[derive(garde::Validate)] 加 #[garde(length(min = 1))]、#[garde(email)]、#[garde(range(min = 0.0, max = 100.0))]、#[garde(url)]、#[garde(pattern(*RE))] 等属性，.validate(&()) 执行。

设计亮点：规则与 Rust 类型严格对齐（range 用 PartialOrd 泛型）、错误用 garde::Report 树形结构精确到嵌套路径、对 newtype 与泛型支持更好、无任何 unwrap 内部路径。上下文参数（validate(&ctx)）支持依赖外部状态的规则。

自定义规则：#[garde(custom(my_rule))] 指向 fn(&T, &Ctx) -> garde::Result。选择建议：存量项目 validator 生态成熟、文档多；新项目追求类型严谨与维护活跃度可以选 garde。两者 API 高度相似，切换成本低。', '', '工程', '', 175 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'garde 校验库');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'config-rs 分层配置', '多源合并的优先级覆盖', 'config-rs（crate 名 config）把多个配置源按序合并：Config::builder().add_source(File::with_name("config/default")).add_source(File::with_name("config/production").required(false)).add_source(Environment::with_prefix("APP")).build()。

优先级后者覆盖前者：默认值 < 环境特定文件 < 环境变量，正是十二要素应用的标准结构。Environment 源自动把 APP_DATABASE__URL（双下划线分层）映射到 database.url。

结果 try_deserialize::<AppConfig>() 直接反序列化到强类型结构体，配合 serde default 属性处理可选字段。类型系统注意：TOML 的整数是 i64，环境变量全是字符串但会被智能解析。热更新需要自建 watcher（notify crate 监听文件变化重建 Config）。', '', '工程', '', 176 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'config-rs 分层配置');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'figment 配置库', 'Provider 组合的元数据配置', 'figment 是 Rocket 框架背后的配置库：Figment::new().merge(Toml::file("app.toml")).merge(Env::prefixed("APP_")).extract::<Config>() 三段式完成加载、合并、反序列化。

与 config-rs 的差异：figment 的 merge/join 语义清晰（merge 覆盖、join 仅补缺），内置 Toml/Json/Yaml/Env 四种 Provider，且能反向序列化配置写回文件（Juggling 支持）；元数据 API 可查询每个值来自哪个源，调试「这值到底哪来的」非常顺手。

Rocket 集成中 figment 还能感知 profile（debug/release 切换配置段）。独立项目使用完全没问题，Provider trait 简单，自定义源（如远程配置中心）实现两三个方法即可接入合并体系。', '', '工程', '', 177 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'figment 配置库');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '环境变量覆盖配置', '十二要素的配置注入实践', '环境变量是容器化部署的标准配置通道：K8s ConfigMap/Secret 注入 env，应用启动读取。Rust 侧 std::env::var("DATABASE_URL") 返回 Result<String, VarError>，NotPresent 与 NotUnicode 两类错误分开处理。

生产实践：启动时用强类型结构体一次性收编全部环境变量（config-rs 的 Environment 源或 envy crate 的 from_env::<Config>()），缺关键变量直接启动失败（fail fast），而不是运行到一半才发现。

安全注意：Secret 不要打印进日志（tracing 里对敏感字段 skip）；env 值全是字符串，布尔解析用 "true"/"1" 显式约定；数组类配置用逗号分隔后 split。优先级惯例：环境变量 > 配置文件 > 编译默认值，代码里只留无安全属性的默认值。', '', '工程', '', 178 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '环境变量覆盖配置');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'dotenvy 环境文件', '.env 文件加载的开发期利器', 'dotenvy（dotenv 的维护分叉）从 .env 文件读入环境变量：main 开头 dotenvy::dotenv().ok() 一行搞定，之后 std::env::var 正常读取。文件格式 KEY=value，支持注释、引号与变量插值。

定位要清楚：它只用于本地开发便利，生产环境变量由 systemd/K8s 直接注入，不依赖 .env 文件。dotenv() 不覆盖已存在的环境变量（真实环境优先），这个顺序是刻意的。

配套工具：direnv 按目录自动加载、justfile/Makefile 里 dotenv-load。.env 必须进 .gitignore，提供 .env.example 模板列出全部键。测试里可用 dotenvy::from_path 加载测试专用文件或 temp-env crate 做隔离的环境变量注入。', '// 本地运行: cargo add dotenvy
fn main() {
    // .env 文件存在则加载，不存在静默跳过（生产环境由系统注入变量）
    let _ = dotenvy::dotenv();

    let db_url = std::env::var("DATABASE_URL")
        .unwrap_or_else(|_| "postgres://localhost/dev".into());
    println!("DATABASE_URL = {db_url}");
}', '工程', '', 179 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'dotenvy 环境文件');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'chrono DateTime 深入', '带时区时间与 Naive 家族', 'chrono 的类型矩阵：DateTime<Tz> 带时区感知，NaiveDateTime 是不含时区的日期时间（数据库 DATETIME 的镜像），NaiveDate/NaiveTime 单独日期与时间。Utc::now() 取当前 UTC 时刻，Local::now() 取系统时区时刻。

运算：DateTime + Duration（chrono::Duration::days(7)）、两个时间相减得 TimeDelta（0.23+ 起 Duration 改名 TimeDelta，旧名 deprecated）；比较直接 < > ==。时间戳互转 timestamp()（秒）/timestamp_millis()。

陷阱：NaiveDateTime 上的加减不考虑夏令时（因为它没有时区）；跨年周计算用 IsoWeek；and_hms_opt 等 _opt 后缀方法返回 Option，别用会 panic 的旧版 and_hms。序列化默认 RFC3339。', 'use chrono::{DateTime, Datelike, Duration, NaiveDate, Utc};

fn main() {
    let now: DateTime<Utc> = Utc::now();
    println!("now  = {}", now.to_rfc3339());

    let week_later = now + Duration::days(7);
    println!("+7天 = {}", week_later.format("%Y-%m-%d %H:%M"));

    let d = NaiveDate::from_ymd_opt(2024, 2, 29).unwrap();
    println!("闰日 = {d}, 平年同日存在? {}", d.with_year(2025).is_some());

    let diff = week_later.signed_duration_since(now);
    println!("差值 = {} 小时", diff.num_hours());

    let ts = now.timestamp();
    println!("时间戳回读 = {}", DateTime::from_timestamp(ts, 0).unwrap());
}', '工程', '', 180 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'chrono DateTime 深入');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'chrono 时区与格式化', 'chrono-tz 处理夏令时的正确姿势', 'chrono 自带 Utc 与 Local，命名时区（America/New_York 等 IANA 名）需要 chrono-tz crate："Asia/Shanghai".parse::<Tz>() 得到时区，utc_dt.with_timezone(&tz) 转换显示时区，时刻不变只是呈现。

格式化用 strftime 语法：format("%Y-%m-%d %H:%M:%S")，解析 DateTime::parse_from_rfc3339(s) 或 NaiveDate::parse_from_str(s, "%Y-%m-%d")。常用常量 format 宏：to_rfc3339()、to_string() 输出默认格式。

夏令时大坑：把 NaiveDateTime 附加时区时 from_local_datetime(...).single()/earliest()/latest() 返回映射结果——夏令时切换点本地时间可能不存在或出现两次，必须处理 None 或歧义。涉及日程、定时任务的业务必须显式处理，不能 unwrap。', '// 本地运行: cargo add chrono chrono-tz
use chrono::{TimeZone, Utc};
use chrono_tz::Tz;

fn main() {
    let utc_now = Utc::now();
    let shanghai: Tz = "Asia/Shanghai".parse().unwrap();
    let local = utc_now.with_timezone(&shanghai);
    println!("UTC : {}", utc_now.format("%Y-%m-%d %H:%M:%S"));
    println!("上海: {}", local.format("%Y-%m-%d %H:%M:%S %Z"));

    let parsed = shanghai.from_local_datetime(
        &chrono::NaiveDate::from_ymd_opt(2024, 6, 1).unwrap().and_hms_opt(12, 0, 0).unwrap()
    ).single().unwrap();
    println!("解析并附加时区: {}", parsed.to_rfc3339());
}', '工程', '', 181 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'chrono 时区与格式化');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'time crate 对比 chrono', '类型更细的新一代时间库', 'time crate 是 chrono 的主要竞争者：类型划分更细——OffsetDateTime（带偏移）、PrimitiveDateTime（不带）、UtcOffset 单独表示偏移量、Zoned 概念由 time-tz 扩展提供。API 设计上大量方法返回 Result 而非 panic，格式描述用宏 [year]-[month]-[day]。

与 chrono 的关键差异：time 默认不链接系统时区数据库（需要 local-offset feature 且多线程下有安全争议，曾因此限制 local 偏移读取）；chrono 的 Local 开箱即用。time 的 serde 支持需格式标注 #[serde(with = "time::serde::rfc3339")]。

生态现状：sqlx/diesel 同时支持两者（feature 选择）；chrono 维护恢复活跃后差距缩小。新代码两个都能选，团队统一即可，混用要靠 time::OffsetDateTime 与 chrono::DateTime 手写转换。', '', '工程', '', 182 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'time crate 对比 chrono');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'jiff 时间库', 'Boyer 出品的现代时区方案', 'jiff 是 regex 作者 BurntSushi 在 2024 年发布的时间库，目标是同时修好 chrono（API 历史包袱）与 time（时区支持弱）两家的痛点：Zoned（带时区完整时间）、Timestamp（UTC 瞬间）、civil::Date/DateTime（民用时间）分层清晰。

时区数据内置打包（也可读系统 tzdb），跨平台行为一致；夏令时、模糊时间的处理有显式设计（disambiguation 策略可选）；解析打印基于 strftime 与 RFC 9557 扩展。

性能基准上解析与格式化普遍快于 chrono；错误信息质量高。生态集成尚在追赶（serde 已支持，数据库 crate 靠手写转换）。长期看 jiff 有望成为默认选择，现在新项目可以尝试，基础设施库等生态成熟。', '', '工程', '', 183 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'jiff 时间库');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'regex 基础与 Captures', '编译一次反复用的匹配引擎', 'regex crate 是 Rust 正则标准：Regex::new(r"(\d{4})-(\d{2})") 编译模式（返回 Result，模式写错在此暴露），is_match、captures、captures_iter、find、replace_all 覆盖主要场景。

捕获组：caps[1] 按序号、caps.name("year") 按命名组（模式里写 (?P<year>\d{4})）；caps.get(1) 返回 Option<Match> 处理可选组。Match 的 as_str() 与 start()/end() 字节偏移常用于切片原文。

性能纪律：Regex::new 的编译开销远大于匹配，必须在程序启动时编译一次全局复用（LazyLock 或 once_cell），严禁在请求处理循环里 new。regex 保证线性时间（无回溯），不支持反向引用与环视——需要这些换 fancy-regex。', 'use std::sync::LazyLock;
use regex::Regex;

static DATE: LazyLock<Regex> =
    LazyLock::new(|| Regex::new(r"(?P<y>\d{4})-(?P<m>\d{2})-(?P<d>\d{2})").unwrap());

fn main() {
    let text = "发布于 2024-06-01 与 2024-12-31";
    for cap in DATE.captures_iter(text) {
        println!("{}年{}月{}日", &cap["y"], &cap["m"], &cap["d"]);
    }
    let masked = DATE.replace_all(text, "[日期]");
    println!("{masked}");
}', '工程', '', 184 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'regex 基础与 Captures');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'regex 替换与惰性编译', 'replace_all 闭包与全局实例', 'replace_all(input, rep) 的 rep 可以是字符串（支持 $1、$name 引用捕获组）或闭包 |caps: &Captures| -> String 做动态替换——如把所有数字翻倍：replace_all(s, |c: &Captures| (c[1].parse::<i32>().unwrap() * 2).to_string())。replace 只换第一处，no_expansion 版本跳过 $ 展开略快。

全局编译的现代写法是 std::sync::LazyLock（Rust 1.80+ 进标准库）：static RE: LazyLock<Regex> = LazyLock::new(|| Regex::new(...).unwrap())，首次访问时初始化，之后零开销。once_cell::sync::Lazy 是同功能的旧标准。

多个模式共享编译产物可用 RegexSet（一次扫描判定多个模式哪个命中）；只需布尔判断时 Regex 也有最短路径优化，不用 captures 就别调它。', 'use std::sync::LazyLock;
use regex::{Captures, Regex};

static PRICE: LazyLock<Regex> =
    LazyLock::new(|| Regex::new(r"(\d+)元").unwrap());

fn main() {
    let text = "苹果5元，西瓜12元，合计17元";

    // 模板替换：$1 引用第一个捕获组
    println!("{}", PRICE.replace_all(text, "$1 RMB"));

    // 闭包动态替换：全场打八折
    let discounted = PRICE.replace_all(text, |caps: &Captures| {
        let n: i64 = caps[1].parse().unwrap();
        format!("{}元", n * 8 / 10)
    });
    println!("{discounted}");
}', '工程', '', 185 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'regex 替换与惰性编译');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'UUID 与 ulid nanoid', '三种 ID 生成器的场景分工', 'uuid crate：Uuid::new_v4() 随机、new_v7()（需 v7 feature）时间有序——v7 前 48 位是毫秒时间戳，做数据库主键索引局部性好，正逐步取代 v4 成为新默认。解析 Uuid::parse_str、格式化 to_string/to_hyphenated。

ulid crate：Ulid::new() 生成 26 字符 Crockford Base32（时间戳+随机），字典序即时间序，可读性比 UUID 好，天然适合日志与 URL。

nanoid crate：nanoid!() 默认 21 字符 URL 安全字母表，长度可定制 nanoid!(10)，适合短分享链接、邀请码——不保证时间有序，碰撞概率靠长度撑。选型：数据库主键选 UUIDv7；分布式追踪/日志选 ULID；用户可见短 ID 选 nanoid。', '// 本地运行: cargo add uuid --features v4,v7
use uuid::Uuid;

fn main() {
    let v4 = Uuid::new_v4();
    let v7 = Uuid::now_v7(); // 时间有序，适合数据库主键
    println!("v4: {v4}");
    println!("v7: {v7}");
    println!("回读一致: {}", Uuid::parse_str(&v4.to_string()).unwrap() == v4);

    // ulid / nanoid（cargo add ulid nanoid）：
    // let u = ulid::Ulid::new();   // 26 字符，字典序即时间序
    // let n = nanoid::nanoid!(10); // 10 字符短 ID
}', '工程', '', 186 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'UUID 与 ulid nanoid');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'sha2 与 md5 哈希', '摘要算法选型与 Digest 统一接口', 'sha2 crate 提供 SHA-256/512：use sha2::{Sha256, Digest}; let hash = Sha256::digest(b"data")，输出 GenericArray 用 hex::encode 转十六进制字符串。流式输入用 let mut h = Sha256::new(); h.update(chunk); h.finalize()，大文件分块哈希就靠它。

md5 crate 同构（Md5::digest），MD5 已不适合安全场景（碰撞可构造），仅用于校验和、非安全指纹、兼容旧系统。

统一抽象在 digest crate 的 Digest trait：泛型函数写 fn hash<D: Digest>(data: &[u8]) -> Vec<u8> 可插拔换算法。选型共识：完整性校验 SHA-256；去重指纹可用更快的 blake3/xxhash；密码绝不用裸 SHA-256（太快易被暴力破解），要用 argon2。', '// 本地运行: cargo add sha2 hex
use sha2::{Digest, Sha256};

fn main() {
    let mut h = Sha256::new();
    h.update(b"hello ");
    h.update(b"rust");
    let out = h.finalize();
    println!("sha256 = {}", hex::encode(out));

    let once = Sha256::digest(b"hello rust");
    println!("一致: {}", out == once);
}', '工程', '', 187 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'sha2 与 md5 哈希');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'blake3 快速哈希', '并行 Merkle 树结构的高速摘要', 'blake3 是为速度设计的安全哈希：单线程比 SHA-256 快约 8 倍，还能用 rayon 多线程并行（大输入自动拆分 Merkle 树），同时保持密码学安全性——SHA-256 的安全级、接近 xxhash 的速度。

API 极简：blake3::hash(b"data") 得 Hash 类型，.to_hex() 输出；流式 blake3::Hasher::new() + update + finalize；keyed 模式 blake3::keyed_hash(&key, data) 可当 MAC 用；derive_key 做密钥派生。

典型用途：大文件去重与校验（替代 SHA-256 提速）、内容寻址存储、构建系统指纹。注意它很新（2020 年），合规场景若要求 FIPS 认证算法仍需 SHA-2 家族。与 xxhash 的分界线：要抗碰撞安全性选 blake3，纯性能（哈希表、布隆过滤器）选 xxhash。', '', '工程', '', 188 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'blake3 快速哈希');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'xxhash 快速哈希', '哈希表与布隆过滤器的速度之王', 'xxhash（xxh3 算法）是非加密哈希的速度标杆：吞吐可达内存带宽极限（GB/s 级），比 SHA-256 快两个数量级，代价是无抗碰撞保证——不能用于签名、防篡改。

twox-hash crate 提供 XxHash64 与 Xxh3：实现 std 的 Hasher trait，可直接替换 HashMap 的默认 SipHash：HashMap<K, V, BuildHasherDefault<XxHash64>>，受信输入场景查询提速明显。快捷入口 xxh3_64(data) 一行出结果。

适用：HashMap 加速（数据来自内部不可被构造碰撞攻击时）、布隆过滤器、分库分表路由、缓存 key 指纹。安全红线：任何「攻击者能控制输入并观察性能」的场景（公开 API 的 HashMap key）必须留在 SipHash 或加随机种子，否则会被哈希碰撞 DoS。', '', '工程', '', 189 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'xxhash 快速哈希');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'flate2 压缩', 'gzip deflate 的流式读写', 'flate2 是 DEFLATE 家族（gzip/zlib/raw deflate）标准库：写侧 GzEncoder::new(Vec::new(), Compression::default()) 包一个 writer，write_all 后 finish() 取回压缩结果；读侧 GzDecoder::new(&bytes[..]) 实现 Read，read_to_string 解压。

Compression 等级 0-9：default 是 6，等级 1（fast）牺牲 20% 压缩率换数倍速度，日志归档常用 6、实时传输常用 1。后端可选 miniz_oxide（纯 Rust 默认）或 zlib-ng（更快）。

与压缩文件交互注意格式区分：.gz 单文件流用 GzDecoder；tar.gz 是 tar 打包后整体 gzip，配合 tar crate 的 Archive::new(GzDecoder::new(f))。HTTP 的 gzip 响应 reqwest 已自动处理，手写代理时才需要碰这层。', '// 本地运行: cargo add flate2
use std::io::{Read, Write};

fn main() {
    let raw = "Rust 压缩演示数据 ".repeat(100);

    let mut enc = flate2::write::GzEncoder::new(Vec::new(), flate2::Compression::default());
    enc.write_all(raw.as_bytes()).unwrap();
    let zipped = enc.finish().unwrap();
    println!("{} 字节 -> {} 字节", raw.len(), zipped.len());

    let mut dec = flate2::read::GzDecoder::new(&zipped[..]);
    let mut back = String::new();
    dec.read_to_string(&mut back).unwrap();
    assert_eq!(back, raw);
    println!("解压校验一致");
}', '工程', '', 190 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'flate2 压缩');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'zstd 压缩', '速度与压缩率兼得的新标准', 'zstd（Zstandard）是 Facebook 的压缩算法，zstd crate 提供绑定：zstd::encode_all(&data[..], level) 一行压缩，decode_all 解压；流式用 zstd::stream::Encoder/Decoder 包装 reader/writer。

压缩级别 1-22：默认 3 已在多数场景超过 gzip-9 的压缩率且快数倍；--ultra 级（19+）用于归档冷数据。独门绝技是字典压缩：大量小数据（日志行、JSON 消息）用 train 出的字典可获得数量级提升的压缩率与解压速度。

对比 flate2：zstd 解压速度是 gzip 的 5 倍+，新系统间的数据交换（消息队列 payload、备份、Parquet 列存）应优先 zstd；只在对接老系统、HTTP Content-Encoding 兼容时留守 gzip。', '', '工程', '', 191 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'zstd 压缩');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'csv 读写', '流式 Reader 与 Writer 的正确用法', 'csv crate 读写基于记录迭代：Reader::from_path("data.csv") 后 rdr.records() 逐条产出 StringRecord，rdr.deserialize::<T>() 直接反序列化结构体（首行表头自动映射字段名）；Writer::from_path 后 wtr.serialize(&row) 逐条写出，注意显式 wtr.flush()。

选项配置：ReaderBuilder::new().has_headers(false).delimiter(b''	'') 处理 TSV 或无表头文件；flexible(true) 容忍列数不齐（默认报 UnequalLengths 错误）。

性能与内存：records() 是流式迭代，GB 级文件内存恒定；每条 record 复用内部缓冲。字段类型反序列化走 serde，空字符串转数字会报错，Option<i32> 才能容纳空值。编码问题（GBK 导出文件）先用 encoding_rs 转 UTF-8 再喂给 csv。', '// 本地运行: cargo add csv serde --features serde/derive
use serde::{Deserialize, Serialize};

#[derive(Serialize, Deserialize, Debug)]
struct Row { city: String, pop: u64 }

fn main() -> Result<(), Box<dyn std::error::Error>> {
    let mut wtr = csv::Writer::from_writer(vec![]);
    wtr.serialize(Row { city: "上海".into(), pop: 24870000 })?;
    wtr.serialize(Row { city: "北京".into(), pop: 21890000 })?;
    wtr.flush()?;
    let data = String::from_utf8(wtr.into_inner()?)?;
    println!("{data}");

    let mut rdr = csv::Reader::from_reader(data.as_bytes());
    for r in rdr.deserialize::<Row>() {
        let row = r?;
        println!("{}: {}", row.city, row.pop);
    }
    Ok(())
}', '工程', '', 192 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'csv 读写');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'calamine 读取 Excel', 'xlsx xls ods 统一读取接口', 'calamine 是 Rust 读 Excel 的事实标准：open_workbook_auto("file.xlsx") 按扩展名自动识别格式（xlsx/xls/xlsb/ods 统一 API），wb.sheet_names() 列出工作表，wb.worksheet_range("Sheet1") 拿到 Range。

Range 是二维单元格矩阵：range.rows() 迭代行，单元格类型 Data 枚举（String/Float/Int/Bool/DateTime/Empty/Error），用 as_string()、get_float() 等安全提取；表头行手动 skip(1) 跳过。

要点：xlsx 里数字都是浮点存储，"00123" 这类文本编号会被存成数字丢前导零，需按 Data 变体分别处理；日期是 Excel 序列数，DataType::is_datetime 判断后用 as_datetime 转 chrono。大文件（10万行+）calamine 全量载入内存，注意内存预算；纯 xlsx 也可用更省内存的 xml 流式方案自研。', '', '工程', '', 193 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'calamine 读取 Excel');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'rust_xlsxwriter 写 Excel', '流式写出带格式的工作簿', 'rust_xlsxwriter 是写 xlsx 的活跃维护库：Workbook::new() 建簿，add_worksheet() 得工作表，worksheet.write_string(row, col, "文本")、write_number、write_formula、write_datetime 逐格写入，workbook.save("out.xlsx") 落盘（或 save_to_buffer 得 Vec<u8> 直接给 HTTP 下载）。

样式通过 Format：Format::new().set_bold().set_background_color(Color::Yellow)，写入时传 &format。列宽 set_column_width、冻结首行 set_freeze_panes(1, 0)、合并 merge_range。

大数据量导出（10万行+）开 constant_memory 模式：workbook 内部逐行刷盘，内存 O(1)，代价是写完的行不能再改。对比 excelize 类库：rust_xlsxwriter 只写不读（读用 calamine），两者搭配覆盖报表导出的完整链路。', '', '工程', '', 194 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'rust_xlsxwriter 写 Excel');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'printpdf 生成 PDF', '图层与字体的矢量绘制模型', 'printpdf 是纯 Rust 的 PDF 生成库：PdfDocument::new("标题") 建文档，add_page(Mm(210.0), Mm(297.0), "Layer 1") 加 A4 页面返回图层，所有绘制都作用在图层上。

文字：doc.add_external_font(&bytes) 加载 TTF（中文必须内嵌中文字体文件，内置字体仅 Latin），layer.use_text("你好", 12.0, Mm(x), Mm(y), &font) 落字；图形用 Line + Point 画线、add_image 插图。

认知要点：printpdf 是绘制模型不是排版引擎——没有自动换行、分页、流式布局，长文档要自己算坐标（或上 genpdf/typst 这类排版层）。复杂报表推荐 HTML 模板 + headless Chrome/weasyprint 打印成 PDF，printpdf 适合票据、证书、标签等定版式文档。', '', '工程', '', 195 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'printpdf 生成 PDF');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tracing span 嵌套', '请求生命周期的结构化区间', 'span 是 tracing 的核心抽象：一段有起止时间、带字段的代码区间。tracing::info_span!("http_request", method = %method, path) 创建，.instrument(async_block)（需 tracing-futures/Instrument trait）让 span 跟随异步任务，或同步代码里 let _guard = span.enter()。

嵌套自动成树：handler span 里创建的 db_query span 是它的子级，输出时按层级缩进或聚合，一次请求的完整调用链清晰可见——这是普通日志库给不了的维度。

字段语法：%value 用 Display、?value 用 Debug、空写字段名 field 表示记录同名变量。span 创建也有开销，热循环里用 tracing::debug_span! 配合级别过滤，release 下可用 max_level 编译期裁剪。parent 跨线程传递用 .with_parent() 或 OpenTelemetry 上下文。', '// 本地运行: cargo add tracing tracing-subscriber tokio --features tokio/full
use tracing::{info, info_span, Instrument};

async fn handle_request(id: u64) {
    // span 携带字段，嵌套调用自动成为子 span
    let span = info_span!("http_request", request_id = id);
    async {
        info!("开始处理");
        query_db().await;
        info!("处理完成");
    }
    .instrument(span) // async 代码必须用 Instrument，不能 enter()
    .await;
}

#[tracing::instrument]
async fn query_db() {
    info!("执行 SQL"); // 事件自动落在 query_db span 内
}

#[tokio::main]
async fn main() {
    tracing_subscriber::fmt()
        .with_max_level(tracing::Level::INFO)
        .init();
    handle_request(42).await;
}', '工程', '', 196 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tracing span 嵌套');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tracing instrument 宏', '函数级 span 一行注入', '#[tracing::instrument] 加在函数上自动创建以函数名命名的 span，进入时开启、返回时关闭，函数参数默认以 Debug 记录为字段——密码、token 参数要 skip：#[instrument(skip(password, self))]。

常用属性：name = "custom.name" 改名、fields(user_id) 声明额外字段（函数体内 tracing::Span::current().record("user_id", id) 补录）、err 让返回 Err 时自动记 error 事件、level = "debug" 调整级别。

async fn 上的 instrument 正确处理了 Future 的 poll 语义（span 跟随任务迁移线程），手写 enter() 在 async 里会跨 await 泄漏 span——这是新手最常见错误，永远用 instrument 或 Instrument::instrument。', '', '工程', '', 197 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tracing instrument 宏');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tracing subscriber 组合', 'Layer 叠加构建观测管道', 'subscriber 是 tracing 的后端：Registry 提供 span 存储，Layer 是可叠加的处理单元。tracing_subscriber::registry().with(fmt::layer()).with(EnvFilter::from_default_env()).init() 用 Layer trait 的 with 组合。

内置 Layer：fmt（文本输出）、json（fmt::layer().json() 结构化日志）、filter（EnvFilter/LevelFilter）、reload（运行期热更新过滤级别——实现日志级别动态调整的标准做法）。

生态 Layer：tracing-opentelemetry 导出 OTLP、tracing-appender 异步写文件、 sentry-tracing 上报异常。自定义 Layer 实现 on_new_span/on_event/on_close 钩子，可以做出慢查询统计、span 采样等定制逻辑。组合顺序有语义：filter 放前面能提前丢弃，减少下游开销。', '', '工程', '', 198 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tracing subscriber 组合');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tracing EnvFilter', 'RUST_LOG 精细控制输出', 'EnvFilter 用环境变量声明过滤规则：RUST_LOG=info 全局 info 以上；RUST_LOG=myapp=debug,sqlx=warn,hyper=info 按模块路径分级别——第三方库的噪音（hyper、tower）压到 warn，自己代码放 debug。

规则语法还支持字段过滤：myapp[{user_id=42}]=trace 只看特定用户的 trace；target 前缀匹配（myapp::db 命中 myapp::db::pool）。

代码侧：EnvFilter::try_from_default_env().unwrap_or_else(|_| "info".into()) 提供默认值；try_new("...") 直接解析字符串。开发期常用 RUST_LOG=debug cargo run，生产默认 info。注意过滤器作用于事件和 span 两级：span 被过滤会导致其内事件的字段记录也丢失，配规则时层级要想清楚。', '', '工程', '', 199 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tracing EnvFilter');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tracing 异步写日志', 'appender 与 non_blocking 防阻塞', '同步写 stdout/文件在高吞吐下会阻塞业务线程。tracing-appender 解决：tracing_appender::non_blocking(file_appender) 返回 (NonBlocking writer, WorkerGuard)，写日志变成往内存 channel 投递，后台线程批量落盘。

WorkerGuard 必须绑定到 main 的生命周期（存到变量别 drop），进程退出前 guard 被 drop 时排空缓冲——直接 std::process::exit 会丢尾部日志，需要显式 drop(guard) 或用回滚策略。

配套滚动文件：tracing_appender::rolling::daily("logs", "app.log") 按天切割。性能进阶：fmt layer 的 with_ansi(false) 关颜色转义、with_writer(non_blocking) 接入、日志格式化本身仍发生在调用线程，超高频事件考虑采样或降级为 metrics。', '', '工程', '', 200 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tracing 异步写日志');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'OpenTelemetry 集成', 'span 导出 OTLP 接入追踪后端', 'tracing-opentelemetry 把 tracing span 桥接成 OpenTelemetry span：opentelemetry_otlp::new_pipeline() 配置 OTLP exporter（gRPC 到 collector），TracerProvider 建 tracer，OpenTelemetryLayer::new(tracer) 叠加到 subscriber。

效果：本地 #[instrument] 的 span 树自动映射为分布式追踪的 span，配合 trace_id/span_id 注入 HTTP header（W3C TraceContext，axum 用 tower-http 的 TraceLayer + 传播器提取），跨服务串成完整链路，导入 Jaeger/Tempo 可视化。

关键细节：baggage 与 baggage 传播、span 状态（error 状态映射）、资源属性（service.name 必配）。指标侧 opentelemetry 也提供 meter API，但 Rust 生态里 metrics crate + Prometheus 仍更常用，两者可并存。', '', '工程', '', 201 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'OpenTelemetry 集成');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'tracing-error SpanTrace', '错误捕获时的 span 堆栈', 'tracing-error 的 SpanTrace 是「异步世界的 backtrace」：错误发生时捕获当前 span 嵌套栈（handler → service → repo），比 std::backtrace 更贴合请求语义——你看到的是逻辑调用链而非函数地址堆栈。

用法：subscriber 叠加 ErrorLayer（tracing_error::ErrorLayer::default()）；错误类型用 TracedError<E> 包装（span_trace() 捕获），或 instrument 结合 #[instrument(err)] 记录。

与 anyhow 配合：anyhow::Error 里附加 SpanTrace（Eyresult/ext trait 或手动 map_err），打印时 {:#} 展开完整 span 树。RUST_BACKTRACE 不必开启，SpanTrace 开销远小于原生 backtrace。生产排障利器：错误日志自带「哪个请求、哪一步失败」的完整上下文。', '', '工程', '', 202 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'tracing-error SpanTrace');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'prometheus crate 指标', 'Counter Gauge Histogram 三剑客', 'prometheus crate 手工埋点：IntCounter::new("http_requests_total", "请求总数")，.inc() 累加；IntGauge 可增可减（在线连接数 set/inc/dec）；Histogram::with_opts(HistogramOpts::new(...).buckets(vec![0.1, 0.5, 1.0])) 观测延迟分布，自动产出 _bucket/_sum/_count 供 PromQL 算 P99。

带标签用 CounterVec::new(opts, &["method", "status"])，.with_label_values(&["GET", "200"]).inc()——标签基数必须可控（用户 ID 当标签会撑爆 TSDB）。

暴露：TextEncoder 编码 registry.gather() 为文本，axum 加个 /metrics 路由返回即可，Prometheus 定期抓取。注册用 lazy_static/OnceLock 全局或自定义 Registry 注入。直方图 bucket 按业务延迟分布设计，默认桶适合秒级 web 请求。', '// 本地运行: cargo add prometheus
use prometheus::{
    Encoder, HistogramOpts, HistogramVec, IntCounterVec, Opts, Registry, TextEncoder,
};

fn main() {
    let registry = Registry::new();

    let requests = IntCounterVec::new(
        Opts::new("http_requests_total", "HTTP 请求总数"),
        &["method", "status"],
    ).unwrap();
    let latency = HistogramVec::new(
        HistogramOpts::new("http_latency_seconds", "请求耗时")
            .buckets(vec![0.05, 0.1, 0.5, 1.0]),
        &["path"],
    ).unwrap();
    registry.register(Box::new(requests.clone())).unwrap();
    registry.register(Box::new(latency.clone())).unwrap();

    requests.with_label_values(&["GET", "200"]).inc();
    requests.with_label_values(&["POST", "500"]).inc_by(3);
    latency.with_label_values(&["/api/users"]).observe(0.23);

    // /metrics 端点返回的就是这段文本格式
    let mut buf = Vec::new();
    TextEncoder::new().encode(&registry.gather(), &mut buf).unwrap();
    println!("{}", String::from_utf8(buf).unwrap());
}', '工程', '', 203 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'prometheus crate 指标');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'metrics crate 门面', '埋点与后端解耦的宏接口', 'metrics 是 Rust 指标的门面 crate（类似 log 之于日志）：业务代码只写 metrics::counter!("requests_total").increment(1)、metrics::gauge!("memory_bytes").set(1024.0)、metrics::histogram!("latency_seconds").record(0.05)，宏开销极小且未安装 recorder 时近乎零成本。

后端由 metrics-exporter-prometheus 安装：PrometheusBuilder::new().install() 后自动起 /metrics 端点或接入已有 registry；metrics-exporter-statsd 走 StatsD。同一份埋点代码，测试环境换后端零改动。

与 prometheus crate 直用的取舍：门面灵活、埋点散落各处无依赖侵入，适合库作者与多后端需求；prometheus crate 控制精细（直方图桶、bucket 观测）、类型丰富，单一 Prometheus 后端的大规模项目直用更直接。labels 同样要控制基数。', '', '工程', '', 204 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'metrics crate 门面');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'thiserror 2.x 新特性', '库错误类型的 derive 演进', 'thiserror 2.0（2024 年发布）在 1.x 基础上补齐痛点：#[from] 现在允许同一源错误类型出现多次（自动生成的 From 不再冲突报错限制放宽到按变体区分场景）、backtrace 字段支持增强（#[backtrace] 标注的 Backtrace 自动从源错误链捕获）、no-std 支持正式化（core::error::Error，Rust 1.81+ 稳定后错误 trait 进 core）。

既有核心能力回顾：#[error("...{var}")] 定义 Display、#[from] 生成 From 实现打通 ? 转换、#[source] 标注错误链、#[error(transparent)] 透传包装。

选型共识不变：库（被他人依赖的 crate）用 thiserror 定义精确错误枚举，调用方能 match 变体做程序化恢复；应用顶层用 anyhow。2.x 迁移基本无痛，注意 MSRV 提升到 1.61+。', '', '工程', '', 205 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'thiserror 2.x 新特性');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'anyhow Context 错误上下文', '为 ? 链添加人类可读语义', 'anyhow::Context trait 给 Result/Option 加 .context("读取配置文件失败") 与惰性版 .with_context(|| format!("打开 {path} 失败"))——错误沿 ? 上抛时沿途叠加语义层，最终打印 "打开 app.toml 失败: No such file or directory" 的完整因果链。

Option 也能 .context() 转 Result（None 变错误），消灭 unwrap。main 返回 anyhow::Result<()> 后 ? 直通顶层；打印 {:#} 单行冒号链、{:?} 多行树（含 backtrace，需 RUST_BACKTRACE=1 且编译时未禁）。

纪律：context 写「正在做什么」而非「什么错了」（底层错误已说明）；跨库边界用 anyhow，库内部仍用 thiserror——anyhow 抹平了错误类型，业务代码不该 match 它。anyhow::ensure!(cond, "msg") 是带错误的 assert。', '', '工程', '', 206 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'anyhow Context 错误上下文');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'backtrace 错误捕获', 'RUST_BACKTRACE 与 Error::backtrace', 'std::backtrace::Backtrace 是标准库的回溯捕获：Backtrace::capture() 受 RUST_BACKTRACE=1 环境变量控制（未开启则禁用态零开销），Backtrace::force_capture() 无条件捕获。Display 输出符号化堆栈帧。

std Error trait 的 provide/backtrace 机制：错误类型实现 backtrace() 返回捕获点，anyhow 与 eyre 会沿错误链找第一个 backtrace 展示——这就是 RUST_BACKTRACE=1 时 anyhow 打印堆栈的原理。

生产实践：符号化依赖调试信息（release 保留 debug = true 的 symbol 或用 split debuginfo）；捕获本身有微秒级开销，只应在错误路径执行，绝不预热。eyre 的 color-eyre 钩子能把 panic 和错误都渲染成带 span trace 的彩色报告，开发体验拉满。', '', '工程', '', 207 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'backtrace 错误捕获');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', '错误分类设计', '可恢复、可重试与致命错误的建模', '生产级错误处理的第一步是分类建模：业务错误（参数非法、余额不足——返回 4xx，不重试）、依赖错误（DB 超时、网络抖动——可重试，配指数退避）、系统错误（OOM、磁盘满——告警人工介入）。这个分类决定 HTTP 状态码与重试策略。

落地模式：thiserror 枚举按类别分变体（Db(#[from] sqlx::Error)、Validation(String)），实现 fn status_code(&self) -> StatusCode 与 fn is_retryable(&self) -> bool；axum 里给错误类型实现 IntoResponse 统一出口。

反面教材：到处 anyhow::Result 导致无法程序化区分错误类别；错误信息直接回前端泄露内部细节（SQL 错误原文）。对外消息与内部日志分离：内部 tracing::error!(?err) 记完整链，对外只给错误码与友好文案。', '', '工程', '', 208 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = '错误分类设计');
INSERT OR IGNORE INTO rust_contents (category, title, summary, content, code, tag, difficulty, sort) SELECT 'framework', 'snafu 错误处理', '上下文选择器式错误构造', 'snafu 的思路与 anyhow 相反：每个错误发生点显式选择上下文。#[derive(Snafu)] 定义枚举后，每个变体生成同名上下文选择器（Context struct），db_query(...).context(QuerySnafu { sql: sql.clone() })? 把底层错误包装成带现场信息的变体。

特色能力：#[snafu(whatever)] + Whatever 类型获得 anyhow 式的随手错误（两种风格共存）；error chain 通过 chain() 迭代；backtrace 字段自动捕获；泛型错误与 no_std 支持完善。

与 thiserror 对比：thiserror 只管「定义错误」，上下文靠手写 map_err；snafu 把「构造带上下文的错误」流程化，大型项目错误路径可审计性强。代价是样板多、编译变慢、学习曲线陡。小项目 thiserror+anyhow 足够，巨型单体或库矩阵可考虑 snafu。', '', '工程', '', 209 WHERE NOT EXISTS (SELECT 1 FROM rust_contents WHERE category = 'framework' AND title = 'snafu 错误处理');
