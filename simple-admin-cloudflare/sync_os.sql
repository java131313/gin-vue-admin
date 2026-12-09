INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '操作系统的核心职责', '管理硬件资源，为程序提供抽象与保护', '操作系统介于硬件与应用之间，四大职责：**进程管理**（创建、调度、终止）、**内存管理**（虚拟内存、分配回收）、**文件系统**（持久化与组织）、**设备管理**（驱动与中断）。两个关键抽象：把 CPU 抽象成进程、把磁盘抽象成文件。

面试常问"操作系统为什么需要内核态"——为了防止用户程序直接操作硬件破坏系统，靠 CPU 特权级实现保护。常见误区：操作系统并非必须存在，裸机程序也能跑，但没有 OS 就没有多任务、隔离与便捷抽象。

理解 OS 的本质是"资源管理器 + 抽象提供者"，后续所有概念（进程、虚拟内存、文件系统）都围绕这两条主线展开。学习建议：每个概念都追问一句"它解决了什么资源矛盾"。', '', '基础', '入门', 1 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '操作系统的核心职责');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '用户态与内核态', 'CPU特权级隔离，系统调用是入口', 'CPU 通过特权级（x86 的 Ring0~Ring3）区分内核态与用户态。用户程序运行在低特权级，执行敏感指令（IO、关中断、改页表）会触发异常陷入内核。好处：一个程序崩溃不会拖垮整机。

状态切换三条路径：系统调用、中断、异常。切换要保存/恢复上下文，有微秒级开销。面试坑：线程阻塞在系统调用上时处于内核态；"零拷贝""io_uring"等技术都在减少态切换次数。

macOS 差异：XNU 内核同样分内核/用户态，但 strace 不可用，要用 dtruss（需关 SIP）。Linux 下可用 strace 观察每次陷入内核的调用，用 time 看 user/sys 占比，sys 高说明系统调用或驱动路径有优化空间。', '# Linux 命令行示例
# strace 统计各系统调用耗时与次数
strace -c ls /tmp
# time 输出 user(用户态) 与 sys(内核态) 时间
time dd if=/dev/zero of=/dev/null bs=1M count=1000', '系统调用', '入门', 2 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '用户态与内核态');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '系统调用执行流程', 'syscall指令陷入内核的完整路径', '流程：用户程序把系统调用号放入寄存器（x86-64 用 rax，参数依次 rdi/rsi/rdx…），执行 `syscall` 指令陷入内核；CPU 切换到内核栈，按调用号查系统调用表跳到对应内核函数；执行完恢复现场返回用户态。glibc 的 write() 等只是 syscall 的封装。

面试考点：syscall 指令比传统 int 0x80 快（省去查 IDT）；一次系统调用约几百纳秒到微秒级，比函数调用慢 1~2 个数量级；vDSO 把 gettimeofday 等只读调用映射到用户态避免陷入。

坑：高频小 IO（逐字节 write）性能极差，要批量或加缓冲。macOS 系统调用号规则不同（带 0x2000000 前缀），且 Apple Silicon 上机制有差异。', '# 查看一次 echo 产生了哪些系统调用
strace -e trace=write echo hello
# 查看系统调用号定义(x86-64)
ausyscall --dump | head', '系统调用', '入门', 3 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '系统调用执行流程');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '中断与异常', '中断来自外部，异常来自指令执行', '中断由外设触发（时钟、网卡、键盘），异步发生；异常由指令执行同步产生，分三类：**故障 fault**（可恢复，如缺页，处理后重新执行同一条指令）、**陷阱 trap**（主动陷入，如系统调用，返回下一条）、**中止 abort**（严重错误如硬件故障）。

时钟中断是抢占式调度的基础：内核借助周期性 tick 夺回 CPU。面试常问"缺页是中断还是异常"——是 fault 类异常。

坑：中断上下文没有进程上下文可切换，**不能睡眠**，处理必须快，耗时工作放到下半部（softirq/workqueue）。理解这三类是理解缺页、系统调用、调试断点的共同基础。', '', '内核', '进阶', 4 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '中断与异常');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '进程与进程控制块', '进程是资源分配单位，PCB是档案', '进程是正在运行的程序实例，是资源分配（内存、fd、信号处理）的基本单位。内核用 task_struct（即 PCB）描述进程：PID、状态、寄存器现场、内存描述符 mm_struct、打开文件表 files_struct、信号表、调度信息等。

程序是静态的磁盘文件，进程是动态的执行实体；一个程序可对应多个进程。fork 复制 PCB 并写时复制内存。

面试常问 task_struct 里有什么、ps 各列含义。坑：PID 在容器内会重新编号；/proc/[pid]/ 目录是观察 PCB 的窗口（status、maps、fd）。', 'ps -eo pid,ppid,stat,rss,cmd | head
cat /proc/self/status   # 当前进程PCB摘要
ls /proc/self/fd        # 进程打开的文件描述符', '进程', '入门', 5 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '进程与进程控制块');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '进程五态转换', '创建就绪运行阻塞终止五态流转', '五态：**创建**（fork 后分配资源）、**就绪**（万事俱备只欠 CPU）、**运行**（占用 CPU）、**阻塞**（等 IO/信号量，给 CPU 也没用）、**终止**。

关键转换：运行→就绪是时间片用完被剥夺（被动）；运行→阻塞是主动等待资源；阻塞→就绪由中断/事件唤醒。

面试经典题："阻塞和就绪的区别"——就绪只缺 CPU，阻塞缺的是事件。"挂起"是另一维度（被 swap 换出）。坑：top 里 D 状态是不可中断睡眠（多在等磁盘/NFS IO），kill -9 都杀不掉，只能等 IO 返回或重启。', '', '进程', '入门', 6 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '进程五态转换');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '进程与线程对比', '线程共享地址空间，切换更轻量', '进程是资源分配单位，线程是调度单位。同一进程内线程共享地址空间、打开文件、信号处理函数；各有独立栈、寄存器与 TLS。

线程创建/切换更轻：不用切页表（CR3 不变）、TLB 不刷新、不用复制 mm。但"线程便宜"不是绝对：锁竞争、缓存一致性（伪共享）会吃掉收益。Linux 没有独立线程系统调用，clone() 通过共享标志位（CLONE_VM 等）实现线程。

面试坑：多进程中一个进程崩溃互不影响，多线程一个段错误全灭；fork 出的子进程只复制调用线程。按"资源共享 vs 隔离性"两条线回答即可。', '', '进程', '入门', 7 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '进程与线程对比');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '协程用户态线程', '用户态调度，切换无系统调用', '协程是用户态的"线程"：栈小（KB 级可增长）、切换在用户态完成（只换寄存器和栈指针，约几十纳秒）、由程序自己调度，无需内核参与。适合 IO 密集高并发：一个线程可跑数万协程。

有栈协程（Go goroutine、libco）vs 无栈协程（Python asyncio、Rust async，编译成状态机）。

面试对比：线程切换要陷入内核+保存完整上下文；协程让出是函数调用级别。坑：协程内做 CPU 密集或阻塞 syscall 会卡死整个调度线程（Go 有抢占检测，Python 不会）；协程不解决多核利用，仍需多线程配合。', '', '进程', '入门', 8 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '协程用户态线程');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', 'fork与exec', 'fork复制进程，exec替换程序映像', 'Unix 创建进程分两步：**fork()** 复制父进程（PID、内存 COW、fd 表、信号处理），子进程返回 0、父进程返回子 PID；**exec 系列**（execlp/execvp…）用新程序替换当前地址空间，PID 不变。shell 执行命令就是 fork+exec+wait。

为什么分开？因为 fork 后 exec 前可以做事：重定向 fd、设置环境变量、降权。

面试坑：fork 后子进程继承 fd，父子写同一文件共享文件偏移；多线程程序 fork 只复制调用线程，之后调用非异步信号安全函数可能死锁；posix_spawn 更轻量。', '/* C语言: fork + exec 最小示例 */
/* gcc fork_exec.c -o demo && ./demo */
#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>
int main() {
    pid_t pid = fork();
    if (pid == 0) {                     /* 子进程 */
        execlp("ls", "ls", "-l", NULL);
        _exit(1);                       /* exec失败才到这 */
    }
    wait(NULL);                         /* 父进程回收 */
    printf("child done\n");
    return 0;
}', '进程', '进阶', 9 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = 'fork与exec');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '僵尸进程与孤儿进程', '僵尸等父回收，孤儿被init收养', '**僵尸（Z 态）**：子进程已退出但父进程没 wait()，PCB 残留保存退出码，占着 PID 不释放；危害是 PID 耗尽。解决：父进程 wait/waitpid、信号处理 SIGCHLD，或杀掉父进程让 init（PID 1）收养回收。

**孤儿**：父进程先退出，子进程被 PID 1（或最近的 subreaper）收养，无害。守护进程双 fork 正是利用孤儿机制脱离会话。

面试考点：僵尸 kill -9 无效（已死透），必须处理其父进程。容器里 PID 1 不回收僵尸是经典事故，要用 tini/dumb-init。', '# 找出系统里的僵尸进程
ps -eo pid,ppid,stat,cmd | awk ''$3 ~ /Z/''
# 查看某进程状态字段
cat /proc/<pid>/stat | awk ''{print $3}''', '进程', '入门', 10 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '僵尸进程与孤儿进程');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '守护进程', '脱离终端长期运行的后台服务', '守护进程（daemon）脱离控制终端、会话和登录，长期提供服务。经典创建步骤：fork 后父退出（成孤儿）→ setsid() 建新会话脱离终端 → 再 fork 防重获控制终端 → chdir("/") 避免占用挂载点 → umask(0) → 关闭多余 fd → 忽略 SIGHUP。

现在更多用 systemd 托管（Type=forking 或 simple），自动处理重启、日志、依赖。

面试问"为什么双 fork"——第二次 fork 保证不是会话首进程，永远拿不到控制终端。坑：nohup + & 不算真正的 daemon（还在会话里）；daemon 的 stdout 要重定向到日志文件。', '# 现代做法：交给 systemd
systemd-run --unit=mydaemon sleep 3600
systemctl status mydaemon
# 观察传统守护进程: TTY列为?
ps -eo pid,sid,tty,cmd | grep -E ''sshd|cron''', '进程', '入门', 11 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '守护进程');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '管道匿名与命名', '半双工字节流，内核缓冲区传递', '**匿名管道** pipe()：半双工、亲缘进程间（fork 继承 fd）、内核环形缓冲区（默认 64KB）承载字节流，无消息边界；读空阻塞、写满阻塞；所有写端关闭后读端读到 EOF。shell 的 `|` 就是匿名管道。

**命名管道 FIFO**：有文件路径，无亲缘进程也能用，open 时读写双方会合（阻塞直到对端打开）。

面试考点：管道是"内核缓冲 + fd"机制，不是共享内存；PIPE_BUF（4KB）以内原子写不交错。坑：忘记关闭多余端导致读端永远等不到 EOF；大流量吞吐低于共享内存（两次拷贝+系统调用）。', '# shell 匿名管道
ps aux | grep nginx
# FIFO 演示
mkfifo /tmp/myfifo
echo hello > /tmp/myfifo &   # 写端
cat /tmp/myfifo              # 读端', 'IPC', '入门', 12 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '管道匿名与命名');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '消息队列', '内核维护的格式化消息链表', 'System V 消息队列（msgget/msgsnd/msgrcv）：内核维护带优先级的消息链表，消息有类型（mtype），可按类型选择性读取，自带边界（不像管道是字节流）。POSIX 消息队列（mq_open）接口更现代，支持优先级和异步通知。

与管道对比：管道无格式、严格 FIFO；消息队列可按类型取。与共享内存对比：消息队列有内核拷贝开销但自带同步；共享内存快但要自己加锁。

坑：System V IPC 用 key 标识、进程退出不消失，要用 ipcs/ipcrm 管理；队列容量受 msgmnb 限制，写满阻塞。', '', 'IPC', '进阶', 13 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '消息队列');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '共享内存', '最快的IPC，映射同一物理页', '共享内存把同一块物理内存映射到多个进程地址空间，数据不经过内核拷贝，是最快 IPC。System V：shmget 创建、shmat 映射、shmdt 解除；POSIX：shm_open + mmap，文件出现在 /dev/shm。

坑与重点：共享内存本身没有任何同步，必须配信号量/互斥锁（进程间互斥锁要放共享内存里并设 PTHREAD_PROCESS_SHARED）；进程崩溃后段可能残留（ipcs -m 查看，ipcrm 清理）；尺寸按页对齐。

面试常让排序 IPC 速度：共享内存 > 消息队列 > 管道 > 本机 socket。', '# 查看与清理 System V 共享内存
ipcs -m
ipcrm -m <shmid>
# POSIX 共享内存位置
ls /dev/shm/', 'IPC', '进阶', 14 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '共享内存');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '信号量PV操作', '计数器加等待队列，控并发互斥', '信号量 = 计数器 + 等待队列：P 操作（sem_wait）减一，小于 0 则阻塞；V 操作（sem_post）加一，唤醒等待者。

二值信号量（0/1）可当互斥锁，但语义不同：信号量可以由别的线程 V（没有所有者概念），互斥锁必须谁加锁谁解锁。用途：资源计数（连接池 N 个连接）、生产者消费者同步、进程间同步。

