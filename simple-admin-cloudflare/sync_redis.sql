INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'Redis是什么', '高性能内存键值数据库的核心定位', 'Redis（Remote Dictionary Server）是一个开源的、基于内存的高性能键值数据库。核心特点：

- **内存存储**：数据主要在内存中，读写性能极高，单机可达 10 万+ QPS
- **丰富的数据结构**：String、Hash、List、Set、ZSet 五大基本类型，以及 Bitmap、HyperLogLog、GEO、Stream 等特殊结构
- **持久化**：支持 RDB 快照与 AOF 日志，宕机后可恢复数据
- **高可用**：主从复制、哨兵、Cluster 集群

典型场景：缓存、会话存储、排行榜、计数器、消息队列、分布式锁等。与 MySQL 等磁盘数据库相比，Redis 适合作为**加速层**而非唯一主存储，重要数据仍需落库。', '', '基础概念', '入门', 1 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'Redis是什么');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', '单线程模型', '一条线程扛起十万QPS的秘密', 'Redis 6 之前，命令执行几乎完全由**单线程**完成，却能支撑 10 万+ QPS，原因有三：

1. **纯内存操作**：数据访问耗时在纳秒级
2. **高效数据结构**：SDS、跳表、压缩列表都为性能优化过
3. **IO 多路复用**：基于 epoll/kqueue 的事件驱动模型，单线程可管理数万并发连接

单线程的好处：无锁竞争、无上下文切换、原子性容易保证（Lua 脚本天然原子）。

注意：
- 单线程意味着**任何耗时命令都会阻塞全局**，如 KEYS、HGETALL 大 Hash、SMEMBERS 大集合
- Redis 4 起引入后台线程做 UNLINK 异步删除、AOF rewrite
- Redis 6 引入**多线程 IO**：仅网络读写多线程，命令执行仍是单线程', '', '核心原理', '入门', 2 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = '单线程模型');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'Memcached对比', '两大内存缓存的选型对比', '| 维度 | Redis | Memcached |
|---|---|---|
| 数据结构 | 5 大类型 + 4 特殊 | 仅 String |
| 持久化 | RDB / AOF | 不支持 |
| 集群 | 原生 Cluster | 客户端一致性哈希 |
| 线程模型 | 单线程（6 后 IO 多线程） | 多线程 |
| 原子操作 | 丰富（INCR/Lua） | 有限（incr/decr） |
| 键值大小 | 512MB | 1MB |

选型建议：
- 纯缓存、超大 value、多线程吞吐优先 → Memcached
- 需要丰富结构、持久化、Lua、发布订阅、集群 → Redis

如今新项目几乎一边倒选择 Redis，Memcached 主要存在于遗留系统。理解两者差异有助于回答"为什么 Redis 能成为事实标准"。 ', '', '基础概念', '入门', 3 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'Memcached对比');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'String类型详解', '最常用类型，缓存计数一把梭', 'String 是 Redis 最基础的类型，可存字符串、数字、二进制数据，最大 512MB。底层按值自动选择编码：

- **int**：8 字节长整型
- **embstr**：≤44 字节的短字符串（对象一次分配，更省内存）
- **raw**：>44 字节的长字符串

典型场景：缓存对象（JSON 序列化后 SET）、计数器（INCR/DECR 原子自增）、分布式锁（SET NX EX）、限流（INCR + EXPIRE）。

常见坑：
- 不要把几百 KB 的大 JSON 塞进 String，序列化开销大且易成 BigKey
- 批量操作用 MSET/MGET，减少网络往返
- SET 覆盖写会清掉原有 TTL（等价于 PERSIST），更新缓存务必带 EX', '# 基本读写
SET name "redis"
GET name
# 原子地带过期时间（避免 SET+EXPIRE 两条命令的竞态）
SET token "abc123" EX 3600
# 不存在才设置（分布式锁的基础）
SET lock_key "owner1" NX EX 30
# 原子计数器
INCR page:count
INCRBY page:count 10
# 批量操作减少网络往返
MSET k1 v1 k2 v2
MGET k1 k2
# 追加与长度
APPEND name "-db"
STRLEN name', '数据结构', '入门', 4 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'String类型详解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'String底层SDS', 'O(1)取长度、二进制安全的字符串', 'Redis 没有直接用 C 字符串，而是实现了 SDS（Simple Dynamic String）：

```c
struct sdshdr {
    int len;    // 已用长度，O(1) 获取
    int alloc;  // 总容量
    char flags; // 头类型
    char buf[]; // 数据
};
```

相比 C 字符串的优势：
1. **O(1) 取长度**：C 的 strlen 是 O(n)，SDS 直接读 len
2. **二进制安全**：以 len 判断结尾，可存空字符，C 字符串遇空字符截断
3. **杜绝缓冲区溢出**：拼接前自动扩容
4. **减少重分配**：空间预分配（<1MB 翻倍，≥1MB 每次多 1MB）与惰性释放

SDS 有 sdshdr5/8/16/32/64 五种头，按字符串长度选择，小字符串省内存。这些设计让 String 的 GET/SET 保持极高性能。', '', '底层原理', '进阶', 5 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'String底层SDS');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'Hash类型详解', '存对象字段的最佳选择', 'Hash 是 field-value 映射表，适合存对象：用户 ID 作 key，各属性作 field。与 String 存 JSON 相比：

- 优点：可单独读写某字段，省流量、省反序列化开销
- 缺点：field 只能是字符串不能嵌套；字段很少时 JSON 可能更省内存

常用命令：HSET/HGET/HMGET/HGETALL/HINCRBY/HDEL/HEXISTS/HLEN。

使用要点：
- 字段少且值短时走 listpack 编码，内存极省；超标后转 hashtable 且不可逆
- HGETALL 是 O(n)，大 Hash 线上用 HSCAN 分批
- 没有字段级过期时间（Redis 7.4 才支持 HEXPIRE）
- 典型场景：购物车、用户属性、文章信息缓存', '# 写入对象字段
HSET user:1001 name "张三" age 25 city "北京"
HGET user:1001 name
# 批量读
HMGET user:1001 name age
# 全量读（小Hash才用）
HGETALL user:1001
# 原子自增某字段（点赞数）
HINCRBY user:1001 like_count 1
# 判断字段存在 / 删除
HEXISTS user:1001 age
HDEL user:1001 city
# 大Hash渐进遍历
HSCAN user:1001 0 COUNT 100', '数据结构', '入门', 6 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'Hash类型详解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'Hash底层编码', 'listpack与hashtable的自动切换', 'Hash 有两种内部编码，由配置与数据自动决定：

- **listpack**（7.0 前为 ziplist）：所有 field/value 连续紧凑存储，省内存，查找 O(n)
- **hashtable**：标准哈希表，查找 O(1)，但有指针开销

转换条件（默认）：

```
hash-max-listpack-entries 128   # 字段数超过 128
hash-max-listpack-value 64      # 任一 field/value 超过 64 字节
```

满足任一条件即从 listpack 升级为 hashtable，**且不可逆**（除非重建 key）。

设计启示：
- 控制字段数量与值大小，保持 listpack 编码可省 30%+ 内存
- 反例：把百万数据塞进一个 Hash，会退化为 hashtable 且成为 BigKey
- 用 OBJECT ENCODING key 随时查看当前编码', '', '底层原理', '进阶', 7 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'Hash底层编码');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'List类型详解', '双端操作的有序链表', 'List 是元素有序、可重复的字符串集合，两端 O(1) 推拉，底层为 quicklist（7.0 后节点内是 listpack）。

典型用法：
- **栈**：LPUSH + LPOP（同侧进出）
- **队列**：LPUSH + RPOP（异侧进出）
- **阻塞队列**：BLPOP/BRPOP 带超时阻塞等待
- **最新消息列表**：LPUSH + LTRIM 只保留固定长度，如最新 100 条评论
- **分页**：LRANGE 按区间取

常见坑：
- LRANGE/LINDEX 大偏移是 O(n)，列表很长时性能差
- 按 ID 删除中间元素要 LREM，O(n)
- 要求可靠消费（ACK、重试）的队列应改用 Stream
- 批量入队用单次多值 LPUSH a b c 减少 RTT', '# 双端推拉
LPUSH queue "task1" "task2" "task3"
RPOP queue
# 阻塞式消费，最多等5秒
BRPOP queue 5
# 只保留最新100条（内存收敛）
LPUSH feed:1001 "msg"
LTRIM feed:1001 0 99
# 区间读取，-1表示最后一个
LRANGE feed:1001 0 9
# 长度
LLEN queue
# 安全转移：取出同时放入处理中列表，防宕机丢任务
LMOVE queue processing RIGHT LEFT', '数据结构', '入门', 8 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'List类型详解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'List底层quicklist', '链表与压缩列表的折中', 'quicklist 是"双向链表 + listpack"的混合结构：每个链表节点是一个 listpack，内部包含多个元素。

为什么这样设计：
- 纯链表：每个元素都有 prev/next 指针与内存碎片，小元素浪费大
- 纯压缩列表：插入删除 O(n)，不能做得太大
- quicklist：节点内 listpack 保证紧凑省内存，节点间链表保证两端 O(1)

节点大小由 list-max-listpack-size 控制：
- 正数（1~128）：单个 listpack 最多元素数
- 负数（-1~-5）：按内存大小限制，-2 表示 8KB（默认值，推荐）

7.0 之后 quicklist 内部的 ziplist 全部替换为 listpack，消除了级联更新问题。这些细节决定了 List 在中等规模下依然有极佳性能。', '', '底层原理', '进阶', 9 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'List底层quicklist');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'Set类型详解', '去重与集合运算利器', 'Set 是无序、不重复的字符串集合，底层 intset（纯整数小集合）或 hashtable。核心能力：成员 O(1) 判重 + 交并差集合运算。

典型场景：
- **去重**：访问 IP、标签
- **共同好友**：SINTER 两个用户的好友集合
- **已读去重**：SDISMEMBER 判断是否读过某文章
- **随机抽奖**：SRANDMEMBER/SPOP
- **标签系统**：SADD user:tags

注意：
- SMEMBERS/SINTER 大集合是 O(n)/O(n×m)，可能阻塞，线上用 SSCAN 或控制规模
- Set 无序，需要顺序用 ZSet
- 元素只能是字符串，存对象先序列化成 ID
- intset 要求全是整数且元素数 < 512（默认），否则转 hashtable', '# 基本操作
SADD tags:article:1 "redis" "db" "cache"
SISMEMBER tags:article:1 "redis"
SMEMBERS tags:article:1
# 集合运算：共同好友
SADD friends:1001 u2 u3 u4
SADD friends:1002 u3 u4 u5
SINTER friends:1001 friends:1002
# 我关注而他没关注的（差集）
SDIFF friends:1001 friends:1002
# 抽奖：随机取3个不重复
SRANDMEMBER users 3
# 弹出中奖者（不可重复中奖）
SPOP users 1
# 大集合遍历
SSCAN tags:article:1 0 COUNT 100', '数据结构', '入门', 10 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'Set类型详解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'Set底层intset', '整数集合的紧凑存储', '当 Set 满足两个条件时使用 intset 编码：

1. 所有元素都是整数
2. 元素个数不超过 set-max-intset-entries（默认 512）

intset 本质是有序整数数组，按元素最大值自动选择 16/32/64 位编码：

```c
typedef struct intset {
    uint32_t encoding; // INTSET_ENC_INT16/32/64
    uint32_t length;
    int8_t contents[];
} intset;
```

特性：
- **升级**：插入更大整数时整体升级编码（16→32→64），**只升不降**
- **查找**：二分查找 O(log n)
- **省内存**：无指针、无哈希表开销，连续内存

实践建议：纯数字 ID 的集合（如用户 ID 标签）尽量保持 intset 编码，比 hashtable 省一半以上内存，可用 OBJECT ENCODING 验证。Set 的交并差在 intset 上有专门优化路径。', '', '底层原理', '进阶', 11 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'Set底层intset');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'ZSet类型详解', '带分数的有序集合', 'ZSet（Sorted Set）在 Set 基础上给每个成员绑定 double 分数并按分数排序。成员唯一，分数可重复（同分按字典序）。

核心命令：ZADD/ZSCORE/ZRANGE（按排名）/ZRANGEBYSCORE（按分数区间）/ZREVRANGE/ZINCRBY/ZRANK/ZCOUNT/ZPOPMIN。

经典场景：
- **排行榜**：分数为积分/点赞数
- **延迟队列**：score 存执行时间戳
- **滑动窗口限流**：score 存请求时间戳
- **热搜**：score 存搜索次数

注意：
- ZADD 支持 GT/LT/CH/INCR 选项，如 ZADD key GT CH 100 m1
- 排名从 0 开始，ZREVRANK 从大到小
- 大范围 ZRANGE 注意网络传输量
- 分数是 double，精度敏感场景（金额）慎用', '# 加成员与分数
ZADD rank 100 "Alice" 85 "Bob" 92 "Carol"
# 分数自增（点赞）
ZINCRBY rank 1 "Alice"
# 降序取前3名（带分数）
ZREVRANGE rank 0 2 WITHSCORES
# 按分数区间取
ZRANGEBYSCORE rank 80 100
# 某成员排名（降序名次）
ZREVRANK rank "Alice"
# 弹出最小分（延迟队列消费）
ZPOPMIN rank
# 统计分数段人数
ZCOUNT rank 80 100', '数据结构', '入门', 12 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'ZSet类型详解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'ZSet底层skiplist', '概率平衡的有序跳表', 'ZSet 数据量大时底层用 **skiplist（跳表）+ dict**：

- dict 负责成员→分数的 O(1) 查询
- skiplist 负责按分数的范围查询与排序，插入/删除/查找均 O(log n)

跳表原理：在有序链表上建多级索引，每层节点按 0.25 概率随机晋升到上一层，最高 32 层（7.0 提升为 64）。查找时从顶层向右向下跳跃，类似二分。

为什么不用红黑树：
- 实现简单；范围查询（ZRANGEBYSCORE）顺着底层链表走即可，比树的中序遍历友好
- 无旋转操作，插入删除平均性能与红黑树相当

结构要点：
- 节点保存成员、分数、后退指针、各层 span（跨度，用于 O(log n) 求排名 ZRANK）
- 同分节点按成员字典序排序
- 元素少于 128 且值短时用 listpack 编码（zset-max-listpack-entries）', '', '底层原理', '进阶', 13 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'ZSet底层skiplist');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', '压缩列表与listpack', '紧凑内存的连续编码', 'ziplist 是一块**连续内存**的紧凑列表，元素无指针开销，曾用于 Hash/List/ZSet 的小数据编码。结构：zlbytes（总字节）+ zltail（尾偏移）+ zllen（元素数）+ entries + zlend。

优点：省内存、CPU 缓存友好。
致命缺点：**级联更新**——每个 entry 记录前一个 entry 的长度（prevlen），当某 entry 长度从 <254 变为 ≥254 时，后续所有 entry 的 prevlen 都要从 1 字节扩到 5 字节，可能连锁重分配，插入最坏 O(n²)。

listpack（7.0 起全面替代）：每个 entry 自带总长度，不依赖前驱，彻底消除级联更新。

经验：小 Hash/List/ZSet 走 listpack 编码可省 30%~70% 内存，这也是"小对象分字段存 Hash 比 JSON 塞 String 更省内存"的原因之一。', '', '底层原理', '进阶', 14 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = '压缩列表与listpack');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', '过期键删除策略', '惰性删除加定期抽样', 'Redis 通过两种方式清理过期键：

1. **惰性删除**：访问 key 时检查是否过期，过期则删除并返回空。CPU 友好，但过期 key 若永不被访问会一直占内存。
2. **定期删除**：默认每秒 10 次（hz=10），随机抽查设置了过期时间的 key，过期则删除；若本轮过期比例高（>25%）则继续抽查，避免堆积。用随机抽样而非全量扫描，摊平 CPU 开销。

关键细节：
- 从库不主动删除过期键，依赖主库 DEL 同步（3.2 起从库逻辑上判断 TTL 过期返回空）
- 过期时间以毫秒级时间戳存于 expires 字典
- 大量 key 同一时刻过期可能引发定期删除"忙循环"与主从延迟，**TTL 务必加随机抖动**
- RDB 加载时主库会忽略已过期 key', '', '内存管理', '入门', 15 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = '过期键删除策略');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', '内存淘汰策略8种', '内存满了谁来牺牲', '内存达到 maxmemory 上限后，按 maxmemory-policy 决定淘汰谁，共 8 种：

| 策略 | 含义 |
|---|---|
| noeviction | 不淘汰，写命令报错（默认） |
| allkeys-lru / volatile-lru | LRU 淘汰（全键空间 / 仅设 TTL 的键） |
| allkeys-random / volatile-random | 随机淘汰（全键空间 / 仅设 TTL 的键） |
| volatile-ttl | 优先淘汰 TTL 小的 |
| allkeys-lfu / volatile-lfu | LFU 淘汰（4.0+，两种键空间） |

选型：纯缓存用 allkeys-lru（或 allkeys-lfu，更抗一次性扫描污染）；混有持久数据的实例用 volatile-ttl 并确保缓存键都设 TTL；队列/存储用途用 noeviction + 监控告警。