面试考点：信号量 vs 互斥锁的区别几乎必问；P/V 顺序错误导致死锁。坑：进程崩溃持有的信号量不自动释放（System V 可用 SEM_UNDO）。', '# 查看 System V 信号量
ipcs -s
# C 中使用 POSIX 信号量需链接 -pthread
# sem_open("/mysem", O_CREAT, 0600, 1);', '同步', '进阶', 15 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '信号量PV操作');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', 'Socket进程间通信', '最通用IPC，可本机可跨机', 'socketpair()/Unix domain socket 用于本机进程通信，TCP/UDP socket 可跨机器。本机 Unix socket 不走完整协议栈，比 loopback TCP 快约一倍，还支持**传递 fd**（SCM_RIGHTS，systemd 靠它收 socket）和传递凭据。

socket 全双工、有流/数据报两种语义、自带缓冲。

面试考点：为什么同机微服务用 Unix socket（Nginx→PHP-FPM）；fd 传递原理（内核把 fd 安装到接收进程 fd 表）。坑：Unix socket 路径最长 108 字节；进程退出后 socket 文件残留。', '', '网络', '进阶', 16 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = 'Socket进程间通信');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '互斥锁', '同一时刻只允许一个线程进临界区', '互斥锁（mutex）保护临界区：lock 成功进入，失败阻塞；unlock 唤醒等待者。Linux 线程锁基于 futex：无竞争时纯用户态原子操作（一次 CAS），有竞争才陷入内核排队，所以无竞争加锁只需约 20ns。

面试考点：死锁四条件里"持有并等待""循环等待"多半和锁顺序有关；递归锁（可重入）vs 普通锁；mutex 有所有者概念（与信号量区别）。

坑：忘记解锁（用 RAII/defer）、锁粒度过大（串行化）或过小（漏保护）、多线程写相邻变量造成伪共享。进程间互斥要设 PTHREAD_PROCESS_SHARED，且进程崩溃要靠 robust mutex 恢复。', '', '同步', '入门', 17 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '互斥锁');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '条件变量', '配合互斥锁等待条件成立', '条件变量解决"等待某条件成立"：wait 必须持有互斥锁，原子地释放锁并睡眠；signal/broadcast 唤醒等待者，被唤醒后重新拿锁再返回。经典三段式：加锁 → `while(条件不满足) wait` → 解锁。

面试必考：为什么用 while 不用 if——**虚假唤醒**和 broadcast 后多线程竞争，醒来时条件可能又不成立；为什么 wait 要原子放锁——否则条件检查和睡眠之间有竞态（丢失唤醒）。

典型应用：阻塞队列、线程池任务队列。坑：改条件时不持锁可能丢唤醒；broadcast 造成惊群。', '', '同步', '进阶', 18 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '条件变量');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '读写锁与自旋锁', '读共享写独占；自旋忙等不睡眠', '**读写锁**：读锁共享、写锁独占，适合读多写少（缓存、配置）。坑：读者优先实现可能导致写者饥饿；临界区很短时 rwlock 反而比 mutex 慢（内部状态复杂）。

**自旋锁**：拿不到就忙等（CPU 空转），不切上下文，适合临界区极短且多核场景；单核或临界区长时用自旋纯浪费。内核大量使用自旋锁（中断上下文不能睡眠，只能用 spinlock）。

面试常问：自旋锁 vs 互斥锁的选择标准是"预期等待时间 vs 上下文切换开销（约 1~5μs）"。坑：持自旋锁时不能睡眠/缺页，否则死锁。', '', '同步', '进阶', 19 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '读写锁与自旋锁');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '死锁四个必要条件', '互斥占有循环等待，缺一不可', '死锁四条件：**互斥**（资源同时只能一方持有）、**持有并等待**（拿着 A 等 B）、**不可剥夺**（不能抢）、**循环等待**（A 等 B、B 等 A 成环）。缺一不可，破坏任意一个即可防死锁。

经典例子：两个线程以相反顺序获取两把锁；哲学家就餐。

面试答题套路：先背四条件，再给每个条件对应的破坏方法（互斥→无锁化/读写分离；持有等待→一次申请全部资源；不可剥夺→申请失败释放已有；循环等待→统一加锁顺序），最后区分预防/避免/检测三策略。坑：数据库行锁死锁同样满足四条件。', '', '死锁', '入门', 20 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '死锁四个必要条件');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '死锁预防避免检测', '预防破条件，避免银行家，检测后解除', '三条路线：**预防**（静态破坏四条件之一，简单但利用率低）；**避免**（动态判断，每次分配前检查是否进入不安全状态，代表是银行家算法）；**检测与解除**（允许发生，周期性检测等待环，杀进程或剥夺资源恢复，数据库常用）。

工程实践以预防为主：统一加锁顺序（锁编号全局按序申请）、trylock 超时回退、一次性申请全部资源。

避免的开销大（每次分配都算安全性），生产系统很少用纯银行家。坑：trylock 重试要加随机退避否则活锁；分布式锁忘设过期时间是另一形态的循环等待。', '', '死锁', '进阶', 21 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '死锁预防避免检测');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '银行家算法', '预分配模拟，确保系统处于安全态', 'Dijkstra 提出的死锁避免算法。数据结构：Available（可用资源）、Max（每进程最大需求）、Allocation（已分配）、Need = Max − Allocation。

安全性检查：找一个 Need ≤ Available 的进程，假设它跑完释放资源并入 Available，重复直到所有进程都能完成——存在这样的完成序列即安全。请求到来时先"试分配"，再跑安全性检查，安全才真分配。

面试常考手算：给表格判断状态是否安全、某请求能否满足。局限：需要预先声明最大需求（实际程序做不到）、进程数固定，生产系统几乎不用，但"假设-验证"思想在配额设计里仍有影子。', '', '死锁', '进阶', 22 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '银行家算法');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', 'FCFS与SJF调度', '先来先服务公平，短作业优先最优', '**FCFS**（先来先服务）：按到达顺序执行，简单无饥饿，但对短作业不利——护航效应（长作业堵前面，短作业平均等待暴涨）。

**SJF**（短作业优先）：选估计运行时间最短的，可证明平均等待时间最优，但需预知运行时间（用历史指数平均预测），且长作业会饥饿。其抢占版叫 SRTF：新作业更短就抢占。

两者是批处理时代经典，面试用来铺垫：交互系统要兼顾响应时间，于是引入时间片（RR）和优先级（MLFQ）。常见计算题：给一组作业画甘特图，算平均周转时间（完成−到达）与带权周转（周转/运行）。', '', '调度', '入门', 23 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = 'FCFS与SJF调度');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '时间片轮转调度', '每进程跑一个时间片，公平响应快', 'RR（Round Robin）：就绪队列按 FCFS 排队，每个进程最多运行一个时间片（典型 10~100ms），用完排队尾，时钟中断触发抢占。平均响应时间好，适合分时交互。

时间片大小的权衡：太大退化成 FCFS；太小上下文切换开销占比飙升（切换约 1~10μs，片 1ms 就浪费 1%）。经验法则：时间片应略大于一次典型 CPU 突发，让 80% 的突发能在一片内完成。

面试考点：RR 周转时间通常比 SJF 差（作业被切碎），但响应时间好——吞吐量与响应性的经典权衡。坑：纯 RR 不区分 IO 密集与 CPU 密集，IO 型进程频繁主动让出反而吃亏，MLFQ 修正了这点。', '', '调度', '入门', 24 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '时间片轮转调度');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '多级反馈队列', '多队列分级，动态升降优先级', 'MLFQ 是现代通用 OS 调度的蓝本。规则：多个优先级队列，高队列时间片小、低队列时间片大；新进程进最高队列；用完时间片被降级（惩罚 CPU 密集）；IO 阻塞提前让出则保持/提升（奖励 IO 密集）；定期把所有进程提升到最高队列防饥饿。

效果：短作业/交互型留在高优先级（响应快），长 CPU 密集沉到底部（吞吐好），且无需预知运行时间。

面试考点：它如何同时逼近 SJF（短作业优先完成）和 RR（交互响应）；参数（队列数、时间片、提升周期）是调优空间。Linux O(1) 调度器的 active/expired 数组就是 MLFQ 思想；CFS 改用红黑树+vruntime 的"理想多任务"模型。', '', '调度', '进阶', 25 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '多级反馈队列');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '虚拟内存', '每进程独享巨大连续地址空间', '虚拟内存给每个进程一个独立、连续、私有的虚拟地址空间（x86-64 用户态 128TB），由 MMU 按页表翻译成物理地址。好处：进程隔离、地址连续而物理可离散、磁盘可扩展内存（swap）、按需分配（声明 1GB 只碰 100MB 就只占 100MB）、便于共享（动态库一份物理页多处映射）与 COW。

面试核心题"malloc 后内存真的分配了吗"——没有，只是虚拟地址，首次写入触发缺页才分配物理页（Linux overcommit）。

坑：overcommit 导致 OOM Killer；32 位进程只有 4GB 空间内核还占 1GB；不同进程相同虚拟地址指向不同物理页。', '# 查看进程虚拟地址空间布局
cat /proc/self/maps | head -20
# 查看内存统计: VmSize虚拟 VmRSS实际
grep -E ''VmSize|VmRSS'' /proc/self/status', '内存', '入门', 26 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '虚拟内存');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '分页与分段', '分页定长易管理，分段变长贴语义', '**分段**：按逻辑意义（代码段、数据段、栈）划分变长区域，符合程序员视角，但产生外部碎片、交换不便。

**分页**：地址空间切成定长页（x86 默认 4KB），虚拟页映射到任意物理页框，无外部碎片（只有页内碎片，平均半页），便于换入换出和共享。现代 x86-64 是"分段兼容 + 纯分页"：段基址基本设 0，保护靠页表权限位。多级页表（四级：PGD/PUD/PMD/PTE）解决页表本身太大——稀疏地址空间不必为不存在的区域建表。

面试常问：为什么页大小 4KB——太大内部碎片多、太小页表大且 TLB 覆盖低；大页（2MB/1GB）减少 TLB miss。', '', '内存', '进阶', 27 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '分页与分段');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '页表与TLB', '页表存映射，TLB缓存加速翻译', '每次内存访问都要虚拟→物理翻译：查四级页表要 4 次内存访问，太慢，于是用 TLB（翻译后备缓冲）缓存最近的页表项。命中则一次访问完成；miss 则硬件页表遍历（page walk），页表项无效才触发缺页异常。

进程切换要刷 TLB（或用 PCID/ASID 标签区分进程）——这是进程切换比线程切换贵的原因之一。相关概念：多级页表节省内存但增加遍历层级；HugePage 让一条 TLB 项覆盖 2MB；TLB shootdown（多核同步失效）是内核锁竞争来源。

面试考点：TLB 是"页表的 cache"；局部性好的程序命中率高。量化：TLB miss 代价约 10~100ns。', '', '内存', '入门', 28 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '页表与TLB');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '缺页中断', '访问未映射页触发，内核按需分配', '访问的虚拟页没有物理页框（页表项 present 位为 0）时 CPU 触发 #PF 异常，内核 do_page_fault 处理：地址合法（在 VMA 内）则分配物理页、读入数据（文件页从磁盘、匿名页清零）、填页表、返回重新执行指令；地址非法则发 SIGSEGV。

分类：**minor fault**（页在内存但没建映射，如 malloc 首次写，微秒级）vs **major fault**（要从磁盘读，毫秒级，性能杀手）。按需分页让 malloc 大内存很便宜。

面试考点：缺页是 fault 类异常，处理完重新执行同一条指令；fork COW 也靠缺页实现（页标只读，写时触发）。观测：/usr/bin/time -v 看缺页计数。', '# 观察进程缺页次数
/usr/bin/time -v ./your_program 2>&1 | grep -i fault
ps -eo pid,min_flt,maj_flt,cmd | head', '内存', '进阶', 29 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '缺页中断');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '页面置换算法', 'FIFO简单有Belady异常，LRU实用', '内存不足时选哪个页换出：**OPT**（换出最久不用的，理论上限，用于对比）；**FIFO**（换最早的，可能出现 Belady 异常——加内存反而缺页更多）；**LRU**（换最久未访问的，符合局部性，无 Belady，但精确实现要每次访问更新时间戳，太贵）；**Clock/二次机会**（环形链表+访问位，扫到 1 清零给机会，0 才换出，LRU 的工程近似）；改进 Clock 加修改位，优先换干净页。Linux 实际用 active/inactive 双链表近似 LRU。

面试必考：给访问序列算 FIFO/LRU 缺页次数。坑：LRU 对"顺序扫大文件"这种无局部性负载反而不如 FIFO——全缓存被一次性污染。', '', '内存', '进阶', 30 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '页面置换算法');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '伙伴系统', '2的幂次块管理物理页，抑制外碎片', 'Linux 管理物理页框用伙伴系统：空闲页按 2^n（n=0..11，即 1 页到 4MB）分桶；分配 8KB 就从 8KB 桶拿，没有就把 16KB 块劈成两半（互为伙伴）；释放时检查相邻伙伴是否也空闲，是则合并成大块。

优点：外部碎片小、合并拆分快（O(log n)，位运算找伙伴）；缺点：内部碎片（要 5 页给 8 页）。数据挂在每个 NUMA 节点的 zone（DMA/DMA32/Normal）的 free_area 链表上。

面试考点：为什么物理内存管理要防外部碎片——内核很多场景要连续物理页（DMA、大页）。观测：/proc/buddyinfo 显示各 order 空闲块数，高阶少说明碎片化，会影响透明大页分配。', '# 查看伙伴系统各阶空闲块
cat /proc/buddyinfo
# 手动触发碎片规整
echo 1 | sudo tee /proc/sys/vm/compact_memory', '内存', '进阶', 31 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '伙伴系统');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', 'slab分配器', '对象缓存池，消灭小对象内碎片', '伙伴系统最小分配单位是页（4KB），内核大量小对象（task_struct、inode、dentry，几十到几百字节）直接分配浪费严重。slab 思路：按对象大小建"缓存"（kmem_cache），从伙伴系统拿整页切成固定大小槽位，维护 free 链表复用——对象级内存池，分配释放 O(1)。

变体：SLAB（原始）、SLUB（简化，Linux 默认）、SLOB（嵌入式）。面试考点：slab 是"空间换时间 + cache 对齐防抖动"的经典；用户态 malloc（ptmalloc/jemalloc/tcmalloc）思想同源。

观测：slabtop 看哪个 cache 占用高；dentry/inode 缓存过大可用 drop_caches 回收（生产慎用）。', '', '内存', '进阶', 32 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = 'slab分配器');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '文件的逻辑结构', '流式与记录式，顺序索引两路线', '文件对用户呈现为字节流（Unix 一切皆流）或定长记录。逻辑结构分类：**顺序文件**（日志，追加写最快）、**直接/索引文件**（按 key 直接定位，数据库数据页）、**索引顺序**（ISAM/LSM，兼顾范围扫与点查）。

物理层面 ext4 用 extent（连续块段）而非早期间接块指针：小文件快、大文件树也浅。页缓存把文件块缓在内存，读写默认都走缓存。

面试考点：为什么日志用顺序写（磁盘顺序 IO 比随机 IO 快百倍，LSM 的 WAL 同理）；fseek 只改内核偏移不读盘。坑：稀疏文件 du 与 ls 大小不一致；O_APPEND 保证多进程追加不交错。', '', '文件系统', '入门', 33 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '文件的逻辑结构');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', 'inode与目录项', 'inode存元数据，目录是名字映射', 'Unix 文件 = 文件名（目录项 dentry）+ inode（元数据：权限、大小、时间戳、数据块指针），两者分离。inode 有唯一编号，不存文件名——一个 inode 可被多个硬链接指向。目录本身是特殊文件，内容是"文件名→inode 号"映射表，路径查找就是逐级解析。

面试经典题："为什么 rm 文件后进程还能继续写"——rm 只删目录项（链接计数−1），进程持有的 fd 仍指向 inode，fd 关闭才释放数据块（磁盘空间不释放的经典坑）。

还有：inode 用尽（小文件太多，df -i 看）磁盘没满也建不了文件；mv 同分区只改目录项瞬间完成，跨分区是真拷贝。', 'ls -i file.txt          # 查看inode号
stat file.txt            # 元数据全览
df -i                    # 检查inode使用率
find . -inum 12345       # 按inode找文件', '文件系统', '入门', 34 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = 'inode与目录项');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '硬链接与软链接', '硬链接同inode，软链接存路径', '**硬链接**：多个目录项指向同一 inode，链接计数 +1，删除最后一个链接才释放数据；限制：不能跨文件系统（inode 号只在单文件系统内唯一）、不能链接目录（防循环）。

**软链接（符号链接）**：本身是独立 inode，内容存目标路径字符串；可跨文件系统、可指向目录和不存在路径（悬空链接）。

面试对比表常考：删除原文件后，硬链接照常可用（数据还在），软链接失效。应用：版本切换（current → v1.2.3，原子换链）、备份去重。坑：tar/rsync 默认如何处理链接要分清（-h/-L）；软链接环（a→b→a）导致 ELOOP 错误。', 'ln file.txt hard.txt      # 硬链接
ln -s /data/v2 current    # 软链接
ls -li                    # 看inode号和链接计数
readlink -f current       # 解析最终路径', '文件系统', '入门', 35 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '硬链接与软链接');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '文件描述符', '进程访问资源的整数句柄', 'fd 是进程级非负整数索引，指向内核打开文件表项（file 结构，含偏移、标志、inode 引用）。三级表：进程 fd 表 → 系统打开文件表 → inode 表；dup/fork 共享同一表项（共享偏移），独立 open 各有各的偏移。0/1/2 默认 stdin/stdout/stderr。一切皆 fd：普通文件、socket、管道、设备、epoll 实例、eventfd。

面试考点：每进程 fd 上限 ulimit -n（默认 1024，高并发服务必须调大）；系统级 file-max；"fd 泄露"（fd 没关，lsof 计数一直涨）。

坑：连接数 = fd 数；close-on-exec 标志防 fd 泄漏给 exec 的子进程（常见安全坑）。', 'ulimit -n                          # 当前进程fd上限
ls /proc/<pid>/fd | wc -l          # 进程已用fd数
lsof -p <pid> | awk ''{print $5}'' | sort | uniq -c', '文件系统', '入门', 36 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '文件描述符');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '磁盘调度算法', '电梯算法兼顾公平与寻道优化', '机械盘寻道是毫秒级，调度目标是减少磁头移动。**FCFS**：公平但磁头来回跑。**SSTF**（最短寻道优先）：贪心最近请求，可能饥饿远端。**SCAN**（电梯）：磁头沿一个方向扫到头再反向，途中服务所有请求；**C-SCAN** 单向循环（到头直接回起点，等待更均匀）；LOOK/C-LOOK 只到最后一个请求就反向/回卷，实际更常用。

Linux 现代 IO 调度器（mq-deadline、BFQ、kyber、none）运行在多队列框架上：SSD 无寻道，用 none 直通即可。

面试常考 SCAN 计算题。坑：SSD 上别用电梯类调度徒增延迟；iostat 看 await 判断 IO 是否排队。', '# 查看/切换IO调度器
cat /sys/block/sda/queue/scheduler
echo none | sudo tee /sys/block/nvme0n1/queue/scheduler', '存储', '进阶', 37 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '磁盘调度算法');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', 'RAID磁盘阵列', '条带化提性能，冗余换可靠性', '**RAID0**：条带化并行读写，性能翻倍但任一盘点挂全完（容量 N×盘）；**RAID1**：镜像，可靠性高容量减半；**RAID5**：条带+分布式奇偶校验，容忍坏一块盘，写惩罚（改数据要读-改-写校验块）；**RAID6**：双校验容忍两块（大盘重建慢，盘多建议 6）；**RAID10**：镜像+条带，数据库常用（性能好重建快，容量 50%）。

面试常算：可用容量、容错盘数、写惩罚系数（RAID5 写一次 = 4 次 IO）。软 RAID 用 mdadm。云时代 RAID 多被副本机制替代，但条带/镜像/纠删码思想在 Ceph、S3 里延续。

坑：RAID 不是备份（误删、勒索病毒照样全丢）。', 'cat /proc/mdstat              # 查看软RAID状态
sudo mdadm --detail /dev/md0  # 阵列详情', '存储', '入门', 38 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = 'RAID磁盘阵列');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '编译链接与装载', '预处理编译汇编链接，装载进内存', '四步：**预处理**（宏展开、头文件插入）→ **编译**（生成汇编）→ **汇编**（.o 目标文件：机器码+符号表+重定位表）→ **链接**（合并 .o 与库，符号解析、地址重定位，生成可执行文件）。

静态链接把库代码拷进可执行文件（独立但臃肿）；动态链接运行时由 ld.so 加载 .so（共享省空间、库可独立升级，但有版本地狱）。装载：execve 把 ELF 各 segment 映射进地址空间（lazy binding 首次调用才解析 PLT/GOT）。

面试考点：ELF 结构（.text/.data/.bss/符号表）；为什么未初始化全局变量不占可执行文件体积（.bss 只占位）；nm/objdump/readelf 是分析工具。', '', '基础', '入门', 39 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '编译链接与装载');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'basics', '缓冲区溢出', '越界写覆盖返回地址劫持控制流', '向定长缓冲区写入超长数据，越过边界覆盖相邻内存（栈上的返回地址、局部变量），可致崩溃或被植入跳转地址执行恶意代码。经典危险函数：strcpy/gets/sprintf（不检查长度），安全替代：snprintf/fgets 或显式边界检查。

现代缓解技术栈：NX/DEP（栈不可执行）、ASLR（地址随机化）、Stack Canary（返回地址前放哨兵值）、PIE、FORTIFY_SOURCE。

面试考点：为什么栈溢出能控制程序（函数返回 pop rip）；堆溢出与栈溢出区别；canary 如何被信息泄露绕过。写业务代码时，memcpy 长度来自外部输入、off-by-one 差一错误都是真实高危来源。', '/* C语言: 危险与安全写法对比 */
char buf[8];
strcpy(buf, input);   /* 危险: input超长即溢出 */
snprintf(buf, sizeof(buf), "%s", input);  /* 安全: 限长 */', '安全', '入门', 40 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'basics' AND title = '缓冲区溢出');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'CFS完全公平调度器', '红黑树按vruntime选最欠CPU进程', 'CFS 核心思想：理想情况下每个进程公平占有 CPU，用**虚拟运行时间 vruntime** 记账（权重越高涨得越慢）。就绪进程挂在以 vruntime 为键的红黑树，调度时取最左节点（vruntime 最小 = 最受亏待），入队出队 O(log n)。

nice 值映射为权重（nice 每 −1 权重 ×1.25）。时间片不固定，按目标延迟 sched_latency 与进程数动态算。睡眠进程唤醒时 vruntime 按 min_vruntime 修正，补偿有限。

对比 O(1)/MLFQ：CFS 不用固定时间片，交互响应靠"vruntime 记账 + 唤醒抢占"。面试考点：CFS 如何保证公平、实时调度类（SCHED_FIFO/RR 优先级 1~99）完全优先于 CFS。新内核（6.6+）转向 EEVDF，基于虚拟截止期，思想延续。', '', '调度', '进阶', 1 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'CFS完全公平调度器');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'nice值与调度优先级', 'nice -20到19调整CPU权重', 'nice 范围 −20（最高）~ 19（最低），默认 0，只影响 CFS 普通进程，映射到权重表（nice 0 = 1024，nice 19 ≈ 15）。普通用户只能调大 nice（降低优先级），调小需要 CAP_SYS_NICE/root。实时优先级（chrt，SCHED_FIFO/RR，1~99）完全压制 CFS。容器场景 cgroup cpu.weight 比 nice 更常用。

面试考点：nice 不是百分比而是权重比——nice 0 与 nice 10 的 CPU 分配比约 1024:110；RT 进程死循环会饿死全系统（要配 RLIMIT_RTTIME 兜底）。

观测：ps 的 ni/pri 列。', 'nice -n 10 ./heavy_job &      # 低优先级启动
renice -n -5 -p <pid>          # 提高优先级(需root)
ps -eo pid,ni,pri,comm | sort -k2 -n | head', '调度', '进阶', 2 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'nice值与调度优先级');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'CPU亲和性与绑核', '绑定CPU核减少迁移与缓存失效', 'CPU 亲和性（affinity）把进程/线程绑定到指定 CPU 集合。收益：L1/L2 缓存热度保持、NUMA 本地内存访问、隔离关键线程与干扰源（DPDK、数据库常用 isolcpus + 绑核）。代价：负载不均、丢失调度器均衡。

接口：taskset 命令、sched_setaffinity()、pthread_setaffinity_np()；中断亲和性在 /proc/irq/N/smp_affinity（网卡 RSS 队列绑核是网络调优标配）。

面试考点：绑核为何能稳定 p99 延迟（避免跨核迁移与 cache 冷启动）；cgroup cpuset 是容器绑核实现。坑：容器里 sched_getaffinity 看到的是宿主机 CPU，cpuset 与 taskset 叠加要算清楚。', 'taskset -c 0,1 ./app          # 绑定到CPU0和1
taskset -pc <pid>              # 查看进程亲和性
cat /proc/irq/24/smp_affinity_list  # 中断亲和', '性能', '进阶', 3 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'CPU亲和性与绑核');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', '上下文切换开销', '切换约1-5微秒，vmstat的cs观察', '上下文切换保存/恢复寄存器、栈指针、程序计数器；进程切换还要换页表（CR3）、刷 TLB、切内核栈。直接成本约 1~5μs，间接成本更大：缓存与 TLB 变冷，实际损失可达几十 μs。

来源：时间片用完（被动）、阻塞等 IO（自愿）、锁竞争、futex 唤醒。

测量：vmstat 的 cs 列（全系统每秒切换数）、/proc/[pid]/status 的 voluntary_ctxt_switches、perf stat -e cs。面试考点：线程切换为何比进程快（不换地址空间）；高并发下"线程多≠快"（切换风暴）；协程/io_uring 都在减少切换。经验值：4 核机 cs 持续超 10 万/s 就要查。', 'vmstat 1                  # 看 cs 列(每秒上下文切换)
grep ctxt /proc/self/status
perf stat -e cs sleep 5   # 统计切换次数', '性能', '进阶', 4 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = '上下文切换开销');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'NUMA架构', '多路CPU各有本地内存，跨节点慢', 'NUMA（非一致内存访问）：每个 CPU socket 带本地内存控制器，访问本地内存约 80ns、跨节点 140ns+（UPI 互连）。核数多（>16）时调度器要兼顾亲和：numa_balancing 自动迁移页到访问者本地，但迁移本身有开销。