LFU 细节：8bit Morris 计数器 + 时间衰减，OBJECT FREQ 可查频率。', '', '内存管理', '入门', 16 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = '内存淘汰策略8种');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'RDB持久化', '内存快照，恢复快体积小', 'RDB 在指定时间点把全量数据生成二进制快照 dump.rdb。触发方式：

- SAVE：同步，阻塞主线程，生产禁用
- BGSAVE：fork 子进程后台写，主线程仅在 fork 瞬间阻塞
- save 规则自动触发：save 900 1 表示 900 秒内有 1 次修改就快照

原理：BGSAVE 利用 fork + 写时复制（COW）——子进程看到 fork 时刻的内存视图，父进程继续写入，被修改的页才复制，因此 bgsave 期间内存峰值可能接近翻倍。

优点：文件紧凑、恢复速度快（直接加载）、适合备份与全量复制。
缺点：
- 两次快照之间的数据会丢（秒级~分钟级窗口）
- 数据集大时 fork 可能阻塞主线程数百毫秒甚至秒级
- 大内存实例 fork 需预留内存防 OOM

经验：纯缓存可关 RDB；主从架构的全量复制底版必用 RDB；备份用 bgsave 后拷贝文件。', '# redis.conf 快照策略：900s内≥1次写 / 300s内≥10次 / 60s内≥10000次
save 900 1
save 300 10
save 60 10000
# 快照文件名与目录
dbfilename dump.rdb
dir /var/lib/redis
# 快照失败时是否停止写入（建议yes）
stop-writes-on-bgsave-error yes
# 手动触发后台快照
redis-cli BGSAVE
# 查看最近一次保存时间与fork耗时
redis-cli INFO persistence', '持久化', '入门', 17 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'RDB持久化');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'AOF持久化', '追加命令日志，最多丢1秒', 'AOF（Append Only File）记录每条写命令，宕机后重放恢复。三种刷盘策略：

- **always**：每个命令 fsync，最安全，性能差
- **everysec**：每秒 fsync，**最多丢 1 秒数据，生产标配**
- **no**：交给 OS，可能丢 30 秒

文件膨胀与重写（AOF Rewrite）：同一 key 的多次写只保留最终效果（100 次 INCR 合成一条 SET）。BGREWRITEAOF fork 子进程生成新文件，期间新命令同时写旧 AOF 缓冲与新 AOF，完成后切换。触发条件：auto-aof-rewrite-percentage（默认 100%）与 auto-aof-rewrite-min-size（默认 64MB）。

Redis 7 起 AOF 拆分为多文件（base + incr）放在 appendonlydir 目录。

恢复优先级：AOF 与 RDB 同时存在时优先加载 AOF（数据更全）。', '# redis.conf
appendonly yes
appendfilename "appendonly.aof"
# 刷盘策略（推荐everysec）
appendfsync everysec
# 重写期间不fsync，牺牲一点安全换性能
no-appendfsync-on-rewrite yes
# 文件比上次重写后增长100%且≥64MB触发重写
auto-aof-rewrite-percentage 100
auto-aof-rewrite-min-size 64mb
# 手动触发重写
redis-cli BGREWRITEAOF', '持久化', '入门', 18 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'AOF持久化');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', '混合持久化', 'RDB头+AOF体，快且全', '混合持久化（4.0+，aof-use-rdb-preamble yes，默认开启）让 AOF 重写时不再逐条写命令，而是：

- 文件头部：重写时刻的 **RDB 快照**
- 文件尾部：重写期间新增的 **AOF 增量命令**

好处：兼顾 RDB 的加载速度（大头数据直接二进制加载）与 AOF 的低丢失率（增量部分最多丢 1 秒）。

对比：
- 纯 AOF：重写文件大、恢复慢（要重放百万条命令）
- 混合：文件小、恢复接近 RDB 速度、仍保 everysec 安全性

适合数据量大（GB 级）且对恢复时间和数据完整性都有要求的实例。

注意：
- 开启后 AOF 文件不能用文本编辑器阅读
- 配合 everysec + no-appendfsync-on-rewrite 是常见生产组合', '# redis.conf 混合持久化配置
appendonly yes
appendfsync everysec
aof-use-rdb-preamble yes
# Redis 7 的目录式AOF
appenddirname "appendonlydir"
# 查看当前持久化状态
redis-cli INFO persistence', '持久化', '进阶', 19 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = '混合持久化');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', '事务MULTI与EXEC', '排队执行，不保证回滚', 'Redis 事务把多条命令打包**顺序、不被打断**地执行：

- MULTI 开启 → 命令入队（返回 QUEUED）→ EXEC 执行 / DISCARD 放弃
- WATCH key 实现乐观锁：EXEC 前 key 被其他客户端改过，则整个事务失败返回 nil

与关系型数据库事务的本质区别：
1. **不支持回滚**：入队后某条命令运行时错误（如类型错误），后续命令照常执行
2. 入队错误（语法错）会拒绝整个事务（2.6.5+）
3. 无隔离级别概念——单线程执行天然串行

常见坑：
- 事务内不能做"查结果再决定"的交互式判断，需要判断逻辑用 Lua
- WATCH 必须在 MULTI 之前
- 集群模式事务的所有 key 必须在同一 slot（用 hash tag）', '# 基本事务
MULTI
SET a 1
INCR a
EXEC
# 乐观锁：WATCH后余额被改则事务失败
WATCH account:1001:balance
MULTI
DECRBY account:1001:balance 100
INCRBY account:1002:balance 100
EXEC
# 放弃事务
MULTI
SET a 2
DISCARD', '事务', '入门', 20 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = '事务MULTI与EXEC');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'Pipeline管道', '打包命令省RTT，非原子', 'Pipeline 把多条命令一次发给服务端、一次读回所有响应，把 N 次 RTT 压缩成 1 次，吞吐可提升数倍。

与事务的区别：
- Pipeline 只做**传输优化**，不保证原子性——命令之间可能被其他客户端的命令插入
- MULTI/EXEC 保证不被打断；两者可叠加（Pipeline 里包 MULTI）

使用要点：
- 批量不宜过大（如一次 10 万条），会导致服务端输出缓冲暴涨、单线程忙很久；建议每批 100~1000 条
- 集群模式下 Pipeline 的 key 若跨 slot，客户端需按节点分组（smart pipeline）
- 大 Pipeline 长时间占用连接，注意连接池超时配置

适用场景：批量写入（缓存预热）、批量读取、配合 Lua 的批量逻辑。', '# 交互模式手工测试管道
redis-cli --pipe <<''EOF''
SET k1 v1
SET k2 v2
INCR counter
EOF
# 批量灌入1万条：N次RTT压缩为1次
for i in $(seq 1 10000); do echo "SET key:$i $i"; done | redis-cli --pipe
# 观察客户端缓冲（Pipeline过大时的隐患）
redis-cli INFO clients', '性能优化', '进阶', 21 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'Pipeline管道');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', '发布订阅Pub/Sub', '轻量实时消息广播', 'Redis Pub/Sub 提供发布/订阅范式：SUBSCRIBE 订阅频道，PUBLISH 发布消息，所有在线订阅者即时收到。支持模式订阅 PSUBSCRIBE（通配符 news.*）。

特点：
- **火后即忘（fire-and-forget）**：消息不持久化，订阅者不在线就收不到，没有 ACK、堆积、回溯
- 实时性极好，开销极小
- 7.0+ 支持 Sharded Pub/Sub（SSUBSCRIBE，集群下按 slot 分区）

适用：实时通知、配置变更广播、缓存失效广播（配合多级缓存）。
不适用：可靠消息——要持久化、消费组、ACK、重试请用 Stream。

相关特性键空间通知：开启 notify-keyspace-events 后可订阅 __keyevent@0__:expired 等事件做"过期回调"，但可靠性同样不保证，订单超时等严肃场景请用延迟队列。', '# 终端1：订阅频道
redis-cli SUBSCRIBE order:events
# 终端2：发布消息（返回收到消息的订阅者数）
redis-cli PUBLISH order:events ''{"id":1001,"status":"paid"}''
# 模式订阅所有order前缀频道
redis-cli PSUBSCRIBE ''order:*''
# 查看频道与订阅数
redis-cli PUBSUB CHANNELS ''order*''
redis-cli PUBSUB NUMSUB order:events
# 开启键空间通知（过期事件）
redis-cli CONFIG SET notify-keyspace-events Ex
redis-cli SUBSCRIBE ''__keyevent@0__:expired''', '消息', '入门', 22 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = '发布订阅Pub/Sub');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'Lua脚本入门', '原子执行的脚本引擎', 'Redis 内嵌 Lua 5.1 解释器，EVAL 执行的脚本是**原子**的：脚本执行期间不会穿插其他命令。这是实现"检查并设置"类复合逻辑的唯一可靠方式（事务里做不了条件判断）。

要点：
- 脚本按 SHA1 缓存，重复调用用 EVALSHA 省带宽；NOSCRIPT 时回退 EVAL
- KEYS 与 ARGV 分开传参，脚本内用 redis.call()/redis.pcall()
- 7.0 起推荐 FUNCTIONS（FUNCTION LOAD）替代散落的脚本
- 脚本会阻塞主线程：**禁止**在脚本里做大循环、KEYS、SMEMBERS 大集合；默认 lua-time-limit 5 秒，超时后 BUSY，只能 SCRIPT KILL 或 SHUTDOWN NOSAVE
- 集群要求脚本涉及的所有 key 在同一 slot（用 hash tag 保证）', '# 原子实现"不存在才设置"的复合逻辑
redis-cli EVAL "if redis.call(''EXISTS'', KEYS[1]) == 0 then return redis.call(''SET'', KEYS[1], ARGV[1], ''EX'', ARGV[2]) else return nil end" 1 lock:order "owner-1" 30

# 缓存脚本并复用
SHA=$(redis-cli SCRIPT LOAD "return redis.call(''GET'', KEYS[1])")
redis-cli EVALSHA $SHA 1 mykey

# 查看/清理脚本缓存
redis-cli SCRIPT EXISTS $SHA
redis-cli SCRIPT FLUSH

# 脚本超时应急（生产事故预案）
redis-cli SCRIPT KILL', '高级特性', '进阶', 23 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'Lua脚本入门');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'Key设计规范', '命名、长度与过期三原则', '好的 key 设计能避免大多数线上问题：

1. **命名规范**：业务:模块:对象:ID，如 order:detail:1001；全小写、冒号分隔、见名知义
2. **长度控制**：key 本身也占内存，1 亿个 100 字节的 key 光 key 名就近 10GB，尽量短但别牺牲可读性
3. **必须设过期时间**（缓存场景）：无 TTL 的 key 是内存泄漏头号来源；TTL 加随机抖动（3600±600s）防雪崩
4. **避免热 key 集中**：大促商品的 key 可加后缀散列分片
5. **hash tag**：集群下需要多 key 操作（事务、Lua、MGET）时用 {} 保证同 slot，如 order:{1001}:info 与 order:{1001}:items
6. **不要嵌套太深**：value 用 JSON/Hash，不要再拼分隔符模拟多级结构

反例：USER_1001_INFO（风格不一）、无 TTL 的 tmp:*（内存泄漏）。', '', '规范', '入门', 24 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'Key设计规范');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'SCAN渐进遍历', '替代KEYS的安全遍历', 'KEYS * 会全量扫描并**阻塞主线程**，百万 key 时卡顿可达秒级，生产禁用。SCAN 采用游标式渐进遍历，每次只扫一小部分：

```
SCAN cursor [MATCH pattern] [COUNT n] [TYPE type]
```

- 返回下一游标 + 本批 key；游标为 0 表示遍历完成
- COUNT 是提示值，实际返回数量可能多或少
- MATCH 在服务端过滤，不是索引，仍是全扫

保证与陷阱：
- 遍历期间**新增/删除**的 key 不保证被遍历到；已存在的 key 保证至少一次
- 可能返回**重复** key，客户端要去重
- COUNT 太小次数多、太大单步慢，常用 100~1000

配套：HSCAN/SSCAN/ZSCAN 遍历大集合；redis-cli --scan --pattern 快速导出。', '# 游标从0开始，MATCH过滤，COUNT提示每批数量
redis-cli SCAN 0 MATCH ''user:*'' COUNT 200
# 返回新游标（如432）和一批key，继续用新游标
redis-cli SCAN 432 MATCH ''user:*'' COUNT 200
# 直到游标回到0结束
# 命令行一键扫描（内部就是SCAN循环）
redis-cli --scan --pattern ''tmp:*'' | head
# 遍历大Hash
redis-cli HSCAN user:1001 0 COUNT 100
# 危险命令（生产禁用，会阻塞主线程）：
# redis-cli KEYS ''*''', '运维', '进阶', 25 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'SCAN渐进遍历');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', '常用运维命令', 'TYPE、TTL、INFO三板斧', '日常排查必备的命令家族：

- **类型与元信息**：TYPE、TTL/PTTL（-1 永不过期，-2 不存在）、OBJECT ENCODING、MEMORY USAGE（内存估算）
- **服务状态**：INFO（全量）/ INFO memory / INFO stats / INFO replication；重点看 used_memory、connected_clients、instantaneous_ops_per_sec、keyspace_hits/misses
- **DB 概览**：DBSIZE（key 总数）、INFO keyspace（各 db 键数与设 TTL 数）
- **慢排查**：SLOWLOG GET、CLIENT LIST、MONITOR（实时命令流，慎用）

经验：巡检时 INFO memory 看碎片率 mem_fragmentation_ratio（>1.5 需关注），INFO stats 看 evicted_keys 是否异常增长。', '# 看类型、TTL、编码、内存
redis-cli TYPE user:1001
redis-cli TTL user:1001
redis-cli OBJECT ENCODING user:1001
redis-cli MEMORY USAGE user:1001
# 服务全景
redis-cli INFO
redis-cli INFO memory
redis-cli INFO stats
# 键空间概览
redis-cli DBSIZE
redis-cli INFO keyspace
# 实时命令流（排查完记得Ctrl+C，生产慎用）
redis-cli MONITOR
# 客户端连接
redis-cli CLIENT LIST', '运维', '入门', 26 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = '常用运维命令');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', '慢查询slowlog', '找到拖慢Redis的元凶', 'slowlog 记录执行超过阈值的命令（只统计命令执行时间，不含排队和网络）：

配置：
- slowlog-log-slower-than 10000（微秒，默认 10ms；生产建议降到 1000 即 1ms）
- slowlog-max-len 128（队列长度，建议 1024，先进先出覆盖）

使用：SLOWLOG GET 25 取最近 25 条，每条含 ID、时间戳、耗时（微秒）、完整命令、客户端地址。

分析思路：
1. 大量 HGETALL/SMEMBERS/LRANGE 大 key → BigKey 问题
2. KEYS/FLUSHALL/SCRIPT → 危险命令管控
3. 单条不慢但整体 RT 高 → 检查 QPS 超限、fork 阻塞（INFO persistence 看 latest_fork_usec）、AOF 刷盘、碎片整理
4. 慢日志为空但延迟高 → 可能卡在排队（单线程被前面的命令堵住），用 MONITOR 观察

注意：slowlog 存内存，重启丢失；阈值设太低会产生大量日志开销。', '# 配置阈值（微秒）与长度，可热更新
redis-cli CONFIG SET slowlog-log-slower-than 1000
redis-cli CONFIG SET slowlog-max-len 1024
# 取最近25条慢查询
redis-cli SLOWLOG GET 25
# 当前队列长度
redis-cli SLOWLOG LEN
# 清空（确认已保存分析后）
redis-cli SLOWLOG RESET
# 写入redis.conf持久生效：
# slowlog-log-slower-than 1000
# slowlog-max-len 1024', '运维', '进阶', 27 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = '慢查询slowlog');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'BigKey危害与发现', '一个key拖垮整个实例', 'BigKey（value 过大或元素过多）的危害：

- **阻塞**：GET/DEL/EXPIRE 大 key 都可能长时间占用单线程
- **网络**：单个大 value 传输占满带宽，影响其他请求
- **内存不均**：集群下 slot 迁移困难、节点内存倾斜
- **主从延迟**：大 key 删除/过期同步耗时

判定经验值：String > 10KB、集合元素 > 5000 或序列化后 > 10KB 就值得警惕。

发现手段：
- redis-cli --bigkeys（全类型扫描找最大）
- redis-cli --memkeys（按内存）
- MEMORY USAGE 精确估算
- RDB 离线分析（rdbtools）

处理：
- 拆分：大 Hash 按业务拆小；大 List 分页拆段
- 压缩：value 用 MessagePack/Protobuf + gzip
- 删除用 UNLINK（4.0+ 异步删）而非 DEL
- 集合类渐进删除：SSCAN 出来分批 SREM', '# 扫描找出最大的key（只读，安全）
redis-cli --bigkeys
redis-cli --memkeys
# 看单个key内存
redis-cli MEMORY USAGE big:key
# 异步删除（后台线程释放，不阻塞）
redis-cli UNLINK big:key
# 渐进清理大Set（Lua分批SREM）
redis-cli EVAL "
local cursor = ''0''
repeat
  local res = redis.call(''SSCAN'', KEYS[1], cursor, ''COUNT'', 500)
  cursor = res[1]
  for i, member in ipairs(res[2]) do
    redis.call(''SREM'', KEYS[1], member)
  end