策略：numactl 绑定节点（--cpunodebind --membind）、大内存应用按节点分区。first-touch 策略：页在首次触碰者所在节点分配——多线程程序应让线程自己初始化自己的数据。

面试考点：为什么 NUMA 机器内存带宽不均。观测：numactl -H 看节点距离，numastat 看分配与 miss。坑：单线程大内存应用绑一个节点可能带宽打满而其他节点闲置；K8s Topology Manager 就是干这个的。', 'numactl -H                    # 查看NUMA拓扑与距离
numactl --cpunodebind=0 --membind=0 ./app
numastat                      # 各节点内存统计', '内存', '高级', 5 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'NUMA架构');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', '大页内存HugePages', '2MB大页减少TLB缺失与页表开销', '默认页 4KB，大页 2MB（PMD 级）或 1GB。收益：TLB 一项覆盖 2MB（覆盖率 ×512）、页表遍历层级变浅、页表内存省（1GB 内存按 4KB 页要 2MB 页表）。

两类：**静态大页**（hugetlbfs，启动时预留，保证不 swap，数据库/虚拟机用）与**透明大页 THP**（内核自动把 2MB 对齐匿名页合并，khugepaged 后台整理）。THP 的坑：整理时延迟毛刺（Redis/MongoDB 建议关 THP）、碎片时分配回退。

面试考点：大页为什么快（TLB miss 次数与 page walk 深度）；数据库为何用静态大页（锁内存防 swap + TLB）。观测：/proc/meminfo 的 HugePages_*。', 'grep -i huge /proc/meminfo
echo 64 > /proc/sys/vm/nr_hugepages   # 预留64个2MB大页
cat /sys/kernel/mm/transparent_hugepage/enabled', '内存', '高级', 6 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = '大页内存HugePages');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'swappiness调优', '0到100控制换页倾向，DB设1', 'swap 把匿名页换出到磁盘扩展内存。vm.swappiness（0~100，默认 60，新内核可到 200）控制匿名页 vs 页缓存的回收倾向：0 = 尽量不换（除非 OOM 边缘），100 = 积极换。数据库服务器常设 1~10。

zswap/zram：换出前先压缩放内存（zram 用内存块设备当 swap，Android 标配），成本远低于磁盘。

面试考点：swap 使用时系统变卡的机制（major fault + IO 抖动）；vmstat 的 si/so 持续非零说明内存真不够；"swap 用量 100% 但 si/so 为 0"可能只是历史遗留，内存够时 swapoff -a && swapon -a 换回。坑：容器默认禁 swap（memory.swap.max），K8s 长期不支持 swap 因 QoS 与驱逐不可控。', 'cat /proc/sys/vm/swappiness
sysctl vm.swappiness=10
vmstat 1        # si/so列非零说明正在换页
swapon --show', '内存', '进阶', 7 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'swappiness调优');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'OOM Killer机制', '内存耗尽按badness选进程杀掉', 'Linux 默认 overcommit（允许分配超物理内存），真分配不出时触发 OOM Killer：给每个进程算 badness 分（主要按占用内存比例，即 oom_score），结合 oom_score_adj（−1000~1000，K8s 的 Guaranteed/Burstable/BestEffort 就靠它）选最高者 SIGKILL。

排查：dmesg | grep -i "killed process" 看完整现场；/proc/[pid]/oom_score 看实时分数。

面试考点：为什么 MySQL 常被杀而不是罪魁（谁占内存多杀谁，adj 可调）；cgroup OOM（容器限额触发，只在组内选）与全局 OOM 的区别。预防：earlyoom 提前介入、监控 si/so 与 available。坑：OOM 发生在申请内存的进程上下文，可能误杀无关进程。', 'dmesg -T | grep -iE ''out of memory|killed process''
cat /proc/<pid>/oom_score /proc/<pid>/oom_score_adj
echo 500 | sudo tee /proc/<pid>/oom_score_adj', '内存', '进阶', 8 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'OOM Killer机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'mmap内存映射', '文件映射进地址空间按需读页', 'mmap 把文件（或匿名内存、设备）映射到进程虚拟地址空间，之后用普通内存访问读写文件，由缺页中断按需调入页缓存页——省掉 read/write 的系统调用与内核到用户拷贝。适用：大文件随机访问、共享内存（MAP_SHARED）、加载动态库。

陷阱：写回时机不可控（要 msync/fsync）；访问越界映射区 SIGBUS；32 位地址空间映射大文件会耗尽；小文件顺序读 mmap 未必比 read 快（每页一次缺页异常也有成本）；文件被截断后访问映射区会崩。

面试对比：read = 两次拷贝+系统调用；mmap = 建映射+缺页驱动，随机读大文件优势明显。', '/* C语言: mmap读文件前100字节 */
/* gcc mmap_demo.c -o mmap_demo */
#include <sys/mman.h>
#include <fcntl.h>
#include <stdio.h>
#include <unistd.h>
int main() {
    int fd = open("/etc/hostname", O_RDONLY);
    char *p = mmap(NULL, 4096, PROT_READ, MAP_PRIVATE, fd, 0);
    printf("%.100s\n", p);
    munmap(p, 4096);
    close(fd);
    return 0;
}', 'IO', '进阶', 9 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'mmap内存映射');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', '写时复制COW', 'fork先共享只读页，写时才复制', 'COW（Copy-On-Write）：fork 时不复制父进程物理页，父子页表都指向同一份并标只读；任一方写入触发缺页，内核才复制该页并恢复可写。效果：fork 从 O(内存大小) 降到 O(页表复制)，fork 后马上 exec 的程序（shell）几乎零拷贝。

Redis 的 bgsave（fork 子进程做 RDB 快照）正靠 COW：快照期间父进程写入越多复制页越多（极端内存翻倍）。KVM、容器镜像层、btrfs 快照都是 COW 思想。

面试考点：COW 解决什么问题、Redis fork 卡顿与内存放大原因（透明大页按 2MB 粒度复制更放大，故关 THP）。量化：单次 COW = 一次缺页 + 4KB 复制，微秒级。', '', '内存', '进阶', 10 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = '写时复制COW');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', '页缓存page cache', '文件数据缓内核，free看available', '页缓存缓存文件内容（读：预读；写：先写缓存标脏页，后台 flusher 线程定期刷盘），是 Linux 吃内存的大头——"free 看到的 free 很少"通常不是内存不够，要看 available 列。buffer cache 历史上管块设备原始块，现代内核已并入 page cache。direct IO（O_DIRECT）绕过缓存。

回收：内存压力下按 LRU（active/inactive 链表）回收干净页，脏页先写回。手动清缓存：echo 3 > drop_caches（测试冷启动用，生产慎用）。

面试考点：为什么第二次 cat 大文件飞快；write 返回成功只是进了缓存，掉电丢数据要 fsync。', 'free -h                          # 看 buff/cache 与 available
cat /proc/meminfo | grep -E ''Dirty|Writeback''
echo 3 | sudo tee /proc/sys/vm/drop_caches  # 清页缓存', '内存', '进阶', 11 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = '页缓存page cache');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'sync与fsync刷盘', 'fsync刷指定文件，fdatasync更快', 'write() 只把数据放进页缓存即返回；落盘保证靠：**sync()**（刷全部脏页，重）、**fsync(fd)**（刷该文件数据+元数据，等磁盘确认）、**fdatasync(fd)**（只刷数据+必要元数据，更快）。数据库 WAL、etcd 把 fsync 延迟当命根：SSD 约 0.1~1ms、机械盘 5~10ms，组提交（group commit）把多次写合并一次 fsync 摊薄。open 时 O_SYNC/O_DSYNC 每次写都同步（慢）。

面试考点：rename 场景要先 fsync 目录 fd 保证目录项落盘；ext4 的 data=ordered 下 fsync 为何仍必须；断电时磁盘自带缓存可能撒谎（需禁用或依赖 BBU 电容）。

观测：strace 统计应用的刷盘频率。', '# 统计某进程的刷盘调用
strace -e trace=fsync,fdatasync -c -p <pid>
# Go 中主动刷盘: f.Sync() 等价 fsync', 'IO', '进阶', 12 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'sync与fsync刷盘');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', '直接IO与mmap对比', 'O_DIRECT绕缓存，mmap省拷贝', 'O_DIRECT 绕过页缓存，在用户缓冲与磁盘间直接 DMA 传输，要求地址/偏移/长度按 512B（或 4KB）对齐。适用：数据库自带缓冲池（InnoDB 不要双重缓存）、大文件备份不污染缓存、配异步 IO 才真异步。

mmap 把文件映射进内存按页懒加载。对比选型：顺序大 IO、自管理缓存 → O_DIRECT；随机小访问、代码简单 → mmap。

双重缓存（double buffering）是经典面试点：文件系统缓存一份+应用缓存一份，浪费内存且刷脏不可控。坑：O_DIRECT 不保证并发写一致性语义；tmpfs/overlay 不支持 O_DIRECT。', '', 'IO', '高级', 13 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = '直接IO与mmap对比');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', '五种IO模型', '阻塞非阻塞多路复用信号驱动异步', '按"等待数据就绪"与"数据拷贝"两阶段分：**阻塞 IO**（全程挂起，一连接一线程）；**非阻塞 IO**（轮询，CPU 空转，很少单用）；**IO 多路复用**（select/poll/epoll，一线程管万级连接，就绪才处理，Redis/Nginx 核心）；**信号驱动 IO**（SIGIO 通知，少用）；**异步 IO**（AIO/io_uring，提交后内核完成拷贝才通知，最彻底）。

两阶段论是面试核心：前四种都是同步 IO（数据从内核拷到用户是调用线程自己做的），只有真 AIO 是全异步。C10k 问题催生了 epoll/kqueue/IOCP。

选型：连接多且大多空闲（IM、网关）用多路复用；连接少且计算重，阻塞多线程更简单。', '', 'IO', '进阶', 14 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = '五种IO模型');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'select与epoll演进', 'epoll用回调替代轮询，O(1)就绪', '**select**：fd 集合用位图（1024 上限）、每次调用全量拷贝到内核、内核 O(n) 轮询、返回后用户再 O(n) 遍历。**poll**：链表存 fd 无数量上限，其余同 select。

**epoll** 三步：epoll_create 建实例（内核红黑树管所有关注 fd + 就绪链表）；epoll_ctl 增删改（fd 就绪靠驱动回调挂入就绪链表，不用每次重传）；epoll_wait 只取就绪链表，百万连接也只拷贝活跃部分。

性能差异本质：select/poll 每轮 O(n) 轮询+全量拷贝，epoll 趋近 O(1)。面试必考三者对比表。坑：fd 全活跃时 epoll 与 select 差距不大；fd 上限由 ulimit -n 决定。', '/* C语言: epoll服务端骨架 */
int epfd = epoll_create1(0);
struct epoll_event ev, evs[1024];
ev.events = EPOLLIN;
ev.data.fd = listen_fd;
epoll_ctl(epfd, EPOLL_CTL_ADD, listen_fd, &ev);
for (;;) {
    int n = epoll_wait(epfd, evs, 1024, -1);
    for (int i = 0; i < n; i++) {
        if (evs[i].data.fd == listen_fd) { /* accept并ADD */ }
        else { /* read/write, 关闭时EPOLL_CTL_DEL */ }
    }
}', '网络', '进阶', 15 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'select与epoll演进');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'epoll的LT与ET', 'LT反复通知，ET须一次读到EAGAIN', '**LT（水平触发，默认）**：fd 就绪就反复通知，epoll_wait 每次都再报，可分多次 read 读完，容错高，select/poll 等价 LT。

**ET（边缘触发）**：只在"未就绪→就绪"跳变时通知一次，必须循环 read 到 EAGAIN 否则丢数据，且 fd 必须设非阻塞（阻塞 fd 在 ET 下最后一次 read 会卡死整个循环）。ET 好处：通知次数少、就绪队列不积压（Nginx 用 ET）。

面试经典题：ET 为什么必须非阻塞+while 循环读到 EAGAIN——漏读的数据不会有第二次通知。坑：ET 下多线程抢同一 fd 要配 EPOLLONESHOT。', '/* C语言: ET模式正确读法(fd须非阻塞) */
for (;;) {
    ssize_t n = read(fd, buf, sizeof(buf));
    if (n > 0) { /* 处理数据 */ }
    else if (n == 0) { close(fd); break; }   /* 对端关闭 */
    else if (errno == EAGAIN) break;         /* 读完了 */
    else if (errno == EINTR) continue;       /* 信号打断 */
    else { close(fd); break; }               /* 真错误 */
}', '网络', '进阶', 16 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'epoll的LT与ET');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'io_uring异步IO', '共享环形队列，真正异步零调用', 'io_uring（Linux 5.1+）用两个用户/内核共享的环形队列：SQ（提交队列）放请求、CQ（完成队列）取结果，正常路径提交与收割都不用系统调用，支持真正的异步读写、链式请求（IOSQE_IO_LINK）、固定缓冲区/文件注册（省每次的 fd 解析与引用计数）、poll 模式。

对比 epoll：epoll 只解决"就绪通知"，读写仍是同步系统调用；io_uring 连读写都异步化，数据拷贝由内核完成，高 IOPS 场景比 epoll+非阻塞快 20% 到数倍。

风险：早期 CVE 多，部分发行版/容器默认 seccomp 拦截。面试关注：与原生 AIO（只支持 O_DIRECT、伪异步）的本质区别。', '', 'IO', '高级', 17 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'io_uring异步IO');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', '零拷贝sendfile', '数据不经过用户态直达网卡', '传统 read+write 发文件：磁盘→内核缓冲→用户缓冲→socket 缓冲→网卡，4 次拷贝 4 次切换。**sendfile**(out_fd, in_fd) 省掉用户态：数据从页缓存直接到 socket 缓冲；配合 SG-DMA（网卡支持 scatter-gather）实现真零拷贝（页缓存 DMA 直达网卡，CPU 一次不碰）。

splice 在两 fd 间移动数据（管道中转，通用版 sendfile）；mmap+write 算半零拷贝。Kafka 高吞吐秘诀之一就是 sendfile 发消息。

面试考点：零拷贝省的是 CPU 拷贝和上下文切换，不是网络传输本身；sendfile 限制（in_fd 须支持 mmap 语义）。Java transferTo、Go 的 sendfile 封装同源。', '/* C语言: sendfile发文件给socket */
#include <sys/sendfile.h>
off_t offset = 0;
sendfile(sock_fd, file_fd, &offset, file_size);', '网络', '进阶', 18 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = '零拷贝sendfile');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'Linux原生AIO', '仅限O_DIRECT，io_uring是继任者', 'Linux 原生 AIO（libaio，io_submit/io_getevents）：提交读写到内核，完成后从事件队列取结果。硬伤：只有配 O_DIRECT 才是真异步（缓冲 IO 会退化同步阻塞）、只支持文件不支持 socket、接口反人类（手工填 iocb 控制块）、与页缓存体系割裂。POSIX AIO（aio_read）在 Linux 是 glibc 用线程池模拟的，不是内核异步。

所以高并发网络服务主流仍是 epoll 同步非阻塞；文件异步等到 io_uring 才真正解决。

面试考点：AIO 与 epoll 的本质区别（AIO 通知"完成了"，epoll 通知"可以做了"）；Windows IOCP 是真正的 Proactor 模型。知道原生 AIO 的坑能体现深度。', '', 'IO', '高级', 19 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'Linux原生AIO');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'ext4与xfs选型', 'ext4通用均衡，xfs擅长大文件', '**ext4**：ext 系列演进，extent 代替间接块、日志校验、延迟分配（先写缓存真落盘才分配块，减少碎片），最大 1EB 卷，成熟稳定，默认首选。

**XFS**：SGI 来的高性能日志文件系统，B+ 树管理 extent 与目录，分配组（AG）并行分配，大文件/高并发 IO（视频、数据库大表）强，支持 reflink；短板：小文件/元数据密集操作 historically 弱于 ext4，且不能缩容（只能备份重建）。

选型面试题：通用服务器 ext4；大文件流式/高并发随机 xfs；海量小文件考虑 ext4 调 inode 密度。两者都支持 journal/ordered/writeback 三种数据模式。', '', '文件系统', '进阶', 20 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'ext4与xfs选型');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', '日志文件系统原理', '先写日志再落盘，崩溃可回放', '崩溃一致性难题：一次"创建文件"要改 inode 位图、目录块、inode 表多处，中途断电就元数据不一致。日志（journaling）：先把操作序列写进专门日志区（顺序写，快），提交后再慢慢改实际位置，崩溃后重放日志恢复到一致点。

三种模式：data=journal（数据+元数据都记日志，最安全最慢）、data=ordered（默认：元数据记日志，数据先于元数据落盘）、data=writeback（只保元数据一致，数据可能旧）。fsck 时代 vs 日志时代：ext3 起挂载秒级恢复。

面试考点：WAL 思想同源（数据库 redo log、etcd raft log）；日志写是顺序 IO 影响小；ordered 模式仍可能丢"最近几秒"数据。', '', '文件系统', '高级', 21 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = '日志文件系统原理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'LVM逻辑卷管理', 'PV-VG-LV三层抽象，在线扩容', 'LVM 三层：物理卷 PV（磁盘/分区）→ 卷组 VG（存储池）→ 逻辑卷 LV（可用块设备，可格式化挂载）。价值：跨物理盘（条带）、在线扩容（lvextend + resize2fs/xfs_growfs）、快照（COW 做备份）、精简配置 thin pool。

云盘时代很多场景被云盘快照/在线扩容替代，但多盘合并、快照仍是刚需。

面试考点：扩容命令顺序、快照原理（COW 映射表）、与 RAID 的区别（RAID 管冗余与性能，LVM 管灵活分配，常叠用：RAID→PV）。坑：xfs 不能缩容、ext4 缩容有风险；thin pool 写满会崩（监控 data%）。', '', '存储', '进阶', 22 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'LVM逻辑卷管理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'OverlayFS容器镜像', '多层堆叠联合挂载，写时复制', 'OverlayFS 把多个只读 lower 层 + 一个可写 upper 层联合挂载成统一视图：读时从上往下找（上层优先），写时若文件在 lower 层先 copy_up 到 upper 再改（写时复制），删除用 whiteout 文件标记。

Docker 镜像 = N 个只读层 + 容器一个可写层，层可共享（十个镜像共用一个 base 层只存一份），分发按层去重。存储驱动还有 btrfs/zfs 原生快照、vfs（测试用，无层共享）、fuse-overlayfs（rootless）。

面试考点：镜像为何分层（复用与增量分发）、容器里写大量数据为什么慢（copy_up + 写放大，数据应挂 volume）、删除大文件空间不释放（whiteout 只是标记）。', '', '容器', '高级', 23 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'OverlayFS容器镜像');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'namespace七种隔离', 'pid/net/mnt等七种视图隔离', 'namespace 让进程看到独立资源视图，是容器隔离基石：**pid**（独立编号，容器内 PID 1）、**net**（独立网卡/协议栈/端口）、**mnt**（独立挂载视图，配 pivot_root 换根）、**uts**（主机名）、**ipc**（消息队列/共享内存隔离）、**user**（uid 映射，rootless 核心：容器内 root 映射到宿主机普通用户）、**cgroup**（cgroup 路径视图隔离）。

clone 加 CLONE_NEW* 标志或 unshare 创建；nsenter 进入已有命名空间（排障神器）；/proc/[pid]/ns/ 下看 inode 号，相同即共享同一命名空间。

面试考点：容器 = namespace（隔离）+ cgroup（限额）+ 镜像（rootfs）；user ns 与 rootless 安全模型。', 'unshare --pid --fork --mount-proc bash  # 新pid ns
ls -l /proc/self/ns/                    # 查看自身ns inode
nsenter -t <pid> -n ss -tlnp            # 进容器net ns看端口', '容器', '进阶', 24 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'namespace七种隔离');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'cgroups资源限制', '按组限制CPU内存IO，容器限额基础', 'cgroups（v1 多层级树，v2 统一层级）把进程编组，控制器管资源。常用控制器：**cpu**（cpu.weight 权重、cpu.max 硬限 CFS 带宽）、**memory**（memory.max 硬限、memory.high 节流，超限触发 cgroup OOM）、**io**（io.max 限 IOPS/带宽）、**pids**（进程数上限防 fork 炸弹）、**cpuset**（绑核）。

v2 改进：统一树，解决 v1 各控制器层级不一致的怪坑，加 eBPF 钩子。

面试考点：cpu.max="200000 100000" 表示 100ms 周期最多用 200ms CPU 时间=2 核；memory 超限是 OOM Kill 而非限速；K8s requests/limits 与 cgroup 参数映射。实验：直接读写 /sys/fs/cgroup/ 下文件即可。', '# cgroup v2 手工建组限制内存100MB
mkdir /sys/fs/cgroup/demo
echo 100M > /sys/fs/cgroup/demo/memory.max
echo <pid> > /sys/fs/cgroup/demo/cgroup.procs
cat /sys/fs/cgroup/demo/memory.current', '容器', '进阶', 25 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'cgroups资源限制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', '容器与虚拟机', '容器共享内核，VM硬件级虚拟化', '**虚拟机**：Hypervisor（KVM/ESXi）虚拟出硬件，跑完整 Guest OS，隔离强（硬件级）、开销大（GB 内存、秒级启动、性能损耗 5%~15%）。

**容器**：宿主机内核上的隔离进程，namespace 隔离视图 + cgroup 限额 + 镜像 rootfs，共享内核，毫秒启动、近零开销、密度高。

面试对比维度：隔离性（容器共享内核，内核漏洞影响所有容器 → 所以有 Kata Containers/gVisor 这种"轻 VM 跑容器"折中）、启动速度、资源开销、镜像体积、内核版本绑定（容器内核=宿主机内核）。误区：容器不是轻量 VM，是"被欺骗的进程"；Docker 也不是容器全部（containerd/runc/podman）。Windows 跑 Linux 容器实际是套了 VM（WSL2/Hyper-V）。', '', '容器', '进阶', 26 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = '容器与虚拟机');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'chroot与换根', '改变进程根目录，文件隔离基础', 'chroot(newroot) 把进程根目录 "/" 指到新路径，之后绝对路径都在新根下解析——最早的"jail"。弱点：**不是安全边界**（root 可 mknod 设备、ptrace、经典 fchdir 到旧根 fd 再 chroot(".") 循环跳出）；只影响路径解析，不影响 net/pid/uid。

pivot_root 更彻底：把旧根挂到指定目录再 umount，容器运行时（runc）用 mount ns + pivot_root 组合。

面试考点：chroot 为什么不是安全机制（逃逸前提是拿到 CAP_SYS_CHROOT 且能引用旧根外对象）；缓解：chroot 后立即降权、配合 mount namespace。容器逃逸常见路径：特权容器、挂载 docker.sock、内核漏洞。', '', '容器', '进阶', 27 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'chroot与换根');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', '进程隔离实践', '降权加namespace纵深防御', '运行不可信代码的隔离组合拳（按强度递增）：① 独立用户降权（最小权限）；② rlimit 限资源（CPU/内存/fd/进程数）；③ chroot 或 mount ns + pivot_root 限制文件视野；④ pid/net/ipc ns 隔离视图；⑤ seccomp-bpf 过滤系统调用；⑥ capability 裁剪（cap_drop ALL）；⑦ VM 级（Firecracker microVM）或用户态内核（gVisor）。

评测系统（OJ）典型做法：fork → 降权 → setrlimit → chroot → seccomp → exec 判题程序，父进程监控资源用量。

面试考点：为什么单 chroot 不够；seccomp 与 AppArmor 区别（syscall 过滤 vs LSM 路径策略）；gVisor 原理（用户态实现 syscall 层）。', '', '安全', '高级', 28 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = '进程隔离实践');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'Linux启动流程', 'BIOS-GRUB-内核-systemd到登录', '上电 → BIOS/UEFI 自检并从启动盘加载引导程序 → GRUB（读 grub.cfg）→ 加载 vmlinuz 内核与 initramfs 到内存并移交控制权 → 内核解压、初始化（内存、调度器、驱动），挂载 initramfs 找真根文件系统并 switch_root → 启动 PID 1（现代是 systemd）→ systemd 按 target（multi-user/graphical）按 unit 依赖图并行拉起服务 → getty 登录。

面试考点：initramfs 的作用（先建临时根装驱动再找真根）；PID 1 的特殊性（收养孤儿、忽略默认信号处理）；runlevel 与 target 对应关系。

排障：systemd-analyze blame 看启动慢在哪个服务；紧急模式（emergency.target）修 fstab 错误。', '', '启动', '进阶', 29 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'Linux启动流程');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'systemd单元管理', 'unit描述服务，systemctl统一管', 'systemd 用 unit 文件描述资源：.service（服务）、.socket（套接字激活）、.timer（定时，替代 cron）等。关键字段：[Unit] 依赖（After/Requires/Wants）；[Service] 的 Type（simple/forking/notify）、Restart=always、User；[Install] WantedBy。systemctl start/enable/status，journalctl -u 看日志。

面试考点：enable 与 start 的区别（enable 建软链开机自启）；Type 选错会误判服务退出（forking 写成 simple）；Restart 配 StartLimitBurst 防崩溃循环；NoNewPrivileges/PrivateTmp 是加固标配；Wants 弱依赖、Requires 强依赖。', '# /etc/systemd/system/myapp.service
[Unit]
Description=My App
After=network.target

[Service]
ExecStart=/usr/local/bin/myapp
Restart=always
User=app

[Install]
WantedBy=multi-user.target', '启动', '进阶', 30 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'systemd单元管理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', '信号机制与可靠信号', '异步通知，9和19不可捕获', '信号是内核向进程投递的异步事件：kill、硬件异常（SIGSEGV/SIGFPE）、终端（Ctrl-C 发 SIGINT）、子进程退出（SIGCHLD）、闹钟（SIGALRM）。处理三选：默认动作、忽略、sigaction 捕获。

1~31 标准信号不排队（多次发送合并为一次，"不可靠"），32~64 实时信号排队且可带数据（sigqueue）。**SIGKILL(9) 与 SIGSTOP(19) 不可捕获/忽略/阻塞**——kill -9 必杀的原因；进程收到 9 没死一定是 D 状态或僵尸。