until cursor == ''0''
return ''done''
" 1 big:set', '性能', '进阶', 28 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'BigKey危害与发现');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'Bitmap位图', '一个bit存一个布尔状态', 'Bitmap 不是新数据类型，而是对 String 的位操作：每个 bit 表示一个状态，1 亿用户的状态只需约 12MB。

核心命令：
- SETBIT/GETBIT：按 offset 读写某个 bit
- BITCOUNT：统计 1 的个数，可指定范围
- BITPOS：找第一个 1/0 的位置
- BITOP：AND/OR/XOR/NOT 多图运算
- BITFIELD：按位段读写

经典场景：
- **签到**：key=sign:uid:202401，offset=当月第几天，bit=是否签到
- **活跃统计**：每日活跃 bit=1，BITCOUNT 日活，BITOP AND 求连续活跃
- **布隆过滤器底层**
- **在线状态**

注意：
- offset 最大 2^32-1（512MB 位图）；稀疏 offset 会撑大内存
- BITCOUNT 的 start/end 默认单位是字节（7.0 支持 BIT 单位）', '# 用户1001在2024年第5天签到（offset为年内第几天）
SETBIT sign:1001:2024 5 1
# 查某天是否签到
GETBIT sign:1001:2024 5
# 全年签到天数
BITCOUNT sign:1001:2024
# 第一次签到位在哪
BITPOS sign:1001:2024 1
# 两日活跃用户交集（连续活跃）
SETBIT active:0101 1001 1
SETBIT active:0102 1001 1
BITOP AND active:both active:0101 active:0102
BITCOUNT active:both', '特殊结构', '入门', 29 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'Bitmap位图');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'HyperLogLog', '12KB估算亿级UV', 'HyperLogLog 做**基数统计**（去重计数），固定约 12KB 内存即可统计 2^64 个元素，标准误差 0.81%。

命令：PFADD 添加元素、PFCOUNT 估算基数（可传多个 key 求并集）、PFMERGE 合并多个 HLL。

与其他方案对比：

| 方案 | 内存 | 精确度 | 可否取明细 |
|---|---|---|---|
| Set | 大 | 精确 | 可 |
| Bitmap | 中（按ID范围） | 精确 | 可 |
| HLL | 极小固定 | 0.81% 误差 | 不可 |

适用：UV 统计、独立 IP 数、搜索去重数——只要数字不要明细。

注意：
- 误差意味着不能用于精确对账类场景
- PFCOUNT 多 key 是并集估算；交集没有直接命令
- 不能取出元素，也不能判断某元素是否出现过
- 小基数走稀疏编码更省内存，自动转密集', '# 记录UV（同一用户重复访问不影响结果）
PFADD uv:2024-01-01 "user:1001"
PFADD uv:2024-01-01 "user:1002" "user:1003"
PFADD uv:2024-01-01 "user:1001"
# 估算当日UV
PFCOUNT uv:2024-01-01
# 多日合并求总UV
PFADD uv:2024-01-02 "user:1004"
PFMERGE uv:week uv:2024-01-01 uv:2024-01-02
PFCOUNT uv:week
# 查看占用内存（约12KB）
MEMORY USAGE uv:2024-01-01', '特殊结构', '入门', 30 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'HyperLogLog');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'GEO地理位置', '附近的餐厅是怎么找的', 'GEO（3.2+）基于 ZSet + GeoHash 实现：经纬度编码成 52bit 整数作为 ZSet 分数，用分数范围查询逼近二维邻近。

核心命令（6.2+ 推荐 GEOSEARCH）：
- GEOADD key lon lat member（**经度在前**，范围 lon ±180、lat ±85.05）
- GEOSEARCH key FROMMEMBER m BYRADIUS 5 km ASC COUNT 10——按圆心搜半径
- GEOSEARCH key FROMLONLAT lon lat BYBOX 10 10 km——矩形搜索
- GEOPOS 取坐标、GEODIST 两点距离（m/km/mi/ft）

原理：GeoHash 把二维平面按 Z 阶曲线编码成一维，邻近区域编码前缀相近；搜索时锁定九宫格范围的 score 区间，再精算距离过滤。

注意：
- GEO 数据就是 ZSet，可用 ZREM 删除
- 经纬度顺序易错：Redis 是**经度在前**
- 高德/百度坐标系需先转 WGS84', '# 添加店铺位置（经度在前）
GEOADD shops 116.397128 39.916527 "store:wangfujing"
GEOADD shops 116.321 39.895 "store:xidan"
GEOADD shops 121.4737 31.2304 "store:shanghai-njl"
# 找王府井5km内店铺，按距离升序，带距离
GEOSEARCH shops FROMMEMBER "store:wangfujing" BYRADIUS 5 km ASC COUNT 10 WITHDIST
# 按坐标搜（用户当前位置）
GEOSEARCH shops FROMLONLAT 116.4 39.9 BYRADIUS 3 km ASC COUNT 5 WITHDIST WITHCOORD
# 两店距离
GEODIST shops "store:wangfujing" "store:xidan" km', '特殊结构', '入门', 31 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'GEO地理位置');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'Stream入门', '可靠消息队列的正解', 'Stream（5.0+）是专为消息队列设计的追加式日志结构，弥补 Pub/Sub 不持久化的缺陷。

结构：每条消息有全局唯一 ID（毫秒时间戳-序号，如 1704067200000-0），字段为 k-v 对。

核心命令：
- XADD 追加（* 自动生成 ID，MAXLEN 限长）
- XREAD 读取（COUNT + BLOCK，支持 $ 只读新消息）
- XRANGE/XREVRANGE 区间查
- **消费组**：XGROUP CREATE → XREADGROUP（组内负载均衡）→ XACK（确认）→ XPENDING（查看未确认）→ XCLAIM/XAUTOCLAIM（转移超时消息）

特性：持久化、可回溯、消费组、ACK、待处理队列——一个简易 Kafka。

注意：
- 消息只增不删（除 MAXLEN/XDEL/XTRIM），注意内存
- ID 是时间戳，可近似按时间查询
- 集群下 Stream 是单 key，吞吐受单节点限制', '# 生产者追加消息（MAXLEN控制长度）
XADD orders * type "pay" amount 99.5
XADD orders MAXLEN ~ 10000 * type "refund" amount 20
# 消费组：从0开始读历史（$只读新）
XGROUP CREATE orders g1 0 MKSTREAM
# 组内消费：读3条，阻塞2秒
XREADGROUP GROUP g1 c1 COUNT 3 BLOCK 2000 STREAMS orders >
# 确认
XACK orders g1 1704067200000-0
# 查看待确认（处理失败积压）
XPENDING orders g1
# 转移超时1分钟的消息给其他消费者
XAUTOCLAIM orders g1 c2 60000 0', '特殊结构', '进阶', 32 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'Stream入门');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'OBJECT命令查编码', '眼见为实的底层编码', '每种数据类型在不同数据规模下会选不同内部编码，OBJECT ENCODING key 让你直接看到当前编码：

| 类型 | 小编码 | 大编码 | 默认阈值 |
|---|---|---|---|
| String | int/embstr | raw | 44 字节 |
| List | listpack | quicklist | 128 项/8KB |
| Hash | listpack | hashtable | 128 项/64 字节 |
| Set | intset/listpack | hashtable | 512/128 |
| ZSet | listpack | skiplist | 128 项/64 字节 |

用途：
1. **验证优化效果**：控制字段大小让 Hash 保持 listpack，内存立省
2. **排查异常**：某 key 变慢，看是否从小编码转成了大编码
3. **学习原理**：亲手 SET 不同长度值，观察 embstr→raw 的 44 字节分界

相关命令：OBJECT IDLETIME、OBJECT REFCOUNT、DEBUG OBJECT。', '# 短字符串是embstr
SET s1 "hello"
OBJECT ENCODING s1
# 超过44字节变raw
SET s2 "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
OBJECT ENCODING s2
# 纯数字是int
SET n1 12345
OBJECT ENCODING n1
# 小Hash是listpack，塞入大字段后转hashtable
HSET h1 f1 v1
OBJECT ENCODING h1
HSET h1 bigfield "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
OBJECT ENCODING h1
# 小整数集合
SADD st 1 2 3
OBJECT ENCODING st
# 空闲时间与引用计数
OBJECT IDLETIME s1
OBJECT REFCOUNT n1', '底层原理', '进阶', 33 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'OBJECT命令查编码');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'EXPIRE过期命令', 'TTL设置的细节与坑', '设置过期相关的命令族：

- EXPIRE key seconds / PEXPIRE（毫秒）/ EXPIREAT（Unix 秒时间戳）/ PEXPIREAT
- SET 时原子带过期：SET k v EX 60 / PX / EXAT
- GETEX key EXAT/PERSIST（读并改 TTL，6.2+）
- PERSIST key 移除 TTL（变永久）
- TTL/PTTL 查询：-1 永久，-2 不存在

要点与坑：
1. **SET 覆盖会清掉 TTL**：SET key newval 后原 TTL 丢失。覆盖型更新务必重设 TTL
2. INCR 等原地修改**保留** TTL
3. EXPIRE 对不存在 key 返回 0
4. 7.0 支持 NX/XX/GT/LT 选项：EXPIRE key 100 GT 仅当新 TTL 更大才生效
5. 大量 key 同一时刻过期 + 定期删除抽查 → 瞬时 CPU 抖动，TTL 务必加随机值', '# 秒级/毫秒级
EXPIRE session:1001 1800
PEXPIRE session:1001 1800000
# 绝对时间过期
EXPIREAT cache:report 1735689600
# SET时原子设置（推荐，避免两条命令竞态）
SET token:1001 "abc" EX 7200
# 查看与移除
TTL session:1001
PERSIST session:1001
# 读并续期（6.2+）
GETEX token:1001 EX 3600
# 7.0条件过期：只有比当前TTL更大才生效
EXPIRE cache:data 86400 GT', '内存管理', '入门', 34 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'EXPIRE过期命令');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'Redis配置文件', '生产必改的核心参数', '默认配置不适合生产，以下参数必须按环境调整：

**网络与安全**：bind（不要裸奔 0.0.0.0）、requirepass/ACL、protected-mode、timeout
**内存**：maxmemory（物理内存 50%~70%，留给 fork 和碎片）、maxmemory-policy（缓存用 allkeys-lru）
**持久化**：save / appendonly / appendfsync
**性能**：hz（默认 10）、io-threads（6.0+ 网络线程）
**复制**：replica-read-only、repl-backlog-size（调大利于增量同步）

系统层配合：vm.overcommit_memory=1（防 fork 失败）、关 THP 透明大页、ulimit -n 调大、关 swap。', '# redis.conf 生产基线示例
bind 10.0.0.11 -::1
port 6379
protected-mode yes
requirepass StrongPasswordHere
maxmemory 8gb
maxmemory-policy allkeys-lru
save 900 1
save 300 10
save 60 10000
appendonly yes
appendfsync everysec
slowlog-log-slower-than 1000
slowlog-max-len 1024
timeout 300
tcp-keepalive 300
io-threads 4
io-threads-do-reads yes
hz 10
# 系统参数（/etc/sysctl.conf）
# vm.overcommit_memory = 1
# echo never > /sys/kernel/mm/transparent_hugepage/enabled', '配置', '入门', 35 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'Redis配置文件');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', '内存碎片与整理', '碎片率过高怎么办', 'mem_fragmentation_ratio = 操作系统分配给 Redis 的内存 ÷ Redis 实际数据占用的内存。

- ratio > 1.5：碎片严重（大量修改、删除后常见）
- ratio < 1：可能在用 swap，极度危险

成因：jemalloc 按固定大小 class 分配，String 变长、集合增删都会留下无法复用的碎片洞。

治理手段：
1. **自动碎片整理**（4.0+）：activedefrag yes，在主线程空隙里逐步搬运数据（有少量 CPU 开销）
2. **重启大法**：低峰期主从切换后重启碎片高的节点，重建紧凑内存（最彻底）
3. **预防**：value 大小尽量规整；避免 String 频繁变长；用 Hash 存多字段

排查：INFO memory 看 mem_fragmentation_ratio 与 mem_fragmentation_bytes。', '', '内存管理', '进阶', 36 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = '内存碎片与整理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'Redis应用场景总览', '一图看懂Redis能干什么', 'Redis 的八大经典应用：

1. **缓存**：最热场景，DB 前置扛读流量（Cache Aside 模式）
2. **计数与统计**：阅读数/点赞数（INCR）、UV（HLL）、日活（Bitmap）
3. **排行榜**：ZSet 按分数排序实时更新
4. **会话存储**：Session/Token 共享，天然 TTL
5. **消息队列**：轻量用 List，可靠用 Stream，延迟用 ZSet
6. **分布式锁**：SET NX EX + Lua 释放
7. **社交关系**：关注/粉丝/共同好友（Set 交并差）
8. **地理位置**：附近的人/店（GEO）

选型心法：先想清楚数据的**访问模式**（读多写多？要不要排序？要不要去重？），再映射到对应结构。把 Redis 当内存数据库而非缓存用时，必须配好持久化与主从，且要有容量规划。

反模式：当 Kafka 用（吞吐不够）、当搜索引擎用（没有倒排索引）、存冷数据（内存太贵）。', '', '基础概念', '入门', 37 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'Redis应用场景总览');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', '键空间通知', 'key过期也能发事件', '开启 notify-keyspace-events 后，Redis 通过 Pub/Sub 频道 __keyspace@db__:key（事件为消息）和 __keyevent@db__:event（key 为消息）推送事件。

事件类别开关字符：
- K keyspace 事件 / E keyevent 事件
- g 通用（DEL、EXPIRE、RENAME…）$ 字符串 l 列表 s 集合 h 哈希 z 有序集合
- x 过期事件 e 淘汰事件 A 全部
- 例：Ex = 所有库的过期事件；KEA = 全部

典型用途：
- **订单超时关单**：订单 key 设 TTL，订阅 expired 事件触发关单
- 缓存淘汰监控

重要警告（很多人踩坑）：
1. 通知走 Pub/Sub，**不持久化**——订阅者断线期间的事件永久丢失
2. 过期事件触发依赖惰性+定期删除，**时机可能延迟**
3. 主从架构中从库也会收到事件，注意去重
4. 可靠场景请用延迟队列（ZSet）或 Stream', '', '高级特性', '进阶', 38 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = '键空间通知');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'Redis逻辑库', '16个db隔离的真相', '单机 Redis 默认 16 个逻辑库（0~15），SELECT n 切换，FLUSHDB 清当前库、FLUSHALL 清全部。

要点：
- 逻辑库只是 key 空间隔离，**共享同一内存、同一事件循环**，一个库的慢查询照样阻塞所有库
- key 不能跨库用于事务/Lua
- **Cluster 模式只支持 db0**，多库代码迁移集群会报错

现状与建议：
- 新项目基本**只用 db0**，隔离靠 key 前缀（user:、order:）
- 多业务共用实例的隔离应该通过多实例/集群分片实现，而不是多 db
- 多 db 让监控、慢查询、过期统计都混在一起，运维复杂化
- 客户端连接池通常绑定固定 db，频繁 SELECT 有额外开销

历史包袱：多 db 来自早期"一个实例跑多个小应用"的用法，在集群时代已被淘汰，但了解它有助于读懂老代码和 redis-cli 的 -n 参数。', '', '基础概念', '入门', 39 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'Redis逻辑库');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'basics', 'UNLINK异步删除', '删大key不再卡死主线程', 'DEL 是同步删除：释放 value 内存由主线程完成，删一个 100 万元素的集合可能阻塞数百毫秒。UNLINK（4.0+）把实际释放交给**后台线程**：

- 主线程只做 O(1) 操作：把 key 从键空间摘除（逻辑删除）
- value 的内存回收放入惰性释放队列，由 lazyfree 线程慢慢做

注意：
- UNLINK 后 key 立即不可访问（逻辑已删），只是内存延迟归还——**监控内存不会立刻下降**
- 小对象 UNLINK 与 DEL 差别不大；BigKey 必须用 UNLINK
- 过期/淘汰本身也可走 lazyfree

配套配置：
- lazyfree-lazy-eviction：内存淘汰时异步释放
- lazyfree-lazy-expire：过期删除用异步
- lazyfree-lazy-server-del：内部删除用异步
- replica-lazy-flush：从库 FLUSH 用异步', '# 删除大key用UNLINK
redis-cli UNLINK big:hash
# 批量异步删除
redis-cli --scan --pattern ''tmp:*'' | xargs -L 100 redis-cli UNLINK
# 开启异步释放相关配置
redis-cli CONFIG SET lazyfree-lazy-expire yes
redis-cli CONFIG SET lazyfree-lazy-eviction yes
# 观察异步释放队列积压
redis-cli INFO memory | grep lazyfree_pending_objects', '性能优化', '进阶', 40 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'basics' AND title = 'UNLINK异步删除');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '主从复制原理', '读写分离与高可用的基石', '主从复制让从库实时同步主库数据：