面试考点：信号处理函数的异步信号安全（只能用 async-signal-safe 函数，printf/malloc 都不行）；自管道/sigwaitinfo 把信号转同步处理；信号掩码与 sigprocmask 的竞态。', '', '信号', '进阶', 31 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = '信号机制与可靠信号');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'ptrace与strace原理', '进程跟踪系统调用，调试器基石', 'ptrace 让一个进程观察/控制另一个：PTRACE_ATTACH 附加、PTRACE_SYSCALL 在每次系统调用入口/出口停下、PEEKDATA/POKEDATA 读写内存。gdb（断点、单步）、strace（打印每次 syscall 及参数耗时）、ltrace（库函数）、perf trace 都建立在它上面。

strace 定位套路：-c 统计各调用耗时占比、-e trace=openat,read 过滤、-p 附加运行中进程、-f 跟随 fork。

面试考点：strace 为什么有性能开销（每次 syscall 两次停下，慢 10~100 倍，生产慎用 -f 全开）；替代方案 bpftrace/eBPF 低开销动态追踪；yama ptrace_scope 限制容器内 attach。典型战例：进程挂死 strace 一看卡在 futex/read，直接锁定等锁还是等 IO。', '', '调试', '高级', 32 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'ptrace与strace原理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'proc文件系统', '内核数据结构的虚拟窗口', '/proc 是 procfs 虚拟文件系统，不占磁盘，读时由内核即时生成。两大块：**系统信息**（cpuinfo、meminfo、loadavg、stat、net/*、sys/* 可写调参）与**进程信息**（/proc/[pid]/：status 概要、maps 内存映射、fd/ 打开文件、cmdline、stack 内核栈、oom_score、smaps 精确内存、io IO 统计）。ps/top/ss 本质都是解析 /proc。

面试考点：为什么 cat /proc/xxx 大小显示 0 却有内容（动态生成）；/proc/sys 与 sysctl 命令等价（持久化要写 /etc/sysctl.conf）；容器里 /proc 看到宿主机的 CPU/内存（需 lxcfs 修正）。

排障三板斧都源于此：ls fd、cat status、cat stack。', 'cat /proc/meminfo | head -5
cat /proc/<pid>/stack        # 进程内核栈(需root)
cat /proc/<pid>/io           # 进程读写IO统计
cat /proc/pressure/cpu       # PSI压力指标', '调试', '进阶', 33 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'proc文件系统');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'load average解读', '运行加不可中断进程数指数平均', 'load average（1/5/15 分钟）是处于 R（运行/就绪）+ D（不可中断睡眠，多在等磁盘/NFS）状态的进程数的指数衰减平均值——**不只是 CPU**！

解读：load ≈ 核数说明满载；持续远大于核数说明有排队；load 高但 CPU 利用率低 → 大量 D 状态（IO 瓶颈或 NFS 卡死），用 ps 找 D 态进程。

面试陷阱题："load 高 CPU 低是什么问题"——答 IO 等待/D 状态进程。与 CPU 使用率区分：8 核机 load 8 = 刚好，4 核机 load 8 = 过载一倍。容器里 load 是宿主机全局值（load 不在 cgroup 里隔离），是云环境误判重灾区。', 'uptime
cat /proc/loadavg
# 找出D状态(不可中断睡眠)进程
ps -eo stat,pid,cmd | awk ''$1 ~ /^D/''', '性能', '进阶', 34 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'load average解读');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', '性能分析工具链', 'top到火焰图逐层定位瓶颈', '分层工具箱：总览 top/htop（CPU、内存、load）；CPU：vmstat（r 队列、cs、us/sy）、pidstat（按进程）；内存：free、/proc/meminfo、smem（PSS）；磁盘：iostat -x（await、%util）、iotop；网络：ss、sar -n；系统调用：strace -c；内核态 CPU：perf record + 火焰图（采样栈聚合，宽度=耗时占比，一眼看热点）；off-CPU 分析（bpftrace）查阻塞。

方法论：USE（利用率/饱和度/错误）与 RED（速率/错误/时延）。

面试常让"描述一次线上 CPU 100% 排查"：top 找进程 → top -H 找线程 → perf record -g 抓栈 → 火焰图定位函数 → 结合业务。别忘 /proc/pressure（PSI）看资源压力。', 'perf record -g -p <pid> sleep 30   # 采样30秒
perf report                        # 查看热点
# 火焰图(需装FlameGraph脚本):
# perf script | stackcollapse-perf.pl | flamegraph.pl > cpu.svg', '性能', '高级', 35 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = '性能分析工具链');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'backlog与fd限制', '连接队列与句柄上限决定并发', '高并发两大资源墙：① **listen backlog**：全连接队列长度（与 somaxconn 共同作用），队列满新连接被丢，netstat -s 看 listen queue overflow；② **fd 上限**：ulimit -n（默认 1024 太低）、/etc/security/limits.conf 持久化、systemd 服务用 LimitNOFILE=、系统级 fs.file-max。每连接一个 fd，还有内存（读写缓冲各几十 KB）。

面试考点：C10M 的算术（fd、内存、端口、backlog 逐个算）；"Too many open files" 多为 fd 泄漏；SO_REUSEPORT 多进程同端口分担 accept 压力。

观测：ss -s、cat /proc/sys/net/core/somaxconn、ls /proc/pid/fd | wc -l。', 'ulimit -n 65535                  # 临时提升fd上限
ss -ltn                            # Recv-Q列看backlog积压
cat /proc/sys/net/core/somaxconn
sysctl -w fs.file-max=2000000', '网络', '进阶', 36 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'backlog与fd限制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', '时间子系统与NTP', '单调时钟算间隔，NTP平滑校时', '内核计时：时钟源（TSC 最快最常用、HPET，/sys/devices/system/clocksource 查看）+ 时钟事件（tick 或 NO_HZ 动态 tick 省电）。

clock_gettime 两大时钟：**CLOCK_REALTIME**（墙上时间，可被 NTP 改）vs **CLOCK_MONOTONIC**（单调递增，算间隔必须用它——用 REALTIME 算超时遇校时会出 bug，经典坑）。

NTP/chrony 平滑校时（slew 小步调整而非跳变），容器内共享宿主内核时钟只能读不能改。面试考点：gettimeofday 为什么快（vDSO 用户态读 TSC 不进内核）；时间跳变对定时任务/证书/TTL 的影响；闰秒处理（smear）。虚拟化环境 TSC 不准会飘，要开 kvm-clock。', '', '内核', '进阶', 37 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = '时间子系统与NTP');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'sysctl内核参数', '运行时读写proc/sys调优内核', 'sysctl 读写 /proc/sys 下内核参数：net.ipv4.*（tcp_max_syn_backlog、somaxconn）、vm.*（swappiness、overcommit_memory、dirty_ratio）、fs.*（file-max）、kernel.*（core_pattern、pid_max）。

临时生效：sysctl -w key=val 或写 /proc/sys 文件；持久化：/etc/sysctl.conf 与 /etc/sysctl.d/*.conf。

面试高频参数要会讲：overcommit_memory=1（Redis 要求）、tcp_tw_reuse（服务端安全、NAT 场景危险）、dirty_ratio（写缓存刷盘阈值，突发 IO 卡死常与它有关）。坑：容器共享内核，net.* 按 net ns 隔离、vm.* 全局（容器改 vm 影响整机）。', 'sysctl -a | grep tcp_congestion
sysctl -w net.core.somaxconn=4096
echo ''vm.swappiness=10'' >> /etc/sysctl.d/99-tune.conf
sysctl --system', '性能', '进阶', 38 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'sysctl内核参数');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', 'core dump分析', '崩溃转储内存，gdb还原现场', '进程收到致命信号（SEGV/ABRT/FPE/ILL）默认动作含 core dump：把地址空间（数据、栈、寄存器）写到 core 文件。开关：ulimit -c unlimited（systemd 服务用 LimitCORE）；core_pattern 控制落点（管道给 systemd-coredump 则统一进 coredumpctl）。

分析：gdb ./app core → bt 看崩溃栈、info registers、frame N 切栈帧、x 查内存；配合 -g 编译符号与 addr2line 定位行号。

生产策略：core 收集与符号分离节省空间；core 文件可能巨大且含敏感数据（注意权限与清理）。面试考点：core 时机（信号处理前）、什么信号不产生 core（KILL/TERM）、多线程 core 含所有线程栈。', 'ulimit -c unlimited
sysctl -w kernel.core_pattern=/tmp/core.%e.%p
gdb -q ./myapp /tmp/core.myapp.1234
(gdb) bt full          # 完整调用栈
coredumpctl list && coredumpctl gdb', '调试', '进阶', 39 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = 'core dump分析');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'framework', '内存回收与kswapd', '水位线触发回收，直接回收卡顿', '内核用三条水位线（min/low/high，/proc/zoneinfo）管理空闲内存：低于 low 唤醒 kswapd 后台异步回收（回收干净页缓存、换出匿名页）；回收不及低于 min 则分配进程进入**直接回收**（direct reclaim）——分配路径上同步回收，应用线程被拖住，表现为随机 10ms~秒级毛刺。

回收对象：页缓存（干净直接丢、脏页先写回）、匿名页（换 swap）、slab 可回收部分（dentry/inode 经 shrinker）。vm.min_free_kbytes 调大预留更多应急内存（高吞吐网络机建议调大防丢包）。

面试考点：kswapd 与直接回收的区别；swappiness 在回收中的作用；"available 还够但应用卡顿"常是直接回收或 THP 整理（khugepaged）背锅。观测：/proc/vmstat 的 allocstall 计数。', '', '内存', '高级', 40 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'framework' AND title = '内存回收与kswapd');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'code', 'C语言fork进程创建', '观察fork两分支与执行顺序', '**场景**：理解 fork 返回值两分支与父子执行顺序的不确定性。

**思路**：fork 一次产生两个执行流，子进程拿到 0、父进程拿到子 PID；用 waitpid 保证父等子；打印各自 getpid/getppid 视角。运行两次观察输出顺序可能不同（由调度决定）。

**扩展实验**：连续 fork 三次产生 2³=8 个进程；fork 前的全局变量在父子各自独立（COW 保证）。', '/* C语言: gcc fork_demo.c -o fork_demo && ./fork_demo */
#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>
int main() {
    printf("fork前: pid=%d\n", getpid());
    pid_t pid = fork();
    if (pid < 0) { perror("fork"); return 1; }
    if (pid == 0) {
        printf("子进程: pid=%d ppid=%d\n", getpid(), getppid());
    } else {
        int status;
        waitpid(pid, &status, 0);
        printf("父进程: pid=%d 子进程%s退出\n",
               getpid(), WIFEXITED(status) ? "正常" : "异常");
    }
    return 0;
}', '进程', '简单', 1 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'code' AND title = 'C语言fork进程创建');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'code', '管道父子进程通信', 'pipe加fork实现单向数据流', '**场景**：父进程通过匿名管道向子进程传字符串。

**思路**：pipe() 得两个 fd（[0] 读 [1] 写），fork 后两端各存一份；父关读端、子关写端形成单向通道；父写完关闭写端，子 read 返回 0 表示 EOF。

**要点**：不关多余端会死等 EOF；管道是字节流没有消息边界。双向通信需要两根管道。', '/* C语言: gcc pipe_demo.c -o pipe_demo && ./pipe_demo */
#include <stdio.h>
#include <string.h>
#include <unistd.h>
#include <sys/wait.h>
int main() {
    int fd[2];
    pipe(fd);
    pid_t pid = fork();
    if (pid == 0) {                    /* 子进程: 读 */
        close(fd[1]);
        char buf[128];
        ssize_t n = read(fd[0], buf, sizeof(buf));
        buf[n] = 0;
        printf("子进程收到: %s\n", buf);
        close(fd[0]);
        _exit(0);
    }
    close(fd[0]);                      /* 父进程: 写 */
    write(fd[1], "hello pipe", 10);
    close(fd[1]);
    wait(NULL);
    return 0;
}', 'IPC', '简单', 2 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'code' AND title = '管道父子进程通信');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'code', '共享内存生产者消费者', 'shm加信号量实现有界缓冲', '**场景**：两个无亲缘进程用共享内存传数据，信号量做同步。

**思路**：shmget+shmat 建共享区，里面放两个 POSIX 信号量 empty（初值 N）与 full（初值 0）+ 环形缓冲；生产者 wait(empty)→放→post(full)，消费者反之——经典有界缓冲模型。

**要点**：信号量必须放共享内存且 pshared=1；用完 shmctl IPC_RMID 清理，否则 ipcs 里残留。', '/* C语言: gcc shm_pc.c -o shm_pc -pthread */
/* 运行: ./shm_pc & 然后 ./shm_pc (或加参数区分) */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/ipc.h>
#include <sys/shm.h>
#include <semaphore.h>
#define N 8
struct buf { sem_t empty, full; int in, out; int data[N]; };
int main(int argc, char **argv) {
    int shmid = shmget(0x1234, sizeof(struct buf), IPC_CREAT | 0600);
    struct buf *b = shmat(shmid, NULL, 0);
    int producer = (argc > 1);         /* 带参数的是生产者 */
    if (producer) {
        sem_init(&b->empty, 1, N);     /* pshared=1 */
        sem_init(&b->full, 1, 0);
        for (int i = 0; i < 20; i++) {
            sem_wait(&b->empty);
            b->data[b->in] = i; b->in = (b->in + 1) % N;
            printf("生产 %d\n", i);
            sem_post(&b->full);
            usleep(100000);
        }
    } else {
        for (int i = 0; i < 20; i++) {
            sem_wait(&b->full);
            printf("消费 %d\n", b->data[b->out]);
            b->out = (b->out + 1) % N;
            sem_post(&b->empty);
        }
        shmctl(shmid, IPC_RMID, NULL);
    }
    return 0;
}', 'IPC', '中等', 3 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'code' AND title = '共享内存生产者消费者');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'code', '互斥锁计数器竞态', '4线程加计数器演示数据竞争', '**场景**：4 个线程各对全局计数器加 10 万次，不加锁结果远小于 40 万（读-改-写三步交错丢失更新），加 pthread_mutex 后精确。

**思路**：编译两次对比（带 -DWITH_LOCK 宏开启锁），用 time 看加锁的开销。

**要点**：volatile 不解决竞态（只防编译器优化，不保证原子性）；C11 atomic_fetch_add 是更轻方案。', '/* C语言: gcc race.c -o race -pthread */
/* 加锁版: gcc race.c -o race_lock -pthread -DWITH_LOCK */
#include <stdio.h>
#include <pthread.h>
long counter = 0;
#ifdef WITH_LOCK
pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;
#endif
void *worker(void *arg) {
    for (int i = 0; i < 100000; i++) {
#ifdef WITH_LOCK
        pthread_mutex_lock(&lock);
#endif
        counter++;                     /* 读-改-写三步, 有竞态 */
#ifdef WITH_LOCK
        pthread_mutex_unlock(&lock);
#endif
    }
    return NULL;
}
int main() {
    pthread_t t[4];
    for (int i = 0; i < 4; i++) pthread_create(&t[i], NULL, worker, NULL);
    for (int i = 0; i < 4; i++) pthread_join(t[i], NULL);
    printf("counter = %ld (期望400000)\n", counter);
    return 0;
}', '同步', '简单', 4 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'code' AND title = '互斥锁计数器竞态');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'code', '条件变量阻塞队列', 'notEmpty加notFull实现阻塞队列', '**场景**：单生产者单消费者阻塞队列：队列空时消费者睡眠，有数据被唤醒；队列满时生产者睡眠。

**思路**：互斥锁保护队列，两个条件变量 not_empty/not_full；wait 必须放 while 循环（防虚假唤醒）；push 后 signal not_empty；为可退出，加 closed 标志 + broadcast。

**要点**：wait 传 mutex 是为原子放锁+睡眠；signal 建议在锁内，避免时序竞争。', '/* C语言: gcc queue.c -o queue -pthread && ./queue */
#include <stdio.h>
#include <pthread.h>
#include <unistd.h>
#define CAP 5
int q[CAP], head = 0, tail = 0, count = 0, closed = 0;
pthread_mutex_t mu = PTHREAD_MUTEX_INITIALIZER;
pthread_cond_t not_empty = PTHREAD_COND_INITIALIZER;
pthread_cond_t not_full = PTHREAD_COND_INITIALIZER;
void push(int v) {
    pthread_mutex_lock(&mu);
    while (count == CAP) pthread_cond_wait(&not_full, &mu);
    q[tail] = v; tail = (tail + 1) % CAP; count++;
    pthread_cond_signal(&not_empty);
    pthread_mutex_unlock(&mu);
}
int pop() {
    pthread_mutex_lock(&mu);
    while (count == 0 && !closed) pthread_cond_wait(&not_empty, &mu);
    if (count == 0 && closed) { pthread_mutex_unlock(&mu); return -1; }
    int v = q[head]; head = (head + 1) % CAP; count--;
    pthread_cond_signal(&not_full);
    pthread_mutex_unlock(&mu);
    return v;
}
void *producer(void *a) {
    for (int i = 0; i < 10; i++) { push(i); printf("push %d\n", i); usleep(50000); }
    pthread_mutex_lock(&mu); closed = 1;
    pthread_cond_broadcast(&not_empty); pthread_mutex_unlock(&mu);
    return NULL;
}
void *consumer(void *a) {
    int v; while ((v = pop()) >= 0) { printf("pop  %d\n", v); usleep(100000); }
    return NULL;
}
int main() {
    pthread_t p, c;
    pthread_create(&p, NULL, producer, NULL);
    pthread_create(&c, NULL, consumer, NULL);
    pthread_join(p, NULL); pthread_join(c, NULL);
    return 0;
}', '同步', '中等', 5 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'code' AND title = '条件变量阻塞队列');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'code', '哲学家就餐问题', '编号顺序拿筷子破坏循环等待', '**场景**：5 哲学家围桌，5 根筷子（互斥锁数组），交替思考与进餐，需同时拿左右两根筷子。

**直接实现会死锁**：所有人同时拿左手筷子，互相等待成环。

**解法**（本代码用方案①）：① 破坏循环等待——给筷子编号，都先拿编号小的；② 限制并发——信号量限制最多 4 人同时拿；③ 奇偶策略——奇数位先左后右，偶数位先右后左。

**验证**：运行观察无死锁且每人都吃到了饭。', '/* C语言: gcc philo.c -o philo -pthread && ./philo */
#include <stdio.h>
#include <pthread.h>
#include <unistd.h>
#define N 5
pthread_mutex_t chop[N];
void *philosopher(void *arg) {
    int id = *(int *)arg;
    int left = id, right = (id + 1) % N;
    int first = left < right ? left : right;    /* 先拿编号小的 */
    int second = left < right ? right : left;
    for (int i = 0; i < 3; i++) {
        printf("哲学家%d 思考中\n", id);
        usleep(100000);
        pthread_mutex_lock(&chop[first]);
        pthread_mutex_lock(&chop[second]);
        printf("哲学家%d 进餐\n", id);
        usleep(100000);
        pthread_mutex_unlock(&chop[second]);
        pthread_mutex_unlock(&chop[first]);
    }
    return NULL;
}
int main() {
    pthread_t t[N]; int ids[N];
    for (int i = 0; i < N; i++) pthread_mutex_init(&chop[i], NULL);
    for (int i = 0; i < N; i++) { ids[i] = i; pthread_create(&t[i], NULL, philosopher, &ids[i]); }
    for (int i = 0; i < N; i++) pthread_join(t[i], NULL);
    printf("全部吃完, 无死锁\n");
    return 0;
}', '死锁', '中等', 6 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'code' AND title = '哲学家就餐问题');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'code', '信号捕获优雅退出', 'SIGTERM先清理再退出', '**场景**：服务收到 SIGTERM 不立刻死，先停收新请求、处理完手头活、刷盘再退出。K8s 滚动更新依赖 SIGTERM → grace period → SIGKILL 流程。

**思路**：sigaction 注册处理器，处理器里只设 sig_atomic_t 标志（异步信号安全），主循环检查标志走清理流程。

**要点**：handler 里不能 printf/malloc；SIGKILL 无法优雅，所以编排系统先发 TERM。', '/* C语言: gcc graceful.c -o graceful */
/* 运行后另开终端: kill -TERM <pid> 观察优雅退出 */
#include <stdio.h>
#include <signal.h>
#include <unistd.h>
volatile sig_atomic_t stop = 0;
void on_term(int sig) { stop = 1; }     /* 只设标志, 异步信号安全 */
int main() {
    struct sigaction sa = {0};
    sa.sa_handler = on_term;
    sigaction(SIGTERM, &sa, NULL);
    sigaction(SIGINT, &sa, NULL);
    printf("服务运行中 pid=%d, 等待SIGTERM...\n", getpid());
    while (!stop) {
        /* 处理业务... */
        usleep(200000);
    }
    printf("收到退出信号, 正在清理: 停止接收->处理完->刷盘\n");
    sleep(1);
    printf("已退出\n");
    return 0;
}', '信号', '简单', 7 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'code' AND title = '信号捕获优雅退出');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'code', 'Go实现高并发echo服务', 'goroutine加netpoller万级并发', '**场景**：用 Go 标准库写高并发 TCP echo 服务器。

**思路**：Go net 包内部就是 epoll（runtime netpoller），每连接一个 goroutine 即可轻松万级并发；加读超时防慢连接拖死、监听 SIGTERM 优雅关闭。

**压测**：提升 ulimit -n 后用多连接压测工具打流量，观察 /proc/pid/fd 数量与内存占用。

**要点**：体会"用户态协程 + 内核 epoll"组合，对比 C 手写 epoll 的心智成本。', '// Go语言: go run echo.go  (另开终端压测)
package main

import (
    "fmt"
    "io"
    "net"
    "os"
    "os/signal"
    "syscall"
    "time"
)

func main() {
    ln, err := net.Listen("tcp", ":9000")
    if err != nil { panic(err) }
    go func() {                        // 优雅关闭
        ch := make(chan os.Signal, 1)
        signal.Notify(ch, syscall.SIGTERM, syscall.SIGINT)
        <-ch
        ln.Close()
    }()
    for {
        conn, err := ln.Accept()
        if err != nil { fmt.Println("closed"); return }
        go handle(conn)                // 每连接一个goroutine
    }
}

func handle(c net.Conn) {
    defer c.Close()
    c.SetReadDeadline(time.Now().Add(60 * time.Second))
    io.Copy(c, c)                      // echo
}

/* 压测: ulimit -n 65535
   for i in $(seq 1 1000); do (echo hi | nc localhost 9000 &) ; done */', '网络', '中等', 8 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'code' AND title = 'Go实现高并发echo服务');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'code', 'strace定位程序慢启动', '时间戳加耗时找出慢的系统调用', '**场景**：某程序启动要 5 秒，定位慢在哪。

**思路**：先 `strace -c` 汇总看哪类调用占比高；再 `-tt -T` 看每次调用的时间戳与耗时（行尾 <> 内是耗时）；过滤 openat/connect/read 等关键调用。

**常见元凶**：读大配置文件、DNS 解析超时（connect 卡住）、加载大量 .so（openat 风暴）、sleep 轮询等锁。

**要点**：慢在 syscall 之外（纯计算）时 strace 看不出来，要换 perf。', '# shell 命令序列
# 1. 汇总统计: 哪类调用次数多耗时高
strace -c ./slow_app 2>&1 | tail -20
# 2. 带时间戳与单次耗时跟踪
strace -tt -T -e trace=openat,connect,read,nanosleep \
    ./slow_app 2>&1 | tail -50
# 3. 典型发现示例:
#    connect(...  = -1 ETIMEDOUT <5.001234>)  <- DNS/网络超时
#    openat(... 1000个.so文件...)              <- 动态库加载风暴
#    nanosleep({0, 100000000}) <0.100123>     <- 轮询等待', '调试', '中等', 9 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'code' AND title = 'strace定位程序慢启动');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'code', 'lsof排查端口与句柄', '端口占用与删除文件不释放', '**场景 A**：起服务报 Address already in use，找谁占了 8080。

**场景 B**：磁盘满了，rm 删掉日志空间却不释放——rm 只删目录项，进程还持有 fd，空间要等 fd 关闭才释放。

**思路 A**：lsof -i :8080 或 ss -tlnp 找 PID。

**思路 B**：lsof +L1 找 (deleted) 文件，truncate 清空对应 fd 或重启进程释放。', '# shell 命令序列
# A. 谁占用了8080端口
lsof -i :8080
ss -tlnp | grep 8080
# B. 找出已删除但仍被进程占用的文件(空间不释放)
lsof +L1
lsof -nP | grep ''(deleted)''
# 不重启进程释放空间: 清空该fd
: > /proc/<pid>/fd/<fd号>
# 查看某进程所有句柄按类型统计
lsof -p <pid> | awk ''{print $5}'' | sort | uniq -c', '调试', '简单', 10 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'code' AND title = 'lsof排查端口与句柄');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'code', '解读proc meminfo', '用Available判断真实内存余量', '**场景**：free 显示 free 只剩 200MB，判断是否内存不足。

**思路**：看 **MemAvailable**（内核估算的可分配量，含可回收页缓存）而非 MemFree；逐项拆解：Cached（页缓存可回收）、SReclaimable（dentry/inode 可回收）、AnonPages（匿名页，真占用）、Dirty/Writeback（待落盘）、Slab、HugePages。

**要点**：Cached 高≠内存紧张；写 awk 脚本把 meminfo 整理成人类可读报告。', '#!/bin/bash
# meminfo_report.sh: 解读/proc/meminfo关键项
awk ''
/^MemTotal/     {total=$2}
/^MemFree/      {free=$2}
/^MemAvailable/ {avail=$2}
/^Cached/       {cached=$2}
/^AnonPages/    {anon=$2}
/^Slab/         {slab=$2}
/^Dirty/        {dirty=$2}
/^SwapTotal/    {stotal=$2}
/^SwapFree/     {sfree=$2}
END {
    printf "总内存:      %8.1f MB\n", total/1024
    printf "可用(关键):  %8.1f MB (%.0f%%)\n", avail/1024, avail*100/total
    printf "页缓存:      %8.1f MB (可回收)\n", cached/1024
    printf "匿名页:      %8.1f MB (真实占用)\n", anon/1024
    printf "Slab:        %8.1f MB\n", slab/1024
    printf "脏页:        %8.1f MB (待落盘)\n", dirty/1024
    printf "Swap使用:    %8.1f MB\n", (stotal-sfree)/1024
}'' /proc/meminfo', '内存', '简单', 11 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'code' AND title = '解读proc meminfo');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'code', 'vmstat定位系统瓶颈', 'r队列si/so与wa列快速分类', '**场景**：机器慢，用 vmstat 1 快速分类瓶颈类型。

**思路**：看 r（运行队列 > 核数 = CPU 饱和）、b（阻塞队列，>0 常有 IO 问题）、si/so（非零 = 在换页，内存不足铁证）、us+sy（sy 高 = 内核态重，查系统调用/中断）、cs（切换风暴）、wa（IO 等待占比）。

**决策树**：wa 高 → iostat 看磁盘；us 高 → perf；so 持续 → 加内存或调 swappiness。', '# shell 命令序列
vmstat 1 5          # 每秒一次共5次
# 输出列解读示例:
# procs: r=3 b=0   <- r>核数则CPU饱和
# memory: ...      si=0 so=0  <- 非零说明在换页
# cpu: us=85 sy=10 id=5 wa=0  <- us高CPU密集; wa高IO瓶颈
# 配合命令:
iostat -x 1 3       # wa高时看磁盘await和%util
pidstat 1 3         # 定位到具体进程
nproc               # 对比r队列与核数', '性能', '中等', 12 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'code' AND title = 'vmstat定位系统瓶颈');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'code', 'perf定位CPU热点', '采样加火焰图找到热点函数', '**场景**：线上服务 CPU 200%，找出热点函数。

**思路**：perf top -p PID 实时看；perf record -F 99 -g -p PID -- sleep 30 采样 30 秒，perf report 看调用链；或生成火焰图直观展示。

**要点**：-g 抓调用栈要帧指针或 dwarf（Go 程序注意编译参数）；锁问题换 off-CPU 分析（bpftrace）；容器里需要特权模式与宿主机 perf。

**解读**：热点在 __memmove_avx 之类要怀疑大内存拷贝；在 spinlock 相关要查锁竞争。', '# shell 命令序列
# 1. 实时热点
sudo perf top -p <pid>
# 2. 采样30秒含调用栈
sudo perf record -F 99 -g -p <pid> -- sleep 30
sudo perf report --stdio | head -40
# 3. 生成火焰图(需 FlameGraph 工具)
sudo perf script | stackcollapse-perf.pl | \
    flamegraph.pl > cpu.svg
# 4. 无线程权限时先降采样频率避免perf开销过大
sudo perf record -F 19 -g -p <pid> -- sleep 60', '性能', '中等', 13 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'code' AND title = 'perf定位CPU热点');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'code', '编写systemd服务单元', '自启加崩溃拉起加日志管理', '**场景**：把自研 Go 服务做成开机自启、崩溃自动拉起、日志进 journald 的系统服务。

**思路**：写 unit 文件（Type=simple、Restart=on-failure、LimitNOFILE 调大 fd、沙箱加固），daemon-reload → enable --now → status/journalctl 验证；kill 进程观察自动重启。

**要点**：ExecStart 必须绝对路径；改 unit 后必须 daemon-reload。', '# /etc/systemd/system/myapp.service
[Unit]
Description=My Go App
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
ExecStart=/usr/local/bin/myapp -config /etc/myapp.yaml
WorkingDirectory=/var/lib/myapp
User=app
Group=app
Restart=on-failure
RestartSec=3
LimitNOFILE=65535
# 沙箱加固
NoNewPrivileges=true
ProtectSystem=full
PrivateTmp=true

[Install]
WantedBy=multi-user.target

# 启用命令:
# sudo systemctl daemon-reload
# sudo systemctl enable --now myapp
# systemctl status myapp
# journalctl -u myapp -f', '启动', '简单', 14 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'code' AND title = '编写systemd服务单元');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'code', '磁盘监控告警脚本', '定时检查空间与inode超阈值告警', '**场景**：crontab 每分钟检查磁盘与 inode 使用率，超 85% 告警（写日志/发 webhook）。

**思路**：df -P（POSIX 输出稳定，防设备名换行）逐行解析，awk 提取 use%；df -i 同理；超阈值 curl 告警 webhook 并记录。

**要点**：排除 tmpfs/overlay 等伪文件系统；inode 与空间要分别监控（小文件多会把 inode 耗尽而空间充足）。', '#!/bin/bash
# disk_alert.sh: 磁盘与inode监控, crontab每分钟运行
# */1 * * * * /usr/local/bin/disk_alert.sh
THRESHOLD=85
WEBHOOK="https://oapi.example.com/alert"   # 换成你的告警通道
LOG=/var/log/disk_alert.log

check() {   # $1=df参数 $2=类型名
    df -P $1 | awk ''NR>1 && $1 !~ /tmpfs|overlay|udev/ {
        gsub(/%/,"",$5); print $6, $5
    }'' | while read mount use; do
        if [ "$use" -ge "$THRESHOLD" ]; then
            msg="[告警] $2 $mount 使用率 ${use}%"
            echo "$(date ''+%F %T'') $msg" >> "$LOG"
            curl -s -m 5 -X POST "$WEBHOOK" \
                -d "{\"msg\":\"$msg\"}" >/dev/null
        fi
    done
}
check ""  "磁盘空间"
check -i  "inode"
', '运维', '简单', 15 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'code' AND title = '磁盘监控告警脚本');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'code', 'fd耗尽排查实战', '定位Too many open files根因', '**场景**：服务运行几小时后报 Too many open files。

**思路**：ls /proc/PID/fd | wc -l 看趋势；lsof -p PID 按类型聚合看是 socket 还是文件泄露；ss -s 看连接状态分布——**大量 CLOSE_WAIT = 对端关了本端没 close，是代码 bug 信号**。

**处理**：临时 ulimit -n 提升止血；根治要修代码（漏 close、连接池无上限）。

**要点**：fd 增长曲线 + 类型分布是定位关键。', '# shell 命令序列
# 1. 观察fd数量趋势(每分钟记一次)
watch -n60 ''ls /proc/<pid>/fd | wc -l''
# 2. 按类型聚合, 看socket还是文件在泄露
lsof -p <pid> | awk ''{print $5}'' | sort | uniq -c | sort -rn
# 3. 看TCP状态分布: CLOSE_WAIT堆积=应用没close
ss -s
ss -tan state close-wait | wc -l
# 4. 临时提升限制(只对当前shell及其子进程生效)
ulimit -n 65535
# 5. systemd服务持久化: unit里加 LimitNOFILE=65535
# 6. 定位泄露代码: 对比两次lsof输出的fd差集
lsof -p <pid> | awk ''{print $4}'' | sort > /tmp/fd1
sleep 600
lsof -p <pid> | awk ''{print $4}'' | sort > /tmp/fd2
comm -13 /tmp/fd1 /tmp/fd2 | head', '调试', '中等', 16 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'code' AND title = 'fd耗尽排查实战');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'code', 'core dump定位段错误', 'gdb还原崩溃现场找空指针', '**场景**：C 程序偶发 Segmentation fault，需要定位到具体代码行。

**思路**：ulimit -c unlimited + 改 core_pattern 落点；复现后 gdb ./app core → bt 看栈 → frame N + info locals 找空指针；无 core 时 dmesg 有 segfault 记录。

**要点**：编译带 -g；core 里 bt 只剩 ?? 说明栈被踩坏（缓冲区溢出），要用 AddressSanitizer 复现。', '/* C语言: 复现段错误 crash.c */
/* gcc -g -O0 crash.c -o crash */
#include <stdio.h>
#include <string.h>
struct user { char name[32]; int age; };
void print_user(struct user *u) {
    printf("name=%s age=%d\n", u->name, u->age); /* u为NULL时崩 */
}
int main() {
    struct user *u = NULL;
    print_user(u);
    return 0;
}

/* shell 分析命令序列:
ulimit -c unlimited
sysctl -w kernel.core_pattern=/tmp/core.%e.%p
./crash                      # 产生 core.crash.<pid>
gdb -q ./crash /tmp/core.crash.*
(gdb) bt                     # 调用栈
(gdb) frame 1                # 切到崩溃帧
(gdb) info locals            # 看局部变量 u=0x0
(gdb) list                   # 对应源码行 */', '调试', '中等', 17 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'code' AND title = 'core dump定位段错误');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'code', 'cgroup内存限制实测', 'memory.max触发cgroup OOM验证', '**场景**：亲手验证 cgroup v2 的 memory.max 超限触发 OOM Kill。

**思路**：建组、设 memory.max=100M、把吃内存程序写进 cgroup.procs，观察进程被 SIGKILL，dmesg 出现 "Memory cgroup out of memory"，memory.events 的 oom_kill 计数 +1。

**要点**：memory.high（节流不杀）与 memory.max（硬限会杀）的区别；cgroup v1 路径为 /sys/fs/cgroup/memory/。', '#!/bin/bash
# cgroup_oom_test.sh: 需要root, cgroup v2系统
set -e
CG=/sys/fs/cgroup/oomtest

# 1. 编译吃内存程序(见下方C代码)
cat > /tmp/eatmem.c <<''EOF''
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
int main() {
    for (long i = 0; ; i++) {
        char *p = malloc(10 * 1024 * 1024);
        if (!p) break;
        memset(p, 1, 10 * 1024 * 1024);   /* 触碰页才真正分配 */
        printf("已分配 %ld0 MB\n", i + 1);
        sleep(1);
    }
    return 0;
}
EOF
gcc /tmp/eatmem.c -o /tmp/eatmem

# 2. 建组并限制100MB
mkdir -p $CG
echo 100M > $CG/memory.max
echo 0 > $CG/memory.swap.max          # 禁swap, 保证必触发

# 3. 把进程放进组里跑
/tmp/eatmem &
PID=$!
echo $PID > $CG/cgroup.procs
wait $PID; echo "exit code: $?"       # 应为137(SIGKILL)

# 4. 验证证据
dmesg | tail -5                        # Memory cgroup OOM
cat $CG/memory.events                  # oom_kill计数
rmdir $CG', '容器', '中等', 18 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'code' AND title = 'cgroup内存限制实测');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'code', '僵尸进程复现与清理', '复现Z态并验证三种清理方式', '**场景**：复现僵尸进程并验证三种清理方式。

**思路**：C 程序 fork 后父进程 sleep 60 不 wait——ps 看到子进程 Z 态；验证 kill -9 僵尸无效；父进程退出后僵尸被 systemd（PID 1）收养并回收消失。

**要点**：僵尸不占内存只占 PID/PCB 槽位；生产上容器 PID 1 不回收会累积，要用 tini/dumb-init 做 init。', '/* C语言: zombie.c */
/* gcc zombie.c -o zombie && ./zombie & */
#include <stdio.h>
#include <unistd.h>
int main() {
    pid_t pid = fork();
    if (pid == 0) {
        printf("子进程退出 pid=%d\n", getpid());
        _exit(0);          /* 子进程立即退出 */
    }
    printf("父进程pid=%d, 故意不wait, sleep60秒\n", getpid());
    sleep(60);             /* 期间子进程一直是僵尸 */
    return 0;              /* 父退出后僵尸被init回收 */
}

/* shell 验证序列:
ps -eo pid,ppid,stat,cmd | awk ''$3 ~ /Z/''   # 看到Z态
kill -9 <僵尸pid>                            # 无效! 已死透
kill <父进程pid>                             # 父死后init回收僵尸
ps -eo stat,cmd | awk ''$1 ~ /Z/''             # 僵尸消失 */', '进程', '简单', 19 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'code' AND title = '僵尸进程复现与清理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'os', 'code', 'fork写时复制内存实测', '用smaps的Pss观察COW共享页', '**场景**：验证 fork 后父子共享物理页、写入才复制。

**思路**：程序分配 1GB 并初始化（确保物理分配），fork 后子进程先 sleep；父进程读 /proc/self/smaps_rollup 的 Pss（按比例分摊共享页）——fork 刚结束时 Pss 应约为原来一半；再让子进程逐页写入，观察父子 RSS 都上涨。

**要点**：meminfo 不够精确，smaps 的 Pss 才能看清明细；透明大页 THP 会按 2MB 粒度复制，放大 COW 成本（Redis 因此关 THP）。', '/* C语言: cow_test.c */
/* gcc cow_test.c -o cow_test && ./cow_test */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/wait.h>
#define SZ (1024UL * 1024 * 1024)   /* 1GB */
void show(const char *who) {
    char cmd[256];
    snprintf(cmd, sizeof(cmd),
        "grep -E ''Rss|Pss'' /proc/%d/smaps_rollup", getpid());
    printf("[%s] ", who); fflush(stdout);
    system(cmd);
}
int main() {
    char *p = malloc(SZ);
    memset(p, 1, SZ);              /* 触碰, 真正分配物理页 */
    show("fork前父进程");
    pid_t pid = fork();
    if (pid == 0) {
        sleep(2);
        show("fork后子进程(未写)");
        for (size_t i = 0; i < SZ; i += 4096) p[i] = 2;  /* 逐页写触发COW */
        show("子进程写完后");
        _exit(0);
    }
    sleep(1);
    show("父进程(子未写时)");
    wait(NULL);
    return 0;
}
/* 预期: fork后父子Pss各约为Rss一半(共享), 写完后各自Rss=Pss=1GB */', '内存', '困难', 20 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'os' AND category = 'code' AND title = 'fork写时复制内存实测');