- 主库可读写，从库默认只读（replica-read-only yes）
- 一主多从，从库也可再挂从库（级联复制，减轻主库出口带宽）
- 全量同步用 RDB 快照，之后靠复制流持续增量同步（命令传播）

复制是**异步**的：主库写完立即返回，不等从库确认，因此存在数据延迟（主从一致性窗口）。可用 WAIT 命令让主库阻塞等待 N 个从库确认（牺牲可用性换一致性），一般不用。

关键配置：replicaof host port（或 SLAVEOF 命令）、masterauth（主库有密码时）、repl-backlog-size（积压缓冲区，影响断线后能否增量续传）、repl-diskless-sync（无盘复制）。

用途：读写分离分摊读压力、数据热备、配合哨兵实现自动故障转移。', '', '高可用', '进阶', 1 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '主从复制原理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '全量与增量同步', 'RDB快照加命令流', '从库连上主库时的同步流程：

1. 从库发 PSYNC replid offset；首次 replid=? offset=-1
2. 主库判断：offset 落在复制积压缓冲区范围内 → **增量同步**（+CONTINUE），只发缺失命令
3. 否则 → **全量同步**（+FULLRESYNC）：BGSAVE 生成 RDB 传给从库，从库清空加载，然后进入命令传播阶段持续接收增量

全量同步是重操作：主库 fork 写 RDB、从库清空+加载+重写 AOF，应避免频繁发生——**复制积压缓冲区**（环形，默认 1MB 太小）要按"网络中断时长 × 写入速度"调大。例如峰值每秒写 10MB、允许中断 1 分钟，则至少 600MB。

优化：
- repl-diskless-sync yes：RDB 直接走 socket 不落盘，适合磁盘慢的场景
- 级联复制降低主库同步扇出压力
- 监控 master_repl_offset 与 slave_repl_offset 差值判断延迟', '# 查看复制状态：主库看连接的从库，从库看同步进度
redis-cli INFO replication
# 关键字段：
# master_repl_offset / slave_repl_offset 差值即延迟字节数
# master_sync_in_progress 是否正在全量同步
# 手动挂主从（从库上执行）
redis-cli REPLICAOF 192.168.1.10 6379
# 断开主从（变独立主库）
redis-cli REPLICAOF NO ONE
# 查看/调整积压缓冲区
redis-cli CONFIG GET repl-backlog-size
redis-cli CONFIG SET repl-backlog-size 256mb', '高可用', '进阶', 2 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '全量与增量同步');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '复制积压缓冲区', '断线重连能否增量续传的关键', '复制积压缓冲区（replication backlog）是主库上的**环形缓冲区**，记录最近的写命令流，主库与它的所有从库共享这一个缓冲区。

工作流程：
- 每条传播给从库的命令同时写入 backlog，并推进 master_repl_offset
- 从库断线重连后发 PSYNC replid offset
- 主库检查请求 offset 是否仍被 backlog 覆盖：
  - 是 → +CONTINUE 增量补发
  - 否 → +FULLRESYNC 全量重来

配置：repl-backlog-size 1mb（默认太小）、repl-backlog-ttl 3600（无从库后多久释放）。

容量公式：backlog ≥ 写入速率 × 允许断线时间 × 2 冗余。例如峰值 5MB/s、允许 30 秒闪断 → 至少 300MB。

注意：
- 积压缓冲区在内存中，调太大会占内存
- 主从切换后 replid 变化，4.0 的 replid2 机制缓解老主回挂时的全量同步', '', '高可用', '进阶', 3 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '复制积压缓冲区');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '读写分离', '从库扛读量的正确姿势', '主库写、从库读的架构可线性扩展读能力，要点：

1. **数据延迟**：异步复制意味着从库可能读到旧数据。对一致性敏感的操作（刚写完立即读、余额查询）要走主库，或应用层做"写后短暂时间内读主"
2. **从库过期键**：从库不主动删过期键，3.2 起逻辑上判断 TTL 返回空，物理删除依赖主库 DEL 同步
3. **HA 切换**：配合哨兵，客户端通过哨兵发现当前主从拓扑
4. **从库只读**：replica-read-only yes 防误写，报 READONLY 错误即误写了从库

容量规划：读 QPS 高 → 多挂从库；写 QPS 高 → 上 Cluster 分片，读写分离帮不了写。

常见坑：
- 级联复制层级过深加大延迟
- 主从切换后 DNS/连接池未刷新，流量打满旧主
- 在从库上跑大查询影响复制线程', '', '高可用', '进阶', 4 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '读写分离');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '哨兵Sentinel架构', '自动故障转移的看门人', '哨兵是独立的 Redis 进程，核心职责：

1. **监控**：周期性 PING 主库与所有从库
2. **通知**：发现异常通过 API/订阅通知管理员或客户端
3. **自动故障转移**：主库客观下线后选举从库升主，其余从库改挂新主
4. **配置提供者**：客户端从哨兵获取当前主库地址，无需硬编码 IP

哨兵集群（≥3 个奇数节点）协作机制：
- 哨兵间通过 __sentinel__:hello 频道互相发现
- **主观下线**（SDOWN）：某哨兵在 down-after-milliseconds 内未收到有效回复
- **客观下线**（ODOWN）：超过 quorum 数量的哨兵都认为主库下线
- 之后哨兵们选举一个 **Leader 哨兵**（类 Raft）执行故障转移

关键配置：sentinel monitor mymaster ip port quorum、down-after-milliseconds、failover-timeout、parallel-syncs（同时全量同步新主的从库数）。', '', '高可用', '进阶', 5 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '哨兵Sentinel架构');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '哨兵故障转移流程', '从发现到换主的完整链路', '一次故障转移的完整步骤：

1. 某哨兵发现主库超时未响应 → 标记**主观下线**
2. 向其他哨兵询问，若 quorum 个哨兵同意 → **客观下线**
3. 哨兵间选举 Leader（获多数派选票者）
4. Leader 挑选新主：replica-priority 越小越优先 → 复制偏移量最大（数据最新）→ runid 字典序
5. 向新主发 REPLICAOF NO ONE，向其他从库发 REPLICAOF 新主
6. 旧主恢复后自动降级为从库，挂到新主下

注意事项：
- **脑裂风险**：旧主若只是网络隔离仍接受写，恢复后数据被覆盖，可用 min-replicas-to-write 缓解
- 故障转移期间写入不可用（秒级~十秒级）
- 应用必须用支持哨兵的客户端，不要直连固定 IP
- quorum 建议：3 哨兵配 quorum=2', '# 哨兵命令（连哨兵端口26379）
redis-cli -p 26379 SENTINEL masters
redis-cli -p 26379 SENTINEL master mymaster
redis-cli -p 26379 SENTINEL slaves mymaster
redis-cli -p 26379 SENTINEL sentinels mymaster
# 客户端常用：获取当前主库地址
redis-cli -p 26379 SENTINEL get-master-addr-by-name mymaster
# 手动触发故障转移（演练用）
redis-cli -p 26379 SENTINEL failover mymaster
# 重置监控状态
redis-cli -p 26379 SENTINEL reset mymaster', '高可用', '进阶', 6 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '哨兵故障转移流程');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '哨兵部署配置', '三节点哨兵的最小生产配置', '生产最小部署：3 个哨兵进程（可复用业务机器但避免与数据节点同机同命运）、1 主 2 从。

要点：
- 哨兵本身无状态（状态自动同步），挂了直接重启即可
- quorum=2 配合 3 哨兵：两个同意即可客观下线，容忍 1 个哨兵宕机
- down-after-milliseconds 默认 30s 太长，生产常设 5~10s
- failover-timeout 内不允许重复故障转移
- 哨兵也建议设 requirepass，且主库 masterauth 要配好，否则哨兵连不上

客户端：Lettuce/Spring 配哨兵地址列表 + masterName，自动发现主库并订阅拓扑变化；Go 用 go-redis 的 FailoverOptions。', '# sentinel.conf（每个哨兵一份，端口26379）
port 26379
dir /var/lib/redis-sentinel
sentinel monitor mymaster 192.168.1.10 6379 2
sentinel auth-pass mymaster StrongPasswordHere
sentinel down-after-milliseconds mymaster 5000
sentinel parallel-syncs mymaster 1
sentinel failover-timeout mymaster 180000
# 可选：主从切换通知脚本
# sentinel notification-script mymaster /opt/notify.sh
# 启动
redis-server /etc/sentinel.conf --sentinel
# 验证
redis-cli -p 26379 PING', '高可用', '进阶', 7 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '哨兵部署配置');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', 'Cluster集群16384槽', '为什么是16384个槽', 'Redis Cluster 用**哈希槽**分片：key 经 CRC16 后对 16384 取模得到槽位，槽再分配到节点。16384（2^14）而不是 65536 的原因：

1. **Gossip 心跳包大小**：槽信息用 bitmap 传输，16384 个槽只需 2KB，65536 要 8KB，节点越多心跳越频繁，带宽浪费明显
2. **集群规模上限**：推荐 ≤1000 节点，16384 个槽每节点分 10+ 个已足够均衡

key → 槽：CRC16(key) mod 16384。hash tag 可强制同前缀 key 落同槽：order:{1001}:a 与 order:{1001}:b 同槽，才能放进同一个事务/Lua。

槽与节点的映射存于每个节点的 clusterState，扩缩容通过迁移槽重新均衡。

对比哨兵：哨兵解决**高可用**（完整数据多副本），Cluster 解决**水平扩展**（数据分片）+ 自带高可用。数据量超单机内存或写 QPS 超单机就该上 Cluster。', '', '集群', '进阶', 8 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = 'Cluster集群16384槽');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', 'Gossip协议', '节点间如何交换状态', 'Cluster 节点间通过 **Gossip 协议**在集群总线（数据端口 + 10000，如 6379/16379）上交换信息：

- 每个节点每秒随机向若干节点发 PING，对方回 PONG
- 消息携带：自己负责的槽 bitmap、已知节点状态、配置纪元（configEpoch）等
- 节点加入/下线/槽迁移信息借此在集群内最终一致传播

故障判定：
- **PFAIL**（主观）：节点 A 超过 node-timeout 未收到 B 的响应
- **FAIL**（客观）：A 将 B 的 PFAIL 广播，集群多数主节点在 node-timeout 内都报告 B 不可达，B 被标记 FAIL，触发其从库发起故障转移

特点：去中心化、无单点、最终一致；但信息传播有延迟，**网络分区时可能出现双主（脑裂）**。

配置：cluster-node-timeout（默认 15s，影响故障发现速度）、cluster-require-full-coverage（yes 时有槽未分配则集群只读，生产建议 no）。', '', '集群', '高级', 9 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = 'Gossip协议');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '集群扩缩容', '在线迁移槽与数据', '扩容：新节点 CLUSTER MEET 加入 → redis-cli --cluster add-node → **槽迁移**把部分槽（连带数据）从旧节点搬到新节点。缩容反向：先迁走该节点所有槽，再 forget 摘除。

单槽迁移过程：
1. 源节点 SETSLOT slot MIGRATING，目标节点 SETSLOT slot IMPORTING
2. 源节点对该槽 key 逐个 DUMP → 目标节点 RESTORE-ASKING
3. 迁移期间源节点收到该槽请求：若 key 已迁走，返回 **-ASK** 让客户端临时去目标节点
4. 全部迁完，SETSLOT slot NODE 目标节点，Gossip 广播新归属

要点：
- 迁移以槽为单位逐 key 搬，期间该槽性能下降，建议低峰操作
- redis-cli --cluster reshard 自动化流程；--cluster rebalance 均衡
- 迁移中源节点宕机会导致槽状态残留，需 --cluster fix 修复', '# 查看集群状态
redis-cli --cluster info 127.0.0.1:7000
redis-cli --cluster check 127.0.0.1:7000
# 新节点加入集群
redis-cli --cluster add-node 127.0.0.1:7006 127.0.0.1:7000
# 交互式迁移槽（源节点→目标节点）
redis-cli --cluster reshard 127.0.0.1:7000
# 自动均衡各节点槽数
redis-cli --cluster rebalance 127.0.0.1:7000 --cluster-use-empty-masters
# 单节点视角看槽分配
redis-cli -p 7000 CLUSTER NODES
redis-cli -p 7000 CLUSTER SLOTS
# 摘除下线节点
redis-cli --cluster del-node 127.0.0.1:7000 <node-id>', '集群', '进阶', 10 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '集群扩缩容');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', 'MOVED与ASK重定向', '智能客户端的路由机制', 'Cluster 模式下客户端请求任意节点都能接待：

- key 在本节点 → 直接执行
- key 在别的节点 → 返回 -MOVED slot ip:port，客户端**永久缓存**该槽→节点映射，之后直连正确节点
- 槽正在迁移中 → 返回 -ASK ip:port，客户端**临时**去目标节点执行（下次仍先试源节点），并附带 ASKING 命令

客户端缓存槽映射后，正常情况下只有一次 RTT；MOVED 响应会触发客户端刷新整个槽表。

工程要点：
- 必须用**集群感知**的客户端（JedisCluster、Lettuce cluster mode、go-redis ClusterClient），否则收到 MOVED 就报错
- 客户端要处理拓扑刷新风暴、按节点维护连接池
- Pipeline/事务在集群下需保证同槽（hash tag）
- 避免跨槽多 key 命令，否则报 CROSSSLOT
- 读写分离在集群下通过 READONLY 命令 + 从节点连接实现', '', '集群', '进阶', 11 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = 'MOVED与ASK重定向');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '缓存穿透与布隆过滤器', '查询不存在的数据打穿缓存', '**穿透**：查询缓存和 DB 都不存在的数据（恶意攻击、爬虫），每次请求都打到 DB。

解决方案对比：
1. **缓存空值**：DB 查不到也缓存 null（短 TTL 如 60s）。简单有效，但 key 太多浪费内存，攻击者换随机 key 即失效
2. **布隆过滤器**：请求先过布隆——判"一定不存在"直接拦截；判"可能存在"才查缓存/DB。空间效率极高（1 亿元素 1% 误判约 120MB），有少量误判但可接受，删除困难
3. **参数校验**：ID ≤ 0、格式非法直接拦，最简单第一道防线
4. **限流 + 黑名单**：对高频异常 IP 限流

布隆原理：bit 数组 + k 个哈希函数，加入元素置位，查询时所有位为 1 才"可能存在"。

工程组合：参数校验 → 布隆 → 缓存空值兜底，层层拦截。', '# 方案一：缓存空值（DB查无此物也缓存，TTL给短）
SET cache:user:999999 "" EX 60

# 方案二：RedisBloom模块（需服务端加载模块）
BF.RESERVE bf:user 0.01 100000000
BF.ADD bf:user 1001
BF.ADD bf:user 1002
BF.EXISTS bf:user 1003
# 1 = 可能存在，继续查；0 = 一定不存在，直接拦截

# 方案三：Lua自实现简化布隆（演示原理，生产用模块）
redis-cli EVAL "
local key = KEYS[1]
local value = ARGV[1]
local size = tonumber(ARGV[2])
local h1 = tonumber(redis.sha1hex(value):sub(1, 8), 16) % size
local h2 = tonumber(redis.sha1hex(value):sub(9, 16), 16) % size
if redis.call(''GETBIT'', key, h1) == 1 and redis.call(''GETBIT'', key, h2) == 1 then
  return 1
end
return 0
" 1 bloom:filter "user:1001" 1000000', '缓存', '进阶', 12 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '缓存穿透与布隆过滤器');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '缓存击穿与互斥锁', '热点key失效瞬间的守卫战', '**击穿**：某个**热点 key** 恰好在高并发时刻过期，大量请求同时 miss，全部涌向 DB，瞬间压垮数据库。

与穿透的区别：击穿是"key 存在但失效瞬间并发重建"，穿透是"key 根本不存在"。

解决方案：
1. **互斥锁重建**（最常用）：miss 的请求抢分布式锁，只有拿到锁的去 DB 加载并回填，其余请求短暂自旋后重试读缓存。要点：锁带超时防死锁；等待方不无脑打 DB
2. **逻辑过期**：不设物理 TTL，value 里存逻辑过期时间，发现过期后**异步线程重建**，当前请求先返回旧值。无等待体验好，但短暂返回旧数据
3. **热点永不过期 + 主动更新**：Top N 热点 key 由后台任务定时刷新
4. **提前预热 + 随机 TTL**：大促前灌入热点；TTL 加随机值错开过期

选择：能接受短暂旧值 → 逻辑过期；要强一致 → 互斥锁重建。', '# 互斥锁重建模式（命令序列演示）
# 1. 读缓存
GET hot:product:1001
# 2. miss则抢锁，只有一个请求能拿到
SET lock:hot:1001 "req-uuid-abc" NX EX 10
# 3a. 拿到锁：查DB并回填，然后释放
SET hot:product:1001 ''{"id":1001,"name":"手机"}'' EX 3600
DEL lock:hot:1001
# 3b. 没拿到锁：应用侧睡眠50ms后重新GET（自旋等待）
GET hot:product:1001

# 逻辑过期模式：value内含expire字段，后台异步重建
SET hot:product:1001 ''{"data":{"id":1001},"expire":1704100000}''
# 应用读到后判断expire，过期则开线程重建并立即返回旧值', '缓存', '进阶', 13 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '缓存击穿与互斥锁');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '缓存雪崩', '大面积同时失效的灾难', '**雪崩**：大量 key 在**同一时刻**过期（或 Redis 宕机），请求瞬间全部打到 DB。

两类成因与对策：

**A. 大量 key 同时过期**（常见于批量预热统一设了相同 TTL）：
1. TTL 加随机抖动：基础 3600s + 随机 0~600s
2. 互斥锁重建（同击穿方案）
3. 热点数据逻辑过期/永不过期 + 后台刷新

**B. Redis 服务不可用**（宕机、网络故障）：
1. 高可用架构：哨兵/Cluster 自动切换
2. **多级缓存**：本地缓存（Caffeine）+ Redis，Redis 挂了本地缓存兜底
3. 服务降级与限流熔断：DB 前加闸门，宁可部分请求返回默认值也不让 DB 死
4. 快速恢复：从库顶上、RDB/AOF 快速重启

三者速记：
- 穿透：查**不存在**的 → 布隆/空值
- 击穿：**单个热点**失效 → 互斥锁/逻辑过期
- 雪崩：**大面积**失效或缓存宕机 → 随机TTL/多级缓存/降级', '', '缓存', '进阶', 14 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '缓存雪崩');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '旁路缓存模式', 'Cache Aside的读写闭环', 'Cache Aside（旁路缓存）是生产最常用的缓存模式：

**读流程**：读缓存 → 命中返回 → miss 查 DB → 写缓存 → 返回
**写流程**：**先更新 DB，再删除缓存**（注意是删除不是更新）

为什么"删缓存"而不是"更新缓存"：
- 写后缓存未必马上被读，更新是浪费
- 并发写时序下更新缓存可能写入旧值，删除则下次读时以 DB 为准重建

为什么"先 DB 后删缓存"：
- 反过来先删缓存：删除后、DB 更新前的窗口内，其他请求读 miss → 从 DB 读**旧值**回填 → 缓存长期脏数据
- 先 DB 后删缓存：窗口极小，删缓存失败用重试/消息队列兜底

仍有极低概率不一致，要求更高的用延迟双删或 binlog 订阅。变体：Read/Write-Through（缓存层封装 DB）、Write-Behind（异步写 DB，性能高但有丢失风险）。', '# 读：miss后回填
GET user:1001
# (miss) 应用查DB后回填：
SET user:1001 ''{"name":"张三"}'' EX 3600
# 写：先更DB再删缓存
# (应用执行 UPDATE user SET ...)
DEL user:1001
# 删除失败时重试兜底：放入重试队列
LPUSH cache:retry ''{"key":"user:1001"}''', '缓存', '进阶', 15 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '旁路缓存模式');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '缓存与DB一致性', '一致性的级别与取舍', '缓存与 DB 是两套系统，**强一致不可能低成本做到**，工程上追求"最终一致 + 可控延迟"。一致性级别从弱到强：

1. **先删缓存再更新 DB**：并发下几乎必然脏读，仅用于无一致性要求的场景
2. **先 DB 后删缓存**（Cache Aside）：主流方案，不一致窗口极小
3. **延迟双删**：更新前后各删一次，第二次延迟几百毫秒~1秒，盖住"读旧值回填"的窗口
4. **binlog 订阅**（Canal/Debezium）：DB 变更日志 → MQ → 删/更新缓存。与业务解耦、可靠重试，强一致需求的标准答案
5. **分布式锁/版本号**：写请求串行化或缓存带版本拒绝旧值覆盖

认知要点：
- 先问自己：这个业务真的需要多强的一致？库存余额要强，头像简介无所谓
- 方案越重，复杂度与延迟越高
- 缓存 TTL 是所有方案的**最后兜底**：即使删缓存失败，TTL 到期也会自愈', '', '缓存', '进阶', 16 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '缓存与DB一致性');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '延迟双删', '第二次删除盖住并发窗口', '延迟双删在"先 DB 后删缓存"基础上加第二次删除：

```
1. 删缓存
2. 更新 DB
3. （延迟 N 百毫秒~1 秒）
4. 再删一次缓存
```

原理：步骤 1~2 之间存在并发窗口——线程 A 删缓存后、更新 DB 前，线程 B 读 miss 从 DB 读到**旧值**并回填缓存。第二次删除把脏缓存清掉，后续读重建为新值。

延迟时间如何定：要大于"读请求从 DB 读旧值 + 写缓存"的耗时，一般 500ms~1s；太短盖不住窗口，太长影响新值生效。

实现方式：
- 应用内异步线程 sleep 后删（简单，进程重启会丢）
- 投递延迟消息（RocketMQ 延迟消息 / Redis ZSet 延迟队列）由独立消费者删，可靠

局限：延迟期间仍读旧值；第二次删除失败仍不一致 → 最终靠 TTL 兜底；高频更新场景考虑 binlog 方案。', '# 时序演示（应用侧逻辑，redis-cli模拟）
# 线程A更新商品：第一次删除
DEL product:1001
# (DB update 略)
# 第二次删除走ZSet延迟队列保证可靠
ZADD delay:cache_del 1704067200500 "product:1001"
# 延迟消费者到期取出并执行第二次删除
ZRANGEBYSCORE delay:cache_del -inf 1704067201000
DEL product:1001
ZREM delay:cache_del "product:1001"
# 简化版：应用内直接sleep后DEL（进程重启会丢第二次删除）', '缓存', '进阶', 17 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '延迟双删');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', 'binlog订阅同步', 'Canal驱动的缓存失效', '通过订阅 MySQL binlog 感知数据变更，驱动缓存更新，把"删缓存"从业务代码里剥离：

链路：MySQL binlog → Canal（伪装从库拉取并解析）→ MQ（Kafka/RocketMQ 削峰解耦）→ 缓存同步服务 → 删除/更新 Redis。

优势：
1. **与业务解耦**：业务只管写 DB，缓存一致性由独立链路保证
2. **可靠**：binlog 有序持久化，MQ 可重试，同步服务宕机恢复后从上次位点继续
3. **覆盖全**：ORM 直改、DBA 手工修数、批量任务改数都能感知（业务双删管不到这些）

注意点：
- 消息可能重复 → 缓存操作要**幂等**（删缓存天然幂等）
- 顺序：按主键分区到同一 MQ 分区保证顺序，防新旧乱序
- 延迟：正常毫秒级，MQ 积压时拉长，TTL 兜底
- 只订阅需要缓存的表，全量订阅量大
- 也可不删而是直接回源更新缓存（适合重建贵的场景），但要处理并发更新顺序', '', '缓存', '高级', 18 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = 'binlog订阅同步');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '分布式锁SETNX演进', '从一条命令到完整锁方案', '基于 SETNX 的分布式锁演进史，每一步都在补上一个坑：

**v1 裸 SETNX**：SETNX lock 1 成功即持有。坑：忘记 DEL 或客户端崩溃 → **死锁**。
**v2 + EXPIRE**：SETNX 成功后 EXPIRE 加过期。坑：两条命令非原子，中间崩溃仍死锁。
**v3 SET NX EX**（2.6.12+）：SET lock uuid NX EX 30 一条命令原子完成。坑：锁过期但业务没完 → 锁被别人拿走；释放时可能**误删他人锁**。
**v4 唯一值 + Lua 释放**：value 存 UUID，释放时 Lua 判断"是自己的锁才删"。
**v5 看门狗续期**：后台线程在锁快过期时自动延长（Redisson 内置），解决业务耗时不可控。
**v6 可重入/等待唤醒**：Hash 存线程标识+重入次数；订阅+信号量替代自旋。

每个版本对应一个真实事故场景，面试要能讲清"为什么上一版不行"。', '# v3：原子加锁，value为唯一标识（防误删）
SET lock:order:1001 "uuid-req-abc" NX EX 30
# 返回OK=拿到锁；nil=别人持有

# v4：Lua安全释放（判断归属再删）
redis-cli EVAL "
if redis.call(''GET'', KEYS[1]) == ARGV[1] then
  return redis.call(''DEL'', KEYS[1])
else
  return 0
end" 1 lock:order:1001 "uuid-req-abc"

# 验证互斥：另一个客户端抢锁失败
SET lock:order:1001 "uuid-req-xyz" NX EX 30
GET lock:order:1001', '分布式锁', '进阶', 19 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '分布式锁SETNX演进');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '看门狗与锁续期', '业务没完锁不能丢', '锁过期时间设多少是难题：设短了业务没执行完锁就释放（并发安全失效）；设长了故障时等待时间久。**看门狗**（Watchdog）是 Redisson 给出的答案：

工作机制：
- 加锁时不指定 leaseTime（用默认 30s），启动看门狗定时任务
- 每 **leaseTime/3（10s）** 检查一次：只要客户端还持有锁，就用 Lua 把过期时间重置回 30s
- 客户端进程宕机 → 看门狗随之死亡 → 锁最多 30s 后自然过期，不会死锁

要点：
- 只有**不显式指定 leaseTime** 才有看门狗；tryLock(10, 30, SECONDS) 指定了 30s 租期就不续期
- 看门狗解决"业务执行时间不可预估"，代价是锁可能长期持有
- 续期是异步的，极端情况（GC 停顿超过锁剩余时间）仍可能丢锁 → 强正确性场景加 DB 唯一约束/fencing token 兜底
- 锁内操作尽量幂等，锁是性能优化而非正确性保证', '', '分布式锁', '高级', 20 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '看门狗与锁续期');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '红锁RedLock争议', '多主加锁的哲学之争', 'RedLock 是 Redis 作者 antirez 提出的多节点锁算法：向 **N（通常5）个独立主节点**依次 SET NX EX，获得**多数派（≥N/2+1）**且总耗时小于锁有效期才算成功；失败则向所有节点发起释放。锁实际有效期 = TTL - 加锁耗时。

它要解决的问题：单主架构故障转移时锁丢失（主库写了锁还没同步到从库，主挂了，新主没有该锁 → 两人同时持锁）。

Martin Kleppmann（DDIA 作者）的著名批评：
1. **时钟跳变**：NTP 校时/虚拟机时钟漂移会让锁提前过期
2. **GC 停顿/网络延迟**：客户端拿到锁后 STW 10 秒，锁早过期了自己不知道
3. 效率与复杂度：5 节点运维成本高，性能反而差
4. 异步复制下"多数派"不严格等价于共识

工程共识：
- 追求**效率**（防重复任务）：单节点锁 + 看门狗足够
- 追求**正确性**（金融）：用 Zookeeper/etcd 或 DB 悲观锁/唯一索引
- RedLock 知道原理即可，生产落地极少', '', '分布式锁', '高级', 21 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '红锁RedLock争议');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', 'Redisson分布式锁', 'Java锁的Redis工业实现', 'Redisson 把 Redis 锁封装成 java.util.concurrent.locks.Lock 的体验：

```java
RLock lock = redisson.getLock("lock:order");
lock.lock();                    // 看门狗自动续期
lock.tryLock(3, 10, SECONDS);   // 等3秒，租期10秒（不续期）
lock.unlock();
```

内部实现：Hash 结构 key=锁名，field=线程标识（UUID:threadId），value=重入次数 → 天然支持**可重入**。加锁 Lua 核心逻辑：锁不存在则 HINCRBY + PEXPIRE；已持有则重入计数 +1；否则返回剩余 TTL。

未拿到锁的线程通过**订阅 + 信号量**等待唤醒而非自旋，省 CPU 与 QPS。还有公平锁、读写锁、联锁（MultiLock）等组件。', '# Redisson加锁在Redis侧的真实数据结构（可用命令观察）
HSET lock:order "9f3a2c-uuid:thread-1" 1
PEXPIRE lock:order 30000
# 同一线程重入：计数+1
HINCRBY lock:order "9f3a2c-uuid:thread-1" 1
# 观察锁状态
HGETALL lock:order
PTTL lock:order
# 解锁（Lua判断field归属后DECR，到0才DEL key）', '分布式锁', '进阶', 22 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = 'Redisson分布式锁');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', 'Spring整合Redis', '声明式集成Redis的标配', 'Spring Data Redis 提供 RedisTemplate / StringRedisTemplate 模板类。核心配置（Spring Boot 3）：

```yaml
spring:
  data:
    redis:
      host: localhost
      password: xxx
      timeout: 5s
```

必踩的坑——**序列化**：RedisTemplate 默认 JDK 序列化，存进去是二进制乱码，redis-cli 没法看。**生产必改**：
- key/hashKey：StringRedisSerializer
- value/hashValue：GenericJackson2JsonRedisSerializer

注解缓存：@Cacheable/@CacheEvict 配合 RedisCacheManager，可按 cacheName 配 TTL。Lettuce 默认单连接复用（线程安全）。', '', '客户端', '进阶', 23 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = 'Spring整合Redis');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', 'Lettuce与Jedis对比', '异步新贵与同步老牌', '| 维度 | Jedis | Lettuce |
|---|---|---|
| 模型 | 阻塞 BIO | Netty NIO，支持异步/响应式 |
| 线程安全 | 否，必须连接池 | 单连接线程安全（非阻塞命令） |
| Redis 6 RESP3 | 部分支持 | 原生支持 |
| 集群拓扑刷新 | 手动 | 自动周期刷新 |
| API | 简单直接 | 稍繁琐，Spring 默认 |

选择建议：
- Spring Boot 默认 Lettuce，一般无需换
- 小项目/脚本：Jedis 更直观
- 高并发 + 响应式（WebFlux）：Lettuce 唯一选择
- Jedis 4/5 也改进了连接池与集群支持，差距在缩小

共性坑：
- 超时分 connectTimeout 与 soTimeout，只配一个会踩坑
- 池化 maxTotal/maxIdle 按压测调，默认 8 太小
- 阻塞命令（BLPOP 等）会独占连接，Lettuce 下要单独用一条连接', '', '客户端', '进阶', 24 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = 'Lettuce与Jedis对比');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', 'Redis序列化方案', '存进去的字节谁来读', 'value 序列化直接影响可读性、体积、跨语言、Schema 演进：

| 方案 | 体积 | 可读性 | 跨语言 | 演进 |
|---|---|---|---|---|
| JDK 序列化 | 大 | 无 | 否 | 差 |
| JSON（Jackson） | 中 | 好 | 好 | 好（加字段兼容） |
| Protobuf | 小 | 无 | 好 | 好（字段编号） |
| MessagePack | 小 | 无 | 好 | 中 |
实践建议：
1. 默认 **JSON**：可读、好调试、跨语言；value 大且 QPS 高换 Protobuf/MessagePack
2. 多态类型信息用 @class 字段（GenericJackson2JsonRedisSerializer）
3. 压缩：value > 1KB 且压缩率高时 gzip 后存，CPU 换内存与带宽
4. 升级序列化方式要灰度：可双读迁移（先读新格式失败再读旧格式）', '', '客户端', '进阶', 25 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = 'Redis序列化方案');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '缓存更新策略', '四种写模式的取舍', '四种经典缓存写模式：

1. **Cache Aside**（旁路）：应用自己管缓存（读 miss 回填、写后删除），最常用
2. **Read/Write Through**：缓存层代理 DB，应用只跟缓存对话；一致性好但需自研代理层
3. **Write Behind**（异步写回）：写只进缓存，后台批量刷 DB。写性能极高，缓存宕机会丢数据；适合计数器、浏览量等允许少量丢失的场景（每 5 分钟把 Redis 计数刷到 DB）
4. **Refresh Ahead**：缓存快过期时后台异步刷新，请求永远命中，适合可预测的热点数据

业务落地组合：
- 读多写少容忍秒级延迟：Cache Aside + TTL
- 计数类：Redis 为主，Write Behind 定时落库（Redis 需开 AOF）
- 强一致写：不用缓存，或写后立刻删 + binlog 兜底

反模式：写请求里同步双写 DB 和缓存（并发下旧值可能覆盖新值）；让缓存当唯一数据源却不做持久化。', '', '缓存', '进阶', 26 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '缓存更新策略');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '热Key发现', '找到那个被挤爆的key', '热 Key（如明星离婚的微博、秒杀商品）会让单节点 CPU/带宽打满。发现手段按侵入性排序：

1. **redis-cli --hotkeys**：基于 LFU（需 maxmemory-policy 为 *-lfu），扫描报告访问频率 Top N，对在线服务有扫描开销
2. **MONITOR 采样**：短时间采样统计命令中 key 频次。MONITOR 本身有性能损耗（约降一半吞吐），线上只能秒级采样
3. **代理层统计**：Twemproxy/Predixy/自研 proxy 记录 key 访问计数，最优雅
4. **客户端埋点**：应用侧用本地缓存（Caffeine）统计热点 key 定期上报
5. **RDB 离线分析 + 业务预判**：大促前按业务名单（秒杀品）直接圈定热 key

伴随问题：热 Key 往往也是 BigKey，两者常一起治理。发现后的处理见"热Key处理"条目。', '# LFU模式下扫描热点（需4.0+且LFU策略）
redis-cli --hotkeys

# MONITOR采样3秒统计热点key（影响性能，慎用）
timeout 3 redis-cli MONITOR 2>/dev/null | awk -F''"'' ''{print $4}'' | sort | uniq -c | sort -rn | head -20

# 查看某key的访问频率（LFU模式下）
redis-cli OBJECT FREQ hot:product:1001

# 切换LFU策略（热key发现的前提）
redis-cli CONFIG SET maxmemory-policy allkeys-lfu', '性能', '高级', 27 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '热Key发现');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '热Key处理', '一个key的亿万流量怎么扛', '读热点处理（按优先级）：

1. **本地缓存**：JVM 内 Caffeine 缓存热 key，TTL 秒级。Redis 流量直接降几个数量级，配合消息广播失效（多级缓存模式）。最有效的一招
2. **Key 打散/副本**：hot:key 复制成 hot:key:1 ~ hot:key:N 分散到不同节点，读时随机选一个。代价：写要 N 份、有一致性窗口
3. **读写分离扩容**：从库加机器 + 客户端负载均衡（治标不治本，受复制延迟影响）
4. **代理层缓存**：在 proxy 做热 key 缓存

写热点处理：
1. **分片计数**：counter:1 ~ counter:100 随机写，读取时 SUM。秒杀库存分桶同理
2. 本地批量聚合后定时写（Write Behind）
3. 极高频写考虑内存聚合 + 定期落盘

治理闭环：发现（监控）→ 临时止血（本地缓存/打散）→ 长期（容量规划、业务限流降级预案）。', '', '性能', '高级', 28 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '热Key处理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '多级缓存架构', '本地缓存+Redis的组合拳', '架构：请求 → 本地缓存（Caffeine，命中即返）→ Redis → DB。

收益：
- 本地缓存扛住热 key 与超高并发读（纳秒级，无网络）
- Redis 宕机时本地缓存兜底（防雪崩）
- 减少 Redis 带宽与 QPS 压力

代价与解法——**多实例本地缓存一致性**：
1. 更新 DB 后删 Redis，同时通过 **Redis Pub/Sub**（或 MQ）广播失效消息，各实例收到后删本地缓存
2. 本地 TTL 设置很短（1~5s），不一致窗口可接受
3. 只缓存"读多改少"的数据（商品详情、配置），关键数据不走本地缓存

容量设计：
- 本地缓存设最大条目（如 10 万）+ LRU，防 OOM
- 命中率监控：本地命中 : Redis 命中 : 回源，理想 95%+ 在前两级消化

Java 参考：Caffeine + Redis + 失效广播（RedisMessageListener）；框架级方案如 JetCache。', '', '缓存', '高级', 29 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '多级缓存架构');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '令牌桶限流', '恒定速率发牌的闸门', '令牌桶：以恒定速率 r 往桶里放令牌，桶容量 c；请求来了取一个令牌，取不到就拒绝/排队。特点：平滑限速 + 允许**突发**（桶满时积攒的令牌可一次性消费）。

Redis 实现要点：
- Hash 存 tokens（当前令牌数）、last_time（上次填充时间）
- 每次请求按时间差补充令牌 → 有令牌则扣减放行，无则拒绝
- "读-补-扣"必须原子 → **Lua 脚本**

与漏桶对比：漏桶强行匀速流出，无法应对突发；令牌桶允许利用空闲期积攒的突发额度。

分布式 vs 单机：单机 Guava RateLimiter 够用就别上 Redis；网关多实例全局限流才需要 Redis 集中计数（注意 Redis 本身成为热点，可按需分桶）。', '-- token_bucket.lua
-- KEYS[1]=桶key ARGV: rate(个/秒) capacity now(毫秒) requested
local data = redis.call(''HMGET'', KEYS[1], ''tokens'', ''last_time'')
local tokens = tonumber(data[1]) or tonumber(ARGV[2])
local last_time = tonumber(data[2]) or tonumber(ARGV[3])
local rate = tonumber(ARGV[1])
local capacity = tonumber(ARGV[2])
local now = tonumber(ARGV[3])
local requested = tonumber(ARGV[4])

-- 按流逝时间补充令牌
local delta = math.max(0, now - last_time)
tokens = math.min(capacity, tokens + delta * rate / 1000)

local allowed = 0
if tokens >= requested then
  tokens = tokens - requested
  allowed = 1
end
redis.call(''HSET'', KEYS[1], ''tokens'', tokens, ''last_time'', now)
redis.call(''PEXPIRE'', KEYS[1], math.ceil(capacity / rate * 2000))
return allowed

-- 调用：每秒10个令牌、桶容量20
-- redis-cli EVAL "$(cat token_bucket.lua)" 1 rate:api:1001 10 20 1704067200123 1
-- 返回1放行，0限流', '限流', '高级', 30 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '令牌桶限流');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '滑动窗口限流', 'ZSet时间窗精准计数', '固定窗口（INCR + EXPIRE）在窗口边界有**两倍流量**问题：0.9s 和 1.1s 各来 100 请求，窗口限 100/s 却放过了 200。滑动窗口用 ZSet 存每次请求时间戳，精确统计"过去 N 秒内请求数"：

流程（Lua 原子执行）：
1. ZREMRANGEBYSCORE 删除窗口外（score < now - window）的记录
2. ZCARD 统计窗口内请求数
3. 小于上限 → ZADD 当前请求并放行；否则拒绝
4. PEXPIRE 设置 key 过期，防冷 key 残留

优点：精确、无边界突刺。
缺点：每个请求一条 ZSet 记录，**内存与请求数成正比**，高频接口慎用（可退化为分桶计数近似）。

变体：
- 滑动窗口计数器：时间分小格（1 秒 10 格）近似滑动，省内存
- 两个固定窗口加权平均（Cloudflare 方案）', '-- sliding_window.lua
-- KEYS[1]=限流key ARGV: window(毫秒) limit now member(唯一ID)
local window = tonumber(ARGV[1])
local limit = tonumber(ARGV[2])
local now = tonumber(ARGV[3])
local member = ARGV[4]

redis.call(''ZREMRANGEBYSCORE'', KEYS[1], 0, now - window)
local count = redis.call(''ZCARD'', KEYS[1])
if count < limit then
  redis.call(''ZADD'', KEYS[1], now, member)
  redis.call(''PEXPIRE'', KEYS[1], window)
  return 1
end
return 0

-- 调用：每用户每秒最多5次
-- redis-cli EVAL "$(cat sliding_window.lua)" 1 limit:user:1001 1000 5 1704067200123 "req-abc-1704067200123"', '限流', '高级', 31 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '滑动窗口限流');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '延迟队列方案对比', 'ZSet、Stream与专业MQ', '延迟任务（订单 30 分钟未支付关闭、失败重试）的方案对比：

| 方案 | 原理 | 优点 | 缺点 |
|---|---|---|---|
| ZSet 轮询 | score=执行时间戳 | 简单可靠 | 秒级延迟、需去重 |
| 键空间通知 | 订阅 expired 事件 | 无轮询 | **不可靠**：事件会丢 |
| Stream | 结合 ZSet 拼延迟 | 消费组+ACK | 需自己实现 |
| RabbitMQ TTL+DLX | 过期进死信队列 | 专业可靠 | 额外中间件 |
| RocketMQ 延迟消息 | 原生延迟等级 | 精确、吞吐高 | 额外中间件 |

Redis 内最常用 **ZSet 轮询**：ZADD score=执行时间戳；消费者定时 ZRANGEBYSCORE 取到期任务，用 ZREM 返回值判断谁抢到（返回 1 才处理），天然防重复；可靠性加强可先移入 processing 队列模拟 ACK。

时延要求毫秒级或量级巨大时上专业 MQ。', '', '消息队列', '高级', 32 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '延迟队列方案对比');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '排行榜设计', 'ZSet的千万级榜单实战', 'ZSet 做排行榜的核心操作：
- 更新分数：ZINCRBY rank 1 user:1001
- 查 Top N：ZREVRANGE rank 0 9 WITHSCORES
- 查个人排名：ZREVRANK（从 0 开始，展示 +1）
- 查前后邻居：拿到名次后 ZREVRANGE rank myrank-3 myrank+3

生产级问题与解法：
1. **同分排序**：ZSet 同分按字典序，业务要"先达到分数的排前面"→ 分数拼接时间因子：score = 积分 × 10^10 + (10^10 - 时间戳)
2. **千万级大榜**：ZADD 是 O(log n) 没问题，但大范围 ZRANGE 传输大；展示端只给 Top 100，其余查个人名次
3. **多维度榜**（日/周/总榜）：key 带周期 rank:daily:20240101，日榜设 TTL；总榜用 ZUNIONSTORE 聚合
4. **历史榜单**：过期 key 定时归档到 DB
5. **反作弊**：分数更新前校验，异常用户 ZREM', '# 积分变动
ZINCRBY rank:total 5 "user:1001"
# Top10
ZREVRANGE rank:total 0 9 WITHSCORES
# 我的名次（+1展示）
ZREVRANK rank:total "user:1001"
# 日榜带周期与TTL
ZADD rank:daily:20240101 10 "user:1001"
EXPIRE rank:daily:20240101 172800
# 合并日榜成周榜
ZUNIONSTORE rank:week:001 3 rank:daily:20240101 rank:daily:20240102 rank:daily:20240103 AGGREGATE SUM', '场景设计', '进阶', 33 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '排行榜设计');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', 'Session共享', '无状态应用的最后一块砖', '集群部署时 Session 存单机内存会导致负载均衡后登录态丢失。方案演进：

1. **Session 粘滞**（LB 按 IP/cookie 路由）：简单，但节点挂 Session 丢
2. **Session 复制**（Tomcat 集群复制）：节点多时有性能与一致性问题
3. **集中存储（Redis）**：所有应用读写同一 Redis——主流方案

Redis Session 设计：key=session:{sessionId}，value Hash 存属性；TTL=有效期（如 30 分钟），每次访问续期；序列化用 JSON。Spring Session 的 @EnableRedisHttpSession 可直接接管。

注意：
- Session 读写**每个请求**都发生，Redis 压力 = 应用 QPS，可加本地短 TTL 缓存减负
- 踢人按 userId 反查 sessionId（额外维护 session:uid:{uid} 映射）
- 多应用共享 Redis 时用不同前缀区分', '', '场景设计', '进阶', 34 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = 'Session共享');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', 'Feed流设计', '关注页的推拉结合', '微博/朋友圈 Feed 流（"我关注的人的最新动态"）是 Redis 经典战场，核心是**推（写扩散）与拉（读扩散）**的权衡：

**推模式**：发内容时写入每个粉丝的收件箱（inbox:uid）
- 读：O(1) 直接读收件箱，极快
- 写：粉丝 1 亿的明星发一条 = 写 1 亿次，写爆炸
- 适合：粉丝量小的普通用户

**拉模式**：只存发件箱（outbox:uid），读时聚合所有关注人的发件箱
- 写：O(1)
- 读：取关 N 人就读 N 个 outbox 再归并排序，读爆炸
- 适合：明星大 V

**推拉结合（工业界标配）**：普通用户走推，大 V（粉丝 > 阈值）走拉，读时合并两路结果。

Redis 结构选型：
- 收件箱：ZSet（score=时间戳）支持分页去重，ZREVRANGEBYSCORE 游标翻页
- 内容本体：String/Hash 存 content，收件箱只存 ID
- 收件箱截断：ZREMRANGEBYRANK 只留最近 1000 条，长尾走拉模式补', '', '场景设计', '高级', 35 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = 'Feed流设计');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '秒杀库存扣减', 'Redis抗住十万QPS下单', '秒杀核心矛盾：**库存有限 + 瞬时超高并发**，DB 行锁扛不住，必须把扣减前置到 Redis。

标准流程：
1. **预热**：活动前把库存加载进 Redis：SET stock:1001 100
2. **扣减（Lua 原子）**：判断库存 > 0 且用户未买过 → DECR + 记录购买人。防超卖靠原子性，防重购靠 Set 判重
3. **异步下单**：Lua 成功后发 MQ，订单服务慢慢落库；先返回用户"抢购成功排队中"
4. **回补**：支付超时/取消 → INCR 回补库存 + SREM 购买记录

要点：
- 必须用 **Lua** 把"查库存+扣减+记录"合成原子操作，否则并发下必然超卖
- 单商品库存 key 是写热点，可**库存分桶**（拆 10 个 key 各 10 件，随机扣）分散压力
- DB 兜底：订单表唯一索引（活动 ID + 用户 ID）防重 + 库存乐观锁，双保险
- 活动结束对账：Redis 扣减量 vs DB 订单量', '-- seckill.lua
-- KEYS[1]=库存key KEYS[2]=购买记录set ARGV[1]=用户ID
local stock = tonumber(redis.call(''GET'', KEYS[1]) or ''-1'')
if stock <= 0 then
  return -1  -- 售罄
end
if redis.call(''SISMEMBER'', KEYS[2], ARGV[1]) == 1 then
  return -2  -- 已购买，限购
end
redis.call(''DECR'', KEYS[1])
redis.call(''SADD'', KEYS[2], ARGV[1])
return 1     -- 成功，走MQ异步下单

-- 调用：
-- redis-cli EVAL "$(cat seckill.lua)" 2 stock:1001 buyers:1001 "user:8888"', '场景设计', '高级', 36 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '秒杀库存扣减');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', 'Redis6多线程', '网络IO多线程，执行仍单线程', 'Redis 6.0 引入多线程，但**只是网络 IO 多线程**，命令执行依然是单线程。

背景：单线程时代，瓶颈逐渐从 CPU 转到**网络读写**——读 socket、解析 RESP 协议、写响应这些系统调用很耗 CPU，尤其大 value 和万兆网卡场景。

架构：
- 主线程接受连接、读取请求（可分给 IO 线程并行读+解析）
- **命令执行仍由主线程串行完成**（保持原子性、无锁优势）
- 响应回写可分给多个 IO 线程并行

配置：
```
io-threads 4            # 线程数，不超过CPU核数，建议≤8
io-threads-do-reads yes # 读也并行（默认只并行写）
```

收益：官方数据吞吐提升约 1~2 倍（大 value 更明显）。

认知要点：
- 命令单线程执行 → Lua、事务的原子性语义不变，慢查询阻塞问题也依然存在
- 提升的是 QPS 上限，不解决单 key 热点
- 一般实例 QPS 到 10 万+ 才需要开；开了要压测验证', '', '核心原理', '高级', 37 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = 'Redis6多线程');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '性能优化清单', '从慢到快的系统排查', 'Redis 变慢的系统排查清单，按层从下到上：

**系统层**：关 THP、vm.overcommit_memory=1、关 swap；CPU 绑核；检查带宽是否被大 value 打满

**Redis 配置层**：maxmemory 合理 + 淘汰策略匹配业务；AOF everysec + no-appendfsync-on-rewrite；避免高峰期 fork（大内存 fork 阻塞）；io-threads 视核数开启

**使用层（最常见问题）**：
- 禁大 Key：拆分、压缩，集合控制规模
- 禁 O(n) 命令打大集合：HGETALL→HSCAN、SMEMBERS→SSCAN、KEYS→SCAN
- 批量走 Pipeline/MGET 减少 RTT
- 热 Key：本地缓存、打散
- Lua 脚本内禁止循环遍历大集合

**架构层**：读写分离、Cluster 分片、多级缓存；代理层限流熔断

排查工具：slowlog、--latency、--bigkeys、INFO 各指标、redis-benchmark。', '', '性能', '高级', 38 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '性能优化清单');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '监控核心指标', '盯住这几个数就够了', '生产必看的 Redis 监控指标：

**内存**：used_memory、mem_fragmentation_ratio（>1.5 告警）
**性能**：instantaneous_ops_per_sec（QPS）、input/output_kbps（带宽）
**命中**：keyspace_hits/misses → **命中率** = hits/(hits+misses)，低于 80% 要分析
**持久化**：bgsave_in_progress、latest_fork_usec（fork 耗时）
**复制**：master 与 slave 的 repl_offset 差值（复制延迟）
**键空间**：expired_keys、evicted_keys（>0 说明内存不够）

告警基线：内存 >85%、命中率 <80%、复制延迟 >1MB、fork >200ms、evicted_keys 突增。工具链：redis_exporter + Prometheus + Grafana。', '# 一次拿全
redis-cli INFO
# 关键项速查
redis-cli INFO memory | grep -E "used_memory_human|mem_fragmentation_ratio"
redis-cli INFO stats | grep -E "instantaneous_ops|keyspace_hits|keyspace_misses|evicted_keys"
redis-cli INFO replication | grep -E "connected_slaves|master_repl_offset|slave_repl_offset"
redis-cli INFO persistence | grep -E "fork|bgsave|aof"
# 实时QPS与命中（持续刷新）
redis-cli --stat
# 延迟基线
redis-cli --latency -i 1
# 内建基准压测
redis-benchmark -n 100000 -c 50 -t get,set -q', '运维', '进阶', 39 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '监控核心指标');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'framework', '集群脑裂问题', '网络分区下的双主困境', '脑裂（Split-Brain）：网络分区导致旧主库与哨兵/新主库失联，但旧主仍能服务客户端写入。分区恢复后旧主降级为从，**分区期间的写入全部丢失**（被新主数据覆盖）。

典型场景：主库与哨兵间断网但与部分客户端正常 → 哨兵 failover；分区内的客户端还在写旧主。

缓解手段：
1. **min-replicas-to-write 1 + min-replicas-max-lag 10**：主库发现正常从库不足时**拒绝写入**。分区后旧主没有从库跟上 → 拒绝写 → 写入不丢（代价是分区时不可用）
2. down-after-milliseconds 不要太短，减少误判
3. 客户端 failover 后及时刷新主库地址
4. 重要数据应用层做"写后读验证"或对账

Cluster 模式类似：分区少数派一侧在 cluster-require-full-coverage=no 时仍可读写已有槽，可能双写。

本质：异步复制 + AP 设计，脑裂丢数据无法彻底避免，只能用配置收窄窗口。', '', '高可用', '高级', 40 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'framework' AND title = '集群脑裂问题');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'code', '实战：ZSet排行榜', '直播打赏榜的完整实现', '**场景**：直播打赏榜。需求：送礼实时加分、展示 Top N、查询个人名次、同分时先打赏者排前。

**思路**：ZSet 完全匹配——ZINCRBY 原子加分、ZREVRANGE 取榜、ZREVRANK 查名次。同分先到先排：ZSet 同分默认按字典序，不满足需求，把分数编码为 `金币 × 10^13 + (10^13 - 时间戳)`，同金币时打赏越早 score 越大。

**权衡**：
- 注意 score 是 double，精度上限 2^53（约 9×10^15），编码空间要留够
- 百万级以内单 key 足够（ZADD O(log n)）；更大考虑分桶合并
- 榜单展示永远只取 Top 100，个人名次单独查，避免大范围 ZRANGE 传输
- 活动类榜单记得设 TTL', '# 送礼加分（编码时间因子：越早分数越高）
# score = 金币*10^13 + (10^13-1 - 当前秒级时间戳)
ZADD live:rank 5000999999999000 "user:A"
ZADD live:rank 3000999999998000 "user:B"
# 继续打赏：ZINCRBY 累加
ZINCRBY live:rank 10000000000000 "user:A"

# 打赏榜Top3（带分数）
ZREVRANGE live:rank 0 2 WITHSCORES
# 查个人名次与分数（名次+1展示）
ZREVRANK live:rank "user:B"
ZSCORE live:rank "user:A"

# 解码：score除以10^13取商为金币数，应用侧计算

# 活动结束后榜单过期清理
EXPIRE live:rank 86400', '排行榜', '中等', 1 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'code' AND title = '实战：ZSet排行榜');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'code', '实战：SETNX分布式锁', '从加锁到安全释放全流程', '**场景**：多实例部署的定时任务防重、同一订单防并发处理。

**思路**：标准三步——
1. 加锁：`SET key uuid NX EX 30`，一条命令原子完成互斥（NX）、防死锁（EX）、标识持有者（uuid）
2. 执行业务
3. 释放：Lua 校验归属后删除，防止"锁过期被他人获得后误删"

**要点**：
- 锁粒度尽量小（锁到订单 ID 级别，而非订单表）
- 超时时间按业务 P99 耗时 + 冗余设置
- 拿不到锁的策略要显式设计：直接失败 / 带 sleep 的自旋 / 订阅唤醒
- 主从切换瞬间可能丢锁（锁未同步到从库），效率场景够用；金融级正确性用 Redisson 看门狗 + DB 唯一约束兜底', '# 1. 加锁：原子SETNX+过期，value唯一标识
SET lock:job:daily "node-1-uuid-a1b2" NX EX 60
# 返回 OK = 抢到；nil = 已被持有，本轮跳过

# 2. 执行业务（略）

# 3. 安全释放：Lua判断持有者再删
redis-cli EVAL "
if redis.call(''GET'', KEYS[1]) == ARGV[1] then
  return redis.call(''DEL'', KEYS[1])
else
  return 0
end" 1 lock:job:daily "node-1-uuid-a1b2"
# 返回1=释放成功

# 验证误删保护：其他节点尝试释放不属于自己的锁
redis-cli EVAL "
if redis.call(''GET'', KEYS[1]) == ARGV[1] then
  return redis.call(''DEL'', KEYS[1])
else
  return 0
end" 1 lock:job:daily "node-2-uuid-c3d4"
# 返回0，锁未被误删', '分布式锁', '中等', 2 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'code' AND title = '实战：SETNX分布式锁');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'code', '实战：Stream消息队列', '消费组+ACK的可靠队列', '**场景**：订单事件（创建/支付/取消）异步通知下游（积分、物流、短信），要求不丢消息、可重试、多消费者分担。

**思路**：Stream 消费组模式——XADD 生产、XGROUP CREATE 建组、XREADGROUP 组内抢占消费（> 表示只拿新消息）、处理成功 XACK。宕机未 ACK 的消息留在 PEL（待处理队列），用 XAUTOCLAIM 把超时消息转移给其他消费者重试。

**权衡**：
- 比 Kafka 轻量（无独立集群），但吞吐与生态弱
- Stream 是单 key，集群下吞吐受单节点限制
- 消息量大时 MAXLEN 限长防内存膨胀
- 需要严格顺序时单消费者；任务体只放 ID，内容存 DB', '# 生产者：订单事件入流（MAXLEN防止内存膨胀）
XADD stream:order * type "created" order_id 1001 amount 99.5
XADD stream:order MAXLEN ~ 100000 * type "paid" order_id 1001

# 消费者组初始化（0表示从头读，$只读新消息）
XGROUP CREATE stream:order g_pay 0 MKSTREAM

# 消费者A：抢3条新消息，阻塞2秒
XREADGROUP GROUP g_pay consumer-a COUNT 3 BLOCK 2000 STREAMS stream:order >

# 处理成功后确认
XACK stream:order g_pay 1704067200000-0

# 查看待处理（未ACK）消息
XPENDING stream:order g_pay

# 把超时60秒未确认的消息转移给消费者B重试
XAUTOCLAIM stream:order g_pay consumer-b 60000 0

# 兜底修剪
XTRIM stream:order MAXLEN ~ 100000', '消息队列', '中等', 3 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'code' AND title = '实战：Stream消息队列');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'code', '实战：Bitmap签到', '每天一个bit的签到系统', '**场景**：App 每日签到，统计连续签到天数、月签到天数，用户量千万级。

**思路**：key = sign:{uid}:{yyyyMM}，offset = 当月第几天 - 1，SETBIT 置 1。BITCOUNT 统计月天数，GETBIT 查某天。连续签到由应用侧从今天往前逐日 GETBIT，遇 0 停止。

**权衡**：
- Bitmap 是最省内存的方案：每用户每月仅 4 字节（31bit）+ key 开销，对比 Hash 存日期列表省 10 倍+
- key 要加 TTL（如 400 天）防历史数据堆积
- 需要"补签"时直接对历史 offset SETBIT 即可
- 奖励逻辑（连续 7 天发奖）放应用侧，Redis 只存状态', '# 用户10086在2024年1月签到：offset=日期-1
SETBIT sign:10086:202401 0 1
SETBIT sign:10086:202401 1 1
SETBIT sign:10086:202401 4 1

# 查询1月2日是否签到
GETBIT sign:10086:202401 1

# 1月累计签到天数
BITCOUNT sign:10086:202401

# 连续签到（应用侧从今天往前逐日GETBIT，遇0停止）
GETBIT sign:10086:202401 4
GETBIT sign:10086:202401 3

# 历史签到key加TTL（保留400天）
EXPIRE sign:10086:202401 34560000

# 看内存占用（一个月仅几字节+key开销）
MEMORY USAGE sign:10086:202401', '位图', '简单', 4 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'code' AND title = '实战：Bitmap签到');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'code', '实战：GEO附近的人', '3公里内的TA在哪里', '**场景**：社交 App"附近的人"，按距离排序展示 3km 内用户。

**思路**：GEOADD 上报位置（应用侧节流：位移 > 500m 或间隔 > 1 分钟才更新），GEOSEARCH FROMMEMBER + BYRADIUS 查询。底层是 ZSet + GeoHash，查询实际是先框选九宫格 score 范围再精排距离。

**权衡**：
- 用户量千万级时单 key GEO 查询仍在毫秒级，但务必 COUNT 限制返回数
- 位置高频更新（每秒）会打爆单 key 写入——应用层节流或分城市分 key
- GEO 适合"读多写少、范围不大"的场景
- 经纬度顺序易错：Redis 经度在前；第三方坐标系先转 WGS84', '# 用户上报位置（经度在前，应用侧节流：位移>500m才更新）
GEOADD geo:nearby 116.397128 39.916527 "user:1001"
GEOADD geo:nearby 116.404 39.915 "user:1002"
GEOADD geo:nearby 121.4737 31.2304 "user:1003"

# 以user:1001为中心找3km内的人，按距离升序，带距离
GEOSEARCH geo:nearby FROMMEMBER "user:1001" BYRADIUS 3 km ASC COUNT 20 WITHDIST

# 按任意坐标搜（未登录用户）
GEOSEARCH geo:nearby FROMLONLAT 116.40 39.92 BYBOX 5 5 km ASC COUNT 20 WITHDIST WITHCOORD

# 两人距离
GEODIST geo:nearby "user:1001" "user:1002" km

# 下线删除（GEO就是ZSet）
ZREM geo:nearby "user:1003"', '地理位置', '简单', 5 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'code' AND title = '实战：GEO附近的人');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'code', '实战：HLL统计UV', '12KB搞定亿级去重计数', '**场景**：统计网站每日 UV、活动页独立访客，只要数字不要明细。

**思路**：PFADD 记录访客 ID，PFCOUNT 取估算值，PFMERGE 合并多日。固定约 12KB 内存抗 2^64 基数，误差 0.81%。

**权衡**：
- 对比 Set：Set 精确但要存所有 ID（1 亿 ID 数 GB 内存）
- 对比 Bitmap：Bitmap 要求 ID 是连续整数，HLL 接受任意字符串
- HLL 不能取明细、不能求交集（"共同触达"算不了）
- 混合方案：需要精确的小基数（<10 万）用 Set，大基数用 HLL
- 误差意味着对账场景禁用', '# 记录访客（同一用户重复访问不影响基数）
PFADD uv:20240101 "user:1001" "user:1002"
PFADD uv:20240101 "user:1001"

# 当日UV估算
PFCOUNT uv:20240101

# 多日合并
PFADD uv:20240102 "user:1003" "user:1004"
PFMERGE uv:2024w01 uv:20240101 uv:20240102
PFCOUNT uv:2024w01

# 固定约12KB内存，与基数无关
MEMORY USAGE uv:20240101', '基数统计', '简单', 6 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'code' AND title = '实战：HLL统计UV');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'code', '实战：ZSet延迟队列', '订单30分钟未支付自动关闭', '**场景**：订单 30 分钟未支付自动关单；消息发送失败 1 分钟后重试。

**思路**：ZADD 时 score = 执行时间戳（毫秒），value = 任务 ID。消费者循环：ZRANGEBYSCORE 取 score ≤ now 的任务 → ZREM 抢占（返回 1 才处理，天然解决多消费者重复消费）→ 执行任务。轮询间隔即延迟精度，秒级够用。

**权衡**：
- 比 RabbitMQ 延迟消息 / RocketMQ 轻量，无额外中间件
- 精度受轮询间隔限制，做不到毫秒级
- 任务体只放 ID，内容存 DB/Hash
- 可靠性要求高时加 processing 队列模拟 ACK
- 键空间通知方案看似省事但不可靠（事件会丢），别用于交易场景', '# 生产者：30分钟后关单，score=执行时间戳(毫秒)
ZADD delay:order_close 1704069000000 "order:1001"
ZADD delay:order_close 1704069060000 "order:1002"

# 消费者循环（应用侧每秒跑一次）：
# 1. 取到期任务
ZRANGEBYSCORE delay:order_close -inf 1704069000500 LIMIT 0 100

# 2. 抢占：ZREM返回1才真正处理（多消费者防重复）
ZREM delay:order_close "order:1001"
# 返回1 → 执行关单；返回0 → 已被其他消费者抢走

# 3. 可靠性增强：抢到后先放processing，处理完再删（模拟ACK）
ZADD processing:order_close 1704069000600 "order:1001"
# ...处理成功...
ZREM processing:order_close "order:1001"
# 定时巡检processing中超时任务重新入队

# 查看队列积压
ZCARD delay:order_close', '延迟队列', '中等', 7 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'code' AND title = '实战：ZSet延迟队列');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'code', '实战：Lua限流器', '滑动窗口精准限流', '**场景**：开放平台 API 每用户每秒限 10 次；防刷单接口防刷。

**思路**：滑动窗口——ZSet 存请求时间戳，Lua 原子完成"清旧数据 → 计数 → 判断 → 写入"。固定窗口（INCR+EXPIRE）实现更简单，但窗口边界会放过 2 倍流量；令牌桶适合需要突发额度的场景。

**权衡**：
- ZSet 滑动窗口内存与 QPS 成正比，高频接口（>1k QPS/用户）改分桶计数近似
- 限流粒度（用户/IP/接口）决定 key 设计
- Redis 限流是多实例共享的全局限制，单机限流用 Guava 更省 RTT
- member 要唯一（时间戳+随机数），否则同毫秒请求被 ZADD 去重导致计数偏少
- 返回值建议带剩余额度与重置时间，方便客户端退避', '-- sliding_window.lua：ZSet滑动窗口限流
-- KEYS[1]=限流key ARGV: window(毫秒) limit now member(唯一ID)
local window = tonumber(ARGV[1])
local limit = tonumber(ARGV[2])
local now = tonumber(ARGV[3])
local member = ARGV[4]

-- 1. 清除窗口外旧记录
redis.call(''ZREMRANGEBYSCORE'', KEYS[1], 0, now - window)
-- 2. 统计窗口内请求数
local count = redis.call(''ZCARD'', KEYS[1])
if count < limit then
  -- 3. 放行：记录本次请求
  redis.call(''ZADD'', KEYS[1], now, member)
  redis.call(''PEXPIRE'', KEYS[1], window)
  return 1
end
return 0

-- 调用：用户1001每秒最多5次
-- redis-cli EVAL "$(cat sliding_window.lua)" 1 limit:user:1001 1000 5 1704067200123 "req-abc-1704067200123"
-- 返回1放行，0触发限流', '限流', '中等', 8 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'code' AND title = '实战：Lua限流器');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'code', '实战：Set共同好友', 'SINTER算出你们的交集', '**场景**：社交应用"你可能认识的人"、共同关注、共同粉丝。

**思路**：关注关系用 Set 存：follow:{uid} = 我关注的人集合。共同好友 = SINTER 两个集合；互关判断 = 双向 SISMEMBER；推荐数用 SINTERCARD（7.0+，不用拉全量）。

**权衡**：
- SINTER 复杂度 O(N×M)，好友数大（万级）时直接在线算会阻塞——控制集合规模或异步算好缓存结果
- SINTERSTORE 把结果存成新 Set 复用，配短 TTL
- 规模更大的社交图谱应上图数据库，Redis 只扛热点查询
- 新关注关系变更时记得失效缓存的共同好友结果', '# 关注关系：我关注的人
SADD follow:1001 u1002 u1003 u1004 u1005
SADD follow:1002 u1003 u1004 u1006

# 共同关注
SINTER follow:1001 follow:1002

# 共同关注数（7.0+，不用拉全量）
SINTERCARD 2 follow:1001 follow:1002

# 是否互关：我关注他 且 他关注我
SISMEMBER follow:1001 u1002
SISMEMBER follow:1002 u1001

# 结果缓存复用（好友列表大时先算好）
SINTERSTORE mutual:1001:1002 follow:1001 follow:1002
EXPIRE mutual:1001:1002 3600

# 大集合分页展示
SSCAN follow:1001 0 COUNT 20', '社交', '简单', 9 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'code' AND title = '实战：Set共同好友');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'code', '实战：Hash购物车', '字段级原子改数量', '**场景**：电商购物车：加商品、改数量、删商品、查总价、选中结算。

**思路**：Hash 天然匹配——key=cart:{uid}，field=商品 ID，value=数量（或 JSON 存数量+选中状态）。加购 HINCRBY，改数量 HSET，删除 HDEL，遍历 HGETALL（购物车商品数有限，安全）。

**权衡**：
- 对比 String 存整个 JSON：Hash 支持字段级原子修改，不用读-改-写整个 JSON，并发加购不丢数据
- 对比 List：List 改数量要遍历，O(n)
- 价格不入购物车（防篡改 + 价格实时变动），结算时按商品 ID 回查价格服务
- 未登录购物车存客户端，登录后合并（数量累加）', '# 加购：数量原子+1
HINCRBY cart:10086 sku:2001 1
HINCRBY cart:10086 sku:2001 2

# 改数量
HSET cart:10086 sku:2002 5

# 删除某商品
HDEL cart:10086 sku:2002

# 查看整个购物车
HGETALL cart:10086

# 商品种类数
HLEN cart:10086

# 结算后清空
DEL cart:10086

# 购物车给超长TTL（用户可能隔天回来），登录合并时HSET累加
EXPIRE cart:10086 2592000', '电商', '简单', 10 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'code' AND title = '实战：Hash购物车');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'code', '实战：秒杀库存', 'Lua原子扣减防超卖', '**场景**：限量 100 件的秒杀，10 万人同时抢，要求不超卖、不重购、DB 不崩。

**思路**：库存前置 Redis + Lua 原子扣减（查库存、判重、扣减、记录四步合一），成功后 MQ 异步建单。**Lua 是灵魂**——四步分开执行在并发下必然超卖。

**权衡与兜底**：
- 单 key 是写热点：10 万 QPS 以上做库存分桶（stock:1~10 各 10 件，随机选桶扣，空桶换桶）
- DB 层双保险：订单表唯一索引（activity_id+user_id）防重 + 库存乐观锁
- Redis 宕机降级：直接走 DB 限流扣减或熔断
- 结束对账：Redis 扣减数 vs DB 订单数
- 支付超时回补：INCR 库存 + SREM 购买记录', '-- seckill.lua：查库存+判重+扣减+记录，原子完成
-- KEYS[1]=库存key KEYS[2]=已购用户Set ARGV[1]=用户ID
local stock = tonumber(redis.call(''GET'', KEYS[1]) or ''-1'')
if stock <= 0 then
  return -1  -- 售罄
end
if redis.call(''SISMEMBER'', KEYS[2], ARGV[1]) == 1 then
  return -2  -- 已购买，限购
end
redis.call(''DECR'', KEYS[1])
redis.call(''SADD'', KEYS[2], ARGV[1])
return 1     -- 成功，走MQ异步下单

-- 活动前预热库存
-- redis-cli SET stock:activity:1001 100
-- 请求时执行（1成功 / -1售罄 / -2重复）
-- redis-cli EVAL "$(cat seckill.lua)" 2 stock:activity:1001 buyers:activity:1001 "user:8888"
-- 支付超时回补
-- redis-cli INCR stock:activity:1001
-- redis-cli SREM buyers:activity:1001 "user:8888"
-- 对账
-- redis-cli GET stock:activity:1001
-- redis-cli SCARD buyers:activity:1001', '秒杀', '困难', 11 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'code' AND title = '实战：秒杀库存');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'code', '实战：布隆过滤器', '拦截不存在的商品ID', '**场景**：防缓存穿透——爬虫用随机 ID 请求不存在的商品，请求全打到 DB。

**思路**：全量商品 ID 预热进布隆过滤器；请求先 BF.EXISTS——返回 0（一定不存在）直接 404，返回 1（可能存在）走正常缓存+DB 流程。误判（不存在判成存在）只会让少量请求穿透到 DB 并缓存空值，可接受。

**权衡**：
- RedisBloom 模块最省心（BF.RESERVE/BF.ADD/BF.MADD），云厂商实例大多支持
- 无模块时用 Lua + SETBIT 自实现（面试常考，生产建议用模块）
- 新增商品要同步 BF.ADD（binlog 订阅或双写）
- 布隆不支持删除，商品下架容忍误判或定期重建
- 误判率与内存权衡：1 亿数据 1% 误判约 120MB', '# 优先用RedisBloom模块（需服务端加载）
BF.RESERVE bf:goods 0.01 100000000
# 全量商品ID预热
BF.MADD bf:goods 1001 1002 1003
# 请求前置校验：0=一定不存在直接拦截
BF.EXISTS bf:goods 999999
BF.EXISTS bf:goods 1001

# 无模块时Lua自实现（演示原理）
redis-cli EVAL "
local key = KEYS[1]
local size = tonumber(ARGV[2])
local h = redis.sha1hex(ARGV[1])
local h1 = tonumber(string.sub(h, 1, 8), 16) % size
local h2 = tonumber(string.sub(h, 9, 16), 16) % size
local h3 = tonumber(string.sub(h, 17, 24), 16) % size
if redis.call(''GETBIT'', key, h1) == 1
   and redis.call(''GETBIT'', key, h2) == 1
   and redis.call(''GETBIT'', key, h3) == 1 then
  return 1
end
redis.call(''SETBIT'', key, h1, 1)
redis.call(''SETBIT'', key, h2, 1)
redis.call(''SETBIT'', key, h3, 1)
return 0
" 1 bloom:goods "goods:1001" 10000000
# 返回0=之前不存在（已加入）；返回1=可能存在', '缓存穿透', '中等', 12 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'code' AND title = '实战：布隆过滤器');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'code', '实战：点赞与计数', 'Set判重加Write Behind', '**场景**：文章点赞/取消赞、点赞数展示、判断是否已赞，高 QPS。

**思路**：双结构配合——Set like:{articleId} 存点赞用户（判重 + SCARD 统计人数），判断是否赞过 SISMEMBER。计数展示可直接 SCARD（O(1)），或另用 INCR 计数 + 定期落库（Write Behind）。

**权衡**：
- SCARD 方案比 INCR 多存了明细，但支持"谁赞过"列表，更通用
- 只要计数不要明细用 INCR/DECR 更省内存
- 大 V 文章点赞集合可能百万级——SISMEMBER 依然 O(1)，但禁止 SMEMBERS 拉全量，分页用 SSCAN
- 计数落库用定时任务同步 DB，容忍秒级延迟；Redis 需开 AOF 防丢', '# 点赞（返回1=首次点赞，0=已赞过）
SADD like:article:5001 "user:1001"

# 取消点赞
SREM like:article:5001 "user:1001"

# 是否已赞
SISMEMBER like:article:5001 "user:1001"

# 点赞总数 O(1)
SCARD like:article:5001

# 只要计数不要明细的轻量方案
INCR count:article:5001
DECR count:article:5001

# 定时把Redis计数落库（Write Behind，应用每5分钟执行）
GET count:article:5001
# UPDATE article SET likes=? WHERE id=5001，无需删除继续累加

# 谁赞过（分页遍历，禁止SMEMBERS大集合）
SSCAN like:article:5001 0 COUNT 20', '社交', '简单', 13 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'code' AND title = '实战：点赞与计数');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'code', '实战：在线状态', 'Bitmap与ZSet心跳两案', '**场景**：IM/游戏显示好友在线状态，统计当前在线人数，亿级用户。

**思路**：
- 方案 A（Bitmap）：用户 ID 映射为 offset（要求 ID 连续），SETBIT 上线/下线，BITCOUNT 得在线总数
- 方案 B（ZSet 心跳）：score=最后心跳时间，客户端 30s 心跳续期，"在线" = 最近 60 秒内有心跳，定时清理过期成员

**权衡**：
- Bitmap 内存最省（1 亿用户 12MB），但要求 ID 连续——ID 有洞就浪费空间（最大 ID 决定内存）
- ID 不连续用 Set（SADD/SREM/SISMEMBER）或 ZSet，支持任意 ID 但要存完整成员
- ZSet 心跳方案最准确：能区分"在线"与"掉线未登出"，还能拉在线列表
- 批量查好友状态用 Pipeline 打包 GETBIT/SISMEMBER', '# 方案A：Bitmap（要求用户ID是连续整数，offset=用户ID）
SETBIT online:now 1001 1
SETBIT online:now 1002 1
# 下线
SETBIT online:now 1001 0
# 当前在线总数
BITCOUNT online:now
# 批量查好友状态（Pipeline打包）
GETBIT online:now 1002
GETBIT online:now 1003

# 方案B：ZSet心跳（ID任意，score=最后心跳时间）
ZADD online:hb 1704067200 "user:1001"
# 每30秒心跳续期
ZADD online:hb 1704067230 "user:1001"
# 在线=最近60秒内有心跳
ZCOUNT online:hb 1704067170 1704067230
ZREVRANGEBYSCORE online:hb 1704067230 1704067170 LIMIT 0 50
# 定时清理过期成员
ZREMRANGEBYSCORE online:hb -inf 1704067140', '在线状态', '中等', 14 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'code' AND title = '实战：在线状态');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'code', '实战：订单号生成器', 'INCR发号趋势递增', '**场景**：分布式环境生成全局唯一、趋势递增、可读性强的订单号。

**思路**：经典公式 `时间戳 + 业务位 + Redis INCR 序列`。如 20240101123000（14 位时间）+ 6 位序列（INCR 取号，按天重置）。INCR 原子性保证不重复，多业务线用不同前缀隔离。

**权衡**：
- 对比 UUID（无序、太长、索引性能差）和雪花算法（依赖时钟、无 Redis 依赖）：INCR 方案简单、有序、带业务含义
- 引入 Redis 依赖（Redis 挂了发不出号）——关键业务要有降级（本地雪花兜底）
- 序列 key 按天 seq:20240101 + TTL 2 天自动清理
- 峰值 QPS 就是 INCR 的 QPS，单 key INCR 轻松 10 万+；更高可 INCRBY 批量取号段', '# 序列key按天隔离，INCR原子发号
INCR seq:order:20240101
# 返回 1,2,3...

# 应用拼接：14位时间戳+6位序列
# 20240101123000 + 000001 → 20240101123000000001

# 序列key设TTL自动清理（2天）
EXPIRE seq:order:20240101 172800

# 批量预取号段减少Redis往返（应用一次取100个号本地发）
INCRBY seq:order:20240101 100
# 返回100表示已发到100，本实例可用号段1~100

# 高可用兜底：Redis不可用时应用切换本地雪花算法', '发号器', '简单', 15 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'code' AND title = '实战：订单号生成器');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'code', '实战：短信验证码', 'TTL+计数器的防刷设计', '**场景**：登录验证码：5 分钟有效、1 分钟重发间隔、错误 5 次作废、防短信轰炸。

**思路**：三条 key——sms:code:{phone} 存验证码（TTL 300s）；sms:interval:{phone} 重发间隔锁（SET NX EX 60，存在则拒绝发送）；sms:err:{phone} 错误计数（INCR，≥5 删除验证码强制重发）。校验成功立即 DEL 验证码防复用。

**权衡**：
- 全用 String + TTL 即可，无需复杂结构
- 6 位数字仅百万空间，错误次数限制是底线
- 发送频率还要按 IP + 全局通道双重限流（防轰炸刷爆通道费）
- 验证码不落明文日志
- Redis 宕机降级策略：直接拒绝发送比放行安全', '# 生成验证码（TTL 5分钟）
SET sms:code:13800001111 "836291" EX 300

# 重发间隔锁（60秒内拒绝重发）
SET sms:interval:13800001111 1 NX EX 60
# 返回nil说明1分钟内已发过，拒绝

# 校验：先查错误次数
GET sms:err:13800001111
# 比对验证码（应用侧）
GET sms:code:13800001111
# 输错一次计数+1
INCR sms:err:13800001111
# 错误达5次作废验证码
DEL sms:code:13800001111

# 校验成功立即删除，防复用
DEL sms:code:13800001111
DEL sms:err:13800001111

# 通道级限流：同IP每小时最多10条
INCR sms:ip:203.0.113.5
EXPIRE sms:ip:203.0.113.5 3600', '安全', '简单', 16 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'code' AND title = '实战：短信验证码');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'code', '实战：List可靠队列', 'BRPOPLPUSH防任务丢失', '**场景**：轻量任务队列：异步发邮件/生成报表，要求任务不丢、消费者宕机能恢复。

**思路**：双 List 模式——生产 LPUSH 到 queue；消费者用 BRPOPLPUSH queue processing 5（6.2+ 用 BLMOVE）**原子地**把任务从 queue 移到 processing 并开始处理；处理成功 LREM 删除 processing 中的任务；消费者宕机后，定时任务把 processing 里超时的任务 RPOPLPUSH 回 queue。

**权衡**：
- 比裸 BLPOP 可靠（裸模式取出即删，处理中宕机任务丢失）
- 比 Stream 简单但无消费组/ACK 语义，重试与超时管理要自己写
- 单机吞吐够（万级 QPS）
- 任务处理要幂等（宕机恢复会重复投递）
- 需要多消费者组语义直接上 Stream', '# 生产者投递任务
LPUSH task:email ''{"to":"a@b.com","tpl":"welcome"}''

# 消费者：原子取出并移入processing（6.2+推荐BLMOVE）
BRPOPLPUSH task:email task:email:processing 5
# 等价新语法
BLMOVE task:email task:email:processing RIGHT LEFT 5

# 处理成功后从processing移除（LREM按值删除）
LREM task:email:processing 1 ''{"to":"a@b.com","tpl":"welcome"}''

# 消费者宕机恢复：定时任务把processing中的任务挪回队列
RPOPLPUSH task:email:processing task:email

# 监控积压
LLEN task:email
LLEN task:email:processing', '消息队列', '中等', 17 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'code' AND title = '实战：List可靠队列');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'code', '实战：抽奖活动', 'SPOP保证不重复中奖', '**场景**：年会抽奖：参与池、按奖项分层抽取、中奖不重复、防刷（每人一次）。

**思路**：参与 SADD 参与池（Set 天然去重，重复参与返回 0）。抽取：SPOP（弹出即移除，保证不重复中奖）；分层奖项每轮 SPOP N 个。中奖名单 SADD 到 winner 集合 + 详情写 Hash。

**权衡**：
- SPOP 是原子的，多终端同时抽不会重复
- 参与人数大时 SPOP/SRANDMEMBER 依然高效
- 需要"按权重中奖"（消费多的中奖率高）改用 ZSet——score 存权重，随机分数段命中
- 防刷在 SADD 前校验资格（黑名单 Set + 业务资格判断）
- SRANDMEMBER 不移除元素，适合"抽多次安慰奖"场景', '# 报名参与（Set天然去重，重复报名返回0）
SADD lottery:2024 "user:1001"
SADD lottery:2024 "user:1002"
SADD lottery:2024 "user:1003"

# 一等奖：弹出1人（弹出即移除，不会重复中奖）
SPOP lottery:2024 1

# 二等奖：再弹3人
SPOP lottery:2024 3

# 安慰奖：随机展示但不移除
SRANDMEMBER lottery:2024 5

# 中奖记录（Hash存详情）
HSET winner:2024 "user:1001" ''{"prize":"一等奖","time":1704067200}''

# 参与人数
SCARD lottery:2024', '活动', '简单', 18 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'code' AND title = '实战：抽奖活动');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'code', '实战：热搜榜', '小时分key加时间衰减', '**场景**：搜索热词榜：实时 Top 50、防刷、平滑波动。

**思路**：基础版——用户搜索 ZINCRBY hot:search 1 keyword，取榜 ZREVRANGE 0 49。生产版要考虑：
1. **时间衰减**（热搜要"最近热"而非"历史总量热"）：小时级分 key hot:search:2024010113 + 定时 ZUNIONSTORE 聚合最近 N 小时
2. **防刷**：同用户同词 10 分钟内只计一次（Set 判重 searched:{uid} 短 TTL）
3. **敏感词过滤**在入榜前做

**权衡**：
- 实时性与成本：每次搜索都 ZINCRBY 简单但词频波动剧烈；聚合窗口平滑但要维护多个 key
- WITHSCORES 展示热度值
- 榜单变更用 Pub/Sub 通知前端刷新', '# 用户搜索：同用户同词10分钟只计一次（Set判重）
SADD searched:10086 "iphone15"
# 返回1才计分（应用侧判断）
ZINCRBY hot:search:2024010113 1 "iphone15"

# 小时key设TTL（保留2天）
EXPIRE hot:search:2024010113 172800

# 聚合最近3小时成实时榜
ZUNIONSTORE hot:search:realtime 3 hot:search:2024010111 hot:search:2024010112 hot:search:2024010113 AGGREGATE SUM

# Top50热词
ZREVRANGE hot:search:realtime 0 49 WITHSCORES

# 实时榜TTL（下次聚合覆盖）
EXPIRE hot:search:realtime 3600', '排行榜', '中等', 19 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'code' AND title = '实战：热搜榜');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'redis', 'code', '实战：会话登录态', 'Token加TTL的单点登录', '**场景**：前后端分离 + 多实例部署，登录态共享与单点登录（一处登录踢掉其他端）。

**思路**：Token 方案——登录成功生成 token（UUID），SET session:{token} {用户信息} EX 86400，网关/拦截器每次请求 GET 校验并续期。单点登录：额外维护 uid:token:{userId} → 新登录时先取旧 token 删除，再写新映射。

**权衡**：
- 对比 JWT：Redis Session 可控性强（随时踢人、改权限立即生效），JWT 无状态免存储但无法主动失效
- 续期策略：每次访问续期（活跃用户不掉线）或固定过期（强制重新登录），安全要求高的选后者
- Session 数据别放大对象，存 userId 关联查询
- GETEX 一条命令完成"读+续期"（6.2+）', '# 登录成功：签发token，存会话
SET session:tok-a1b2c3 ''{"uid":10086,"device":"ios"}'' EX 86400
# 单点登录映射：记录用户当前token
SET uid:token:10086 "tok-a1b2c3" EX 86400

# 新设备登录：踢掉旧token
GET uid:token:10086
DEL session:tok-a1b2c3
SET session:tok-d4e5f6 ''{"uid":10086,"device":"android"}'' EX 86400
SET uid:token:10086 "tok-d4e5f6" EX 86400

# 每次请求校验+续期（滑动过期，6.2+一条命令）
GETEX session:tok-d4e5f6 EX 86400

# 登出
DEL session:tok-d4e5f6
DEL uid:token:10086', '会话', '简单', 20 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'redis' AND category = 'code' AND title = '实战：会话登录态');
