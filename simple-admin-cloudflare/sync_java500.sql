INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'JVM、JRE 与 JDK 的区别', '虚拟机、运行环境、开发工具三层关系', 'JVM（Java 虚拟机）是执行字节码的虚拟计算机，负责类加载、内存管理和解释/JIT 执行，是 Java 跨平台的核心。

JRE = JVM + 核心类库（java.lang、java.util 等），是运行 Java 程序的最小环境；JDK = JRE + 开发工具（javac 编译器、jdb 调试器、jconsole、jstack 等），开发必备。

JDK 11 起官方不再单独发布 JRE，可用 jlink 工具按需裁剪出定制运行时镜像，部署体积更小。', '', '入门', '', 9 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'JVM、JRE 与 JDK 的区别');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '字节码与跨平台原理', '一次编译到处运行的底层逻辑', 'javac 把 .java 源文件编译为 .class 字节码，字节码是 JVM 的指令集，而不是任何具体 CPU 的机器码。

JVM 在运行时把字节码翻译成当前平台的机器指令执行，所以同一份 .class 可以在 Windows、Linux、macOS 上直接运行，这就是「一次编译，到处运行」。

字节码可以用 javap -c Main.class 反汇编查看。class 文件以魔数 0xCAFEBABE 开头，包含常量池、方法表、属性表等结构。', '', '入门', '', 10 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '字节码与跨平台原理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'javac 与 java 命令', '编译运行命令与常用参数', 'javac Main.java 编译生成 Main.class；java Main 启动 JVM、加载类并调用 main 方法，注意类名不带 .class 后缀。

常用参数：java -cp 指定类路径，-version 查看版本，-Xmx512m 设置最大堆内存，-Xss 设置线程栈大小，-ea 开启断言。

Java 11 起支持 java Main.java 直接运行单文件源码，内部先内存编译再执行，写小工具脚本很方便。', '', '入门', '', 11 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'javac 与 java 命令');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'JIT 即时编译', '热点代码如何被编译成本地机器码', 'HotSpot 虚拟机先由解释器逐条执行字节码，同时统计调用次数；对热点代码（频繁调用的方法、热点循环）由 C1/C2 编译器编译成本地机器码缓存，之后直接执行，性能接近原生。

可用 -XX:+PrintCompilation 观察编译过程；-Xint 强制纯解释模式（极慢），-Xcomp 让方法尽早编译。方法内联、逃逸分析、标量替换是 JIT 的重要优化手段。', '', '进阶', '', 12 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'JIT 即时编译');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '类加载器与双亲委派', '三层加载器与委托模型', '类加载由三层 ClassLoader 协作：Bootstrap 加载核心类库（java.lang 等），Platform/Extension 加载扩展类，Application 加载 classpath 下的应用类。

双亲委派模型：收到加载请求先委托父加载器尝试，父加载不了自己才加载。这样保证 java.lang.String 等核心类不会被应用中的同名类篡改。

String.class.getClassLoader() 返回 null，代表它由 Bootstrap 类加载器（用 C++ 实现）加载。', '', '进阶', '', 13 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '类加载器与双亲委派');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'main 方法签名详解', 'public static void 一个都不能少', 'public static void main(String[] args) 四要素各有含义：public 让 JVM 能从类外调用；static 使入口无需实例化；void 表示无返回（写别的返回类型编译能过，但 JVM 找不到入口）；String[] args 接收命令行参数。

main 可以被重载（如 main(int n)），但 JVM 启动时只认标准签名。参数也可写成 String... args。Java 25 还预览了简化入口（无参实例方法 void main()），但标准签名仍是面试与工程的基准。', 'class Main {
    public static void main(String[] args) {
        System.out.println("参数个数: " + args.length);
        for (int i = 0; i < args.length; i++) {
            System.out.println("args[" + i + "] = " + args[i]);
        }
        // 不带参数直接运行时输出: 参数个数: 0
    }
}', '入门', '', 14 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'main 方法签名详解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '标识符命名规则', '合法标识符与命名约定', '标识符由字母、数字、下划线、$ 组成，不能以数字开头，不能与关键字同名，区分大小写。长度没有限制。

行业约定：类名用 UpperCamelCase（如 UserService），方法与变量用 lowerCamelCase（如 userName），常量全大写下划线分隔（MAX_SIZE），包名全小写。

中文可以做标识符（合法但不推荐）；$ 主要用于编译器生成的内部类名（如 Outer$Inner），业务代码应避免使用。', '', '入门', '', 15 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '标识符命名规则');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '关键字与保留字', 'class、const、var 的身份辨析', 'Java 有 50 余个关键字，如 class、static、final、if、else、try。true、false、null 是字面量而不是关键字，但同样不能用作标识符。

const 和 goto 是保留字：语言规范保留了它们但当前版本未使用。

var、record、sealed、yield、permits 是「受限标识符/上下文关键字」：只在特定语法位置充当关键字，理论上仍可用作变量名，但强烈不建议，会严重损害可读性。', '', '入门', '', 16 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '关键字与保留字');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '八种基本类型速览', 'byte 到 boolean 的范围与默认值', '八种基本类型：byte（1 字节，-128~127）、short（2 字节）、int（4 字节）、long（8 字节）、float（4 字节）、double（8 字节）、char（2 字节，无符号 0~65535）、boolean（只有 true/false，JVM 未规定其精确大小）。

成员变量有默认值：数值为 0、boolean 为 false、char 为 ''\u0000''、引用为 null；局部变量必须先显式赋值才能使用，否则编译错误。

每种基本类型都有对应包装类（Integer、Long、Character 等），并提供 MIN_VALUE / MAX_VALUE 常量。', 'class Main {
    byte b;
    int i;
    boolean flag;
    char c;

    public static void main(String[] args) {
        System.out.println("byte:  " + Byte.MIN_VALUE + " ~ " + Byte.MAX_VALUE);
        System.out.println("short: " + Short.MIN_VALUE + " ~ " + Short.MAX_VALUE);
        System.out.println("int:   " + Integer.MIN_VALUE + " ~ " + Integer.MAX_VALUE);
        System.out.println("long:  " + Long.MIN_VALUE + " ~ " + Long.MAX_VALUE);
        System.out.println("char 最大码值: " + (int) Character.MAX_VALUE);

        Main m = new Main();
        System.out.println("成员默认值: b=" + m.b + ", i=" + m.i
                + ", flag=" + m.flag + ", c=[" + m.c + "]");
    }
}', '核心', '', 17 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '八种基本类型速览');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '整数溢出与回绕', '溢出不会报错而是静默回绕', 'Java 整数运算溢出不会抛出异常，而是按二进制补码静默回绕：Integer.MAX_VALUE + 1 的结果是 Integer.MIN_VALUE。这种隐蔽行为曾引发订票超卖、游戏金币变负数等真实事故。

防御手段：用 Math.addExact(a, b)、multiplyExact 等精确运算方法，溢出时抛 ArithmeticException；或先用 long 计算再检查是否超出 int 范围。

代码评审时对「计数器 + 乘法」场景保持警惕，尤其是金额、库存、分页偏移量的计算。', 'class Main {
    public static void main(String[] args) {
        int max = Integer.MAX_VALUE;
        System.out.println("MAX_VALUE + 1 = " + (max + 1)); // 回绕成最小值
        System.out.println("MIN_VALUE - 1 = " + (Integer.MIN_VALUE - 1));

        try {
            Math.addExact(max, 1); // 精确加法, 溢出抛异常
        } catch (ArithmeticException e) {
            System.out.println("addExact 检测到溢出: " + e.getMessage());
        }

        long safe = (long) max + 1; // 用 long 中转
        System.out.println("用 long 计算: " + safe);
    }
}', '核心', '', 18 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '整数溢出与回绕');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '浮点数精度陷阱', '0.1+0.2 为什么不等于 0.3', 'float/double 采用 IEEE 754 二进制浮点表示，0.1 在二进制下是无限循环小数，无法精确存储，因此 0.1 + 0.2 得到 0.30000000000000004。

浮点数比较不能用 ==，应判断误差范围：Math.abs(a - b) < 1e-9。

金额等精确计算必须使用 BigDecimal，且要用字符串构造 new BigDecimal("0.1")；new BigDecimal(0.1) 会把 double 的误差原样带进去。BigDecimal 的 equals 比较值和标度，1.0 与 1.00 不相等，比较用 compareTo。', 'import java.math.BigDecimal;

class Main {
    public static void main(String[] args) {
        System.out.println(0.1 + 0.2);            // 0.30000000000000004
        System.out.println(0.1 + 0.2 == 0.3);     // false
        System.out.println(Math.abs(0.1 + 0.2 - 0.3) < 1e-9); // true

        BigDecimal a = new BigDecimal("0.1");
        BigDecimal b = new BigDecimal("0.2");
        System.out.println(a.add(b));             // 0.3

        // 错误示范: double 构造会带入二进制误差
        System.out.println(new BigDecimal(0.1));
    }
}', '核心', '', 19 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '浮点数精度陷阱');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'char 与 Unicode 编码', '两字节字符与代理对', 'char 占 2 字节，是无符号的 UTF-16 代码单元，范围 0~65535，可用 Unicode 转义书写：char c = ''\u4e2d'' 表示「中」。

一个 char 装不下增补平面字符：很多 emoji 和生僻字需要两个 char（高低代理对）。统计真实字符数要用 s.codePointCount(0, s.length())，而不是 s.length()。

char 参与算术运算时自动提升为 int，例如 ''a'' + 1 结果是 98；反过来 (char) 98 是 ''b''。', '', '入门', '', 20 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'char 与 Unicode 编码');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '类型转换与运算提升', '小转大自动、大转小强转、byte 先升 int', '小类型向大类型自动转换：byte → short → int → long → float → double；大转小必须强制转换，(int) 3.99 直接截断为 3，不四舍五入。

关键细节：byte、short、char 参与运算时先提升为 int。所以 byte b = 1; b = b + 1 编译错误（b+1 是 int），要写成 b = (byte)(b + 1)，或 b += 1（复合赋值运算符自带隐式强转）。

int 转 long 无精度损失，但 long 转 float 可能丢失精度，因为 float 只有 23 位尾数。', '', '核心', '', 21 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '类型转换与运算提升');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'IntegerCache 整数缓存陷阱', '100 相等 200 不相等的秘密', 'Integer.valueOf() 对 -128~127 之间的值直接返回缓存数组中的同一对象，超出范围才 new 新对象（自动装箱走的就是 valueOf）。

于是出现经典面试题：Integer a = 100, b = 100 时 a == b 为 true；而 200 时因为各自 new 对象，== 为 false。Byte、Short、Character、Long（固定 -128~127）都有类似缓存。

缓存上限可用 JVM 参数 -XX:AutoBoxCacheMax 调整。结论：包装类比较永远用 equals，永远不要依赖 ==。', 'class Main {
    public static void main(String[] args) {
        Integer a = 100;
        Integer b = 100;
        System.out.println("a == b: " + (a == b)); // true, 命中缓存

        Integer c = 200;
        Integer d = 200;
        System.out.println("c == d: " + (c == d)); // false, 超出缓存范围

        System.out.println("c.equals(d): " + c.equals(d)); // true
        System.out.println("c == 200: " + (c == 200));     // true, 自动拆箱比数值
    }
}', '核心', '', 22 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'IntegerCache 整数缓存陷阱');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '自动拆装箱的 == 陷阱', '装箱 valueOf 拆箱 xxxValue', '自动装箱是编译器把 int 转成 Integer.valueOf(i)，自动拆箱是转成 i.intValue()，都是编译期插入的语法糖。

三大陷阱：一是包装类用 == 比较，在 IntegerCache 范围外不等；二是 null 的包装类拆箱抛 NullPointerException；三是混合比较时规则不同——两个 Integer 用 == 比的是引用，Integer 与 int 用 == 时包装类被拆箱比的是数值。

经验法则：对象之间用 equals；涉及算术运算或 == 前先确保非 null，必要时用 Optional 或默认值兜底。', 'class Main {
    public static void main(String[] args) {
        Integer x = null;
        try {
            int y = x; // 自动拆箱, 编译通过、运行期爆炸
            System.out.println(y);
        } catch (NullPointerException e) {
            System.out.println("对 null 拆箱抛出 NullPointerException");
        }

        Integer score = null;
        // 正确姿势: 先判 null 或用默认值
        int safe = (score == null) ? 0 : score;
        System.out.println("安全拆箱结果: " + safe);
    }
}', '核心', '', 23 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '自动拆装箱的 == 陷阱');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '包装类的空指针风险', 'Map.get 拆箱 NPE 高发区', 'Integer i = null; int j = i; 编译完全通过，运行时才抛 NullPointerException，因为编译器悄悄插入了 i.intValue()。

生产事故高发区：Map<String, Integer> map 中 key 不存在时 map.get(key) 返回 null，紧接着参与算术运算就 NPE；三目运算符中混合 int 与 Integer 且一侧为 null 也会触发拆箱。

防御：取值时用 map.getOrDefault(key, 0)；表达式可能为空时用 Optional；POJO 的字段该用包装类就用包装类，但运算前务必判空。', '', '进阶', '', 24 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '包装类的空指针风险');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'var 局部变量类型推断', 'Java 10 的本地变量类型推断', 'var 是 Java 10 引入的局部变量类型推断：var list = new ArrayList<String>() 被推断为 ArrayList<String>，var n = 42 推断为 int。

限制：只能用于有初始化表达式的局部变量（含 for 循环变量、传统 for 的索引），不能用于字段、方法参数、返回值，不能初始化为 null（推断不出类型）。

var 是纯编译期特性，字节码中仍是具体类型，不影响性能。可读性优先：var x = getThing() 这种看不出类型的场景不如显式声明。', 'import java.util.ArrayList;
import java.util.HashMap;

class Main {
    public static void main(String[] args) {
        var name = "Java";                  // 推断为 String
        var count = 42;                     // 推断为 int
        var list = new ArrayList<String>(); // 推断为 ArrayList<String>
        list.add("a");
        var map = new HashMap<String, Integer>();
        map.put("one", 1);

        System.out.println(name.getClass().getSimpleName());
        System.out.println(list);
        System.out.println(map);
        for (var item : list) {             // for 中也可用 var
            System.out.println("for 中的 var: " + item);
        }
    }
}', '核心', '', 25 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'var 局部变量类型推断');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '字面量：二进制与下划线', '0b1010 与 1_000_000 的写法', 'Java 7 起支持二进制字面量 0b1010、下划线分隔 1_000_000_000（只提升可读性，编译后下划线消失）。下划线不能放在数字开头/结尾、小数点旁边、L 或 F 后缀前面。

其他进制：八进制前缀是 0（010 等于十进制 8，是隐蔽 bug 源），十六进制 0xFF。

类型后缀：long 字面量加 L（10L，建议大写避免和 1 混淆），float 加 F（1.5F）。不带后缀的小数字面量默认是 double，整数默认是 int。', '', '入门', '', 26 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '字面量：二进制与下划线');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '& 与 && 的区别', '短路求值与按位与', '&& 是短路逻辑与：左边为 false 时右边不再执行；& 用于布尔时两边都会执行（非短路），用于整数时是按位与。|| 与 | 同理。

典型应用：if (s != null && s.length() > 0) 依靠短路避免 NullPointerException；如果误写成 &，s 为 null 时直接抛异常。

位与的实用场景：判断奇偶 (n & 1) == 0、取低位掩码 n & 0xFF。当 & 右边表达式有副作用时（如 i++），用错运算符会引入极隐蔽的 bug。', '', '核心', '', 27 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '& 与 && 的区别');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '移位运算符详解', '<<、>> 与 >>> 的区别', '<< 左移 n 位相当于乘 2 的 n 次方；>> 带符号右移，高位补符号位，相当于除以 2（向下取整）；>>> 无符号右移，高位一律补 0。

细节：移位只对 int/long 有效，byte/short/char 先提升为 int；移位数会对 32（int）或 64（long）取模，所以 1 << 33 等价于 1 << 1，结果是 2 而不是溢出报错。

HashMap 的经典散列 (h = key.hashCode()) ^ (h >>> 16) 就是把高 16 位搅到低位，减少哈希冲突。', '', '进阶', '', 28 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '移位运算符详解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '三元运算符', 'condition ? a : b 的正确用法', 'cond ? expr1 : expr2 是 Java 唯一的三目运算符，要求两个分支类型兼容，常用于简单的二选一赋值：int max = a > b ? a : b。

注意拆箱陷阱：两分支混合 int 与 Integer 且其中一方面的值可能为 null 时，会发生自动拆箱并抛 NPE。

可读性建议：嵌套超过一层就改用 if-else 或拆出方法；三元是表达式，可以出现在赋值、return、方法实参中，但不能作为独立语句存在。', '', '核心', '', 29 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '三元运算符');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '字符串不可变性', '为什么 String 设计为不可变', 'String 内部用 final byte[] 存储（Java 9 起，之前是 char[]），类本身也是 final，任何「修改」方法（concat、replace、substring、toUpperCase）都返回新对象，原串不变。

不可变带来四大好处：线程安全无需同步；hashCode 可以缓存（HashMap 的 key 首选 String）；可以驻留常量池去重省内存；安全——文件路径、SQL、URL 不会被意外篡改。

代价是频繁拼接产生大量临时对象，应改用 StringBuilder。', 'class Main {
    public static void main(String[] args) {
        String s = "hello";
        String t = s.toUpperCase(); // 返回新对象
        System.out.println("原串不变: " + s);
        System.out.println("新串: " + t);
        System.out.println("是否同一对象: " + (s == t)); // false

        String a = "abc";
        a.concat("def"); // 结果被丢弃, 没有接收
        System.out.println("a 仍然是: " + a);
    }
}', '字符串', '', 30 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '字符串不可变性');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'substring 截取子串', '左闭右开与越界异常', 'substring(beginIndex, endIndex) 截取区间左闭右开：substring(2, 5) 取索引 2、3、4；单参数 substring(i) 从 i 截到末尾。

Java 7u6 之后 substring 会复制出新数组（早期版本共享底层数组，大串截一小段会让大数组无法回收，即著名的 substring 内存泄漏）。

配套方法：charAt(i)、indexOf/lastIndexOf、length()、isEmpty()，以及 Java 11 的 isBlank()（空白串也算空）。越界抛 StringIndexOutOfBoundsException。', '', '字符串', '', 31 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'substring 截取子串');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'split 与 String.join', '正则陷阱与拼接利器', 'String.split(regex) 的参数是正则表达式："a.b.c".split(".") 返回空数组，因为 . 匹配任意字符，必须转义写成 split("\\.")。

split 默认丢弃尾部空串："a,b,".split(",") 长度是 2；传第二个参数 limit = -1 可保留尾部空元素。

String.join(",", list)（Java 8）按分隔符拼接 Iterable，配合 StringJoiner 可以更精细地控制前缀、后缀。对大字符串反复 split 性能差，可用 Pattern.compile 预编译复用。', 'import java.util.List;

class Main {
    public static void main(String[] args) {
        String csv = "Java,Python,Go";
        String[] parts = csv.split(",");
        System.out.println("拆分数量: " + parts.length);

        // . 是正则元字符, 必须转义
        String[] wrong = "a.b.c".split(".");
        System.out.println("不转义的结果长度: " + wrong.length); // 0
        System.out.println("转义后: " + String.join("|", "a.b.c".split("\\.")));

        // 尾部空串默认被丢弃, limit=-1 保留
        System.out.println("a,b, 默认: " + "a,b,".split(",").length);     // 2
        System.out.println("a,b, -1: " + "a,b,".split(",", -1).length);   // 3

        System.out.println(String.join(", ", List.of("一", "二", "三")));
    }
}', '字符串', '', 32 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'split 与 String.join');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'replace 家族方法', 'replace 三兄弟的区别', 'replace(old, new) 按字面量替换所有出现（参数是 CharSequence，不是正则）；replaceAll(regex, replacement) 按正则替换全部；replaceFirst 只替换第一处。

replaceAll 的替换串中 $ 和 \ 有特殊含义（引用分组），需转义或用 Matcher.quoteReplacement 处理。

相关新方法：strip()（Java 11，按 Unicode 去首尾空白，优于只认空格的 trim）、repeat(n)（Java 11，重复 n 次）。', '', '字符串', '', 33 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'replace 家族方法');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'String.format 格式化', '占位符与格式化标志', 'String.format("%.2f", 3.14159) 输出 3.14。常用占位符：%s 字符串、%d 整数、%f 浮点、%b 布尔、%c 字符、%n 平台换行符、%% 输出百分号本身。

格式标志：%05d 左侧补零、%,d 千分位分隔、%-10s 左对齐、%+d 显示符号。Java 15 起可用实例方法写法 "%s 你好".formatted(name)。

底层走 java.util.Formatter，性能一般，热路径慎用；日志场景用 SLF4J 的 {} 占位符，既快又避免字符串提前拼接。', '', '字符串', '', 34 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'String.format 格式化');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'StringBuilder vs StringBuffer', '可变成字符序列两兄弟', '两者都继承 AbstractStringBuilder，API 几乎一致：append、insert、delete、reverse、toString。区别是 StringBuffer 的方法加了 synchronized，线程安全但慢；StringBuilder 非线程安全但快。

默认选 StringBuilder（局部变量线程封闭，无需同步）；只有字符序列要跨线程共享时才用 StringBuffer。

性能细节：默认容量 16，预知长度时 new StringBuilder(1024) 避免扩容；扩容是 Arrays.copyOf 翻倍，链式调用每个方法都返回 this。', '', '字符串', '', 35 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'StringBuilder vs StringBuffer');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '字符串拼接性能', '循环里 s += x 为什么是 O(n²)', '编译器会把单个表达式里的 s1 + s2 + s3 优化为 StringBuilder 链式 append（Java 9 起改用 invokedynamic，JEP 280），所以一次性的 + 拼接并不慢。

真正的坑在循环：for 里写 s += x，每次循环都新建 StringBuilder、把已有字符串整个拷贝一遍再 toString，n 次循环总开销是 O(n²)。

正确姿势：循环外 StringBuilder sb = new StringBuilder()，循环内 sb.append(x)，循环结束 sb.toString()。打印长文本、拼 SQL、拼 JSON 都适用。', '', '字符串', '', 36 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '字符串拼接性能');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'intern 字符串驻留', '常量池与 new String 的区别', '字符串字面量自动进入运行时常量池（Java 7 起位于堆中），相同内容的字面量共享同一个对象；new String("abc") 则强制在堆上新建对象，不与常量池共享。

intern() 方法返回该字符串在常量池中的引用：池里已有同内容对象就返回它，否则把本对象放入池中再返回。

因此 new String("a") == "a" 为 false，调 intern() 后为 true。驻留可以省内存（如大量重复的枚举名、状态码），但无节制地 intern 大字符串会加重常量池与 GC 负担。', 'class Main {
    public static void main(String[] args) {
        String a = "hello";
        String b = "hello";
        System.out.println("字面量共享: " + (a == b)); // true

        String c = new String("hello");
        System.out.println("new 出来的: " + (a == c)); // false
        System.out.println("intern 之后: " + (a == c.intern())); // true

        String d = "hel" + "lo"; // 编译期常量折叠, 仍在池中
        System.out.println("编译期拼接: " + (a == d)); // true
    }
}', '字符串', '', 37 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'intern 字符串驻留');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '文本块 Text Blocks', '三引号写多行字符串', 'Java 15 正式引入文本块：用三个双引号包裹多行内容，换行直接写在源码里，引号不用转义，特别适合 JSON、SQL、HTML 片段。

缩进处理：编译器自动去除所有行的公共前缀空白（incidental indentation），让源码排版美观又不影响内容；行尾加 \s 可强制保留尾随空格；行尾放单个 \ 表示该行不换行。

文本块是编译期特性，生成的仍是普通 String。配套实例方法 str.indent(4) 可给每行整体加缩进。', 'class Main {
    public static void main(String[] args) {
        String json = """
                {
                    "name": "Java",
                    "version": 21
                }
                """;
        System.out.println(json);

        String sql = """
                SELECT id, name
                FROM users
                WHERE age > 18
                """;
        System.out.println(sql);
    }
}', '字符串', '', 38 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '文本块 Text Blocks');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '== 与 equals 的区别', '比引用还是比内容', '对基本类型，== 比较数值；对引用类型，== 比较内存地址（是否指向同一对象）。equals 是 Object 的方法，默认实现就是 ==，String、Integer、BigDecimal 等已重写为按内容比较。

因此对象比较内容要用 equals；equals 调用前要防 null，可用「常量在前」写法 "admin".equals(name)，或 Objects.equals(a, b) 空安全比较。

== 在 Integer 缓存、字符串驻留场景会造成「有时相等有时不等」的假象，这正是面试高频考点。', '', '核心', '', 39 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '== 与 equals 的区别');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'hashCode 的约定', '重写 equals 必须重写 hashCode', 'hashCode 三条约定：equals 相等的对象 hashCode 必须相等；equals 不等则 hashCode 最好不等（允许冲突，但影响性能）；对象状态不变时多次调用结果一致。

只重写 equals 不重写 hashCode，两个相等的 key 会落到 HashMap 不同桶里，get 永远找不到——这是最常见的 bug 之一。

经典实现：result = 31 * result + 字段哈希，质数 31 让分布更均匀，IDE 可自动生成，Objects.hash(...) 更简洁。冲突由链表/红黑树（Java 8 起）解决。', '', '核心', '', 40 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'hashCode 的约定');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'toString 与 Objects 工具类', '打印对象与空安全工具', 'Object.toString() 默认输出「类名@哈希码十六进制」（如 Main@1a2b3c），调试价值低，打印对象前应重写，如 "User{id=1, name=''Tom''}"。字符串拼接 s + obj 会自动调用 obj.toString()。

java.util.Objects 提供静态工具：equals(a, b) 空安全比较、hash(...) 生成哈希、toString(obj, "默认值")、requireNonNull(obj, "msg") 做参数校验。

建议所有 POJO 都重写 toString（IDE 可生成），日志排查全靠它。', '', '核心', '', 41 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'toString 与 Objects 工具类');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'clone 浅拷贝', 'Cloneable 标记接口与 super.clone', 'Object.clone() 是 protected native 方法，类必须实现 Cloneable 标记接口（无任何方法），否则调用时抛 CloneNotSupportedException；还需把 clone 提升为 public 并强转。

默认 clone 是浅拷贝：基本类型字段复制值，引用类型字段只复制引用——两个对象的引用字段指向同一个内部对象，改一边另一边跟着变。

深拷贝要递归 clone 引用字段，或改用序列化、拷贝构造器。Effective Java 明确批评 Cloneable 设计别扭（构造器不执行、与 final 冲突），推荐拷贝构造器或拷贝工厂。', 'class Address {
    String city;
    Address(String city) { this.city = city; }
}

class Person implements Cloneable {
    String name;
    Address address;
    Person(String name, Address address) {
        this.name = name;
        this.address = address;
    }

    @Override
    public Person clone() {
        try {
            return (Person) super.clone();
        } catch (CloneNotSupportedException e) {
            throw new AssertionError(); // 已实现 Cloneable, 不会发生
        }
    }
}

class Main {
    public static void main(String[] args) {
        Person p1 = new Person("张三", new Address("北京"));
        Person p2 = p1.clone();
        System.out.println("p1 != p2: " + (p1 != p2));
        System.out.println("address 是同一对象: " + (p1.address == p2.address)); // true, 浅拷贝
        p2.address.city = "上海";
        System.out.println("p1 的城市也被改了: " + p1.address.city);
    }
}', '进阶', '', 42 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'clone 浅拷贝');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'finalize 的废除', '不可靠的析构回调', 'finalize() 曾是对象被 GC 回收前的回调，用于释放本地资源。但它执行时机不确定（可能永远不调）、拖慢 GC、可能让对象「复活」、OOM 时不可靠，问题缠身。

Java 9 将其标记 @Deprecated(forRemoval = true)，Java 18 起可用 --finalization=disabled 禁用，后续版本将彻底移除。

替代方案：资源管理用 try-with-resources（实现 AutoCloseable）；兜底清理用 java.lang.ref.Cleaner（Java 9）或 PhantomReference。', '', '进阶', '', 43 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'finalize 的废除');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '数组声明与初始化', '三种写法与默认值', '声明推荐 int[] a（类型紧贴，一眼看出是 int 数组），C 风格 int a[] 也能编译。初始化：new int[5]（元素默认 0）、new int[]{1,2,3}、声明处简写 int[] a = {1,2,3}。

数组是对象：a.length 是字段不是方法；未初始化的数组元素自动取类型默认值（引用为 null）。

数组协变：String[] 是 Object[] 的子类型，可以把 Integer 塞进 Object[] 引用下的 String[]，但运行期抛 ArrayStoreException——这正是泛型拒绝协变的原因。', '', '核心', '', 44 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '数组声明与初始化');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Arrays 工具类', 'sort、binarySearch、asList 全家桶', 'Arrays 工具类方法：sort（对象用稳定的 TimSort）、binarySearch（须先排序）、equals、deepEquals（多维）、fill、copyOf/copyOfRange、toString、stream。

最常见的坑：Arrays.asList(1,2,3) 返回定长 List（底层还是数组），add/remove 抛 UnsupportedOperationException；传入 int[] 会被当成「一个元素」，得到 List<int[]>。

要可修改的 List 就 new ArrayList<>(Arrays.asList(...)) 包一层。', '', '核心', '', 45 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Arrays 工具类');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '数组越界与防御', 'ArrayIndexOutOfBoundsException', '访问 a[-1] 或 a[a.length] 抛 ArrayIndexOutOfBoundsException。Java 数组每次访问都做边界检查，这是与 C 的重要区别（安全但略有开销，JIT 会消除冗余检查）。

防御习惯：循环上界写 a.length 而不是魔法数字；能 for-each 就不按下标；操作可能为 null 的数组先判空。

System.arraycopy 与 Arrays.copyOf 对非法区间同样抛 IndexOutOfBoundsException，拷贝前确认区间有效。', '', '核心', '', 46 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '数组越界与防御');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '数组拷贝的三种方式', 'arraycopy、copyOf、clone', 'System.arraycopy(src, srcPos, dest, destPos, length)：native 实现，速度最快，支持拷贝部分区间，也可用于同数组内重叠移动。

Arrays.copyOf(a, newLen)：返回新数组，长度可大于原数组（尾部补默认值），内部调 arraycopy，是动态扩容的常用手法；Arrays.copyOfRange(a, 2, 5) 截取区间。

数组也支持 a.clone()，等价于 copyOf 全量。注意三者都是浅拷贝：引用类型的元素复制的是引用，新旧数组的元素指向同一批对象。', '', '核心', '', 47 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '数组拷贝的三种方式');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '二维数组', '数组的数组与锯齿数组', 'Java 二维数组本质是「数组的数组」：int[][] m = new int[3][4] 创建一个长度为 3 的 int[][]，每个元素是长度为 4 的 int[]。

可以不写第二维：new int[3][]，之后每行单独分配、长度可不同——这叫锯齿数组（jagged array），{{1,2},{3}} 是合法的初始化。

内存模型：行是独立对象，m[i] 是一个 int[]，m[i][j] 才是元素。遍历用双重 for-each；打印多维数组用 Arrays.deepToString(m)。', 'class Main {
    public static void main(String[] args) {
        int[][] grid = {
                {1, 2, 3},
                {4, 5},
                {6}
        }; // 锯齿数组: 每行长度可以不同
        for (int[] row : grid) {
            System.out.println(java.util.Arrays.toString(row));
        }

        int[][] square = new int[3][3];
        for (int i = 0; i < square.length; i++) {
            square[i][i] = i + 1; // 主对角线赋值
        }
        System.out.println(java.util.Arrays.deepToString(square));
    }
}', '核心', '', 48 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '二维数组');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'foreach 增强循环', '语法糖背后的 Iterator', 'for (String s : list) 是语法糖：作用于数组时编译为普通下标循环，作用于集合时编译为 Iterator 的 hasNext/next 循环。

优点：简洁、不可能越界。限制：拿不到索引（要自己计数）；基本类型元素改了不影响原数组；引用类型只能改字段、不能把元素替换成新对象。

遍历时删除元素会抛 ConcurrentModificationException（fail-fast 机制），正确做法是用 Iterator.remove()，或 Java 8 的 removeIf(predicate)。', '', '核心', '', 49 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'foreach 增强循环');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'switch 箭头语法', 'case -> 告别 break', 'Java 14 正式引入箭头语法：case "a" -> {...} 不需要 break，天然避免贯穿（fall-through）；多个匹配值用逗号并列 case 1, 2, 3 ->。

switch 可作用的类型：byte/short/int/char 及其包装类、String（Java 7 起）、enum。Java 21 起还支持类型模式（case String s）和 case null。

箭头形式既可当语句也可当表达式返回值，且编译器会做穷尽性检查。新老语法可以在不同 switch 中混用，但同一个 switch 里不要混用冒号和箭头。', 'class Main {
    public static void main(String[] args) {
        String[] days = {"MON", "SAT", "WED"};
        for (String day : days) {
            String type = switch (day) {
                case "MON", "TUE", "WED", "THU", "FRI" -> "工作日";
                case "SAT", "SUN" -> "周末";
                default -> "未知";
            };
            System.out.println(day + " 是 " + type);
        }

        int n = 2;
        switch (n) { // 箭头语法作为语句, 无需 break
            case 1 -> System.out.println("一");
            case 2 -> System.out.println("二");
            default -> System.out.println("其他");
        }
    }
}', '核心', '', 50 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'switch 箭头语法');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'switch 表达式与 yield', '返回值与穷尽性检查', 'switch 表达式可以返回值：String r = switch (day) { case MON -> "工作日"; default -> "其他"; }; 箭头右侧直接是结果表达式。

用箭头写多语句块时，要用 yield value; 产出结果（yield 是受限关键字，只在 switch 中作动词）。冒号语法参与表达式时也必须 yield。

作为表达式时 switch 必须穷尽：覆盖所有情况或写 default；对 enum 全覆盖时可省略 default，但建议仍写上，将来枚举加值编译器会提醒。缺分支直接编译报错，这是与语句形式的本质区别。', '', '核心', '', 51 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'switch 表达式与 yield');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'if-else 与三元的选择', '赋值用三元、逻辑用 if', '简单二选一赋值用三元：int max = a > b ? a : b，一行表达意图；涉及多语句、副作用、异常处理、复杂嵌套时用 if-else。

三元嵌套超过一层就应改写——a > b ? (c > d ? x : y) : z 这类代码可读性极差，改成 if-else 或提前 return。

Java 的 if 条件必须是 boolean，if (x = 5) 直接编译错误（不像 C 会静默当成赋值），这是个安全特性。另外永远给分支写大括号，即使只有一行——苹果的 goto fail 事件就是省大括号引发的经典事故。', '', '核心', '', 52 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'if-else 与三元的选择');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '标签 break 与 continue', '跳出多层循环', 'Java 没有 goto，但有带标签的跳转：outer: for (...) { for (...) { if (found) break outer; } } 可以从内层循环直接跳出最外层；continue outer 则跳到外层循环的下一次迭代。

标签写在循环语句前，命名要有意义。带标签的 break 也可以跳出任意带标签的语句块，不限于循环。

滥用标签会显著降低可读性，多数场景可以抽取成方法用 return 提前退出，或用标志位替代。', '', '进阶', '', 53 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '标签 break 与 continue');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'while 与 do-while', '先判断还是先执行', 'while 先判断条件后执行循环体，循环体可能一次都不执行；do { } while (条件); 先执行后判断，保证至少执行一次——适合「先输入再校验」「先拉取再判断是否继续」的场景。

while (true) 配合内部 break 是常见的事件循环/读流写法。注意语法陷阱：while (i < 5); 后面多写一个分号就是空循环体，可能死循环。

选型经验：次数明确用 for，次数未知（读流、轮询、重试）用 while，必须执行一次用 do-while。', '', '入门', '', 54 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'while 与 do-while');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '方法重载 vs 方法重写', 'Overload 与 Override 的本质', '重载 Overload：同一个类中方法名相同、参数列表不同（个数、类型、顺序），返回类型可不同但不能只靠返回值区分；调用哪个在编译期静态分派。

重写 Override：子类与父类方法签名完全相同，运行期按对象实际类型动态分派，是多态的基础。规则：访问权限不能降低、不能抛更宽泛的受检异常、返回类型要协变兼容。

加 @Override 注解让编译器帮忙校验签名，防止「本想重写却写成重载」的手滑。静态方法不能重写，只能隐藏。', 'class Calculator {
    int add(int a, int b) {
        return a + b;
    }

    double add(double a, double b) { // 重载: 参数类型不同
        return a + b;
    }
}

class Animal {
    void speak() {
        System.out.println("动物叫");
    }
}

class Dog extends Animal {
    @Override
    void speak() { // 重写: 签名相同, 子类重新实现
        System.out.println("汪汪");
    }
}

class Main {
    public static void main(String[] args) {
        Calculator c = new Calculator();
        System.out.println(c.add(1, 2));       // 编译期选定 int 版本
        System.out.println(c.add(1.5, 2.5));   // 编译期选定 double 版本

        Animal a = new Dog();
        a.speak(); // 运行期动态绑定, 输出: 汪汪
    }
}', '面向对象', '', 55 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '方法重载 vs 方法重写');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '可变参数 varargs', 'int... 的本质是数组', 'void sum(int... nums) 允许传入 0 到任意个 int，方法体内 nums 就是一个 int[]。varargs 是语法糖，编译器在调用处自动打包 new int[]{...}。

限制：一个方法最多一个 varargs 参数，且必须放在参数列表最后。与重载共存时 varargs 优先级最低——编译器先匹配固定参数版本，都不匹配才考虑可变参数。

陷阱：直接传 null 会得到 null 数组（遍历即 NPE），消除歧义可强转 (int[]) null；性能敏感的热路径注意每次调用都会分配数组。', 'class Main {
    static int sum(int... nums) {
        int total = 0;
        for (int n : nums) {
            total += n;
        }
        return total;
    }

    static void print(String prefix, String... words) {
        System.out.print(prefix);
        for (String w : words) {
            System.out.print(" " + w);
        }
        System.out.println();
    }

    public static void main(String[] args) {
        System.out.println(sum());                // 0
        System.out.println(sum(1, 2, 3));         // 6
        System.out.println(sum(new int[]{4, 5})); // 直接传数组也行: 9
        print("前缀:", "a", "b", "c");
    }
}', '核心', '', 56 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '可变参数 varargs');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '递归与栈溢出', 'StackOverflowError 的成因', '每次方法调用都会在线程栈上压入一个栈帧（含局部变量、返回地址）。递归过深耗尽栈空间（默认约 512KB~1MB，可用 -Xss 调整）就抛 StackOverflowError——注意它是 Error 不是 Exception。

阶乘、斐波那契、树/图的遍历、分治算法是典型递归场景。防御要点：必须有明确的基准条件（base case），且每层向基准收敛。

Java 不做尾递归优化（与 Kotlin、Scala 不同），尾递归同样占栈；深度不可控的递归（如解析超大 JSON）应改写成循环加显式栈。', 'class Main {
    static long factorial(int n) {
        if (n <= 1) {
            return 1; // 基准条件
        }
        return n * factorial(n - 1);
    }

    static void dive(int depth) {
        dive(depth + 1); // 无终止的递归
    }

    public static void main(String[] args) {
        System.out.println("10! = " + factorial(10));
        try {
            dive(0);
        } catch (StackOverflowError e) {
            System.out.println("捕获 StackOverflowError: 递归太深, 线程栈耗尽");
        }
    }
}', '进阶', '', 57 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '递归与栈溢出');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Java 值传递真相', '为什么 swap 永远失败', 'Java 只有值传递，没有引用传递。基本类型传的是值的副本，方法内修改不影响外部；引用类型传的是「引用的副本」——两个引用指向同一对象。

所以：方法内修改引用指向的对象（list.add、user.setName）会影响外部；但让引用改指新对象（list = new ArrayList<>()）只改副本，外部纹丝不动。

理解了这点就明白为什么 swap(int a, int b) 交换失败、为什么「给 Integer 赋值改不了调用方」——Integer 不可变，任何「修改」都是新建对象，而新建的对象只被副本引用着。', 'import java.util.ArrayList;
import java.util.List;

class Main {
    static void swap(int a, int b) {
        int tmp = a;
        a = b;
        b = tmp; // 只改了副本
    }

    static void addItem(List<String> list) {
        list.add("新元素"); // 通过引用副本修改同一个对象
    }

    static void replaceList(List<String> list) {
        list = new ArrayList<>(); // 副本改指新对象, 外部不受影响
        list.add("看不见");
    }

    public static void main(String[] args) {
        int x = 1, y = 2;
        swap(x, y);
        System.out.println("swap 后: x=" + x + ", y=" + y); // 1 2, 交换失败

        List<String> data = new ArrayList<>();
        addItem(data);
        System.out.println("addItem 后: " + data);
        replaceList(data);
        System.out.println("replaceList 后: " + data);
    }
}', '核心', '', 58 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Java 值传递真相');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '构造器与 this', '默认构造器与构造器链', '构造器与类同名、没有返回类型（写 void 就变成普通方法了），在 new 时被调用。不写任何构造器，编译器自动生成无参默认构造器；一旦写了任意构造器，默认的就消失，这是常见的编译错误来源。

构造器内第一行可用 this(...) 调用本类其他构造器，形成构造器重载链，避免重复初始化代码；this.name = name 用来区分同名字段与参数。

构造器可以 private（单例模式、禁止实例化的工具类）。构造器不能被继承、不能被 static/final/abstract 修饰，也不属于方法。', '', '面向对象', '', 59 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '构造器与 this');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '初始化块执行顺序', '静态块、实例块、构造器的先后', '创建对象时的完整顺序：父类静态变量与静态块（仅类首次加载时执行一次）→ 本类静态变量与静态块 → 父类实例变量与实例块 → 父类构造器 → 本类实例变量与实例块 → 本类构造器。

实例初始化块 { } 每次 new 都执行，时机在构造器之前，适合抽取多个构造器的公共初始化；静态块 static { } 在类加载时执行一次，常用于注册驱动、加载静态资源、初始化缓存。

同一类中多个字段赋值与块按书写顺序交织执行。父子继承时，父类部分永远先完成。', 'class Parent {
    static {
        System.out.println("1. 父类静态块(类加载时)");
    }
    {
        System.out.println("4. 父类实例块");
    }
    Parent() {
        System.out.println("5. 父类构造器");
    }
}

class Child extends Parent {
    static {
        System.out.println("2. 子类静态块(类加载时)");
    }
    {
        System.out.println("6. 子类实例块");
    }
    Child() {
        System.out.println("7. 子类构造器");
    }
}

class Main {
    public static void main(String[] args) {
        new Child();
        System.out.println("--- 再创建一次 ---");
        new Child(); // 静态块不再执行
    }
}', '面向对象', '', 60 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '初始化块执行顺序');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'static 关键字深入', '静态成员属于类而非实例', 'static 成员随类加载而初始化，全类共享一份，通过 类名.成员 访问（通过实例访问也能编译，但会误导读者）。静态方法没有 this，不能直接访问实例成员；静态方法可以重载，不能重写（只能隐藏）。

典型用途：工具方法（Collections.sort、Math.max）、常量（public static final）、跨实例的计数器或注册表。

风险点：静态变量在类卸载前一直存活，static Map 当缓存不及时清理会内存泄漏；静态字段被多线程共享时需要自行保证并发安全。', 'class Counter {
    static int total = 0; // 全类共享一份
    int id;

    Counter() {
        total++;
        id = total;
    }

    static int getTotal() { // 静态方法: 无 this, 只能访问静态成员
        return total;
    }
}

class Main {
    public static void main(String[] args) {
        new Counter();
        new Counter();
        new Counter();
        System.out.println("实例数: " + Counter.getTotal());
        System.out.println("通过类名访问: " + Counter.total);

        Counter a = new Counter();
        Counter b = new Counter();
        System.out.println("a.total == b.total: " + (a.total == b.total)); // 同一个静态字段
    }
}', '面向对象', '', 61 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'static 关键字深入');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'final 关键字三重用法', '变量、方法、类各管一件事', 'final 变量：基本类型值不可再改；引用类型是引用不可改指，但对象内容仍可修改——final List<String> list 依然能 add。

final 方法：禁止子类重写，可保证行为不被篡改（private 方法隐式 final）；final 类：禁止被继承，String、Integer、System 都是 final，防止不可变类被「变相修改」。

effectively final：事实上没被重新赋值的局部变量，可被 lambda 和匿名内部类捕获。JMM 还保证 final 字段的可见性语义：正确构造的对象，其 final 字段对其他线程可见。', '', '面向对象', '', 62 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'final 关键字三重用法');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '访问控制四级别', 'private 到 public 的范围', '四个级别：private 仅本类可见；默认（不写修饰符）本包可见；protected 本包 + 不同包的子类可见；public 任意可见。范围依次扩大。

只有 public 和默认能修饰顶层类；接口成员默认 public abstract。字段一律 private，通过 getter/setter 暴露，是封装的基本要求。

protected 有个易错细节：跨包访问时，只能在「自己（或子类）的实例」上访问继承来的 protected 成员，不能访问其他父类实例的该成员——它保护的是继承关系而非包关系。', '', '面向对象', '', 63 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '访问控制四级别');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '包与 import 机制', '全限定名与目录结构', 'package com.example.user; 声明包名，必须与源码目录结构一致，编译产物按包路径存放。包的作用：给类一个全限定名（com.example.user.UserService）避免命名冲突、配合默认/protected 访问控制、便于模块化组织。

import 导入后可用短名；java.lang 包自动导入，所以 String、System、Math 无需 import。两个同名类冲突时，其中一个必须用全限定名。

一个 .java 文件最多一个 public 顶层类，且文件名必须与该类同名。包级文档和注解可放在 package-info.java 中。', '', '入门', '', 64 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '包与 import 机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '静态导入 import static', '少写类名前缀的取舍', 'import static java.lang.Math.max; 之后可以直接写 max(a, b) 而不带 Math. 前缀；import static java.lang.Math.*; 导入该类全部静态成员。

适合场景：常量类（import static com.xxx.Constants.*）、数学函数密集的计算、单元测试断言（import static org.junit.Assert.*）——能让表达式更干净。

代价是来源不清：看到 max 不知道来自哪个类，同名静态成员冲突会编译报错。生产代码中应节制使用，IDE 的自动补全通常比静态导入更省心。', '', '进阶', '', 65 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '静态导入 import static');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '封装实践：私有字段', '保护不变量而非机械生成 getter', '封装的本质不是「每个字段配一对 getter/setter」，而是隐藏实现细节、保护对象的不变量：字段 private，setter 中做校验（if (age < 0) throw new IllegalArgumentException(...)），只暴露必要的行为方法。

好处：内部表示可以自由演进（数组改 List）而对外接口不变；校验集中，对象不可能进入非法状态。

细节：集合字段返回副本或 Collections.unmodifiableList 包装；布尔 getter 习惯命名 isXxx；能暴露行为就不暴露数据（给 increment() 而不是 setCount）。', '', '面向对象', '', 66 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '封装实践：私有字段');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'super 与构造链', '父类构造器先执行', 'super() 调用父类构造器，必须是构造器第一行（与 this() 二选一，不能共存）。不写时编译器自动插入 super()；若父类只有带参构造器而没有无参构造器，子类必须显式 super(参数)，否则编译错误。

构造链保证对象的父类部分先初始化完成，子类构造器执行时父类状态已就绪。

super.method() 调用被重写的父类方法，常用于「子类在父类逻辑基础上扩展」；super.field 访问被隐藏的同名字段。super 不能在静态上下文使用。', '', '面向对象', '', 67 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'super 与构造链');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '方法隐藏与字段遮蔽', '静态方法没有多态', '静态方法不能重写只能隐藏（hiding）：子类定义同签名静态方法后，调用哪个取决于引用的编译期类型，JVM 不做动态分派。

字段同样没有多态：父类引用 .字段 访问的是父类声明的那个字段，即使对象实际是子类——字段绑定发生在编译期。

结论：只有实例方法参与动态绑定。如果父类静态方法被子类「重写」了签名不同则编译报错、签名相同则静默隐藏，排查问题时容易踩坑；给字段加 private 通过方法访问可以规避字段遮蔽。', '', '进阶', '', 68 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '方法隐藏与字段遮蔽');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '多态与动态绑定', '父类引用指向子类对象', '向上转型 Animal a = new Dog() 之后，调用 a.eat() 时 JVM 在运行期根据对象的实际类型选择 Dog 重写的方法，这称为动态绑定（字节码层面是 invokevirtual 指令查虚方法表）。

多态三要素：继承关系、方法重写、父类引用指向子类对象。价值在于面向抽象编程：调用方只依赖父类类型，新增子类无需修改既有代码，符合开闭原则。

不参与动态绑定的成员：静态方法、final 方法、private 方法、字段——它们都在编译期确定。', 'class Shape {
    void draw() {
        System.out.println("画一个图形");
    }
}

class Circle extends Shape {
    @Override
    void draw() {
        System.out.println("画圆");
    }
}

class Square extends Shape {
    @Override
    void draw() {
        System.out.println("画正方形");
    }
}

class Main {
    static void render(Shape s) { // 面向父类编程
        s.draw(); // 运行期按实际类型分派
    }

    public static void main(String[] args) {
        Shape[] shapes = {new Circle(), new Square(), new Circle()};
        for (Shape s : shapes) {
            render(s);
        }
    }
}', '面向对象', '', 69 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '多态与动态绑定');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '向上转型与向下转型', 'ClassCastException 的来龙去脉', '子类转父类是向上转型，自动完成、绝对安全，代价是丢失子类特有方法（a.bark() 编译错误，因为编译器只认声明类型）。

父类转子类是向下转型，必须强转 (Dog) a；若运行期对象实际不是该类型，抛 ClassCastException。安全的写法是先 if (a instanceof Dog) 再强转，Java 16 起可用 instanceof 模式匹配一步完成。

泛型出现前容器全存 Object，取出全靠强转，CCE 是重灾区——泛型把这类错误提前到了编译期。', '', '面向对象', '', 70 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '向上转型与向下转型');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'instanceof 模式匹配', '判断加强转一步完成', '传统写法要两步：if (obj instanceof String) { String s = (String) obj; ... }。Java 16 引入模式匹配：if (obj instanceof String s) { s.length(); } 判断+强转+声明一步完成，变量只在 true 分支可用。

Java 21 把类型模式带进 switch：case String s -> ...; case Integer i -> ...; 配合密封类可做穷尽检查，并支持 case null。

取反场景注意：!(obj instanceof String s) 中 s 在分支外不可用。', 'class Main {
    static String describe(Object obj) {
        if (obj instanceof String s) { // Java 16+: 判断+强转一步完成
            return "字符串, 长度=" + s.length();
        }
        if (obj instanceof Integer i) {
            return "整数, 翻倍=" + (i * 2);
        }
        return "其他类型: " + obj;
    }

    public static void main(String[] args) {
        System.out.println(describe("hello"));
        System.out.println(describe(21));
        System.out.println(describe(3.14));

        Object o = "pattern";
        // switch 模式匹配 (Java 21)
        String r = switch (o) {
            case String s -> "是字符串 " + s;
            case Integer i -> "是整数";
            default -> "未知";
        };
        System.out.println(r);
    }
}', '进阶', '', 71 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'instanceof 模式匹配');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '抽象类 vs 接口', 'is-a 与 can-do 的选型', '抽象类可以有抽象方法、实例字段、构造器、任意访问级别的成员、静态块；接口在 Java 8 前只能有 public abstract 方法和 public static final 常量。

选型原则：需要非静态非 final 的字段、构造器、protected 成员、带状态的模板流程（模板方法模式）→ 抽象类；定义能力契约（Comparable、Serializable）、需要多实现、面向回调 → 接口。

Java 类单继承、接口多实现。Java 8 后接口有了 default/static/private 方法，两者界限变模糊，但「接口无实例状态」仍是本质区别。', '', '面向对象', '', 72 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '抽象类 vs 接口');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '组合优于继承', 'Effective Java 第 18 条', '继承的问题：暴露父类实现细节破坏封装；父类升级可能悄悄波及子类（脆弱基类）；Java 只能单继承；层级过深难维护。继承还会「继承来一堆不需要的方法」——比如 extends ArrayList 的自定义栈会带出 clear、removeRange。

组合：持有一个对象并委托调用，class Stack { private final List<E> list = new ArrayList<>(); }，只暴露 push/pop，内部实现可自由替换为 LinkedList。

继承只用于真正的 is-a 且父类为继承设计（文档化可重写方法的自调用行为）。口诀：优先组合，谨慎继承。', '', '面向对象', '', 73 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '组合优于继承');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '接口 default 与 static 方法', 'Java 8 的接口进化', 'Java 8 允许接口提供 default 方法（带方法体），实现类直接继承或按需重写。它解决了接口演进难题：给 Collection 加 stream()、给 List 加 sort()，所有存量实现类不需要改动。

static 接口方法通过 接口名.方法 调用，不被实现类继承，适合做工厂和工具（如 Comparator.comparing）。Java 9 起接口还可以有 private 方法，用于在多个 default 方法间复用代码。

冲突规则：类中的方法优先于接口 default 方法；两个接口 default 冲突时实现类必须重写消除歧义。', 'interface Greet {
    String name();

    default void hello() { // default 方法: 实现类直接继承
        System.out.println("你好, " + name());
    }

    static Greet of(String n) { // 静态接口方法: 工厂
        return () -> n;
    }
}

class Main {
    public static void main(String[] args) {
        Greet g = Greet.of("小明");
        g.hello();

        Greet h = () -> "小红"; // Greet 只有一个抽象方法, 可用 lambda
        h.hello();
    }
}', '进阶', '', 74 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '接口 default 与 static 方法');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '接口多继承冲突的解决', '菱形冲突与 Interface.super', '类可以实现多个接口。若两个接口声明了相同签名的 default 方法，编译器报错要求实现类重写该方法消除歧义。

重写时想明确复用某一个接口的实现，用 InterfaceA.super.method() 语法显式选择。

三条优先级规则：类（含父类）的方法优先于接口 default；子接口的 default 优先于父接口；两者都不适用就必须自己重写。这正是 Java 禁止类多继承的原因——菱形继承下实例状态和方法归属无法调和，接口无实例状态所以可以多实现。', '', '进阶', '', 75 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '接口多继承冲突的解决');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '深拷贝的实现方式', '让内外对象完全独立', '浅拷贝只复制最外层对象，内部引用字段仍共享；深拷贝让新旧对象完全独立，改互不影响。

实现方式：递归 clone——每个可变引用字段的类型也实现 Cloneable 并逐层 clone（繁琐易漏）；序列化——对象及所有字段实现 Serializable，用 ObjectOutputStream 写出再读回（代码少但要求全链路可序列化、性能差）；拷贝构造器 new Person(other) 手动逐字段深拷贝（最直观可控）；借助 Jackson 转 JSON 再读回。

选型看对象复杂度与调用频率：热路径上的深拷贝优先考虑拷贝构造器。', '', '进阶', '', 76 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '深拷贝的实现方式');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '成员内部类', '持有外部类引用的 Inner', '成员内部类定义在类内、方法外，像实例字段一样依附于外部类实例：Outer.Inner in = new Outer().new Inner(); 外部类的方法里可直接 new Inner()。

内部类可以访问外部类的全部成员包括 private（编译器生成访问桥方法），代价是每个内部类实例暗中持有外部类引用（合成字段 this$0）——只把内部类对象传出去而外部类实例不再使用时，会造成外部类无法回收的内存泄漏。

成员内部类在 Java 16 前不能声明 static 成员；要在静态上下文创建需先有外部实例。', 'class Outer {
    private String secret = "外部类的私有字段";

    class Inner { // 成员内部类, 持有外部类引用
        void reveal() {
            System.out.println("内部类直接访问: " + secret);
        }
    }

    Inner createInner() {
        return new Inner();
    }
}

class Main {
    public static void main(String[] args) {
        Outer outer = new Outer();
        Outer.Inner in = outer.new Inner(); // 必须通过外部实例创建
        in.reveal();

        Outer.Inner another = outer.createInner();
        another.reveal();
    }
}', '面向对象', '', 77 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '成员内部类');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '局部内部类与匿名内部类', '方法内的类与一次性实现', '局部内部类定义在方法体内，作用域仅限该方法，可以访问方法的局部变量（要求 final 或 effectively final），适合只在单个方法里使用的辅助类型。

匿名内部类没有名字，new 接口/父类() { 实现 } 一步到位，经典场景是 Runnable、Comparator、事件监听器——new Thread(new Runnable() { public void run() {...} })。

Java 8 之后，单抽象方法接口的场景优先用 lambda（更轻量，不生成独立 class 文件的嵌套类）；匿名内部类适合需要重写多个方法、或要携带字段状态的场景。', '', '面向对象', '', 78 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '局部内部类与匿名内部类');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '匿名内部类与 effectively final', '为什么捕获变量不能改', '匿名内部类和 lambda 捕获的局部变量必须是 final 或 effectively final（事实上从未被重新赋值），否则编译错误。

根因：局部变量随方法返回销毁，而内部类对象可能活得更久。编译器把被捕获的变量复制一份存进内部类实例（合成字段 val$xx）。如果允许原变量再改，两份数据就会不一致，所以语言直接禁止修改。

确实需要「可变计数」时，用 final 数组包一层（int[] count = {0}）、AtomicInteger，或干脆定义成字段。lambda 里同理。', '', '进阶', '', 79 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '匿名内部类与 effectively final');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'enum 枚举基础', '类型安全的常量集合', 'enum Season { SPRING, SUMMER, AUTUMN, WINTER } 本质是继承 java.lang.Enum 的 final 类，每个常量都是 public static final 实例，编译器保证全局唯一。

自带方法：values() 返回常量数组、valueOf("SPRING")（非法名抛 IllegalArgumentException）、name()、ordinal()（声明位置，勿用于业务逻辑）。

枚举构造器私有，天然防反射和序列化破坏，是 Effective Java 推荐的单例最佳实现。枚举可用于 switch 并有穷尽检查。', '', '核心', '', 80 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'enum 枚举基础');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '枚举的字段与方法', '让每个常量携带数据', '枚举可以有字段、构造器和方法：enum Planet { EARTH(5.97e24, 6.371e6); private final double mass; Planet(double m, double r) {...} }——常量在声明处传参，构造器必须私有（不写默认就是私有）。

每个常量还可用大括号类体覆盖抽象方法，实现「同一操作、各常量行为不同」的策略：enum Operation { PLUS {...}, MINUS {...}; abstract double apply(double a, double b); }。

常量变体的类体本质是匿名子类。', '', '面向对象', '', 81 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '枚举的字段与方法');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '枚举实现接口', '不能继承类但可以实现接口', 'enum 已隐式继承 java.lang.Enum，单继承决定了它不能再 extends 其他类，但可以自由实现接口：enum Color implements Describable { RED("红色"); public String desc() { return "红色"; } }。

这让枚举融入既有抽象体系，比如让一组错误码枚举实现统一的 ErrorCode 接口，输出统一的 code 和 message。

配合常量类体覆盖抽象方法，可让接口方法按常量呈现不同行为。switch 对枚举有穷尽检查，新增常量后漏改分支会被编译器发现。', '', '进阶', '', 82 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '枚举实现接口');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'EnumSet 与 EnumMap', '位向量与数组实现的高性能容器', 'EnumSet 是枚举专用 Set，底层用位向量（一个 long 的比特位）表示元素在不在，增删查都是位运算，极快且省内存：EnumSet.of(READ, WRITE)、allOf(Color.class)、range(...)。

EnumMap 是枚举专用 Map，底层是数组，key 用 ordinal() 直接索引，无哈希开销，迭代顺序即枚举声明顺序。

典型场景：权限组合（一组 READ/WRITE/EXECUTE 用一个 EnumSet 代替多个 boolean）、按枚举维度统计（EnumMap<Status, Integer>）。', 'import java.util.EnumMap;
import java.util.EnumSet;

class Main {
    enum Permission { READ, WRITE, EXECUTE, DELETE }

    public static void main(String[] args) {
        EnumSet<Permission> perms = EnumSet.of(Permission.READ, Permission.WRITE);
        perms.add(Permission.EXECUTE);
        System.out.println("权限集合: " + perms);
        System.out.println("是否包含 DELETE: " + perms.contains(Permission.DELETE));

        EnumMap<Permission, String> desc = new EnumMap<>(Permission.class);
        desc.put(Permission.READ, "读取数据");
        desc.put(Permission.WRITE, "写入数据");
        System.out.println(desc);

        EnumSet<Permission> all = EnumSet.allOf(Permission.class);
        System.out.println("全部权限: " + all);
    }
}', '集合', '', 83 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'EnumSet 与 EnumMap');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'record 记录类', '一行声明不可变数据载体', 'Java 16 正式引入：record Point(int x, int y) {} 一行声明不可变数据类，编译器自动生成 private final 字段、public 访问器（x() 而非 getX()）、全参构造器、equals/hashCode/toString。

record 隐式 final，不能 extends 其他类，可以实现接口；可声明静态成员、实例方法、紧凑构造器做参数校验（public Point { if (x < 0) throw ...; }）。

字段不可再赋值，天然线程安全，适合 DTO、值对象、Map 的 key、不可变事件。', 'record Point(int x, int y) {
    // 紧凑构造器: 参数校验
    Point {
        if (x < 0 || y < 0) {
            throw new IllegalArgumentException("坐标不能为负");
        }
    }

    double distance() {
        return Math.sqrt(x * x + y * y);
    }
}

class Main {
    public static void main(String[] args) {
        Point p = new Point(3, 4);
        System.out.println(p);          // Point[x=3, y=4], toString 自动生成
        System.out.println("x = " + p.x());
        System.out.println("到原点距离: " + p.distance());
        System.out.println(p.equals(new Point(3, 4))); // true, equals 自动生成
    }
}', '进阶', '', 84 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'record 记录类');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'sealed 密封类', '限制继承白名单', 'Java 17 正式引入：sealed interface Shape permits Circle, Square 显式列出允许的直接子类型；每个子类必须声明为 final、sealed 或 non-sealed，且与密封类同包（或同模块）。

配合 switch 类型模式，编译器知道全部子类型，能做穷尽检查不写 default——密封接口 + record 实现是领域建模的经典组合。

运行期可用 Class.getPermittedSubclasses() 反射获取许可子类。适合表达「种类封闭的层级」，如图形、消息类型、状态机状态。', 'sealed interface Shape permits Circle, Square {}

record Circle(double radius) implements Shape {}
record Square(double side) implements Shape {}

class Main {
    static double area(Shape s) {
        return switch (s) { // 密封类型分支穷尽, 无需 default
            case Circle c -> Math.PI * c.radius() * c.radius();
            case Square sq -> sq.side() * sq.side();
        };
    }

    public static void main(String[] args) {
        System.out.println("圆面积: " + area(new Circle(1)));
        System.out.println("正方形面积: " + area(new Square(2)));
    }
}', '进阶', '', 85 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'sealed 密封类');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '@Override 与 @Deprecated', '最常用的两个内置注解', '@Override 告诉编译器「我打算重写」：如果签名对不上——比如把 toString 写成 tostring、本想重写却写成了重载——编译直接报错，是防手滑的利器，重写方法时必加。

@Deprecated 标记元素已过时，调用处产生编译警告；Java 9 起支持 forRemoval 和 since 属性注明移除计划与版本，配合 javadoc 的 @deprecated 标签说明替代方案（如 Thread.stop 已废弃并建议改用中断机制）。

类似的内置注解还有 @SuppressWarnings、@FunctionalInterface、@SafeVarargs。', '', '核心', '', 86 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '@Override 与 @Deprecated');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '@FunctionalInterface', '函数式接口的身份证', '被标注的接口必须是有且仅有一个抽象方法的函数式接口——default、static、private 方法不算，与 Object 的 public 方法（如 equals）重合的也不算。标注后多写一个抽象方法就编译报错，把约定变成强制。

lambda 和方法引用（String::length、System.out::println）只能赋值给函数式接口类型。

java.util.function 内置常用接口：Function<T,R>、Consumer<T>、Supplier<T>、Predicate<T>，写业务前先查有没有现成的，别重复造轮子。', '', '进阶', '', 87 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '@FunctionalInterface');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '自定义注解', '@interface 声明成员', '用 @interface 定义注解：@interface MyAnno { String value() default ""; int count(); }。成员以无参方法形式声明，返回类型限定为基本类型、String、Class、枚举、注解及以上类型的数组。

使用时 @MyAnno(count = 3)，名为 value 的成员可省略属性名。注解本身不携带任何逻辑，需要处理器赋予意义：编译期的 Annotation Processor（如 Lombok、MapStruct）或运行期反射扫描（如 Spring、JUnit）。

设计注解时先想清楚由谁来消费、在什么时机消费。', '', '进阶', '', 88 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '自定义注解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '元注解', '修饰注解的注解', '@Target 限定注解可标注的位置：ElementType.TYPE、METHOD、FIELD、PARAMETER、TYPE_USE 等，可多个并用。

@Retention 决定保留策略：SOURCE（编译期丢弃，如 @Override）、CLASS（默认，进字节码但反射读不到）、RUNTIME（运行期可反射读取——框架注解都是它）。

@Documented 让注解出现在 javadoc；@Inherited 让子类继承父类的类级注解（只影响类）；@Repeatable（Java 8）允许同一位置重复标注。', '', '进阶', '', 89 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '元注解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '反射读取注解', '框架扫描注解的原理', '只有 @Retention(RUNTIME) 的注解才能在运行期读到。入口是反射对象：Class、Method、Field 都实现了 AnnotatedElement，提供 getAnnotation、getAnnotations、isAnnotationPresent 等方法。

典型流程：clazz.getMethod("run") 拿到 Method，getAnnotation 读注解属性——Spring 的 @Autowired、JUnit 的 @Test 底层都是「扫描 + 读取 + 反射调用」。

注解信息在运行期只读，无法修改已加载类的注解。', 'import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.reflect.Method;

@Retention(RetentionPolicy.RUNTIME) // 必须 RUNTIME 才能反射读取
@interface Label {
    String value();
}

class Service {
    @Label("用户查询")
    void query() {
        System.out.println("查询用户...");
    }
}

class Main {
    public static void main(String[] args) throws Exception {
        Method m = Service.class.getDeclaredMethod("query");
        if (m.isAnnotationPresent(Label.class)) {
            Label label = m.getAnnotation(Label.class);
            System.out.println("读到注解: " + label.value());
            m.invoke(new Service()); // 反射调用
        }
    }
}', '进阶', '', 90 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '反射读取注解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Checked 与 Unchecked 异常', '受检与非受检的分界线', 'Throwable 分两支：Error（OOM、StackOverflowError 等严重问题，不应捕获）和 Exception。

Exception 中，RuntimeException 及其子类（NPE、IllegalArgumentException 等）是 Unchecked，不强制处理，多代表编程错误；其余 Checked 异常（IOException、SQLException）必须 catch 或 throws 声明，代表可恢复的外部问题。

Checked 因传染性强饱受批评，Spring 大量将其转译为 Unchecked 异常。', '', '核心', '', 91 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Checked 与 Unchecked 异常');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'try-catch-finally 执行顺序', 'return 之前 finally 必执行', '流程：try 中抛异常 → 自上而下找第一个匹配的 catch（子类异常要放前面）→ 无论是否异常，finally 总会执行（除非 System.exit 或线程被强杀）→ 之后方法返回或继续上抛。

关键细节：finally 在 return 之前执行，若 finally 里写 return 会覆盖 try 的返回值并吞掉异常——阿里规范明确禁止。catch 捕获不到时异常沿调用栈上抛，由上层或默认处理器打印堆栈。

性能上 try-catch 有轻微成本，不要把 try 包在热循环体内。', 'class Main {
    static int demo(int n) {
        try {
            System.out.println("try 块");
            if (n == 0) {
                throw new ArithmeticException("除零");
            }
            return 100 / n;
        } catch (ArithmeticException e) {
            System.out.println("catch: " + e.getMessage());
            return -1;
        } finally {
            System.out.println("finally 总会执行"); // 在 return 之前运行
        }
    }

    public static void main(String[] args) {
        System.out.println("结果: " + demo(2));
        System.out.println("结果: " + demo(0));
    }
}', '核心', '', 92 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'try-catch-finally 执行顺序');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'try-with-resources', '自动关闭资源', 'Java 7 语法：try (BufferedReader br = Files.newBufferedReader(path)) { ... }——try 结束时自动调用 close()，多个资源按声明逆序关闭，不用再手写 finally。

资源须实现 AutoCloseable（或其子接口 Closeable）。JDK 的流、JDBC 连接、Scanner 都实现了。

细节：try 体与 close 同时抛异常时，close 的异常作为 suppressed 挂在主异常上（e.getSuppressed() 查看），不再掩盖根因。', 'class Resource implements AutoCloseable {
    private final String name;

    Resource(String name) {
        this.name = name;
        System.out.println("打开资源: " + name);
    }

    void use() {
        System.out.println("使用资源: " + name);
    }

    @Override
    public void close() {
        System.out.println("自动关闭: " + name);
    }
}

class Main {
    public static void main(String[] args) {
        try (Resource r1 = new Resource("数据库连接");
             Resource r2 = new Resource("文件流")) {
            r1.use();
            r2.use();
        } // 自动逆序关闭, 无需手写 finally
        System.out.println("try 块结束");
    }
}', '核心', '', 93 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'try-with-resources');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'multi-catch 多异常捕获', '一个 catch 捕获多种异常', 'Java 7 允许 catch (IOException | SQLException e) 一次捕获多种异常，处理逻辑相同时省去重复 catch 块。

限制：几种异常不能是父子关系——catch (IOException | FileNotFoundException) 编译错误，因为子类已被父类覆盖；multi-catch 中的 e 是隐式 final，不能再赋值。

通用规则不变：catch 自上而下，具体的在前、宽泛的在后，顺序错了编译器报「already caught」。', '', '核心', '', 94 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'multi-catch 多异常捕获');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '自定义异常', '业务异常该继承谁', '继承 Exception 得到受检异常，继承 RuntimeException 得到非受检异常。业务异常（参数错误、库存不足、余额不够）建议继承 RuntimeException，避免 checked 异常的传染性。

惯例：命名以 Exception 结尾；提供带 message 和 cause 的构造器；可携带上下文业务字段（订单号、差额），便于日志排查和上层精细化处理。

分层建议：DAO/Service 抛业务异常，Controller 层由全局异常处理器（@RestControllerAdvice）统一转成友好响应，绝不把堆栈直接抛给前端或用户。', 'class InsufficientBalanceException extends RuntimeException {
    private final double balance;
    private final double amount;

    InsufficientBalanceException(double balance, double amount) {
        super("余额不足: 余额=" + balance + ", 需要=" + amount);
        this.balance = balance;
        this.amount = amount;
    }

    double deficit() {
        return amount - balance;
    }
}

class Main {
    static void withdraw(double balance, double amount) {
        if (amount > balance) {
            throw new InsufficientBalanceException(balance, amount);
        }
        System.out.println("取款成功: " + amount);
    }

    public static void main(String[] args) {
        withdraw(100, 50);
        try {
            withdraw(100, 200);
        } catch (InsufficientBalanceException e) {
            System.out.println(e.getMessage());
            System.out.println("还差: " + e.deficit());
        }
    }
}', '核心', '', 95 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '自定义异常');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '异常链与 cause', '别把根因弄丢了', 'catch 到低层异常后要抛高层业务异常时，务必把原异常作为 cause 传入：throw new ServiceException("查询用户失败", e)。这样日志会打印完整的 Caused by: 链，可从最底层根因逐层回溯。

最常见的反模式是 throw new ServiceException("查询失败")——把原始异常丢进黑洞，线上排障只能靠猜。getCause() 读取原因，initCause 只能设置一次。

配套：Thread.setDefaultUncaughtExceptionHandler 可兜底未捕获异常，避免线程悄悄死掉。', '', '进阶', '', 96 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '异常链与 cause');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '异常处理最佳实践', '十条军规', '核心原则：不用异常控制业务流程（异常构造含堆栈填充，慢且语义错误）；catch 了就要处理或记录，严禁空 catch 吞异常；捕获具体异常而非 Exception/Throwable。

不要靠捕获 NPE 来「防错」，那是掩盖 bug，应从源头修复；记日志用 log.error("操作失败", e) 带上异常对象，别只打印 getMessage()。

其他：优先 try-with-resources 管资源；方法签名不滥用 throws Exception；异常消息带上下文（哪个订单、什么参数）；对外接口屏蔽内部异常细节。', '', '进阶', '', 97 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '异常处理最佳实践');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Error 与 Exception 的区别', '两个分支的分工', 'Error 表示 JVM 级别的严重问题：OutOfMemoryError、StackOverflowError、NoClassDefFoundError 等，应用代码通常无法恢复，不应 catch——捕获了也多半处理不了。

Exception 是程序可以也应该处理的异常。特例：Netty 等中间件会 catch Throwable 防止工作线程静默死亡，属于框架层的谨慎做法，业务代码不要模仿。

AssertionError 由 assert 抛出，属于 Error——这提示断言失败是「程序写错了」而非业务异常。', '', '进阶', '', 98 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Error 与 Exception 的区别');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '断言 assert', '开发期的自校验开关', 'assert condition : message; 用于在开发期检查「绝不应该发生」的情况：switch 不可能到达的 default、私有方法的前置条件、算法中间状态的不变量。

运行时需加 -ea（enable assertions）才生效，默认关闭——所以 assert 绝对不能替代参数校验：公网接口的入参校验必须显式抛 IllegalArgumentException，否则生产环境默认无断言时错误数据会静默通过。

断言失败抛 AssertionError。注意 JUnit 的 assertEquals 是测试框架的独立断言体系，与语言关键字 assert 不是一回事。', 'class Main {
    static int divide(int a, int b) {
        assert b != 0 : "除数不能为 0, b=" + b; // 需 -ea 才生效
        return a / b;
    }

    public static void main(String[] args) {
        System.out.println(divide(10, 2));
        try {
            divide(10, 0);
        } catch (AssertionError e) { // 开启 -ea 时走到这里
            System.out.println("断言失败: " + e.getMessage());
        } catch (ArithmeticException e) { // 未开启 -ea 时走到这里
            System.out.println("断言被跳过, 运行期异常: " + e.getMessage());
        }
    }
}', '进阶', '', 99 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '断言 assert');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '重写 equals 的规范', '自反、对称、传递、一致、非空', '有效 equals 五原则：自反、对称（x.equals(y) 当且仅当 y.equals(x)）、传递、一致、对 null 返回 false 而非抛异常。

标准套路：if (this == o) return true; if (!(o instanceof User u)) return false; 再逐字段比较（引用字段用 Objects.equals）。instanceof 天然对称且 null 安全。

getClass() 还是 instanceof 是经典争论，涉及继承时按 Effective Java 建议选定并保持。重写 equals 必须同时重写 hashCode。', 'import java.util.Objects;

class User {
    private final int id;
    private final String name;

    User(int id, String name) {
        this.id = id;
        this.name = name;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) {
            return true;
        }
        if (!(o instanceof User other)) { // instanceof 自带 null 检查
            return false;
        }
        return id == other.id && Objects.equals(name, other.name);
    }

    @Override
    public int hashCode() {
        return Objects.hash(id, name);
    }
}

class Main {
    public static void main(String[] args) {
        User a = new User(1, "Tom");
        User b = new User(1, "Tom");
        User c = new User(2, "Tom");
        System.out.println(a.equals(b)); // true
        System.out.println(a.equals(c)); // false
        System.out.println(a.hashCode() == b.hashCode()); // true
        System.out.println(a.equals(null)); // false, 不抛异常
    }
}', '核心', '', 100 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '重写 equals 的规范');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Objects.equals 空安全比较', 'JDK 7 的空指针救星', 'Objects.equals(a, b) 等价于 (a == null) ? (b == null) : a.equals(b)——两个 null 视为相等，告别 if (a != null && a.equals(b)) 的样板代码。

配套工具：Objects.hash(fields...) 生成 hashCode；Objects.requireNonNullElse(obj, default) 提供默认值；isNull/nonNull 配合 Stream 过滤。

String 忽略大小写用 equalsIgnoreCase，注意它对某些 Unicode 字符有语言环境陷阱。', '', '核心', '', 101 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Objects.equals 空安全比较');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '字符串比较 compareTo', '字典序与返回值的误解', 'String 实现 Comparable<String>，compareTo 按 Unicode 码点逐字符比较，返回负、零、正整数——不要假设返回 -1/0/1，判断用 compareTo(...) < 0 或 > 0。

规则：先比公共前缀，前缀相同则短者排前面。"apple".compareTo("banana") < 0；忽略大小写用 compareToIgnoreCase。

中文按 UTF-16 编码值排序而非拼音，需要拼音排序用 Collator.getInstance(Locale.CHINA)。数字字符串也有坑："10".compareTo("9") < 0。', '', '字符串', '', 102 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '字符串比较 compareTo');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'String 与 char 数组互转', 'toCharArray 与 new String', '"abc".toCharArray() 返回 char[] 副本，修改数组不影响原串；反向用 new String(charArray) 或 new String(chars, offset, count)。

处理密码等敏感数据时推荐 char[] 而非 String：String 不可变且可能驻留常量池，明文会一直留在堆里直到 GC，无法主动擦除；char[] 用后可 Arrays.fill 置零。

其他 Unicode 处理方法：getChars、codePointAt、offsetByCodePoints 等。', '', '字符串', '', 103 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'String 与 char 数组互转');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '字段没有多态', 'a.x 取的是编译期类型的字段', '多态只作用于实例方法。class A { int x = 1; } class B extends A { int x = 2; }，A a = new B(); 时 a.x 输出 1 而不是 2——字段是「隐藏」而非「重写」，绑定发生在编译期，取决于引用的声明类型。

静态方法同理，也没有多态。这是「多态」面试题最常见的陷阱：方法调用看运行时类型，字段访问看编译时类型。

规避方法：字段一律 private，通过实例方法暴露状态；确实需要多态行为时，在父类声明抽象方法让子类各自实现。', '', '进阶', '', 104 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '字段没有多态');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '静态嵌套类', '不持有外部实例的 Nested', '用 static 修饰的内部类是静态嵌套类：不持有外部类实例引用，可独立创建 new Outer.Nested()，只能直接访问外部类的静态成员。

与成员内部类的核心区别就是「有没有外部实例引用」——这也意味着静态嵌套类不会造成外部类泄漏。

典型应用：Builder 模式（User.Builder）、Map.Entry、缓存条目等「逻辑上属于外部类、但不需要访问其实例状态」的类型。经验法则：内部类默认写成静态嵌套类，确需访问外部实例再改回成员内部类。', '', '进阶', '', 105 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '静态嵌套类');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '构造器私有化', '单例与工具类的守门员', '构造器设为 private 后外部无法 new，两大应用：单例模式——私有构造 + 私有静态实例 + 公有静态获取方法（要防反射和序列化破坏，枚举单例最稳）；工具类禁止实例化——Arrays、Collections、Objects 的构造器都是 private。

工厂方法配合私有构造器可严格控制实例创建：LocalDate.of()、Optional.of()、List.of() 都是这个套路，还能顺便做缓存（如 IntegerCache）。

反射 setAccessible 仍能绕过私有构造器，安全场景需借助模块系统防御。', '', '面向对象', '', 106 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '构造器私有化');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Object 是所有类的根', '每个类都隐式 extends Object', 'Java 中所有类直接或间接继承 java.lang.Object：不写 extends 就是 extends Object。因此任何对象都拥有 getClass、hashCode、equals、toString、clone、wait/notify/notifyAll 等方法。

wait/notify 必须与 synchronized 配合（调用前须持有该对象的锁），是线程等待-通知的原始机制，现在更多用 java.util.concurrent 的 Lock/Condition。

泛型出现前 Object 是所有容器的元素类型；基本类型不是对象，靠包装类桥接进对象世界。', '', '核心', '', 107 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Object 是所有类的根');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '@SuppressWarnings 抑制警告', '小范围精准消除警告', '@SuppressWarnings("unchecked") 抑制特定编译警告，常见取值："unchecked"（未经检查的泛型转换）、"deprecation"（使用了过时 API）、"rawtypes"（用了原生类型）、"unused"（未使用的变量）、"all"。

可标注在类、方法、字段、局部变量、甚至语句块对应的变量声明上，原则是作用域越小越好——能标在局部变量就不标在类上。

抑制之前先确认警告确实无害：警告往往提示真实问题（比如 unchecked 可能埋着 ClassCastException），无脑压制等于掩耳盗铃。', '', '进阶', '', 108 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '@SuppressWarnings 抑制警告');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '集合框架全景图', 'Collection 与 Map 两大体系一张图看懂', 'Java 集合框架分为两大根接口：Collection 与 Map。Collection 派生出 List（有序可重复，如 ArrayList、LinkedList）、Set（去重，如 HashSet、TreeSet）、Queue 与 Deque（队列，如 PriorityQueue、ArrayDeque）；Map 独立成体系存键值对，常见实现有 HashMap、LinkedHashMap、TreeMap、ConcurrentHashMap。

接口与实现分离是核心设计：声明时用接口类型（如 List<String> list = new ArrayList<>()），实现可随时替换。Collections 与 Arrays 两个工具类提供排序、查找、包装等静态方法。

选型口诀：随机访问多选 ArrayList，头尾插删选 ArrayDeque，去重选 HashSet，要排序选 TreeSet 或 TreeMap，键值默认 HashMap，并发场景用 ConcurrentHashMap。', '', '集合', '', 109 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '集合框架全景图');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'ArrayList 扩容机制', '1.5 倍扩容与 Arrays.copyOf 拷贝', 'ArrayList 底层是 Object[] 数组，默认容量 10，且是懒分配：空构造创建的列表要到第一次 add 才真正分配数组（JDK8 起）。

容量不足时 grow() 方法扩容：新容量 = 旧容量 + (旧容量 >> 1)，即 1.5 倍，再用 Arrays.copyOf 把旧数组整体复制到新数组，这是一次 O(n) 操作。频繁扩容会拖累性能，预估元素个数时应通过 new ArrayList<>(capacity) 或 ensureCapacity() 预设容量。

最大容量为 Integer.MAX_VALUE - 8；size 与容量是两个概念，size() 返回元素个数，容量是内部数组长度，trimToSize() 可把容量裁剪到与 size 一致以省内存。', 'import java.util.ArrayList;

class Main {
    public static void main(String[] args) {
        ArrayList<Integer> list = new ArrayList<>(4);
        for (int i = 1; i <= 10; i++) {
            list.add(i);
        }
        System.out.println("size=" + list.size());
        list.ensureCapacity(100);
        list.trimToSize();
        System.out.println("trim 后仍可读: " + list.get(9));
        System.out.println("是否包含 5: " + list.contains(5));
    }
}
', '集合', '', 110 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'ArrayList 扩容机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'ArrayList 的 fail-fast 机制', 'modCount 如何发现并发修改', 'ArrayList 内部维护一个 transient int modCount 字段，每次结构性修改（add、remove、clear 等）都会使其加一。创建迭代器时会把当时的 modCount 存入 expectedModCount，迭代过程中每次 next() 前检查两者是否相等，不等则抛出 ConcurrentModificationException，这就是 fail-fast。

它的目的是尽早暴露"遍历的同时修改集合"这一编程错误，而不是保证线程安全。注意：通过集合自身的 remove() 删除也会修改 modCount，同样触发异常。

正确做法：删除用迭代器的 it.remove()（它会同步 expectedModCount），或直接用 Collection.removeIf(Predicate) 批量删除，既安全又简洁。', 'import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

class Main {
    public static void main(String[] args) {
        List<String> list = new ArrayList<>(List.of("a", "b", "c"));
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            if (it.next().equals("b")) {
                it.remove();
            }
        }
        System.out.println("迭代器安全删除: " + list);
        list.removeIf(s -> s.equals("c"));
        System.out.println("removeIf 删除: " + list);
    }
}
', '集合', '', 111 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'ArrayList 的 fail-fast 机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'LinkedList 双向链表结构', 'Node 节点 prev/next 与双端指针', 'LinkedList 底层是双向链表：内部类 Node 包含 item、prev、next 三个字段，链表持有 first 与 last 两个头尾指针，因此头尾插入删除都是 O(1)。

它同时实现了 List 与 Deque 两个接口，所以既能当列表又能当队列和栈。但按下标访问 get(i) 需要从头或尾遍历，复杂度 O(n)；源码会判断 index 是否小于 size 的一半来决定从哪头开始走，这叫二分就近遍历。

每个节点除了数据还要额外存两个引用，内存开销明显大于 ArrayList。所谓"LinkedList 插入快"只在已定位到节点时成立，定位本身仍是 O(n)，实际开发中纯插入性能优势并不像传说中那么大。', '', '集合', '', 112 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'LinkedList 双向链表结构');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'LinkedList 玩转 Deque', 'offerFirst 与 pollLast 双端操作', 'Deque（双端队列）在两端都支持插入和删除。LinkedList 实现了 Deque：offerFirst/offerLast 从两端入队，pollFirst/pollLast 从两端出队，peekFirst/peekLast 查看不删除。

当栈用时用 push/pop/peek，push 等价于 addFirst；当队列用时用 offer/poll，入尾出首。对应的 add/remove/element 系列在失败时抛异常，offer/poll/peek 系列返回特殊值，推荐使用后者。

与 ArrayDeque 对比：LinkedList 允许存 null、容量无上限但每个元素有节点开销；ArrayDeque 基于循环数组更快更省内存但不允许 null。没有特殊理由时双端队列优先 ArrayDeque。', 'import java.util.Deque;
import java.util.LinkedList;

class Main {
    public static void main(String[] args) {
        Deque<String> deque = new LinkedList<>();
        deque.offerFirst("b");
        deque.offerFirst("a");
        deque.offerLast("c");
        System.out.println("队首: " + deque.peekFirst());
        System.out.println("队尾: " + deque.peekLast());
        System.out.println("弹出: " + deque.pollFirst());
        System.out.println("剩余: " + deque);
    }
}
', '集合', '', 113 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'LinkedList 玩转 Deque');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'ArrayList 与 LinkedList 选型', '随机访问与插入删除的真实成本', 'ArrayList 基于数组：get/set 随机访问 O(1)，尾部追加均摊 O(1)，中间插入要数组拷贝 O(n)，内存紧凑对 CPU 缓存友好。LinkedList 基于双向链表：头尾插入删除 O(1)，按下标访问 O(n)，每个节点多两个引用字段。

多数业务场景是"读多、尾部写、按下标或遍历访问"，这正是 ArrayList 的主场，所以经验法则是默认 ArrayList。LinkedList 只在"已持有节点引用的频繁增删"或需要 Deque 语义且允许 null 时才有优势。

真实的中间插入基准测试里 LinkedList 常常比 ArrayList 还慢，因为定位节点就要 O(n)。队列场景现代写法是 ArrayDeque，而不是 LinkedList。', '', '集合', '', 114 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'ArrayList 与 LinkedList 选型');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Vector 与 Stack 为何淘汰', '全方法 synchronized 的历史包袱', 'Vector 是 JDK1.0 遗留类，每个 public 方法都加 synchronized，锁粒度大到整个对象，多线程下竞争激烈、单线程下白白付出同步成本。它的扩容策略是翻倍（2 倍），也与 ArrayList 的 1.5 倍不同。

Stack 继承 Vector，语义更加混乱：作为"栈"却暴露了 add、insertElementAt、get 等随意访问任意位置的方法，破坏了栈的抽象。继承体系一旦发布就无法收回，这是 Java 集合设计史上著名的教训。

替代方案：同步列表用 Collections.synchronizedList(new ArrayList<>()) 或 CopyOnWriteArrayList；栈一律改用 Deque 接口加 ArrayDeque 实现，方法语义干净且性能更好。', '', '集合', '', 115 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Vector 与 Stack 为何淘汰');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'HashMap 哈希扰动函数', '高 16 位异或低 16 位的作用', 'HashMap 定位桶的下标公式是 (n - 1) & hash，n 是表长（始终为 2 的幂）。问题是当表长较小时，比如 16，只有 hash 的低 4 位参与运算，高位完全被浪费，哈希质量差的 key 会大量挤进少数桶。

JDK8 的扰动函数：hash = h ^ (h >>> 16)，把自己的高 16 位异或到低 16 位上，让高位信息也参与桶定位，显著降低冲突概率。扰动只做一次位移加一次异或，计算成本极低。

好的 hashCode 依然是基础：key 对象应保证 equals 相等则 hashCode 相等，且哈希值分布均匀。String 的 hashCode 用 31 为底的滚动哈希，就是兼顾速度与分布的经典实现。', '', '集合', '', 116 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'HashMap 哈希扰动函数');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'HashMap 链表树化机制', '链表长度 8 与表长 64 两个阈值', '哈希冲突时同桶元素以链表存放，查询退化为 O(n)。JDK8 引入树化：当链表长度达到 TREEIFY_THRESHOLD = 8，并且表长度不小于 MIN_TREEIFY_CAPACITY = 64 时，链表转为红黑树，查询降为 O(log n)。

为什么表长小于 64 时不树化而是先扩容？因为此时冲突多半是因为表太小，扩容 rehash 就能打散元素，树化反而增加复杂度。8 这个值来自泊松分布统计：负载因子 0.75 下链表长度到 8 的概率约为亿分之六，正常哈希几乎不会触发，树化更多是防御恶意哈希攻击（哈希洪水）。

树节点是 TreeNode，红黑树在元素减少时还会退化：长度降到 UNTREEIFY_THRESHOLD = 6 时转回链表，避免频繁的树形维护。', '', '集合', '', 117 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'HashMap 链表树化机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'HashMap 扩容流程', '2 倍扩容与高位拆分的巧妙设计', 'HashMap 的负载因子默认 0.75，扩容阈值 threshold = 容量 × 0.75。当 put 后 size 超过 threshold 就触发 resize，容量翻倍（16→32→64），容量翻倍保证桶下标公式 (n-1)&hash 依然高效。

JDK8 的 rehash 很巧妙：因为容量翻倍后新掩码只比旧的多一个高位 bit，所以每个节点的新位置只有两种可能——要么留在原下标，要么移动到下标 + 旧容量的位置。源码用 (e.hash & oldCap) == 0 判断高位是 0 还是 1，直接分流到 lo 链和 hi 链，无需重新计算 hash。

扩容是 O(n) 的重操作，且 put 触发扩容时持有数据迁移成本。能预估容量就传初始容量（注意传的是容量不是阈值），避免多次扩容。多线程下扩容不是线程安全的，并发场景必须用 ConcurrentHashMap。', '', '集合', '', 118 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'HashMap 扩容流程');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'HashMap JDK7 与 JDK8 差异', '头插法成环与尾插法树化', '结构差异：JDK7 是数组 + 链表；JDK8 是数组 + 链表 + 红黑树，链表长度 8 且表长 64 时树化。

插入方式：JDK7 用头插法，新节点插到链表头部，多线程同时扩容时链表可能形成环，导致 get 时 CPU 100% 死循环；JDK8 改为尾插法，保持链表原有顺序，消除了成环问题，但 HashMap 依然不是线程安全的。

hash 计算：JDK7 对 hashCode 做多次扰动（4 次位运算 + 5 次异或），JDK8 简化为一次 h ^ (h >>> 16)。扩容时机：JDK7 先判断扩容再插入，JDK8 先插入，插入后 size 超阈值再扩容。JDK8 的 Entry 改名 Node，整体细节优化很多。', '', '集合', '', 119 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'HashMap JDK7 与 JDK8 差异');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'LinkedHashMap 实现 LRU', '双向链表记访问顺序自动淘汰', 'LinkedHashMap 继承 HashMap，额外维护一条贯穿所有 Entry 的双向链表，记录元素顺序。构造器第三个参数 accessOrder 为 true 时按"最近访问"排序：每次 get 或 put 都把该节点移到链表尾部，头部就是最久未使用的元素。

重写 removeEldestEntry 方法并让它返回 size() > 容量，put 之后 HashMap 会自动删除链表头部（最老）的节点，一个标准 LRU 缓存就诞生了。

LinkedHashMap 不是线程安全的，多线程共享要外加同步或改用带锁方案。Guava 的 Cache、Caffeine 是更完整的缓存实现，但 LinkedHashMap 方案零依赖、代码量小，适合轻量场景。', 'import java.util.LinkedHashMap;
import java.util.Map;

class Main {
    public static void main(String[] args) {
        Map<Integer, String> lru = new LinkedHashMap<>(16, 0.75f, true) {
            @Override
            protected boolean removeEldestEntry(Map.Entry<Integer, String> eldest) {
                return size() > 3;
            }
        };
        lru.put(1, "一");
        lru.put(2, "二");
        lru.put(3, "三");
        lru.get(1);
        lru.put(4, "四");
        System.out.println("淘汰最久未用后: " + lru.keySet());
    }
}
', '集合', '', 120 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'LinkedHashMap 实现 LRU');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'TreeMap 红黑树原理', '自平衡二叉搜索树保证 O(log n)', 'TreeMap 底层是红黑树：一种自平衡的二叉搜索树。每条规则都为平衡服务——节点非红即黑、根节点必黑、红色节点的孩子必黑（不存在连续红）、任意节点到叶子的所有路径黑节点数相同。

插入或删除破坏了规则，就通过左旋、右旋和变色恢复平衡，保证树高始终在 O(log n)。因此 TreeMap 的 put、get、remove 都是 O(log n)，且不需要 hashCode，只依赖 key 的比较结果（compareTo 或 Comparator）。

与 HashMap 对比：TreeMap 键有序、范围查询强（subMap、headMap、tailMap、ceilingKey），但单点操作慢于 HashMap 的 O(1)。key 必须可比较，否则 put 时抛 ClassCastException。', '', '集合', '', 121 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'TreeMap 红黑树原理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'TreeMap 排序规则定制', 'Comparator 构造参数与导航方法', 'TreeMap 有两种排序方式：key 实现 Comparable 使用自然排序；构造时传入 Comparator 定制排序，如按字符串长度、按业务字段排序。Comparator 只在创建时指定，之后整棵树按它维护。

TreeMap 实现了 NavigableMap，提供丰富的导航方法：firstKey/lastKey 取最值，ceilingKey 找大于等于的最小键，floorKey 找小于等于的最大键，subMap/headMap/tailMap 截取区间视图，pollFirstEntry 弹出首项。

注意 Comparator 的一致性：如果 compare 返回 0 但 equals 为 false，TreeMap 会把它们当作同一个键（后 put 覆盖先 put 的 value），这可能与直觉不符，定制排序时要想清楚并列怎么处理。', 'import java.util.Comparator;
import java.util.TreeMap;

class Main {
    public static void main(String[] args) {
        TreeMap<String, Integer> byLen = new TreeMap<>(
                Comparator.comparingInt(String::length).thenComparing(Comparator.naturalOrder()));
        byLen.put("ccc", 3);
        byLen.put("a", 1);
        byLen.put("bb", 2);
        System.out.println(byLen);
        System.out.println("第一个键: " + byLen.firstKey());
        System.out.println("大于等于 bb 的键: " + byLen.ceilingKey("bb"));
    }
}
', '集合', '', 122 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'TreeMap 排序规则定制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Hashtable 与 ConcurrentHashMap 对比', '全表锁与桶级锁的并发差距', 'Hashtable 是 JDK1.0 遗留类，所有方法都加 synchronized，相当于全表一把锁：一个线程 put 时其他所有读写全部阻塞，并发度极低。它不允许 null 键和 null 值。

ConcurrentHashMap 是 java.util.concurrent 的并发哈希表：JDK8 采用 CAS + synchronized 锁单个桶的头节点，锁粒度从全表细化到一个桶，不同桶的操作完全并行；读取完全不加锁，靠 volatile 保证可见性。同样不允许 null 键值（避免与"不存在"歧义）。

复合操作是 CHM 的杀手锏：putIfAbsent、computeIfAbsent、merge、replace 都是原子操作，不用自己加锁。多线程共享 Map 一律用 ConcurrentHashMap，Hashtable 只存在于老代码中。', '', '集合', '', 123 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Hashtable 与 ConcurrentHashMap 对比');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'HashSet 去重原理', '元素作 HashMap 的 key', 'HashSet 底层就是一个 HashMap：构造时 new 一个 HashMap，add(e) 实际是 map.put(e, PRESENT)，其中 PRESENT 是一个共享的静态 Object 常量。元素本身作为 key 存放，value 无意义，所以 HashSet 的去重能力完全来自 HashMap 的 key 唯一性。

判断重复依赖 hashCode 与 equals 两个方法：先比哈希定位桶，再用 equals 逐一确认。自定义对象想正确去重，必须同时重写这两个方法，且遵守"equals 相等则 hashCode 相等"的约定，否则同一个逻辑对象会存进两份。

HashSet 不保证迭代顺序；要插入序选 LinkedHashSet，要排序选 TreeSet。contains、add、remove 都是均摊 O(1)。', 'import java.util.HashSet;
import java.util.Set;

class Main {
    record Point(int x, int y) {}

    public static void main(String[] args) {
        Set<Point> set = new HashSet<>();
        set.add(new Point(1, 2));
        set.add(new Point(1, 2));
        set.add(new Point(3, 4));
        System.out.println("去重后大小: " + set.size());
        Set<String> words = new HashSet<>(Set.of("apple", "banana"));
        System.out.println("包含 apple: " + words.contains("apple"));
        System.out.println("删除 banana: " + words.remove("banana"));
    }
}
', '集合', '', 124 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'HashSet 去重原理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'TreeSet 与 TreeMap 的渊源', '元素作 key 的有序集合', 'TreeSet 底层是 TreeMap：构造时 new 一个 TreeMap，add(e) 即 map.put(e, PRESENT)。元素作为 key 存入红黑树，因此 TreeSet 天然有序，add、remove、contains 都是 O(log n)。

排序规则与 TreeMap 一致：元素实现 Comparable 走自然排序，或构造 TreeSet 时传入 Comparator。注意比较结果为 0 的元素会被视为重复而丢弃，所以 Comparator 要能区分所有元素，否则"排序字段相同"的对象会莫名其妙丢失。

TreeSet 实现了 NavigableSet：first/last 取最值，ceiling/floor 找邻近元素，subSet/headSet/tailSet 截取区间，pollFirst 弹出最小值。自然排序模式下不允许存 null（compareTo 会抛 NPE）。', '', '集合', '', 125 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'TreeSet 与 TreeMap 的渊源');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'LinkedHashSet 保持插入序', '去重同时记住先后顺序', 'LinkedHashSet 继承 HashSet，内部把 HashMap 换成 LinkedHashMap，靠 Entry 之间的双向链表记住插入顺序，迭代顺序与添加顺序一致。

它解决的是"既要 HashSet 的去重和 O(1) 查找，又要可预测的遍历顺序"这一常见需求，比如对一批 ID 去重后按原顺序返回。代价是每个节点多维护两个引用，内存略高。

典型应用：用 new LinkedHashSet<>(list) 给 ArrayList 去重且保序，再 new ArrayList<>(set) 转回列表，一行完成；也常用在需要稳定输出的场景，避免 HashSet 哈希序导致的输出抖动。', '', '集合', '', 126 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'LinkedHashSet 保持插入序');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'EnumSet 与 EnumMap 极致性能', '位向量与数组索引的特化实现', 'EnumSet 用位向量存枚举：枚举总数不超过 64 时用 RegularEnumSet，一个 long 的每个 bit 对应一个枚举常量的 ordinal；超过 64 用 JumboEnumSet 的 long 数组。add/remove/contains 都是位运算，速度接近裸数组，内存极小。

EnumMap 内部是一个 Object 数组，下标就是枚举的 ordinal，查找写入 O(1) 且无需哈希计算，遍历顺序就是枚举声明顺序。

两者都要求构造时知道枚举类型（EnumSet.noneOf(Day.class)、new EnumMap<>(Day.class)）。EnumSet 还提供 of、allOf、complementOf、range 等工厂方法。只要键或元素是枚举，就应该用它们而不是 HashSet/HashMap。', 'import java.util.EnumMap;
import java.util.EnumSet;
import java.util.Map;
import java.util.Set;

class Main {
    enum Day { MON, TUE, WED, THU, FRI, SAT, SUN }

    public static void main(String[] args) {
        Set<Day> weekend = EnumSet.of(Day.SAT, Day.SUN);
        Set<Day> workdays = EnumSet.complementOf(EnumSet.copyOf(weekend));
        System.out.println("工作日: " + workdays);
        Map<Day, String> plan = new EnumMap<>(Day.class);
        plan.put(Day.MON, "例会");
        plan.put(Day.FRI, "复盘");
        System.out.println(plan);
    }
}
', '集合', '', 127 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'EnumSet 与 EnumMap 极致性能');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'ArrayDeque 替代 Stack', '循环数组实现的栈与队列', 'ArrayDeque 基于循环数组（head/tail 两个下标环绕），同时实现栈与队列语义：push/pop/peek 当栈，offer/poll/peek 当队列，addFirst/pollLast 等操作两端。

它比 Stack 快：没有 synchronized 开销；比 LinkedList 省内存：没有节点对象，只有数组。初始容量 16，满时翻倍扩容。明确不允许存 null——null 被保留为"空"的语义标记。

Java 官方文档明确建议：需要栈结构时使用 Deque 而不是遗留的 Stack 类。算法题里的括号匹配、表达式求值、DFS，用 ArrayDeque 配合 push/pop 即可，声明类型用 Deque 接口。', 'import java.util.ArrayDeque;
import java.util.Deque;

class Main {
    public static void main(String[] args) {
        Deque<String> stack = new ArrayDeque<>();
        stack.push("第一");
        stack.push("第二");
        stack.push("第三");
        System.out.println("弹栈: " + stack.pop());
        Deque<Integer> queue = new ArrayDeque<>();
        queue.offer(1);
        queue.offer(2);
        System.out.println("出队: " + queue.poll());
        System.out.println("栈中剩余: " + stack);
    }
}
', '集合', '', 128 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'ArrayDeque 替代 Stack');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'PriorityQueue 优先队列', '二叉小顶堆每次弹出最小值', 'PriorityQueue 用数组存储一棵完全二叉堆，默认小顶堆：堆顶永远是最小元素，offer 与 poll 都是 O(log n) 的 siftUp/siftDown 调整，peek 是 O(1)。

传 Comparator 可改变优先级规则，比如 (a, b) -> b - a 变成大顶堆。常见应用：Top K 问题（维护大小为 K 的小顶堆）、合并 K 个有序链表、任务调度、Dijkstra 算法。

两个易错点：迭代器的遍历顺序不是优先级顺序，想要有序输出必须反复 poll；元素若用自定义比较器要确保与 equals 的一致性按业务需要处理。它不是线程安全的，阻塞版本是 PriorityBlockingQueue。', 'import java.util.PriorityQueue;
import java.util.Queue;

class Main {
    public static void main(String[] args) {
        Queue<Integer> minHeap = new PriorityQueue<>();
        minHeap.offer(5);
        minHeap.offer(1);
        minHeap.offer(3);
        System.out.println("小顶堆堆顶: " + minHeap.peek());
        Queue<Integer> maxHeap = new PriorityQueue<>((a, b) -> b - a);
        maxHeap.offer(5);
        maxHeap.offer(1);
        maxHeap.offer(3);
        System.out.println("大顶堆弹出: " + maxHeap.poll());
        System.out.print("小顶堆依次弹出: ");
        while (!minHeap.isEmpty()) {
            System.out.print(minHeap.poll() + " ");
        }
        System.out.println();
    }
}
', '集合', '', 129 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'PriorityQueue 优先队列');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Collections 工具类精选', '排序查找包装一个工具类全包', 'java.util.Collections 是集合静态工具类：sort 排序、binarySearch 二分查找（前提是列表已按同一规则排序，否则结果未定义）、reverse 反转、shuffle 洗牌、swap 交换、frequency 统计出现次数、max/min 求最值、replaceAll 批量替换。

包装方法同样重要：unmodifiableList/Set/Map 返回只读视图（源集合改动会反映到视图），singletonList 单元素集合，nCopies 复制 n 份，synchronizedList 给 ArrayList 加互斥锁的线程安全包装。

注意 binarySearch 对 LinkedList 会先尝试转随机访问，代价高；synchronizedList 包装后遍历时仍需手动同步，多线程更推荐 CopyOnWriteArrayList 或并发容器。', 'import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

class Main {
    public static void main(String[] args) {
        List<Integer> list = new ArrayList<>(List.of(4, 1, 3, 2));
        Collections.sort(list);
        System.out.println("排序: " + list);
        System.out.println("二分查找 3 的下标: " + Collections.binarySearch(list, 3));
        Collections.reverse(list);
        System.out.println("反转: " + list);
        List<Integer> fixed = Collections.unmodifiableList(list);
        System.out.println("最大值: " + Collections.max(fixed));
        System.out.println("元素 1 出现次数: " + Collections.frequency(list, 1));
    }
}
', '集合', '', 130 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Collections 工具类精选');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Arrays.asList 的陷阱', '定长列表与基本类型数组两个坑', 'Arrays.asList 返回的是 Arrays 的内部类 ArrayList（继承 AbstractList），底层直接复用传入的数组，因此长度固定：get、set、contains 可用，add、remove 会抛 UnsupportedOperationException。

第二个坑：传入基本类型数组时，asList(int[]) 会把整个 int[] 当作一个元素，得到 List<int[]>，而不是把每个 int 装箱。基本类型请用 IntStream.of(arr).boxed().toList() 或手动循环装箱。

需要可增删的列表，标准写法是 new ArrayList<>(Arrays.asList(...))。反过来 List.of(...) 是 JDK9 的不可变列表，二者语义不同，别混用。', 'import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

class Main {
    public static void main(String[] args) {
        List<String> fixed = Arrays.asList("a", "b", "c");
        fixed.set(0, "A");
        System.out.println("set 可用: " + fixed);
        List<String> mutable = new ArrayList<>(fixed);
        mutable.add("d");
        System.out.println("包装后可增删: " + mutable);
        List<int[]> trap = Arrays.asList(new int[]{1, 2}, new int[]{3});
        System.out.println("int[] 被整体当元素: " + trap.size());
    }
}
', '集合', '', 131 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Arrays.asList 的陷阱');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Comparable 自然排序', 'compareTo 定义类的默认顺序', 'Comparable<T> 只有一个方法 compareTo(T o)，返回负数表示当前对象排前面、0 表示相等、正数表示排后面。String、Integer、BigDecimal、LocalDate 都实现了它，这就是"自然排序"。

Collections.sort(list)、list.sort(null)、TreeSet、TreeMap、PriorityQueue 默认都走 compareTo。实现的类放进这些结构无需额外传比较器。

官方建议 compareTo 与 equals 保持一致：compareTo 返回 0 的对象 equals 最好也为 true，否则 TreeSet/TreeMap 会出现"Set 里两个 equals 不等的元素只存了一个"的怪象。BigDecimal 就是反例：new BigDecimal("1.0") 与 new BigDecimal("1.00") compareTo 相等但 equals 不等。', '', '集合', '', 132 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Comparable 自然排序');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Comparator 定制排序', 'comparing 链式与 reversed 组合', 'Comparator<T> 用 compare(a, b) 定义外部排序规则，不侵入类本身。JDK8 起它变成函数式接口，并提供了强大的组合工厂：comparing(keyExtractor) 按提取的 key 排序，comparingInt/comparingDouble 避免装箱，thenComparing 处理并列，reversed 反转，nullsFirst/nullsLast 控制空值位置。

典型写法：users.sort(Comparator.comparingInt(User::age).reversed().thenComparing(User::name))，先按年龄倒序，同年龄按姓名。String.CASE_INSENSITIVE_ORDER 是预置的忽略大小写比较器。

Comparator 与 Comparable 可同时存在：类实现 Comparable 提供默认序，调用方按需传 Comparator 覆盖。TreeMap、PriorityQueue、Stream.sorted 都接受它。', 'import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;

class Main {
    record User(String name, int age) {}

    public static void main(String[] args) {
        List<User> users = new ArrayList<>(List.of(
                new User("张三", 30),
                new User("李四", 25),
                new User("王五", 30)));
        users.sort(Comparator.comparingInt(User::age).reversed().thenComparing(User::name));
        System.out.println(users);
        users.sort(Comparator.comparing(User::name, String.CASE_INSENSITIVE_ORDER));
        System.out.println("按姓名排序后第一个: " + users.get(0).name());
    }
}
', '集合', '', 133 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Comparator 定制排序');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '集合遍历方式大全', '六种遍历姿势与删除的正确方式', '常见遍历方式：下标 for 循环（仅 List，ArrayList 最快）；增强 for（底层是迭代器）；显式 Iterator（可在循环中安全删除）；forEach 加 lambda（JDK8，简洁但循环内不能 break/continue）；Stream（适合链式加工后收集）；ListIterator（List 专属，支持双向和 set/add）。

Map 的遍历：entrySet 同时拿键值最常用；keySet 只要键；values 只要值；map.forEach((k, v) -> ...) 最简洁；Entry 的 getKey/getValue。

遍历中删除元素只有两个安全选择：迭代器的 remove()，或 Collection.removeIf()。用 for-each 同时调 list.remove() 会触发 fail-fast 抛 ConcurrentModificationException，这是高频面试题也是高频线上 bug。', '', '集合', '', 134 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '集合遍历方式大全');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Iterator 与 ListIterator', 'hasNext/next/remove 与双向遍历', 'Iterator 是统一遍历接口，三个方法：hasNext() 判断是否还有、next() 取下一个并前移游标、remove() 删除刚刚 next 返回的元素（可选操作，且是遍历中删除的唯一安全方式）。

ListIterator 是 Iterator 的子接口，只有 List 能通过 listIterator() 获得。它增加：hasPrevious/previous 反向遍历、nextIndex/previousIndex 位置查询、set 替换当前元素、add 在当前位置插入。listIterator(int index) 可从指定下标开始。

迭代器是有状态的游标，一个迭代器只能从头走到尾一次；增强 for 循环每次都会新建迭代器。Map 没有迭代器，要遍历其 entrySet()、keySet() 等视图获得的 Set。', 'import java.util.ArrayList;
import java.util.List;
import java.util.ListIterator;

class Main {
    public static void main(String[] args) {
        List<String> list = new ArrayList<>(List.of("a", "b", "c"));
        ListIterator<String> it = list.listIterator();
        while (it.hasNext()) {
            it.set(it.next().toUpperCase());
        }
        System.out.println("正向改写: " + list);
        System.out.print("反向遍历: ");
        while (it.hasPrevious()) {
            System.out.print(it.previous() + " ");
        }
        System.out.println();
        ListIterator<String> mid = list.listIterator(1);
        mid.add("x");
        System.out.println("中途插入: " + list);
    }
}
', '集合', '', 135 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Iterator 与 ListIterator');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '集合转数组的坑', 'toArray 参数大小决定行为', 'list.toArray() 无参版本返回 Object[]，元素需要逐个强转，且类型信息丢失。正确姿势是传入类型化数组：list.toArray(new String[0])。

传入数组的大小决定行为：数组长度刚好或不够时，新建一个等长数组返回；数组过长时复用该数组，多余位置置 null 并返回同一个引用——这个"尾部置 null"常被误用。传 new String[0] 让 JVM 自己分配是最稳妥的现代写法，JDK11 起还可以用 toArray(String[]::new)。

反向转换用 Arrays.asList 得到定长列表，要可变就再包一层 new ArrayList<>()。基本类型数组与集合的互转要用 IntStream 等原始流桥接，不能直接用 asList。', 'import java.util.ArrayList;
import java.util.List;

class Main {
    public static void main(String[] args) {
        List<String> list = new ArrayList<>(List.of("x", "y", "z"));
        String[] a1 = list.toArray(new String[0]);
        String[] a2 = list.toArray(String[]::new);
        System.out.println("长度: " + a1.length + " / " + a2.length);
        Object[] objs = list.toArray();
        System.out.println("Object[] 强转: " + ((String) objs[0]).toUpperCase());
        String[] big = new String[5];
        String[] filled = list.toArray(big);
        System.out.println("复用大数组且同引用: " + (filled == big));
        System.out.println("多余位置补 null: " + filled[3]);
    }
}
', '集合', '', 136 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '集合转数组的坑');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'List.of 与 Set.of 不可变集合', 'JDK9 工厂方法与 copyOf', 'JDK9 引入 List.of、Set.of 工厂方法创建不可变集合：调用 add/remove/set 直接抛 UnsupportedOperationException，存 null 抛 NullPointerException，Set.of 传入重复元素也抛 IllegalArgumentException。

它们底层是 java.util.ImmutableCollections 的内部类，比 ArrayList 更省内存（无扩容预留），读性能也有针对性优化。List.copyOf(collection)、Set.copyOf(collection) 可把已有集合复制为不可变副本，常用于防御性拷贝返回内部状态。

与 Collections.unmodifiableList 的本质区别：unmodifiableList 是原集合的只读视图，源集合改动会传导；List.of/copyOf 是完全独立的不可变对象。写 API 返回集合时优先用它们保护内部数据。', '', '集合', '', 137 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'List.of 与 Set.of 不可变集合');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Map.of 与 Map.entry', '十对以内的快捷不可变 Map', 'Map.of 创建不可变 Map，最多提供 10 个键值对的重载（Map.of(k1, v1, ..., k10, v10)）；超过 10 对用 Map.ofEntries(Map.entry(k1, v1), Map.entry(k2, v2), ...)，Map.entry 返回不可变的键值对。

与 List.of 一样：不可变、拒绝 null 键值、重复键抛 IllegalArgumentException。遍历时 entrySet 正常可用，但顺序不保证（内部盐值哈希打乱）。

Map.copyOf 复制已有 Map 为不可变。典型场景：错误码表、状态映射、配置常量。需要可变就用 HashMap，需要有序不可变可组合 TreeMap 加 Collections.unmodifiableMap。', '', '集合', '', 138 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Map.of 与 Map.entry');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '泛型类与类型参数', 'Box<T> 编译期类型检查', '泛型类在类名后声明类型参数，如 class Box<T>，T 是占位符，实例化时才确定真实类型：Box<String>、Box<Integer>。字段、方法参数、返回值都可以使用 T，编译器据此做类型检查并自动插入强制转换。

命名惯例：T 表示类型，E 表示元素，K/V 表示键值，多个参数用 <K, V>。类型参数不能是基本类型，要用包装类（List<Integer> 而非 List<int>）。

泛型带来两大好处：编译期发现类型错误（把 String 放进 List<Integer> 直接编译失败），以及消除调用处的强制类型转换。它是 Java 5 引入的编译期特性，运行时靠擦除实现。', 'class Box<T> {
    private T value;

    public void set(T value) {
        this.value = value;
    }

    public T get() {
        return value;
    }
}

class Pair<K, V> {
    private final K key;
    private final V val;

    Pair(K key, V val) {
        this.key = key;
        this.val = val;
    }

    @Override
    public String toString() {
        return key + "=" + val;
    }
}

class Main {
    public static void main(String[] args) {
        Box<String> box = new Box<>();
        box.set("hello");
        System.out.println(box.get().toUpperCase());
        Pair<Integer, String> pair = new Pair<>(1, "一");
        System.out.println(pair);
    }
}
', '泛型', '', 139 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '泛型类与类型参数');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '泛型方法定义', '返回类型前的 <T> 声明', '泛型方法的类型参数声明在返回值类型之前：static <T> List<T> repeat(T item, int times)。调用时编译器从实参推断 T，也可以显式指定 Main.<String>repeat(...)。

关键规则：static 方法无法使用类的类型参数（静态成员先于实例存在），所以静态工具方法几乎都要声明自己的类型参数。Arrays.asList、Collections.singletonList、Objects.requireNonNull 都是泛型方法。

类型参数还可以加上界，如 <T extends Comparable<T>> T max(T a, T b)，约束 T 必须可比较，方法体内就能调用 compareTo。带边界的泛型方法是写通用算法（排序、查找最大）的基础。', 'import java.util.ArrayList;
import java.util.List;

class Main {
    static <T> List<T> repeat(T item, int times) {
        List<T> result = new ArrayList<>();
        for (int i = 0; i < times; i++) {
            result.add(item);
        }
        return result;
    }

    static <T extends Comparable<T>> T max(T a, T b) {
        return a.compareTo(b) >= 0 ? a : b;
    }

    public static void main(String[] args) {
        System.out.println(repeat("ha", 3));
        System.out.println(repeat(7, 2));
        System.out.println("较大值: " + max(3, 9));
        System.out.println("较大串: " + max("apple", "banana"));
    }
}
', '泛型', '', 140 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '泛型方法定义');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '泛型擦除真相', '运行时 List<String> 只剩 List', 'Java 泛型是编译期语法糖：编译后泛型参数被擦除，List<String> 与 List<Integer> 在运行时都是同一个 List.class。编译器在存取元素处自动插入 checkcast 强转，并为保持多态生成桥接方法（bridge method）。

擦除带来一系列限制：不能 new T()、不能创建泛型数组 new List<String>[10]、不能对泛型参数做 instanceof（只能 instanceof List<?>）、类的 static 字段不能使用类型参数、基本类型不能作类型实参。

但擦除并不彻底：字段声明、方法签名上的泛型信息保留在 Class 文件的 Signature 属性中，反射的 getGenericType、getGenericSuperclass 可以读到——Gson 的 TypeToken 正是利用这一点。', '', '泛型', '', 141 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '泛型擦除真相');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'extends 通配符上界', 'List<? extends Number> 只读协变', '泛型是不变的：List<Integer> 不是 List<Number> 的子类型。通配符解决这个痛点：List<? extends Number> 表示"Number 或其任意子类的列表"，List<Integer>、List<Double> 都可以赋值给它。

读取安全：从 ? extends Number 读出的元素一定是 Number，可以调用 doubleValue 等方法。写入禁止：编译器不知道具体是哪种 Number 的列表，除了 null 什么都不能 add，否则可能破坏 List<Double> 的类型安全。

这种形态适合"只读数据源"：方法参数声明为 List<? extends Number> 后，调用方传任何数值列表都行。配合 PECS 原则记忆：生产者（提供数据给你读）用 extends。', 'import java.util.List;

class Main {
    static double sum(List<? extends Number> list) {
        double total = 0;
        for (Number n : list) {
            total += n.doubleValue();
        }
        return total;
    }

    public static void main(String[] args) {
        System.out.println(sum(List.of(1, 2, 3)));
        System.out.println(sum(List.of(1.5, 2.5)));
        List<? extends Number> view = List.of(1, 2);
        System.out.println("读出为 Number: " + view.get(0).intValue());
    }
}
', '泛型', '', 142 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'extends 通配符上界');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'super 通配符与 PECS 原则', '消费者用 super 的写入安全', 'List<? super Integer> 表示"Integer 或其父类（Number、Object）的列表"。规则与 extends 相反：可以安全地写入 Integer（父类列表当然装得下子类），但读出来只能是 Object，因为不知道具体是 Number 列表还是 Object 列表。

PECS 原则（Producer Extends, Consumer Super）：参数是数据生产者（你只读）用 ? extends T；是消费者（你只写）用 ? super T。Collections.copy 的签名是教科书案例：void copy(List<? super T> dest, List<? extends T> src)。

两者都不用的情况：既要读又要写时，直接用具体类型参数 T。通配符主要价值在方法参数上提升 API 灵活性，字段和返回值一般避免使用。', 'import java.util.ArrayList;
import java.util.List;

class Main {
    static void addNumbers(List<? super Integer> dest) {
        dest.add(1);
        dest.add(2);
    }

    public static void main(String[] args) {
        List<Number> numbers = new ArrayList<>();
        addNumbers(numbers);
        List<Object> objects = new ArrayList<>();
        addNumbers(objects);
        System.out.println(numbers);
        System.out.println(objects);
        Object first = numbers.get(0);
        System.out.println("读出类型是 Object: " + first.getClass().getSimpleName());
    }
}
', '泛型', '', 143 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'super 通配符与 PECS 原则');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '泛型与数组的冲突', '协变数组遇到不变泛型', '数组是协变的：String[] 是 Object[] 的子类型，可以向 Object[] 存 String。泛型是不变的：List<String> 与 List<Object> 无关。两者设计哲学冲突，Java 禁止创建泛型数组 new List<String>[10]——如果允许，List<String>[] 作为 List[] 存进 List<Integer> 将击穿类型系统。

也不能 new T[10]（擦除后虚拟机不知道 T 是什么）。变通方案：用 java.lang.reflect.Array.newInstance(clazz, length) 反射创建；或内部存 Object[] 并在读取处强转（ArrayList 就是这么做的，源码里有 @SuppressWarnings("unchecked")）。

相关陷阱是堆污染（heap pollution）：泛型可变参数如 List<String>... 实际传入的是数组。编译器对安全的方法允许加 @SafeVarargs 压制警告，Arrays.asList 就标注了它。', '', '泛型', '', 144 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '泛型与数组的冲突');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'TypeToken 类型令牌', '匿名子类留住被擦除的泛型', '擦除让运行时拿不到 List<String> 的完整类型，但有一个漏洞：匿名子类的泛型父类信息会保存在 Class 文件的 Signature 里。new TypeRef<List<String>>() {} 创建匿名子类后，getClass().getGenericSuperclass() 返回 ParameterizedType，从中能取出 List<String>。

这就是 Gson TypeToken、Jackson TypeReference、Spring ParameterizedTypeReference 的共同原理，用来在反序列化时还原 List<User> 这样的复杂泛型类型。

要点：必须带 {} 创建匿名子类，直接 new TypeRef<List<String>>() 会把信息丢掉（得到的是 raw TypeRef）。自己实现一个 TypeRef 基类只需十几行，是理解反射与泛型结合的最佳练习。', 'import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.util.List;

class TypeRef<T> {
    private final Type type;

    protected TypeRef() {
        Type superclass = getClass().getGenericSuperclass();
        this.type = ((ParameterizedType) superclass).getActualTypeArguments()[0];
    }

    public Type getType() {
        return type;
    }
}

class Main {
    public static void main(String[] args) {
        TypeRef<List<String>> ref = new TypeRef<List<String>>() {};
        System.out.println("捕获完整类型: " + ref.getType());
        System.out.println("类型种类: " + ref.getType().getTypeName());
    }
}
', '泛型', '', 145 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'TypeToken 类型令牌');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '四大内置函数式接口', 'Function 等四大核心接口速览', 'java.util.function 包内置了四大核心函数式接口：Function<T, R> 的 apply 做转换（一进一出），Consumer<T> 的 accept 做消费（只进不出），Supplier<T> 的 get 做供给（只出不进），Predicate<T> 的 test 做判断（进一出 boolean）。

围绕它们还有变体：BiFunction 收两个参数，UnaryOperator<T> 是同类型转换的 Function 特例，BinaryOperator 是两个同类型参数的运算，以及 IntFunction 等原始类型版本。

它们的主要用途是作为方法参数承接 lambda 或方法引用：Stream 的 filter 收 Predicate、map 收 Function、forEach 收 Consumer。写自己的高阶方法时应优先复用这些接口，而不是自定义新接口。', 'import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.function.Supplier;

class Main {
    public static void main(String[] args) {
        Function<String, Integer> length = String::length;
        Predicate<String> isBlank = s -> s == null || s.isBlank();
        Consumer<String> printer = s -> System.out.println("打印: " + s);
        Supplier<Double> random = Math::random;
        printer.accept("长度=" + length.apply("hello"));
        System.out.println("空白判断: " + isBlank.test("  "));
        System.out.println("随机数非负: " + (random.get() >= 0));
    }
}
', '函数式', '', 146 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '四大内置函数式接口');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Lambda 语法演进', '从匿名内部类到箭头表达式', 'Lambda 是匿名内部类写法的极大简化。演进路线：new Thread(new Runnable() { public void run() { ... } }) 简化为 () -> ...。省略规则逐级生效：参数类型可省（编译器推断）、只有一个参数时圆括号可省、方法体只有一条语句时大括号和 return 都可省、无参用 ()。

Lambda 不是匿名内部类的语法糖：它通过 invokedynamic 指令实现，不生成额外 class 文件，也没有独立的 this——lambda 里的 this 指向外围类实例。

访问局部变量要求 effectively final（事实最终：赋值后不再改变），因为 lambda 可能在变量生命周期结束后执行，Java 选择拷贝值而非引用。参数可以是任意函数式接口类型，这是它能到处使用的前提。', '', '函数式', '', 147 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Lambda 语法演进');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '方法引用四种形态', '双冒号简写已有方法的 lambda', '当 lambda 体只是调用一个已存在的方法时，可以用方法引用进一步简写，共四种形态：静态方法引用 ClassName::staticMethod（如 Integer::parseInt）；特定对象的实例方法引用 obj::method（如 System.out::println）；任意对象的实例方法引用 ClassName::instanceMethod（如 String::length，等价于 s -> s.length()）；构造器引用 ClassName::new（如 ArrayList::new）。

选择哪种形态取决于 lambda 的参数如何映射到方法调用：静态引用直接对应参数；String::length 把第一个参数当作调用者。

还有变体数组构造引用 int[]::new，接收长度参数返回数组。方法引用只是语法糖，目标依然是函数式接口，常与 Stream、Optional 搭配让代码几乎读起来像自然语言。', 'import java.util.ArrayList;
import java.util.List;
import java.util.function.Function;
import java.util.function.Supplier;

class Main {
    static String shout(String s) {
        return s.toUpperCase() + "!";
    }

    public static void main(String[] args) {
        Function<String, String> f1 = Main::shout;
        Supplier<List<String>> f2 = ArrayList::new;
        Function<String, Integer> f3 = String::length;
        List<Integer> lens = new ArrayList<>();
        List.of("java", "go").forEach(w -> lens.add(f3.apply(w)));
        System.out.println(f1.apply("hi"));
        System.out.println("各单词长度: " + lens);
        System.out.println("构造空列表: " + f2.get().size());
    }
}
', '函数式', '', 148 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '方法引用四种形态');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Stream 创建方式全集', '集合数组工厂迭代生成五种入口', '创建 Stream 的常用入口：集合的 stream() 与 parallelStream()；Arrays.stream(array) 处理数组（int[] 等返回 IntStream）；Stream.of(v1, v2, ...) 处理离散值；Stream.iterate(seed, f) 无限迭代，如 iterate(1, n -> n * 2)；Stream.generate(supplier) 无限生成，如随机数；还有 Stream.empty、Stream.concat 合并、Stream.builder 手动构建。

无限流必须配合 limit 等短路操作，否则终端操作永不结束。Files.lines(path) 能把文件内容变成 Stream<String>，是 IO 与 Stream 的桥梁。

Stream 与集合的本质区别：集合是内存中的数据结构，Stream 是"计算管道"的抽象，不存储数据，只描述对数据源的加工步骤。', 'import java.util.Arrays;
import java.util.List;
import java.util.stream.Stream;

class Main {
    public static void main(String[] args) {
        System.out.println("集合流: " + List.of(1, 2, 3).stream().count());
        System.out.println("数组流求和: " + Arrays.stream(new int[]{4, 5, 6}).sum());
        System.out.println("值流: " + Stream.of("a", "b").count());
        System.out.println("迭代流: " + Stream.iterate(1, n -> n * 2).limit(5).toList());
        Stream.Builder<String> builder = Stream.builder();
        builder.add("x").add("y");
        System.out.println("构建器: " + builder.build().toList());
    }
}
', '函数式', '', 149 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Stream 创建方式全集');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Stream 中间与终端操作', '管道两阶段与一次性消费', 'Stream 操作分两类。中间操作返回新的 Stream，可以链式串联：filter、map、flatMap、distinct、sorted、peek、limit、skip、mapToInt 等。终端操作触发真正的计算并产出结果：forEach、collect、reduce、count、toList、anyMatch、allOf 风格的 match 系列、findFirst、findAny、min、max、sum。

铁律：一个 Stream 实例只能消费一次，执行过终端操作后再调用任何方法都会抛 IllegalStateException（stream has already been operated upon or closed）。需要复用就重新创建流。

anyMatch、findFirst、limit 属于短路操作，遇到足够结果立即结束，与惰性求值配合可以高效处理无限流。', '', '函数式', '', 150 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Stream 中间与终端操作');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Stream 惰性求值特性', '没有终端操作就什么都不发生', '中间操作是惰性的：调用 filter、map 只是往管道里登记步骤，不执行任何计算。只有遇到终端操作，数据才真正开始从数据源流过整条管道。没有终端操作的 Stream 链等于什么都没做。

执行时还有"纵向融合"优化：不是先把所有元素 filter 完再 map，而是每个元素一次性穿过 filter→map→collect，逐元素流动。这让短路操作可以在处理极少元素后就结束。

验证方法：在 filter 和 map 里加打印或 peek，会发现没有终端操作时一行都不输出。惰性还使 Stream.iterate 生成的无限流成为合法对象——只要不触发无界的终端操作就不会失控。', '', '函数式', '', 151 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Stream 惰性求值特性');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'filter 与 map 变换', 'Predicate 筛选加 Function 映射', 'filter(Predicate) 保留返回 true 的元素，map(Function) 把每个元素一对一变换成另一个（甚至另一种类型的）元素，两者是 Stream 使用频率最高的组合。

配套的原始类型版本值得掌握：mapToInt 返回 IntStream，避免 Integer 装箱并获得 sum/average 等聚合方法；flatMapToInt 是 flatMap 的原始流版。map 后想过滤 null 可以用 filter(Objects::nonNull)。

sorted 与 distinct 是有状态中间操作（需要缓冲所有元素），在大数据量或无限流上要谨慎；filter、map 是无状态的，可以流式通过。链式书写顺序影响性能：先 filter 缩小数据量再 map，通常比先 map 再 filter 快。', 'import java.util.List;

class Main {
    public static void main(String[] args) {
        List<String> names = List.of("alice", "bob", "anna", "carol");
        List<String> result = names.stream()
                .filter(n -> n.startsWith("a"))
                .map(String::toUpperCase)
                .sorted()
                .toList();
        System.out.println(result);
        long count = names.stream().filter(n -> n.length() > 3).count();
        System.out.println("长度大于3的人数: " + count);
        boolean anyBob = names.stream().anyMatch(n -> n.equals("bob"));
        System.out.println("存在 bob: " + anyBob);
    }
}
', '函数式', '', 152 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'filter 与 map 变换');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'flatMap 拍平嵌套流', '把 Stream 的 Stream 压成一层', 'map 是一对一变换，flatMap 是一对多再拍平：mapper 函数返回一个 Stream，flatMap 把所有返回的流合并成一层。典型场景是 List<List<Integer>> 求总和：flatMap(List::stream) 把嵌套结构压成单层流。

函数签名对比帮助理解：map 接收 Function<T, R> 返回 Stream<R>；flatMap 接收 Function<T, Stream<R>> 返回 Stream<R>，自动消除嵌套。同理 Optional.flatMap 消除 Optional<Optional<T>>。

常见用法：多行文本拆成单词流、订单列表拆成订单项流、List.of 多套集合并集。配合 mapToObj 可以把 IntStream 的字符码转回 Character 流做去重统计。', 'import java.util.List;
import java.util.stream.Stream;

class Main {
    public static void main(String[] args) {
        List<List<Integer>> nested = List.of(List.of(1, 2), List.of(3, 4), List.of(5));
        List<Integer> flat = nested.stream()
                .flatMap(List::stream)
                .toList();
        System.out.println("拍平: " + flat);
        String sentence = "hello world java";
        List<String> words = Stream.of(sentence.split(" ")).toList();
        System.out.println("单词: " + words);
        List<Character> unique = sentence.chars().mapToObj(c -> (char) c).distinct().toList();
        System.out.println("去重字符: " + unique);
    }
}
', '函数式', '', 153 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'flatMap 拍平嵌套流');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'reduce 三种形态', '归约的 identity 与 combiner', 'reduce 把流归约成单个值，有三种重载。一参 reduce(BinaryOperator)：没有初始值，空流返回 Optional.empty，所以返回值是 Optional。两参 reduce(identity, BinaryOperator)：identity 是初始值也是空流时的默认值，返回确定的 T，最常用，如 reduce(0, Integer::sum)。

三参 reduce(identity, accumulator, combiner) 为并行流设计：accumulator 把元素累加进中间结果，combiner 负责合并两个分片的中间结果（并行时各线程先各自累加，最后再合并）。

注意 reduce 要求运算满足结合律，否则并行结果不可预测；对非原始类型做大量归约（如字符串拼接）性能差，应改用 collect 的 joining。', 'import java.util.List;
import java.util.Optional;

class Main {
    public static void main(String[] args) {
        List<Integer> nums = List.of(1, 2, 3, 4, 5);
        Optional<Integer> sum1 = nums.stream().reduce(Integer::sum);
        System.out.println("无初始值: " + sum1.orElse(0));
        int sum2 = nums.stream().reduce(0, Integer::sum);
        System.out.println("有初始值: " + sum2);
        int sum3 = nums.parallelStream().reduce(0, Integer::sum, Integer::sum);
        System.out.println("并行三参数: " + sum3);
        String joined = nums.stream().map(String::valueOf).reduce("", (a, b) -> a + b);
        System.out.println("拼接: " + joined);
    }
}
', '函数式', '', 154 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'reduce 三种形态');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Collectors 常用收集器', 'collect 终结操作的军火库', 'collect(Collector) 是最强大的终端操作，Collectors 工厂类提供现成实现：toList/toSet/toUnmodifiableList 收集为集合；toMap(keyMapper, valueMapper) 转 Map，键冲突时必须提供 merge 函数如 (a, b) -> a；joining(", ") 拼接字符串；counting、summingInt、averagingDouble、summarizingInt 做统计；maxBy/minBy 求最值；reducing 自定义归约。

还有分组类：groupingBy、partitioningBy，以及适配器 mapping(downstream) 先变换再收集。

三要素理解 Collector：supplier 提供容器、accumulator 把元素塞进容器、finisher 把容器变成最终结果。Collectors.toList() 不保证返回具体类型，需要 ArrayList 就写 toCollection(ArrayList::new)。', '', '函数式', '', 155 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Collectors 常用收集器');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'groupingBy 分组统计', '一行 SQL 的 GROUP BY', 'Collectors.groupingBy(classifier) 按分类函数把流分组，返回 Map<K, List<T>>，等价于 SQL 的 GROUP BY 加 SELECT *。比如员工流按部门分组：groupingBy(Employee::dept)。

双参数重载 groupingBy(classifier, downstream) 用下游收集器加工每组的结果：groupingBy(Employee::dept, counting()) 得每组人数，summingInt(Employee::salary) 得每组工资总和，mapping(...) 得每组某字段列表。

多级分组直接嵌套：groupingBy(Employee::dept, groupingBy(Employee::level))，得到 Map<String, Map<Level, List<Employee>>>。注意 groupingBy 的分组键不允许为 null，键可能为 null 时先用 Objects.requireNonNullElse 兜底或改用 partition。', 'import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

class Main {
    record Employee(String dept, String name, int salary) {}

    public static void main(String[] args) {
        List<Employee> staff = List.of(
                new Employee("研发", "甲", 20000),
                new Employee("研发", "乙", 18000),
                new Employee("市场", "丙", 12000));
        Map<String, List<Employee>> byDept = staff.stream()
                .collect(Collectors.groupingBy(Employee::dept));
        System.out.println("部门: " + byDept.keySet());
        Map<String, Long> countByDept = staff.stream()
                .collect(Collectors.groupingBy(Employee::dept, Collectors.counting()));
        System.out.println("人数: " + countByDept);
        Map<String, Integer> salarySum = staff.stream()
                .collect(Collectors.groupingBy(Employee::dept, Collectors.summingInt(Employee::salary)));
        System.out.println("工资总额: " + salarySum);
    }
}
', '函数式', '', 156 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'groupingBy 分组统计');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'partitioningBy 二分区', 'Predicate 切出的 true/false 两组', 'Collectors.partitioningBy(Predicate) 按条件把流分成两组，返回 Map<Boolean, List<T>>：键 true 对应满足条件的元素，false 对应不满足的。与 groupingBy 的关键区别：无论有没有元素，true 和 false 两个键一定存在（值为空列表），而 groupingBy 只生成出现过的键。

典型场景是天然的二分问题：及格与不及格、有效与无效、奇数与偶数。取值时建议直接 map.get(true) 与 map.get(false)，不用判断键是否存在。

同样支持下游收集器：partitioningBy(分数>=60, counting()) 直接得到两组人数。多路分类（三个及以上类别）请用 groupingBy 而不是嵌套 partition。', '', '函数式', '', 157 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'partitioningBy 二分区');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'joining 与 summarizing 统计', '拼接与一次遍历出全指标', 'Collectors.joining 把字符串流拼接：joining(", ") 加分隔符，joining(", ", "[", "]") 再加前后缀，常用于把 ID 列表拼成 SQL 的 IN 参数。

summarizingInt(mapper) 返回 IntSummaryStatistics，一次遍历同时得到 count、sum、min、average、max 五个指标，getMax/getAverage 等方法直接取，报表统计神器；double、long 版本同理。

配套还有 counting() 计数、summingInt 求和、averagingInt 求平均、maxBy/minBy 配合 Comparator 取极值对象。这些统计收集器都可以作为 groupingBy 的下游，比如按部门统计工资的同时拿到平均工资与最高工资。', '', '函数式', '', 158 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'joining 与 summarizing 统计');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Optional 正确用法', 'orElse 与 map 链式替代判空', 'Optional<T> 是"可能为空"的容器，用于方法返回值明确表示"可能没有结果"。创建：of(非null)、ofNullable(可null)、empty()。取值：orElse(默认值)、orElseGet(Supplier 惰性计算默认值)、orElseThrow(不存在即抛异常)。

链式处理：map 转换、filter 过滤、flatMap 拍平嵌套 Optional、ifPresent 消费、ifPresentOrElse 双分支（JDK9）。stream() 可把 Optional 变成 0 或 1 个元素的流。

反模式警示：不要 isPresent() 加 get()（等于手写判空，orElseThrow 更直白）；不要把 Optional 当实体类的字段（它不可序列化）；不要对参数用 Optional；orElse 的参数即使为空也会被求值，昂贵默认值用 orElseGet。', 'import java.util.Optional;

class Main {
    static Optional<String> findName(int id) {
        return id == 1 ? Optional.of("张三") : Optional.empty();
    }

    public static void main(String[] args) {
        Optional<String> name = findName(1);
        System.out.println(name.orElse("匿名"));
        System.out.println(findName(2).orElseGet(() -> "默认-" + 2));
        name.ifPresent(n -> System.out.println("存在: " + n));
        String upper = findName(1).map(String::toUpperCase).orElse("无");
        System.out.println(upper);
        System.out.println("长度大于1: " + findName(1).filter(n -> n.length() > 1).isPresent());
    }
}
', '函数式', '', 159 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Optional 正确用法');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'parallelStream 的陷阱', '共享 ForkJoinPool 的隐形炸弹', 'parallelStream 把流切成多段交给 ForkJoinPool.commonPool 并行执行。这个池是 JVM 全局共享的：任何地方（包括其他框架、CompletableFuture 默认）都在用同一个池，一个阻塞型任务（如 IO 调用）占住线程会拖垮整个应用的所有并行任务。

性能上它并不总是更快：数据量小、操作轻时，分片与合并的开销远超收益；只有大数据量、纯 CPU 计算、元素相互独立且数据源易拆分（ArrayList 好于 LinkedList）时才可能提速。

正确性陷阱：在 lambda 里修改共享变量（如往普通 ArrayList 里 add）会产生竞态；forEachOrdered 可保序但更慢。IO 密集任务应使用 CompletableFuture 加自定义线程池，而不是 parallelStream。', '', '函数式', '', 160 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'parallelStream 的陷阱');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'IntStream 原始类型流', 'range 到 summaryStatistics', 'IntStream/LongStream/DoubleStream 是为基本类型设计的流，避免 Stream<Integer> 的装箱拆箱开销。创建：IntStream.of(1, 2, 3)、IntStream.range(0, 10)（含头不含尾）、rangeClosed（双闭区间）、Random.ints。

独有聚合方法：sum、average（返回 OptionalDouble）、min、max、summaryStatistics 一次拿全。转换：mapToObj 转对象流、boxed 装箱成 Stream<Integer>、mapToLong/asDoubleStream 升级类型。IntStream 的 map 接收 IntUnaryOperator，注意不要和对象流混用导致意外装箱。

经典应用：rangeClosed(1, 100).sum() 求和、IntStream.range(0, n).mapToObj(i -> ...) 带下标生成、随机密码生成。DoubleStream 提供 same 风格 API。', 'import java.util.IntSummaryStatistics;
import java.util.stream.IntStream;

class Main {
    public static void main(String[] args) {
        int sum = IntStream.rangeClosed(1, 100).sum();
        System.out.println("1到100求和: " + sum);
        IntSummaryStatistics stats = IntStream.of(3, 1, 4, 1, 5, 9).summaryStatistics();
        System.out.println("最大: " + stats.getMax() + " 平均: " + stats.getAverage());
        System.out.println(IntStream.range(0, 5).mapToObj(i -> "第" + i + "个").toList());
        double avg = IntStream.of(80, 90, 100).average().orElse(0);
        System.out.println("平均: " + avg);
    }
}
', '函数式', '', 161 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'IntStream 原始类型流');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Path 与 Paths 路径操作', 'NIO.2 的路径抽象', 'java.nio.file.Path 是 NIO.2 对文件路径的抽象，取代老式 java.io.File 的路径职能（File 仍保留但新代码用 Path）。创建：Paths.get("data", "logs", "app.log") 或 Path.of(...)，多段参数自动用平台分隔符拼接。

常用方法：getFileName 取文件名、getParent 取父目录、getNameCount/getName 逐段访问、isAbsolute 判断绝对路径、toAbsolutePath 转绝对。

路径操作三剑客：resolve 拼接子路径、relativize 计算相对路径、normalize 消除 . 和 ..。注意 Path 只是路径的表示，不代表文件存在；判断存在要用 Files.exists(path)。', 'import java.nio.file.Path;
import java.nio.file.Paths;

class Main {
    public static void main(String[] args) {
        Path path = Paths.get("data", "logs", "app.log");
        System.out.println("文件名: " + path.getFileName());
        System.out.println("父目录: " + path.getParent());
        System.out.println("是否绝对路径: " + path.isAbsolute());
        Path normalized = Paths.get("a", "..", "b").normalize();
        System.out.println("归一化 a/../b: " + normalized);
        System.out.println("拼接: " + Paths.get("data").resolve("x.txt"));
    }
}
', 'IO', '', 162 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Path 与 Paths 路径操作');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Files 文件操作全家桶', 'exists 到 copy 的静态方法集', 'java.nio.file.Files 提供全部静态文件操作方法。判断：exists、notExists、isDirectory、isRegularFile、isReadable。创建：createFile（已存在抛异常）、createDirectories（递归建目录，存在不报错）、createTempFile。

删改：delete（不存在抛 NoSuchFileException）、deleteIfExists（返回 boolean 更稳）、copy（配合 StandardCopyOption.REPLACE_EXISTING 覆盖、ATOMIC_MOVE 原子移动）、move。

属性：size 取字节数、getLastModifiedTime、readAttributes 批量读、setAttribute 设置。所有方法都可能抛 IOException 及其子类，要么捕获要么声明 throws。老式 File 的 mkdirs、renameTo 在新代码中应由这些方法替代。', '', 'IO', '', 163 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Files 文件操作全家桶');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Files 读写文本行', 'readAllLines 与 readString', '小文件一次性读写最方便：Files.readAllLines(path) 读成 List<String>，Files.readString(path) 读成整串（JDK11），Files.write(path, lines) 写入多行、Files.writeString(path, str) 写字符串（JDK11），默认都是 UTF-8，可传 Charset 参数。

大文件绝不能 readAllLines（全量加载进内存），要流式处理：Files.lines(path) 返回 Stream<String> 逐行惰性读取，配合 try-with-resources 使用；或 newBufferedReader 拿 BufferedReader。

写入模式默认创建并截断，追加要传 StandardOpenOption.APPEND。Files.newOutputStream 配合缓冲流适合写二进制。', 'import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;

class Main {
    public static void main(String[] args) throws Exception {
        Path file = Files.createTempFile("demo", ".txt");
        Files.write(file, List.of("第一行", "第二行", "第三行"));
        List<String> lines = Files.readAllLines(file);
        System.out.println("行数: " + lines.size());
        System.out.println("第二行: " + lines.get(1));
        String all = Files.readString(file);
        System.out.println("总字符数: " + all.length());
        Files.deleteIfExists(file);
        System.out.println("已删除: " + Files.notExists(file));
    }
}
', 'IO', '', 164 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Files 读写文本行');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Files.walk 遍历目录树', 'Stream<Path> 深度优先遍历', 'Files.walk(start) 返回 Stream<Path>，深度优先遍历目录树（包含 start 自身），可传第二参数限制最大深度。典型用法：walk(dir).filter(Files::isRegularFile).filter(p -> p.toString().endsWith(".java")) 找出所有 Java 文件。

它操作的是文件系统资源，返回的流必须关闭，标准写法 try (Stream<Path> s = Files.walk(dir)) { ... }，否则可能耗尽文件句柄。

需要边遍历边控制（跳过目录、处理异常）时用 Files.walkFileTree 加 SimpleFileVisitor，重写 visitFile、preVisitDirectory，返回 FileVisitResult.CONTINUE/SKIP_SUBTREE。Files.list(dir) 只列当前一层不递归。', '', 'IO', '', 165 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Files.walk 遍历目录树');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'BufferedReader 与 BufferedWriter', '8KB 缓冲区与 readLine', 'BufferedReader/BufferedWriter 是字符流的缓冲装饰器：内置 8KB 字符缓冲，把多次小读写合并成少量底层操作，显著减少系统调用次数。装饰器模式的标准范例：new BufferedReader(new FileReader(path))。

BufferedReader 的 readLine() 按行读取，到文件尾返回 null；lines() 把剩余行变成 Stream。BufferedWriter 的 write(String) 加 newLine() 写行。

现代等价写法：Files.newBufferedReader(path) 一行创建并默认 UTF-8；纯读文本可 Files.readAllLines。字符流涉及编码，FileReader/FileWriter 在 JDK11 起可传 Charset，不传则用系统默认字符集，跨平台程序务必显式指定 UTF-8。', 'import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.FileReader;
import java.io.FileWriter;

class Main {
    public static void main(String[] args) throws Exception {
        String file = "buffered_demo.txt";
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file))) {
            writer.write("hello");
            writer.newLine();
            writer.write("world");
        }
        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                System.out.println("读到: " + line);
            }
        }
        java.nio.file.Files.deleteIfExists(java.nio.file.Path.of(file));
    }
}
', 'IO', '', 166 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'BufferedReader 与 BufferedWriter');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'InputStream 与 OutputStream 字节流', '一切二进制的读写基石', 'InputStream/OutputStream 是字节流的抽象根基，处理图片、音频、序列化等一切二进制数据。核心方法：read() 读单字节返回 0-255、-1 表示流结束；read(byte[]) 批量读到数组，返回实际字节数；write(int)/write(byte[], off, len)。

常用实现：FileInputStream/FileOutputStream 读写文件、ByteArrayInputStream/ByteArrayOutputStream 在内存中操作（toByteArray 取结果）、DataInputStream 读写基本类型。

批量读写是性能关键，单字节循环慢一个数量级。字节流与字符流的桥梁是 InputStreamReader/OutputStreamWriter，转换时必须显式指定字符集，否则乱码。所有流都实现 Closeable，用 try-with-resources 管理。', 'import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.nio.charset.StandardCharsets;

class Main {
    public static void main(String[] args) throws Exception {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        out.write("你好 Java".getBytes(StandardCharsets.UTF_8));
        byte[] bytes = out.toByteArray();
        System.out.println("字节数: " + bytes.length);
        ByteArrayInputStream in = new ByteArrayInputStream(bytes);
        byte[] buf = new byte[4];
        int n = in.read(buf);
        System.out.println("首批读到: " + n + " 字节");
        System.out.println("整体还原: " + new String(bytes, StandardCharsets.UTF_8));
        System.out.println("跳过2字节: " + in.skip(2));
    }
}
', 'IO', '', 167 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'InputStream 与 OutputStream 字节流');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Serializable 序列化机制', '标记接口加对象流', '序列化把对象图转成字节流以便存储或网络传输。类实现 Serializable 标记接口（无任何方法）即表示可被序列化，然后 ObjectOutputStream.writeObject 写出、ObjectInputStream.readObject 读回。

规则要点：对象引用的字段类型也必须可序列化，否则抛 NotSerializableException；static 字段不参与序列化；反序列化不调用任何构造器，对象状态完全来自字节流。

serialVersionUID 是版本指纹，不显式声明则由编译器根据类结构自动计算，类一改（加字段、改方法）旧数据就反序列化失败抛 InvalidClassException，所以生产类务必显式声明固定值。安全警告：不要反序列化不可信来源的数据，这是 Java 最著名的漏洞温床。', 'import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.Serializable;

class Main {
    static class User implements Serializable {
        private static final long serialVersionUID = 1L;
        String name;
        int age;

        User(String name, int age) {
            this.name = name;
            this.age = age;
        }
    }

    public static void main(String[] args) throws Exception {
        User user = new User("张三", 30);
        ByteArrayOutputStream buffer = new ByteArrayOutputStream();
        try (ObjectOutputStream oos = new ObjectOutputStream(buffer)) {
            oos.writeObject(user);
        }
        System.out.println("序列化字节数: " + buffer.size());
        try (ObjectInputStream ois = new ObjectInputStream(new ByteArrayInputStream(buffer.toByteArray()))) {
            User back = (User) ois.readObject();
            System.out.println("反序列化: " + back.name + " " + back.age);
        }
    }
}
', 'IO', '', 168 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Serializable 序列化机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'transient 与 serialVersionUID', '字段级排除与版本兼容', 'transient 关键字把字段排除在序列化之外：反序列化后该字段为默认值（引用 null、数值 0、boolean false）。典型用途：密码等敏感信息、临时计算缓存、线程与连接等不可序列化资源。注意 static 字段本来就不序列化，无需 transient。

serialVersionUID 是类的版本号：显式声明 private static final long serialVersionUID = 1L 后，类的兼容演进（增删非 transient 字段之外的改动需谨慎）可以继续反序列化旧字节流。

不声明时编译器自动生成的版本号对类结构极其敏感——加个方法都会变，导致 InvalidClassException: local class incompatible。团队协作的实体类，声明 serialVersionUID 应成为肌肉记忆。', '', 'IO', '', 169 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'transient 与 serialVersionUID');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '对象流读写对象图', 'writeObject 的引用与循环处理', 'ObjectOutputStream/ObjectInputStream 处理的是整个对象图，不只是单个对象：writeObject 会递归写出所有可达的可序列化字段，readObject 完整重建。

两个精妙机制：句柄（handle）——同一对象被多次引用时，第二次只写引用标记，反序列化后仍保持同一引用（a.b == a.c 成立）；循环引用也能正确写出与读回，不会死循环。

进阶定制：类可定义 private void writeObject(ObjectOutputStream) 与 readObject 方法接管序列化过程（常用于序列化非 transient 的敏感逻辑或自定义格式）；Externalizable 接口更彻底，强制自己实现 writeExternal/readExternal 且要求公共无参构造器，体积更小但全手动。', '', 'IO', '', 170 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '对象流读写对象图');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'ByteBuffer 缓冲区概念', 'capacity position limit 三指针', 'ByteBuffer 是 NIO 的数据容器，所有 Channel 读写都以它为媒介。四个核心属性：capacity 总容量、position 当前读写位置、limit 可操作上限、mark 标记位。

两种模式：写模式下 position 随 put 前移；调用 flip() 切换为读模式（limit=position，position=0）；读完后 clear() 复位两者重新写。compact() 把未读数据压到头部继续写。

创建：allocate 堆内存、allocateDirect 堆外内存（减少一次内核拷贝，IO 密集用）、wrap 包装已有数组。putInt/getInt 等按基本类型读写，get/put 可批量。它的设计决定了"一次准备、批量传输"的 NIO 哲学，与流的逐字节模型完全不同。', 'import java.nio.ByteBuffer;
import java.nio.charset.StandardCharsets;

class Main {
    public static void main(String[] args) {
        ByteBuffer buffer = ByteBuffer.allocate(16);
        buffer.putInt(42);
        buffer.put("hi".getBytes(StandardCharsets.UTF_8));
        System.out.println("写后 position: " + buffer.position() + " limit: " + buffer.limit());
        buffer.flip();
        System.out.println("读 int: " + buffer.getInt());
        byte[] rest = new byte[buffer.remaining()];
        buffer.get(rest);
        System.out.println("读字符串: " + new String(rest, StandardCharsets.UTF_8));
        buffer.clear();
        System.out.println("清空后 position: " + buffer.position());
    }
}
', 'IO', '', 171 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'ByteBuffer 缓冲区概念');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Channel 通道模型', '双向管道与 ByteBuffer 协作', 'Channel 是 NIO 的数据传输通道，与流的根本区别：流通常单向（InputStream 只读），Channel 双向可读写；流面向字节，Channel 面向 ByteBuffer 块操作。

主要实现：FileChannel 文件通道（通过 FileInputStream.getChannel() 或直接 open 获得），SocketChannel/ServerSocketChannel 网络 TCP，DatagramChannel UDP。FileChannel 的 transferTo/transferFrom 支持零拷贝传输，map() 把文件映射为 MappedByteBuffer 直接内存访问，大文件处理极快。

配合 Selector 可实现 IO 多路复用：一个线程监听多个 Channel 的事件（连接、可读、可写），这是 Netty 等网络框架的基石。NIO 全部 API 集中在 java.nio 包。', '', 'IO', '', 172 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Channel 通道模型');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Charset 字符集编码', 'getBytes 与 new String 的编解码', '字符集是字符与字节的映射表。编码：String.getBytes(charset) 把字符变字节；解码：new String(bytes, charset) 把字节变字符。两个方向必须用同一字符集，否则乱码。

UTF-8 中一个中文占 3 字节、ASCII 占 1 字节；GBK 中文占 2 字节。同一个"中文abc"，UTF-8 是 8 字节，GBK 是 6 字节——字节数对不上是排查乱码的第一线索。

StandardCharsets.UTF_8 等常量既类型安全又免检查异常，优于 Charset.forName("UTF-8") 字符串写法。Charset.defaultCharset() 返回平台默认（取决于系统与 JDK 版本，JDK18 起默认 UTF-8），可移植代码永远不要依赖它。', 'import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;

class Main {
    public static void main(String[] args) {
        String text = "中文abc";
        byte[] utf8 = text.getBytes(StandardCharsets.UTF_8);
        byte[] gbk = text.getBytes(Charset.forName("GBK"));
        System.out.println("UTF-8 字节数: " + utf8.length);
        System.out.println("GBK 字节数: " + gbk.length);
        System.out.println("UTF-8 还原: " + new String(utf8, StandardCharsets.UTF_8));
        System.out.println("错用 GBK 解码: " + new String(utf8, Charset.forName("GBK")));
        System.out.println("默认字符集: " + Charset.defaultCharset());
    }
}
', 'IO', '', 173 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Charset 字符集编码');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '中文乱码排查思路', '编码解码全链路同一字符集', '乱码的本质只有一个：编码用的字符集与解码用的字符集不一致。排查时沿数据流逐段确认：源文件保存编码（IDE 右下角）、编译参数 javac -encoding UTF-8、运行时读写显式指定 UTF-8。

常见案发地：HTTP 响应没设字符集（设 contentType 为 text/html;charset=UTF-8）；数据库连接串缺 characterEncoding=UTF-8；properties 文件用 ISO-8859-1 读；文件在不同系统间传输后默认编码变化。

万能原则：从源码到存储到传输全程 UTF-8，任何环节不依赖平台默认字符集。已经产生的乱码字符串，如果原字节没丢，可用 new String(s.getBytes(错误编码), 正确编码) 尝试救回。', '', 'IO', '', 174 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '中文乱码排查思路');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Pattern 与 Matcher 正则', '预编译模式与查找器', 'java.util.regex 两个核心类：Pattern 是编译后的正则模式（Pattern.compile 创建，线程安全可共享），Matcher 是在具体文本上执行匹配的引擎（matcher 方法创建，非线程安全）。

匹配方法：matches() 要求整串完全匹配；find() 查找下一个匹配子串，配合 while 循环遍历所有匹配；lookingAt() 只从头开始匹配。group() 取当前匹配内容，start()/end() 取位置。

String 的便捷方法 matches/replaceAll/split 内部每次都重新编译正则，循环中高频调用性能差，应改为预编译 Pattern 复用。常用语法：字符类 [0-9]、[a-z]，量词星号加号问号与大括号，注意 Java 字符串里反斜杠要写成两个。', 'import java.util.regex.Matcher;
import java.util.regex.Pattern;

class Main {
    public static void main(String[] args) {
        Pattern pattern = Pattern.compile("[a-z]+@[a-z]+[.][a-z]+");
        Matcher matcher = pattern.matcher("联系 bob@abc.com 或 amy@xyz.org");
        while (matcher.find()) {
            System.out.println("匹配: " + matcher.group());
        }
        System.out.println("全串匹配四位数字: " + Pattern.matches("[0-9]{4}", "2024"));
        String masked = "手机号 13812345678".replaceAll("[0-9]{7}", "*******");
        System.out.println(masked);
    }
}
', '进阶', '', 175 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Pattern 与 Matcher 正则');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '正则分组捕获', 'group(1) 与命名分组', '圆括号把子表达式编为捕获组：group(0) 是整个匹配，group(1) 是第一对括号匹配的内容，依次类推，groupCount() 返回组数。JDK7 起支持命名分组 (?<year>...)，用 group("year") 按名取值，可读性更好。

非捕获分组 (?:...) 只分组不捕获，不参与编号，省内存；分组还能配合量词整体重复，如 ([0-9]{2}-){2}。

实用警告：嵌套量词（如 (a+)+）在遇到不匹配的长输入时会产生灾难性回溯，正则执行时间指数爆炸（ReDoS 攻击原理）。写复杂正则要避免重叠量词，必要时用占有量词 a++ 或原子组 (?>...) 切断回溯。', 'import java.util.regex.Matcher;
import java.util.regex.Pattern;

class Main {
    public static void main(String[] args) {
        Pattern pattern = Pattern.compile("([0-9]{4})-([0-9]{2})-([0-9]{2})");
        Matcher matcher = pattern.matcher("日期 2024-03-15 和 2023-12-01");
        while (matcher.find()) {
            System.out.println("年=" + matcher.group(1) + " 月=" + matcher.group(2) + " 日=" + matcher.group(3));
        }
        Pattern named = Pattern.compile("(?<year>[0-9]{4})-(?<month>[0-9]{2})");
        Matcher m2 = named.matcher("2024-03");
        if (m2.find()) {
            System.out.println("命名分组 year: " + m2.group("year"));
        }
        System.out.println("组数: " + pattern.matcher("2024-03-15").groupCount());
    }
}
', '进阶', '', 176 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '正则分组捕获');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '正则预编译性能优化', '循环里别用 String.matches', '性能陷阱：String.matches、replaceAll、split 每次调用都执行 Pattern.compile 加 new Matcher，编译正则（解析语法、构建 NFA）比匹配本身贵得多。循环一万次调用 String.matches，就有一万次重复编译。

正确姿势：把 Pattern 编译成静态常量 private static final Pattern P = Pattern.compile(...)，全局只编译一次；每次匹配只用 p.matcher(text)。Matcher 非线程安全不能共享，但 Pattern 线程安全。

Matcher 也可以复用：matcher.reset(新文本) 后重新 find，省去重复创建对象。日志脱敏、输入校验等热路径上的正则，预编译是标配优化。简单判断（如纯数字）可用 chars().allMatch 替代正则。', '', '进阶', '', 177 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '正则预编译性能优化');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'LocalDate 与 LocalDateTime', 'java.time 不可变日期时间', 'java.time（JSR-310）是 JDK8 引入的现代日期时间 API，全部类不可变且线程安全。三个核心类：LocalDate 只有年月日、LocalTime 只有时分秒、LocalDateTime 两者合体，都不含时区。

创建：now() 当前、of(2024, 3, 15) 指定、parse("2024-03-15") 解析。计算：plusDays/plusMonths/minusWeeks 返回新对象（原对象不变），withYear/with(TemporalAdjusters.lastDayOfMonth()) 精确调整。

比较：isBefore/isAfter/isEqual，长度用 getDayOfWeek、lengthOfMonth、isLeapYear。LocalDateTime 与 LocalDate 互转用 atTime/atDate，转 Instant 需要配时区 atZone(ZoneId)。', 'import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.Month;

class Main {
    public static void main(String[] args) {
        LocalDate today = LocalDate.now();
        LocalDate birthday = LocalDate.of(2000, Month.JANUARY, 1);
        System.out.println("今天: " + today);
        System.out.println("加一个月: " + today.plusMonths(1));
        DayOfWeek dow = today.getDayOfWeek();
        System.out.println("周末: " + (dow == DayOfWeek.SATURDAY || dow == DayOfWeek.SUNDAY));
        System.out.println("当前小时: " + LocalDateTime.now().getHour());
        System.out.println("2024是闰年: " + LocalDate.of(2024, 1, 1).isLeapYear());
        System.out.println("生日早于今天: " + birthday.isBefore(today));
    }
}
', '进阶', '', 178 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'LocalDate 与 LocalDateTime');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'DateTimeFormatter 格式化', '线程安全的格式化解析', 'DateTimeFormatter 负责 java.time 对象的格式化与解析：DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss") 创建，dateTime.format(formatter) 输出字符串，LocalDate.parse(text, formatter) 反向解析。

与 SimpleDateFormat 的本质区别：它不可变且线程安全，可以放心声明为 static final 常量全局共享；SimpleDateFormat 是可变的有状态对象，多线程共享会串数据甚至抛异常，这是老代码的经典 bug 源。

预置常量很实用：ISO_LOCAL_DATE、ISO_LOCAL_DATE_TIME 等。模式字母：yyyy 年、MM 月、dd 日、HH 24 时、mm 分、ss 秒、SSS 毫秒；本地化格式用 ofLocalizedDate(FormatStyle.LONG)。', '', '进阶', '', 179 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'DateTimeFormatter 格式化');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Period 与 Duration 计算', '日期量与时间量的分工', '两个时间差类分工明确：Period 基于日历的"年月日"量，Duration 基于精确时间的"时分秒毫秒"量。

Period.between(start, end) 计算两个 LocalDate 的差距，getYears/getMonths/getDays 分别取值，toTotalMonths() 换算总月数；注意 getDays() 不是总天数，算总天数用 ChronoUnit.DAYS.between(a, b)。Duration.between(a, b) 接受 LocalDateTime 或 Instant，toDays/toHours/toMinutes/toMillis 换算，isNegative 判断方向。

它们都能 plus 到其他时间对象上：date.plus(period)、dateTime.plus(duration)。典型应用：计算年龄用 Period，计算接口耗时、超时控制用 Duration。', '', '进阶', '', 180 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Period 与 Duration 计算');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'ZonedDateTime 时区处理', '同一时刻的北京时间与纽约时间', 'ZonedDateTime = LocalDateTime + ZoneId，是带完整时区规则（含夏令时）的时间。创建：ZonedDateTime.now(ZoneId.of("Asia/Shanghai"))、localDateTime.atZone(zone)。

核心方法 withZoneSameInstant(zone) 把同一时刻换算到另一个时区：北京时间下午三点等于纽约凌晨（具体差几小时取决于夏令时），这正是跨国系统展示时间的标准操作。getOffset() 取当前偏移。

设计准则：服务器存储和传输用 Instant（UTC 时间戳），展示层才转 ZonedDateTime 加时区；不要存"本地时间字符串"。OffsetDateTime 用固定偏移量（如 +08:00），适合协议交换；ZoneId.systemDefault() 取系统时区但应避免依赖。', 'import java.time.LocalDateTime;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.time.format.DateTimeFormatter;

class Main {
    public static void main(String[] args) {
        DateTimeFormatter fmt = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm");
        ZonedDateTime beijing = ZonedDateTime.now(ZoneId.of("Asia/Shanghai"));
        System.out.println("北京: " + beijing.format(fmt));
        ZonedDateTime newYork = beijing.withZoneSameInstant(ZoneId.of("America/New_York"));
        System.out.println("纽约同一时刻: " + newYork.format(fmt));
        System.out.println("北京偏移: " + beijing.getOffset());
        System.out.println("UTC 小时: " + beijing.withZoneSameInstant(ZoneId.of("UTC")).getHour());
        System.out.println("UTC 偏移: " + newYork.getOffset());
    }
}
', '进阶', '', 181 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'ZonedDateTime 时区处理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Date 与 Calendar 的老坑', '0 起月份与线程不安全的格式化', 'java.util.Date 的设计失误：构造器 new Date(2024, 3, 15) 中年份要减 1900、月份从 0 开始（3 代表四月），这套 API 早已标记废弃。Date 本身还是可变的（setTime 可改），作为字段返回会泄露内部状态。

Calendar 稍好但依然反人类：月份照旧 0 起、字段常量晦涩（Calendar.DAY_OF_WEEK）、getActualMaximum 等调用冗长。最大的坑是 SimpleDateFormat 线程不安全：共享实例并发 format/parse 会产生错乱结果甚至 NumberFormatException，老系统高发。

迁移路径：老 API 与新 API 通过 Instant 桥接——date.toInstant()、Date.from(instant)。新代码一律 java.time；必须维护老代码时，SimpleDateFormat 用局部变量或 ThreadLocal 隔离。', '', '进阶', '', 182 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Date 与 Calendar 的老坑');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '创建线程的两种方式', 'Runnable 优先于继承 Thread', '方式一：实现 Runnable 接口传给 Thread 构造器；方式二：继承 Thread 类重写 run()。两种方式最终都是调用 Thread.start() 启动。Java 8 后 Runnable 是函数式接口，直接用 lambda 最简洁。

优先实现 Runnable 的理由：Java 单继承，类继承了 Thread 就不能再继承别的；任务（Runnable）与执行机制（Thread）解耦，同一个任务对象可以交给线程池复用；Thread 类本身实现了 Runnable，继承方式其实是"任务和执行器混在一起"的历史设计。

严格说还有第三种方式：实现 Callable 配合线程池提交，能拿返回值——但那不是创建线程，是提交任务。start() 才会创建真正的操作系统线程。', 'class Main {
    static void work() {
        System.out.println("方法引用: " + Thread.currentThread().getName());
    }

    public static void main(String[] args) throws InterruptedException {
        Thread t1 = new Thread(() -> System.out.println("lambda: " + Thread.currentThread().getName()));
        t1.start();
        Thread t2 = new Thread(Main::work);
        t2.start();
        Thread t3 = new Thread(new Runnable() {
            @Override
            public void run() {
                System.out.println("匿名类: " + Thread.currentThread().getName());
            }
        });
        t3.start();
        t1.join();
        t2.join();
        t3.join();
        System.out.println("全部结束");
    }
}
', '并发', '', 183 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '创建线程的两种方式');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'start 与 run 的本质区别', 'run 只是普通方法调用', 'start() 做三件事：向操作系统申请创建新线程、把线程纳入调度、由新线程回调 run() 方法。每个 Thread 对象的 start() 只能调一次，重复调用抛 IllegalThreadStateException。

直接调用 run() 完全不创建线程：它只是普通的方法调用，代码在当前线程同步执行，和其他方法没有任何区别。这是初学者最常见的误解之一——程序"能跑"但根本没并发。

验证方法：在 run 里打印 Thread.currentThread().getName()，run() 调用显示 main，start() 后显示 Thread-0。同理，start 之后想再执行一次任务逻辑，只能再调 run()（在当前线程）或新建 Thread。', 'class Main {
    public static void main(String[] args) throws InterruptedException {
        Thread t = new Thread(() -> System.out.println("执行者: " + Thread.currentThread().getName()));
        t.run();
        System.out.println("直接 run 不创建线程");
        t.start();
        t.join();
        System.out.println("start 后才在新线程执行");
    }
}
', '并发', '', 184 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'start 与 run 的本质区别');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'join 等待线程结束', '等待目标线程死亡的 wait 实现', 'join() 让当前线程阻塞，直到被 join 的线程执行结束。典型场景：主线程启动若干工作线程后，join 全部再等汇总结果。

源码实现很优雅：public final void join() 内部是 synchronized (this) { while (isAlive()) wait(); }，线程死亡时 JVM 自动 notifyAll 唤醒等待者。join(long millis) 可设超时，超时后即使线程没结束也会返回，要用 isAlive() 确认。

注意 join 是等待不是打断：目标线程该怎么跑还怎么跑。join 发生在自己 join 自己（如线程内 t.join() 其中 t 就是自己）会永久阻塞。JDK8 之前它是少数合法的"线程间协作原语"，如今更多是理解 wait/notify 的教学样本。', '', '并发', '', 185 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'join 等待线程结束');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'interrupt 中断的正确姿势', '标志位协作而非强杀', 'interrupt() 不是杀死线程，只是设置线程的中断标志位，把"该不该停"的决定权留给线程自己。两种响应方式：运行中的循环任务用 Thread.currentThread().isInterrupted() 检查标志；阻塞中的线程（sleep/wait/join）会收到 InterruptedException。

关键细节：抛出 InterruptedException 时中断标志会被清除。如果 catch 后还要继续上层判断，必须调用 Thread.currentThread().interrupt() 恢复标志，否则上层永远不知道发生过中断——这是最常见的错误。

已废弃的 stop() 会立即杀死线程并释放所有锁，可能破坏共享数据的一致性，JDK 早已标记 deprecated。优雅关闭线程的唯一正确姿势就是中断加协作检查。', 'class Main {
    public static void main(String[] args) throws InterruptedException {
        Thread worker = new Thread(() -> {
            while (!Thread.currentThread().isInterrupted()) {
                try {
                    Thread.sleep(100);
                } catch (InterruptedException e) {
                    System.out.println("睡眠中被中断，清理后退出");
                    Thread.currentThread().interrupt();
                    return;
                }
            }
            System.out.println("循环检测到中断退出");
        });
        worker.start();
        Thread.sleep(250);
        worker.interrupt();
        worker.join();
        System.out.println("主线程结束");
    }
}
', '并发', '', 186 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'interrupt 中断的正确姿势');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '线程的六种状态', 'NEW 到 TERMINATED 的流转', 'java.lang.Thread.State 枚举定义六种状态：NEW 已创建未启动；RUNNABLE 可运行（包含正在运行和等待 CPU 调度，Java 不区分）；BLOCKED 等待 monitor 锁（进 synchronized 没抢到）；WAITING 无限期等待（wait/join/park 无超时）；TIMED_WAITING 限时等待（sleep、带超时的 wait/join）；TERMINATED 已终止。

流转规律：start() 使 NEW 变 RUNNABLE；抢不到锁进 BLOCKED，拿到锁回 RUNNABLE；wait/sleep 进等待态，被唤醒或超时回 RUNNABLE；run 执行完毕进 TERMINATED。

两个常考点：BLOCKED 专指等 synchronized 锁，等 Lock.lock() 在 JVM 层面算 WAITING；线程一旦 TERMINATED 不能复活，再次 start 抛异常。getState() 可查询当前状态，jstack 输出里就是这些状态。', '', '并发', '', 187 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '线程的六种状态');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'synchronized 三种用法', '实例锁 Class 锁与指定对象锁', 'synchronized 有三种使用形态，锁的对象不同：修饰实例方法，锁的是 this（当前实例）；修饰 static 方法，锁的是类的 Class 对象（全类唯一）；修饰代码块，锁的是括号里指定的任意对象，推荐这种——粒度最小且明确。

互斥的前提是多线程竞争同一把锁：实例方法锁对不同实例互不影响，static 方法锁对所有实例生效。锁是可重入的：同一线程可重复获取自己已持有的锁，不会死锁自己。

保证两个语义：互斥（同一时刻只有一个线程进临界区，原子性）与可见性（解锁前对共享变量的修改对下一个拿锁的线程可见）。注意别用 String、Integer 这类可能被 intern/缓存共享的对象当锁。', 'class Main {
    static int counter = 0;
    static final Object LOCK = new Object();

    static synchronized void addOne() {
        counter++;
    }

    static void addByBlock() {
        synchronized (LOCK) {
            counter++;
        }
    }

    public static void main(String[] args) throws InterruptedException {
        Runnable task = () -> {
            for (int i = 0; i < 10000; i++) {
                addOne();
                addByBlock();
            }
        };
        Thread t1 = new Thread(task);
        Thread t2 = new Thread(task);
        t1.start();
        t2.start();
        t1.join();
        t2.join();
        System.out.println("期望 40000 实际: " + counter);
    }
}
', '并发', '', 188 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'synchronized 三种用法');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'wait 与 notify 协作', '等待通知必须持有同一把锁', 'wait/notify/notifyAll 定义在 Object 上（因为锁是对象级别的），且必须在 synchronized 块内调用，否则抛 IllegalMonitorStateException。wait() 释放当前持有的锁并进入该锁的等待集；notify() 随机唤醒一个等待者，notifyAll() 唤醒全部。

标准范式：synchronized (lock) { while (!条件) lock.wait(); 干活 }。必须用 while 而不是 if 检查条件，原因有二：虚假唤醒（spurious wakeup，JVM 允许 wait 无通知返回）和多个等待者竞争（被唤醒时条件可能已被别的线程改掉）。

等待线程被唤醒后不会立即执行，要重新竞争锁。notify 早醒的问题（通知先于等待发生则信号丢失）也要靠条件标志位解决。这套机制是 BlockingQueue 等并发组件的底层原理。', 'class Main {
    public static void main(String[] args) throws InterruptedException {
        Object lock = new Object();
        boolean[] ready = {false};
        Thread waiter = new Thread(() -> {
            synchronized (lock) {
                while (!ready[0]) {
                    try {
                        lock.wait();
                    } catch (InterruptedException e) {
                        return;
                    }
                }
                System.out.println("等待方被唤醒");
            }
        });
        waiter.start();
        Thread.sleep(100);
        synchronized (lock) {
            ready[0] = true;
            lock.notify();
        }
        waiter.join();
        System.out.println("主线程结束");
    }
}
', '并发', '', 189 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'wait 与 notify 协作');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'volatile 可见性保证', '可见有序但不保证原子', 'volatile 修饰的变量有两个保证：可见性——一个线程写入后，其他线程立刻读到新值（写立即刷回主存，读绕过本地缓存直接读主存）；有序性——禁止相关指令重排序（通过内存屏障实现）。

它明确不保证原子性：counter++ 是读、加、写三步，volatile 管不了中间被插队，所以计数必须用 synchronized 或 AtomicInteger。

经典正确用法：一写多读的状态标志位（如 volatile boolean running 控制线程退出）、双重检查锁单例中修饰 instance（防止对象半初始化被其他线程看到）。volatile long/double 还保证 64 位读写的原子性。理解 JMM 的 happens-before 规则是用好 volatile 的前提。', '', '并发', '', 190 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'volatile 可见性保证');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'AtomicInteger 与 CAS 原理', '无锁自旋的原子计数器', 'java.util.concurrent.atomic 包的原子类用 CAS（Compare-And-Swap）实现无锁线程安全。compareAndSet(expect, update) 语义：当前值等于 expect 就原子地换成 update 并返回 true，否则返回 false 不做任何修改。

CAS 底层是 CPU 指令（x86 的 cmpxchg，经 Unsafe.compareAndSwapInt 触发），整条"比较加交换"不可分割。incrementAndGet 的实现是自旋循环：读旧值、算新值、CAS 提交，失败就重试，直到成功——无锁但高竞争时自旋有 CPU 开销，此时 LongAdder 分段计数更快。

家族成员：AtomicInteger/AtomicLong/AtomicBoolean 基本类型，AtomicReference 对象引用，AtomicIntegerArray 数组，AtomicIntegerFieldUpdater 更新对象字段。', 'import java.util.concurrent.atomic.AtomicInteger;

class Main {
    public static void main(String[] args) throws InterruptedException {
        AtomicInteger counter = new AtomicInteger(0);
        Runnable task = () -> {
            for (int i = 0; i < 10000; i++) {
                counter.incrementAndGet();
            }
        };
        Thread t1 = new Thread(task);
        Thread t2 = new Thread(task);
        t1.start();
        t2.start();
        t1.join();
        t2.join();
        System.out.println("两线程各加一万: " + counter.get());
        System.out.println("CAS 更新: " + counter.compareAndSet(20000, 0));
        System.out.println("现在值: " + counter.get());
    }
}
', '并发', '', 191 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'AtomicInteger 与 CAS 原理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'AtomicReference 与 ABA 问题', '引用比较与版本号解法', 'AtomicReference<V> 把 CAS 推广到对象引用：compareAndSet(expect, update) 原子替换引用，注意比较用的是 == 引用相等而不是 equals。常用 updateAndGet/getAndUpdate 函数式更新。

ABA 问题：CAS 只比较"现在是不是 A"，如果值经历了 A→B→A 的变化，CAS 无法察觉，照样成功。多数数值场景无害，但无锁栈、无锁队列的指针复用场景会导致结构损坏。

解决方案是给引用配版本号：AtomicStampedReference 携带 int 戳，compareAndSet 同时校验引用和戳，每次修改戳加一；AtomicMarkableReference 只带一个 boolean 标记，适合"是否被删除"这类二态场景。这也是面试区分 CAS 理解深度的分水岭。', '', '并发', '', 192 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'AtomicReference 与 ABA 问题');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'ThreadLocal 线程隔离', '每个线程一份独立副本', 'ThreadLocal 为每个线程提供变量的独立副本：线程 A set 的值，线程 B get 不到，天然线程安全。典型应用：SimpleDateFormat 线程隔离、请求上下文（用户 ID、租户）透传、数据库连接绑定。

底层结构：Thread 类有个 threadLocals 字段，是 ThreadLocalMap（定制哈希表），key 是 ThreadLocal 对象本身（弱引用），value 是存的值（强引用）。set/get 就是操作当前线程的这个 map。

线程池环境下铁律：用完必须 remove()。因为线程被复用，上一个人的值会串给下一个人（数据错乱），且 value 强引用导致内存泄漏。static final ThreadLocal 声明一个共享的 key 是标准写法。', 'class Main {
    private static final ThreadLocal<String> CONTEXT = new ThreadLocal<>();

    public static void main(String[] args) throws InterruptedException {
        Runnable task = () -> {
            CONTEXT.set("属于-" + Thread.currentThread().getName());
            System.out.println(CONTEXT.get());
            CONTEXT.remove();
        };
        Thread t1 = new Thread(task);
        Thread t2 = new Thread(task);
        t1.start();
        t2.start();
        t1.join();
        t2.join();
        System.out.println("主线程读: " + CONTEXT.get());
    }
}
', '并发', '', 193 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'ThreadLocal 线程隔离');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'ThreadLocal 内存泄漏防范', '弱引用 key 与强引用 value', '泄漏机理：ThreadLocalMap 的 Entry 对 key（ThreadLocal 对象）是弱引用，对 value 是强引用。当外部不再引用 ThreadLocal 时，key 会被 GC 回收变成 null，但 value 仍被 Entry 强引用——只要线程活着（线程池线程长期存活），这个 value 永远无法访问也永远无法回收，形成内存泄漏。

源码的缓解：set/get/remove 时会顺手清理 key 为 null 的条目（启发式清理），但不保证及时。

工程防范三件套：ThreadLocal 用 static 修饰只创建一个（key 永不失效）；任务结束在 finally 里 remove()；封装工具类统一管理（如 TransmittableThreadLocal 或自研 ContextHolder），把 remove 藏进拦截器/过滤器里。', '', '并发', '', 194 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'ThreadLocal 内存泄漏防范');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'InheritableThreadLocal 父子传递', '创建瞬间拷贝父线程的值', 'InheritableThreadLocal 解决"子线程读不到父线程 ThreadLocal 值"的问题：父线程创建子线程时（new Thread 那一刻），会把父线程 inheritableThreadLocals 里的值拷贝一份给子线程。典型场景：主线程设置的 traceId 传递给手动 new 出来的子线程。

两个致命局限：拷贝只发生在 Thread 构造时刻——线程池的线程是提前创建并复用的，任务提交时并不会重新拷贝，所以在线程池里它完全失效（拿到的是老值）；拷贝是浅拷贝，父子共享可变对象会互相影响。

线程池场景的解决方案：阿里开源的 TransmittableThreadLocal（TTL），通过包装 Runnable/线程池在任务提交时快照、执行时回放、结束后恢复。JDK21 的 ScopedValue 是官方 newer 方向。', '', '并发', '', 195 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'InheritableThreadLocal 父子传递');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'ThreadPoolExecutor 七大参数', '核心最大队列与拒绝策略', 'ThreadPoolExecutor 完整构造器七个参数：corePoolSize 核心线程数（常驻）、maximumPoolSize 最大线程数、keepAliveTime 非核心线程空闲存活时间、workQueue 任务队列、threadFactory 线程工厂（命名便于排查）、handler 拒绝策略。

任务提交流程：线程数 < 核心数直接开新线程 → 核心满进队列排队 → 队列满且 < 最大数开非核心线程 → 都满触发拒绝策略。注意反直觉点：队列没满之前最大线程数不生效，所以无界队列配再大的 maximumPoolSize 也没用。

四种拒绝策略：AbortPolicy 抛异常（默认）、CallerRunsPolicy 让提交者自己跑（天然背压）、DiscardPolicy 静默丢弃、DiscardOldestPolicy 丢队首再试。关闭用 shutdown（等任务完成）或 shutdownNow（中断）。', 'import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

class Main {
    public static void main(String[] args) throws InterruptedException {
        ThreadPoolExecutor pool = new ThreadPoolExecutor(
                2,
                4,
                60,
                TimeUnit.SECONDS,
                new ArrayBlockingQueue<>(10),
                new ThreadPoolExecutor.CallerRunsPolicy());
        for (int i = 1; i <= 6; i++) {
            int id = i;
            pool.execute(() -> System.out.println("任务 " + id + " 由 " + Thread.currentThread().getName() + " 执行"));
        }
        System.out.println("核心: " + pool.getCorePoolSize() + " 最大: " + pool.getMaximumPoolSize());
        pool.shutdown();
        pool.awaitTermination(1, TimeUnit.SECONDS);
        System.out.println("已关闭");
    }
}
', '并发', '', 196 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'ThreadPoolExecutor 七大参数');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Executors 工厂方法隐患', '无界队列与无限线程的 OOM', 'Executors 的工厂方法看着方便，生产环境却是事故温床，问题都出在默认参数上。

newFixedThreadPool 与 newSingleThreadExecutor：核心=最大=n，但队列是无界 LinkedBlockingQueue——任务生产速度超过消费速度时，队列无限堆积直至 OOM。newCachedThreadPool：队列是 SynchronousQueue，但最大线程数是 Integer.MAX_VALUE，任务洪峰时创建海量线程，同样 OOM 或耗尽系统资源。newScheduledThreadPool 也是无界队列。

《阿里巴巴 Java 开发手册》强制规定：线程池不允许用 Executors 创建，必须通过 ThreadPoolExecutor 显式指定七个参数——有界队列、命名 ThreadFactory、明确的拒绝策略，让每一个数值都是深思熟虑的结果。', '', '并发', '', 197 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Executors 工厂方法隐患');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Callable 与 Future', '有返回值的异步任务', 'Runnable 的 run() 无返回不能抛受检异常；Callable<V> 的 call() 返回 V 且声明 throws Exception，适合需要结果的异步任务。

ExecutorService.submit(callable) 提交后返回 Future<V>：get() 阻塞等待并取结果（可能抛 ExecutionException 包装任务异常）、get(timeout, unit) 限时等待抛 TimeoutException、isDone 查询、cancel(true) 尝试取消（中断）。Future 本身只能取一次结果，取完语义终结。

局限：多个 Future 想编排"都完成再继续""任一完成就行""前一个结果喂给后一个"都要手写阻塞与等待，代码又臭又脆。这正是 JDK8 引入 CompletableFuture 的动机——声明式编排异步任务。submit(Runnable) 也返回 Future<?>，拿的是 null 结果。', 'import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;

class Main {
    public static void main(String[] args) throws Exception {
        ExecutorService pool = Executors.newSingleThreadExecutor();
        Callable<Integer> task = () -> {
            Thread.sleep(100);
            return 42;
        };
        Future<Integer> future = pool.submit(task);
        System.out.println("提交后立即返回不阻塞");
        System.out.println("拿到结果: " + future.get());
        Future<Integer> quick = pool.submit(() -> 1);
        System.out.println("带超时获取: " + quick.get(1, TimeUnit.SECONDS));
        pool.shutdown();
    }
}
', '并发', '', 198 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Callable 与 Future');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'CompletableFuture 编排与异常', '链式异步与 allOf 组合', 'CompletableFuture 把 Future 升级为可编排的异步管道。起点：supplyAsync(Supplier) 有返回、runAsync(Runnable) 无返回，默认跑在 ForkJoinPool.commonPool，IO 任务务必传自定义 Executor。

链式变换：thenApply(Function) 转换结果、thenAccept(Consumer) 消费、thenRun 无参收尾；thenCompose(f) 把返回 Future 的函数结果扁平化（防嵌套），thenCombine(other, BiFunction) 合并两个独立异步；thenApplyAsync 换线程池执行。

批量与容错：allOf 等全部完成、anyOf 任一完成即返回；exceptionally 捕获上游异常给默认值、handle 统一处理结果与异常、whenComplete 类似 finally。get/join 阻塞取值，join 抛非受检异常更适合链式场景。', 'import java.util.concurrent.CompletableFuture;
import java.util.concurrent.ExecutionException;

class Main {
    public static void main(String[] args) throws ExecutionException, InterruptedException {
        CompletableFuture<String> future = CompletableFuture
                .supplyAsync(() -> "java")
                .thenApply(String::toUpperCase)
                .thenApply(s -> s + "-21")
                .exceptionally(ex -> "出错: " + ex.getMessage());
        System.out.println(future.get());

        CompletableFuture<Integer> a = CompletableFuture.supplyAsync(() -> 1);
        CompletableFuture<Integer> b = CompletableFuture.supplyAsync(() -> 2);
        CompletableFuture.allOf(a, b).join();
        System.out.println("全部完成: " + (a.join() + b.join()));

        CompletableFuture<String> chained = CompletableFuture
                .supplyAsync(() -> 10)
                .thenCompose(n -> CompletableFuture.supplyAsync(() -> "值=" + n));
        System.out.println(chained.get());
    }
}
', '并发', '', 199 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'CompletableFuture 编排与异常');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'ReentrantLock 与 Condition', '手动加锁与多条件队列', 'ReentrantLock 是 synchronized 的可编程替代品：lock() 加锁、unlock() 解锁，解锁必须放 finally（synchronized 自动释放没这个问题）。构造传 true 变公平锁（按等待顺序，吞吐下降，慎用）。

比 synchronized 多出的能力：tryLock() 立即尝试不阻塞、tryLock(timeout) 超时放弃（防死锁利器）、lockInterruptibly() 等待中可响应中断、isLocked/getHoldCount 可观测、配合多个 Condition。

Condition 替代 wait/notify：condition.await()/signal()/signalAll() 必须在对应锁持有期间调用；一把锁可以创建多个 Condition（如 notFull、notEmpty），生产者消费者各自精确唤醒，避免 notify 唤醒错对象的低效。选择原则：简单场景 synchronized，需要超时、可中断、多条件或公平性才上 ReentrantLock。', '', '并发', '', 200 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'ReentrantLock 与 Condition');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'ReadWriteLock 与 StampedLock', '读写分离与乐观读', 'ReentrantReadWriteLock 把锁拆成两把：readLock 共享（多线程同时读互不阻塞）、writeLock 独占（写时其他读写都等待），适合读多写少且读操作耗时的场景（缓存、配置）。规则：写锁可降级为读锁（持有写锁时获取读锁再释放写锁），读锁不能升级为写锁（会死锁）。

StampedLock（JDK8）进一步优化：不可重入，但提供三种模式——writeLock 独占、readLock 共享、tryOptimisticRead 乐观读：不真正加锁直接读，读完用 validate(stamp) 校验期间有没有发生过写，有则升级为悲观读锁重读。读远多于写且数据冲突少时性能最佳。

注意 StampedLock 的 stamp 必须配对释放（unlockRead(stamp)），且不可重入、没有条件队列，用错代价比 ReentrantReadWriteLock 更高。', '', '并发', '', 201 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'ReadWriteLock 与 StampedLock');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'CountDownLatch 与 CyclicBarrier', '等大家与互等的区别', 'CountDownLatch 是一次性倒数门闩：构造时给计数 N，每个完成任务的线程 countDown()，await() 的线程等到计数归零才继续。典型场景：主线程等所有子任务完成再汇总；也可反向用（一个线程 await 多个 latch）做启动依赖。计数不能重置，用完即废。

CyclicBarrier 是循环栅栏：N 个线程各自 await()，都到齐后一起放行，且可以进入下一轮（cyclic 可重用）。构造时可传 Runnable barrierAction，到齐时先执行它（如"合并本轮结果"）。典型场景：多线程分阶段齐步推进、并行计算每轮同步。

记忆法：Latch 是"一个人等大家"（计数归零），Barrier 是"大家互相等"（到齐放行）。两者都基于 AQS 实现。', 'import java.util.concurrent.CountDownLatch;
import java.util.concurrent.CyclicBarrier;

class Main {
    public static void main(String[] args) throws InterruptedException {
        CountDownLatch latch = new CountDownLatch(3);
        for (int i = 1; i <= 3; i++) {
            int id = i;
            new Thread(() -> {
                System.out.println("任务 " + id + " 完成");
                latch.countDown();
            }).start();
        }
        latch.await();
        System.out.println("全部完成，主线程继续");

        CyclicBarrier barrier = new CyclicBarrier(3, () -> System.out.println("三人到齐，集合出发"));
        for (int i = 1; i <= 3; i++) {
            int id = i;
            new Thread(() -> {
                System.out.println("线程 " + id + " 到达");
                try {
                    barrier.await();
                } catch (Exception e) {
                    Thread.currentThread().interrupt();
                }
            }).start();
        }
        Thread.sleep(500);
    }
}
', '并发', '', 202 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'CountDownLatch 与 CyclicBarrier');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'Semaphore 信号量限流', '许可证控制并发上限', 'Semaphore 维护一组许可证：acquire() 拿一个（没有就阻塞等待），release() 归还一个。构造 Semaphore(10) 表示最多 10 个线程同时进入临界区，常用于资源池大小控制与接口限流（如限制同时下载数）。

细节：release() 可以在没有 acquire 的情况下调用，会增加许可数（可用作"信号"）；acquire 可中断，tryAcquire 非阻塞或带超时；构造传 true 使用公平模式按排队顺序发放。

与锁的区别：锁是互斥（1 个许可）且强调持有者的身份（可重入），Semaphore 只数数量不认人，线程 A 拿的许可线程 B 可以还。当互斥锁用不建议（release 语义太松），限流、连接池、 bounded buffer 才是它的主场。BlockingQueue 内部就用它实现有界容量。', '', '并发', '', 203 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'Semaphore 信号量限流');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'ConcurrentHashMap 并发演进', '从分段锁到 CAS 加 synchronized', 'JDK7 的 ConcurrentHashMap 用分段锁：内部 16 个 Segment（继承 ReentrantLock），每个 Segment 独立管一段数据，理论上并发度 16。问题是锁粒度仍然偏粗，且扩容以段为单位复杂低效。

JDK8 彻底重写：抛弃 Segment，回到"数组 + 链表 + 红黑树"结构（与 HashMap 一致），并发控制改为——空桶 CAS 放入首节点；有冲突时 synchronized 只锁住该桶的头节点，锁粒度细到一个桶，不同桶完全并行。get 全程无锁：Node 的 value 和 next 用 volatile 保证可见。

计数用 baseCount 加 CounterCell 数组分散热点（LongAdder 思想），size() 累加各段。putIfAbsent、compute、merge 是原子复合操作，替代"先 get 再 put"的错误写法。它的 size 是弱一致的，精确计数请用 LongAdder。', '', '并发', '', 204 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'ConcurrentHashMap 并发演进');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'CopyOnWriteArrayList 写时复制', '读无锁写复制的快照容器', 'CopyOnWriteArrayList 的核心思想：写操作（add/set/remove）先复制一份底层数组，在副本上修改，最后用 volatile 引用一次性替换；读操作直接读当前数组，完全不加锁。

收益与代价：读极快且无锁，读写之间也不互斥（读者看到的是旧快照，弱一致性）；但每次写都全量复制数组，写频繁时内存和 CPU 开销巨大。写操作之间用一把锁互斥。

适用场景画像：读多写极少且数据量不大——监听器/回调列表、配置白名单、黑名单。遍历其迭代器不会抛 ConcurrentModificationException（快照语义），但也不支持迭代器的 remove。写多的并发列表用 Collections.synchronizedList 或干脆换数据结构。', '', '并发', '', 205 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'CopyOnWriteArrayList 写时复制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', 'BlockingQueue 阻塞队列家族', 'put take 的自动阻塞语义', 'BlockingQueue 在 Queue 基础上增加阻塞语义：put 队列满时阻塞、take 队列空时阻塞，天然实现生产者消费者解耦。另有 offer/poll（非阻塞，可带超时）和 add/remove（失败抛异常）两套操作。

家族成员：ArrayBlockingQueue 有界数组（必须给容量，读写共用一把锁）；LinkedBlockingQueue 链表（可选容量，默认无界，读写两把锁吞吐更高）；SynchronousQueue 不存元素，put 必须等 take 配对交接（线程池直接移交任务用）；PriorityBlockingQueue 无界优先级堆；DelayQueue 元素到期才能取（延迟任务）。

它是 java.util.concurrent 多数组件的基石：线程池的任务队列、生产者消费者模型、Executors 工厂方法的背后都是它。无界 LinkedBlockingQueue 是线程池 OOM 的元凶，务必显式给容量。', '', '并发', '', 206 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = 'BlockingQueue 阻塞队列家族');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '死锁排查与预防', 'jstack 定位与破坏四条件', '死锁四个必要条件：互斥、占有且等待（拿着 A 锁等 B 锁）、不可剥夺、循环等待。破坏任意一条即可预防：最常用的是固定加锁顺序（所有线程都按 A→B 的顺序拿锁，循环等待就不成立），其次是 tryLock 超时主动放弃，以及缩小锁范围、用并发容器替代手写同步。

排查工具：jstack <pid> 输出线程 dump，搜 "Found one Java-level deadlock" 直接定位两个线程各自持有的锁和等待的锁；jconsole/VisualVM 的死锁检测页签；代码里用 ThreadMXBean.findDeadlockedThreads() 可编程检测。线程大量 BLOCKED 且状态长期不变是强烈信号。

预防编码习惯：锁按全局序获取、避免在持锁时调用外部未知方法（回调可能再拿别的锁）、锁粒度尽量小、能用 java.util.concurrent 现成组件就不手写 wait/notify。', '', '并发', '', 207 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '死锁排查与预防');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'basics', '虚拟线程 Virtual Thread', '百万级轻量线程的 JDK21 答案', '虚拟线程（JDK21 转正，JEP 444）是 JVM 调度的超轻量线程：不再是 1:1 映射操作系统线程，而是 M 个虚拟线程复用在少量"载体"平台线程上，阻塞时自动从载体卸载（unmount），唤醒再挂载。创建成本极低，单机百万级毫无压力。

设计目标是终结"一个请求一个线程"模型的资源瓶颈：IO 密集服务（Web、RPC、数据库访问）可以用最直白的同步写法获得接近异步的吞吐，再也不必为了性能写回调地狱。CPU 密集任务无收益（瓶颈在计算不在线程数）。

使用：Thread.startVirtualThread(runnable)、Thread.ofVirtual().start(...)、Executors.newVirtualThreadPerTaskExecutor()。注意点：synchronized 内阻塞会钉住（pinning）载体线程（JDK24 已大幅改善），热路径改用 ReentrantLock；ThreadLocal 海量使用要评估内存。', 'import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Executors;

class Main {
    public static void main(String[] args) throws InterruptedException {
        Thread v = Thread.startVirtualThread(() -> System.out.println("虚拟线程: " + Thread.currentThread()));
        v.join();
        List<Thread> threads = new ArrayList<>();
        for (int i = 0; i < 10000; i++) {
            threads.add(Thread.startVirtualThread(() -> {}));
        }
        for (Thread t : threads) {
            t.join();
        }
        System.out.println("轻松创建并跑完 10000 个虚拟线程");
        try (var executor = Executors.newVirtualThreadPerTaskExecutor()) {
            executor.submit(() -> System.out.println("池化执行 isVirtual=" + Thread.currentThread().isVirtual()));
        }
        System.out.println("主线程结束");
    }
}
', '并发', '', 208 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'basics' AND title = '虚拟线程 Virtual Thread');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'IoC 控制反转思想', '对象创建权交给容器，依赖由外部注入', '传统写法中对象自己 new 依赖，导致代码紧耦合、难测试。IoC（控制反转）把"创建对象、组装依赖"的权力反转给容器：你只管声明需要什么，容器负责找齐并注入。控制权从"调用方"反转到"容器"，因此叫控制反转。DI（依赖注入）是实现 IoC 的手段，常见方式有构造器注入、setter 注入、字段注入。好处：解耦、易替换实现、易单元测试（可注入 mock）。Spring 的 IoC 容器（ApplicationContext）启动时扫描并实例化所有 Bean，按依赖关系组装成对象图。常见坑：在构造器里再 new 一个依赖，等于绕过了容器；应全部声明为依赖交给容器。', 'import java.util.HashMap;
import java.util.Map;

// 模拟 IoC：对象由容器创建并注入依赖，而非自己 new
interface MessageService { String send(String msg); }

class EmailService implements MessageService {
    public String send(String msg) { return "[Email] " + msg; }
}

class SmsService implements MessageService {
    public String send(String msg) { return "[SMS] " + msg; }
}

class NotificationController {
    private final MessageService service;   // 依赖由容器注入
    NotificationController(MessageService service) { this.service = service; }
    String notify(String msg) { return service.send(msg); }
}

// 迷你容器：注册 Bean 并提供获取入口
class MiniContainer {
    private final Map<Class<?>, Object> beans = new HashMap<>();
    <T> void register(Class<T> type, T bean) { beans.put(type, bean); }
    @SuppressWarnings("unchecked")
    <T> T getBean(Class<T> type) { return (T) beans.get(type); }
}

class Main {
    static void main(String[] args) {
        MiniContainer ctx = new MiniContainer();
        ctx.register(MessageService.class, new EmailService());
        ctx.register(NotificationController.class,
                new NotificationController(ctx.getBean(MessageService.class)));

        NotificationController c = ctx.getBean(NotificationController.class);
        System.out.println(c.notify("你好，IoC！"));
        // 切换实现只需改注册处，调用方代码不变——这就是控制反转的价值
    }
}', 'Spring', '入门', 7 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'IoC 控制反转思想');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '依赖注入三种方式', '构造器、setter、字段注入的取舍', '三种注入方式：构造器注入（官方推荐——依赖必填、可声明 final、单元测试时 new 对象传 mock 即可）；setter 注入（适合可选依赖、允许后期修改）；字段注入（@Autowired 直接标字段，最简洁但隐藏依赖、无法 final、脱离容器难测试）。要点：必填依赖用构造器，可选依赖用 setter，字段注入只建议写 demo。Spring 4.3+ 只有一个构造器时可省略 @Autowired。常见坑：用字段注入掩盖了循环依赖；构造器注入遇循环依赖会直接启动报错，这反而是好事——把设计问题提前暴露出来。', '', 'Spring', '入门', 8 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '依赖注入三种方式');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '两大容器接口对比', 'BeanFactory 与 ApplicationContext 之别', 'BeanFactory 是最基础的 IoC 容器接口，只提供 getBean 等核心方法，采用懒加载（getBean 时才实例化），适合资源受限的极端场景。ApplicationContext 继承 BeanFactory 并补齐企业级特性：事件发布（ApplicationEventPublisher）、国际化（MessageSource）、资源加载、AOP 与 BeanPostProcessor 自动注册，且默认预实例化所有单例——启动慢一点，运行期无延迟。实际开发几乎总用 ApplicationContext（Web 应用是 WebApplicationContext）。常见坑：以为 BeanFactory 是另一个实现类——它是接口，老的 XmlBeanFactory 已废弃；业务代码里别直接用容器 API，声明依赖让容器注入即可。', '', 'Spring', '进阶', 9 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '两大容器接口对比');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Bean 生命周期全解析', '从实例化到销毁的完整回调链', '单例 Bean 生命周期：实例化（构造器）→ 属性填充（依赖注入）→ Aware 接口回调（如 BeanNameAware）→ BeanPostProcessor 前置处理 → @PostConstruct / InitializingBean.afterPropertiesSet / 自定义 init-method → BeanPostProcessor 后置处理（AOP 代理在这一步生成）→ 就绪使用 → 容器关闭时 @PreDestroy / DisposableBean / destroy-method。要点：@PostConstruct 在依赖注入完成后执行，适合做初始化；AOP 代理在初始化后才生成，构造器里调本类方法不会被代理。常见坑：在构造器中使用 @Autowired 字段——此时它还是 null，必抛 NPE。', '@Component
public class CacheManager implements InitializingBean, DisposableBean {

    public CacheManager() {
        System.out.println("1. 实例化：构造器执行");
    }

    @Autowired
    public void setDataSource(DataSource ds) {
        System.out.println("2. 属性填充：依赖注入完成");
    }

    @PostConstruct
    public void init() {
        System.out.println("3. @PostConstruct：初始化缓存");
    }

    @Override
    public void afterPropertiesSet() {
        System.out.println("4. InitializingBean 回调");
    }

    @PreDestroy
    public void shutdown() {
        System.out.println("5. 容器关闭，释放资源");
    }

    @Override
    public void destroy() { /* DisposableBean 回调 */ }
}', 'Spring', '进阶', 10 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Bean 生命周期全解析');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Bean 作用域详解', '单例、原型与 Web 三种作用域', 'singleton（默认）：容器只创建一个实例全局共享，无状态服务都用它。prototype：每次 getBean/注入都新建实例，适合有状态对象，但容器不管理其销毁回调。Web 环境另有 request（每次请求一个）、session（每个会话一个）、application（每个 ServletContext 一个）。要点：单例 Bean 注入 prototype 只会注入一次——需用 ObjectProvider、@Lookup 或注入 ApplicationContext 延迟获取。常见坑：把可变的用户态放进单例 Bean 的字段，多线程下数据串号；Web 作用域 Bean 注入单例需要开代理（proxyMode = ScopedProxyMode.TARGET_CLASS），否则启动报作用域不存在。', '', 'Spring', '入门', 11 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Bean 作用域详解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '@Autowired 装配规则', '按类型装配的匹配顺序与兜底', '@Autowired 按类型装配：先找类型匹配的 Bean，只有一个直接注入；多个时先按字段名匹配 Bean 名，再不行看 @Primary，都不满足抛 NoUniqueBeanDefinitionException；一个都没有抛 NoSuchBeanDefinitionException（可用 required=false 或 Optional 兜底）。可标注在构造器、setter、字段甚至普通方法上。集合注入：List<接口> 得到所有实现，Map<String, 接口> 的 key 是 Bean 名。常见坑：基本类型与包装类型不匹配；泛型也参与匹配（如 Repository<User>）；多实现并存时务必配合 @Qualifier 或 @Primary 明确指定，否则启动直接失败。', '@Service
public class NotifyService {

    // 同类型多个实现时：注入集合是安全的
    @Autowired
    private List<MessageSender> senders;           // 所有实现，按 @Order 排序

    @Autowired
    private Map<String, MessageSender> senderMap;  // key = Bean 名

    @Autowired(required = false)                   // 允许不存在
    private SmsSender smsSender;

    @Autowired
    public void setWechat(WechatSender wechat) {   // 标在方法上也可以
        this.wechat = wechat;
    }
}

// 多实现时指定其一：
@Component("alipaySender")
class AlipaySender implements MessageSender { }

// 使用处：@Autowired @Qualifier("alipaySender") MessageSender sender;', 'Spring', '入门', 12 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '@Autowired 装配规则');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '资源注入注解对比', '@Resource 与 @Qualifier 的分工', '@Resource（JSR-250 规范注解）：默认按名称装配，按名字找不到再按类型，可用 name 属性指定 Bean 名。@Qualifier：与 @Autowired 配合，在类型匹配的基础上按 Bean 名细化选择，解决同类型多实现的歧义。核心区别：@Autowired 先按类型，@Resource 先按名称；@Resource 不能用在构造器上。选型建议：统一用构造器注入 + 参数上 @Qualifier，语义最清晰。常见坑：@Resource(name="x") 与 @Qualifier("x") 混用时查找顺序不同导致注入错对象；@Qualifier 的值是 Bean 名而非类名；字段名恰好等于某 Bean 名时 @Autowired 会"意外成功"，改名后突然报错，很迷惑。', '// @Resource：先按名称装配（JSR-250 规范注解）
@Resource(name = "mysqlUserRepository")
private UserRepository userRepository;

// @Autowired + @Qualifier：先按类型，再按名称细化（Spring 推荐）
@Autowired
@Qualifier("localCache")
private CacheClient cacheClient;

// 构造器注入 + @Qualifier：最推荐的方式
public ReportService(@Qualifier("prodDataSource") DataSource dataSource) {
    this.dataSource = dataSource;
}', 'Spring', '入门', 13 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '资源注入注解对比');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '配置类与 Bean 声明', '@Configuration 管理第三方组件', '@Configuration 标记的类是配置类，其中 @Bean 方法的返回值会注册进容器，方法名默认就是 Bean 名。适合装配第三方组件（DataSource、RestTemplate、ObjectMapper 等）——这些类不归你写，没法加 @Component。要点：默认 proxyBeanMethods=true，配置类被 CGLIB 代理，@Bean 方法之间相互调用拿到的仍是容器单例；设为 false 则退化为普通工厂，方法互调会 new 出新对象（轻量场景性能更好）。常见坑：在 @Bean 方法里夹带业务状态；@Bean 方法返回类型建议写接口而非实现，利于日后替换；配置类被重复扫描（既 @Import 又在扫描路径）会产生告警。', '@Configuration
public class InfraConfig {

    // 方法名即 Bean 名，把第三方组件交给容器
    @Bean
    public ObjectMapper objectMapper() {
        ObjectMapper mapper = new ObjectMapper();
        mapper.setSerializationInclusion(JsonInclude.Include.NON_NULL);
        return mapper;
    }

    // 配置类被 CGLIB 代理：@Bean 方法互调拿到的仍是容器单例
    @Bean
    public JdbcTemplate jdbcTemplate(DataSource dataSource) {
        return new JdbcTemplate(dataSource);
    }
}', 'Spring', '入门', 14 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '配置类与 Bean 声明');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '@Component 家族注解', '四个组件注解的语义分工', '@Component 是通用组件注解，@Service、@Repository、@Controller、@RestController 都是它的特化，功能上等价——都会被组件扫描注册为 Bean。语义分工：@Service 标业务层；@Repository 标数据访问层（额外提供持久层异常到 DataAccessException 的转换）；@Controller 标 MVC 控制器；@RestController = @Controller + @ResponseBody。要点：分层注解让代码意图清晰，也便于按层做 AOP（如只对 @Service 加事务/日志切面）。常见坑：以为 @Service 自带事务——事务要自己加 @Transactional；扫描范围由 @SpringBootApplication 所在包决定，放在扫描包外的类不会被注册为 Bean。', '', 'Spring', '入门', 15 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '@Component 家族注解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '条件装配机制', '@Conditional 按条件注册 Bean', '@Conditional 是条件化注册 Bean 的机制：实现 Condition 接口的 matches() 返回 true 时，被标注的 @Bean 方法或配置类才会生效。Spring Boot 在其上提供一族现成条件：@ConditionalOnClass（类路径存在某类）、@ConditionalOnMissingBean（容器没有该 Bean 才注册，实现"用户可覆盖默认"）、@ConditionalOnProperty（配置项满足条件）、@ConditionalOnWebApplication 等。要点：自定义 Condition 可实现复杂逻辑，如按操作系统、按环境变量装配。常见坑：条件注解只决定注册与否，不影响已注册 Bean 的方法行为；matches() 执行时容器可能未就绪，别在里面 getBean。', '// 自定义条件：按操作系统装配
public class LinuxCondition implements Condition {
    @Override
    public boolean matches(ConditionContext context, AnnotatedTypeMetadata metadata) {
        String os = context.getEnvironment().getProperty("os.name");
        return os != null && os.toLowerCase().contains("linux");
    }
}

@Configuration
public class StorageConfig {

    @Bean
    @Conditional(LinuxCondition.class)             // 满足条件才注册
    public StorageClient linuxStorage() {
        return new LocalStorageClient("/data/oss");
    }

    @Bean
    @ConditionalOnMissingBean(StorageClient.class) // 用户没自定义才用默认
    public StorageClient defaultStorage() {
        return new DefaultStorageClient();
    }
}', 'Spring', '进阶', 16 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '条件装配机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '应用事件机制', '发布订阅解耦业务动作', 'Spring 事件机制是观察者模式的容器级实现：继承 ApplicationEvent 定义事件（Spring 4.2+ 也支持任意对象作事件），通过 ApplicationEventPublisher.publishEvent() 发布，监听方用 @EventListener 方法或实现 ApplicationListener 接口接收。典型场景：解耦业务动作与后续处理——注册成功后发邮件、订单支付后加积分。要点：默认同步执行，监听方异常会影响发布方；加 @Async 并开启 @EnableAsync 后才异步；@TransactionalEventListener 可指定事务提交后触发，避免"事务回滚但邮件已发"。常见坑：事件对象里放懒加载实体，异步监听时 Session 已关闭，一访问就抛 LazyInitializationException——事件里放 ID 和必要字段。', '// 事件：Spring 4.2+ 支持任意对象
public record OrderPaidEvent(Long orderId, BigDecimal amount) { }

@Service
public class OrderService {
    private final ApplicationEventPublisher publisher;

    public OrderService(ApplicationEventPublisher publisher) {
        this.publisher = publisher;
    }

    public void pay(Long orderId) {
        // ... 更新订单状态
        publisher.publishEvent(new OrderPaidEvent(orderId, new BigDecimal("99.00")));
    }
}

@Component
public class OrderEventListener {

    @Async                       // 异步处理，需 @EnableAsync
    @EventListener
    public void onPaid(OrderPaidEvent event) {
        // 发短信、加积分……与主流程解耦
    }

    @TransactionalEventListener(phase = TransactionPhase.AFTER_COMMIT)
    public void afterCommit(OrderPaidEvent event) {
        // 事务提交后才执行，避免回滚后误发通知
    }
}', 'Spring', '进阶', 17 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '应用事件机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '注解式事件监听', '@EventListener 的过滤与排序', '@EventListener 把任意方法变成事件监听器：参数类型即关心的事件类型，无需实现接口、无需继承 ApplicationEvent。属性：classes 可指定多个事件类型；condition 用 SpEL 过滤（如 "#event.amount > 100"），条件不满足不触发；配合 @Order 控制多个监听器的执行顺序；配合 @Async 异步执行；配合 @TransactionalEventListener(phase = AFTER_COMMIT) 保证事务提交后才处理。常见坑：condition 里写错 SpEL 变量名（应为 #event 或方法参数名）；异步监听抛异常默认只打日志，需要注册 AsyncUncaughtExceptionHandler 兜底；一个方法监听多种事件时，参数类型必须是它们的公共父类型。', '', 'Spring', '进阶', 18 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '注解式事件监听');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'SpEL 表达式语言', 'Spring 内置的动态求值语言', 'SpEL（Spring Expression Language）可在注解和 XML 中动态求值。常见用法：@Value("#{...}") 注入计算结果、@PreAuthorize("hasRole(''ADMIN'')") 权限判断、@EventListener(condition=...) 事件过滤、缓存注解 @Cacheable(key="#userId")。能力：访问 Bean（@beanName）、系统属性、方法调用、集合投影、三元运算、正则匹配。要点：# 引用变量与方法参数，${} 引用 properties 占位符，二者可嵌套但别混淆。常见坑：SpEL 在运行期求值，写错编译不报错，启动或运行时才炸；方法参数名依赖 -parameters 编译参数，否则要用 #a0、#p0 形式按位置引用。', '@Component
public class SpelDemo {

    @Value("#{systemProperties[''user.home'']}")     // 系统属性
    private String userHome;

    @Value("#{@appConfig.defaultPageSize}")        // 引用另一个 Bean 的属性
    private int pageSize;

    @Value("#{T(java.lang.Math).max(1, 10)}")      // 调用静态方法
    private int max;

    @Value("${app.name:unknown}")                  // 占位符，与 SpEL 区分
    private String appName;
}

// 缓存注解中的 SpEL：key 取方法参数
@Cacheable(cacheNames = "user", key = "#id")
public User getById(Long id) { return null; }

// 事件监听条件过滤
@EventListener(condition = "#event.amount > 1000")
public void onBigOrder(OrderPaidEvent event) { }', 'Spring', '进阶', 19 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'SpEL 表达式语言');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Resource 资源加载', '统一抽象各种来源的资源', 'Spring 用 Resource 抽象统一描述各种来源的资源：ClassPathResource（类路径）、FileSystemResource（文件系统）、UrlResource（URL）、ServletContextResource（Web 根目录）等。通过 ResourceLoader 或 @Value("classpath:xxx") 注入，ApplicationContext 本身就是 ResourceLoader。要点：classpath*: 前缀会扫描所有 jar 中的同名资源（多模块的 mapper xml 就靠它合并）；FileSystemResource 的相对路径基于 JVM 工作目录，部署后极易踩坑，优先用 classpath。常见坑：用 new FileInputStream 读打进 jar 的资源——jar 内资源不是文件系统路径，必须用 getResourceAsStream()；路径区分大小写问题在 Windows 开发、Linux 部署时才会暴露。', '', 'Spring', '入门', 20 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Resource 资源加载');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '环境与多环境抽象', 'Environment 与 Profile 体系', 'Environment 抽象统一表示运行环境：包含 profiles（激活了哪些环境）和 propertySources（属性来源：JVM 参数、环境变量、配置文件等）。通过 environment.getProperty("key") 取值，acceptsProfiles() 判断环境。Profile 让同一套代码按环境装配不同 Bean：@Profile("dev") 标注的 Bean 只在 dev 激活时注册，也可标在 @Configuration 类上整组生效。激活方式：spring.profiles.active 配置、JVM 参数 -Dspring.profiles.active=prod、环境变量 SPRING_PROFILES_ACTIVE。常见坑：@Profile 写在 @Bean 方法上时，配置类本身仍会被解析；多 profile 用逗号分隔，后激活的优先级更高。', '', 'Spring', '进阶', 21 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '环境与多环境抽象');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '加载外部配置文件', '@PropertySource 引入 properties', '@PropertySource 把额外的 properties 文件加载进 Environment，之后就能用 @Value 或 @ConfigurationProperties 读取。支持 classpath:、file: 路径，encoding 指定编码（默认 ISO-8859-1，含中文务必加 encoding="UTF-8"）。注意它只支持 properties 格式，yml 的多文件用 spring.config.import。要点：常配合 @Configuration 使用；同名 key 后加载的覆盖先加载的。常见坑：文件不存在导致启动报错，加 ignoreResourceNotFound=true 容忍缺失；把 @PropertySource 写在没被扫描到的类上，配置"神秘失踪"；以为它能加载 yml——不能，格式会解析错误。', '@Configuration
@PropertySource(value = "classpath:pay.properties", encoding = "UTF-8")
@PropertySource(value = "file:./config/extra.properties", ignoreResourceNotFound = true)
public class PayConfig {

    @Value("${pay.mch-id}")
    private String mchId;

    @Bean
    @ConfigurationProperties(prefix = "pay")   // 更推荐：整组绑定到 POJO
    public PayProperties payProperties() {
        return new PayProperties();
    }
}', 'Spring', '入门', 22 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '加载外部配置文件');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'FactoryBean 接口', '复杂对象的工厂式构造', 'FactoryBean 是 Spring 提供的工厂接口：getObject() 返回真正放进容器的对象，getObjectType() 返回类型，isSingleton() 控制单例。与 @Bean 的区别：@Bean 适合简单构造，FactoryBean 适合构造逻辑复杂、需参数化定制的对象——MyBatis 的 SqlSessionFactoryBean、Feign 的客户端代理都是它。要点：getBean("name") 拿到的是 getObject() 的产物，getBean("&name") 拿到的才是 FactoryBean 本身。常见坑：FactoryBean 的产物是懒构造的（首次获取才执行 getObject），启动期检查不出问题；在 getObject 里做耗时操作会拖慢首次调用；把它当普通 Bean 注入时类型对不上导致 NoSuchBeanDefinitionException。', '@Component
public class SqlSessionFactoryBean implements FactoryBean<SqlSession> {

    @Override
    public SqlSession getObject() throws Exception {
        // 复杂构造逻辑：读配置、建连接池、组装代理……
        return new SqlSessionImpl(loadConfig());
    }

    @Override
    public Class<?> getObjectType() {
        return SqlSession.class;
    }

    @Override
    public boolean isSingleton() {
        return false;   // 每次 getObject 返回新实例
    }
}

// 容器中：getBean("sqlSessionFactoryBean")  → getObject() 产物
//         getBean("&sqlSessionFactoryBean") → FactoryBean 本身', 'Spring', '高级', 23 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'FactoryBean 接口');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Bean 后处理器', 'BeanPostProcessor 扩展点原理', 'BeanPostProcessor 是容器暴露的扩展点，在 Bean 初始化前后各回调一次：postProcessBeforeInitialization 在 @PostConstruct 之前，postProcessAfterInitialization 在其后——Spring AOP 生成代理对象就发生在后置处理。要点：实现该接口可统一修改 Bean（替换字段值、包装代理、收集所有 Bean 名做注册表）；处理器本身要尽早注册，推荐用 static @Bean 方法定义，避免配置类被提前实例化。常见坑：在后处理器里对 Bean 做强类型转换，某些特殊 Bean 被跳过；多个后处理器用 @Order 控制顺序；后处理器依赖的其他 Bean 会被提前初始化，可能破坏懒加载设计与条件装配。', '@Component
@Order(1)   // 多个后处理器时控制顺序
public class TimingBeanPostProcessor implements BeanPostProcessor {

    @Override
    public Object postProcessBeforeInitialization(Object bean, String beanName) {
        return bean;   // 原样返回
    }

    @Override
    public Object postProcessAfterInitialization(Object bean, String beanName) {
        // Spring AOP 就是在这一步把目标对象替换为代理
        if (bean instanceof PerformanceMonitored) {
            return wrapWithTimingProxy(bean);   // 示意：包装成代理对象
        }
        return bean;
    }
}

// 静态 @Bean 注册更稳妥：避免配置类被提前实例化
@Configuration
public class BppConfig {
    @Bean
    public static BeanPostProcessor loggingBpp() {
        return new LoggingBeanPostProcessor();
    }
}', 'Spring', '高级', 24 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Bean 后处理器');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Aware 感知接口', '让 Bean 感知容器基础设施', 'Aware 接口族让 Bean 感知容器基础设施：BeanNameAware 拿到自己的 Bean 名，BeanFactoryAware / ApplicationContextAware 拿到容器引用，ApplicationEventPublisherAware 拿到事件发布器，EnvironmentAware 拿到环境，ResourceLoaderAware 拿到资源加载器。回调发生在属性填充之后、@PostConstruct 之前。要点：拿到 ApplicationContext 后可编程式 getBean，实现"按名字动态取 Bean"的策略路由；但滥用 Aware 会让代码与容器强耦合——能构造器注入就别用 Aware。常见坑：在 Aware 回调里依赖其他业务 Bean（此刻它们未必就绪）；把 ApplicationContext 存成 static 全局变量是典型的反模式，测试和多上下文场景都会踩坑。', '', 'Spring', '进阶', 25 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Aware 感知接口');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '@Lazy 延迟加载', '推迟 Bean 创建时机', '@Lazy 让 Bean 推迟到第一次被使用时才创建，而非容器启动时。两个用法：标在 @Component/@Bean 上，该 Bean 本身懒加载；标在注入点上，注入的是延迟代理，调用方法时才真正 getBean。典型场景：启动慢的 Bean（加载大模型、建立昂贵连接）、打破非必要的启动期循环依赖。要点：@Lazy 注入点要求类型可代理（有接口或 CGLIB）；全局懒加载配置下可用 @Lazy(false) 单独排除关键 Bean。常见坑：懒加载把启动错误推迟到运行时，健康检查可能发现不了；@Lazy 注入的代理在序列化、equals、getClass 判断上与原生对象行为不同，调试时容易困惑。', '', 'Spring', '进阶', 26 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '@Lazy 延迟加载');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '集合注入所有实现类', 'List 与 Map 注入实现策略路由', 'Spring 支持把同类型的所有 Bean 注入为集合：List<Handler> 拿到全部实现（按 @Order 排序），Map<String, Handler> 的 key 是 Bean 名、value 是实例。这是实现策略模式的利器：新增策略只需加一个 @Component，调用方自动感知，彻底告别 switch-case 和 if-else 链。要点：想按优先级遍历就配合 @Order；按名称路由用 Map 注入最方便；没有实现时注入空集合而非 null。常见坑：构造器注入集合时，集合内某 Bean 若反过来依赖当前 Bean 会构成循环依赖；Set 注入会去重且顺序不保证（除非元素实现 Comparable 或标 @Order）。', '', 'Spring', '进阶', 27 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '集合注入所有实现类');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '构造器注入最佳实践', '官方推荐的注入方式与理由', '构造器注入是官方推荐方式。优势：依赖在构造时即确定，可用 final 保证不可变；必填依赖缺失直接启动失败，问题前置；单元测试时 new 对象传 mock 即可，不依赖容器；能暴露"依赖过多"的设计坏味道——构造参数超过 5 个说明类职责太重，该拆了。要点：只有一个构造器时 @Autowired 可省略；多构造器需指定一个加 @Autowired；配合 Lombok 的 @RequiredArgsConstructor 最简洁。常见坑：为省代码改用字段注入，结果隐藏循环依赖、无法 final、测试困难；在构造器里调用被注入对象的远程方法，注意对方可能也是半初始化状态。', '// Lombok 版：@RequiredArgsConstructor 自动生成构造器
@Service
@RequiredArgsConstructor
public class OrderService {
    private final OrderRepository orderRepository;   // final + 构造器 = 可靠
    private final PayClient payClient;
    private final InventoryClient inventoryClient;
}

// 手写版：单构造器可省略 @Autowired（Spring 4.3+）
@Service
public class UserService {
    private final UserRepository userRepository;

    public UserService(UserRepository userRepository) {
        this.userRepository = userRepository;
    }
}

// 单元测试不依赖容器：
// UserService service = new UserService(mock(UserRepository.class));', 'Spring', '入门', 28 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '构造器注入最佳实践');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '@Value 注入配置', '占位符与 SpEL 双模式注入', '@Value 把配置值注入字段或方法参数：@Value("${app.name}") 读配置项，支持默认值 ${key:default}，支持 SpEL（#{...}）做计算，还能注入系统属性与环境变量。可注入类型：String、int、boolean 等基本类型，List/数组（逗号分隔自动拆分）。要点：注入到 static 字段不生效（注入发生在实例上），需要 setter 桥接等变通；复杂结构化配置别堆 @Value，改用 @ConfigurationProperties 类型安全绑定。常见坑：key 不存在且没默认值时启动报 IllegalArgumentException；注入 int 但配置写成 "10s" 带单位的值会转换失败；@Value 不支持 relaxed binding，key 必须精确匹配。', '@Component
public class AppInfo {

    @Value("${app.name:默认应用}")            // 带默认值
    private String appName;

    @Value("${app.admins}")                   // 逗号分隔自动转集合
    private List<String> admins;

    @Value("#{systemEnvironment[''HOME'']}")    // SpEL 读环境变量
    private String home;

    // 复杂配置别堆 @Value，改用类型安全绑定：
    // @ConfigurationProperties(prefix = "app")
}', 'Spring', '入门', 29 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '@Value 注入配置');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Bean 定义注册机制', 'BeanDefinition 编程式注册', 'BeanDefinition 是 Bean 的"图纸"：记录类名、作用域、懒加载、构造参数等元数据，容器按图纸实例化 Bean。常规注册靠扫描和 @Bean，编程式注册通过 BeanDefinitionRegistryPostProcessor（在普通 Bean 实例化前回调，可 registerBeanDefinition），或实现 ImportBeanDefinitionRegistrar 配合 @Import——MyBatis 的 @MapperScan 正是这个思路。要点：该扩展点发生在容器启动早期，适合框架级动态注册；注册时机影响条件装配的判断结果。常见坑：在 BeanDefinitionRegistryPostProcessor 里注入其他 Bean 会导致其提前初始化；直接操作 DefaultListableBeanFactory 属于内部 API，版本升级易碎。', '// 编程式注册 BeanDefinition：@MapperScan 的底层思路
@Component
public class MapperRegistrar implements BeanDefinitionRegistryPostProcessor {

    @Override
    public void postProcessBeanDefinitionRegistry(BeanDefinitionRegistry registry) {
        for (String className : scanMapperInterfaces("com.example.mapper")) {
            BeanDefinitionBuilder builder = BeanDefinitionBuilder
                    .genericBeanDefinition(MapperFactoryBean.class)
                    .addConstructorArgValue(className);
            String beanName = className.substring(className.lastIndexOf(''.'') + 1);
            registry.registerBeanDefinition(beanName, builder.getBeanDefinition());
        }
    }

    @Override
    public void postProcessBeanFactory(ConfigurableListableBeanFactory beanFactory) { }
}', 'Spring', '高级', 30 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Bean 定义注册机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '循环依赖与三级缓存', '单例循环依赖的解决与局限', '循环依赖指 A 依赖 B、B 又依赖 A。Spring 对单例的 setter/字段注入循环依赖通过三级缓存解决：一级 singletonObjects 存成品，二级 earlySingletonObjects 存提前暴露的半成品，三级 singletonFactories 存 ObjectFactory。流程：A 实例化后先把 ObjectFactory 放入三级缓存 → 填充属性发现需要 B → 创建 B → B 填充时发现需要 A → 从三级缓存拿到 A 的提前引用（若 A 需要代理则在此刻生成代理）→ B 完成 → A 完成。要点：构造器注入的循环依赖无解（实例还没造出来），启动直接报 BeanCurrentlyInCreationException；prototype 作用域也不支持。最佳做法是重构消除循环（拆分职责或引入协调者），@Lazy 可作应急手段。', '// 演示：通过 setter 打破构造器循环依赖
// （Spring 三级缓存解决的正是这个"先有鸡先有蛋"问题）
class A {
    private B b;
    void setB(B b) { this.b = b; }
    String hello() { return "A 依赖 " + (b == null ? "null" : "B"); }
}

class B {
    private A a;
    void setA(A a) { this.a = a; }
    String hello() { return "B 依赖 " + (a == null ? "null" : "A"); }
}

class Main {
    static void main(String[] args) {
        // 构造器注入会死锁：new A(new B(new A(...))) 永远无法完成
        // 改为先创建"半成品"，再回填依赖——这正是 Spring 提前暴露引用的思路
        A a = new A();
        B b = new B();
        a.setB(b);
        b.setA(a);
        System.out.println(a.hello());
        System.out.println(b.hello());
    }
}', 'Spring', '高级', 31 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '循环依赖与三级缓存');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'MVC 请求分发流程', 'DispatcherServlet 的调度全链路', 'DispatcherServlet 是 Spring MVC 的前端控制器，所有请求先经它再分发。流程：1) 按 HandlerMapping 找到处理器（@RequestMapping 方法）；2) 经 HandlerInterceptor 前置处理；3) 由 HandlerAdapter 反射调用 Controller 方法，期间完成参数解析与绑定；4) 处理返回值——@ResponseBody 由 HttpMessageConverter 序列化为 JSON，否则交给视图解析器渲染；5) 异常交给 HandlerExceptionResolver（@ControllerAdvice）；6) 拦截器后置处理。要点：DispatcherServlet 本质是 Servlet；Controller 默认单例，别在字段里存请求态数据。常见坑：静态资源 404 是没配资源映射；返回 String 被当视图名解析而非响应体。', '', 'Spring MVC', '进阶', 32 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'MVC 请求分发流程');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '控制器两大注解', '@Controller 与 @RestController', '@Controller 是 MVC 控制器注解，方法默认返回视图名，需要 @ResponseBody 才写响应体。@RestController = @Controller + @ResponseBody 的组合，每个方法默认把返回值序列化为 JSON/XML 直接写回，是 REST 接口的标准选择。要点：类上通常配 @RequestMapping("/api/xx") 定基础路径；方法上按需选 @GetMapping、@PostMapping 等。常见坑：@Controller 方法返回 String 但没加 @ResponseBody，框架会去找名为该字符串的视图，导致 404 或模板错误；@RestController 返回 null 时响应体为空但状态 200，需要精确控制时改用 ResponseEntity 指定状态码与响应头。', '// 前后端分离：一律用 @RestController
@RestController
@RequestMapping("/api/users")
public class UserController {

    @GetMapping("/{id}")
    public User get(@PathVariable Long id) {
        return userService.getById(id);   // 自动序列化为 JSON
    }

    // 需要控制状态码/响应头时用 ResponseEntity
    @PostMapping
    public ResponseEntity<User> create(@RequestBody @Valid UserForm form) {
        User saved = userService.create(form);
        return ResponseEntity.status(HttpStatus.CREATED).body(saved);
    }
}

// 传统视图场景才用 @Controller 返回视图名
@Controller
class PageController {
    @GetMapping("/admin")
    public String admin() { return "admin/index"; }   // 解析为模板页面
}', 'Spring MVC', '入门', 33 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '控制器两大注解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '请求映射注解详解', '@RequestMapping 家族与限定条件', '@RequestMapping 把 URL 映射到控制器方法：value 定路径，method 定 HTTP 方法，params 限定必须携带的参数，headers 限定请求头，consumes/produces 限定 Content-Type 与 Accept。派生注解 @GetMapping/@PostMapping/@PutMapping/@DeleteMapping/@PatchMapping 是其快捷方式，语义更清晰，推荐优先使用。路径支持通配（/user/*、/files/**）和 URI 模板变量（/user/{id}）。要点：类级与方法级路径会拼接；同一路径不同 HTTP 方法可映射不同方法。常见坑：两个方法映射重叠启动报 Ambiguous mapping；路径末尾斜杠在 Spring Boot 3 起默认严格区分，老系统迁移时注意前端调用习惯。', '@RestController
@RequestMapping("/api/orders")          // 类级基础路径
public class OrderController {

    @GetMapping                                   // GET /api/orders
    public List<Order> list() { return null; }

    @GetMapping("/{id}")                          // GET /api/orders/1001
    public Order detail(@PathVariable Long id) { return null; }

    @PostMapping(consumes = "application/json")   // 限定请求体类型
    public Order create(@RequestBody OrderForm form) { return null; }

    @GetMapping(value = "/export", params = "type=csv")  // 限定必带参数
    public void exportCsv() { }

    @DeleteMapping("/{id}")
    public void delete(@PathVariable Long id) { }
}', 'Spring MVC', '入门', 34 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '请求映射注解详解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '查询参数绑定', '@RequestParam 的绑定规则', '@RequestParam 绑定查询字符串或表单参数：@RequestParam("name") String name；required=false 允许缺省，defaultValue 提供默认值。不写注解时简单类型参数默认也按请求参数绑定，但建议显式标注提升可读性。还支持绑定 Map（接收全部参数）、绑定集合（?tag=a&tag=b）。要点：参数名与请求参数一致时可省略 value（依赖 -parameters 编译参数保留形参名）；日期参数配合 @DateTimeFormat 自动转换。常见坑：required=true（默认）缺参时抛 MissingServletRequestParameterException 返回 400，前端要做好提示；数组接收逗号分隔与重复 key 两种风格行为不同，联调时对齐。', '@GetMapping("/search")
public Result<?> search(
        @RequestParam String keyword,                       // 必填
        @RequestParam(required = false) Integer status,     // 可选
        @RequestParam(defaultValue = "1") int page,         // 默认值
        @RequestParam(defaultValue = "10") int size) {
    return Result.ok(orderService.search(keyword, status, page, size));
}

// 日期参数自动转换
@GetMapping("/range")
public List<Order> range(
        @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate from,
        @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate to) {
    return orderService.between(from, to);
}

// 接收全部参数 / 多值参数
@GetMapping("/query")
public void query(@RequestParam Map<String, String> all,
                  @RequestParam List<String> tags) { }   // ?tags=a&tags=b', 'Spring MVC', '入门', 35 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '查询参数绑定');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '路径变量绑定', '@PathVariable 绑定 URI 模板', '@PathVariable 把 URI 模板中的变量绑定到方法参数：@GetMapping("/user/{id}") 配 @PathVariable Long id，是 RESTful 资源定位的标准做法（/orders/1001）。支持一个方法多个变量、正则约束（/{id:\\d+} 只匹配数字）。要点：参数名与变量名一致时可省略注解的 value；类型不匹配（如传 abc 给 Long）抛 MethodArgumentTypeMismatchException 返回 400。常见坑：路径变量与 @RequestParam 混用时前端放错位置导致 400；正则变量注意双反斜杠转义；路径变量值未校验直接拼文件路径或 SQL 是安全隐患，必须先验证格式。', '', 'Spring MVC', '入门', 36 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '路径变量绑定');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '请求体与响应体注解', '@RequestBody 与 @ResponseBody', '@RequestBody 把请求体（通常是 JSON）经 HttpMessageConverter 反序列化为对象，是整体绑定而非逐字段；@ResponseBody 把返回值序列化写回响应体。GET 请求一般没有 body，@RequestBody 用在 POST/PUT/PATCH 上。要点：一个方法只能有一个 @RequestBody；校验配合 @Valid/@Validated；JSON 字段缺失时基本类型得 0/false 而非报错，需要校验注解兜底。常见坑：Content-Type 不是 application/json 抛 HttpMediaTypeNotSupportedException（415）；JSON 多余字段默认静默忽略（可开 FAIL_ON_UNKNOWN_PROPERTIES 收紧）；日期格式不一致导致反序列化失败，全局配置 spring.jackson.date-format 统一。', '@RestController
@RequestMapping("/api/users")
public class UserController {

    // 请求体 JSON → 对象；@Valid 触发字段校验
    @PostMapping
    public User create(@RequestBody @Valid UserForm form) {
        return userService.create(form);
    }

    // 局部更新可用 Map 或专用 DTO
    @PatchMapping("/{id}")
    public User patch(@PathVariable Long id, @RequestBody Map<String, Object> patch) {
        return userService.patch(id, patch);
    }
}

// 全局 Jackson 配置（application.yml）：
// spring:
//   jackson:
//     date-format: yyyy-MM-dd HH:mm:ss
//     time-zone: Asia/Shanghai
//     default-property-inclusion: non_null', 'Spring MVC', '入门', 37 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '请求体与响应体注解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '全局异常处理', '@ControllerAdvice 统一异常出口', '@ControllerAdvice + @ExceptionHandler 构成全局异常处理中心：不用在每个 Controller 写 try-catch，异常统一在此转换为友好响应。@ExceptionHandler(XxxException.class) 按异常类型匹配，多个 Advice 用 @Order 定优先级。@RestControllerAdvice 是其 JSON 版（= @ControllerAdvice + @ResponseBody）。要点：匹配走继承体系——先找最具体的处理器，没有则找父类的；配合统一返回包装把 code/message 标准化；在此统一记录日志与监控埋点。常见坑：Advice 只处理进入 MVC 流程的异常，Filter 层异常、404（无 Handler）默认不走它；异常处理器自身再抛异常会造成二次错误；务必给未知 Exception 一个兜底 handler，避免堆栈直接外泄给前端。', '@RestControllerAdvice
public class GlobalExceptionHandler {

    private static final Logger log = LoggerFactory.getLogger(GlobalExceptionHandler.class);

    @ExceptionHandler(BizException.class)
    public Result<Void> handleBiz(BizException e) {
        return Result.fail(e.getCode(), e.getMessage());
    }

    @ExceptionHandler(MethodArgumentNotValidException.class)
    public Result<Void> handleValid(MethodArgumentNotValidException e) {
        String msg = e.getBindingResult().getFieldErrors().stream()
                .map(f -> f.getField() + ": " + f.getDefaultMessage())
                .collect(Collectors.joining("; "));
        return Result.fail(400, msg);
    }

    // 兜底：未知异常不外泄堆栈
    @ExceptionHandler(Exception.class)
    public Result<Void> handleUnknown(Exception e) {
        log.error("系统异常", e);
        return Result.fail(500, "系统繁忙，请稍后再试");
    }
}', 'Spring MVC', '进阶', 38 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '全局异常处理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '拦截器执行机制', 'HandlerInterceptor 三阶段回调', 'HandlerInterceptor 是 MVC 层的横切机制：preHandle（控制器前，返回 false 中断）、postHandle（控制器后、视图渲染前）、afterCompletion（渲染后，必执行，适合清理 ThreadLocal）。注册方式：实现 WebMvcConfigurer.addInterceptors，用 addPathPatterns/excludePathPatterns 精确控制范围，多个拦截器按注册顺序执行（afterCompletion 逆序）。典型用途：登录校验、权限检查、日志追踪、性能统计。要点：preHandle 返回 false 时要自己写响应，否则前端收到空白 200。常见坑：拦截器抛异常会走 @ControllerAdvice，但 preHandle 返回 false 不走；与 Filter 的区别——Filter 是 Servlet 规范、在 DispatcherServlet 之前执行，拦截器能看到 Handler 方法信息。', '@Component
public class AuthInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest req, HttpServletResponse res, Object handler) {
        String token = req.getHeader("Authorization");
        if (token == null || !TokenUtil.verify(token)) {
            res.setStatus(401);
            return false;          // 中断：控制器不再执行
        }
        UserContext.set(TokenUtil.parse(token));   // 存入 ThreadLocal
        return true;
    }

    @Override
    public void afterCompletion(HttpServletRequest req, HttpServletResponse res,
                                Object handler, Exception ex) {
        UserContext.clear();       // 必执行，清理 ThreadLocal 防泄漏
    }
}

// 注册
@Configuration
public class WebConfig implements WebMvcConfigurer {
    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        registry.addInterceptor(new AuthInterceptor())
                .addPathPatterns("/api/**")
                .excludePathPatterns("/api/login", "/api/public/**");
    }
}', 'Spring MVC', '进阶', 39 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '拦截器执行机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'CORS 跨域配置', '三种跨域放行方式与凭证细节', '跨域是浏览器同源策略的限制，服务端通过 CORS 响应头放行。Spring 三种配法：方法/类上 @CrossOrigin(origins="...")；全局实现 WebMvcConfigurer.addCorsMappings；最灵活的是注册 CorsFilter（优先级高，连 Filter 层错误响应都带 CORS 头）。关键响应头：Access-Control-Allow-Origin（允许的源）、Allow-Methods、Allow-Headers、Allow-Credentials（允许携带 Cookie，为 true 时 Origin 不能是 *，必须精确匹配）。要点：预检请求（OPTIONS）由框架自动处理，别在拦截器里拦掉它。常见坑：只放行 GET 却发 PUT 被拦；自定义请求头（如 Authorization）没加进 allowedHeaders 导致预检失败；allowedOrigins("*") 与 allowCredentials(true) 同用直接被拒绝。', '// 方式一：全局配置（最常用）
@Configuration
public class CorsConfig implements WebMvcConfigurer {
    @Override
    public void addCorsMappings(CorsRegistry registry) {
        registry.addMapping("/api/**")
                .allowedOrigins("https://admin.example.com")   // 精确域名
                .allowedMethods("GET", "POST", "PUT", "DELETE", "OPTIONS")
                .allowedHeaders("*")
                .allowCredentials(true)          // 允许携带 Cookie
                .maxAge(3600);                   // 预检结果缓存 1 小时
    }
}

// 方式二：单个控制器/方法
@CrossOrigin(origins = "https://m.example.com")
@RestController
public class MobileController { }', 'Spring MVC', '进阶', 40 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'CORS 跨域配置');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '文件上传处理', 'MultipartFile 接收与安全要点', 'Spring 用 MultipartFile 接收上传：方法参数写 @RequestParam("file") MultipartFile file，前端 form 的 enctype 必须是 multipart/form-data。常用方法：getOriginalFilename、getSize、isEmpty、transferTo(dest) 保存。大小限制在配置里：spring.servlet.multipart.max-file-size（单文件）与 max-request-size（整请求）。要点：批量上传用 MultipartFile[]；保存时务必重命名（UUID）防覆盖与路径穿越攻击；getOriginalFilename 可能含路径或乱码，要清洗。常见坑：超限抛 MaxUploadSizeExceededException，用 @ControllerAdvice 转友好提示；transferTo 传相对路径会落到容器临时目录，建议绝对路径；大文件考虑流式写入与断点续传方案。', '@RestController
@RequestMapping("/api/files")
public class FileController {

    @PostMapping("/upload")
    public Result<String> upload(@RequestParam("file") MultipartFile file) throws IOException {
        if (file.isEmpty()) return Result.fail(400, "文件为空");

        // 安全要点：重命名，防止覆盖与路径穿越
        String ext = StringUtils.getFilenameExtension(file.getOriginalFilename());
        String filename = UUID.randomUUID() + "." + ext;
        Path dest = Paths.get("/data/upload", filename);
        file.transferTo(dest.toFile());
        return Result.ok("/files/" + filename);
    }

    @PostMapping("/batch")
    public Result<?> batch(@RequestParam("files") MultipartFile[] files) {
        return Result.ok(Arrays.stream(files).map(MultipartFile::getSize).toList());
    }
}

// application.yml 限制大小：
// spring.servlet.multipart.max-file-size: 10MB
// spring.servlet.multipart.max-request-size: 50MB', 'Spring MVC', '入门', 41 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '文件上传处理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '内容协商机制', '同一 URL 返回 JSON 还是 XML', '内容协商决定"同一个 URL 返回什么格式"：框架根据请求的 Accept 头、@RequestMapping 的 produces 声明、消息转换器支持的媒体类型三者匹配，选出最佳 HttpMessageConverter。流程：客户端发 Accept: application/json → 框架遍历转换器（Jackson 处理 JSON、Jaxb 处理 XML）→ 选中能写该类型且匹配 Accept 的转换器序列化。要点：@GetMapping(produces = "application/json") 可显式限定；ContentNegotiationManager 可配置默认策略。常见坑：返回 406 Not Acceptable 多半是 Accept 与 produces 无交集；浏览器直接访问时 Accept 是 text/html，XML 转换器可能被优先选中，输出格式"诡异"；测试接口时用 curl 显式指定 Accept 头排查。', '', 'Spring MVC', '进阶', 42 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '内容协商机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '统一返回结果包装', 'ResponseBodyAdvice 自动包装', '统一返回格式 {code, msg, data} 是前后端协作的基本约定。做法一：每个方法手动包 Result.ok(data)，简单但有遗漏风险。做法二：实现 ResponseBodyAdvice，在 beforeBodyWrite 里自动把返回值包进 Result——注意对 String 返回类型要特殊处理（转换器已选定为 StringHttpMessageConverter，直接包装会报 ClassCastException，通常判型后手动序列化为 JSON）。要点：配合 @RestControllerAdvice 并用 basePackages 限定只作用于自家 Controller；排除 Actuator、Swagger、文件下载端点；统一异常处理也返回同样结构，前端才只需一套解析逻辑。常见坑：SSE 流式接口、二进制下载被误包装，要按路径或返回类型跳过。', '// 统一响应体
public record Result<T>(int code, String msg, T data) {
    static <T> Result<T> ok(T data) { return new Result<>(0, "ok", data); }
}

// 自动包装：Controller 直接返回业务对象
@RestControllerAdvice(basePackages = "com.example.controller")
public class ResultWrapper implements ResponseBodyAdvice<Object> {

    @Override
    public boolean supports(MethodParameter returnType, Class converterType) {
        // 已是 Result 的不再包装
        return !Result.class.isAssignableFrom(returnType.getParameterType());
    }

    @Override
    public Object beforeBodyWrite(Object body, MethodParameter returnType,
            MediaType contentType, Class converterType,
            ServerHttpRequest request, ServerHttpResponse response) {
        // 注意：String 返回走 StringHttpMessageConverter，需特殊处理
        if (body instanceof String) {
            return JSON.toJSONString(Result.ok(body));
        }
        return Result.ok(body);
    }
}', 'Spring MVC', '进阶', 43 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '统一返回结果包装');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '消息转换器原理', 'HttpMessageConverter 读写机制', 'HttpMessageConverter 负责 HTTP 报文与 Java 对象的互转：读方向（@RequestBody）由 read 完成，写方向（@ResponseBody）由 write 完成。框架自带 StringHttpMessageConverter、MappingJackson2HttpMessageConverter（JSON）、ByteArrayHttpMessageConverter 等，按注册顺序匹配第一个"既能读又能写"的转换器。要点：自定义转换器（如 Protobuf、加密传输）实现该接口后经 WebMvcConfigurer.extendMessageConverters 注册；canRead/canWrite 的媒体类型判断决定协商成败。常见坑：String 返回走 StringHttpMessageConverter 而非 JSON 转换器，Content-Type 变成 text/plain；自定义转换器顺序放错导致 JSON 被截胡；Long 型 ID 传给前端 JS 精度丢失——用 Jackson 把 Long 全局序列化为 String。', '', 'Spring MVC', '高级', 44 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '消息转换器原理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '参数校验注解', 'Bean Validation 声明式校验', 'Bean Validation（Hibernate Validator 实现）用注解声明约束：@NotNull、@NotBlank（字符非空白）、@Size、@Min/@Max、@Email、@Pattern。Controller 参数上加 @Validated（或 @Valid）触发校验，失败抛 MethodArgumentNotValidException，由 @ControllerAdvice 统一转成字段级错误提示。要点：嵌套对象在字段上加 @Valid 级联校验；分组校验（groups）区分新增/更新场景；Service 层校验用 @Validated 标注类 + 方法参数约束（走 AOP）。常见坑：@NotNull 对空字符串无效（用 @NotBlank）；基本类型 int 不可能为 null，必填校验失效——用包装类；校验提示信息想国际化放 messages.properties。', 'public class UserForm {

    @NotBlank(message = "用户名不能为空")
    @Size(max = 20, message = "用户名最长 20 字")
    private String username;

    @Email(message = "邮箱格式不正确")
    private String email;

    @Min(value = 1, message = "年龄必须大于 0")
    private Integer age;

    @Pattern(regexp = "^1[3-9]\\d{9}$", message = "手机号格式不正确")
    private String phone;

    @Valid   // 级联校验嵌套对象
    private AddressForm address;
}

@RestController
public class UserController {

    @PostMapping("/users")
    public Result<?> create(@RequestBody @Validated UserForm form) {
        return Result.ok(userService.create(form));
    }
}', 'Spring MVC', '进阶', 45 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '参数校验注解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '视图解析机制', 'ViewResolver 与 ModelAndView', '传统 MVC 中 Controller 返回视图名，ViewResolver 把逻辑名解析成真正的视图并渲染：InternalResourceViewResolver 解析 JSP（前缀 /WEB-INF/views/ + 后缀 .jsp），ThymeleafViewResolver 解析模板引擎，RedirectView 处理重定向。链式多个 ViewResolver 按 order 依次尝试。要点：@ResponseBody 会跳过视图解析直接写响应；redirect:/xxx 前缀强制重定向，forward: 前缀服务器内转发；前后端分离时代视图解析主要用于后台管理页或老系统维护。常见坑：视图名与静态资源路径冲突导致循环解析；ModelAndView、Model、Map 三种传参方式混用，模型属性名对不上，页面取不到值。', '', 'Spring MVC', '入门', 46 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '视图解析机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '自动装配原理详解', '条件化自动配置的运转链条', '自动装配是 Spring Boot"约定大于配置"的核心：启动时根据类路径、配置项等条件自动注册需要的 Bean。运转链条：@SpringBootApplication 内含 @EnableAutoConfiguration → 触发 AutoConfigurationImportSelector → 读取所有自动配置类清单（META-INF/spring/.../AutoConfiguration.imports）→ 每个配置类上的 @ConditionalOnXxx 逐一评估，满足才生效 → 注册 Bean。例：类路径有 spring-webmvc 且用户没自定义 DispatcherServlet，就自动配好整套 MVC。要点：用户自定义的同类型 Bean 优先（@ConditionalOnMissingBean 兜底），这就是"覆盖默认"的原理。常见坑：排查"Bean 为何没装配"用 --debug 启动看 ConditionEvaluationReport；排除自动配置用 @SpringBootApplication(exclude = ...) 属性。', '', 'Spring Boot', '高级', 47 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '自动装配原理详解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '自动配置注册机制', 'AutoConfiguration.imports 登记方式', 'Boot 2.7 之前，自动配置类登记在 META-INF/spring.factories 的 EnableAutoConfiguration key 下；Boot 3 改为 META-INF/spring/org.springframework.boot.autoconfigure.AutoConfiguration.imports 文件，一行一个全限定类名，加载更快且支持 AOT 索引。自定义自动配置类用 @AutoConfiguration 标注（等价 @Configuration + 排序语义），配合 @ConditionalOnXxx 控制生效条件。要点：自动配置类不应被组件扫描扫到（放独立包隔离），否则条件注解失效；顺序用 @AutoConfiguration(after/before = ...) 控制。常见坑：imports 文件路径拼错导致配置静默不生效——启动后拿 Bean 才发现 null；自动配置里写死 Bean 不加 @ConditionalOnMissingBean，用户无法覆盖。', '// 文件：META-INF/spring/org.springframework.boot.autoconfigure.AutoConfiguration.imports
// com.example.pay.PayAutoConfiguration

// Boot 2.7 及之前：META-INF/spring.factories
// org.springframework.boot.autoconfigure.EnableAutoConfiguration=\
//   com.example.pay.PayAutoConfiguration

@AutoConfiguration
@ConditionalOnClass(PayClient.class)              // 类路径有才生效
@ConditionalOnProperty(prefix = "pay", name = "enabled", havingValue = "true")
@EnableConfigurationProperties(PayProperties.class)
public class PayAutoConfiguration {

    @Bean
    @ConditionalOnMissingBean                      // 用户自定义了就退让
    public PayClient payClient(PayProperties props) {
        return new PayClient(props.getAppId(), props.getSecret());
    }
}', 'Spring Boot', '高级', 48 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '自动配置注册机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'starter 机制与命名', '依赖描述符的设计约定', 'starter 是"依赖描述符"：一个几乎空壳的 jar，pom 里只声明一组相关依赖，引入它就引入某技术栈的全部所需——spring-boot-starter-web 内含 MVC、内嵌 Tomcat、Jackson。官方命名 spring-boot-starter-xxx，第三方约定 xxx-spring-boot-starter。完整 starter 通常搭配 autoconfigure 模块：starter 管依赖聚合，autoconfigure 模块含 AutoConfiguration.imports 与配置类管装配。要点：版本由 spring-boot-dependencies BOM 统一仲裁，引入 starter 不必写版本号；starter 里不要传递不需要的依赖，避免污染使用方。常见坑：重复引入多个 starter 导致传递依赖版本冲突，用 mvn dependency:tree 排查；自定义 starter 忘了把 autoconfigure 模块加进依赖，自动配置类根本没进 jar。', '', 'Spring Boot', '进阶', 49 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'starter 机制与命名');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '启动类注解拆解', '@SpringBootApplication 三合一', '@SpringBootApplication 是三个注解的组合：@SpringBootConfiguration（即 @Configuration，标记主配置类）、@EnableAutoConfiguration（开启自动装配）、@ComponentScan（扫描启动类所在包及子包）。这解释了为什么启动类必须放在根包——扫描范围由它的包位置决定。属性：scanBasePackages 自定义扫描范围，exclude/excludeName 排除特定自动配置类。要点：main 方法里 SpringApplication.run 创建容器、启动内嵌 Web 服务器、执行初始化回调；启动类本身也是配置类，可以直接写 @Bean。常见坑：把启动类挪到子包导致其他包组件扫描不到，接口 404；手动加 @ComponentScan 后忘了包含原包，已有 Bean 神秘丢失。', '', 'Spring Boot', '入门', 50 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '启动类注解拆解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'YAML 配置语法', 'application.yml 的层级与类型', 'application.yml 是 Boot 默认配置文件，层级缩进（两个空格）表达属性树，等价于 application.properties 的扁平 key。支持列表（- 项或 [a,b]）、Map、多文档（--- 分隔 + spring.config.activate.on-profile）。要点：key 推荐 kebab-case（max-file-size），与 @ConfigurationProperties 宽松绑定兼容；值含特殊字符（:、#）要加引号；30s、10MB 等会按类型自动转换。常见坑：Tab 缩进直接解析失败；冒号后少空格（key:value）被当成普通字符串；同名属性后者覆盖前者，多文档场景顺序敏感；properties 与 yml 同时存在时 properties 优先，混用要心里有数。', '# application.yml —— 层级缩进（两个空格，禁止 Tab）
server:
  port: 8080
  servlet:
    context-path: /api

app:
  name: demo
  admins:            # 列表两种写法
    - zhangsan
    - lisi
  tags: [a, b]
  timeout: 30s       # 自动转 Duration
  max-size: 10MB     # 自动转 DataSize

spring:
  datasource:
    url: jdbc:mysql://localhost:3306/demo
    username: root
    password: "root#123"   # 含特殊字符要加引号', 'Spring Boot', '入门', 51 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'YAML 配置语法');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '外部化配置优先级', '属性来源的覆盖顺序', 'Boot 允许同一份应用在不同环境用不同配置，属性来源按优先级从高到低（高覆盖低）：命令行参数（--server.port=8081）> SPRING_APPLICATION_JSON > Servlet 参数 > JNDI > Java 系统属性 > OS 环境变量 > jar 外配置文件 > jar 内配置文件 > @PropertySource > 默认值。要点：jar 外 config/ 目录下的配置文件优先于 jar 内同名文件——运维常用来覆盖；环境变量宽松绑定（SERVER_PORT 对应 server.port）。常见坑：本地 yml 改半天不生效，是服务器环境变量或启动脚本 -D 参数覆盖了它；排查用 Actuator 的 /env 端点看每个 key 的实际来源与值，一目了然。', '', 'Spring Boot', '进阶', 52 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '外部化配置优先级');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '类型安全配置绑定', '@ConfigurationProperties 绑定 POJO', '@ConfigurationProperties(prefix="app") 把一组配置绑定到 POJO：支持嵌套对象、List/Map、Duration、DataSize 等类型，比一堆 @Value 更类型安全、可校验（配合 @Validated + JSR-303）、有元数据提示（加 spring-boot-configuration-processor 后 IDE 自动补全）。注册方式：类上 @Component，或配置类上 @EnableConfigurationProperties(XxxProperties.class)，或 @ConfigurationPropertiesScan。要点：宽松绑定——app.maxSize、app.max-size、APP_MAXSIZE 都能绑到 maxSize；Boot 3 推荐 record + 构造器绑定，天然不可变。常见坑：prefix 必须小写且 kebab 风格；绑定失败启动报 BindException，异常信息里有具体字段与原因，仔细看别瞎猜。', '@ConfigurationProperties(prefix = "app")
@Component
public class AppProperties {

    private String name;
    private Duration timeout = Duration.ofSeconds(30);   // 支持默认值
    private List<String> admins = new ArrayList<>();
    private Map<String, String> features = new HashMap<>();

    // getter/setter 必须存在
    // 宽松绑定：app.max-size / app.maxSize / APP_MAXSIZE 都能绑上
}

// 另一种注册方式（不污染 @Component 扫描）：
@Configuration
@EnableConfigurationProperties(AppProperties.class)
public class AppConfig { }

// 使用：构造器注入 AppProperties 即可
// Boot 3 不可变配置：@ConfigurationProperties + record', 'Spring Boot', '进阶', 53 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '类型安全配置绑定');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '多环境 Profile 管理', 'dev/prod 配置的两种组织法', '多环境配置两种组织方式：多文件（application-dev.yml、application-prod.yml，主文件激活谁用谁）或单文件多文档（yml 里 --- 分隔，spring.config.activate.on-profile: dev）。激活方式：--spring.profiles.active=dev（命令行优先级高）、-Dspring.profiles.active、环境变量 SPRING_PROFILES_ACTIVE。要点：激活 profile 的配置文件会覆盖主文件同名属性；可激活多个（逗号分隔，后者优先）；Bean 级差异化用 @Profile。常见坑：在 application.yml 里激活 profile 又指望它覆盖命令行——优先级顺序搞反；打包把 dev 配置带进生产 jar（用 Maven profile 过滤资源目录规避）；profile 名拼错导致配置静默不生效。', '# application.yml —— 单文件多文档
spring:
  application:
    name: demo

---
spring:
  config:
    activate:
      on-profile: dev
server:
  port: 8080
logging:
  level:
    com.example: debug

---
spring:
  config:
    activate:
      on-profile: prod
server:
  port: 80
logging:
  level:
    com.example: warn

# 激活：java -jar app.jar --spring.profiles.active=prod
# 或环境变量 SPRING_PROFILES_ACTIVE=prod', 'Spring Boot', '入门', 54 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '多环境 Profile 管理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Actuator 监控端点', '生产级监控端点开箱即用', 'spring-boot-starter-actuator 提供生产级监控端点：/actuator/health（健康状态，供 K8s 探针）、/info（应用信息）、/metrics（JVM、线程、请求指标）、/env（环境属性及来源）、/beans、/mappings（所有路由）、/loggers（动态改日志级别）、/threaddump、/heapdump。默认只暴露 health 和 info，其余要 management.endpoints.web.exposure.include 显式开启。要点：生产环境务必加 security 保护端点，或改 management.server.port 到内网端口隔离；health 默认聚合 db、redis、diskSpace 等指示器。常见坑：全量暴露端点泄露 env 里的密钥（可配 keys-to-sanitize 脱敏）；health 返回 DOWN 多半是某个依赖连不上，先看 details 再排查。', '# application.yml
management:
  endpoints:
    web:
      exposure:
        include: health,info,metrics   # 生产别用 "*" 全暴露
  endpoint:
    health:
      show-details: when_authorized    # 未授权只看 UP/DOWN
  server:
    port: 9090                         # 监控走独立端口，内网隔离
  metrics:
    tags:
      application: demo                # 所有指标带统一标签', 'Spring Boot', '进阶', 55 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Actuator 监控端点');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '自定义健康检查', 'HealthIndicator 扩展健康项', '实现 HealthIndicator 接口即可给 /actuator/health 增加自定义检查项：health() 方法返回 Health.up() 或 Health.down().withDetail("error", msg)。命名规则：类名去掉 HealthIndicator 后缀作为检查项名（OrderServiceHealthIndicator → orderService）。要点：检查要轻量快速，远程调用设短超时，别把重查询放进健康检查；K8s 场景用 livenessState/readinessState 区分存活与就绪探针。常见坑：健康检查拖慢应用本身；非关键依赖 down 会让整体 health 变 DOWN，K8s 就绪探针失败引发摘流——非关键项记录 detail 但保持 UP，或用 readiness 分组只纳管关键依赖。', '@Component
public class OrderServiceHealthIndicator implements HealthIndicator {

    private final OrderRepository orderRepository;

    public OrderServiceHealthIndicator(OrderRepository orderRepository) {
        this.orderRepository = orderRepository;
    }

    @Override
    public Health health() {
        try {
            long count = orderRepository.count();      // 轻量探测
            return Health.up()
                    .withDetail("orders", count)
                    .build();
        } catch (Exception e) {
            return Health.down()
                    .withDetail("error", e.getMessage())
                    .build();
        }
    }
}
// 访问 /actuator/health 会看到 orderService 检查项', 'Spring Boot', '进阶', 56 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '自定义健康检查');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '可执行 Jar 打包原理', 'fat jar 结构与 JarLauncher', 'spring-boot-maven-plugin 的 repackage 把普通 jar 重打包成可执行 fat jar：结构为 BOOT-INF/classes（业务类）、BOOT-INF/lib（全部依赖 jar）、org/springframework/boot/loader（JarLauncher 等加载器）。运行 java -jar 时由 JarLauncher 用 LaunchedClassLoader 加载嵌套 jar——因为 JVM 原生类加载器不支持 jar 套 jar。要点：MANIFEST.MF 的 Main-Class 指向 JarLauncher，Start-Class 才是你的启动类；分层打包（layers）把依赖层与应用层分开，Docker 镜像构建更省缓存。常见坑：直接 java -cp 运行 fat jar 找不到主类；pom 里 <skip> 了 repackage 导致产物不可执行；打包插件版本与 Boot 版本不一致导致清单属性缺失。', '', 'Spring Boot', '入门', 57 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '可执行 Jar 打包原理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '内嵌容器启动原理', '启动时如何拉起 Tomcat', 'Boot 不再把应用部署到外部 Tomcat，而是启动时自己 new 一个：SpringApplication.run 创建 ApplicationContext，若是 Web 类型，onRefresh 阶段通过 ServletWebServerFactory（默认 TomcatServletWebServerFactory）创建并启动内嵌 Tomcat，再把 DispatcherServlet 等注册进去。端口、线程数等由 ServerProperties 绑定。要点：内嵌 Tomcat 的类来自 spring-boot-starter-tomcat；war 部署外部容器时要把该依赖标记 provided，并继承 SpringBootServletInitializer 重写 configure。常见坑：以为内嵌容器读 server.xml——不读，一切靠代码与配置；war 包部署外部 Tomcat 时忘了 provided，jar 冲突导致类加载异常。', '', 'Spring Boot', '高级', 58 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '内嵌容器启动原理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '内嵌容器定制', 'WebServerFactoryCustomizer 用法', '定制内嵌容器两条路：配置文件（server.port、server.tomcat.threads.max、server.compression 等，覆盖 80% 场景）和代码（注册 WebServerFactoryCustomizer Bean，可设置 connector、上下文路径、错误页、Valve 等）。需要完全掌控可实现 ServletWebServerFactory 自己造。要点：Customizer 可声明多个，按 @Order 执行；Undertow/Jetty 把 starter 一换即可（排除 tomcat、引入对应 starter）。常见坑：盲目调大 max-threads 不看连接数与下游容量，雪崩从线程池开始；改了 context-path 但健康检查路径没同步，K8s 探针 404 反复重启；Customizer 里 new 的对象不受容器管理，别指望依赖注入。', '@Component
public class TomcatCustomizer implements WebServerFactoryCustomizer<TomcatServletWebServerFactory> {

    @Override
    public void customize(TomcatServletWebServerFactory factory) {
        factory.setPort(8080);
        factory.setContextPath("/api");
        factory.setSessionTimeout(Duration.ofMinutes(30));
        // 连接级调优
        factory.addConnectorCustomizers(connector ->
                connector.setMaxPostSize(10 * 1024 * 1024));
    }
}

// 简单场景用配置即可：
// server.port=8080
// server.tomcat.threads.max=200
// server.tomcat.accept-count=100', 'Spring Boot', '进阶', 59 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '内嵌容器定制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '自定义 starter 实战', 'autoconfigure 模块三件套', '打造公司内部 starter 三步：1) 建 autoconfigure 模块，写 XxxProperties（配置项）、XxxAutoConfiguration（@AutoConfiguration + @ConditionalOnProperty 控制开关 + @ConditionalOnMissingBean 允许覆盖）；2) 在 META-INF/spring/.../AutoConfiguration.imports 登记配置类；3) 建 starter 模块，pom 只依赖 autoconfigure 模块与必要第三方库。使用方引入 starter，yml 配 mylib.enabled=true 即用。要点：加 spring-boot-configuration-processor 生成配置元数据，IDE 才有自动补全；版本与 Boot 的兼容矩阵写进文档。常见坑：imports 文件路径或类名写错，静默失效极难排查；自动配置类被使用方组件扫描扫到，条件注解失效——放在独立包避免被扫。', '// autoconfigure 模块
@ConfigurationProperties(prefix = "mylib")
public class MylibProperties {
    private boolean enabled = false;
    private String endpoint;
    // getter/setter...
}

@AutoConfiguration
@ConditionalOnProperty(prefix = "mylib", name = "enabled", havingValue = "true")
@EnableConfigurationProperties(MylibProperties.class)
public class MylibAutoConfiguration {

    @Bean
    @ConditionalOnMissingBean
    public MylibClient mylibClient(MylibProperties props) {
        return new MylibClient(props.getEndpoint());
    }
}

// 文件 META-INF/spring/org.springframework.boot.autoconfigure.AutoConfiguration.imports：
// com.example.mylib.MylibAutoConfiguration

// starter 模块 pom：仅依赖 autoconfigure 模块，使用方引入即得', 'Spring Boot', '高级', 60 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '自定义 starter 实战');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '定制启动 Banner', 'banner.txt 与占位符', '启动时控制台打印的 ASCII 图案来自 classpath 下的 banner.txt（也支持 banner.gif 自动转字符画）。内容支持占位符：${application.version}、${spring-boot.version}、${application.title}、ANSI 颜色 ${AnsiColor.RED}。彻底关闭：spring.main.banner-mode=off，或代码 SpringApplication.setBannerMode(OFF)。要点：banner.txt 放 src/main/resources 根目录；用在线工具把团队名转 ASCII art；统一 banner 并加上版本号与环境标识，排查"发错版本"类事故极快。常见坑：配置项拼错（正确是 spring.main.banner-mode）；多模块项目资源被覆盖导致 banner 丢失；图案太大把真正的报错信息顶出屏幕，启动失败时先看日志末尾。', '  ____  _____ __  __ ___
 |  _ \| ____|  \/  / _ \
 | | | |  _| | |\/| | | | |
 | |_| | |___| |  | | |_| |
 |____/|_____|_|  |_|\___|

 :: ${application.title} ::        (v${application.version})
 Spring Boot: ${spring-boot.version}
 环境: ${spring.profiles.active}', 'Spring Boot', '入门', 61 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '定制启动 Banner');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '条件注解家族概览', '@ConditionalOnXxx 开关全家桶', '@ConditionalOnXxx 是自动装配的"开关家族"：@ConditionalOnClass / @ConditionalOnMissingClass（类路径有无某类）、@ConditionalOnBean / @ConditionalOnMissingBean（容器有无某 Bean，注意评估顺序）、@ConditionalOnProperty（配置项匹配）、@ConditionalOnExpression（SpEL）、@ConditionalOnWebApplication（Web 应用）、@ConditionalOnResource（资源存在）、@ConditionalOnJava（JDK 版本）、@ConditionalOnCloudPlatform（云平台）。要点：写自定义 starter 时，@ConditionalOnMissingBean 是"可覆盖性"的关键——先让用户定义，没有再上默认；Bean 条件按配置类处理顺序评估，顺序用 @AutoConfigureAfter 控制。常见坑：@ConditionalOnBean 引用尚未处理的 Bean 导致条件误判；matchIfMissing 默认值没想清楚——功能默认开还是关要显式决策。', '', 'Spring Boot', '高级', 62 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '条件注解家族概览');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '按配置条件装配', '@ConditionalOnProperty 功能开关', '@ConditionalOnProperty 按配置项决定 Bean 是否注册：@ConditionalOnProperty(prefix="app.pay", name="enabled", havingValue="true") 表示 app.pay.enabled=true 时生效；matchIfMissing=true 让缺省也生效（默认关闭的功能别乱开）。prefix+name 拼出完整 key，多 name 是"与"关系。要点：这是轻量功能开关（Feature Toggle）方案——新功能先配置关闭上线，灰度时打开；与 @ConfigurationProperties 搭配，Properties 类提供默认值，条件注解决定装不装配。常见坑：havingValue 默认是"非 false 即真"，想精确匹配必须显式写出；配置中心动态刷新不会重新评估条件注解——Bean 已定型，运行期开关要配合 @RefreshScope 或重建逻辑。', '@Configuration
public class FeatureConfig {

    // app.features.new-pay=true 时才注册新支付链路
    @Bean
    @ConditionalOnProperty(prefix = "app.features", name = "new-pay", havingValue = "true")
    public NewPayService newPayService() {
        return new NewPayService();
    }

    // 默认开启、可配置关闭：matchIfMissing = true
    @Bean
    @ConditionalOnProperty(prefix = "app.features", name = "audit-log",
            havingValue = "true", matchIfMissing = true)
    public AuditLogService auditLogService() {
        return new AuditLogService();
    }
}', 'Spring Boot', '进阶', 63 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '按配置条件装配');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '启动后执行回调', 'CommandLineRunner 预热时机', '需要在容器就绪后跑一段逻辑（预热缓存、注册任务、打印环境信息），实现 CommandLineRunner 或 ApplicationRunner 接口，run() 会在 SpringApplication.run 返回前被回调；二者区别仅在参数（String[] args vs 解析后的 ApplicationArguments）。多个 Runner 用 @Order 排序。要点：此时容器已完全就绪，可安全使用所有 Bean；抛异常会导致启动失败（可配合 ExitCodeGenerator 返回退出码）；一次性任务推荐 Runner，别塞进 @PostConstruct 做重活拖慢容器就绪。常见坑：Runner 里写死循环导致应用"看似启动"却永远卡住；在 Runner 里启动的线程随主流程结束被误关（Web 应用无此问题）。', '', 'Spring Boot', '入门', 64 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '启动后执行回调');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Boot 启动流程解析', 'SpringApplication.run 主线', 'SpringApplication.run 主线：1) 创建 SpringApplication（推断应用类型、从 spring.factories 加载 ApplicationContextInitializer 与 ApplicationListener）；2) 发布 ApplicationStartingEvent；3) 准备 Environment（绑定 profile、加载 yml）；4) 创建 ApplicationContext；5) 应用所有 Initializer；6) refreshContext——经典 Spring 容器刷新：扫描、自动装配、实例化全部 Bean，Web 应用同时启动内嵌服务器；7) 发布 Started/Ready 事件，回调所有 Runner。要点：spring.factories 是理解 Boot 扩展机制的钥匙（Initializer、Listener、FailureAnalyzer 都登记在此）；掌握流程后排查"启动卡在哪一步"只需对照事件日志。常见坑：在 Environment 准备好之前读配置拿到 null。', '', 'Spring Boot', '高级', 65 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Boot 启动流程解析');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '启动初始化器与监听器', 'spring.factories 两大扩展点', '两个威力巨大的启动扩展点：ApplicationContextInitializer 在容器 refresh 之前回调，可修改 BeanFactory、注册 BeanDefinition、注入 PropertySource——spring-cloud-config 的配置加载就是在此完成；ApplicationListener 监听启动事件流：ApplicationStartingEvent → EnvironmentPrepared → ContextPrepared → Started → Ready（失败时 FailedDataAccessException 事件）。注册方式都是在 META-INF/spring.factories 里声明，无需用户代码干预。要点：Initializer 拿不到业务 Bean（容器未 refresh），别在里面 getBean；监听器可做成 starter 能力的一部分随 jar 分发。常见坑：以为 @EventListener 监听不到 Ready 事件——可以，但要分清 ApplicationStartedEvent 与 ApplicationReadyEvent 的时机差。', '', 'Spring Boot', '高级', 66 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '启动初始化器与监听器');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '失败分析与退出码', 'FailureAnalyzer 友好报错', '启动失败时 Boot 不是甩一堆堆栈，而是输出 FailureAnalysis：端口占用、Bean 缺失、配置绑定失败等都有对应 Analyzer，给出"问题 + 行动建议"。自定义：实现 FailureAnalyzer（通常继承 AbstractFailureAnalyzer<某异常>），并在 spring.factories 注册。退出码：注册 ExitCodeGenerator Bean（getExitCode 非零表失败），供 CI/CD 与运维脚本判断；也可把特定异常映射为退出码。要点：FailureAnalyzer 只分析启动期异常，运行期异常不管；多 Analyzer 按 @Order 排序。常见坑：自定义 Analyzer 里再抛异常会吞掉原始分析，务必防御性编程；K8s 下 exit code 为 0 但 readiness 一直失败，要看 Ready 事件前的日志定位。', '', 'Spring Boot', '进阶', 67 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '失败分析与退出码');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '测试切片注解', '只加载一层的高速测试', '@SpringBootTest 启动完整容器，真实但慢。测试切片只装配某一层：@WebMvcTest 只加载 MVC 层（Controller、Jackson、拦截器），不启动服务器、不加载 Service——依赖用 @MockBean 顶替，配 MockMvc 发请求断言；@DataJpaTest 只加载 JPA（默认内嵌 H2，可 @AutoConfigureTestDatabase 指定真实库）；@JsonTest 只测序列化；@RestClientTest 测远程客户端。要点：切片间互不影响，跑得快、定位准。常见坑：@WebMvcTest 里注入 Service 报 NoSuchBean——应该用 @MockBean 顶替；@MockBean 在每个测试方法间自动重置，但切片内所有测试共享容器；误用 @SpringBootTest 的全量配置让切片测试变慢。', '', 'Spring Boot', '进阶', 68 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '测试切片注解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'DevTools 热部署', '开发期自动重启原理', 'spring-boot-devtools 提供开发期便利：classpath 变化自动重启（双类加载器：base 加载不变的依赖 jar，restart 加载业务类，重启只丢弃 restart 类加载器，远快于冷启动）、LiveReload 浏览器自动刷新、模板引擎关缓存、H2 控制台自动开启。要点：仅开发用——打包时插件默认排除 devtools，生产环境绝不要带（自动重启是安全隐患）；触发重启的时机是"文件保存后下一次请求"。常见坑：IDEA 需开启 Build project automatically 与 compiler.automake.allow.when.app.running；只改静态资源不触发重启（只监听类变化）；与 JRebel 等热部署工具功能重叠，选一个就好。', '', 'Spring Boot', '入门', 69 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'DevTools 热部署');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '日志体系与配置', 'SLF4J + Logback 默认组合', 'Boot 默认日志门面 SLF4J + 实现 Logback（spring-boot-starter-logging），commons-logging、log4j 都会被桥接进来。常用配置：logging.level.com.example=debug 按包调级别、logging.file.name 输出文件、logging.pattern.console 改格式。要点：自定义配置文件用 logback-spring.xml（而非 logback.xml）才能用 springProfile 多环境标签与 ${} 读 Boot 属性；动态调级别用 Actuator /loggers 端点。常见坑：依赖里带进另一套日志实现导致 StaticLoggerBinder 冲突，用 exclusions 排掉；异步 Appender 在宕机瞬间丢尾部日志，关键审计日志别走异步；生产 DEBUG 忘关，磁盘被打满。', '<!-- src/main/resources/logback-spring.xml -->
<configuration>
    <include resource="org/springframework/boot/logging/logback/defaults.xml"/>

    <springProfile name="dev">
        <root level="DEBUG">
            <appender-ref ref="CONSOLE"/>
        </root>
    </springProfile>

    <springProfile name="prod">
        <appender name="FILE" class="ch.qos.logback.core.rolling.RollingFileAppender">
            <file>logs/app.log</file>
            <rollingPolicy class="ch.qos.logback.core.rolling.TimeBasedRollingPolicy">
                <fileNamePattern>logs/app-%d{yyyy-MM-dd}.log</fileNamePattern>
                <maxHistory>30</maxHistory>
            </rollingPolicy>
        </appender>
        <root level="INFO">
            <appender-ref ref="CONSOLE"/>
            <appender-ref ref="FILE"/>
        </root>
    </springProfile>
</configuration>

<!-- 动态调级别：POST /actuator/loggers/com.example  body: {"configuredLevel":"DEBUG"} -->', 'Spring Boot', '进阶', 70 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '日志体系与配置');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '优雅停机配置', 'graceful shutdown 不丢请求', '直接 kill -9 会丢请求、断事务。优雅停机流程：收到 SIGTERM → 停止接收新请求 → 等存量请求处理完 → 关闭容器。Boot 开启：server.shutdown=graceful + spring.lifecycle.timeout-per-shutdown-phase=30s（默认 immediate 立即停机）。开启后 Web 容器暂停接收新连接，超过超时时间的请求被强制中断。要点：K8s 的 terminationGracePeriodSeconds 必须大于该超时，否则 SIGKILL 强杀；就绪探针配合 preStop 钩子先摘流量再停机；定时任务、MQ 消费者也要响应关闭信号，否则停机卡住。常见坑：开了 graceful 没调 timeout，长请求（导出报表 60s）被默认 30s 截断；实例未从注册中心下线就关容器，网关还在打流量导致 502。', '', 'Spring Boot', '进阶', 71 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '优雅停机配置');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'JPA 与 Hibernate', '规范与实现的关系', 'JPA（Jakarta Persistence API）是一套 ORM 规范——只有接口与注解（@Entity、@EntityManager、JPQL），没有实现。Hibernate 是最流行的 JPA 实现，额外提供缓存、HQL、方言等扩展。关系类似 JDBC 与 MySQL 驱动：面向 JPA 接口编程，底层可换 EclipseLink 等实现。Spring Data JPA 又是在 JPA 之上再封装：Repository 接口免实现 CRUD、方法名派生查询、分页审计开箱即用。要点：实体类即表映射，EntityManager 是操作核心；spring-boot-starter-data-jpa 默认带 Hibernate。常见坑：把 Hibernate 私有 API（Session、@Formula）散落代码里，失去可替换性；以为 JPA 性能差——会用 fetch 策略与缓存后并不慢。', '', 'JPA', '入门', 72 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'JPA 与 Hibernate');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '实体映射基础', '@Entity 与字段映射注解', '@Entity 把类映射为表：默认类名即表名（@Table(name="t_user") 显式指定），字段默认驼峰转下划线映射列（@Column(name="user_name") 显式指定）。必备要素：无参构造器（protected 即可）、主键 @Id。常用字段注解：@Column(length/unique/nullable)、@Enumerated(EnumType.STRING)（枚举存名字，千万别用默认 ORDINAL——枚举顺序调整数据就错乱）、@Lob、@Transient（不持久化）。要点：实体别用 final 类/方法（Hibernate 要生成代理）；toString 别把懒加载关联打进去。常见坑：忘了无参构造器启动报错；表名与数据库保留字冲突（order、user）要改名或加引号。', '@Entity
@Table(name = "t_user")
public class User {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "user_name", nullable = false, length = 50)
    private String username;

    @Column(unique = true)
    private String email;

    @Enumerated(EnumType.STRING)   // 存名字，别用默认 ORDINAL
    private Status status;

    @Transient                     // 不持久化
    private String tempToken;

    protected User() { }           // JPA 要求无参构造器
    // getter/setter...
}', 'JPA', '入门', 73 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '实体映射基础');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '主键生成策略', '@GeneratedValue 四种策略', '@Id 标记主键，@GeneratedValue 指定生成策略：IDENTITY（数据库自增，简单但批量插入性能差——Hibernate 拿不到自增值前无法 JDBC batch）、SEQUENCE（数据库序列，批量友好，PostgreSQL/Oracle 推荐）、TABLE（表模拟序列，可移植但性能最差）、AUTO（按方言自动选，Boot 里通常落到 SEQUENCE 或 IDENTITY）。要点：MySQL 用 IDENTITY；PG 推荐 SEQUENCE + @SequenceGenerator 调大 allocationSize 减少取序列次数；分布式场景用应用侧雪花 ID 或 UUID——但无序 UUID 会打乱 InnoDB 聚簇索引插入顺序，影响写入性能。常见坑：IDENTITY 下 persist 立即执行 insert（要拿自增值），批量操作失效；分库分表场景这些策略都不工作，要换分布式 ID。', '', 'JPA', '入门', 74 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '主键生成策略');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '字段映射细节', '@Column、@Enumerated 与转换器', '字段映射细节决定表结构与行为：@Column(name/length/nullable/unique/precision) 控制 DDL 与约束；新代码日期直接用 LocalDate/LocalDateTime（Hibernate 原生支持），别再用 @Temporal；@Enumerated 存枚举务必 STRING；@Convert 挂 AttributeConverter 做自定义转换（加密字段、JSON 字段）；@Formula 映射计算列（Hibernate 扩展）；@Transient 与 transient/static 字段都不持久化。要点：DDL 由 spring.jpa.hibernate.ddl-auto 控制——validate 校验表结构（生产推荐）、update 自动加列（开发方便）、create 每次重建（测试）、none 不管；生产用 Flyway/Liquibase 管理变更。常见坑：update 不会删列、不改列类型，日积月累表结构与实体漂移。', '', 'JPA', '入门', 75 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '字段映射细节');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Repository 体系结构', '接口金字塔与自定义扩展', 'Spring Data JPA 的接口金字塔：Repository（空标记）→ CrudRepository（save/findById/delete 等基本 CRUD，返回 Optional）→ ListCrudRepository（返回 List 的变体）→ JpaRepository（+分页、批量、flush，实际开发默认选它）→ JpaSpecificationExecutor（动态条件查询）。还有 QueryByExampleExecutor（Example 探针查询）。要点：接口无需实现类，启动时自动生成代理实现；自定义扩展——声明普通接口 + 实现类（命名 XxxRepositoryImpl），让 Repository 继承它即可混入自定义方法。常见坑：save 对已有 ID 的实体是 merge（先 select 再 update），高并发下与预期不符；误用 CrudRepository 的 Iterable 返回值处理繁琐，统一用 JpaRepository。', '', 'JPA', '进阶', 76 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Repository 体系结构');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '方法名派生查询', '按命名约定自动生成查询', '在 Repository 接口声明方法，Spring Data 按方法名自动实现查询：findByName、findByAgeGreaterThan、findByEmailContaining、findByStatusIn、findByNameOrderByAgeDesc、findFirstBy...（LIMIT 1）、countBy...、existsBy...、deleteBy...。关键字家族：LessThan、GreaterThanEqual、Like/Containing（自动加 %）、Between、IsNull、Not、Or/And。要点：属性名按驼峰解析，嵌套属性用下划线断开（findByAddress_City）避免歧义；Distinct 去重；Top/First + 数字限制条数。常见坑：方法名写错启动直接失败（属性不存在）——这是好事，错误前置；条件太多时方法名失控，改用 @Query 或 Specification；In 传空集合在老版本会生成非法 SQL，注意判空。', 'public interface UserRepository extends JpaRepository<User, Long> {

    Optional<User> findByUsername(String username);

    List<User> findByAgeGreaterThanAndStatus(int age, Status status);

    List<User> findByEmailContaining(String keyword);      // LIKE %kw%

    List<User> findByStatusIn(Collection<Status> statuses);

    List<User> findByNameOrderByAgeDesc(String name);      // 排序

    Optional<User> findFirstByOrderByCreatedAtDesc();      // 最新一条

    long countByStatus(Status status);

    boolean existsByEmail(String email);

    // 嵌套属性用下划线断开：Address.city
    List<User> findByAddress_City(String city);
}', 'JPA', '进阶', 77 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '方法名派生查询');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '@Query 与 JPQL', '面向实体的查询语言', '复杂查询用 @Query 写 JPQL——面向实体的查询语言：SELECT u FROM User u WHERE u.age > :age，操作的是实体名与属性名而非表名列名。配 @Param("age") 绑定命名参数（?1 位置参数不推荐，重构易错）。要点：JPQL 自动处理关联（u.address.city 隐式 join）；更新/删除语句要加 @Modifying 且在事务内调用，可选 clearAutomatically 清一级缓存；nativeQuery=true 直接写 SQL（表名列名）。常见坑：JPQL 里写表名报"实体找不到"；@Modifying 批量更新后缓存未清，后续读到旧数据；SELECT NEW 映射 DTO（new com.x.UserDto(u.name)）是避免查整实体的利器，但构造器签名必须精确匹配。', 'public interface OrderRepository extends JpaRepository<Order, Long> {

    // JPQL：面向实体与属性，命名参数
    @Query("SELECT o FROM Order o WHERE o.status = :status AND o.amount > :min")
    List<Order> findBigOrders(@Param("status") Status status, @Param("min") BigDecimal min);

    // DTO 投影：只查需要的字段
    @Query("SELECT new com.example.dto.OrderSummary(o.id, o.amount) FROM Order o WHERE o.user.id = :uid")
    List<OrderSummary> summaries(@Param("uid") Long userId);

    // 更新/删除必须 @Modifying + 事务
    @Modifying(clearAutomatically = true)
    @Query("UPDATE Order o SET o.status = :to WHERE o.id IN :ids")
    int batchUpdateStatus(@Param("ids") List<Long> ids, @Param("to") Status to);

    // 原生 SQL
    @Query(value = "SELECT * FROM t_order WHERE YEAR(create_time) = :year", nativeQuery = true)
    List<Order> findByYear(@Param("year") int year);
}', 'JPA', '进阶', 78 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '@Query 与 JPQL');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '原生 SQL 查询', 'nativeQuery 与接口投影', '报表、复杂 join、数据库专有函数场景，JPA 允许原生 SQL：@Query(value="SELECT * FROM t_user WHERE age > :age", nativeQuery=true)。返回实体时按列名自动映射（要求结果列覆盖实体字段）；返回非实体用 Object[] 或接口投影（Interface-based Projection：接口 getter 对应列别名）。要点：投影接口（UserSummary { String getName(); }）配合原生 SQL 只查需要的列，省内存；原生查询分页要额外写 countQuery。常见坑：列别名与 getter 对不上映射为 null 且不报错；原生 SQL 不参与 JPQL 的缓存与方言翻译，换数据库要重写；SELECT * 加关联抓取容易把 N+1 又引回来。', '', 'JPA', '进阶', 79 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '原生 SQL 查询');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '分页与排序', 'Pageable 与 Page 三件套', 'Spring Data 分页三件套：Pageable（页码+大小+排序，PageRequest.of(page, size, Sort.by("age").descending())）、Page<T>（结果+总数+总页数，前端直接渲染分页器）、Slice<T>（不查总数，只知道有无下一页，大表省 count）。Repository 方法签名加 Pageable 参数即可，派生查询、@Query 都支持。要点：页码从 0 开始；Sort 字段名是实体属性；多字段排序 Sort.by(Order.desc("age"), Order.asc("name"))；复杂 JPQL 的 count 查询可用 countQuery 手工指定。常见坑：深分页（offset 百万级）性能崩塌，改游标式（where id > lastId）；排序字段来自前端必须白名单校验——Sort 属性名是拼进 JPQL 的，不是参数绑定。', 'public interface OrderRepository extends JpaRepository<Order, Long> {
    Page<Order> findByStatus(Status status, Pageable pageable);
}

// 调用
Pageable pageable = PageRequest.of(0, 20, Sort.by(Sort.Direction.DESC, "createdAt"));
Page<Order> page = orderRepository.findByStatus(Status.PAID, pageable);

page.getContent();          // 当前页数据
page.getTotalElements();    // 总条数
page.getTotalPages();       // 总页数

// 多字段排序
Sort sort = Sort.by(Sort.Order.desc("amount"), Sort.Order.asc("id"));

// 只要"有没有下一页"用 Slice，省掉 count 查询
Slice<Order> slice = orderRepository.findByStatus(Status.PAID, PageRequest.of(0, 20));', 'JPA', '入门', 80 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '分页与排序');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '声明式事务入门', '@Transactional 的基本语义', '@Transactional 把方法包进数据库事务：方法内所有写操作要么全部提交，要么异常时回滚。加在 Service 方法上（Controller 不加，Repository 的简单方法自带事务）。默认只对 RuntimeException 与 Error 回滚，受检异常（如 IOException）要 rollbackFor = Exception.class 显式声明。要点：事务边界即方法边界——方法返回才提交，所以长事务会占着数据库连接；只读方法加 @Transactional(readOnly=true) 让 Hibernate 跳过脏检查、数据库可走只读副本。常见坑：catch 住异常不抛出，事务静默提交（想回滚必须抛出或手动 setRollbackOnly）；事务方法内调用远程接口、读写文件，把数据库连接占满拖垮整个系统。', '', 'JPA', '入门', 81 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '声明式事务入门');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '事务传播行为', '七种 propagation 的语义', '传播行为定义"方法 A 调方法 B 时，B 的事务怎么处理"：REQUIRED（默认，有就加入，没有新建）、REQUIRES_NEW（挂起当前，独立新事务——记日志/审计常用，内外互不影响）、NESTED（JDBC savepoint 嵌套，内层回滚不影响外层，外层回滚带动内层）、SUPPORTS（有就跟着，没有拉倒）、NOT_SUPPORTED（挂起事务非事务执行）、MANDATORY（必须在事务中，否则抛异常）、NEVER（必须不在事务中）。要点：REQUIRES_NEW 会多占一个数据库连接，连接池要留余量；内层 REQUIRES_NEW 提交后外层再回滚，内层数据不会回滚——这正是它的用途。常见坑：内层 REQUIRED 抛异常会把整个事务标记 rollback-only，外层 catch 后提交时抛 UnexpectedRollbackException。', '', 'JPA', '高级', 82 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '事务传播行为');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '事务隔离级别', '四种级别与并发异常', '数据库并发读写的保护等级：READ_UNCOMMITTED（脏读、不可重复读、幻读都可能）、READ_COMMITTED（解决脏读，Oracle/PG 默认）、REPEATABLE_READ（解决不可重复读，MySQL InnoDB 默认，且 InnoDB 靠 MVCC + 间隙锁基本解决幻读）、SERIALIZABLE（串行化，全解决但性能差）。@Transactional(isolation = Isolation.SERIALIZABLE) 可单独指定，默认 DEFAULT 跟随数据库。要点：隔离级别越高并发越差；多数业务 READ_COMMITTED/REPEATABLE_READ 足够，别盲目调高；库存扣减类竞争优先考虑乐观锁（@Version）而非提隔离级别。常见坑：同一事务内两次读同一行结果不同，先怀疑隔离级别、再怀疑是否真在同一个事务里（代理失效场景）；不同数据库默认级别不同，换库后要回归并发测试。', '', 'JPA', '高级', 83 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '事务隔离级别');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'JPA 审计注解', '@CreatedDate 自动填充', '表里几乎都有 created_at/updated_at 字段，JPA 审计让它们自动化：实体加 @EntityListeners(AuditingEntityListener.class)，字段标 @CreatedDate、@LastModifiedDate（LocalDateTime），@CreatedBy、@LastModifiedBy（操作人，需实现 AuditorAware<String> 提供当前用户）；启动类加 @EnableJpaAuditing。要点：日期在 persist/update 时由框架自动填，业务零侵入；AuditorAware 从 SecurityContext 取当前登录人；@CreatedDate 字段配 @Column(updatable=false) 防篡改。常见坑：忘了 @EnableJpaAuditing 导致字段始终 null；用 OffsetDateTime 而非 Date 避免时区坑；数据库触发器方案与 JPA 审计混用时以谁为准要提前想清楚。', '@EntityListeners(AuditingEntityListener.class)
@Entity
@Table(name = "t_order")
public class Order {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @CreatedDate
    @Column(updatable = false)     // 创建时间只写一次
    private LocalDateTime createdAt;

    @LastModifiedDate
    private LocalDateTime updatedAt;

    @CreatedBy
    @Column(updatable = false)
    private String createdBy;

    @LastModifiedBy
    private String updatedBy;
}

// 启动类：@EnableJpaAuditing
// 操作人来源：
@Component
class SecurityAuditorAware implements AuditorAware<String> {
    public Optional<String> getCurrentAuditor() {
        return Optional.ofNullable(SecurityContextHolder.getContext()
                .getAuthentication()).map(Authentication::getName);
    }
}', 'JPA', '进阶', 84 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'JPA 审计注解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'N+1 问题与治理', '懒加载引发的查询风暴', '典型场景：查 100 个订单（1 条 SQL），遍历每个订单取用户（懒加载各发 1 条 SQL）——共 101 条，性能雪崩。治理方案：1) @EntityGraph(attributePaths="user") 声明式抓取（生成 join fetch）；2) JPQL join fetch（注意对集合 fetch 时分页会退化为内存分页并告警）；3) 批量抓取 @BatchSize(size=50) 把 N 次降为 N/50 次；4) DTO 投影只查需要的字段，从源头避免加载关联。要点：FetchType.LAZY 是正确默认，EAGER 才是问题源头；开 SQL 日志确认条数是验证手段。常见坑：实体返回给 Controller 后 JSON 序列化触发懒加载——Session 已关抛 LazyInitializationException，或开 OSIV 掩盖问题还放大 N+1。', '', 'JPA', '高级', 85 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'N+1 问题与治理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '一对多关联映射', '@OneToMany 与级联孤儿删除', '订单-订单项是典型一对多：@OneToMany(mappedBy="order") 标在一方的集合上，@ManyToOne @JoinColumn(name="order_id") 标在多方指向一方。mappedBy 表示"关系由多方维护"——一方不维护外键，只负责导航。要点：级联 CascadeType.ALL 让保存订单级联保存订单项（父子场景适用），orphanRemoval=true 删除孤儿子项；双向关联必须两边都赋值（addItem 方法里 items.add + item.setOrder），否则外键为 null。常见坑：cascade ALL 用在多对一（如订单→用户）会级联删用户，灾难级错误；List + @OrderColumn 才保证顺序，普通 List 不保证；equals/hashCode 包含懒加载集合会触发 N+1。', '@Entity
public class Order {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @OneToMany(mappedBy = "order", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<OrderItem> items = new ArrayList<>();

    // 双向关联必须两边同步
    public void addItem(OrderItem item) {
        items.add(item);
        item.setOrder(this);
    }
}

@Entity
public class OrderItem {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)   // 多对一务必 LAZY
    @JoinColumn(name = "order_id")
    private Order order;
}', 'JPA', '进阶', 86 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '一对多关联映射');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '多对一与双向关联', '外键导航与序列化陷阱', '@ManyToOne 是外键的直译：多方持外键。它的 FetchType 默认 EAGER——这是 JPA 最著名的陷阱（查订单连带查用户），务必显式改 LAZY。双向关联（双方互有引用）带来导航便利，但引入三个坑：1) 序列化循环引用（Jackson 报 Infinite recursion）——用 @JsonIgnoreProperties，或干脆返回 DTO；2) toString/equals/hashCode 互相调用栈溢出——关联字段排除在外；3) 内存不一致——只设一边另一边没同步。要点：单向 @ManyToOne 已满足多数需求，能不双向就不双向；必须双向时写一个 helper 方法封装两边赋值。常见坑：EAGER 多对一 + 列表查询 = 隐藏 N+1，启动不报错、流量上来才暴露。', '', 'JPA', '进阶', 87 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '多对一与双向关联');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '多对多关联映射', '@ManyToMany 与中间表设计', '学生-课程、用户-角色是多对多：@ManyToMany + @JoinTable(name="user_role", joinColumns=@JoinColumn(name="user_id"), inverseJoinColumns=@JoinColumn(name="role_id")) 建中间表。要点：mappedBy 标在不维护方；中间表带额外字段（如创建时间）时，拆成两个一对多（User→UserRole←Role）——因为 @ManyToMany 的中间表只能是纯外键对；级联 REMOVE 危险（删用户连带删角色？）。要点：多对多查询天然多次 join，数据量大时性能差，领域设计上能拆就拆。常见坑：双向多对多 + 集合用 List 导致重复关联记录；同时 fetch 两个 List 集合报 MultipleBagFetchException——集合改用 Set；equals/hashCode 别包含多对多集合。', '', 'JPA', '进阶', 88 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '多对多关联映射');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '持久化上下文', '一级缓存与脏检查原理', 'EntityManager 管理的实体集合即持久化上下文（一级缓存）：同一事务内 find 同一 ID 只查一次库，之后返回缓存实例——这也是"脏检查"的基础：事务提交时对比快照，自动 UPDATE 改过的实体（不用手动 save）。实体四种状态：临时（new，无 ID）、持久（managed，在上下文中）、游离（detached，上下文已关）、删除（removed）。要点：merge 用于游离实体（复制状态到受管实例并返回它），persist 用于新实体；getReference 返回懒代理，find 立即查库。常见坑：事务外修改实体期待自动保存——上下文已关，不会；大批量更新时一级缓存膨胀 OOM，每 N 条 em.flush() + em.clear()；merge 后改的是原对象（游离）而非返回的受管对象，保存丢失。', '', 'JPA', '高级', 89 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '持久化上下文');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '一级缓存与二级缓存', '会话级与应用级缓存边界', '一级缓存（持久化上下文）：事务级、默认开启、不可关——同一事务内重复 find 不发 SQL。二级缓存：应用级（跨事务、跨会话），需显式开启：实体加 @Cacheable，配置缓存模式与提供者（Caffeine、Ehcache、Redis）。要点：只读/读多写少的字典表、配置表适合二级缓存；写多读少或强一致数据别用——并发策略（READ_WRITE、NONSTRICT_READ_WRITE）处理很复杂；查询缓存（query cache）独立开启，命中率通常不高。常见坑：开了二级缓存后更新不生效，是并发策略配错或 region 配置遗漏；多实例部署时本地二级缓存不一致，需 Redis 等集中式方案或接受短暂不一致窗口。', '', 'JPA', '高级', 90 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '一级缓存与二级缓存');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '实体管理器操作', 'EntityManager 核心方法语义', 'EntityManager 是 JPA 核心 API：persist（新实体入库，转入受管）、find（立即查，返回实体或 null）、getReference（返回代理，访问字段才查库——做关联赋值时省一次 select）、merge（游离实体状态合并，返回受管副本）、remove（删除受管实体）、flush（同步到数据库）、clear（清空上下文）、detach。要点：getReference 是性能利器——order.setUser(em.getReference(User.class, id)) 不用真查用户；flush 模式 AUTO 在查询前自动 flush 保证一致性。常见坑：对游离实体 remove 抛 IllegalArgumentException（先 find 再 remove）；merge 后误改原对象导致保存丢失；手动 flush 时机不对，唯一约束在错误时点触发。', '', 'JPA', '进阶', 91 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '实体管理器操作');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '认证与授权流程', 'Filter 链中的认证授权主线', '认证（Authentication）回答"你是谁"，授权（Authorization）回答"你能做什么"。Spring Security 核心流程：请求进入 FilterChainProxy（一串 Servlet Filter）→ 认证过滤器把凭证交给 AuthenticationManager → Provider（如 DaoAuthenticationProvider）调用 UserDetailsService 加载用户、PasswordEncoder 比对密码 → 成功生成 Authentication（含权限列表）存入 SecurityContextHolder → 授权过滤器（AuthorizationFilter）按 SecurityFilterChain 规则检查路径权限。要点：SecurityContextHolder 默认 ThreadLocal 存储，方法内随时取当前用户；异常由 ExceptionTranslationFilter 转为 401/403。常见坑：把 Security 当拦截器写业务判断，重复造轮子；不理解整条 Filter 链就无法排查"请求为何没到 Controller"。', '', 'Spring Security', '入门', 92 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '认证与授权流程');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '安全配置过滤器链', 'SecurityFilterChain Bean 配置法', 'Spring Security 6 的配置方式：定义 SecurityFilterChain Bean（老的 WebSecurityConfigurerAdapter 已废弃）。典型配置：authorizeHttpRequests 里 requestMatchers("/api/public/**").permitAll()、requestMatchers("/api/admin/**").hasRole("ADMIN")、anyRequest().authenticated()，再加 csrf、sessionManagement 等配置。要点：规则按声明顺序匹配，先具体后宽泛；hasRole 自动加 ROLE_ 前缀，hasAuthority 不加——数据库角色字段设计要想清楚；纯 JWT 无 Cookie 的 API 可关 csrf。常见坑：permitAll 的路径仍被前面的自定义 Filter 拦截；多个 SecurityFilterChain Bean 用 @Order 区分（API 链与页面链）；静态资源该 permitAll 而非从安全配置里排除。', '@Configuration
@EnableWebSecurity
public class SecurityConfig {

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        return http
            .csrf(csrf -> csrf.disable())            // 纯 JWT API 可关闭
            .authorizeHttpRequests(auth -> auth
                .requestMatchers("/api/auth/**").permitAll()
                .requestMatchers("/api/admin/**").hasRole("ADMIN")
                .anyRequest().authenticated())
            .sessionManagement(sm -> sm
                .sessionCreationPolicy(SessionCreationPolicy.STATELESS))
            .addFilterBefore(jwtAuthFilter, UsernamePasswordAuthenticationFilter.class)
            .build();
    }

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }
}', 'Spring Security', '进阶', 93 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '安全配置过滤器链');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '自定义用户认证', 'UserDetailsService 接数据库', '从数据库加载用户：实现 UserDetailsService（loadUserByUsername 返回 UserDetails，查库或缓存），注册为 Bean 后 DaoAuthenticationProvider 自动使用。UserDetails 接口暴露用户名、密码（密文）、权限集合（GrantedAuthority）、账号是否锁定/过期——可让自己的 User 实体实现它，或用 User.builder() 组装。要点：密码绝不存明文——配 PasswordEncoder Bean（BCrypt）；登录失败锁定、验证码等逻辑放在自定义 AuthenticationProvider 或 Filter 中；多类型用户（会员/员工）可实现多个 Provider。常见坑：loadUserByUsername 抛出 UsernameNotFoundException 之外的异常会变成 500 而非友好 401；实体直接 implements UserDetails 时密码字段被序列化给前端——加 @JsonIgnore。', '', 'Spring Security', '进阶', 94 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '自定义用户认证');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'BCrypt 密码加密', '自适应哈希与强度因子', '密码必须哈希存储且加盐。BCrypt 是推荐选择：自带随机盐（盐就编码在哈希结果里）、计算成本可调（强度因子 10-16，随硬件升级调高）、抗彩虹表与暴力破解。用法：PasswordEncoder encoder = new BCryptPasswordEncoder()；存 encoder.encode(raw)；登录校验 encoder.matches(raw, encoded)。要点：encode 每次结果不同（盐随机），比较必须用 matches 而非 equals；强度因子权衡安全与登录接口耗时；老系统 MD5/SHA1 迁移——登录时旧算法校验通过后立刻用 BCrypt 重哈希落库。常见坑：把 encode 结果再加密/编码一次导致 matches 永远 false；BCrypt 有 72 字节截断（超长密码先预哈希的方案要全链路统一）；日志打印明文密码是事故级错误。', '@Configuration
public class PasswordConfig {
    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder(12);   // 强度因子 10~16
    }
}

// 注册：加密后落库
String encoded = passwordEncoder.encode("用户明文密码");
userRepository.save(new User(username, encoded));

// 登录：比对（不能 equals，每次 encode 盐不同结果不同）
if (passwordEncoder.matches(inputPassword, user.getPassword())) {
    // 签发 token
}

// 强度升级检测：老哈希需要重哈希时
if (passwordEncoder.upgradeEncoding(user.getPassword())) {
    user.setPassword(passwordEncoder.encode(inputPassword));
}', 'Spring Security', '入门', 95 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'BCrypt 密码加密');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'JWT 无状态登录', '签名令牌的签发与校验', 'JWT（JSON Web Token）把用户身份签名后交给客户端持有，服务端不存会话：登录成功签发 token（header.payload.signature，HS256 用共享密钥、RS256 用私钥签公钥验），客户端放 Authorization: Bearer xxx，服务端 Filter 校验签名与过期时间后构造 Authentication 放进 SecurityContext。要点：payload 只放非敏感信息（base64 解码人人能看）；过期时间宜短（如 2h）+ refresh token 续期；密钥从配置/密钥管理服务读取，不进代码库；无状态意味着不能单个踢人下线——需要黑名单（Redis）或短过期兜底。常见坑：token 存 localStorage 有 XSS 风险、存 Cookie 要防 CSRF，权衡选型；时钟漂移导致 exp 误判，校验留 30s 容差；务必用成熟库（jjwt、nimbus）防 alg=none 攻击。', 'import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import java.nio.charset.StandardCharsets;
import java.util.Base64;

// JWT 核心结构：Base64Url(header).Base64Url(payload).HmacSHA256签名
class Main {
    static final String SECRET = "my-secret-key-please-change";

    static String b64(byte[] data) {
        return Base64.getUrlEncoder().withoutPadding().encodeToString(data);
    }

    static String sign(String data) throws Exception {
        Mac mac = Mac.getInstance("HmacSHA256");
        mac.init(new SecretKeySpec(SECRET.getBytes(StandardCharsets.UTF_8), "HmacSHA256"));
        return b64(mac.doFinal(data.getBytes(StandardCharsets.UTF_8)));
    }

    static String issue(String subject, long ttlMillis) throws Exception {
        String header = b64("{\"alg\":\"HS256\",\"typ\":\"JWT\"}".getBytes(StandardCharsets.UTF_8));
        long exp = System.currentTimeMillis() + ttlMillis;
        String payload = b64(("{\"sub\":\"" + subject + "\",\"exp\":" + exp + "}")
                .getBytes(StandardCharsets.UTF_8));
        String body = header + "." + payload;
        return body + "." + sign(body);
    }

    static boolean verify(String token) throws Exception {
        String[] parts = token.split("\\.");
        if (parts.length != 3) return false;
        // 服务端用同一密钥重算签名，一致则未被篡改
        return sign(parts[0] + "." + parts[1]).equals(parts[2]);
    }

    static void main(String[] args) throws Exception {
        String token = issue("user-1001", 3600_000);
        System.out.println("token = " + token);
        System.out.println("合法 token 校验: " + verify(token));
        String tampered = token.substring(0, token.length() - 2) + "xx";
        System.out.println("篡改 token 校验: " + verify(tampered));
    }
}', 'Spring Security', '进阶', 96 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'JWT 无状态登录');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '方法级安全注解', '@PreAuthorize 细粒度控制', '开启 @EnableMethodSecurity 后，可在方法上声明权限：@PreAuthorize("hasRole(''ADMIN'')")（执行前检查，最常用）、@PostAuthorize（执行后按返回值判断，如"只能看自己创建的订单"）、@PreFilter/@PostFilter（对集合参数/返回值按表达式过滤）。表达式是 SpEL：hasAuthority(''user:delete'') 细粒度权限、#id == authentication.principal.id 对比参数与当前用户、@customSecurityBean.check(#id) 调 Bean 做复杂判断。要点：方法安全依赖 AOP 代理——同类内自调用失效；Controller 层做粗粒度（URL），Service 层做细粒度（数据归属），两层配合。常见坑：表达式里用 #id 但编译没加 -parameters 导致取不到参数名，改用 #a0/#p0 或开启编译参数。', '@Configuration
@EnableMethodSecurity        // 开启方法级安全
public class MethodSecurityConfig { }

@Service
public class OrderService {

    @PreAuthorize("hasRole(''ADMIN'')")
    public List<Order> allOrders() { return null; }

    @PreAuthorize("hasAuthority(''order:query'')")
    public Order detail(Long id) { return null; }

    // 只能操作自己的数据：参数与当前用户比对
    @PreAuthorize("#userId == authentication.principal.id")
    public List<Order> myOrders(Long userId) { return null; }

    // 复杂逻辑委托给 Bean
    @PreAuthorize("@orderSecurity.canDelete(#id, authentication)")
    public void delete(Long id) { }

    // 执行后校验返回值（数据归属）
    @PostAuthorize("returnObject.createdBy == authentication.name")
    public Order load(Long id) { return null; }
}', 'Spring Security', '进阶', 97 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '方法级安全注解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'AOP 核心概念', '切面、切点、通知与织入', 'AOP（面向切面编程）把横切关注点（日志、事务、权限、性能统计）从业务代码剥离，统一声明、自动织入。核心概念：切面 Aspect（横切逻辑的载体，@Aspect 类）、连接点 JoinPoint（方法执行等可织入的时机）、通知 Advice（在某个时机做什么）、切点 Pointcut（在哪些连接点生效的表达式）、织入 Weaving（把切面应用到目标对象——Spring 用运行期代理实现）。要点：Spring AOP 基于代理，只能拦截 Spring Bean 的外部方法调用；AspectJ 是更强的编译期/加载期织入方案，需要拦截 final、私有方法时才考虑。常见坑：把 AOP 当万能胶，业务逻辑塞进切面导致代码难追踪；目标对象没走代理（new 出来的）一切通知都不生效。', '', 'AOP', '入门', 98 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'AOP 核心概念');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '@Aspect 切面定义', '切点声明与通知绑定', '定义切面三要素：@Aspect + @Component 标注类；@Pointcut 声明切点（execution 表达式，格式：execution(返回类型 包.类.方法(参数))，如 execution(* com.example.service..*(..))）；通知方法标注 @Before/@After/@Around/@AfterReturning/@AfterThrowing。要点：切点表达式可复用——@Pointcut 定义空方法，通知里引用方法名；配合自定义注解切点（@annotation(com.example.Logged)）让"加注解即生效"成为团队规范；切面内通过 JoinPoint 拿方法签名与参数。常见坑：表达式包路径写错静默不生效；@Around 忘了调用 proceed() 导致目标方法没执行；多个切面命中同一切点时顺序用 @Order 控制，顺序错乱会让事务/日志边界不对。', '@Aspect
@Component
public class LogAspect {

    // 切点：service 包下所有方法
    @Pointcut("execution(* com.example.service..*(..))")
    public void serviceMethods() { }

    @Before("serviceMethods()")
    public void before(JoinPoint jp) {
        log.info("调用 {}，参数 {}", jp.getSignature().getName(), jp.getArgs());
    }

    @AfterReturning(pointcut = "serviceMethods()", returning = "ret")
    public void afterReturning(Object ret) {
        log.info("返回 {}", ret);
    }

    // 自定义注解切点：标了 @OperationLog 的方法才记录
    @Around("@annotation(operationLog)")
    public Object around(ProceedingJoinPoint pjp, OperationLog operationLog) throws Throwable {
        long start = System.currentTimeMillis();
        try {
            return pjp.proceed();
        } finally {
            log.info("[{}] 耗时 {}ms", operationLog.value(),
                    System.currentTimeMillis() - start);
        }
    }
}', 'AOP', '入门', 99 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '@Aspect 切面定义');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '五种通知类型', 'Before/After/Around 语义对比', '@Before：方法执行前，可做权限校验、参数检查，想阻止执行只能抛异常。@AfterReturning：正常返回后，拿得到返回值（returning 属性），适合审计记录。@AfterThrowing：抛异常后，拿得到异常（throwing 属性），适合告警。@After：无论如何都执行（finally 语义），适合资源清理。@Around：最强——包裹整个方法，proceed() 前后都能写逻辑，可改参数、改返回值、决定是否执行，性能统计/缓存/重试都靠它。要点：一个方法命中多个通知时执行顺序为 AroundBefore → Before → 方法 → AfterReturning/AfterThrowing → After → AroundAfter；Around 里不调 proceed 就等于拦截了方法。常见坑：在 AfterReturning 里修改返回值是无效的（要改返回值用 Around）；通知里抛异常会改变方法原有语义，切面自身要防御。', '', 'AOP', '入门', 100 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '五种通知类型');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '切点表达式写法', 'execution 通配符与组合', 'execution 表达式结构：execution(修饰符? 返回类型 包路径.类名.方法名(参数))。通配：* 匹配任意一段（一个类名/方法名/返回类型），.. 匹配任意多段包或任意参数，+ 匹配子类。常用示例：execution(* com.example.service.*.*(..)) 服务层所有方法；execution(public * *(..)) 所有 public 方法；execution(* com.example..*Service.*(..)) 所有 Service 结尾类。组合：&&、||、! 连接多个切点；bean(userService) 限定 Bean 名；@annotation(com.example.Logged) 匹配方法级注解；@within 匹配类级注解。要点：表达式写宽了性能受损（每个方法都过代理链），写窄了漏织入——用启动 debug 日志或单元测试验证匹配范围。常见坑：..*(..) 里的 .. 与 * 混淆；匹配到 getter/toString 产生日志噪音；重构包路径后忘改表达式，静默失效。', '', 'AOP', '进阶', 101 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '切点表达式写法');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '动态代理两种实现', 'JDK 代理与 CGLIB 的分工', 'Spring AOP 运行期代理两种实现：JDK 动态代理——基于接口，Proxy.newProxyInstance 生成实现类，InvocationHandler.invoke 拦截，要求目标实现接口，否则报错。CGLIB——基于继承，生成目标类的子类覆盖方法织入，不要求接口，但不能代理 final 类/final 方法（无法继承/覆盖）。Spring Boot 2+ 默认强制 CGLIB（proxyTargetClass=true），老 Spring 是"有接口用 JDK、没接口用 CGLIB"。要点：代理只能拦截外部调用——this.method() 自调用绕过代理（事务、异步失效的经典原因），解法：注入自身代理（ObjectProvider）、AopContext.currentProxy()（需 exposeProxy=true）、或拆成两个类。常见坑：final 方法上的 @Transactional 静默失效；CGLIB 代理老版本要求无参构造器。', 'import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;

interface UserService {
    void save(String name);
}

class UserServiceImpl implements UserService {
    public void save(String name) {
        System.out.println("保存用户: " + name);
    }
}

// JDK 动态代理：运行期生成接口实现类，在方法前后织入逻辑
// 这就是 Spring AOP 的底层机制之一
class TimingHandler implements InvocationHandler {
    private final Object target;
    TimingHandler(Object target) { this.target = target; }

    public Object invoke(Object proxy, Method method, Object[] args) throws Throwable {
        long start = System.currentTimeMillis();
        Object result = method.invoke(target, args);   // 调用真实对象
        System.out.println(method.getName() + " 耗时 " + (System.currentTimeMillis() - start) + "ms");
        return result;
    }
}

class Main {
    static void main(String[] args) {
        UserService target = new UserServiceImpl();
        UserService proxy = (UserService) Proxy.newProxyInstance(
                target.getClass().getClassLoader(),
                new Class<?>[]{UserService.class},
                new TimingHandler(target));
        proxy.save("小明");
        System.out.println("代理类名: " + proxy.getClass().getName());
        // JDK 代理只能用于接口；没有接口的目标 Spring 会用 CGLIB 生成子类代理
    }
}', 'Spring', '高级', 102 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '动态代理两种实现');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '事务失效常见场景', '代理机制下的十种失效情形', '@Transactional 基于 AOP 代理，以下场景失效：1) 自调用——this 调用同类方法不过代理；2) 方法非 public（默认代理不拦截）；3) 异常被 catch 吞掉没抛出；4) 抛出受检异常但没配 rollbackFor；5) 类或方法 final（CGLIB 无法代理）；6) 数据库引擎不支持事务（MyISAM）；7) 多线程——事务绑定 ThreadLocal，子线程用新连接不在事务内；8) 传播行为配错（NOT_SUPPORTED/NEVER）；9) 对象没被 Spring 管理（new 出来的）；10) 同类无事务方法调用有事务方法——同 1。排查套路：确认代理存在（断点看 this 的实际类型）、确认异常真的抛出方法外、确认同一线程同一个连接。要点：失效往往无声无息，资金类关键操作必须写集成测试验证回滚行为。', '', 'Spring', '高级', 103 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '事务失效常见场景');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '注解驱动 AOP 实战', '自定义注解 + 切面的组合技', '"自定义注解 + AOP" 是框架级功能的黄金组合：日志、限流、幂等、权限都这么做。三步：1) 定义注解 @interface RateLimit { int qps(); }；2) 切点用 @annotation(com.example.RateLimit) 匹配；3) 通知里通过方法签名拿到注解实例读取属性，实现逻辑（如基于令牌桶限流）。要点：注解加在方法上还是类上要想清楚（切点表达式不同）；注解属性支持 SpEL 解析参数（如 #orderId）；同一注解被多个切面处理时用 @Order 明确顺序。常见坑：注解标在接口方法上而实现类方法没标，CGLIB 按实现类方法匹配导致失效；异步方法上的注解切面对 ThreadLocal 上下文（如当前用户）不可见——上下文要显式传递。', '// 1. 自定义注解
@Target(ElementType.METHOD)
@Retention(RetentionPolicy.RUNTIME)
public @interface RateLimit {
    int qps() default 10;
}

// 2. 切面
@Aspect
@Component
public class RateLimitAspect {

    private final Map<String, RateLimiter> limiters = new ConcurrentHashMap<>();

    @Around("@annotation(rateLimit)")
    public Object around(ProceedingJoinPoint pjp, RateLimit rateLimit) throws Throwable {
        String key = pjp.getSignature().toShortString();
        RateLimiter limiter = limiters.computeIfAbsent(key,
                k -> RateLimiter.create(rateLimit.qps()));
        if (!limiter.tryAcquire()) {
            throw new BizException(429, "请求过于频繁，请稍后再试");
        }
        return pjp.proceed();
    }
}

// 3. 使用：加注解即限流
@RateLimit(qps = 5)
@GetMapping("/api/seckill")
public Result<?> seckill() { return Result.ok(); }', 'AOP', '进阶', 104 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '注解驱动 AOP 实战');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '过滤器与拦截器之别', 'Filter 与 Interceptor 的边界', 'Filter（Servlet 规范）：在 DispatcherServlet 之前执行，能处理所有请求（含静态资源、未映射路径），拿不到 Handler 信息，适合编解码、安全、CORS 等底层处理；注册方式 FilterRegistrationBean 或 @WebFilter。HandlerInterceptor（Spring MVC）：在 DispatcherServlet 之后、Controller 前后执行，能拿到 HandlerMethod（哪个 Controller 方法）与模型数据，适合登录检查、权限、业务日志。执行顺序：Filter → DispatcherServlet → preHandle → Controller → postHandle → 渲染 → afterCompletion。要点：Spring Security 整个就是一条 Filter 链；需要业务上下文用拦截器，纯协议层用 Filter。常见坑：Filter 里读 request body 导致 Controller 读不到（流只能读一次，用 ContentCachingRequestWrapper 包装）；拦截器误拦 SSE/文件下载导致响应截断。', '', 'Spring Security', '进阶', 105 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '过滤器与拦截器之别');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'CSRF 防护机制', '令牌校验与 SameSite 缓解', 'CSRF（跨站请求伪造）：用户登录 A 站后访问恶意站，恶意页面携带着 A 站 Cookie 发起请求，服务器误认为是用户本人操作。防御核心：让请求携带"攻击者拿不到"的凭证——CSRF Token。Spring Security 默认开启：服务端生成 token 存会话，页面表单/请求头（X-CSRF-TOKEN）回传，服务端比对，不一致拒绝（403）。要点：纯 JWT + Authorization 头的 API 不用 Cookie 认证，CSRF 天然免疫，可以 csrf.disable()；用 Cookie 存 JWT 则必须保留 CSRF 防护（SameSite=Strict/Lax 也是有效缓解）；GET 不改变状态是设计底线，默认不对 GET 校验。常见坑：前后端分离忘了把 token 传给前端（用 CookieCsrfTokenRepository 让前端读 Cookie 取 token）；开启后文件上传、测试用例 403 一片——Postman 调试记得带 token。', '', 'Spring Security', '进阶', 106 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'CSRF 防护机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'MyBatis 架构与执行流程', 'SqlSession 到 Executor 的完整链路', 'MyBatis 是半自动 ORM：SQL 由开发者掌控，框架负责参数绑定与结果映射。核心组件链路：SqlSessionFactoryBuilder 解析配置构建 SqlSessionFactory（应用级单例）→ 创建 SqlSession（线程不安全，请求级）→ 通过它拿到 Executor → 由 StatementHandler、ParameterHandler、ResultSetHandler 三段协作执行 JDBC → TypeHandler 完成类型转换。一次查询的旅程：接口方法名定位 MappedStatement → 动态 SQL 拼接 → 预编译占位 → 执行 → 逐行映射成对象。与 JPA 全自动不同，MyBatis 灵活可控、便于 DBA 审 SQL，代价是手写量大（MyBatis-Plus 补上了这块）。常见坑：SqlSession 做成单例导致并发错乱；XML 的 namespace 与接口全限定名不一致直接绑定失败。', '', 'MyBatis', '入门', 107 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'MyBatis 架构与执行流程');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '#{} 与 ${} 的区别', '预编译占位与字符串替换之争', '#{} 是 PreparedStatement 的 ? 占位符，参数以预编译方式绑定，安全且能利用数据库执行计划缓存；${} 是纯文本替换，把值原样拼进 SQL。字符串参数用 #{} 自动加引号，${} 不加。原则：能用 #{} 就不用 ${}，用 ${} 拼接用户输入等于敞开 SQL 注入大门。但动态表名、列名、ORDER BY 字段无法用占位符，只能 ${}，此时必须服务端白名单校验合法值。模糊查询写 CONCAT(''%'', #{kw}, ''%'')，不要 ''%${kw}%''。ORDER BY 注入是渗透测试高频打点，务必重视。', '<!-- #{}: 预编译参数, 安全 -->
<select id="findByName" resultType="User">
    SELECT * FROM user WHERE name = #{name}
</select>

<!-- ${}: 文本替换, 仅限白名单场景(动态表名/排序字段) -->
<select id="queryByTable" resultType="User">
    SELECT * FROM ${tableName}
    ORDER BY ${orderColumn} ${orderDir}
</select>

<!-- 模糊查询正确姿势: 用 CONCAT 包 #{} -->
<select id="search" resultType="User">
    SELECT * FROM user
    WHERE name LIKE CONCAT(''%'', #{keyword}, ''%'')
</select>', 'MyBatis', '入门', 108 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '#{} 与 ${} 的区别');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'resultMap 结果映射', '复杂结果集与对象的桥梁', 'resultType 适合列名与属性名一致的简单场景（可开 mapUnderscoreToCamelCase 驼峰自动映射）；列名对不上、多表字段、需要嵌套对象时上 resultMap。核心子标签：id 主键映射（影响缓存与 collection 去重，必配）、result 普通字段、association 一对一、collection 一对多。resultMap 可通过 extends 继承复用，discriminator 实现多态映射。常见坑：多表查询同名列（如两张表都有 id、name）必须起别名，否则互相覆盖；resultType 与 resultMap 二选一不能共存；映射不上不报错，字段静默为 null，排查先开日志看实际列名。', '<resultMap id="userMap" type="com.demo.User">
    <id column="id" property="id"/>
    <result column="user_name" property="userName"/>
    <result column="create_time" property="createTime"/>
    <!-- 一对一: 关联对象 -->
    <association property="dept" javaType="com.demo.Dept">
        <id column="dept_id" property="id"/>
        <result column="dept_name" property="name"/>
    </association>
</resultMap>

<select id="findById" resultMap="userMap">
    SELECT u.id, u.user_name, u.create_time,
           d.id AS dept_id, d.name AS dept_name
    FROM user u JOIN dept d ON u.dept_id = d.id
    WHERE u.id = #{id}
</select>', 'MyBatis', '入门', 109 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'resultMap 结果映射');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '动态 SQL 标签详解', 'if/where/foreach 拼装 SQL', '动态 SQL 是 MyBatis 的灵魂。if + test 按 OGNL 表达式条件拼接；where 智能处理：有子句才插 WHERE 关键字，并剥掉开头多余的 AND/OR；set 对 UPDATE 同理；trim 是它们的底层万能版（prefix/suffixOverrides 自由定制）；foreach 遍历集合拼 IN 或批量 VALUES，注意 collection 属性：List 传 list、数组传 array、@Param 指定名；choose/when/otherwise 实现多选一。test 里字符串判空写 name != null and name != ''''。常见坑：foreach 批量插入的 SQL 长度受 max_allowed_packet 限制，大列表要分批；choose 分支互斥，别指望它拼多条件。', '<select id="search" resultType="User">
    SELECT * FROM user
    <where>
        <if test="name != null and name != ''''">
            AND name LIKE CONCAT(''%'', #{name}, ''%'')
        </if>
        <if test="status != null">
            AND status = #{status}
        </if>
        <if test="ids != null and ids.size() > 0">
            AND id IN
            <foreach collection="ids" item="id"
                     open="(" close=")" separator=",">
                #{id}
            </foreach>
        </if>
    </where>
</select>

<!-- 多选一 -->
<select id="find" resultType="User">
    SELECT * FROM user
    <choose>
        <when test="type == ''vip''">WHERE vip = 1</when>
        <when test="type == ''new''">WHERE create_time > #{since}</when>
        <otherwise>WHERE status = 1</otherwise>
    </choose>
</select>', 'MyBatis', '进阶', 110 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '动态 SQL 标签详解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'MyBatis 一对一查询', 'association 的两种实现方式', '一对一用 association 映射，两条路线：①嵌套结果映射——一次 JOIN，resultMap 里内嵌 association 指定关联对象字段，SQL 次数少，但结果集有主表列冗余；②嵌套查询——association 的 select 属性指向另一条查询语句，结构清晰且可开延迟加载（lazyLoadingEnabled=true + aggressiveLazyLoading=false），代价是 N+1 次查询。选型：数据量小、列表强展示用 JOIN；关联对象多数场景用不到时用嵌套查询 + 懒加载。常见坑：嵌套查询的懒加载需在 SqlSession/事务存活期内访问属性才生效；两条 SQL 的关联列名对不上，关联对象整体为 null。', '<resultMap id="orderMap" type="com.demo.Order">
    <id column="id" property="id"/>
    <result column="amount" property="amount"/>
    <association property="user" javaType="com.demo.User">
        <id column="user_id" property="id"/>
        <result column="user_name" property="name"/>
    </association>
</resultMap>

<select id="findOrder" resultMap="orderMap">
    SELECT o.id, o.amount,
           u.id AS user_id, u.name AS user_name
    FROM orders o
    JOIN user u ON o.user_id = u.id
    WHERE o.id = #{id}
</select>

<!-- 方式二: 嵌套查询(可延迟加载) -->
<resultMap id="orderMap2" type="com.demo.Order">
    <id column="id" property="id"/>
    <association property="user" javaType="com.demo.User"
                 select="com.demo.UserMapper.selectById"
                 column="user_id"/>
</resultMap>', 'MyBatis', '进阶', 111 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'MyBatis 一对一查询');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'MyBatis 一对多查询', 'collection 映射与去重陷阱', '一对多用 collection 标签，ofType 指定集合元素类型。JOIN 方式下主表行随子表膨胀，MyBatis 按 resultMap 里 id 列的值去重后装配集合——所以主表必须映射 id 标签，否则同一主表对象被当成多条，集合数据错乱甚至重复。数据量大时更稳的做法：分步查询（先查主表列表，再按主表 IDs 批量查子表，内存分组装配），避免巨型笛卡尔积结果集。与分页插件联用要当心：PageHelper 只对第一条 SQL 分页，带 collection 的 JOIN 分页会数错行，应先分页查主表再查子表。collection 同样支持 select 嵌套查询与延迟加载。', '<resultMap id="deptMap" type="com.demo.Dept">
    <id column="dept_id" property="id"/>
    <result column="dept_name" property="name"/>
    <collection property="users" ofType="com.demo.User">
        <id column="user_id" property="id"/>
        <result column="user_name" property="name"/>
    </collection>
</resultMap>

<select id="findDept" resultMap="deptMap">
    SELECT d.id AS dept_id, d.name AS dept_name,
           u.id AS user_id, u.name AS user_name
    FROM dept d
    LEFT JOIN user u ON u.dept_id = d.id
    WHERE d.id = #{id}
</select>', 'MyBatis', '进阶', 112 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'MyBatis 一对多查询');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'MyBatis 插件拦截器', '拦截四大对象实现横切增强', 'MyBatis 插件基于 JDK 动态代理，只允许拦截四大对象：Executor（执行器，拦 SQL 执行与缓存）、StatementHandler（语句处理，分页插件在这改写 SQL）、ParameterHandler（参数处理）、ResultSetHandler（结果处理）。实现 Interceptor 接口：@Intercepts + @Signature 声明拦截点（类 + 方法 + 参数签名，Executor.query 有两个重载别漏），intercept 中 invocation.proceed() 放行，前后可读取修改参数；plugin 方法用 Plugin.wrap 包装目标对象。典型应用：分页、慢 SQL 监控、数据权限改写、多租户字段自动追加、敏感数据加解密。常见坑：多个插件嵌套顺序与注册顺序相关；跳过 proceed 直接返回会绕过缓存与后续插件。', '@Intercepts({
    @Signature(type = Executor.class, method = "query",
        args = {MappedStatement.class, Object.class,
                RowBounds.class, ResultHandler.class})
})
public class SqlLogInterceptor implements Interceptor {

    @Override
    public Object intercept(Invocation invocation) throws Throwable {
        MappedStatement ms = (MappedStatement) invocation.getArgs()[0];
        System.out.println("执行语句: " + ms.getId());
        long start = System.currentTimeMillis();
        Object result = invocation.proceed(); // 放行
        long cost = System.currentTimeMillis() - start;
        if (cost > 500) {
            System.out.println("慢SQL告警: " + cost + "ms");
        }
        return result;
    }

    @Override
    public Object plugin(Object target) {
        return Plugin.wrap(target, this);
    }
}', 'MyBatis', '高级', 113 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'MyBatis 插件拦截器');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'PageHelper 分页原理', 'ThreadLocal 驱动的物理分页', 'PageHelper 是 MyBatis 生态最流行的分页插件。原理：startPage(pageNum, pageSize) 把分页参数存进 ThreadLocal → 拦截 Executor.query，发现 ThreadLocal 有分页参数就自动改写成物理分页 SQL（MySQL 拼 LIMIT，其他库走对应方言）→ 同时自动执行一条 count 查询 → 查询结束清理 ThreadLocal。返回结果用 PageInfo 包装可拿到 total、pages、navigatePages 等。常见坑：startPage 后必须紧跟目标查询，中间插入其他查询会被错误分页（ThreadLocal 只生效一次）；count SQL 默认智能优化（去 order by），复杂 SQL 可写 _COUNT 后缀语句定制；深分页（offset 几十万）性能崩塌，改用游标 where id > ? limit n 或延迟关联。', '', 'MyBatis', '进阶', 114 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'PageHelper 分页原理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'MyBatis 一级缓存', 'SqlSession 级缓存的来龙去脉', '一级缓存默认开启，作用域为 SqlSession（可降为 STATEMENT）：同一 SqlSession 内，相同 MappedStatement + 相同参数 + 相同分页的查询第二次直接走缓存，底层就是 Executor 持有的 HashMap（PerpetualCache）。失效时机：执行任意增删改（flushCache 默认 true）、调用 clearCache、SqlSession 关闭、事务提交回滚。设计意图是同一事务内避免重复查询并保持数据自洽。常见认知偏差：Spring 集成后每次 DAO 调用从 SqlSessionTemplate 拿新 SqlSession，跨请求不共享——只有同一事务内一级缓存才生效；它不是分布式缓存，多实例部署别指望它保证数据一致性。', '', 'MyBatis', '进阶', 115 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'MyBatis 一级缓存');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'MyBatis 二级缓存', 'Mapper 命名空间级共享缓存', '二级缓存以 namespace（Mapper）为单位，跨 SqlSession 共享，默认关闭。开启条件：全局 cacheEnabled=true + Mapper XML 加 cache 标签（可配 eviction 策略 LRU/FIFO、flushInterval、size）+ 实体实现 Serializable（默认存对象副本需序列化）。查询顺序：先二级缓存，未命中查一级缓存，再落库；写入时机是事务提交，避免脏数据。致命弱点：多表关联查询分散在不同 namespace，A 表更新只清 A 的缓存，查 B 的关联缓存仍是旧数据——关联查询多的系统建议关闭二级缓存，或改用集中式实现（如 mybatis-redis）并谨慎划分缓存命名空间。', '', 'MyBatis', '进阶', 116 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'MyBatis 二级缓存');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Mapper 接口代理原理', '无实现类如何跑起来的', 'Mapper 接口永远没有实现类：启动时由 MapperFactoryBean/MapperRegistry 用 JDK 动态代理生成代理对象（MapperProxy）。调用接口方法时，代理把「接口全限定名 + 方法名」解析成 MappedStatement 的 id，从 Configuration 查出 SQL 交给 SqlSession 执行，返回值按方法签名适配。这就是为什么接口方法名必须与 XML 的 id 一致、namespace 必须是接口全名；@Select 注解方式同理，只是把 SQL 注册进 MappedStatement。理解这层，就明白 Invalid bound statement (not found) 这类报错的根因。下面的程序用纯 JDK 动态代理复刻这一机制。', 'import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;

// 模拟 MyBatis 的 Mapper 接口: 永远没有实现类
interface UserMapper {
    String selectById(int id);
    int insert(String name);
}

// 模拟 XML 解析后的语句注册表: statementId -> SQL
class SqlRegistry {
    static final Map<String, String> SQL = new HashMap<>();
    static {
        SQL.put("UserMapper.selectById", "SELECT * FROM user WHERE id = ?");
        SQL.put("UserMapper.insert", "INSERT INTO user(name) VALUES (?)");
    }
}

// 模拟 MapperProxy: 拦截接口方法, 转成 SQL 执行
class MapperProxy implements InvocationHandler {
    @Override
    public Object invoke(Object proxy, Method method, Object[] args) {
        String statementId = method.getDeclaringClass().getSimpleName()
                + "." + method.getName();
        String sql = SqlRegistry.SQL.get(statementId);
        if (sql == null) {
            throw new IllegalArgumentException(
                    "Invalid bound statement (not found): " + statementId);
        }
        System.out.println("代理拦截 -> " + statementId);
        System.out.println("绑定参数 -> " + Arrays.toString(args));
        System.out.println("执行SQL  -> " + sql);
        if (method.getReturnType() == int.class) {
            return 1; // 模拟影响行数
        }
        return "模拟查询结果";
    }
}

class Main {
    @SuppressWarnings("unchecked")
    static <T> T getMapper(Class<T> mapperInterface) {
        // 与 MyBatis 相同: JDK 动态代理生成接口实现
        return (T) Proxy.newProxyInstance(
                mapperInterface.getClassLoader(),
                new Class<?>[]{mapperInterface},
                new MapperProxy());
    }

    public static void main(String[] args) {
        UserMapper mapper = getMapper(UserMapper.class);
        System.out.println("返回值: " + mapper.selectById(1));
        System.out.println("影响行数: " + mapper.insert("张三"));
    }
}', 'MyBatis', '高级', 117 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Mapper 接口代理原理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'SqlSession 生命周期', '谁单例谁多例一清二楚', '三个角色各司其职：SqlSessionFactoryBuilder 用完即弃，只负责把 XML/注解配置解析成 SqlSessionFactory；SqlSessionFactory 是应用级单例，线程安全，整个应用共享一个；SqlSession 是工作单元，线程不安全，必须请求级创建、用完关闭，官方推荐 try-with-resources 或交给 Spring 托管。SqlSession 内部持有 Executor 与一级缓存，是 CRUD 的统一入口。Spring 中实际使用的是 SqlSessionTemplate——线程安全的代理，每次方法调用创建新 SqlSession 并与 Spring 事务同步（同一事务内复用同一 SqlSession）。常见坑：手动 openSession 忘记 close 导致连接泄漏；ExecutorType.BATCH 模式必须显式 flushStatements 才真正发送批量。', '', 'MyBatis', '入门', 118 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'SqlSession 生命周期');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'MyBatis 类型处理器', 'Java 与 JDBC 类型的翻译官', 'TypeHandler 负责 Java 类型与 JDBC 类型的双向转换，MyBatis 内置几十种（String、数值、日期、枚举等）。自定义场景高频出现：枚举按业务 code 存库（而非默认的 name 字符串）、JSON 列映射成 Java 对象、字段透明加解密、特殊格式日期。写法：实现 TypeHandler 接口四个方法，或继承 BaseTypeHandler 只处理非空逻辑；用 @MappedTypes 声明处理的 Java 类型，resultMap 的列上也可显式指定 typeHandler。常见坑：只注册了写入侧，查询时 resultMap 未指定导致写入转换、读出却不转换；自定义处理器是单例，内部别放可变成员状态，否则并发串数据。', '', 'MyBatis', '进阶', 119 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'MyBatis 类型处理器');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'MyBatis 批量操作优化', '三种批量姿势与性能对比', '批量写入三条路：①foreach 拼多 VALUES 的单条 INSERT——网络往返最少、速度最快，但 SQL 长度受 max_allowed_packet 限制，万条级要分批；②SqlSession 开 ExecutorType.BATCH 循环 addBatch——JDBC 层批量，MySQL 连接串必须加 rewriteBatchedStatements=true 才会真正合并成多 VALUES，否则形同虚设；③普通循环单条 + 分批事务提交（每 500~1000 条 commit 一次），简单可控。选型：能拼 SQL 用①；SQL 动态复杂用②；与事务边界强耦合用③。常见坑：BATCH 模式拿不到正确的自增主键回填；超大批量事务导致 binlog 暴涨、主从延迟告警；分批大小经验值 500-1000，配合压测调整。', '', 'MyBatis', '进阶', 120 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'MyBatis 批量操作优化');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'MP 基础 CRUD', 'BaseMapper 免 XML 单表操作', 'MyBatis-Plus 的 BaseMapper 内置全套单表 CRUD：insert、deleteById/deleteBatchIds、updateById、selectById/selectBatchIds/selectList/selectPage/selectCount，零 XML。实体注解：@TableName 表名、@TableId(type = IdType.ASSIGN_ID 雪花算法为默认；AUTO 数据库自增）、@TableField 处理映射细节（exist=false 排除非表字段）。Service 层可再继承 IService/ServiceImpl，获得 saveBatch 批量、lambdaQuery 链式查询等能力。重要坑：updateById 默认字段策略 NOT_NULL——null 字段不参与更新，想显式置 null 要用 UpdateWrapper.set 或调整字段策略；开启逻辑删除后 deleteById 实际是 UPDATE。', '@TableName("user")
public class User {
    @TableId(type = IdType.ASSIGN_ID) // 雪花ID, 默认策略
    private Long id;
    private String name;
    private Integer age;
    @TableField(exist = false) // 非数据库字段
    private String extra;
}

public interface UserMapper extends BaseMapper<User> {
}

// 使用: 无需写任何 XML
User u = new User();
u.setName("张三");
u.setAge(18);
userMapper.insert(u);            // ID 自动回填
User one = userMapper.selectById(u.getId());
one.setAge(19);
userMapper.updateById(one);      // null 字段不更新
userMapper.deleteById(u.getId());
List<User> all = userMapper.selectList(null);', 'MyBatis-Plus', '入门', 121 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'MP 基础 CRUD');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'MP 条件构造器', 'Wrapper 链式拼条件', 'Wrapper 家族：QueryWrapper（查询）、UpdateWrapper（更新）、LambdaQueryWrapper/LambdaUpdateWrapper（方法引用版，重构字段名安全，强烈推荐）。常用方法：eq、ne、gt/ge/lt/le、like（默认全模糊 %x%）、in、between、isNull/isNotNull、orderByAsc/Desc、groupBy、select 指定列、last 拼原生尾巴（有注入风险，慎用）。嵌套逻辑用 and(w -> ...) / or(w -> ...) 包出括号。几乎所有条件方法的第一个参数都可传 boolean——false 就不拼该条件，动态组装查询极方便。常见坑：like 左模糊导致索引失效；select 指定列后实体其他字段为 null，拿去更新会清数据；多表联查 Wrapper 力不从心，该写 XML 就写 XML。', 'LambdaQueryWrapper<User> qw = new LambdaQueryWrapper<>();
qw.select(User::getId, User::getName)
  .eq(User::getStatus, 1)
  // 第一个参数为 false 时该条件不拼接
  .like(StringUtils.hasText(keyword), User::getName, keyword)
  .between(minAge != null, User::getAge, 18, 30)
  // 嵌套: AND (vip = 1 OR score > 90)
  .and(w -> w.eq(User::getVip, 1)
             .or()
             .gt(User::getScore, 90))
  .orderByDesc(User::getCreateTime);

List<User> list = userMapper.selectList(qw);

// 更新: 显式把 remark 置为 null
LambdaUpdateWrapper<User> uw = new LambdaUpdateWrapper<>();
uw.eq(User::getId, 1001L)
  .set(User::getStatus, 0)
  .set(User::getRemark, null); // updateById 做不到置 null
userMapper.update(null, uw);', 'MyBatis-Plus', '进阶', 122 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'MP 条件构造器');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'MP 分页插件', '拦截器注册与 IPage 用法', 'MP 分页是物理分页：向 MybatisPlusInterceptor 注册 PaginationInnerInterceptor（指定 DbType 方言）后，selectPage(Page, Wrapper) 自动改写 SQL 加 LIMIT 并执行 count。Page 对象携带 current/size，返回的 IPage 含 records、total、pages。setMaxLimit 限制单页上限防全表拉取。常见坑：没注册拦截器时 selectPage 不分页、静默返回全量（老版本无任何提示）；多个 InnerInterceptor 共存时注意顺序，分页建议放最后；深分页同样是 MySQL LIMIT offset 的性能问题，与插件无关，用游标式分页解决。', '@Configuration
public class MybatisPlusConfig {
    @Bean
    public MybatisPlusInterceptor mybatisPlusInterceptor() {
        MybatisPlusInterceptor interceptor = new MybatisPlusInterceptor();
        PaginationInnerInterceptor page =
                new PaginationInnerInterceptor(DbType.MYSQL);
        page.setMaxLimit(500L); // 单页上限
        interceptor.addInnerInterceptor(page);
        return interceptor;
    }
}

// 调用: 传入 Page 对象即自动分页
Page<User> page = new Page<>(1, 10);
LambdaQueryWrapper<User> qw = new LambdaQueryWrapper<User>()
        .eq(User::getStatus, 1)
        .orderByDesc(User::getId);
Page<User> result = userMapper.selectPage(page, qw);

System.out.println("总条数: " + result.getTotal());
System.out.println("总页数: " + result.getPages());
List<User> records = result.getRecords();', 'MyBatis-Plus', '入门', 123 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'MP 分页插件');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'MP 逻辑删除', '删除变更新，查询自动过滤', '实体字段加 @TableLogic（或全局配置 logic-delete-field），MP 自动改造 SQL：deleteById 变成 UPDATE 置删除标记，所有 select/update 自动追加 deleted = 0 条件。可配 logic-delete-value / logic-not-delete-value 自定义标记值（比如用删除时间戳，缓解唯一索引冲突）。常见坑：手写 XML 的 SQL 不受逻辑删除拦截，要自己加条件；带唯一索引的表逻辑删后再插同值会冲突——方案：唯一索引带上删除标记列，或删除时把标记更新为记录 id；逻辑删除的数据仍在表里占空间，大表需定期归档清理。', '@TableName("user")
public class User {
    @TableId(type = IdType.ASSIGN_ID)
    private Long id;
    private String name;

    @TableLogic // 逻辑删除标记
    private Integer deleted;
}

// userMapper.deleteById(1L)
// 实际执行: UPDATE user SET deleted = 1
//           WHERE id = 1 AND deleted = 0

// userMapper.selectList(null)
// 实际执行: SELECT id, name, deleted FROM user
//           WHERE deleted = 0

// userMapper.selectById(1L)
// 实际执行: SELECT ... WHERE id = 1 AND deleted = 0', 'MyBatis-Plus', '入门', 124 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'MP 逻辑删除');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'MP 自动填充', 'createTime 等字段自动维护', '实现 MetaObjectHandler 的 insertFill/updateFill，MP 在执行 insert/update 前回调，自动给标记了 @TableField(fill = FieldFill.INSERT / INSERT_UPDATE / UPDATE) 的字段填值。典型应用：createTime、updateTime、createBy、tenantId。用 strictInsertFill 按字段名 + 类型精确填充（字段存在且为 null 才填），setFieldValByName 则强制覆盖。常见坑：纯 UpdateWrapper（不带实体）的更新不会触发 updateFill——实体为 null 没有填充载体，需手动 set；填充器里查库拿当前用户注意性能与依赖循环；字段忘加 fill 注解一切白搭。', '@Component
public class MyMetaObjectHandler implements MetaObjectHandler {

    @Override
    public void insertFill(MetaObject metaObject) {
        this.strictInsertFill(metaObject, "createTime",
                LocalDateTime.class, LocalDateTime.now());
        this.strictInsertFill(metaObject, "updateTime",
                LocalDateTime.class, LocalDateTime.now());
    }

    @Override
    public void updateFill(MetaObject metaObject) {
        this.strictUpdateFill(metaObject, "updateTime",
                LocalDateTime.class, LocalDateTime.now());
    }
}

// 实体侧配合注解
@TableField(fill = FieldFill.INSERT)
private LocalDateTime createTime;

@TableField(fill = FieldFill.INSERT_UPDATE)
private LocalDateTime updateTime;', 'MyBatis-Plus', '进阶', 125 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'MP 自动填充');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'MP 乐观锁插件', 'version 版本号防并发覆盖', '注册 OptimisticLockerInnerInterceptor 后，实体加 @Version 字段即启用乐观锁：更新时自动改为 SET version = version + 1 ... WHERE id = ? AND version = 旧值，影响行数为 0 表示数据已被别人改过，更新失败。适用于读多写少、冲突低频场景，避免悲观锁的阻塞开销，典型如库存扣减、状态流转。使用要点：必须先查出实体（带上 version 值）再 updateById，否则没有旧版本值不生效；只对 MP 的 update 方法有效，手写 XML 更新不管。常见坑：更新失败不做重试或提示，静默丢更新；高并发热点行上乐观锁重试风暴，此时应改分段锁或队列串行化。', '', 'MyBatis-Plus', '进阶', 126 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'MP 乐观锁插件');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Java IO 模型对比', 'BIO/NIO/AIO 与多路复用', 'BIO：一连接一线程，线程阻塞在 read 上，连接上万线程就爆，适合连接少且固定的内部系统。NIO：Channel 非阻塞 + Buffer + Selector 多路复用，一个线程轮询成千上万连接的就绪事件，是 Netty 与 Tomcat NIO Connector 的底座。AIO：异步回调式（AsynchronousChannel），Linux 上底层仍多由 epoll 模拟，生态与收益有限，生产少用。关键认知：NIO 的「非阻塞」指 IO 等待不占线程，数据拷贝仍发生；真正省线程的是 Selector 事件复用。下面用纯 JDK NIO 写一个单线程回显服务器，感受事件循环的雏形——这也是 Netty EventLoop 的原型。', 'import java.net.InetSocketAddress;
import java.nio.ByteBuffer;
import java.nio.channels.SelectionKey;
import java.nio.channels.Selector;
import java.nio.channels.ServerSocketChannel;
import java.nio.channels.SocketChannel;
import java.nio.charset.StandardCharsets;
import java.util.Iterator;

class Main {
    public static void main(String[] args) throws Exception {
        ServerSocketChannel server = ServerSocketChannel.open();
        server.bind(new InetSocketAddress(8899));
        server.configureBlocking(false);

        Selector selector = Selector.open();
        server.register(selector, SelectionKey.OP_ACCEPT);
        System.out.println("NIO 回显服务器已启动: 8899");

        // 启动一个客户端线程自测
        new Thread(() -> {
            try {
                SocketChannel client =
                        SocketChannel.open(new InetSocketAddress(8899));
                client.write(ByteBuffer.wrap(
                        "hello nio".getBytes(StandardCharsets.UTF_8)));
                ByteBuffer buf = ByteBuffer.allocate(64);
                client.read(buf);
                buf.flip();
                System.out.println("客户端收到: "
                        + StandardCharsets.UTF_8.decode(buf));
                client.close();
                System.exit(0);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }).start();

        // 单线程事件循环: 一个线程服务所有连接
        ByteBuffer buffer = ByteBuffer.allocate(1024);
        while (true) {
            selector.select();
            Iterator<SelectionKey> it = selector.selectedKeys().iterator();
            while (it.hasNext()) {
                SelectionKey key = it.next();
                it.remove();
                if (key.isAcceptable()) {
                    SocketChannel ch = server.accept();
                    ch.configureBlocking(false);
                    ch.register(selector, SelectionKey.OP_READ);
                    System.out.println("新连接接入");
                } else if (key.isReadable()) {
                    SocketChannel ch = (SocketChannel) key.channel();
                    buffer.clear();
                    int len = ch.read(buffer);
                    if (len == -1) {
                        ch.close();
                        continue;
                    }
                    buffer.flip();
                    ch.write(buffer); // 原样写回
                }
            }
        }
    }
}', 'Java NIO', '入门', 127 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Java IO 模型对比');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Netty 核心组件总览', '一张图看懂 Netty 全家桶', '八大件：EventLoopGroup 线程组（含多个 EventLoop）；EventLoop 单线程事件循环，绑定一个 Selector，终其一生服务注册上来的 Channel；Channel 网络连接抽象；ChannelPipeline 责任链，串起所有 Handler；ChannelHandler 业务处理器（分 Inbound/Outbound）；ByteBuf 增强缓冲区；Bootstrap/ServerBootstrap 客户端/服务端启动引导；ChannelFuture 异步结果句柄。服务端经典结构：bossGroup 只负责 accept，workerGroup 负责读写；连接接入后注册到 worker 中某个 EventLoop，之后该连接所有事件都在这个线程上跑——这决定了「Channel 内操作天然线程安全」。掌握这些名词，Netty 源码就懂了一半。', '', 'Netty', '入门', 128 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Netty 核心组件总览');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'EventLoop 事件循环', '单线程为何反而线程安全', 'EventLoop 的核心循环三件事：select 捕获就绪事件 → 处理 IO（读写交给 pipeline）→ runAllTasks 执行提交进来的任务队列，在一个线程里轮转。一个 Channel 从注册到关闭只绑定一个 EventLoop，因此同一连接上的所有操作串行执行、天然线程安全，Netty 业务代码基本不需要锁。EventLoopGroup 默认线程数 CPU × 2。血泪教训：EventLoop 是稀缺资源，handler 里做 DB 查询、同步 RPC、Thread.sleep 等阻塞操作，会拖垮该线程上所有连接的延迟——耗时业务必须卸载到独立业务线程池。跨线程调用 channel 方法时 Netty 会把任务排入 EventLoop 队列异步执行，行为正确但要留意任务积压。', '', 'Netty', '进阶', 129 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'EventLoop 事件循环');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Pipeline 责任链模式', 'Handler 如何串联执行', 'ChannelPipeline 是双向链表结构的 Handler 链。入站事件（channelRead、channelActive）从头往尾流经 InboundHandler；出站事件（write、flush）从尾往头流经 OutboundHandler。ctx.fireChannelRead 把事件传给下一个 Handler，不调就中断传播——所以自定义 Handler 要么处理要么转发。addLast 的顺序就是执行顺序：解码器在前业务在后；编码器方向相反。异常沿链传播，末端默认只打日志，记得重写 exceptionCaught 兜底。常见坑：无状态 Handler 才能加 @Sharable 多连接共享；每连接 new 的编解码器不能共享；业务 Handler 里 retain 了 ByteBuf 却不 release 造成泄漏。', 'ServerBootstrap b = new ServerBootstrap();
b.group(bossGroup, workerGroup)
 .channel(NioServerSocketChannel.class)
 .childHandler(new ChannelInitializer<SocketChannel>() {
     @Override
     protected void initChannel(SocketChannel ch) {
         ChannelPipeline p = ch.pipeline();
         // 入站顺序: 帧解码 -> 字符串解码 -> 业务
         p.addLast(new LengthFieldBasedFrameDecoder(
                 1024, 0, 4, 0, 4));
         p.addLast(new LengthFieldPrepender(4)); // 出站加头
         p.addLast(new StringDecoder(StandardCharsets.UTF_8));
         p.addLast(new StringEncoder(StandardCharsets.UTF_8));
         p.addLast(new SimpleChannelInboundHandler<String>() {
             @Override
             protected void channelRead0(
                     ChannelHandlerContext ctx, String msg) {
                 ctx.writeAndFlush("echo: " + msg);
             }

             @Override
             public void exceptionCaught(
                     ChannelHandlerContext ctx, Throwable cause) {
                 cause.printStackTrace();
                 ctx.close();
             }
         });
     }
 });', 'Netty', '进阶', 130 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Pipeline 责任链模式');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'ByteBuf 缓冲机制', '读写分离指针与引用计数', 'ByteBuf 全面优于 JDK 的 ByteBuffer：读写指针分离（readerIndex/writerIndex），读写切换免 flip；容量可动态扩容；池化分配器（PooledByteBufAllocator）复用内存，大幅降低 GC 压力；堆外内存避免一次堆内到堆外的拷贝。常用操作：writeInt/readInt 等基础类型读写、markReaderIndex/resetReaderIndex 回滚读位置、slice 零拷贝切片共享底层数组、copy 才是真复制。内存管理基于引用计数（refCnt），与 GC 无关：谁消费谁 release，SimpleChannelInboundHandler 会自动释放，自己缓存 ByteBuf 必须 retain。生产开启 -Dio.netty.leakDetection.level=ADVANCED 抓泄漏。', 'import io.netty.buffer.ByteBuf;
import io.netty.buffer.PooledByteBufAllocator;
import io.netty.buffer.Unpooled;
import java.nio.charset.StandardCharsets;

ByteBuf buf = Unpooled.buffer(16);
buf.writeInt(2024);            // writerIndex 前进 4
buf.writeBytes("netty".getBytes(StandardCharsets.UTF_8));

System.out.println("可读字节: " + buf.readableBytes());
int magic = buf.readInt();     // readerIndex 前进 4
byte[] arr = new byte[buf.readableBytes()];
buf.readBytes(arr);
System.out.println(magic + " " + new String(arr, StandardCharsets.UTF_8));

// 池化 + 引用计数: 用完必须 release
PooledByteBufAllocator alloc = PooledByteBufAllocator.DEFAULT;
ByteBuf pooled = alloc.buffer(128);
try {
    pooled.writeLong(System.currentTimeMillis());
    System.out.println("释放前 refCnt: " + pooled.refCnt());
} finally {
    pooled.release(); // refCnt 归零才真正回收
}', 'Netty', '进阶', 131 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'ByteBuf 缓冲机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Netty 编解码器', '字节流与消息对象的转换层', '网络只认字节流，编解码器在字节与业务消息间转换。解码两大基类：ByteToMessageDecoder——内部维护累积缓冲，每次数据到达循环调 decode，凑齐一条消息就产出，没凑齐保留现场等下次（半包处理就在这里）；MessageToMessageDecoder 做消息到消息的转换（如 String 转对象）。编码对应 MessageToByteEncoder。反序列化选型：JSON 可读性好适合调试，Protobuf 体积小跨语言，Hessian/Kryo 适合 Java 系内部。常见坑：decode 里一旦移动了 readerIndex 就必须产出完整消息，否则数据错乱；解码器不是线程安全的，不能加 @Sharable；编码器执行顺序与解码器相反。', '// 自定义协议: [4字节长度][消息体]
public class MsgDecoder extends ByteToMessageDecoder {
    @Override
    protected void decode(ChannelHandlerContext ctx, ByteBuf in,
                          List<Object> out) {
        if (in.readableBytes() < 4) {
            return; // 长度字段都没凑齐, 等下次数据
        }
        in.markReaderIndex();
        int len = in.readInt();
        if (in.readableBytes() < len) {
            in.resetReaderIndex(); // 半包, 还原现场等更多数据
            return;
        }
        byte[] body = new byte[len];
        in.readBytes(body);
        out.add(new String(body, StandardCharsets.UTF_8));
    }
}

public class MsgEncoder extends MessageToByteEncoder<String> {
    @Override
    protected void encode(ChannelHandlerContext ctx, String msg,
                          ByteBuf out) {
        byte[] body = msg.getBytes(StandardCharsets.UTF_8);
        out.writeInt(body.length);
        out.writeBytes(body);
    }
}', 'Netty', '进阶', 132 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Netty 编解码器');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'TCP 粘包与拆包', '流协议无边界与四种解法', 'TCP 是字节流协议，没有消息边界：发送端 Nagle 算法合并小包（粘包）、接收端缓冲一次读多条或半条（拆包），加上 MSS 分片与读缓冲节奏，应用层拿到的字节流与发送的消息边界完全无关。四种解决方案：①定长消息，简单但浪费带宽；②特殊分隔符（如换行），DelimiterBasedFrameDecoder；③长度字段——协议头携带消息体长度，LengthFieldBasedFrameDecoder 是最通用方案，HTTP 的 Content-Length、Redis 协议本质都是它；④自定义解码器。常见坑：maxFrameLength 不设，恶意大包撑爆内存；lengthAdjustment 处理长度字段是否含头自身的歧义；initialBytesToStrip 决定业务拿到全包还是纯消息体。', '// 协议: [4字节长度][消息体]
// lengthFieldOffset=0  长度字段从第0字节开始
// lengthFieldLength=4  长度字段占4字节
// lengthAdjustment=0   长度字段之后紧跟消息体
// initialBytesToStrip=4 解码时剥掉4字节头, 业务只拿消息体
ChannelPipeline p = ch.pipeline();
p.addLast(new LengthFieldBasedFrameDecoder(
        65536,  // 单包最大长度, 防恶意大包撑爆内存
        0, 4, 0, 4));
p.addLast(new StringDecoder(StandardCharsets.UTF_8));
p.addLast(new StringEncoder(StandardCharsets.UTF_8));
// 发送端: 自动在消息前加4字节长度头
p.addLast(new LengthFieldPrepender(4));

// 分隔符方案(文本协议适用, 如按行切分)
p.addLast(new DelimiterBasedFrameDecoder(
        8192, Delimiters.lineDelimiter()));', 'Netty', '高级', 133 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'TCP 粘包与拆包');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'IdleState 心跳检测', '踢掉半开连接保活长连接', '网络中断电、断网的连接不会发 FIN，成为半开连接，服务端会一直傻等。TCP keepalive 默认 2 小时才探测，太慢，应用层心跳是标配。IdleStateHandler 监控读/写/全部三种空闲，超时产生 IdleStateEvent，在 userEventTriggered 里响应。经典配置：服务端读空闲 60s 无数据判定假死踢连接；客户端写空闲 30s 自动发心跳包。要点：心跳间隔必须小于中间链路（NAT、防火墙、LB）的空闲连接老化时间，常见 5~15 分钟；服务端收到任何数据都算读事件，别只认心跳包；配合断线重连机制使用。常见坑：只发心跳不检测响应超时，假死发现不了。', '// 读空闲60s / 写空闲30s / 总空闲不启用
p.addLast(new IdleStateHandler(
        60, 30, 0, TimeUnit.SECONDS));

p.addLast(new ChannelInboundHandlerAdapter() {
    @Override
    public void userEventTriggered(ChannelHandlerContext ctx,
                                   Object evt) throws Exception {
        if (evt instanceof IdleStateEvent) {
            IdleStateEvent e = (IdleStateEvent) evt;
            if (e.state() == IdleState.READER_IDLE) {
                System.out.println("60s未收到任何数据, 关闭假死连接");
                ctx.close();
            } else if (e.state() == IdleState.WRITER_IDLE) {
                // 客户端: 30s没发数据就发心跳
                ctx.writeAndFlush("PING\n");
            }
        } else {
            super.userEventTriggered(ctx, evt);
        }
    }
});', 'Netty', '进阶', 134 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'IdleState 心跳检测');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Netty 实现 RPC 思路', '自研 RPC 的五层拆解', 'RPC 的本质：像调本地方法一样调远程。用 Netty 实现分五层：①代理层——JDK 动态代理拦截接口调用，封装请求对象（requestId、接口名、方法名、参数类型与值）；②序列化层——JSON/Protobuf/Hessian 可插拔；③协议层——自定义私有协议：魔数 + 版本 + 序列化类型 + requestId + 长度 + body，配合长度字段解码器解决粘包；④传输层——Netty 长连接池复用，心跳保活，断线重连；⑤异步匹配层——requestId 注册到 pending Map，响应回来按 id 找到 Future 完成它，实现异步转同步。再加上注册中心做服务发现，就是 Dubbo 的骨架。自研要补的坑：超时控制、限流熔断、序列化兼容、连接治理，工作量远超想象。', '', 'Netty', '高级', 135 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Netty 实现 RPC 思路');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Netty 零拷贝原理', 'sendfile 与 ByteBuf 的省拷贝哲学', '传统文件发送路径：磁盘 → 内核页缓存 → 用户缓冲区 → Socket 缓冲区 → 网卡，4 次拷贝 + 4 次用户/内核态切换。零拷贝用 sendfile（Linux）让数据在内核态直接从页缓存到 Socket 缓冲，省掉用户态往返；JDK 的 FileChannel.transferTo 就是它的封装，Netty 的 FileRegion 用的正是 transferTo。「Netty 零拷贝」还有另一层含义：CompositeByteBuf 合并多个缓冲不复制数据、slice/duplicate 切片共享底层数组、堆外内存直写 socket 少一次堆内拷贝。下面的程序用 FileChannel.transferTo 与传统读写做对比，体验 JDK 层的零拷贝 API。', 'import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardOpenOption;

class Main {
    public static void main(String[] args) throws IOException {
        Path src = Files.createTempFile("zero-copy-src", ".txt");
        Path dst = Files.createTempFile("zero-copy-dst", ".txt");
        Files.write(src, "Netty 零拷贝演示: transferTo/sendfile"
                .getBytes("UTF-8"));

        try (FileChannel in = FileChannel.open(src);
             FileChannel out = FileChannel.open(
                     dst, StandardOpenOption.WRITE)) {
            long size = in.size();
            long pos = 0;
            // transferTo 底层走 sendfile, 数据不经过用户缓冲区
            while (pos < size) {
                pos += in.transferTo(pos, size - pos, out);
            }
            System.out.println("transferTo 拷贝字节数: " + pos);
        }

        byte[] result = Files.readAllBytes(dst);
        System.out.println("目标文件内容: "
                + new String(result, "UTF-8"));

        // 传统方式对比: 必须显式经过用户态 ByteBuffer
        ByteBuffer buf = ByteBuffer.allocate(64);
        try (FileChannel in = FileChannel.open(src)) {
            int n = in.read(buf);
            System.out.println("传统读入用户缓冲: " + n
                    + " 字节(多一次用户态拷贝)");
        }
        Files.deleteIfExists(src);
        Files.deleteIfExists(dst);
    }
}', 'Netty', '高级', 136 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Netty 零拷贝原理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Netty 线程模型', '主从 Reactor 的正确打开方式', 'Netty 默认主从 Reactor 多线程模型：boss 线程（1 个就够）只负责 accept 新连接，随即注册到 worker 组的某个 EventLoop 上；worker 线程负责后续所有读写与 pipeline 执行。这与单 Reactor 单线程（Redis 6 之前）形成对照。线程数建议：worker 默认 CPU × 2，不要盲目调大——线程多了上下文切换反而降吞吐。业务线程池的用法：IO 相关操作留在 EventLoop，耗时业务提交给独立线程池，回写响应直接 channel.writeAndFlush（线程安全，内部排队回 EventLoop 执行）。常见坑：boss 与 worker 共用一个 Group 在小规模应用可行，高并发务必分离；handler 里 future.get() 等同步等待是事故之源。', '', 'Netty', '进阶', 137 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Netty 线程模型');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Netty 异步回调机制', 'ChannelFuture 与回调式编程', 'Netty 一切 IO 皆异步：connect、writeAndFlush、close 都立即返回 ChannelFuture，结果通过 addListener 异步回调；Future 上可拿 isSuccess、cause、channel。Promise 是可手工完成的 Future，常用来桥接业务异步。同步化手段 sync()/await() 会阻塞当前线程直到完成——只能在非 EventLoop 线程调用，在 EventLoop 里调用直接抛 BlockingOperationException，这是防止「自己等自己」死锁的保护。典型用法：启动时 bind().sync() 等服务就绪，关闭时 closeFuture().sync() 等全部连接关闭。常见坑：listener 回调里做耗时操作照样阻塞 EventLoop；回调内异常默认只打印，要自行捕获兜底。', '', 'Netty', '入门', 138 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Netty 异步回调机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Netty 客户端断线重连', '指数退避的重连策略', '长连接必遇断线：网络抖动、服务端重启、LB 摘流。重连标准套路：channelInactive 回调里感知断线 → 用 EventLoop 的 schedule 提交延迟重连任务（天然在正确线程、不阻塞）→ 重连间隔指数退避（2 的 n 次方秒封顶）防服务端恢复瞬间被重连风暴打死 → 连接成功后重置计数。注意点：重连复用同一个 Bootstrap.connect，新 Channel 会走全新 pipeline 初始化；配合心跳机制才能快速发现「没断但已假死」的连接；应用 shutdown 时取消重连任务，否则退出后还在重连。常见坑：channelInactive 里立即 connect，对端没恢复时疯狂空转。', 'public class ReconnectHandler extends ChannelInboundHandlerAdapter {
    private final Bootstrap bootstrap;
    private int retryCount = 0;

    public ReconnectHandler(Bootstrap bootstrap) {
        this.bootstrap = bootstrap;
    }

    @Override
    public void channelActive(ChannelHandlerContext ctx) {
        retryCount = 0; // 连上即重置计数
        System.out.println("连接成功");
    }

    @Override
    public void channelInactive(ChannelHandlerContext ctx) {
        retryCount++;
        // 指数退避: 2^n 秒, 封顶 60s
        long delay = Math.min((long) Math.pow(2, retryCount), 60);
        System.out.println("连接断开, " + delay + "s 后第 "
                + retryCount + " 次重连");
        ctx.channel().eventLoop().schedule(
                () -> bootstrap.connect("127.0.0.1", 8899),
                delay, TimeUnit.SECONDS);
    }

    @Override
    public void exceptionCaught(ChannelHandlerContext ctx,
                                Throwable cause) {
        ctx.close(); // 异常也走关闭-重连流程
    }
}', 'Netty', '进阶', 139 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Netty 客户端断线重连');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Netty 内存泄漏检测', '引用计数时代的泄漏排查', 'Netty 堆外/池化内存靠引用计数管理，release 遗漏就泄漏，而且不归 GC 管，只能靠 Netty 自带检测。开 JVM 参数 -Dio.netty.leakDetection.level 四档：DISABLE、SIMPLE（默认，1% 采样）、ADVANCED（采样 + 记录访问轨迹）、PARANOID（全量采样，性能损耗大，只在压测用）。检测到泄漏打 ERROR 日志，ADVANCED 以上附带 ByteBuf 的操作轨迹，据此定位未释放点。高发泄漏点：用 ChannelInboundHandlerAdapter 收到 ByteBuf 没 release（SimpleChannelInboundHandler 会自动放）；异常分支提前 return；把 ByteBuf 存起来异步处理忘 retain、用完忘 release。建议：生产 SIMPLE 常开，压测 PARANOID 扫一遍。', '', 'Netty', '高级', 140 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Netty 内存泄漏检测');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Dubbo 架构五大角色', '注册订阅直调的 RPC 体系', 'Dubbo 五大角色：Provider 服务提供方；Consumer 服务消费方；Registry 注册中心（Nacos、ZooKeeper），负责地址注册与订阅；Monitor 监控中心，统计调用次数与耗时；Container 服务运行容器。运行流程：Provider 启动时向 Registry 注册服务地址 → Consumer 启动时订阅并拉取地址列表缓存本地 → 调用时 Consumer 基于本地地址列表负载均衡直连 Provider（注册中心不在调用链路上！）→ 双方异步上报 Monitor。关键认知：注册中心宕机，已缓存地址的存量调用不受影响，只是新订阅与地址变更失效。Dubbo 3 转向应用级服务发现，注册中心元数据压力大幅下降。', '', 'Dubbo', '入门', 141 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Dubbo 架构五大角色');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Dubbo 注册中心原理', 'ZK 临时节点与订阅推送', '以 ZooKeeper 实现为例：Provider 启动在 /dubbo/接口全名/providers 目录下创建临时顺序节点，节点数据是服务 URL（协议、IP、端口、版本、权重等参数）；Consumer 订阅该目录，注册 Watcher 并把地址列表缓存到本地内存，之后按负载均衡选地址直连。Provider 宕机 → 与 ZK 的 Session 断开 → 临时节点自动删除 → ZK 推送变更 → Consumer 剔除该地址，整个过程秒级。路由规则、动态配置放 configurator/routers 节点，同样订阅生效。常见坑：接口多导致 ZK 节点与 Watch 数量爆炸（接口级注册通病，Dubbo 3 应用级注册解决）；网络分区下 ZK（CP）不可用 vs Nacos 可切 AP 的选型差异。', '', 'Dubbo', '进阶', 142 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Dubbo 注册中心原理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Dubbo 负载均衡策略', '四种策略与权重调流', '四种内置策略：random 加权随机（默认），按权重概率分配，新上线机器权重调低可预热；roundrobin 加权轮询，平滑加权实现；leastactive 最少活跃调用数优先，响应慢的机器自动少分流量，适合机器性能不均的集群；consistenthash 一致性哈希，相同参数总落同一台，适合有本地缓存的读场景。配置粒度：服务级、方法级，消费端可覆盖提供端；权重可由提供端声明，也可在注册中心动态调整（无损下线、灰度引流都靠它）。常见坑：节点少时一致性哈希分布倾斜；性能不均集群用轮询会把弱机压垮——上 leastactive 或调权重。', '<!-- 提供端: 声明负载均衡策略与权重 -->
<dubbo:service interface="com.demo.UserService"
               ref="userService"
               loadbalance="leastactive" weight="100"/>

<!-- 消费端: 方法级指定一致性哈希 -->
<dubbo:reference interface="com.demo.OrderService" id="orderService">
    <dubbo:method name="getByUser" loadbalance="consistenthash"/>
</dubbo:reference>

<!-- 注解方式 -->
@DubboService(loadbalance = "random", weight = 120)
public class UserServiceImpl implements UserService {
}

@DubboReference(loadbalance = "leastactive")
private UserService userService;', 'Dubbo', '进阶', 143 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Dubbo 负载均衡策略');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Dubbo 集群容错机制', '失败之后怎么办的六种答案', '集群容错决定调用失败后的策略：failover 失败自动切换其他 Provider 重试（默认，配 retries=2 即最多调 3 次），适合幂等的读操作；failfast 只调一次失败即抛，适合非幂等写操作；failsafe 失败只记日志不抛异常，适合写日志、上报类旁路调用；failback 失败后后台定时重发；forking 同时调多台取最快响应，资源浪费大；broadcast 广播所有机器逐个调用，适合刷新本地缓存类操作。配置 cluster 属性即可，方法级可细化。常见坑：failover 重试在下游过载时放大流量雪上加霜，要配合超时与熔断；非幂等接口误用 failover 造成重复下单——幂等设计是容错策略的前提。', '', 'Dubbo', '进阶', 144 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Dubbo 集群容错机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Dubbo SPI 机制', '比 JDK SPI 更强的扩展体系', 'Dubbo 几乎所有功能（协议、序列化、负载均衡、注册中心）都是扩展点，靠增强版 SPI 加载：配置文件放 META-INF/dubbo/接口全限定名，内容为 key=实现类全名。相比 JDK SPI 的三大增强：①按需加载——getExtension(key) 只实例化要的实现（JDK SPI 一次全建）；②IOC——自动注入其他扩展与 Spring Bean；③AOP——Wrapper 类自动包装增强；④@Adaptive 自适应——运行时根据 URL 里的参数动态决定用哪个实现。这四大件支撑了 Dubbo 的「一切皆可替换」。常见坑：实现类必须有无参构造；自适应方法每个接口只能一个且参数要含 URL；key 冲突后加载顺序不可控。', '// 1. 定义扩展点接口
@SPI("random") // 默认实现
public interface LoadBalance {
    @Adaptive("loadbalance") // 按 URL 中 loadbalance 参数路由
    Invoker select(List<Invoker> invokers, Invocation invocation);
}

// 2. 编写实现
public class MyLoadBalance implements LoadBalance {
    @Override
    public Invoker select(List<Invoker> invokers,
                          Invocation invocation) {
        // 自己的策略: 比如按机器负载选
        return invokers.get(ThreadLocalRandom.current()
                .nextInt(invokers.size()));
    }
}

// 3. 配置文件 META-INF/dubbo/com.demo.LoadBalance, 内容一行:
// mylb=com.demo.MyLoadBalance

// 4. 使用方获取扩展
LoadBalance lb = ExtensionLoader
        .getExtensionLoader(LoadBalance.class)
        .getExtension("mylb");', 'Dubbo', '高级', 145 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Dubbo SPI 机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Dubbo 序列化协议', 'Hessian2/JSON/Protobuf 怎么选', '序列化决定传输的字节长什么样。Dubbo 协议默认 Hessian2：弱跨语言、体积中等、无需预定义 IDL，纯 Java 内部调用省心。可选：JSON/Fastjson2——可读性最好，体积大性能一般，调试排障期好用；Protobuf——体积最小性能高、强跨语言，但要写 proto IDL 且字段演进受编号约束；Kryo/FST——Java 系极致性能，要求类实现 Serializable，跨语言能力弱。注意两个层面别混淆：序列化协议（serialization）与传输协议（dubbo/tri/rest）是独立配置的。选型建议：纯 Java 用 Hessian2/Kryo，跨语言上 Protobuf（或直接用 Triple 协议）。常见坑：Hessian2 对 JDK8 时间类型支持看版本；Kryo 不注册类时体积优势尽失。', '', 'Dubbo', '进阶', 146 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Dubbo 序列化协议');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Dubbo 超时与重试', 'timeout 生效规则与放大风险', 'timeout 在消费端生效（提供端配置仅作为默认建议），默认 1000ms，超时抛 RpcException。优先级：方法级 > 接口级 > 全局级，消费端覆盖提供端。retries 默认 2（连首次共 3 次），只在 failover 容错下生效，failfast 无视它。配置心法：核心链路超时宁短勿长，快速失败 + 熔断保护全链路；长尾慢接口（报表导出）单独放宽；写操作 retries=0。常见坑：超时 + 默认重试 = 下游压力 ×3，下游变慢时重试雪崩——设 retries 前先想下游扛不扛得住；超时后调用结果未知，非幂等写靠重试会重复执行，幂等设计先行。', '<dubbo:consumer timeout="2000" retries="1"/>

<!-- 接口级 -->
<dubbo:reference interface="com.demo.UserService" timeout="3000">
    <!-- 方法级: 精确控制 -->
    <dubbo:method name="queryList" timeout="5000" retries="0"/>
    <dubbo:method name="create" timeout="2000" retries="0"/>
</dubbo:reference>

<!-- 注解方式 -->
@DubboReference(timeout = 3000, retries = 1)
private UserService userService;', 'Dubbo', '入门', 147 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Dubbo 超时与重试');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Dubbo 服务降级 mock', '失败兜底与强制降级的开关', 'mock 配置在消费端，集群调用失败后返回兜底数据，避免异常一路炸到用户。取值：mock="return null" 返回空；mock="return {JSON}" 返回指定对象（如 return {''code'':200}）；mock="fail" 不远程调用直接抛异常（演练用）；也可写实现类（与被调接口同包、类名加 Mock 后缀）返回业务化兜底。配合 Sentinel 等熔断器：熔断器打开期间走 mock。降级原则：非核心链路（推荐、积分、头像）可以降级返回默认值；核心交易链路不允许降级，只能快速失败。常见坑：mock 只作用消费端；Mock 实现类需无参构造；把 mock 当熔断器用而忽略真正的流量防护。', '', 'Dubbo', '进阶', 148 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Dubbo 服务降级 mock');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '微服务框架选型对比', 'Dubbo、Spring Cloud、gRPC 横评', 'Dubbo：RPC 框架，TCP 私有协议 + 二进制序列化，性能高；服务治理（路由、权重、降级、容错）开箱即用；与 Java/Spring 深度绑定；Dubbo 3 拥抱云原生（Triple 协议基于 HTTP/2，可 gRPC 互通）。Spring Cloud：HTTP/REST + JSON，跨语言天然，生态最丰富（Gateway、Config、Stream），学习曲线平缓；Spring Cloud Alibaba 补齐 Nacos/Sentinel 后治理完整。gRPC：HTTP/2 + Protobuf，强契约跨语言、支持流式，浏览器端支持弱。选型：纯 Java 高并发内部调用选 Dubbo；异构语言、对外 API 选 REST/gRPC；很多团队混用——对外 REST 网关，对内 Dubbo。趋势：Service Mesh 把治理能力下沉 Sidecar，框架趋于透明。', '', 'Dubbo', '入门', 149 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '微服务框架选型对比');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Dubbo 服务分组与版本', '灰度与隔离的寻址维度', 'version 与 group 都是服务寻址的一部分：Consumer 指定的 version/group 必须与 Provider 暴露的一致才能调通，否则直接 No provider。版本 version：用于接口不兼容升级——V2 上线期间 V1 继续服务老调用方，逐步切流，比「接口改名」优雅得多。分组 group：用于环境/机房/实现隔离——同一接口部署两套实现（如不同区域、AB 实验），消费端按 group 选择；支持 * 通配订阅所有分组（生产慎用）。配合注册中心路由规则（按标签、按 IP 段）可实现精细灰度。常见坑：以为 version 只是元数据——错了，它是硬寻址条件；多版本共用一张表时数据兼容性自己保证；接口升级尽量向后兼容（只加可选字段），减少版本分裂。', '', 'Dubbo', '进阶', 150 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Dubbo 服务分组与版本');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Dubbo 泛化调用', '没有接口 jar 也能调服务', '泛化调用让消费方不依赖服务接口的 jar 包：声明 GenericService 引用（generic=true），用 $invoke(方法名, 参数类型全限定名数组, 参数值数组) 动态调用；POJO 参数与返回值都用 Map 表示（带 class 字段标识类型）。典型场景：API 网关统一转发任意后端服务、自动化测试平台、流量录制回放、服务 Mock 平台——凡是「不能为每个服务编译依赖」的地方都需要它。常见坑：没有编译期类型检查，参数类型名写错运行期才炸；嵌套对象逐层用 Map 组装繁琐易错；泛化有额外序列化转换开销；两边都泛化时全靠字符串契约，文档与治理要跟上。', '// 消费端: 不需要服务接口 jar
ReferenceConfig<GenericService> reference = new ReferenceConfig<>();
reference.setInterface("com.demo.UserService");
reference.setGeneric("true");
reference.setApplication(new ApplicationConfig("generic-consumer"));
reference.setRegistry(new RegistryConfig("nacos://127.0.0.1:8848"));

GenericService genericService = reference.get();

// 调用 getById(Long id), 返回的 POJO 是 Map
Object result = genericService.$invoke(
        "getById",
        new String[]{"java.lang.Long"},
        new Object[]{1001L});
System.out.println(result);

// 调用 create(User user), POJO 用 Map 传
Map<String, Object> user = new HashMap<>();
user.put("class", "com.demo.User");
user.put("name", "张三");
user.put("age", 18);
genericService.$invoke(
        "create",
        new String[]{"com.demo.User"},
        new Object[]{user});', 'Dubbo', '高级', 151 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Dubbo 泛化调用');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Kafka 核心概念架构', 'Topic/分区/副本/消费组全景', 'Kafka 是分布式日志系统。核心概念：Topic 逻辑主题；Partition 分区，真正的存储与并行单位，每个分区是追加写的有序日志，消息以 Offset 唯一标识；Broker 服务节点，承载若干分区；副本 Replicas 保证高可用，Leader 对外读写、Follower 异步同步；Producer 生产消息（按 key 哈希或轮询选分区）；Consumer Group 消费组，组内成员瓜分分区，一条消息组内只被消费一次，不同组各自独立全量消费；元数据管理老版本靠 ZooKeeper，新版本 KRaft 自管理。高吞吐的来源：顺序写磁盘 + 页缓存 + 零拷贝发送 + 批量压缩。消费进度（offset）由消费者组自行提交管理，这既是灵活性也是丢消息的重灾区。', '', 'Kafka', '入门', 152 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Kafka 核心概念架构');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Kafka 分区与副本', '并行度与高可用的权衡', '分区数是 Topic 最重要的参数：它决定消费并行度上限（组内有效消费者数 ≤ 分区数）、影响单 Topic 吞吐。但分区不是越多越好：每个分区都有文件句柄、内存缓冲与 Leader 选举成本，单集群分区上万后元数据与故障恢复明显变慢。规划经验：按目标吞吐 ÷ 单分区压测吞吐估算，预留 2-3 倍余量；分区只能增不能减，且增加分区会改变 key → 分区的哈希映射，破坏既有顺序语义。副本数通常 3：Leader 处理读写，Follower 同步；Leader 宕机从 ISR 中选举新 Leader。常见坑：分区数与消费实例数不匹配（多出的消费者永远闲置）；为「保险」盲目加副本，写放大与同步开销吃掉吞吐。', '', 'Kafka', '进阶', 153 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Kafka 分区与副本');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Kafka 消费者组机制', 'Rebalance 停消费的那些事', '消费组让一条消息在组内只被一人消费（竞争消费），不同组各自全量消费（发布订阅），一套模型两种语义。分区分配策略：range（按范围，易倾斜）、roundrobin（轮询）、sticky（尽量不动旧分配）、cooperative-sticky（增量 rebalance，不停全组）。Rebalance 触发条件：成员加入/退出、订阅变化、分区数变化；rebalance 期间全组停止消费——频繁 rebalance 是吞吐杀手。保活机制：独立心跳线程按 heartbeat.interval.ms（默认 3s）上报，超过 session.timeout.ms 未心跳被踢；单次处理超过 max.poll.interval.ms（默认 5 分钟）也会被踢。常见坑：消费逻辑太慢导致「踢出-重平衡-再踢出」循环，调大 poll 间隔或减小 max.poll.records；rebalance 后分区易主，未提交的 offset 造成重复消费。', '', 'Kafka', '进阶', 154 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Kafka 消费者组机制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Kafka 消息不丢失', '三段防线与 acks 的真相', '不丢消息要生产、Broker、消费三段都配齐。生产端：acks=all（ISR 全部写入才算成功；acks=1 时 Leader 落盘即返回，Leader 宕机就丢）+ retries 重试 + 开幂等。Broker 端：replication.factor≥3、min.insync.replicas=2（acks=all 的落盘下限）、unclean.leader.election.enable=false（宁可不可用也不让落后副本当 Leader 丢数据）。消费端：enable.auto.commit=false 关闭自动提交，业务处理成功后手动 commitSync——先提交后处理会丢，先处理后提交会重复（配合幂等消化重复）。代价：acks=all + 同步副本让吞吐与延迟变差，核心链路用，日志类链路可放松。常见误区：只配 acks=all 不管 min.insync.replicas，ISR 收缩到 1 时形同虚设。', '# ===== 生产端 =====
acks=all
retries=3
max.in.flight.requests.per.connection=1
enable.idempotence=true

# ===== Broker (server.properties) =====
replication.factor=3
min.insync.replicas=2
unclean.leader.election.enable=false

# ===== 消费端 =====
enable.auto.commit=false
auto.offset.reset=earliest

// 消费端手动提交: 先处理, 后提交
while (true) {
    ConsumerRecords<String, String> records = consumer.poll(Duration.ofMillis(500));
    for (ConsumerRecord<String, String> record : records) {
        process(record); // 业务处理(要幂等)
    }
    consumer.commitSync(); // 全部处理完才提交位点
}', 'Kafka', '高级', 155 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Kafka 消息不丢失');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Kafka 幂等与事务', 'exactly-once 的两块基石', '幂等生产者：enable.idempotence=true，Broker 为每个生产者分配 PID，按（PID, 分区, 序列号）去重——解决单分区、单会话内由重试导致的重复与乱序，代价几乎为零，建议常开。但它管不了跨分区、跨会话（生产者重启 PID 变）。事务：initTransactions 拿事务 ID，beginTransaction/commitTransaction 把跨分区写入 + offset 提交打包成原子操作；消费端配 isolation.level=read_committed 只读已提交消息，组合出「消费 → 处理 → 生产」全链路的 exactly-once（流处理场景标配）。清醒认知：事务只保证 Kafka 内部原子性，下游数据库写入仍需自身幂等；事务有性能开销与超时配置（transaction.timeout.ms 与 Broker 上限联动）；enable.idempotence 是事务的前提。', '', 'Kafka', '高级', 156 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Kafka 幂等与事务');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Kafka 顺序消息', 'key 哈希到固定分区的艺术', 'Kafka 只保证单分区内有序，没有全局顺序。实现业务有序的标准做法：用业务主键（订单 ID、用户 ID）做消息 key，相同 key 哈希到同一分区，天然有序；消费端单分区单线程消费，或按 key 再分发到内存队列——不同 key 并行、同 key 串行。生产端防乱序：未开幂等时 max.in.flight.requests.per.connection=1（重试不超车）；开幂等后可放宽到 5。常见坑：Topic 扩容分区会重排 key → 分区映射，进行中的业务流程消息乱序——分区规划一次到位；消费端开多线程不区分 key 导致同 key 并发处理；为省事用全局单分区保序，吞吐直接锁死——先问业务是否真需要全局有序。', 'Properties props = new Properties();
props.put(ProducerConfig.BOOTSTRAP_SERVERS_CONFIG, "localhost:9092");
props.put(ProducerConfig.KEY_SERIALIZER_CLASS_CONFIG,
        StringSerializer.class.getName());
props.put(ProducerConfig.VALUE_SERIALIZER_CLASS_CONFIG,
        StringSerializer.class.getName());
props.put(ProducerConfig.ACKS_CONFIG, "all");
// 未开幂等时防止重试乱序
props.put(ProducerConfig.MAX_IN_FLIGHT_REQUESTS_PER_CONNECTION, 1);

KafkaProducer<String, String> producer = new KafkaProducer<>(props);
// 同一订单ID总是落到同一分区, 保证该订单的消息有序
for (int i = 1; i <= 5; i++) {
    ProducerRecord<String, String> record = new ProducerRecord<>(
            "order-topic",
            "order-1001",            // key 决定分区
            "状态变更-" + i);
    producer.send(record);
}
producer.flush();
producer.close();', 'Kafka', '进阶', 157 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Kafka 顺序消息');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Kafka 高水位与 ISR', 'HW/LEO 决定你能读到哪', 'LEO（Log End Offset）是每个副本的下一条待写位置；HW（High Watermark）是「已提交」位置线——消费者只能读到 HW 之前的消息。HW 取 ISR 中所有副本 LEO 的最小值：Leader 每批写入后比较各 Follower 同步进度推进 HW。ISR（In-Sync Replicas）是与 Leader 保持同步的副本集合，落后超过 replica.lag.time.max.ms 的被踢出。这套机制保证了：即使 Leader 宕机，新 Leader（从 ISR 选）也必然包含 HW 之前的所有消息——已读到的消息绝不丢。Follower 宕机重启后按 Leader 的 HW 截断本地日志再追赶。由此理解参数组合的意义：acks=all 要求 ISR 全写才返回；min.insync.replicas=2 防止 ISR 只剩 Leader 时假 all；unclean.leader.election=false 杜绝落后副本上位造成已读数据回滚。', '', 'Kafka', '高级', 158 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Kafka 高水位与 ISR');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'RocketMQ 事务消息', '半消息 + 回查保最终一致', '事务消息解决「本地事务成功但消息没发出去 / 消息发了但本地事务回滚」的一致性难题，流程：①Producer 先发 half 半消息（对消费者不可见）→ ②执行本地事务 → ③按结果 commit（消息转可见）或 rollback（丢弃）→ ④若第③步因宕机丢失，Broker 定时回查 Producer，checkLocalTransaction 里根据业务落库记录给出最终结论。这是典型的最终一致性方案，适用订单创建后加积分、发通知等场景。对比本地消息表方案：事务消息把「消息表」外包给了 Broker，业务代码更干净。常见坑：回查逻辑必须实现且幂等（可能回查多次）；半消息回查次数有上限，超上限丢弃；消费端仍是 at-least-once，幂等照旧要做。', 'TransactionMQProducer producer =
        new TransactionMQProducer("tx_group");
producer.setNamesrvAddr("localhost:9876");
producer.setTransactionListener(new TransactionListener() {
    @Override
    public LocalTransactionState executeLocalTransaction(
            Message msg, Object arg) {
        try {
            // 执行本地事务: 创建订单
            orderService.createOrder(msg);
            return LocalTransactionState.COMMIT_MESSAGE;
        } catch (Exception e) {
            return LocalTransactionState.ROLLBACK_MESSAGE;
        }
    }

    @Override
    public LocalTransactionState checkLocalTransaction(
            MessageExt ext) {
        // Broker 回查: 查订单表判断事务到底成没成
        boolean exists = orderService.existsByMsgKey(ext.getKeys());
        return exists ? LocalTransactionState.COMMIT_MESSAGE
                      : LocalTransactionState.ROLLBACK_MESSAGE;
    }
});
producer.start();', 'RocketMQ', '高级', 159 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'RocketMQ 事务消息');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'RabbitMQ 交换机类型', 'direct/topic/fanout 怎么选', '消息流向：Producer → Exchange（按规则路由）→ Queue → Consumer，交换机本身不存消息。四种类型：direct 按 routing key 精确匹配投递，一对一单播；topic 支持模式匹配——* 匹配恰好一段、# 匹配零到多段（如 order.# 能匹配 order.created 和 order.pay.success），事件驱动架构主力；fanout 无视 key 广播到所有绑定队列，性能最好，适合全员通知；headers 按消息头键值匹配，灵活但少用。默认交换机（空串）按队列名直投，简单点对点用它就够。选型：路由规则固定用 direct；按事件类型分流用 topic；广播用 fanout。常见坑：绑定 key 与发送 key 不匹配时消息静默丢弃（可配 alternate-exchange 兜底）；topic 的 # 写太宽收到不相关消息。', '', 'RabbitMQ', '入门', 160 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'RabbitMQ 交换机类型');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'RabbitMQ 死信队列', '消息的太平间与延迟妙用', '消息成为死信的三种途径：消费者 reject/nack 且 requeue=false；消息或队列 TTL 过期；队列达到最大长度被挤出。给业务队列声明 x-dead-letter-exchange（及可选 x-dead-letter-routing-key）参数后，死信自动转发到死信交换机，再按路由进入死信队列——用于人工排查、补偿消费。经典妙用：TTL 队列 + 死信 = 延迟队列：消息先发进一个「没有消费者、带 TTL」的队列，过期后转入真实队列消费，实现延迟任务（注意同队列消息最好同 TTL，混排会头部阻塞；RabbitMQ 延迟插件更省心）。常见坑：队列参数声明后不可修改，改 TTL 要重建队列；消费死信时再次 nack 且 requeue=false 会循环，要限重试次数或告警。', '// 声明死信交换机与死信队列
channel.exchangeDeclare("dlx.exchange", "direct", true);
channel.queueDeclare("dlx.queue", true, false, false, null);
channel.queueBind("dlx.queue", "dlx.exchange", "dlx.key");

// 业务队列: 挂死信交换机 + 30s TTL
Map<String, Object> args = new HashMap<>();
args.put("x-dead-letter-exchange", "dlx.exchange");
args.put("x-dead-letter-routing-key", "dlx.key");
args.put("x-message-ttl", 30000);
channel.queueDeclare("biz.queue", true, false, false, args);
channel.queueBind("biz.queue", "biz.exchange", "biz.key");

// 消费者拒绝且不重新入队 -> 消息进入死信队列
channel.basicNack(deliveryTag, false, false);

// 延迟队列套路: 消息先进无消费者的TTL队列
// 过期后自动转入真实队列被消费, 实现延迟30s处理', 'RabbitMQ', '进阶', 161 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'RabbitMQ 死信队列');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'RabbitMQ 消息确认', '发布确认与手动 ack 双保险', '不丢消息三端确认：①发布端——publisher confirm 机制：channel.confirmSelect 后 Broker 异步回 ack/nack，配 ConfirmListener 失败重发；比事务模式（txSelect，同步阻塞、吞吐暴跌）性能好得多，生产标配；②Broker 持久化——exchange、queue 声明 durable=true + 消息 deliveryMode=2（PERSISTENT），三件套缺一不可；③消费端——关闭自动 ack，业务处理完成后 basicAck；失败 basicNack：requeue=true 重新入队（可能死循环，加重试计数）、false 进死信。常见坑：confirm 回调在独立线程，更新「已发送」状态注意并发与批量确认 multiple 语义；自动 ack 模式拿到消息就删除，宕机即丢；nack 全部 requeue 在消费逻辑有 bug 时形成死循环刷爆 CPU。', '', 'RabbitMQ', '进阶', 162 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'RabbitMQ 消息确认');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '消费幂等性设计', 'at-least-once 下的生存法则', '所有主流 MQ 都是 at-least-once 投递——重复不可避免，幂等是消费端的必修课。四大方案：①去重表/去重缓存——以消息 ID 或业务单号为键，Redis SETNX 或数据库唯一索引，处理前先占位，重复直接返回成功（关键：占位与业务写入要在同一事务，否则极端情况占位成功业务失败）；②数据库唯一约束硬兜底，插入冲突即视为已处理；③状态机校验——只接受合法状态流转（已支付不能再支付），天然幂等；④版本号/时间戳比对，旧消息直接丢弃。示例程序演示方案①：去重存储 + 业务执行一体化，重复消息被拦截且业务只执行一次。', 'import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;

class Main {
    // 模拟去重存储: 生产环境用 Redis SETNX 或数据库唯一索引
    static final Set<String> processedIds = ConcurrentHashMap.newKeySet();
    static final Map<String, String> orders = new ConcurrentHashMap<>();
    static int businessExecuted = 0;

    // 模拟消费者处理一条消息
    static synchronized void consume(String msgId,
                                     String orderId, String status) {
        // 第一步: 尝试占位, 相当于 INSERT 去重表(唯一键 msgId)
        if (!processedIds.add(msgId)) {
            System.out.println("重复消息被拦截: " + msgId);
            return; // 幂等返回, 不再执行业务
        }
        // 第二步: 执行业务(生产环境此处与去重插入同事务)
        orders.put(orderId, status);
        businessExecuted++;
        System.out.println("处理消息 " + msgId
                + " -> 订单 " + orderId + " 状态 " + status);
    }

    public static void main(String[] args) {
        consume("msg-001", "order-1", "已支付");
        consume("msg-001", "order-1", "已支付"); // broker 重投
        consume("msg-002", "order-1", "已发货");
        consume("msg-002", "order-1", "已发货"); // 网络重试

        System.out.println("业务实际执行次数: " + businessExecuted);
        System.out.println("最终订单状态: " + orders);
        if (businessExecuted != 2) {
            throw new AssertionError("幂等失效!");
        }
        System.out.println("幂等校验通过");
    }
}', '消息队列', '高级', 163 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '消费幂等性设计');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '消息积压治理', '先止血再根治的应急手册', '积压 = 生产速率持续大于消费速率。应急三板斧：①临时扩容消费者实例（上限 = 分区数，Kafka 超了也白扩）；②分区不够时「搬家扩容」：新建 N 倍分区的临时 Topic，启一组转发消费者把积压消息搬运过去，下游在新 Topic 上并行消化；③消费端提效——批量拉取 + 批量落库、消费逻辑异步化、关掉非必要校验；实在扛不住，非核心消息评估降级丢弃。监控先行：lag（积压量）指标 + 告警是发现积压的第一道防线。根治方向：慢 SQL 优化、消费逻辑瘦身、生产侧限流削峰、失败消息隔离到重试 Topic 而非原地重试。常见坑：原地疯狂重试失败消息让积压雪上加霜；扩容后忘记缩容。', '', '消息队列', '高级', 164 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '消息积压治理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '消息队列选型对比', 'Kafka/RocketMQ/RabbitMQ 一句话选型', 'Kafka：十万级吞吐王者，日志采集、大数据管道、流处理（Flink/Kafka Streams 生态）首选；功能精简，延迟消息等高级特性弱；延迟毫秒级。RocketMQ：阿里系业务消息专家，事务消息、延迟消息、顺序消息开箱即用，Java 源码友好易二开，金融级场景验证充分；吞吐略逊 Kafka。RabbitMQ：路由最灵活（四种交换机）、延迟低、管理界面友好，适合中小规模复杂路由业务；吞吐万级封顶，Erlang 栈运维门槛高。Pulsar：存算分离、多租户、分层存储，云原生架构新选择。一句话：大数据选 Kafka，业务功能全家桶选 RocketMQ，灵活路由中小规模选 RabbitMQ。', '', '消息队列', '入门', 165 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '消息队列选型对比');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Maven 坐标与仓库', 'GAV 定位与三级仓库查找', 'Maven 用坐标唯一定位构件：groupId（组织/公司域名倒写）、artifactId（模块名）、version 三要素必备，packaging 与 classifier 补充。版本分两类：SNAPSHOT 快照版（可变，带时间戳，开发期用）与 release 正式版（不可变，生产必须用它）。仓库三级查找顺序：本地仓库（~/.m2/repository）→ 私服 → 中央仓库，找到即缓存本地。常见坑：SNAPSHOT 上了生产导致「同一版本不同代码」的灵异问题；本地仓库元数据损坏导致依赖找不到，删目录重下；mvn -U 强制更新快照。exclusion 用于精准切除传递依赖中的刺头。', '<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-web</artifactId>
    <version>3.2.0</version>
</dependency>

<!-- 排除传递依赖中的刺头 -->
<dependency>
    <groupId>com.demo</groupId>
    <artifactId>common-util</artifactId>
    <version>1.0.0</version>
    <exclusions>
        <exclusion>
            <groupId>com.alibaba</groupId>
            <artifactId>fastjson</artifactId>
        </exclusion>
    </exclusions>
</dependency>', 'Maven', '入门', 166 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Maven 坐标与仓库');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Maven 依赖传递', '依赖树是怎么长出来的', 'A 依赖 B、B 依赖 C，则 A 自动拥有 C——compile 与 runtime 范围的依赖会传递，provided、test 与 optional=true 的不传递。整个项目的 classpath 是一棵依赖树，同 groupId+artifactId 多版本共存时按「最短路径优先、同路径先声明优先」仲裁。审查工具：mvn dependency:tree 看最终解析树（-Dverbose 显示被仲裁丢弃的版本）。scope 对传递的影响矩阵：B 是 compile 时 C 原样传递；B 是 runtime 时 C 对 A 降级为 runtime。常见坑：传递依赖版本不可控是冲突与漏洞的根源——BOM（如 spring-boot-dependencies）就是官方给出的版本收敛方案；升级某个直接依赖，其传递依赖整树跟着变，回归测试不能省。', '', 'Maven', '入门', 167 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Maven 依赖传递');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Maven scope 作用域', '六种范围决定打包与传递', '六种 scope：compile（默认）——编译、测试、运行全可用，会传递；provided——编译与测试需要、运行时由容器提供（如 servlet-api、Lombok），不打入包不传递；runtime——编译期不需要、运行时需要（典型 JDBC 驱动），会传递；test——仅测试 classpath（JUnit、Mockito）；system——引用本地文件系统 jar，禁止传递，少用；import——仅用于 dependencyManagement 导入 BOM，不引入任何依赖。对打包的影响：compile/runtime 进 fat jar，provided/test 不进。常见坑：Lombok 忘标 provided 传递污染下游；provided 当 runtime 用导致本地跑得起、独立部署缺类。', '<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-test</artifactId>
    <scope>test</scope>
</dependency>

<dependency>
    <groupId>mysql</groupId>
    <artifactId>mysql-connector-java</artifactId>
    <scope>runtime</scope>
</dependency>

<!-- BOM 导入: 统一版本但不引入依赖 -->
<dependencyManagement>
    <dependencies>
        <dependency>
            <groupId>org.springframework.cloud</groupId>
            <artifactId>spring-cloud-dependencies</artifactId>
            <version>2022.0.0</version>
            <type>pom</type>
            <scope>import</scope>
        </dependency>
    </dependencies>
</dependencyManagement>', 'Maven', '入门', 168 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Maven scope 作用域');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '依赖冲突调解原则', '最短路径、先声明与钉版', '同一构件多个版本进入依赖树时，Maven 仲裁两条规则：①最短路径优先——离根 pom 近的版本赢；②路径等长时，先声明者优先（pom 里写在前面的赢）。规则不满足需求时，dependencyManagement 是终极武器：它钉死的版本优先级最高，且不向子模块引入依赖。标准排障流程：mvn dependency:tree -Dincludes=g:a 定位冲突来源 → exclusion 排除错误来源 或 dependencyManagement 强制统一 → 构建验证。进阶：maven-enforcer-plugin 的 dependencyConvergence 规则让版本冲突在构建期直接报错，把问题挡在 CI。常见坑：父 pom 的 dependencyManagement 会影响所有子模块的传递版本；排除了必需的传递依赖导致运行期 ClassNotFound。', '<!-- 强制统一版本: 无论传递依赖带什么版本, 都用这里的 -->
<dependencyManagement>
    <dependencies>
        <dependency>
            <groupId>com.fasterxml.jackson.core</groupId>
            <artifactId>jackson-databind</artifactId>
            <version>2.15.3</version>
        </dependency>
    </dependencies>
</dependencyManagement>

<!-- enforcer 插件: 版本冲突直接构建失败 -->
<plugin>
    <groupId>org.apache.maven.plugins</groupId>
    <artifactId>maven-enforcer-plugin</artifactId>
    <executions>
        <execution>
            <goals>
                <goal>enforce</goal>
            </goals>
            <configuration>
                <rules>
                    <dependencyConvergence/>
                </rules>
            </configuration>
        </execution>
    </executions>
</plugin>', 'Maven', '进阶', 169 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '依赖冲突调解原则');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Maven 版本统一管理', 'dependencyManagement 与 BOM', 'dependencyManagement 只声明「如果用到这个依赖，就用这个版本」，不实际引入依赖；子模块引用时不写版本号即继承。三种统一姿势：①父子项目——父 pom 集中管理，子模块零版本号；②import BOM——spring-boot-dependencies、spring-cloud-alibaba-dependencies 这类官方版本清单，scope=import 整体导入；③自建公司级 BOM，把内部中间件版本沉淀一处，全公司 import。配合 properties 定义版本变量，一处升级处处生效。常见坑：多个 BOM 间同构件版本「后导入的赢」，import 顺序敏感；dependencyManagement 管不了插件版本（用 pluginManagement）；版本属性命名冲突静默覆盖。', '<properties>
    <mybatis-plus.version>3.5.5</mybatis-plus.version>
</properties>

<dependencyManagement>
    <dependencies>
        <dependency>
            <groupId>com.baomidou</groupId>
            <artifactId>mybatis-plus-boot-starter</artifactId>
            <version>${mybatis-plus.version}</version>
        </dependency>
        <dependency>
            <groupId>org.springframework.boot</groupId>
            <artifactId>spring-boot-dependencies</artifactId>
            <version>3.2.0</version>
            <type>pom</type>
            <scope>import</scope>
        </dependency>
    </dependencies>
</dependencyManagement>

<!-- 子模块引用无需版本号 -->
<dependency>
    <groupId>com.baomidou</groupId>
    <artifactId>mybatis-plus-boot-starter</artifactId>
</dependency>', 'Maven', '进阶', 170 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Maven 版本统一管理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Maven 三大生命周期', 'clean/default/site 与阶段绑定', 'Maven 有三套独立生命周期：clean（pre-clean、clean、post-clean）清理产物；default 核心构建线：validate → initialize → generate-sources → compile → process-classes → generate-test-sources → test-compile → test → prepare-package → package → verify → install → deploy；site 生成项目站点报告。执行规则：运行某阶段会自动执行它之前的所有阶段——mvn package 含编译与测试，mvn install 含打包。每个阶段绑定插件 goal：compile 绑 compiler:compile，test 绑 surefire:test，package 按 packaging 绑 jar/war/spring-boot 插件。install 把构件装进本地仓库供他人依赖，deploy 推到远程私服。自定义插件通过 executions 绑定到指定 phase 插入构建流程。', '', 'Maven', '进阶', 171 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Maven 三大生命周期');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Maven 多模块聚合', '父子工程与 Reactor 构建', '聚合项目父 pom packaging=pom，modules 列出子模块；构建时 Reactor 按模块间依赖拓扑排序（被依赖的先构建）。继承与聚合常一起用：父 pom 下沉 dependencyManagement、pluginManagement、properties，子模块继承。典型划分：common（工具/常量）→ dao → service → web（可部署），单向依赖严禁循环。命令技巧：根目录整体构建；mvn install -pl demo-web -am 只构建 web 及其依赖模块；deploy 后其他团队才能依赖你的模块。常见坑：模块间循环依赖直接构建失败；子模块写死版本号升级痛苦——用 ${revision} 占位符实现 CI Friendly Versions；改了父 pom 没 install/deploy，子模块拉的还是旧父 pom。', '<!-- 父 pom.xml -->
<groupId>com.demo</groupId>
<artifactId>demo-parent</artifactId>
<version>1.0.0</version>
<packaging>pom</packaging>

<modules>
    <module>demo-common</module>
    <module>demo-dao</module>
    <module>demo-service</module>
    <module>demo-web</module>
</modules>

<!-- 子模块 demo-service/pom.xml -->
<parent>
    <groupId>com.demo</groupId>
    <artifactId>demo-parent</artifactId>
    <version>1.0.0</version>
</parent>
<artifactId>demo-service</artifactId>

<dependencies>
    <dependency>
        <groupId>com.demo</groupId>
        <artifactId>demo-dao</artifactId>
        <version>${project.version}</version>
    </dependency>
</dependencies>

<!-- 只构建 web 及其依赖模块 -->
<!-- mvn install -pl demo-web -am -->', 'Maven', '进阶', 172 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Maven 多模块聚合');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Maven 多环境构建', 'profile 与资源过滤', 'profile 封装环境差异：数据库地址、开关、资源。激活方式四种：命令行显式 -P prod（最可靠）；activeByDefault 默认激活；按条件自动激活（JDK 版本、OS、文件存在与否）；settings.xml 全局指定。配合资源过滤：build/resources 开 filtering=true，配置文件里写 @db.url@ 占位符，构建时替换为激活 profile 的属性值。Spring Boot 项目常与 spring.profiles.active 联动（Maven 的 env 注入 yml）。常见坑：filtering 没开占位符原样输出；@ 占位符与 Spring 的 ${} 混用冲突，可改 maven-resources-plugin 的 delimiter；CI 忘了传 -P 打到默认环境——生产构建脚本里显式写死 -P prod。', '<profiles>
    <profile>
        <id>dev</id>
        <activation>
            <activeByDefault>true</activeByDefault>
        </activation>
        <properties>
            <env>dev</env>
            <db.url>jdbc:mysql://localhost:3306/demo</db.url>
        </properties>
    </profile>
    <profile>
        <id>prod</id>
        <properties>
            <env>prod</env>
            <db.url>jdbc:mysql://prod-host:3306/demo</db.url>
        </properties>
    </profile>
</profiles>

<build>
    <resources>
        <resource>
            <directory>src/main/resources</directory>
            <filtering>true</filtering>
        </resource>
    </resources>
</build>

<!-- application.yml 中: url: @db.url@ -->
<!-- 打包: mvn package -P prod -->', 'Maven', '进阶', 173 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Maven 多环境构建');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Maven 私服与镜像', 'Nexus 仓库分类与镜像配置', '私服（Nexus/Artifactory）的价值：代理缓存中央仓库（内网提速 + 离线可用）、托管内部构件、权限与审计。仓库三类：hosted 托管本司包（releases 与 snapshots 分库）；proxy 代理远程仓库；group 聚合前两者对外统一地址。开发者侧：settings.xml 配 mirror 指向 group 地址 + server 配认证；发布侧：pom 的 distributionManagement 指向 hosted 库，mvn deploy 上传。常见坑：mirrorOf=* 把插件仓库也劫持了导致插件下载失败，推荐 central 或 *,!internal-repo；settings.xml（用户级）与 pom 仓库配置冲突时 mirror 优先；SNAPSHOT 与 release 混库导致版本策略混乱。', '<!-- settings.xml -->
<servers>
    <server>
        <id>my-nexus</id>
        <username>deploy</username>
        <password>xxx</password>
    </server>
</servers>

<mirrors>
    <mirror>
        <id>my-nexus</id>
        <mirrorOf>central</mirrorOf>
        <url>http://nexus.internal:8081/repository/maven-public/</url>
    </mirror>
</mirrors>

<!-- pom.xml 发布目标 -->
<distributionManagement>
    <repository>
        <id>my-nexus</id>
        <url>http://nexus.internal:8081/repository/maven-releases/</url>
    </repository>
    <snapshotRepository>
        <id>my-nexus</id>
        <url>http://nexus.internal:8081/repository/maven-snapshots/</url>
    </snapshotRepository>
</distributionManagement>', 'Maven', '进阶', 174 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Maven 私服与镜像');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Maven 常用插件盘点', '构建环节的明星插件', '构建提效必备插件：compiler——编译，source/target/release 版本在这定；surefire——跑单元测试，skipTests、includes 模式；failsafe——跑集成测试（IT 后缀类），与 surefire 分工；spring-boot-maven-plugin——repackage 目标打可执行 fat jar，没它就是瘦 jar 跑不起来；shade——打 uber-jar 并可重定位（relocation）包名防类冲突；assembly——自定义分发包格式（zip/tar 含脚本配置）；dependency——tree/analyze/list 排障三件套；versions——批量升级依赖与插件版本；enforcer——构建规则守门员（版本收敛、JDK 版本）。插件 goal 绑定到生命周期 phase 执行，executions 可多次绑定。常见坑：shade 打包资源文件互相覆盖要配 Transformer；surefire 与 JUnit5 版本不匹配测试静默跳过。', '', 'Maven', '入门', 175 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Maven 常用插件盘点');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'mvn 依赖排障命令', 'dependency:tree 排障三板斧', '依赖问题排查三板斧：①mvn dependency:tree——看最终生效的依赖树，-Dverbose 显示被仲裁丢弃的版本与冲突路径，-Dincludes=com.alibaba:fastjson 精确过滤目标构件的来源链；②mvn dependency:analyze——报告「用了但没声明」（靠传递依赖活着，危险）与「声明了但没用」的依赖；③mvn help:effective-pom——输出继承合并后的最终 pom，父 pom 的配置到底生效没有一看便知。辅助：-X 调试日志看解析细节；-o 离线模式验证本地仓库完整性；dependency:resolve 强制解析。注意：IDE 的 Maven 面板显示与 mvn 命令行偶尔不同步，一切以命令行为准；多模块项目记得在根目录执行或用 -pl 指定模块。', '', 'Maven', '进阶', 176 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'mvn 依赖排障命令');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Gradle 对比 Maven', '声明式 XML 与可编程 DSL', 'Maven：XML 声明式配置，约定优于配置，生命周期模型固定简单，学习曲线平缓，生态与文档成熟；短板是大型多模块项目构建慢（全量执行）、XML 冗长、定制能力弱。Gradle：Groovy/Kotlin DSL 可编程，按需配置（configure-on-demand）、增量构建、构建缓存、守护进程四大加速手段，大项目快数倍；依赖模型更精细（implementation 不暴露 vs api 暴露）；Android 官方构建工具。短板：学习曲线陡、构建脚本可编程也意味着可被写烂、插件生态与 Maven 两套。选型：存量企业项目与强规范团队留在 Maven；新项目、大型多模块、移动端选 Gradle。两者互通：gradle init 可从 pom 生成 Gradle 工程。', '', 'Gradle', '入门', 177 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Gradle 对比 Maven');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Gradle 构建脚本速览', 'build.gradle 核心块拆解', 'build.gradle 四大核心块：plugins 声明插件（java、spring-boot）；repositories 配仓库（mavenCentral、镜像，顺序即优先级）；dependencies 声明依赖——implementation 实现依赖（不暴露给消费者编译 classpath，推荐默认）、api 暴露给下游、compileOnly（≈provided）、testImplementation 测试用；tasks 定制任务。settings.gradle 管理根项目名与模块 include。gradle.properties 配 JVM 内存、并行开关与自定义属性。常用命令：./gradlew build（含测试）、dependencies（依赖树）、run。常见坑：api/implementation 用错——该 api 的用了 implementation 导致下游编译缺类，全用 api 则任何改动触发全链重编译；注解处理器（Lombok）要单独 annotationProcessor 配置。', 'plugins {
    id ''java''
    id ''org.springframework.boot'' version ''3.2.0''
}

repositories {
    mavenCentral()
}

dependencies {
    implementation ''org.springframework.boot:spring-boot-starter-web''
    implementation ''com.baomidou:mybatis-plus-boot-starter:3.5.5''

    // Lombok: 编译期专用
    compileOnly ''org.projectlombok:lombok''
    annotationProcessor ''org.projectlombok:lombok''

    testImplementation ''org.springframework.boot:spring-boot-starter-test''
}

tasks.named(''test'') {
    useJUnitPlatform()
}

// settings.gradle 中声明模块:
// rootProject.name = ''demo''
// include ''app'', ''core''', 'Gradle', '入门', 178 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Gradle 构建脚本速览');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Gradle 增量构建缓存', 'UP-TO-DATE 与缓存键的学问', 'Gradle 快的三大引擎：①增量构建——Task 声明 inputs/outputs，Gradle 比对输入指纹（哈希），没变就 UP-TO-DATE 整体跳过；自定义 Task 必须用 @InputFiles、@OutputDirectory 等注解声明，否则每次全跑；②构建缓存——把 Task 输出按输入哈希存起来，同输入直接取缓存，本地缓存默认开，远程缓存让 CI 与全团队共享，收益巨大；③守护进程——JVM 常驻，省去每次启动与 JIT 预热。进阶：configuration cache 连配置阶段的解析结果都缓存，二次构建配置时间趋零。常见坑：Task 输入声明不全导致「改了代码没重编」；缓存键含 JDK 版本与参数，环境不一致命中不了；缓存异常时 --refresh-dependencies 或清 ~/.gradle/caches 重来。', '', 'Gradle', '进阶', 179 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Gradle 增量构建缓存');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Gradle 多模块项目', 'include 与版本目录新范式', 'settings.gradle 用 include ''app'', ''core'' 声明模块，模块路径冒号分隔（:app:feature）。根 build.gradle 集中管理：allprojects/subprojects 下沉公共配置（新写法推荐 convention 插件或平台 BOM 替代）；模块间依赖 implementation project('':core'')。版本目录（Version Catalog）是官方推荐的现代方案：libs.versions.toml 集中定义版本、库、插件，各模块 libs.xxx 引用，类型安全且 IDE 自动补全——对标 Maven 的 dependencyManagement + BOM。构建加速：configure-on-demand 只配置相关模块；--parallel 并行构建无依赖模块。常见坑：settings.gradle 改了要重新 sync；循环依赖同样禁止；公共逻辑堆在根 build.gradle 的 subprojects 块里会越来越难维护，及时抽 convention 插件。', '', 'Gradle', '进阶', 180 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Gradle 多模块项目');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'JUnit5 注解详解', 'Jupiter 注解全家桶', 'JUnit5（Jupiter）核心注解：@Test 标记测试方法；@BeforeEach/@AfterEach 每用例前后执行；@BeforeAll/@AfterAll 类级一次（默认须 static）；@Disabled 跳过并注明原因；@DisplayName 给类和方法起人话名（报告可读性）；@Tag 打标签分组，CI 按组过滤执行；@Nested 内嵌类组织分组测试；@ExtendWith 挂载扩展（MockitoExtension、SpringExtension）。对比 JUnit4：@RunWith → @ExtendWith、@Ignore → @Disabled、断言消息从第一个参数移到最后一个。常见坑：@BeforeAll 忘加 static 报错（或类上加 @TestInstance(PER_CLASS)）；测试方法写成 private/static 不会执行。', '@DisplayName("用户服务测试")
class UserServiceTest {

    @BeforeAll
    static void initAll() {
        System.out.println("整个类执行一次: 初始化昂贵资源");
    }

    @BeforeEach
    void init() {
        System.out.println("每个用例前: 准备数据");
    }

    @Test
    @DisplayName("正常创建用户")
    void createUser() {
        // 测试逻辑
    }

    @Test
    @Tag("slow")
    @Disabled("接口未实现, 暂时跳过")
    void deleteUser() {
    }

    @AfterEach
    void tearDown() {
        System.out.println("每个用例后: 清理数据");
    }
}', 'JUnit5', '入门', 181 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'JUnit5 注解详解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'JUnit5 断言大全', '硬断言软断言与异常断言', 'Assertions 常用静态方法：assertEquals（期望在前、实际在后，写反了失败信息会误导）、assertTrue/False、assertNull/NotNull、assertSame/assertNotSame（引用相等）、assertArrayEquals。进阶三件套：assertThrows——断言抛指定异常并返回异常对象，可继续断言 message，取代 JUnit4 的 expected 属性；assertAll——软断言组，内部多个断言全部执行、一次性报告所有失败，适合一个对象的多个字段校验；assertTimeout/assertTimeoutPreemptively——超时断言，后者会中断执行线程（有副作用要小心）。消息参数放最后且支持 {} 占位。常见坑：浮点断言不给 delta 精度报错；assertAll 里放有先后依赖的断言没意义；try-catch 手动断言异常是老黄历，用 assertThrows。', '', 'JUnit5', '入门', 182 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'JUnit5 断言大全');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'JUnit5 参数化测试', '一组数据驱动 N 个用例', '@ParameterizedTest 让同一测试方法跑多组数据：@ValueSource 单参数基础类型数组；@CsvSource 逗号分隔多参数（字符串带引号、'''' 表空串）；@MethodSource 静态工厂方法返回 Stream<Arguments>，最灵活可构造任意对象；@EnumSource 枚举值；@NullSource、@EmptySource 补边界。name 属性可用 {0}{1} 占位符定制报告显示。价值：数据即文档，加用例只加一行数据，边界值覆盖成本低。常见坑：@MethodSource 工厂方法默认要 static；CsvSource 自动类型转换失败报参数转换异常；参数化测试与其他用例共享实例状态时数据互相污染。', '@ParameterizedTest(name = "{0} + {1} = {2}")
@CsvSource({
        "1, 1, 2",
        "2, 3, 5",
        "-1, 1, 0",
})
void add(int a, int b, int expected) {
    assertEquals(expected, Calculator.add(a, b));
}

@ParameterizedTest
@MethodSource("userProvider")
void register(User user, boolean valid) {
    assertEquals(valid, validator.check(user));
}

static Stream<Arguments> userProvider() {
    return Stream.of(
            Arguments.of(new User("张三", 20), true),
            Arguments.of(new User("", 20), false),
            Arguments.of(new User("李四", -5), false)
    );
}', 'JUnit5', '进阶', 183 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'JUnit5 参数化测试');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'JUnit5 生命周期与顺序', 'PER_CLASS 与 MethodOrderer', '默认生命周期 PER_METHOD：每个测试方法新建测试类实例，隔离性好、无状态污染，代价是实例化开销；@TestInstance(PER_CLASS) 全类共享一个实例——@BeforeAll/@AfterAll 可以是非 static、可用成员变量做昂贵资源的复用，但要自己在 @BeforeEach 重置可变状态。执行顺序：默认是「确定性但非声明序」的算法，别依赖；需要固定顺序用 @TestMethodOrder(OrderAnnotation.class) + @Order(n)——但依赖顺序的测试是坏味道，真正的解法是测试独立化。并行执行：junit.jupiter.execution.parallel.enabled=true 开启，mode 分 same_thread/concurrent，共享资源（数据库、文件）要注意隔离。常见坑：PER_CLASS 下静态状态跨用例泄漏；并行跑共享 H2 内存库互相踩踏。', '', 'JUnit5', '进阶', 184 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'JUnit5 生命周期与顺序');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Mockito mock 打桩', 'when/thenReturn 造假艺术', 'mock() 生成假对象：所有方法默认返回零值（null/0/false）。when(mock.方法(参数)).thenReturn(值) 打桩规定「这样调就返回这个」；thenThrow 模拟异常；doReturn...when 语法用于打桩会触发真实调用风险的场景；void 方法用 doNothing/doThrow。注解式：@ExtendWith(MockitoExtension.class) + @Mock 声明假对象 + @InjectMocks 自动把 mock 注入被测对象字段。默认 strict stubs 严格模式：打了桩没被调用会报 UnnecessaryStubbingException——帮你删掉无用桩。常见坑：mock 的是协作者（Mapper、Client、MQ），被测对象本身用真实实现；final 类/静态方法需要 inline mock maker（Mockito 5 默认支持）；对简单值对象 mock 是过度设计。', '@ExtendWith(MockitoExtension.class)
class OrderServiceTest {

    @Mock
    UserMapper userMapper;       // 协作者: 打桩

    @Mock
    PaymentClient paymentClient;

    @InjectMocks
    OrderService orderService;   // 被测对象: 注入 mock

    @Test
    void createOrder_success() {
        User user = new User("张三", 20);
        when(userMapper.selectById(1L)).thenReturn(user);
        when(paymentClient.pay(any(BigDecimal.class)))
                .thenReturn(new PayResult(true, "交易号123"));

        Order order = orderService.create(1L, new BigDecimal("99.5"));

        assertEquals("交易号123", order.getTradeNo());
    }

    @Test
    void createOrder_userNotFound() {
        when(userMapper.selectById(99L)).thenReturn(null);
        assertThrows(BizException.class,
                () -> orderService.create(99L, BigDecimal.TEN));
    }
}', 'Mockito', '入门', 185 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Mockito mock 打桩');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Mockito 行为验证', 'verify 验证交互而非状态', '有返回值的方法断言结果，void/副作用的方法断言行为——verify 就是干这个的：verify(mock).method(args) 至少一次；times(n) 精确次数；never() 从未调用；atLeastOnce()/atMost(n) 范围。InOrder 验证多个交互的先后顺序；verifyNoMoreInteractions 检查没有意料外的调用；verifyNoInteractions 断言全程零交互。验证失败时 Mockito 会打印实际发生的交互列表，排障友好。常见坑：过度 verify——把每个内部调用都验证一遍，测试与实现细节死死耦合，重构即红；verify 传参与打桩参数不匹配时验证失败；verify 验证不了 private 方法与构造器（也不该验证）。', '', 'Mockito', '进阶', 186 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Mockito 行为验证');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Mockito 参数匹配器', 'any/eq/argThat 与混用铁律', '匹配器让打桩与验证更灵活：any() 任意对象、anyString()/anyInt() 按类型、eq(x) 精确等于、isNull()/notNull()、argThat(lambda) 自定义断言逻辑——lambda 返回 boolean，复杂条件都往里装。需要抓取实参做深度断言时用 ArgumentCaptor：captor.capture() 当匹配器用，验证后 getValue()/getAllValues() 取出真值逐字段断言。铁律：同一个调用里匹配器与裸值不能混用，要么全用匹配器（精确值用 eq 包），要么全裸值，否则 InvalidUseOfMatchersException。常见坑：any() 不匹配 null（2.x 起），匹配 null 用 isNull() 或 nullable()；argThat 对 null 入参也会执行，lambda 里先判空。', '@Test
void captorDemo() {
    orderService.createWithLog(new CreateCmd("张三", 2));

    // 抓出真实传参细细断言
    ArgumentCaptor<Order> captor = ArgumentCaptor.forClass(Order.class);
    verify(orderMapper).insert(captor.capture());

    Order saved = captor.getValue();
    assertEquals("张三", saved.getUserName());
    assertEquals(2, saved.getQuantity());
    assertNotNull(saved.getOrderNo());
}

@Test
void argThatDemo() {
    when(orderMapper.selectList(argThat(list ->
            list != null && !list.isEmpty())))
        .thenReturn(Collections.singletonList(new Order()));

    // 混合匹配: 全部用匹配器, 精确值用 eq 包
    verify(alarmClient).notify(eq("管理员"), anyString());
}', 'Mockito', '进阶', 187 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Mockito 参数匹配器');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '集成测试实战', 'SpringBootTest 全容器测试', '@SpringBootTest 启动完整应用上下文（含内嵌容器可配随机端口），测真实 Bean 装配、AOP、事务、数据库的集成链路。关键搭档：properties 属性覆盖配置（指向测试库）；@ActiveProfiles 激活测试环境；@Transactional 标注在测试类上让每个用例跑完自动回滚——数据库保持干净、用例互不污染；@Sql 执行准备/清理脚本。上下文缓存机制：配置签名相同的测试类共享 ApplicationContext，大幅提升套件速度，频繁改 properties 会不断重建上下文变慢。常见坑：在集成测试里把被测链路本身的 Bean mock 掉，集成测试名存实亡；H2 与生产 MySQL 方言差异（分页、函数、类型）导致测试通过线上炸——关键 SQL 用 TestContainers 真实库验证。', '@SpringBootTest(properties = {
        "spring.datasource.url=jdbc:h2:mem:testdb",
        "spring.profiles.active=test"
})
@Transactional  // 每个用例回滚, 互不污染
class UserServiceIntegrationTest {

    @Autowired
    UserService userService;

    @Autowired
    UserMapper userMapper;

    @Test
    void register_and_query() {
        Long id = userService.register("张三", "13800000000");

        User db = userMapper.selectById(id);
        assertNotNull(db);
        assertEquals("张三", db.getName());
    }

    @Test
    @Sql("/sql/init-user.sql")  // 用例前执行脚本
    void duplicate_phone_rejected() {
        assertThrows(BizException.class,
                () -> userService.register("李四", "13800000000"));
    }
}', 'Spring Test', '进阶', 188 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '集成测试实战');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'MockMvc 接口测试', '不起服务器测 MVC 全链路', 'MockMvc 不启动真实 HTTP 服务器，直接对 DispatcherServlet 发模拟请求，毫秒级速度测 Controller 全链路：参数绑定、JSR303 校验、全局异常处理、消息转换、返回 JSON。两种搭法：standaloneSetup(Controller)——只装配单个控制器，轻量、不启 Spring 上下文，纯测 Web 层逻辑；webAppContextSetup + @SpringBootTest + @AutoConfigureMockMvc——走完整容器，连 Service 一起测。断言家族：status() 状态码、jsonPath() 校验 JSON 字段、content() 原始内容、header()。print() 打印请求响应排障。常见坑：jsonPath 基于 Jayway JsonPath 语法；中文断言乱码给请求加 characterEncoding；安全接口配 spring-security-test 的 @WithMockUser。', '@SpringBootTest
@AutoConfigureMockMvc
class UserControllerTest {

    @Autowired
    MockMvc mockMvc;

    @Test
    void getUser_ok() throws Exception {
        mockMvc.perform(get("/api/user/1"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.code").value(0))
                .andExpect(jsonPath("$.data.name").value("张三"))
                .andDo(print());
    }

    @Test
    void createUser_badRequest() throws Exception {
        mockMvc.perform(post("/api/user")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"name\":\"\"}"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.msg")
                        .value(containsString("姓名")));
    }
}', 'Spring Test', '进阶', 189 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'MockMvc 接口测试');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '容器化集成测试', 'Docker 起真实中间件做测试', 'TestContainers 在测试中用 Docker 起一次性真实中间件（MySQL、Redis、Kafka、ES），用完即毁，彻底消灭 H2 与生产库的方言差异——「测试通过 = 线上能跑」的可信度质变。用法：@Testcontainers 注解类 + @Container 注解容器字段；Spring Boot 3.1+ 的 @ServiceConnection 自动把容器连接信息注入数据源，零配置。容器可定制：withInitScript 初始化 SQL、withEnv 环境变量、withExposedPorts。常见坑：首次运行拉镜像慢——预拉取或固定版本号（别用 latest）；每用例重启容器太慢，用 static 容器类级共享（注意数据隔离）；Ryuk 收割者自动清理，CI 环境别禁用；Docker 不可用的环境要有降级方案。', '@Testcontainers
@SpringBootTest
class MysqlIntegrationTest {

    @Container
    @ServiceConnection  // Boot 3.1+: 自动配置数据源, 无需手写 url
    static MySQLContainer<?> mysql =
            new MySQLContainer<>(DockerImageName.parse("mysql:8.0.33"))
                    .withDatabaseName("demo")
                    .withInitScript("schema.sql");

    @Autowired
    UserMapper userMapper;

    @Test
    void realMysqlCrud() {
        User u = new User();
        u.setName("张三");
        userMapper.insert(u);
        assertNotNull(userMapper.selectById(u.getId()));
    }
}', 'TestContainers', '高级', 190 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '容器化集成测试');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Lombok 编译期原理', 'AST 织入而非运行时魔法', 'Lombok 不是运行期代理，是编译期代码生成：通过 JSR 269 注解处理机制挂载到 javac，直接操作编译器的 AST（抽象语法树）——@Data 在编译时把 getter/setter/equals/hashCode/toString 的语法树节点织入类中，最终 class 文件里是真真实实的方法，零运行时开销。由此解释两个经典现象：IDE 必须装插件（新版 IDEA 内置）否则满屏报红但命令行编译完全正常——IDE 的语法分析与 javac 的 AST 处理是两回事；Lombok 与依赖「先编译出方法」的工具（老版本 MapStruct）存在注解处理顺序问题，需要 annotationProcessorPaths 显式排序。delombok 工具可把注解展开成纯 Java 源码，便于审计与迁移。Java record 普及后，@Value 的场景正被官方特性蚕食。', '', 'Lombok', '高级', 191 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Lombok 编译期原理');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Lombok 常用注解', 'Data/Value 与构造器注解', '字段行为三件套：@Getter/@Setter（可加在类或字段上，AccessLevel 控制可见性）、@ToString（exclude 排除字段）、@EqualsAndHashCode（of 指定字段、callSuper 处理继承）。构造器三兄弟：@NoArgsConstructor、@AllArgsConstructor、@RequiredArgsConstructor（final 与 @NonNull 字段进构造）。@Data 五合一：Getter+Setter+ToString+EqualsAndHashCode+RequiredArgsConstructor；@Value 是不可变版：全字段 private final + 全参构造。高频坑：@Data 标 JPA 实体——toString/equals 触发懒加载字段导致意外 SQL 甚至栈溢出，实体只用 @Getter@Setter；继承体系 @EqualsAndHashCode 默认不含父类字段，要 callSuper=true；字段一旦加 final，Jackson/JPA 的无参构造需求就炸了——显式补 @NoArgsConstructor。', '', 'Lombok', '入门', 192 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Lombok 常用注解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Lombok 建造者模式', 'Builder/Default/Singular 三件套', '@Builder 生成建造者：Builder 内部类 + builder() 静态入口 + 链式 setter + build()，字段多、可选参数多的对象构造比 telescoping 构造器清晰百倍。@Builder.Default 给字段默认值——没有这个注解，builder 未设置的字段是 null/0，会绕过字段初始化器，是最高频的坑；@Singular 让集合字段支持逐个添加（tag("a").tag("b")，Lombok 自动处理单复数命名）；@Builder(toBuilder=true) 生成 toBuilder()，从已有对象复制修改；类继承场景用 @SuperBuilder（父子类都要标）。常见坑：@Builder + @Data 组合没有无参构造，Jackson 反序列化直接失败——补 @NoArgsConstructor + @AllArgsConstructor；Default 与 Singular 别同时用于一个字段。', '@Builder(toBuilder = true)
@NoArgsConstructor
@AllArgsConstructor
@Data
public class QueryRequest {
    private String keyword;

    @Builder.Default
    private Integer page = 1;

    @Builder.Default
    private Integer size = 10;

    @Singular("tag")  // tag("a").tag("b") 逐个加
    private List<String> tags;
}

// 使用
QueryRequest req = QueryRequest.builder()
        .keyword("java")
        .tag("后端")
        .tag("面试")
        .build();

// 基于旧对象微调
QueryRequest page2 = req.toBuilder().page(2).build();', 'Lombok', '进阶', 193 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Lombok 建造者模式');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Lombok 日志注解', '一行注解替代 logger 样板', '@Slf4j 在编译期注入 private static final org.slf4j.Logger log = LoggerFactory.getLogger(当前类.class)，一行注解替代七行样板，类改名自动跟随。同族：@Log4j2、@CommonsLog、@JBossLog、@Flogger、@CustomLog（自定义）。可配 topic 参数指定 logger 名（如审计日志独立通道）：@Slf4j(topic = "audit")。配合 SLF4J 参数化日志 log.info("用户{}登录", name)，避免字符串拼接的无谓开销。常见坑：log 是 static 字段不被继承——子类用父类的 log，打印的类名是父类，排障时日志来源误导；在 lombok.config 里可统一改日志字段名与类型，团队协作先对齐；生产环境 debug 日志用参数化后基本不需要 isDebugEnabled 判断。', '', 'Lombok', '入门', 194 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Lombok 日志注解');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Hutool 工具集精选', '国产工具库百宝箱', 'Hutool 一个依赖覆盖 Java 开发 80% 的工具需求：StrUtil 字符串判空与格式化、CollUtil/MapUtil 集合、DateUtil 日期解析与差值、JSONUtil JSON 处理、HttpUtil 一行发 HTTP、BeanUtil 对象拷贝、IdUtil 雪花 ID 与 UUID、SecureUtil 摘要与 AES、FileUtil 文件操作、ExcelUtil 封装 POI 导入导出、CaptchaUtil 图形验证码。模块化设计，可以只引 hutool-core。常见坑：大而全意味着任何升级都要回归测试面广，稳定后钉版本；BeanUtil.copyProperties 默认行为与 Spring 的不同（可配忽略 null、驼峰转换），与 MapStruct 混用时注意选型统一；SecureUtil 的默认算法与模式要过一遍安全合规；日期处理在 JDK8+ 优先 java.time，Hutool 适合兼容老代码。', '// 字符串与判空
if (StrUtil.isBlank(name)) {
    throw new BizException("姓名不能为空");
}
String msg = StrUtil.format("用户{}登录于{}", name, DateUtil.now());

// 日期
DateTime date = DateUtil.parse("2024-01-01 12:00:00");
long days = DateUtil.between(date, DateUtil.date(), DateUnit.DAY);

// Bean 拷贝
UserDto dto = BeanUtil.copyProperties(user, UserDto.class);

// HTTP 请求
String body = HttpUtil.createGet("https://api.demo.com")
        .timeout(3000)
        .execute()
        .body();

// 雪花ID与AES
long id = IdUtil.getSnowflakeNextId();
String enc = SecureUtil.aes(key.getBytes()).encryptHex("秘密");', 'Hutool', '入门', 195 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Hutool 工具集精选');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Jackson 序列化定制', '注解与全局定制双管齐下', 'Jackson 是 Spring Boot 默认 JSON 处理器。字段级注解：@JsonProperty 改序列化名、@JsonIgnore 忽略字段（密码绝不外传）、@JsonFormat 日期格式与时区、@JsonInclude(NON_NULL) 空字段不输出、@JsonSerialize(using=XxxSerializer.class) 完全自定义。全局定制：ObjectMapper 注册 JavaTimeModule（JSR310 时间类型必需，Boot 自动配）、PropertyNamingStrategy.SNAKE_CASE 全局下划线。经典实战：Long 型 ID 超 2^53 后前端 JS 精度丢失——@JsonSerialize(using = ToStringSerializer.class) 转字符串，线上事故高发点。常见坑：LocalDateTime 序列化成数组是缺 jsr310 模块；双向关联循环引用栈溢出，用 @JsonIgnoreProperties 或 DTO 隔离。', 'public class UserVO {

    @JsonProperty("user_name")
    private String name;

    @JsonIgnore
    private String password;

    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss", timezone = "GMT+8")
    private LocalDateTime createTime;

    // Long 转字符串, 防 JS 精度丢失
    @JsonSerialize(using = ToStringSerializer.class)
    private Long id;

    @JsonInclude(JsonInclude.Include.NON_NULL)
    private String remark;
}

// 全局配置: 统一日期格式与命名策略
@Configuration
public class JacksonConfig {
    @Bean
    public Jackson2ObjectMapperBuilderCustomizer customizer() {
        return builder -> builder
                .serializers(new LocalDateTimeSerializer(
                        DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss")))
                .propertyNamingStrategy(
                        PropertyNamingStrategies.SNAKE_CASE);
    }
}', 'Jackson', '进阶', 196 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Jackson 序列化定制');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Jackson 反序列化坑', '无参构造/未知字段/泛型三坑', '反序列化高频坑：①缺无参构造 → InvalidDefinitionException：加无参构造，或 @JsonCreator + @JsonProperty 标注构造参数，Lombok 的 @Builder 类必须补 @AllArgsConstructor + @NoArgsConstructor；②遇到未知字段报错：关闭 FAIL_ON_UNKNOWN_PROPERTIES（Boot 默认已关），对外 API 必须容忍下游加字段；③泛型丢失：readValue(json, List.class) 的元素全变 LinkedHashMap——用 new TypeReference<List<User>>() {} 保留泛型；④单值与数组：下游有时给对象有时给数组，开 ACCEPT_SINGLE_VALUE_AS_ARRAY 兼容；⑤多态反序列化安全：@JsonTypeInfo 按类名实例化有反序列化漏洞风险（fastjson 的教训），务必白名单（@JsonSubTypes 显式枚举）；⑥大数字：超 Long 精度用 BigInteger/BigDecimal 接收。', '', 'Jackson', '进阶', 197 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Jackson 反序列化坑');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'MapStruct 高效映射', '编译期生成映射代码', '对象转换别再用反射（BeanUtils.copyProperties 慢且静默丢字段）：MapStruct 在编译期生成映射实现类，纯 getter/setter 直赋值，性能与手写无异，字段不匹配编译期就报错。基础：接口 + @Mapper，同名字段自动映射，差异字段 @Mapping(source, target)，集合映射自动生成循环。进阶：uses 引用其他 Mapper 复用；@MappingTarget 更新已有对象而非新建；@Named + qualifiedByName 复用自定义转换方法；嵌套属性 "address.city" 直达。与 Spring 集成 componentModel = "spring" 变 Bean 注入。常见坑：字段名不一致时默认静默为 null——配 unmappedTargetPolicy = ReportingPolicy.ERROR 让编译器揪出来；与 Lombok 共存要在 pom 的 annotationProcessorPaths 里让 Lombok 先处理；IDE 要开启 Annotation Processing 才看得到生成类。', '@Mapper(componentModel = "spring",
        unmappedTargetPolicy = ReportingPolicy.ERROR)
public interface UserConverter {

    @Mapping(source = "userName", target = "name")
    @Mapping(source = "createTime", target = "createTime",
             dateFormat = "yyyy-MM-dd HH:mm:ss")
    UserVO toVO(User user);

    List<UserVO> toVOList(List<User> users);

    @Mapping(target = "id", ignore = true)
    User toEntity(UserDTO dto);

    // 更新已有对象而非新建
    void updateEntity(UserDTO dto, @MappingTarget User entity);
}

// 编译期生成实现(大致):
// UserVO vo = new UserVO();
// vo.setName(user.getUserName());
// vo.setCreateTime(format(user.getCreateTime()));
// ... 纯 getter/setter 直赋值, 零反射', 'MapStruct', '进阶', 198 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'MapStruct 高效映射');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Dockerfile 分层构建', '层缓存优先的编写规范', '镜像由只读层叠加，每条指令产生一层，层内容寻址可复用。黄金法则：变化频率低的层放前面——先 COPY pom.xml 下载依赖（pom 不变这层永久命中缓存），再 COPY 源码编译；合并 RUN 指令（&& 连接）减少层数与镜像体积；.dockerignore 排除 target、.git、日志，减小构建上下文。Java 基础镜像选 eclipse-temurin:17-jre（只含运行环境），别用 full JDK。运行姿态：非 root 用户运行；ENTRYPOINT 用 exec 数组形式让 java 成为 PID 1 正确接收 SIGTERM。常见坑：ADD 会解压 tar 与拉远程文件，普通拷贝用 COPY 语义明确；基础镜像用 latest 标签，重建不可复现；COPY 整个目录把无用文件全打进镜像。', 'FROM eclipse-temurin:17-jre

WORKDIR /app

# 先拷 jar, 这层缓存最稳
COPY target/app.jar app.jar

# 非 root 运行
RUN useradd -r appuser && chown -R appuser /app
USER appuser

EXPOSE 8080

# exec 数组形式: java 是 PID 1, 能收到 SIGTERM 优雅停机
ENTRYPOINT ["java", \
    "-XX:MaxRAMPercentage=75.0", \
    "-jar", "app.jar"]', 'Docker', '入门', 199 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Dockerfile 分层构建');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '多阶段构建镜像', '构建与运行环境分离瘦身', '多阶段构建（multi-stage）把构建环境与运行环境分离：第一阶段 FROM maven 镜像编译打包（源码、Maven、本地仓库只存在于这一阶段）；第二阶段 FROM jre 镜像，COPY --from=build 只拿 jar 产物。最终镜像不含构建工具链，从近 1GB 瘦到 200MB 级，攻击面同步缩小。每个 FROM 开启新阶段，AS 命名后可被引用。进阶瘦身：jlink 按需裁剪 JRE 模块（可小至 50MB）；distroless 基础镜像（无 shell 无包管理器，安全性极致但排障需用 debug 变体）。常见坑：--from 引用阶段名写错；构建阶段缓存没做好（先 COPY pom 再 COPY src）；为排障进容器发现 distroless 没 shell，提前准备 debug 镜像。', '# ---- 构建阶段 ----
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /build

# 依赖层缓存: pom 不变就不重新下载
COPY pom.xml .
RUN mvn dependency:go-offline -q

COPY src ./src
RUN mvn package -DskipTests -q

# ---- 运行阶段 ----
FROM eclipse-temurin:17-jre-jammy
WORKDIR /app
COPY --from=build /build/target/app.jar app.jar

RUN useradd -r appuser
USER appuser
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]', 'Docker', '进阶', 200 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '多阶段构建镜像');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'JVM 容器内存感知', 'MaxRAMPercentage 与 OOMKilled', '老版本 JDK（8u131 之前）在容器里读的是宿主机内存——容器限 512MB，JVM 却按宿主机 32GB 的 1/4 分堆，超出 cgroup 限制被 OOMKilled，死得无声无息。现代 JDK（8u191+/11+）容器感知默认开启（UseContainerSupport）：-XX:MaxRAMPercentage=75.0 按比例分配堆（推荐写法），剩下 25% 留给 Metaspace、线程栈（每线程约 1MB）、DirectBuffer、JIT 代码缓存与 OS——这些全算在容器内存配额里。小内存容器（<1GB）建议显式 -Xmx 更可控。配套：-XX:MaxMetaspaceSize 防元空间无限涨；堆 dump 目录挂卷否则 OOM 后现场随容器消失。常见坑：只算堆不算堆外，Netty 应用 DirectBuffer 吃掉配额被 OOMKilled；K8s 的 requests/limits 与 MaxRAMPercentage 要联动调整。', '', 'Docker', '进阶', 201 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'JVM 容器内存感知');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '容器 CPU 与线程池', 'CPU quota 决定 JVM 并发观', 'JVM 的容器感知同样作用于 CPU：Runtime.availableProcessors() 按 cgroup CPU 配额计算，而它直接决定 GC 线程数、JIT 编译线程、ForkJoinPool 并行度、Netty/Undertow/Tomcat 的默认线程数。--cpus=1.5 的配额下 JVM 可能算出 2 个核（取整行为因版本而异），线程数虚高加剧上下文切换；更隐蔽的是 CPU throttling——配额耗尽被限流，表现为 RT 周期性毛刺，监控指标 container_cpu_cfs_throttled_seconds_total 是排查利器。经验：Java 微服务 CPU requests ≥ 1、limits ≥ 2，避免 GC 与业务线程抢核；线程池大小按压测调，别用默认值硬扛；-XX:ActiveProcessorCount 可手动钉核数解决识别异常。常见坑：limits 设太高导致节点超卖，宿主机繁忙时全线抖动。', '', 'Docker', '高级', 202 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '容器 CPU 与线程池');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'Compose 编排实战', '一键拉起 Java 全家桶', 'docker-compose 用一份 YAML 声明多容器应用：services 定义各容器（镜像、端口、环境变量、依赖、健康检查）、volumes 数据卷持久化、networks 自定义网络——同一网络内容器名即主机名（Java 应用连 mysql:3306 而非 IP）。depends_on 控制启动顺序但不等就绪，配 healthcheck + condition: service_healthy 才保证数据库可用后再启应用。日常命令：up -d 后台拉起、logs -f app 跟日志、ps 看状态、down 停止（-v 连数据卷一起清）。典型编排：app + mysql + redis + nacos。常见坑：v1（python 版 docker-compose 命令）与 v2（docker compose 插件）语法差异；数据库数据放容器层，down 后数据全丢；密码硬编码进 YAML 提交到仓库——用 .env 文件并加 gitignore。', 'services:
  app:
    image: demo/app:1.0.0
    ports:
      - "8080:8080"
    environment:
      SPRING_DATASOURCE_URL: jdbc:mysql://mysql:3306/demo
      SPRING_DATA_REDIS_HOST: redis
    depends_on:
      mysql:
        condition: service_healthy
    networks:
      - backend

  mysql:
    image: mysql:8.0.33
    environment:
      MYSQL_ROOT_PASSWORD: root123
      MYSQL_DATABASE: demo
    volumes:
      - mysql-data:/var/lib/mysql
    healthcheck:
      test: ["CMD", "mysqladmin", "ping", "-h", "localhost"]
      interval: 5s
      timeout: 3s
      retries: 20
    networks:
      - backend

  redis:
    image: redis:7-alpine
    networks:
      - backend

volumes:
  mysql-data:

networks:
  backend:', 'Docker', '进阶', 203 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'Compose 编排实战');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '镜像分层与缓存', '内容寻址与缓存失效规则', '镜像层内容寻址（摘要即身份）：相同层在宿主机与仓库间只存一份——10 个服务共用同一 JRE 基础镜像，磁盘与拉取流量都省。构建缓存按「指令 + 上下文」判定：指令文本相同且 COPY/ADD 的文件内容哈希没变，该层命中缓存；一旦某层失效，其后所有层连锁重建。Java 镜像提速的核心手法由此而来：先 COPY pom.xml 跑依赖下载（这层高命中率），再 COPY src 编译（这层常失效也无妨）。push/pull 只传输差异层。排障：docker history 看每层大小定位臃肿指令。常见坑：RUN apt-get update 与 install 分两条指令——update 层被缓存后 install 拿过期索引装错版本，必须 && 合并；构建上下文含 target/node_modules 拖慢传输，.dockerignore 必配。', '', 'Docker', '进阶', 204 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '镜像分层与缓存');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', '容器优雅停机', 'SIGTERM 到 Spring 的全链路', 'docker stop 默认发 SIGTERM，10 秒（可配）后 SIGKILL 强杀。要让 Java 应用优雅停机，链路每一环都不能掉：①进程模型——ENTRYPOINT 必须 exec 数组形式，让 java 直接做 PID 1；shell 形式（ENTRYPOINT java -jar app.jar）时 PID 1 是 sh，信号被吞，10 秒后被强杀；②应用侧——Spring Boot 配 server.shutdown=graceful + timeout-per-shutdown-phase，收到 SIGTERM 后拒绝新请求、等在途请求处理完；③编排侧——K8s 的 terminationGracePeriodSeconds 要大于应用宽限期，preStop 钩子先 sleep 几秒等服务注册中心摘流传播。常见坑：只配了 Spring 优雅停机但 ENTRYPOINT 是 shell 形式，一切白搭；MQ 消费者要先停拉取再停容器；注册中心摘除有延迟，立即杀进程仍会有几秒流量打到尸体上。', '', 'Docker', '进阶', 205 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = '容器优雅停机');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'framework', 'JVM 上 K8s 注意点', '资源/探针/停机/日志清单', 'Java 应用上 K8s 的核心清单：①资源——requests/limits 与 JVM MaxRAMPercentage 联动设置，超 limit 直接 OOMKilled 无现场，heap dump 目录务必挂卷；②探针——liveness 失败重启容器、readiness 失败摘除流量，启动慢的 Spring Boot 应用必配 startupProbe（失败阈值 × 间隔 > 启动时间）防被 liveness 误杀循环重启；③优雅停机——preStop 钩子 + 足够 grace period + Spring graceful shutdown 三件套；④配置——ConfigMap/Secret 注入，注意环境变量方式改了不会自动 reload；⑤日志——输出 stdout 交给节点采集，别写容器内文件；⑥时区——基础镜像默认 UTC，挂 tzdata 或设 TZ=Asia/Shanghai，否则日志与定时任务全乱；⑦JVM 版本容器感知（8u191+/11+）；⑧镜像钉版本，禁用 latest。', '', 'Kubernetes', '高级', 206 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'framework' AND title = 'JVM 上 K8s 注意点');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '两数之和', '在数组中找出和为 target 的两个数的下标', '【题目】给定整数数组 nums 和目标值 target，找出数组中和为 target 的两个整数，返回它们的下标。每种输入只对应一个答案，同一元素不能使用两次。

【思路】暴力枚举所有数对是 O(n²)。换个角度：遍历到 x 时，我们真正关心的是 target-x 之前是否出现过。用哈希表记录「值 → 下标」，每到一个元素先查 target-x 是否在表中，在则直接返回两个下标，不在则把当前元素存入表中。一次遍历即可解决，这是「用空间换时间」的经典范例。

【复杂度】时间 O(n)，空间 O(n)。

【易错点】1) 必须先查表再存入，否则同一个元素可能被用两次，如 [3,3]、target=6 需要两个不同下标；2) 表中存的是下标而非值本身；3) 若题目不保证有解，要约定返回空数组。', 'import java.util.*;
class Main {
    public static int[] twoSum(int[] nums, int target) {
        Map<Integer, Integer> map = new HashMap<>();
        for (int i = 0; i < nums.length; i++) {
            int need = target - nums[i];
            if (map.containsKey(need)) return new int[]{map.get(need), i};
            map.put(nums[i], i);
        }
        return new int[]{};
    }
    public static void main(String[] args) {
        int[] r1 = twoSum(new int[]{2, 7, 11, 15}, 9);
        System.out.println(Arrays.toString(r1));
        assert Arrays.equals(r1, new int[]{0, 1});
        int[] r2 = twoSum(new int[]{3, 2, 4}, 6);
        System.out.println(Arrays.toString(r2));
        assert Arrays.equals(r2, new int[]{1, 2});
        int[] r3 = twoSum(new int[]{3, 3}, 6);
        System.out.println(Arrays.toString(r3));
        assert Arrays.equals(r3, new int[]{0, 1});
        System.out.println("两数之和：全部用例通过");
    }
}
', '哈希表', '简单', 9 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '两数之和');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '三数之和', '找出数组中所有和为 0 的不重复三元组', '【题目】给定整数数组 nums，找出所有满足 a+b+c=0 且不重复的三元组 [a,b,c]。

【思路】先排序，然后固定第一个数 nums[i]，问题转化为在剩余区间找「两数之和为 -nums[i]」，用左右双指针向中间夹逼：和偏小就左指针右移，偏大就右指针左移，等于 0 就记录答案并同时收缩。去重靠两点：i 与前一个数相同则跳过；命中后 l、r 各自跳过重复值。排序让双指针有了单调性，也让去重变得简单。

【复杂度】排序 O(nlogn)，枚举 O(n²)，总时间 O(n²)，空间 O(logn)（排序栈空间，不计答案）。

【易错点】1) 三层去重缺一不可，否则结果含重复三元组；2) 命中后 l++、r-- 要同时做；3) 循环条件是 i<n-2，保证后面至少还剩两个数。', 'import java.util.*;
class Main {
    public static List<List<Integer>> threeSum(int[] nums) {
        Arrays.sort(nums);
        List<List<Integer>> ans = new ArrayList<>();
        int n = nums.length;
        for (int i = 0; i < n - 2; i++) {
            if (i > 0 && nums[i] == nums[i - 1]) continue;
            int l = i + 1, r = n - 1;
            while (l < r) {
                int s = nums[i] + nums[l] + nums[r];
                if (s == 0) {
                    ans.add(Arrays.asList(nums[i], nums[l], nums[r]));
                    while (l < r && nums[l] == nums[l + 1]) l++;
                    while (l < r && nums[r] == nums[r - 1]) r--;
                    l++;
                    r--;
                } else if (s < 0) l++;
                else r--;
            }
        }
        return ans;
    }
    public static void main(String[] args) {
        List<List<Integer>> r1 = threeSum(new int[]{-1, 0, 1, 2, -1, -4});
        System.out.println(r1);
        assert r1.toString().equals("[[-1, -1, 2], [-1, 0, 1]]");
        List<List<Integer>> r2 = threeSum(new int[]{0, 1, 1});
        System.out.println(r2);
        assert r2.isEmpty();
        List<List<Integer>> r3 = threeSum(new int[]{0, 0, 0, 0});
        System.out.println(r3);
        assert r3.toString().equals("[[0, 0, 0]]");
        System.out.println("三数之和：全部用例通过");
    }
}
', '双指针', '中等', 10 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '三数之和');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '盛最多水的容器', '选两条竖线使盛水面积最大', '【题目】给定 n 个非负整数表示高度图，选两条线与 x 轴构成容器，求能盛水的最大面积。面积 = 较矮的高度 × 两线间距。

【思路】设左右指针 l、r 指向两端，此时宽度最大。每次移动较矮一侧的指针：因为面积受限于较矮的板，若移动较高的板，宽度变小且高度不可能超过原来的短板，面积必然变小；只有移动短板才可能遇到更高的板从而获得更大面积。这个「贪心收缩」保证不遗漏最优解。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) 面积公式里是 min(h[l],h[r]) 乘以间距，不是高度之和；2) 必须移动较矮一侧而不是随意一侧；3) 相等时移动哪边都可以，结果不受影响。', 'class Main {
    public static int maxArea(int[] h) {
        int l = 0, r = h.length - 1, best = 0;
        while (l < r) {
            best = Math.max(best, Math.min(h[l], h[r]) * (r - l));
            if (h[l] < h[r]) l++;
            else r--;
        }
        return best;
    }
    public static void main(String[] args) {
        int r1 = maxArea(new int[]{1, 8, 6, 2, 5, 4, 8, 3, 7});
        System.out.println(r1);
        assert r1 == 49;
        int r2 = maxArea(new int[]{1, 1});
        System.out.println(r2);
        assert r2 == 1;
        int r3 = maxArea(new int[]{4, 3, 2, 1, 4});
        System.out.println(r3);
        assert r3 == 16;
        System.out.println("盛最多水的容器：全部用例通过");
    }
}
', '双指针', '中等', 11 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '盛最多水的容器');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '移动零', '把数组中的 0 全部移到末尾且保持相对顺序', '【题目】给定数组 nums，原地将所有 0 移到末尾，同时保持非零元素的相对顺序，必须 O(1) 额外空间。

【思路】快慢双指针：slow 指向下一个非零元素应放的位置，fast 负责扫描。fast 遇到非零元素就与 slow 交换并推进 slow。交换完成后，slow 之前的恰好是所有非零元素且顺序不变（因为按扫描顺序依次落位），slow 之后自然全是 0。这与「快速排序的划分」是同一思想。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) 不能用「遇到 0 就与末尾交换」的写法，那会破坏相对顺序；2) 自己与自己交换无害，无需特判 i==slow；3) 全 0 或没有 0 的数组也应正确工作。', 'import java.util.*;
class Main {
    public static void moveZeroes(int[] nums) {
        int slow = 0;
        for (int fast = 0; fast < nums.length; fast++) {
            if (nums[fast] != 0) {
                int t = nums[slow];
                nums[slow] = nums[fast];
                nums[fast] = t;
                slow++;
            }
        }
    }
    public static void main(String[] args) {
        int[] a = {0, 1, 0, 3, 12};
        moveZeroes(a);
        System.out.println(Arrays.toString(a));
        assert Arrays.equals(a, new int[]{1, 3, 12, 0, 0});
        int[] b = {0};
        moveZeroes(b);
        System.out.println(Arrays.toString(b));
        assert Arrays.equals(b, new int[]{0});
        int[] c = {4, 2, 4, 0, 0, 3, 0};
        moveZeroes(c);
        System.out.println(Arrays.toString(c));
        assert Arrays.equals(c, new int[]{4, 2, 4, 3, 0, 0, 0});
        System.out.println("移动零：全部用例通过");
    }
}
', '双指针', '简单', 12 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '移动零');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '合并区间', '合并所有重叠的区间', '【题目】给定区间集合 intervals，合并所有重叠的区间，返回不重叠的区间数组。

【思路】先按左端点排序。排序后，若当前区间与结果中最后一个区间不重叠（当前左端点 > 最后一个的右端点），直接追加；否则二者必有交叠，把最后一个区间的右端点更新为两者的较大值即可。一次遍历完成合并。排序是这类「区间问题」的通用第一步，它让相邻才可能重叠。

【复杂度】时间 O(nlogn)（主要在排序），空间 O(logn)（不计输出，clone 另计）。

【易错点】1) 判断重叠用「左端点 > 上个右端点」而不是 ≥，端点相接如 [1,4] 与 [4,5] 应合并；2) 更新右端点要取 max，防止被包含区间（如 [1,10] 与 [2,3]）把右端点改小；3) 不要直接修改入参数组元素，clone 后再加入结果。', 'import java.util.*;
class Main {
    public static int[][] merge(int[][] intervals) {
        Arrays.sort(intervals, (a, b) -> a[0] - b[0]);
        List<int[]> ans = new ArrayList<>();
        for (int[] cur : intervals) {
            if (ans.isEmpty() || cur[0] > ans.get(ans.size() - 1)[1]) {
                ans.add(cur.clone());
            } else {
                int[] last = ans.get(ans.size() - 1);
                last[1] = Math.max(last[1], cur[1]);
            }
        }
        return ans.toArray(new int[0][]);
    }
    public static void main(String[] args) {
        int[][] r1 = merge(new int[][]{{1, 3}, {2, 6}, {8, 10}, {15, 18}});
        System.out.println(Arrays.deepToString(r1));
        assert Arrays.deepToString(r1).equals("[[1, 6], [8, 10], [15, 18]]");
        int[][] r2 = merge(new int[][]{{1, 4}, {4, 5}});
        System.out.println(Arrays.deepToString(r2));
        assert Arrays.deepToString(r2).equals("[[1, 5]]");
        int[][] r3 = merge(new int[][]{{1, 4}, {0, 4}});
        System.out.println(Arrays.deepToString(r3));
        assert Arrays.deepToString(r3).equals("[[0, 4]]");
        System.out.println("合并区间：全部用例通过");
    }
}
', '排序', '中等', 13 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '合并区间');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '轮转数组', '将数组向右轮转 k 个位置', '【题目】给定数组 nums，将元素向右轮转 k 个位置，要求原地完成。例如 [1,2,3,4,5,6,7] 轮转 3 位得 [5,6,7,1,2,3,4]。

【思路】「三次反转法」最优雅：先把整个数组反转，此时尾部 k 个元素到了头部但顺序颠倒；再分别反转前 k 个和剩余 n-k 个，各自恢复正序。三次反转均为原地 O(1) 空间。也可用环状替换或额外数组，但反转法代码最短、最不易错。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) 务必先 k %= n，否则 k ≥ n 时会越界或做无用功；2) 反转区间端点是闭区间 [l,r]，双指针 while(l<r) 交换；3) 三次反转的边界是 (0,n-1)、(0,k-1)、(k,n-1)，写错一个就全错。', 'import java.util.*;
class Main {
    public static void rotate(int[] nums, int k) {
        int n = nums.length;
        k %= n;
        reverse(nums, 0, n - 1);
        reverse(nums, 0, k - 1);
        reverse(nums, k, n - 1);
    }
    static void reverse(int[] a, int l, int r) {
        while (l < r) {
            int t = a[l];
            a[l] = a[r];
            a[r] = t;
            l++;
            r--;
        }
    }
    public static void main(String[] args) {
        int[] a = {1, 2, 3, 4, 5, 6, 7};
        rotate(a, 3);
        System.out.println(Arrays.toString(a));
        assert Arrays.equals(a, new int[]{5, 6, 7, 1, 2, 3, 4});
        int[] b = {-1, -100, 3, 99};
        rotate(b, 2);
        System.out.println(Arrays.toString(b));
        assert Arrays.equals(b, new int[]{3, 99, -1, -100});
        int[] c = {1, 2};
        rotate(c, 3);
        System.out.println(Arrays.toString(c));
        assert Arrays.equals(c, new int[]{2, 1});
        System.out.println("轮转数组：全部用例通过");
    }
}
', '数组', '中等', 14 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '轮转数组');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '除自身以外数组的乘积', 'O(1) 空间求每个位置除自身外的乘积', '【题目】给定数组 nums，返回数组 answer，其中 answer[i] 等于 nums 中除 nums[i] 外所有元素的乘积。要求 O(n) 时间且不用除法。

【思路】answer[i] = i 左侧所有数的乘积 × i 右侧所有数的乘积。第一遍从左到右，把 answer[i] 填成左前缀积（answer[i]=answer[i-1]*nums[i-1]，answer[0]=1）；第二遍从右到左，用一个变量 right 维护右后缀积，乘到 answer[i] 上。输出数组不算额外空间，故满足 O(1) 空间。

【复杂度】时间 O(n)，空间 O(1)（不计返回值）。

【易错点】1) 第二遍循环 right 的更新要在 ans[i] 乘完之后，否则把自身乘进去了；2) 边界 answer[0]=1 和 right 初值 1 不要漏；3) 数组含 0 时本方法天然正确，这也是它比除法方案强的地方。', 'import java.util.*;
class Main {
    public static int[] productExceptSelf(int[] nums) {
        int n = nums.length;
        int[] ans = new int[n];
        ans[0] = 1;
        for (int i = 1; i < n; i++) ans[i] = ans[i - 1] * nums[i - 1];
        int right = 1;
        for (int i = n - 1; i >= 0; i--) {
            ans[i] *= right;
            right *= nums[i];
        }
        return ans;
    }
    public static void main(String[] args) {
        int[] r1 = productExceptSelf(new int[]{1, 2, 3, 4});
        System.out.println(Arrays.toString(r1));
        assert Arrays.equals(r1, new int[]{24, 12, 8, 6});
        int[] r2 = productExceptSelf(new int[]{-1, 1, 0, -3, 3});
        System.out.println(Arrays.toString(r2));
        assert Arrays.equals(r2, new int[]{0, 0, 9, 0, 0});
        int[] r3 = productExceptSelf(new int[]{2, 3});
        System.out.println(Arrays.toString(r3));
        assert Arrays.equals(r3, new int[]{3, 2});
        System.out.println("除自身以外数组的乘积：全部用例通过");
    }
}
', '前缀和', '中等', 15 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '除自身以外数组的乘积');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '缺失的第一个正数', 'O(n) 时间 O(1) 空间找最小缺失正整数', '【题目】给定未排序整数数组，找出其中没有出现的最小正整数，要求 O(n) 时间、O(1) 额外空间。

【思路】关键观察：长度为 n 的数组，答案一定在 [1,n+1] 内。于是可以让每个正整数 x 尽量坐到自己应在的位置 x-1（类似哈希的「原地哈希」）：遍历每个位置，只要 nums[i] 在 [1,n] 且不在正确位置，就与目标位置交换，直到不能再换。之后再扫一遍，第一个 nums[i]≠i+1 的位置 i+1 就是答案；都满足则答案是 n+1。

【复杂度】时间 O(n)（每个元素最多被换到位一次），空间 O(1)。

【易错点】1) 交换条件必须带 nums[nums[i]-1]!=nums[i]，否则遇到重复值会死循环；2) 只处理 [1,n] 范围内的数，其余无视；3) 答案可能是 n+1，别漏掉这种情况。', 'import java.util.*;
class Main {
    public static int firstMissingPositive(int[] nums) {
        int n = nums.length;
        for (int i = 0; i < n; i++) {
            while (nums[i] > 0 && nums[i] <= n && nums[nums[i] - 1] != nums[i]) {
                int t = nums[nums[i] - 1];
                nums[nums[i] - 1] = nums[i];
                nums[i] = t;
            }
        }
        for (int i = 0; i < n; i++) {
            if (nums[i] != i + 1) return i + 1;
        }
        return n + 1;
    }
    public static void main(String[] args) {
        int r1 = firstMissingPositive(new int[]{1, 2, 0});
        System.out.println(r1);
        assert r1 == 3;
        int r2 = firstMissingPositive(new int[]{3, 4, -1, 1});
        System.out.println(r2);
        assert r2 == 2;
        int r3 = firstMissingPositive(new int[]{7, 8, 9, 11, 12});
        System.out.println(r3);
        assert r3 == 1;
        System.out.println("缺失的第一个正数：全部用例通过");
    }
}
', '哈希表', '困难', 16 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '缺失的第一个正数');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '合并两个有序数组', '把有序数组 nums2 并入 nums1 并保持有序', '【题目】nums1 长度为 m+n，前 m 个有效，nums2 长度 n，均按升序排列。把 nums2 合并进 nums1 并整体有序，要求原地完成。

【思路】正着合并需要挪动大量元素。换个方向：nums1 尾部有 n 个空位，从三个「尾部」同时开工——取 nums1[m-1] 与 nums2[n-1] 中较大者放到 nums1 的最后空位，指针前移。因为总是把当前最大者放到最后，结果自然有序，且写入位置永远不会覆盖还没处理的元素。

【复杂度】时间 O(m+n)，空间 O(1)。

【易错点】1) 必须从后往前，从前往后会覆盖 nums1 未处理数据；2) 循环条件写成 j>=0 即可，nums2 用完即结束，nums1 剩余部分本来就在正确位置；3) i 可能先耗尽，比较前要判 i>=0。', 'import java.util.*;
class Main {
    public static void merge(int[] nums1, int m, int[] nums2, int n) {
        int p = m + n - 1, i = m - 1, j = n - 1;
        while (j >= 0) {
            if (i >= 0 && nums1[i] > nums2[j]) {
                nums1[p--] = nums1[i--];
            } else {
                nums1[p--] = nums2[j--];
            }
        }
    }
    public static void main(String[] args) {
        int[] a = {1, 2, 3, 0, 0, 0};
        merge(a, 3, new int[]{2, 5, 6}, 3);
        System.out.println(Arrays.toString(a));
        assert Arrays.equals(a, new int[]{1, 2, 2, 3, 5, 6});
        int[] b = {1};
        merge(b, 1, new int[]{}, 0);
        System.out.println(Arrays.toString(b));
        assert Arrays.equals(b, new int[]{1});
        int[] c = {0};
        merge(c, 0, new int[]{1}, 1);
        System.out.println(Arrays.toString(c));
        assert Arrays.equals(c, new int[]{1});
        System.out.println("合并两个有序数组：全部用例通过");
    }
}
', '双指针', '简单', 17 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '合并两个有序数组');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '加一', '大整数数组表示的数加一', '【题目】数组 digits 按位存一个非负整数（高位在前、无前置 0），给它加一并返回结果数组。

【思路】从末位开始模拟竖式加法：当前位小于 9 就直接加一返回；等于 9 则变 0 并继续向高位进位。若所有位都是 9（如 999），进位会传播到最高位之外，此时返回长度为 n+1、首位为 1 其余为 0 的新数组。绝大多数情况在循环内就能返回，只有全 9 才需要扩容。

【复杂度】时间 O(n)，空间 O(1)（全 9 时输出数组不计）。

【易错点】1) 加一后立即 return，不要继续循环；2) 新数组只需 ans[0]=1，其余默认 0，无需手动填；3) 不要转成 int/long 再算，数组可能表示超出 64 位的大数。', 'import java.util.*;
class Main {
    public static int[] plusOne(int[] digits) {
        for (int i = digits.length - 1; i >= 0; i--) {
            if (digits[i] < 9) {
                digits[i]++;
                return digits;
            }
            digits[i] = 0;
        }
        int[] ans = new int[digits.length + 1];
        ans[0] = 1;
        return ans;
    }
    public static void main(String[] args) {
        int[] r1 = plusOne(new int[]{1, 2, 3});
        System.out.println(Arrays.toString(r1));
        assert Arrays.equals(r1, new int[]{1, 2, 4});
        int[] r2 = plusOne(new int[]{4, 3, 2, 1});
        System.out.println(Arrays.toString(r2));
        assert Arrays.equals(r2, new int[]{4, 3, 2, 2});
        int[] r3 = plusOne(new int[]{9, 9, 9});
        System.out.println(Arrays.toString(r3));
        assert Arrays.equals(r3, new int[]{1, 0, 0, 0});
        System.out.println("加一：全部用例通过");
    }
}
', '数组', '简单', 18 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '加一');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '多数元素', '找出出现次数超过一半的元素', '【题目】数组长度为 n，其中某元素出现次数大于 ⌊n/2⌋，找出这个多数元素。要求 O(n) 时间 O(1) 空间。

【思路】Boyer-Moore 投票法：维护候选人 cand 和票数 count。count 为 0 时把当前元素设为新候选人；当前元素等于候选人则 count+1，否则 count-1。因为多数元素个数超过其余所有元素之和，即使每次抵消都拉上别人同归于尽，最后站在台上的必然是多数元素。无需排序、无需哈希。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) 先判断 count==0 换候选人，再投票，顺序不能反；2) 本题保证多数元素存在，若题目不保证，需再扫一遍验证 cand 的真实票数；3) 数组为空需另行约定，本题默认非空。', 'class Main {
    public static int majorityElement(int[] nums) {
        int cand = 0, count = 0;
        for (int x : nums) {
            if (count == 0) cand = x;
            count += (x == cand) ? 1 : -1;
        }
        return cand;
    }
    public static void main(String[] args) {
        int r1 = majorityElement(new int[]{3, 2, 3});
        System.out.println(r1);
        assert r1 == 3;
        int r2 = majorityElement(new int[]{2, 2, 1, 1, 1, 2, 2});
        System.out.println(r2);
        assert r2 == 2;
        int r3 = majorityElement(new int[]{1});
        System.out.println(r3);
        assert r3 == 1;
        System.out.println("多数元素：全部用例通过");
    }
}
', '贪心', '简单', 19 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '多数元素');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '螺旋矩阵', '按顺时针螺旋顺序输出矩阵所有元素', '【题目】给定 m×n 矩阵，按顺时针螺旋顺序返回所有元素，如 3×3 矩阵输出 1,2,3,6,9,8,7,4,5。

【思路】维护四个边界 top、bottom、left、right，按「右→下→左→上」一圈圈剥离：先沿顶行从左到右，top++；再沿右列从上到下，right--；此时若还有行，沿底行从右到左，bottom--；若还有列，沿左列从下到上，left++。每完成一条边就收缩对应边界，边界交错即结束。

【复杂度】时间 O(mn)，空间 O(1)（不计输出）。

【易错点】1) 遍历底行和左列前必须重新检查 top<=bottom、left<=right，否则单行或单列矩阵会重复输出；2) 四个方向的遍历顺序和边界收缩要配套，写反就死循环或越界；3) 循环条件是双边界同时有效。', 'import java.util.*;
class Main {
    public static List<Integer> spiralOrder(int[][] m) {
        List<Integer> ans = new ArrayList<>();
        int top = 0, bottom = m.length - 1, left = 0, right = m[0].length - 1;
        while (top <= bottom && left <= right) {
            for (int j = left; j <= right; j++) ans.add(m[top][j]);
            top++;
            for (int i = top; i <= bottom; i++) ans.add(m[i][right]);
            right--;
            if (top <= bottom) {
                for (int j = right; j >= left; j--) ans.add(m[bottom][j]);
                bottom--;
            }
            if (left <= right) {
                for (int i = bottom; i >= top; i--) ans.add(m[i][left]);
                left++;
            }
        }
        return ans;
    }
    public static void main(String[] args) {
        List<Integer> r1 = spiralOrder(new int[][]{{1, 2, 3}, {4, 5, 6}, {7, 8, 9}});
        System.out.println(r1);
        assert r1.toString().equals("[1, 2, 3, 6, 9, 8, 7, 4, 5]");
        List<Integer> r2 = spiralOrder(new int[][]{{1, 2, 3, 4}, {5, 6, 7, 8}, {9, 10, 11, 12}});
        System.out.println(r2);
        assert r2.toString().equals("[1, 2, 3, 4, 8, 12, 11, 10, 9, 5, 6, 7]");
        List<Integer> r3 = spiralOrder(new int[][]{{1, 2}, {3, 4}});
        System.out.println(r3);
        assert r3.toString().equals("[1, 2, 4, 3]");
        System.out.println("螺旋矩阵：全部用例通过");
    }
}
', '模拟', '中等', 20 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '螺旋矩阵');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '和为K的子数组', '统计和为 k 的连续子数组个数', '【题目】给定整数数组 nums 和整数 k，统计和为 k 的连续子数组的个数。数组可含负数。

【思路】前缀和 pre 表示前 i 项之和，则区间 (j,i] 的和为 pre[i]-pre[j]。问题转化为：遍历到 i 时，之前有多少个 j 使 pre[j]=pre[i]-k。用哈希表统计「前缀和出现次数」，每到一个位置先把 pre-k 的计数累加进答案，再把当前 pre 计入表中。初始化 map 放入 (0,1)，处理从下标 0 开始的子数组。含负数时滑动窗口失效，前缀和+哈希是通解。

【复杂度】时间 O(n)，空间 O(n)。

【易错点】1) 必须先查询再插入当前前缀和，避免把「自己减自己」的空区间算进去；2) 忘记初始化 (0,1) 会漏掉从头开始的合法子数组；3) 答案可能很大，本题范围内 int 足够。', 'import java.util.*;
class Main {
    public static int subarraySum(int[] nums, int k) {
        Map<Integer, Integer> map = new HashMap<>();
        map.put(0, 1);
        int pre = 0, ans = 0;
        for (int x : nums) {
            pre += x;
            ans += map.getOrDefault(pre - k, 0);
            map.merge(pre, 1, Integer::sum);
        }
        return ans;
    }
    public static void main(String[] args) {
        int r1 = subarraySum(new int[]{1, 1, 1}, 2);
        System.out.println(r1);
        assert r1 == 2;
        int r2 = subarraySum(new int[]{1, 2, 3}, 3);
        System.out.println(r2);
        assert r2 == 2;
        int r3 = subarraySum(new int[]{1, -1, 0}, 0);
        System.out.println(r3);
        assert r3 == 3;
        System.out.println("和为K的子数组：全部用例通过");
    }
}
', '前缀和', '中等', 21 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '和为K的子数组');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '最长回文子串', '找出字符串中最长的回文连续子串', '【题目】给定字符串 s，返回其中最长的回文子串。子串要求字符连续。

【思路】回文串关于中心对称，枚举中心向两边扩展是最直观的写法。中心有 2n-1 个：单字符中心 n 个（奇数长度回文），字符间隙 n-1 个（偶数长度回文）。对每个中心尽量向外扩，记录扩出的最长区间即可。动态规划解法定义 dp[i][j] 表示 s[i..j] 是否回文，转移 dp[i][j]=dp[i+1][j-1]&&(s[i]==s[j])，本质等价。Manacher 算法可做到 O(n)，但面试中中心扩展足够。

【复杂度】时间 O(n²)，空间 O(1)。

【易错点】1) 奇偶两种中心都要枚举，漏掉偶数中心会错过 "bb" 这类答案；2) 扩展循环结束后回文区间是 [l+1, r-1]，长度 r-l-1；3) 单字符本身就是回文，maxLen 初值至少为 1。', 'class Main {
    public static String longestPalindrome(String s) {
        if (s.length() < 2) return s;
        int start = 0, maxLen = 1;
        for (int i = 0; i < s.length(); i++) {
            int[] odd = expand(s, i, i);
            int[] even = expand(s, i, i + 1);
            int[] best = odd[1] > even[1] ? odd : even;
            if (best[1] > maxLen) {
                maxLen = best[1];
                start = best[0];
            }
        }
        return s.substring(start, start + maxLen);
    }
    static int[] expand(String s, int l, int r) {
        while (l >= 0 && r < s.length() && s.charAt(l) == s.charAt(r)) {
            l--;
            r++;
        }
        return new int[]{l + 1, r - l - 1};
    }
    public static void main(String[] args) {
        String r1 = longestPalindrome("babad");
        System.out.println(r1);
        assert r1.equals("bab");
        String r2 = longestPalindrome("cbbd");
        System.out.println(r2);
        assert r2.equals("bb");
        String r3 = longestPalindrome("a");
        System.out.println(r3);
        assert r3.equals("a");
        System.out.println("最长回文子串：全部用例通过");
    }
}
', '动态规划', '中等', 22 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '最长回文子串');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '无重复字符的最长子串', '求不含重复字符的最长连续子串长度', '【题目】给定字符串 s，求其中不包含重复字符的最长子串的长度。

【思路】滑动窗口：右指针 i 逐个扩张，哈希表记录每个字符最后出现的下标。当 s[i] 之前出现过且其位置在当前窗口内（last[c]>=left），说明窗口内有重复，把左边界跳到 last[c]+1；同时更新答案 i-left+1 与 last[c]=i。left 用 max 保护是为了防止左边界回退，例如 "abba" 中第二次遇到 a 时，其旧位置已在窗口左侧之外。

【复杂度】时间 O(n)，空间 O(min(n, 字符集大小))。

【易错点】1) left 更新必须取 max(left, last[c]+1)，否则窗口会向左回退导致错误答案；2) 每次循环都要更新 last[c] 为最新下标；3) 空字符串答案为 0。', 'import java.util.*;
class Main {
    public static int lengthOfLongestSubstring(String s) {
        Map<Character, Integer> last = new HashMap<>();
        int ans = 0, left = 0;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (last.containsKey(c)) left = Math.max(left, last.get(c) + 1);
            last.put(c, i);
            ans = Math.max(ans, i - left + 1);
        }
        return ans;
    }
    public static void main(String[] args) {
        int r1 = lengthOfLongestSubstring("abcabcbb");
        System.out.println(r1);
        assert r1 == 3;
        int r2 = lengthOfLongestSubstring("bbbbb");
        System.out.println(r2);
        assert r2 == 1;
        int r3 = lengthOfLongestSubstring("pwwkew");
        System.out.println(r3);
        assert r3 == 3;
        System.out.println("无重复字符的最长子串：全部用例通过");
    }
}
', '滑动窗口', '中等', 23 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '无重复字符的最长子串');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '字母异位词分组', '把字母异位词分到同一组', '【题目】给定字符串数组 strs，将字母异位词（字符种类与次数完全相同、顺序不同）分到一组，返回分组结果。

【思路】异位词排序后必然得到同一个字符串，如 eat、tea、ate 排序后都是 aet。于是以「排序后的字符串」为哈希键，把原串 append 到对应列表即可，最后返回所有 value。也可计数 26 个字母拼成键以避免排序，但排序键写法最简洁。

【复杂度】设共 n 个串、最长为 k：时间 O(n·klogk)，空间 O(n·k)。

【易错点】1) 键必须能唯一代表「字符多重集合」，排序串或计数串均可，直接按原串做键是错的；2) computeIfAbsent 一步完成「无则建组」；3) 空字符串彼此之间也是异位词，会归为一组，属正常现象。', 'import java.util.*;
class Main {
    public static List<List<String>> groupAnagrams(String[] strs) {
        Map<String, List<String>> map = new HashMap<>();
        for (String s : strs) {
            char[] cs = s.toCharArray();
            Arrays.sort(cs);
            String key = new String(cs);
            map.computeIfAbsent(key, k -> new ArrayList<>()).add(s);
        }
        return new ArrayList<>(map.values());
    }
    public static void main(String[] args) {
        List<List<String>> r1 = groupAnagrams(new String[]{"eat", "tea", "tan", "ate", "nat", "bat"});
        System.out.println(r1);
        int[] sizes = r1.stream().mapToInt(List::size).sorted().toArray();
        assert Arrays.equals(sizes, new int[]{1, 2, 3});
        List<List<String>> r2 = groupAnagrams(new String[]{"abc"});
        System.out.println(r2);
        assert r2.size() == 1;
        List<List<String>> r3 = groupAnagrams(new String[]{"", ""});
        System.out.println(r3);
        assert r3.size() == 1 && r3.get(0).size() == 2;
        System.out.println("字母异位词分组：全部用例通过");
    }
}
', '哈希表', '中等', 24 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '字母异位词分组');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '最长公共前缀', '求字符串数组的最长公共前缀', '【题目】给定字符串数组 strs，找出所有串的最长公共前缀，不存在则返回空串。

【思路】以第一个串为候选前缀，逐个与其余串比较：只要当前串不以该前缀开头，就把前缀砍掉最后一个字符再试，直到匹配或砍空。砍空说明不存在公共前缀，提前返回。也可用纵向扫描（逐列比较所有串同一位置的字符）或分治，复杂度相同，候选前缀法代码最短。

【复杂度】设串数为 n、最长串长为 k：时间 O(n·k)，空间 O(1)。

【易错点】1) 空前缀 startsWith 恒为真，要先用 isEmpty 判断返回；2) 数组只含一个串时答案就是它本身；3) 任一串为空串时答案必为空串，算法会自然处理。', 'class Main {
    public static String longestCommonPrefix(String[] strs) {
        if (strs.length == 0) return "";
        String pre = strs[0];
        for (int i = 1; i < strs.length; i++) {
            while (!strs[i].startsWith(pre)) {
                pre = pre.substring(0, pre.length() - 1);
                if (pre.isEmpty()) return "";
            }
        }
        return pre;
    }
    public static void main(String[] args) {
        String r1 = longestCommonPrefix(new String[]{"flower", "flow", "flight"});
        System.out.println("[" + r1 + "]");
        assert r1.equals("fl");
        String r2 = longestCommonPrefix(new String[]{"dog", "racecar", "car"});
        System.out.println("[" + r2 + "]");
        assert r2.equals("");
        String r3 = longestCommonPrefix(new String[]{"abc"});
        System.out.println("[" + r3 + "]");
        assert r3.equals("abc");
        System.out.println("最长公共前缀：全部用例通过");
    }
}
', '字符串', '简单', 25 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '最长公共前缀');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '字符串转换整数atoi', '模拟 atoi：解析字符串为 32 位整数', '【题目】实现 myAtoi：跳过前导空格，可选符号位，随后读取连续数字转为整数；无数字则返回 0；结果超出 int 范围时截断到 INT_MAX 或 INT_MIN。

【思路】严格按规则分四步：1) 跳过空格；2) 读符号（默认正）；3) 逐位读数字累加 val=val*10+digit；4) 应用符号并截断。关键是溢出判断：用 long 存中间值，每加一位就与 INT_MAX 比较，越界立刻按符号返回边界值，避免 long 自己也溢出（本题位数有限，long 足够）。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) 符号只出现在数字之前且最多一个，" +-12" 应得 0 之类的边界要按规则处理；2) 遇到非数字字符立即停止解析而不是报错；3) 用 int 累加会在判断前就先溢出，这是最常见的错误；4) "-2147483648" 应恰好返回 INT_MIN。', 'class Main {
    public static int myAtoi(String s) {
        int i = 0, n = s.length();
        while (i < n && s.charAt(i) == '' '') i++;
        int sign = 1;
        if (i < n && (s.charAt(i) == ''+'' || s.charAt(i) == ''-'')) {
            sign = s.charAt(i) == ''-'' ? -1 : 1;
            i++;
        }
        long val = 0;
        while (i < n && Character.isDigit(s.charAt(i))) {
            val = val * 10 + (s.charAt(i) - ''0'');
            if (val > Integer.MAX_VALUE) {
                return sign == 1 ? Integer.MAX_VALUE : Integer.MIN_VALUE;
            }
            i++;
        }
        return (int) (sign * val);
    }
    public static void main(String[] args) {
        int r1 = myAtoi("42");
        System.out.println(r1);
        assert r1 == 42;
        int r2 = myAtoi("   -42");
        System.out.println(r2);
        assert r2 == -42;
        int r3 = myAtoi("4193 with words");
        System.out.println(r3);
        assert r3 == 4193;
        int r4 = myAtoi("91283472332");
        System.out.println(r4);
        assert r4 == Integer.MAX_VALUE;
        System.out.println("字符串转换整数atoi：全部用例通过");
    }
}
', '字符串', '中等', 26 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '字符串转换整数atoi');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '复原IP地址', '把数字串还原成所有可能的 IP 地址', '【题目】给定只含数字的字符串 s，将其还原为所有可能的合法 IP 地址（四段，每段 0~255，不能有前导零）。

【思路】回溯枚举每段的切分点：段长只能是 1~3。对每个候选段做两个合法性检查——数值 ≤255、长度大于 1 时首字符不能是 0（此时更长的段必然也不合法，直接 break）。凑满 4 段且正好用完字符串就是一个答案；段数够 4 但串没用完或反之都剪枝返回。

【复杂度】段数固定为 4、每段最多 3 种长度，组合数是常数级，时间 O(1)（视为 3^4 级别的常数），空间 O(1)（不计输出）。

【易错点】1) 前导零检查要用 break 而非 continue：以 0 开头的更长段同样非法；2) 第 4 段必须恰好耗尽字符串，多一位少一位都不行；3) Integer.parseInt 对长度 ≤3 的段不会溢出，可放心用。', 'import java.util.*;
class Main {
    public static List<String> restoreIpAddresses(String s) {
        List<String> ans = new ArrayList<>();
        backtrack(s, 0, new ArrayList<>(), ans);
        return ans;
    }
    static void backtrack(String s, int start, List<String> path, List<String> ans) {
        if (path.size() == 4) {
            if (start == s.length()) ans.add(String.join(".", path));
            return;
        }
        for (int len = 1; len <= 3 && start + len <= s.length(); len++) {
            String seg = s.substring(start, start + len);
            if (seg.length() > 1 && seg.charAt(0) == ''0'') break;
            if (Integer.parseInt(seg) > 255) break;
            path.add(seg);
            backtrack(s, start + len, path, ans);
            path.remove(path.size() - 1);
        }
    }
    public static void main(String[] args) {
        List<String> r1 = restoreIpAddresses("25525511135");
        System.out.println(r1);
        assert r1.size() == 2 && r1.contains("255.255.11.135") && r1.contains("255.255.111.35");
        List<String> r2 = restoreIpAddresses("0000");
        System.out.println(r2);
        assert r2.toString().equals("[0.0.0.0]");
        List<String> r3 = restoreIpAddresses("101023");
        System.out.println(r3);
        assert r3.size() == 5;
        System.out.println("复原IP地址：全部用例通过");
    }
}
', '回溯', '中等', 27 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '复原IP地址');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '反转字符串中的单词', '按单词逆序重排句子', '【题目】给定句子 s，将单词顺序反转后返回，单词间只保留一个空格。单词由非空格字符组成，句子里可能有多余空格。

【思路】先用 trim 去掉首尾空格，再按「一个或多个空格」切分成单词数组，最后倒序拼接并用单个空格连接。正则可以写成 split(" +")，一步吞掉连续空格。若不允许用 split，也可以用双指针从后往前扫描单词边界，效果相同且 O(1) 额外空间。

【复杂度】时间 O(n)，空间 O(n)（切分出的单词数组）。

【易错点】1) 直接 split(" ") 会把连续空格切成空串，必须用 " +" 或先 trim 再过滤；2) 不要忘记 trim，否则首尾空格会产生空单词；3) 拼接时空格加在单词之间，避免尾部多出空格。', 'class Main {
    public static String reverseWords(String s) {
        String[] words = s.trim().split(" +");
        StringBuilder sb = new StringBuilder();
        for (int i = words.length - 1; i >= 0; i--) {
            sb.append(words[i]);
            if (i > 0) sb.append('' '');
        }
        return sb.toString();
    }
    public static void main(String[] args) {
        String r1 = reverseWords("the sky is blue");
        System.out.println(r1);
        assert r1.equals("blue is sky the");
        String r2 = reverseWords("  hello world  ");
        System.out.println(r2);
        assert r2.equals("world hello");
        String r3 = reverseWords("a good   example");
        System.out.println(r3);
        assert r3.equals("example good a");
        System.out.println("反转字符串中的单词：全部用例通过");
    }
}
', '字符串', '简单', 28 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '反转字符串中的单词');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '实现strStr', 'KMP 求子串首次出现的位置', '【题目】返回 needle 在 haystack 中第一次出现的下标，不存在返回 -1（needle 非空）。

【思路】暴力匹配最坏 O(mn)。KMP 的核心是 next 数组：next[j] 表示 needle 前 j 个字符的最长「既是前缀又是后缀」的真串长度。匹配失败时不必回退主串指针 i，只需让 j 退到 next[j-1]，即利用已匹配部分的信息继续。主串指针永不回退，整体 O(m+n)。next 数组的构建过程本质是自匹配，代码与主匹配同构。

【复杂度】时间 O(m+n)，空间 O(n)。

【易错点】1) next 数组下标与「已匹配长度」的换算最易错，退的是 next[j-1] 不是 next[j]；2) 匹配成功位置是 i-j+1；3) needle 为空时按约定返回 0；4) 构建 next 时 j>0 才能继续回退，防止越界。', 'class Main {
    public static int strStr(String haystack, String needle) {
        if (needle.isEmpty()) return 0;
        int[] next = buildNext(needle);
        int j = 0;
        for (int i = 0; i < haystack.length(); i++) {
            while (j > 0 && haystack.charAt(i) != needle.charAt(j)) j = next[j - 1];
            if (haystack.charAt(i) == needle.charAt(j)) j++;
            if (j == needle.length()) return i - j + 1;
        }
        return -1;
    }
    static int[] buildNext(String p) {
        int[] next = new int[p.length()];
        int j = 0;
        for (int i = 1; i < p.length(); i++) {
            while (j > 0 && p.charAt(i) != p.charAt(j)) j = next[j - 1];
            if (p.charAt(i) == p.charAt(j)) j++;
            next[i] = j;
        }
        return next;
    }
    public static void main(String[] args) {
        int r1 = strStr("hello", "ll");
        System.out.println(r1);
        assert r1 == 2;
        int r2 = strStr("aaaaa", "bba");
        System.out.println(r2);
        assert r2 == -1;
        int r3 = strStr("mississippi", "issip");
        System.out.println(r3);
        assert r3 == 4;
        System.out.println("实现strStr：全部用例通过");
    }
}
', 'KMP', '中等', 29 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '实现strStr');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '有效的字母异位词', '判断两个字符串是否互为异位词', '【题目】给定两个字符串 s 和 t，若 t 是 s 的字母异位词（字符种类和次数完全相同）返回 true。

【思路】异位词等价于每个字符出现次数相同。用长度 26 的计数数组：遍历 s 对应位置 +1，遍历 t 对应位置 -1，最后所有计数都为 0 即互为异位词。可以把两次遍历合一：同一下标同时给 s 加、t 减。长度不同可直接提前返回 false。

【复杂度】时间 O(n)，空间 O(1)（计数数组大小固定为 26）。

【易错点】1) 先比长度，长度不同直接 false，否则计数数组会被负值污染且逻辑多余；2) 若字符集不是小写字母（如含 Unicode），要换哈希表；3) 判断全零必须遍历整个数组，不能只看部分。', 'class Main {
    public static boolean isAnagram(String s, String t) {
        if (s.length() != t.length()) return false;
        int[] cnt = new int[26];
        for (int i = 0; i < s.length(); i++) {
            cnt[s.charAt(i) - ''a'']++;
            cnt[t.charAt(i) - ''a'']--;
        }
        for (int c : cnt) {
            if (c != 0) return false;
        }
        return true;
    }
    public static void main(String[] args) {
        boolean r1 = isAnagram("anagram", "nagaram");
        System.out.println(r1);
        assert r1;
        boolean r2 = isAnagram("rat", "car");
        System.out.println(r2);
        assert !r2;
        boolean r3 = isAnagram("ab", "ba");
        System.out.println(r3);
        assert r3;
        System.out.println("有效的字母异位词：全部用例通过");
    }
}
', '哈希表', '简单', 30 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '有效的字母异位词');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '最小覆盖子串', '找包含 t 全部字符的最短子串', '【题目】给定 s 和 t，返回 s 中包含 t 所有字符（计次数）的最小子串，不存在返回空串。

【思路】滑动窗口 + 需求计数。need 记录 t 中各字符还缺几个，missing 记录总缺口。右指针扩张：每遇到一个字符就把它的需求减一，若原来需求为正则 missing--。当 missing==0，说明窗口已覆盖 t，开始收缩左边界：只要左端字符是「多余的」（need 值小于 0），就把它弹出并 left++。每次完整覆盖都尝试更新最优窗口。need 允许为负，正好表示窗口内该字符的超额数量，这是收缩判据的关键。

【复杂度】时间 O(m+n)，空间 O(字符集大小)。

【易错点】1) missing 只在「需求原本为正」时递减，重复字符不能重复减；2) 收缩循环的条件是 need<0 而不是 ==0；3) 窗口长度要在收缩完成后才与最优值比较；4) 无解时返回空串而不是 null。', 'import java.util.*;
class Main {
    public static String minWindow(String s, String t) {
        Map<Character, Integer> need = new HashMap<>();
        for (char c : t.toCharArray()) need.merge(c, 1, Integer::sum);
        int missing = t.length();
        int left = 0, start = 0, len = Integer.MAX_VALUE;
        for (int right = 0; right < s.length(); right++) {
            char c = s.charAt(right);
            if (need.getOrDefault(c, 0) > 0) missing--;
            need.merge(c, -1, Integer::sum);
            if (missing == 0) {
                char lc = s.charAt(left);
                while (need.getOrDefault(lc, 0) < 0) {
                    need.merge(lc, 1, Integer::sum);
                    left++;
                    lc = s.charAt(left);
                }
                if (right - left + 1 < len) {
                    len = right - left + 1;
                    start = left;
                }
            }
        }
        return len == Integer.MAX_VALUE ? "" : s.substring(start, start + len);
    }
    public static void main(String[] args) {
        String r1 = minWindow("ADOBECODEBANC", "ABC");
        System.out.println(r1);
        assert r1.equals("BANC");
        String r2 = minWindow("aa", "aa");
        System.out.println(r2);
        assert r2.equals("aa");
        String r3 = minWindow("a", "aa");
        System.out.println("[" + r3 + "]");
        assert r3.equals("");
        System.out.println("最小覆盖子串：全部用例通过");
    }
}
', '滑动窗口', '困难', 31 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '最小覆盖子串');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '字符串中的第一个唯一字符', '找第一个只出现一次的字符下标', '【题目】给定字符串 s，找到第一个不重复的字符，返回其下标；不存在返回 -1。

【思路】两遍扫描：第一遍用计数数组统计每个字符出现次数，第二遍按原顺序找出第一个计数为 1 的字符。小写字母场景用长度 26 的数组即可，空间 O(1)。若字符集不确定就用 HashMap 计数，思路相同。

【复杂度】时间 O(n)，空间 O(1)（固定字符集）。

【易错点】1) 必须按原字符串顺序找，而不是按计数表的顺序，否则会返回错误的下标；2) 找不到要返回 -1；3) 单字符字符串答案恒为 0。', 'class Main {
    public static int firstUniqChar(String s) {
        int[] cnt = new int[26];
        for (int i = 0; i < s.length(); i++) cnt[s.charAt(i) - ''a'']++;
        for (int i = 0; i < s.length(); i++) {
            if (cnt[s.charAt(i) - ''a''] == 1) return i;
        }
        return -1;
    }
    public static void main(String[] args) {
        int r1 = firstUniqChar("leetcode");
        System.out.println(r1);
        assert r1 == 0;
        int r2 = firstUniqChar("loveleetcode");
        System.out.println(r2);
        assert r2 == 2;
        int r3 = firstUniqChar("aabb");
        System.out.println(r3);
        assert r3 == -1;
        System.out.println("字符串中的第一个唯一字符：全部用例通过");
    }
}
', '哈希表', '简单', 32 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '字符串中的第一个唯一字符');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '反转链表', '迭代反转单链表', '【题目】给定单链表头节点 head，反转链表并返回新的头节点。

【思路】迭代三指针：prev 指向前驱（初始 null），cur 指向当前。每轮先保存 cur.next 到 nxt，再让 cur.next 指向 prev 完成「掉头」，随后 prev、cur 整体前移。cur 为 null 时 prev 正好停在新头节点。也可用递归：反转子链表后把 head 挂到尾部（head.next.next=head; head.next=null），但迭代版更好写也更安全。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) 改指针前必须先存 next，否则链表断裂丢失后续节点；2) 循环结束返回 prev 而非 cur（cur 已是 null）；3) 空链表和单节点链表天然被正确处理，无需特判。', 'class Main {
    static class ListNode {
        int val;
        ListNode next;
        ListNode(int v) { val = v; }
    }
    public static ListNode reverseList(ListNode head) {
        ListNode prev = null, cur = head;
        while (cur != null) {
            ListNode nxt = cur.next;
            cur.next = prev;
            prev = cur;
            cur = nxt;
        }
        return prev;
    }
    static ListNode build(int[] a) {
        ListNode d = new ListNode(0), t = d;
        for (int x : a) { t.next = new ListNode(x); t = t.next; }
        return d.next;
    }
    static String str(ListNode h) {
        StringBuilder sb = new StringBuilder();
        for (; h != null; h = h.next) {
            sb.append(h.val);
            if (h.next != null) sb.append("->");
        }
        return sb.toString();
    }
    public static void main(String[] args) {
        String r1 = str(reverseList(build(new int[]{1, 2, 3, 4, 5})));
        System.out.println(r1);
        assert r1.equals("5->4->3->2->1");
        String r2 = str(reverseList(build(new int[]{1, 2})));
        System.out.println(r2);
        assert r2.equals("2->1");
        String r3 = str(reverseList(build(new int[]{})));
        System.out.println("[" + r3 + "]");
        assert r3.equals("");
        System.out.println("反转链表：全部用例通过");
    }
}
', '链表', '简单', 33 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '反转链表');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '合并两个有序链表', '合并两条升序链表为新升序链表', '【题目】给定两个升序链表 l1、l2，合并为一条升序链表并返回头节点。

【思路】哑节点（dummy）+ 尾指针：dummy 简化头节点插入的特判，tail 始终指向结果链表尾部。每次比较 l1、l2 当前节点的值，取较小者接到 tail 后面并推进对应指针。循环结束后，必有一条链表还有剩余，直接整段接到 tail 后即可，无需逐节点拷贝。

【复杂度】时间 O(m+n)，空间 O(1)。

【易错点】1) 循环条件是 &&（两条都非空），循环后接剩余段用三元表达式；2) 尾插后 tail 要前进一格，否则链会断；3) 返回 dummy.next 而不是 dummy；4) 相等时接哪条都可以，不影响正确性。', 'class Main {
    static class ListNode {
        int val;
        ListNode next;
        ListNode(int v) { val = v; }
    }
    public static ListNode mergeTwoLists(ListNode a, ListNode b) {
        ListNode d = new ListNode(0), t = d;
        while (a != null && b != null) {
            if (a.val <= b.val) { t.next = a; a = a.next; }
            else { t.next = b; b = b.next; }
            t = t.next;
        }
        t.next = a != null ? a : b;
        return d.next;
    }
    static ListNode build(int[] a) {
        ListNode d = new ListNode(0), t = d;
        for (int x : a) { t.next = new ListNode(x); t = t.next; }
        return d.next;
    }
    static String str(ListNode h) {
        StringBuilder sb = new StringBuilder();
        for (; h != null; h = h.next) {
            sb.append(h.val);
            if (h.next != null) sb.append("->");
        }
        return sb.toString();
    }
    public static void main(String[] args) {
        String r1 = str(mergeTwoLists(build(new int[]{1, 2, 4}), build(new int[]{1, 3, 4})));
        System.out.println(r1);
        assert r1.equals("1->1->2->3->4->4");
        String r2 = str(mergeTwoLists(build(new int[]{}), build(new int[]{})));
        System.out.println("[" + r2 + "]");
        assert r2.equals("");
        String r3 = str(mergeTwoLists(build(new int[]{}), build(new int[]{0})));
        System.out.println(r3);
        assert r3.equals("0");
        System.out.println("合并两个有序链表：全部用例通过");
    }
}
', '链表', '简单', 34 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '合并两个有序链表');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '环形链表', '判断链表是否有环', '【题目】给定链表头节点 head，判断链表中是否存在环。

【思路】Floyd 判圈法：慢指针每次走 1 步，快指针每次走 2 步。若存在环，快指针迟早会在环内追上慢指针（相对速度为 1，环长有限）；若链表无环，快指针会先走到 null。此方法不需要哈希表，O(1) 空间。若要找入环点：相遇后让一个指针回到 head，两指针同速前进，再次相遇处即入环点（可证明：头到入环点距离等于相遇点到入环点的环内距离）。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) 循环条件 fast!=null && fast.next!=null，两个判空缺一不可；2) 判断相遇用引用相等 ==，不是值相等；3) 哈希表解法也能做但空间 O(n)，面试一般要求 O(1) 空间解法。', 'class Main {
    static class ListNode {
        int val;
        ListNode next;
        ListNode(int v) { val = v; }
    }
    public static boolean hasCycle(ListNode head) {
        ListNode slow = head, fast = head;
        while (fast != null && fast.next != null) {
            slow = slow.next;
            fast = fast.next.next;
            if (slow == fast) return true;
        }
        return false;
    }
    static ListNode build(int[] a) {
        ListNode d = new ListNode(0), t = d;
        for (int x : a) { t.next = new ListNode(x); t = t.next; }
        return d.next;
    }
    public static void main(String[] args) {
        ListNode h1 = build(new int[]{3, 2, 0, -4});
        ListNode tail = h1;
        while (tail.next != null) tail = tail.next;
        tail.next = h1.next;
        boolean r1 = hasCycle(h1);
        System.out.println(r1);
        assert r1;
        boolean r2 = hasCycle(build(new int[]{1, 2}));
        System.out.println(r2);
        assert !r2;
        boolean r3 = hasCycle(build(new int[]{1}));
        System.out.println(r3);
        assert !r3;
        System.out.println("环形链表：全部用例通过");
    }
}
', '快慢指针', '简单', 35 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '环形链表');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '相交链表', '找两条链表的相交节点', '【题目】给定两条单链表 headA、headB，若它们相交（共享某个节点，按引用计），返回相交的起始节点，否则返回 null。

【思路】双指针「换位对齐」：p 遍历 A 后接着遍历 B，q 遍历 B 后接着遍历 A。设 A、B 长度分别为 m、n，相交部分长 c，则 p 走 m+n-c 步、q 走 n+m-c 步后会在交点相遇；若不相交，两指针同时走完 m+n 步后同为 null，循环正常结束。巧妙之处在于两条路径总长相同，无需预先求长度或差值对齐。

【复杂度】时间 O(m+n)，空间 O(1)。

【易错点】1) 相交指节点引用相同，不是值相同，判断用 ==；2) 循环条件 while(p!=q)，p、q 同时为 null 时自然退出返回 null，正好覆盖不相交情形；3) 拼接顺序必须交叉（A 尾接 B、B 尾接 A），两边都走原链表是等不到对齐的。', 'class Main {
    static class ListNode {
        int val;
        ListNode next;
        ListNode(int v) { val = v; }
    }
    public static ListNode getIntersectionNode(ListNode a, ListNode b) {
        ListNode p = a, q = b;
        while (p != q) {
            p = p == null ? b : p.next;
            q = q == null ? a : q.next;
        }
        return p;
    }
    static ListNode build(int[] a) {
        ListNode d = new ListNode(0), t = d;
        for (int x : a) { t.next = new ListNode(x); t = t.next; }
        return d.next;
    }
    static ListNode concat(ListNode head, ListNode tail) {
        ListNode t = head;
        while (t.next != null) t = t.next;
        t.next = tail;
        return head;
    }
    public static void main(String[] args) {
        ListNode common = build(new int[]{8, 4, 5});
        ListNode a = concat(build(new int[]{4, 1}), common);
        ListNode b = concat(build(new int[]{5, 6, 1}), common);
        ListNode r1 = getIntersectionNode(a, b);
        System.out.println(r1 == null ? "null" : r1.val);
        assert r1 == common;
        ListNode r2 = getIntersectionNode(build(new int[]{1, 2}), build(new int[]{3}));
        System.out.println(r2 == null ? "null" : r2.val);
        assert r2 == null;
        ListNode one = build(new int[]{7});
        ListNode r3 = getIntersectionNode(one, one);
        System.out.println(r3 == null ? "null" : r3.val);
        assert r3 == one;
        System.out.println("相交链表：全部用例通过");
    }
}
', '链表', '简单', 36 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '相交链表');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '删除链表的倒数第N个节点', '删除链表倒数第 n 个节点', '【题目】给定链表 head 和整数 n，删除链表的倒数第 n 个节点并返回头节点。

【思路】一次遍历法：fast 先从 dummy 出发前进 n 步，然后 fast、slow 同步前进；当 fast 到达最后一个节点（fast.next==null）时，slow 正好停在待删节点的前驱，执行 slow.next=slow.next.next 即可。加 dummy 头节点是为了让「删除头节点」（n 等于链表长度）与其他情况统一处理。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) fast 从 dummy 而不是 head 出发走 n 步，否则删除倒数第 n 个时 slow 差一位；2) 同步循环的终止条件是 fast.next==null，写成 fast==null 会多走一步导致 slow 指向待删节点本身；3) n 等于链表长度时删的是头节点，dummy 保证不出错。', 'class Main {
    static class ListNode {
        int val;
        ListNode next;
        ListNode(int v) { val = v; }
    }
    public static ListNode removeNthFromEnd(ListNode head, int n) {
        ListNode d = new ListNode(0);
        d.next = head;
        ListNode fast = d, slow = d;
        for (int i = 0; i < n; i++) fast = fast.next;
        while (fast.next != null) {
            fast = fast.next;
            slow = slow.next;
        }
        slow.next = slow.next.next;
        return d.next;
    }
    static ListNode build(int[] a) {
        ListNode d = new ListNode(0), t = d;
        for (int x : a) { t.next = new ListNode(x); t = t.next; }
        return d.next;
    }
    static String str(ListNode h) {
        StringBuilder sb = new StringBuilder();
        for (; h != null; h = h.next) {
            sb.append(h.val);
            if (h.next != null) sb.append("->");
        }
        return sb.toString();
    }
    public static void main(String[] args) {
        String r1 = str(removeNthFromEnd(build(new int[]{1, 2, 3, 4, 5}), 2));
        System.out.println(r1);
        assert r1.equals("1->2->3->5");
        String r2 = str(removeNthFromEnd(build(new int[]{1}), 1));
        System.out.println("[" + r2 + "]");
        assert r2.equals("");
        String r3 = str(removeNthFromEnd(build(new int[]{1, 2}), 1));
        System.out.println(r3);
        assert r3.equals("1");
        System.out.println("删除链表的倒数第N个节点：全部用例通过");
    }
}
', '双指针', '简单', 37 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '删除链表的倒数第N个节点');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '两两交换链表中的节点', '交换链表中相邻的每对节点', '【题目】给定链表，两两交换相邻节点（只改指针不改值），如 1->2->3->4 变为 2->1->4->3。

【思路】设前置指针 p（初始为 dummy，dummy.next=head）。当 p.next 与 p.next.next 都存在时，记 a=p.next、b=a.next，做三步接线：a.next=b.next、b.next=a、p.next=b，完成一对交换；然后 p 前进到 a（交换后的第二个节点）继续处理下一对。哑节点让「交换头两个节点」与后面统一。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) 三根指针的修改顺序要按依赖关系来，先存好 b.next 再动 a.next 是本写法的安全点；2) p 前进到 a 而不是 b，因为交换后 a 才是新的一对的前驱；3) 奇数长度链表最后一个节点保持不动，循环条件已天然处理。', 'class Main {
    static class ListNode {
        int val;
        ListNode next;
        ListNode(int v) { val = v; }
    }
    public static ListNode swapPairs(ListNode head) {
        ListNode d = new ListNode(0);
        d.next = head;
        ListNode p = d;
        while (p.next != null && p.next.next != null) {
            ListNode a = p.next, b = a.next;
            a.next = b.next;
            b.next = a;
            p.next = b;
            p = a;
        }
        return d.next;
    }
    static ListNode build(int[] a) {
        ListNode d = new ListNode(0), t = d;
        for (int x : a) { t.next = new ListNode(x); t = t.next; }
        return d.next;
    }
    static String str(ListNode h) {
        StringBuilder sb = new StringBuilder();
        for (; h != null; h = h.next) {
            sb.append(h.val);
            if (h.next != null) sb.append("->");
        }
        return sb.toString();
    }
    public static void main(String[] args) {
        String r1 = str(swapPairs(build(new int[]{1, 2, 3, 4})));
        System.out.println(r1);
        assert r1.equals("2->1->4->3");
        String r2 = str(swapPairs(build(new int[]{1})));
        System.out.println(r2);
        assert r2.equals("1");
        String r3 = str(swapPairs(build(new int[]{1, 2, 3})));
        System.out.println(r3);
        assert r3.equals("2->1->3");
        System.out.println("两两交换链表中的节点：全部用例通过");
    }
}
', '链表', '中等', 38 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '两两交换链表中的节点');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', 'K个一组翻转链表', '每 k 个节点一组翻转链表', '【题目】把链表每 k 个节点分为一组并翻转，不足 k 个的尾部保持原样。只能改指针，不能改节点值。

【思路】在「反转链表」基础上加两层控制：1) 先用 kth 指针探路，确认从当前组起点开始有完整 k 个节点，不足直接结束；2) 把本组 [prevGroupEnd.next, kth] 原地反转——技巧是反转时 prev 初始化为 groupNext（kth.next），这样组内最后一个节点（原首节点）的 next 自动指向下一组头部；3) 接回：prevGroupEnd.next=kth，prevGroupEnd 移到本组尾（原首节点）。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) 反转循环的 prev 初始值是 groupNext 而不是 null，这是与本题最经典的易错点；2) 先保存 tmp=prevGroupEnd.next 再改链接，否则丢失组尾；3) 不足 k 个必须原样保留，探测失败直接 break。', 'class Main {
    static class ListNode {
        int val;
        ListNode next;
        ListNode(int v) { val = v; }
    }
    public static ListNode reverseKGroup(ListNode head, int k) {
        ListNode d = new ListNode(0);
        d.next = head;
        ListNode prevGroupEnd = d;
        while (true) {
            ListNode kth = prevGroupEnd;
            for (int i = 0; i < k && kth != null; i++) kth = kth.next;
            if (kth == null) break;
            ListNode groupNext = kth.next;
            ListNode prev = groupNext, cur = prevGroupEnd.next;
            while (cur != groupNext) {
                ListNode nxt = cur.next;
                cur.next = prev;
                prev = cur;
                cur = nxt;
            }
            ListNode tmp = prevGroupEnd.next;
            prevGroupEnd.next = kth;
            prevGroupEnd = tmp;
        }
        return d.next;
    }
    static ListNode build(int[] a) {
        ListNode d = new ListNode(0), t = d;
        for (int x : a) { t.next = new ListNode(x); t = t.next; }
        return d.next;
    }
    static String str(ListNode h) {
        StringBuilder sb = new StringBuilder();
        for (; h != null; h = h.next) {
            sb.append(h.val);
            if (h.next != null) sb.append("->");
        }
        return sb.toString();
    }
    public static void main(String[] args) {
        String r1 = str(reverseKGroup(build(new int[]{1, 2, 3, 4, 5}), 2));
        System.out.println(r1);
        assert r1.equals("2->1->4->3->5");
        String r2 = str(reverseKGroup(build(new int[]{1, 2, 3, 4, 5}), 3));
        System.out.println(r2);
        assert r2.equals("3->2->1->4->5");
        String r3 = str(reverseKGroup(build(new int[]{1, 2}), 2));
        System.out.println(r3);
        assert r3.equals("2->1");
        System.out.println("K个一组翻转链表：全部用例通过");
    }
}
', '链表', '困难', 39 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = 'K个一组翻转链表');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '回文链表', '判断链表是否回文', '【题目】给定链表头节点，判断它是否为回文链表（正读反读相同）。

【思路】三步走：1) 快慢指针找中点——fast 走两步 slow 走一步，fast 到尾时 slow 在中点（偶数长度时 slow 在后半段头部）；2) 反转后半段链表；3) 头指针与反转后的后半段头指针同步前进，逐值比较，全部相等即回文。不要求 O(1) 空间时也可以把值拷进数组再双指针判断，但 O(1) 空间版本更能体现链表功力。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) 找中点时 fast 初始为 head，循环条件 fast!=null && fast.next!=null，这样偶数长度 slow 恰好落在后半段起点；2) 后半段反转模板与「反转链表」完全一致；3) 比较只需遍历后半段长度，前半段走完时 prev 侧也恰好结束；4) 若要求恢复链表，比较完再把后半段反转回去。', 'class Main {
    static class ListNode {
        int val;
        ListNode next;
        ListNode(int v) { val = v; }
    }
    public static boolean isPalindrome(ListNode head) {
        ListNode slow = head, fast = head;
        while (fast != null && fast.next != null) {
            slow = slow.next;
            fast = fast.next.next;
        }
        ListNode prev = null;
        while (slow != null) {
            ListNode nxt = slow.next;
            slow.next = prev;
            prev = slow;
            slow = nxt;
        }
        ListNode p = head;
        while (prev != null) {
            if (p.val != prev.val) return false;
            p = p.next;
            prev = prev.next;
        }
        return true;
    }
    static ListNode build(int[] a) {
        ListNode d = new ListNode(0), t = d;
        for (int x : a) { t.next = new ListNode(x); t = t.next; }
        return d.next;
    }
    public static void main(String[] args) {
        boolean r1 = isPalindrome(build(new int[]{1, 2, 2, 1}));
        System.out.println(r1);
        assert r1;
        boolean r2 = isPalindrome(build(new int[]{1, 2}));
        System.out.println(r2);
        assert !r2;
        boolean r3 = isPalindrome(build(new int[]{1}));
        System.out.println(r3);
        assert r3;
        System.out.println("回文链表：全部用例通过");
    }
}
', '链表', '简单', 40 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '回文链表');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '链表的中间结点', '返回链表中间节点，偶数取第二个', '【题目】给定链表头节点，返回中间节点；若有两个中间节点（偶数长度），返回第二个。

【思路】快慢指针：slow 每次一步，fast 每次两步。fast 走到末尾时，slow 恰好走了全程一半，停在中间。当 fast 初始为 head、循环条件为 fast!=null && fast.next!=null 时，偶数长度 slow 停在两个中点中的第二个，正好符合题意。这是链表题最高频的基本功之一，中点思想也是归并排序链表、回文链表判断的前置步骤。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) 若想让偶数长度返回第一个中点，应把 fast 初始化为 head.next；2) 空链表按约定返回 null，本写法天然满足；3) 单节点返回自身。', 'class Main {
    static class ListNode {
        int val;
        ListNode next;
        ListNode(int v) { val = v; }
    }
    public static ListNode middleNode(ListNode head) {
        ListNode slow = head, fast = head;
        while (fast != null && fast.next != null) {
            slow = slow.next;
            fast = fast.next.next;
        }
        return slow;
    }
    static ListNode build(int[] a) {
        ListNode d = new ListNode(0), t = d;
        for (int x : a) { t.next = new ListNode(x); t = t.next; }
        return d.next;
    }
    public static void main(String[] args) {
        int r1 = middleNode(build(new int[]{1, 2, 3, 4, 5})).val;
        System.out.println(r1);
        assert r1 == 3;
        int r2 = middleNode(build(new int[]{1, 2, 3, 4, 5, 6})).val;
        System.out.println(r2);
        assert r2 == 4;
        int r3 = middleNode(build(new int[]{1})).val;
        System.out.println(r3);
        assert r3 == 1;
        System.out.println("链表的中间结点：全部用例通过");
    }
}
', '快慢指针', '简单', 41 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '链表的中间结点');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '排序链表', 'O(nlogn) 时间 O(1) 空间排序链表', '【题目】给定链表头节点，按升序排序并返回，要求 O(nlogn) 时间、O(1) 额外空间。

【思路】数组排序用快排/堆排方便随机访问，链表则天然适合归并：1) 快慢指针找中点，把链表断成两半；2) 递归分别排序两半；3) 合并两条有序链表（哑节点尾插法）。递归深度 O(logn)，若严格要求 O(1) 空间可改自底向上的迭代归并（按 1、2、4… 长度分段合并），面试中递归版通常可接受。

【复杂度】时间 O(nlogn)，空间 O(logn)（递归栈）。

【易错点】1) 断链前先保存 mid=slow.next，再 slow.next=null，顺序不能反；2) 找中点时 fast 从 head.next 出发，保证偶数长度时断点在前半段末尾，递归才能收敛；3) 合并时用哑节点简化头插，返回 d.next。', 'class Main {
    static class ListNode {
        int val;
        ListNode next;
        ListNode(int v) { val = v; }
    }
    public static ListNode sortList(ListNode head) {
        if (head == null || head.next == null) return head;
        ListNode slow = head, fast = head.next;
        while (fast != null && fast.next != null) {
            slow = slow.next;
            fast = fast.next.next;
        }
        ListNode mid = slow.next;
        slow.next = null;
        ListNode l = sortList(head);
        ListNode r = sortList(mid);
        ListNode d = new ListNode(0), t = d;
        while (l != null && r != null) {
            if (l.val <= r.val) { t.next = l; l = l.next; }
            else { t.next = r; r = r.next; }
            t = t.next;
        }
        t.next = l != null ? l : r;
        return d.next;
    }
    static ListNode build(int[] a) {
        ListNode d = new ListNode(0), t = d;
        for (int x : a) { t.next = new ListNode(x); t = t.next; }
        return d.next;
    }
    static String str(ListNode h) {
        StringBuilder sb = new StringBuilder();
        for (; h != null; h = h.next) {
            sb.append(h.val);
            if (h.next != null) sb.append("->");
        }
        return sb.toString();
    }
    public static void main(String[] args) {
        String r1 = str(sortList(build(new int[]{4, 2, 1, 3})));
        System.out.println(r1);
        assert r1.equals("1->2->3->4");
        String r2 = str(sortList(build(new int[]{-1, 5, 3, 4, 0})));
        System.out.println(r2);
        assert r2.equals("-1->0->3->4->5");
        String r3 = str(sortList(build(new int[]{})));
        System.out.println("[" + r3 + "]");
        assert r3.equals("");
        System.out.println("排序链表：全部用例通过");
    }
}
', '归并排序', '中等', 42 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '排序链表');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '复制带随机指针的链表', '深拷贝含 random 指针的链表', '【题目】链表节点除 next 外还有 random 指针指向任意节点或 null，要求深拷贝整条链表。

【思路】两趟哈希法：第一趟遍历原链表，为每个节点建一个同值新节点，存入 map（原节点 → 新节点）；第二趟再遍历，用 map 给新节点接上 next 和 random——新节点的 next 就是「原 next 的拷贝」，random 同理。null 在 HashMap 中 get 返回 null，天然正确。更省空间的做法是把拷贝节点插在原节点后面再拆分（交织法），O(1) 空间但代码更绕。

【复杂度】时间 O(n)，空间 O(n)。

【易错点】1) random 必须指向「拷贝节点」而不是原节点，这是本题核心考点；2) 新节点只能在 map 中创建一次，next 和 random 共享同一映射；3) 空链表直接返回 null；4) 拷贝出的节点引用必须与原图完全隔离，否则不算深拷贝。', 'import java.util.*;
class Main {
    static class Node {
        int val;
        Node next, random;
        Node(int v) { val = v; }
    }
    public static Node copyRandomList(Node head) {
        if (head == null) return null;
        Map<Node, Node> map = new HashMap<>();
        Node cur = head;
        while (cur != null) {
            map.put(cur, new Node(cur.val));
            cur = cur.next;
        }
        cur = head;
        while (cur != null) {
            map.get(cur).next = map.get(cur.next);
            map.get(cur).random = map.get(cur.random);
            cur = cur.next;
        }
        return map.get(head);
    }
    public static void main(String[] args) {
        Node n1 = new Node(1), n2 = new Node(2);
        n1.next = n2;
        n1.random = n2;
        n2.random = n1;
        Node c1 = copyRandomList(n1);
        System.out.println(c1.val + " " + c1.next.val);
        assert c1 != n1 && c1.val == 1 && c1.next.val == 2;
        assert c1.random == c1.next && c1.next.random == c1;
        Node s = new Node(5);
        s.random = s;
        Node c2 = copyRandomList(s);
        System.out.println(c2.val);
        assert c2 != s && c2.random == c2;
        Node c3 = copyRandomList(null);
        System.out.println(c3 == null);
        assert c3 == null;
        System.out.println("复制带随机指针的链表：全部用例通过");
    }
}
', '哈希表', '中等', 43 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '复制带随机指针的链表');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '奇偶链表', '奇数位节点在前偶数位在后重排链表', '【题目】把链表按节点序号重排：奇数位节点保持原顺序排前面，偶数位节点保持原顺序排后面，如 1->2->3->4->5 变为 1->3->5->2->4。要求 O(1) 空间。

【思路】用 odd、even 两根指针分别串起奇数链和偶数链：odd.next=even.next 把下一个奇数节点接过来，odd 前进；even.next=odd.next 把下一个偶数节点接过来，even 前进。循环结束时 odd 停在最后一个奇数节点，evenHead 记着偶数链头，最后 odd.next=evenHead 把两条链接起来。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) 循环条件是 even!=null && even.next!=null，写错会 NPE；2) 必须先保存 evenHead 再开始重排；3) 是「按序号」分组而不是按节点值的奇偶，别理解错题意；4) 空表和单节点直接返回即可，本写法天然兼容。', 'class Main {
    static class ListNode {
        int val;
        ListNode next;
        ListNode(int v) { val = v; }
    }
    public static ListNode oddEvenList(ListNode head) {
        if (head == null) return null;
        ListNode odd = head, even = head.next, evenHead = even;
        while (even != null && even.next != null) {
            odd.next = even.next;
            odd = odd.next;
            even.next = odd.next;
            even = even.next;
        }
        odd.next = evenHead;
        return head;
    }
    static ListNode build(int[] a) {
        ListNode d = new ListNode(0), t = d;
        for (int x : a) { t.next = new ListNode(x); t = t.next; }
        return d.next;
    }
    static String str(ListNode h) {
        StringBuilder sb = new StringBuilder();
        for (; h != null; h = h.next) {
            sb.append(h.val);
            if (h.next != null) sb.append("->");
        }
        return sb.toString();
    }
    public static void main(String[] args) {
        String r1 = str(oddEvenList(build(new int[]{1, 2, 3, 4, 5})));
        System.out.println(r1);
        assert r1.equals("1->3->5->2->4");
        String r2 = str(oddEvenList(build(new int[]{2, 1, 3, 5, 6, 4, 7})));
        System.out.println(r2);
        assert r2.equals("2->3->6->7->1->5->4");
        String r3 = str(oddEvenList(build(new int[]{1})));
        System.out.println(r3);
        assert r3.equals("1");
        System.out.println("奇偶链表：全部用例通过");
    }
}
', '链表', '简单', 44 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '奇偶链表');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '二叉树的最大深度', '求二叉树最大深度', '【题目】给定二叉树根节点，求最大深度（根到最远叶子节点的最长路径上的节点数）。

【思路】递归定义最自然：空树深度为 0；非空树的深度 = 1 + max(左子树深度, 右子树深度)。这正是「后序遍历」的思路——先拿到左右子树的结果再合并。也可以层序遍历（BFS）逐层计数，层数即深度。两种写法都常见，递归版三行代码是面试标准答案。

【复杂度】时间 O(n)，空间 O(h)，h 为树高（递归栈深度），最坏 O(n)。

【易错点】1) 空树返回 0 而不是 1；2) 深度按节点数计，不是边数；3) 递归必须有明确的终止条件（null 返回 0），否则栈溢出；4) 退化为链表状斜树时递归深度可能很深，实际工程可考虑 BFS。', 'import java.util.*;
class Main {
    static class TreeNode {
        int val;
        TreeNode left, right;
        TreeNode(int v) { val = v; }
    }
    public static int maxDepth(TreeNode root) {
        if (root == null) return 0;
        return 1 + Math.max(maxDepth(root.left), maxDepth(root.right));
    }
    static TreeNode build(Integer[] a) {
        if (a.length == 0 || a[0] == null) return null;
        TreeNode root = new TreeNode(a[0]);
        Queue<TreeNode> q = new ArrayDeque<>();
        q.offer(root);
        int i = 1;
        while (!q.isEmpty() && i < a.length) {
            TreeNode cur = q.poll();
            if (i < a.length && a[i] != null) { cur.left = new TreeNode(a[i]); q.offer(cur.left); }
            i++;
            if (i < a.length && a[i] != null) { cur.right = new TreeNode(a[i]); q.offer(cur.right); }
            i++;
        }
        return root;
    }
    public static void main(String[] args) {
        int r1 = maxDepth(build(new Integer[]{3, 9, 20, null, null, 15, 7}));
        System.out.println(r1);
        assert r1 == 3;
        int r2 = maxDepth(build(new Integer[]{1, null, 2}));
        System.out.println(r2);
        assert r2 == 2;
        int r3 = maxDepth(build(new Integer[]{}));
        System.out.println(r3);
        assert r3 == 0;
        System.out.println("二叉树的最大深度：全部用例通过");
    }
}
', '二叉树', '简单', 45 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '二叉树的最大深度');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '对称二叉树', '判断二叉树是否轴对称', '【题目】给定二叉树根节点，判断它是否关于根轴对称（镜像对称）。

【思路】把问题转化为「两棵树是否互为镜像」：左子树与右子树互为镜像 ⟺ 根值相等 且 左树的左子树与右树的右子树互为镜像 且 左树的右子树与右树的左子树互为镜像。写成一个双参数递归函数 mirror(a,b)：都空返回 true，一空一不空返回 false，值不等返回 false，否则递归比较外侧对与内侧对。整树对称即 mirror(root.left, root.right)。

【复杂度】时间 O(n)，空间 O(h)。

【易错点】1) 比较的是「外侧配外侧、内侧配内侧」：a.left 对 b.right，a.right 对 b.left，配错是最常见错误；2) 只比较值不够，结构也要对称，递归的空判断已覆盖；3) 也可用迭代 + 队列成对出队，避免深递归。', 'import java.util.*;
class Main {
    static class TreeNode {
        int val;
        TreeNode left, right;
        TreeNode(int v) { val = v; }
    }
    public static boolean isSymmetric(TreeNode root) {
        return root == null || mirror(root.left, root.right);
    }
    static boolean mirror(TreeNode a, TreeNode b) {
        if (a == null && b == null) return true;
        if (a == null || b == null) return false;
        return a.val == b.val && mirror(a.left, b.right) && mirror(a.right, b.left);
    }
    static TreeNode build(Integer[] a) {
        if (a.length == 0 || a[0] == null) return null;
        TreeNode root = new TreeNode(a[0]);
        Queue<TreeNode> q = new ArrayDeque<>();
        q.offer(root);
        int i = 1;
        while (!q.isEmpty() && i < a.length) {
            TreeNode cur = q.poll();
            if (i < a.length && a[i] != null) { cur.left = new TreeNode(a[i]); q.offer(cur.left); }
            i++;
            if (i < a.length && a[i] != null) { cur.right = new TreeNode(a[i]); q.offer(cur.right); }
            i++;
        }
        return root;
    }
    public static void main(String[] args) {
        boolean r1 = isSymmetric(build(new Integer[]{1, 2, 2, 3, 4, 4, 3}));
        System.out.println(r1);
        assert r1;
        boolean r2 = isSymmetric(build(new Integer[]{1, 2, 2, null, 3, null, 3}));
        System.out.println(r2);
        assert !r2;
        boolean r3 = isSymmetric(build(new Integer[]{1}));
        System.out.println(r3);
        assert r3;
        System.out.println("对称二叉树：全部用例通过");
    }
}
', '二叉树', '简单', 46 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '对称二叉树');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '二叉树的层序遍历', '逐层返回二叉树节点值', '【题目】给定二叉树根节点，逐层从左到右返回节点值，结果是二维列表，如 [[3],[9,20],[15,7]]。

【思路】BFS 标准模板：队列存当前层节点。关键在于「分层」——每轮循环先把当前队列大小 size 记下来，然后恰好弹出 size 个节点，这 size 个就是同一层的全部节点；弹出时把它们的子节点入队，正好构成下一层。用 for(i<size) 控制本轮出队数量是分层 BFS 的通用技巧，N 叉树、网格 BFS 分层都靠它。

【复杂度】时间 O(n)，空间 O(w)，w 为最大层宽，最坏 O(n)。

【易错点】1) size 必须在出队循环前一次性取好，边出队边取 size 会把下一层也卷进来；2) 入队前判空；3) 空树返回空列表而不是包含空列表的列表；4) 队列用 ArrayDeque，别用已被淘汰的 Stack/LinkedList 组合写法。', 'import java.util.*;
class Main {
    static class TreeNode {
        int val;
        TreeNode left, right;
        TreeNode(int v) { val = v; }
    }
    public static List<List<Integer>> levelOrder(TreeNode root) {
        List<List<Integer>> ans = new ArrayList<>();
        if (root == null) return ans;
        Queue<TreeNode> q = new ArrayDeque<>();
        q.offer(root);
        while (!q.isEmpty()) {
            int size = q.size();
            List<Integer> level = new ArrayList<>();
            for (int i = 0; i < size; i++) {
                TreeNode cur = q.poll();
                level.add(cur.val);
                if (cur.left != null) q.offer(cur.left);
                if (cur.right != null) q.offer(cur.right);
            }
            ans.add(level);
        }
        return ans;
    }
    static TreeNode build(Integer[] a) {
        if (a.length == 0 || a[0] == null) return null;
        TreeNode root = new TreeNode(a[0]);
        Queue<TreeNode> q = new ArrayDeque<>();
        q.offer(root);
        int i = 1;
        while (!q.isEmpty() && i < a.length) {
            TreeNode cur = q.poll();
            if (i < a.length && a[i] != null) { cur.left = new TreeNode(a[i]); q.offer(cur.left); }
            i++;
            if (i < a.length && a[i] != null) { cur.right = new TreeNode(a[i]); q.offer(cur.right); }
            i++;
        }
        return root;
    }
    public static void main(String[] args) {
        List<List<Integer>> r1 = levelOrder(build(new Integer[]{3, 9, 20, null, null, 15, 7}));
        System.out.println(r1);
        assert r1.toString().equals("[[3], [9, 20], [15, 7]]");
        List<List<Integer>> r2 = levelOrder(build(new Integer[]{}));
        System.out.println(r2);
        assert r2.isEmpty();
        List<List<Integer>> r3 = levelOrder(build(new Integer[]{1}));
        System.out.println(r3);
        assert r3.toString().equals("[[1]]");
        System.out.println("二叉树的层序遍历：全部用例通过");
    }
}
', 'BFS', '中等', 47 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '二叉树的层序遍历');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '二叉树的最近公共祖先', '求二叉树中两节点的最近公共祖先', '【题目】给定二叉树及其中两个节点 p、q（都在树中），找它们的最近公共祖先（可以是自身）。

【思路】后序递归：函数定义「在以 root 为根的树中找 p、q 的 LCA」。root 为空或 root 就是 p/q 时直接返回 root。否则递归左右子树：若左右都返回非空，说明 p、q 分居两侧，root 就是 LCA；只有一侧非空，说明 p、q 都在那一侧（或那一侧找到了其中一个），把该侧结果向上传递。这个「左右各交一个就报根」的结构非常精炼。

【复杂度】时间 O(n)，空间 O(h)。

【易错点】1) 返回条件 root==p||root==q 放在最前，允许祖先即自身的情形；2) 题目保证 p、q 都在树中，若不保证需额外校验；3) 返回值语义要统一：返回「以 root 为根能看到的 p/q 或 LCA」，理解语义比背代码重要；4) 若是有父指针或 BST 场景有更优解，本题是一般二叉树。', 'import java.util.*;
class Main {
    static class TreeNode {
        int val;
        TreeNode left, right;
        TreeNode(int v) { val = v; }
    }
    public static TreeNode lowestCommonAncestor(TreeNode root, TreeNode p, TreeNode q) {
        if (root == null || root == p || root == q) return root;
        TreeNode l = lowestCommonAncestor(root.left, p, q);
        TreeNode r = lowestCommonAncestor(root.right, p, q);
        if (l != null && r != null) return root;
        return l != null ? l : r;
    }
    static TreeNode build(Integer[] a) {
        if (a.length == 0 || a[0] == null) return null;
        TreeNode root = new TreeNode(a[0]);
        Queue<TreeNode> q = new ArrayDeque<>();
        q.offer(root);
        int i = 1;
        while (!q.isEmpty() && i < a.length) {
            TreeNode cur = q.poll();
            if (i < a.length && a[i] != null) { cur.left = new TreeNode(a[i]); q.offer(cur.left); }
            i++;
            if (i < a.length && a[i] != null) { cur.right = new TreeNode(a[i]); q.offer(cur.right); }
            i++;
        }
        return root;
    }
    public static void main(String[] args) {
        TreeNode root = build(new Integer[]{3, 5, 1, 6, 2, 0, 8, null, null, 7, 4});
        TreeNode p5 = root.left, q1 = root.right, q4 = root.left.right.right;
        TreeNode r1 = lowestCommonAncestor(root, p5, q1);
        System.out.println(r1.val);
        assert r1.val == 3;
        TreeNode r2 = lowestCommonAncestor(root, p5, q4);
        System.out.println(r2.val);
        assert r2 == p5;
        TreeNode r3 = lowestCommonAncestor(root, q4, q1);
        System.out.println(r3.val);
        assert r3.val == 3;
        System.out.println("二叉树的最近公共祖先：全部用例通过");
    }
}
', '二叉树', '中等', 48 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '二叉树的最近公共祖先');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '二叉树的直径', '求二叉树最长路径的边数', '【题目】二叉树的直径是任意两节点间最长路径的边数，该路径不一定经过根。

【思路】对任意节点，经过它的最长路径 = 左子树深度 + 右子树深度。于是写 depth(node) 递归函数：返回节点深度 1+max(l,r) 的同时，用全局变量更新 l+r 的最大值。这就是「在求高度的顺带算直径」的后序遍历技巧——函数返回值服务父节点，全局变量收集沿途最优解。同类技巧还出现在「二叉树的最大路径和」中。

【复杂度】时间 O(n)，空间 O(h)。

【易错点】1) 直径按边数计，左右深度之和恰好是边数，不要再加 1；2) 最优点可能在任意子树，必须在每个节点都更新全局最大值，而不是只看根；3) 全局变量每次调用前重置为 0，避免多次调用串味；4) 空树直径为 0。', 'import java.util.*;
class Main {
    static class TreeNode {
        int val;
        TreeNode left, right;
        TreeNode(int v) { val = v; }
    }
    static int best;
    public static int diameterOfBinaryTree(TreeNode root) {
        best = 0;
        depth(root);
        return best;
    }
    static int depth(TreeNode node) {
        if (node == null) return 0;
        int l = depth(node.left);
        int r = depth(node.right);
        best = Math.max(best, l + r);
        return 1 + Math.max(l, r);
    }
    static TreeNode build(Integer[] a) {
        if (a.length == 0 || a[0] == null) return null;
        TreeNode root = new TreeNode(a[0]);
        Queue<TreeNode> q = new ArrayDeque<>();
        q.offer(root);
        int i = 1;
        while (!q.isEmpty() && i < a.length) {
            TreeNode cur = q.poll();
            if (i < a.length && a[i] != null) { cur.left = new TreeNode(a[i]); q.offer(cur.left); }
            i++;
            if (i < a.length && a[i] != null) { cur.right = new TreeNode(a[i]); q.offer(cur.right); }
            i++;
        }
        return root;
    }
    public static void main(String[] args) {
        int r1 = diameterOfBinaryTree(build(new Integer[]{1, 2, 3, 4, 5}));
        System.out.println(r1);
        assert r1 == 3;
        int r2 = diameterOfBinaryTree(build(new Integer[]{1, 2}));
        System.out.println(r2);
        assert r2 == 1;
        int r3 = diameterOfBinaryTree(build(new Integer[]{1}));
        System.out.println(r3);
        assert r3 == 0;
        System.out.println("二叉树的直径：全部用例通过");
    }
}
', '二叉树', '简单', 49 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '二叉树的直径');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '路径总和', '判断是否存在根到叶的和为目标值的路径', '【题目】给定二叉树和整数 targetSum，判断是否存在从根到叶子的路径，路径上节点值之和等于 targetSum。

【思路】DFS 递归 + 目标值递减：每下沉一层就把 targetSum 减去当前节点值；到达叶子节点时检查剩余值是否恰好等于叶子值。任一子树返回 true 整体即 true。也可以反过来做累加（携带当前路径和），两种写法等价。注意判定条件必须落在「叶子」上，中途相等不算。

【复杂度】时间 O(n)，空间 O(h)。

【易错点】1) 必须到叶子节点才判定相等，非叶子提前判等会误判；2) 空树直接 false，即使 targetSum 为 0；3) 节点值可正可负，不能靠「和已超过目标」剪枝（除非题目保证非负）；4) 递归时传 targetSum-root.val，不要修改共享变量。', 'import java.util.*;
class Main {
    static class TreeNode {
        int val;
        TreeNode left, right;
        TreeNode(int v) { val = v; }
    }
    public static boolean hasPathSum(TreeNode root, int targetSum) {
        if (root == null) return false;
        if (root.left == null && root.right == null) return targetSum == root.val;
        return hasPathSum(root.left, targetSum - root.val)
            || hasPathSum(root.right, targetSum - root.val);
    }
    static TreeNode build(Integer[] a) {
        if (a.length == 0 || a[0] == null) return null;
        TreeNode root = new TreeNode(a[0]);
        Queue<TreeNode> q = new ArrayDeque<>();
        q.offer(root);
        int i = 1;
        while (!q.isEmpty() && i < a.length) {
            TreeNode cur = q.poll();
            if (i < a.length && a[i] != null) { cur.left = new TreeNode(a[i]); q.offer(cur.left); }
            i++;
            if (i < a.length && a[i] != null) { cur.right = new TreeNode(a[i]); q.offer(cur.right); }
            i++;
        }
        return root;
    }
    public static void main(String[] args) {
        TreeNode t1 = build(new Integer[]{5, 4, 8, 11, null, 13, 4, 7, 2, null, null, null, 1});
        boolean r1 = hasPathSum(t1, 22);
        System.out.println(r1);
        assert r1;
        boolean r2 = hasPathSum(build(new Integer[]{1, 2, 3}), 5);
        System.out.println(r2);
        assert !r2;
        boolean r3 = hasPathSum(build(new Integer[]{}), 0);
        System.out.println(r3);
        assert !r3;
        System.out.println("路径总和：全部用例通过");
    }
}
', 'DFS', '简单', 50 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '路径总和');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '二叉树的序列化与反序列化', '设计二叉树的序列化与反序列化算法', '【题目】设计算法把二叉树序列化为字符串，并能从该字符串还原出结构完全相同的二叉树。

【思路】前序遍历 + 空标记：序列化时按「根,左,右」输出，空节点记为 N，用逗号分隔，如 1,2,N,N,3,N,N,。反序列化时按逗号切分，用游标依次消费：读到 N 返回 null，否则建节点并递归挂左右子树。前序序列先根后子，天然递归友好，空标记则保留了完整结构信息（缺了它，"1,2" 无法区分 2 是左还是右孩子）。

【复杂度】序列化与反序列化均为 O(n) 时间、O(n) 空间。

【易错点】1) 空节点必须显式占位，这是最易漏的点；2) 递归消费游标要按引用或成员变量共享，本例用静态字段 idx；3) split 会丢弃尾部空串，但每个 token 后都带逗号时不受影响；4) 值可能含分隔符时需转义，本题值为整数无需处理。', 'import java.util.*;
class Main {
    static class TreeNode {
        int val;
        TreeNode left, right;
        TreeNode(int v) { val = v; }
    }
    public static String serialize(TreeNode root) {
        StringBuilder sb = new StringBuilder();
        pre(root, sb);
        return sb.toString();
    }
    static void pre(TreeNode node, StringBuilder sb) {
        if (node == null) { sb.append("N,"); return; }
        sb.append(node.val).append('','');
        pre(node.left, sb);
        pre(node.right, sb);
    }
    static int idx;
    public static TreeNode deserialize(String data) {
        idx = 0;
        return build(data.split(","));
    }
    static TreeNode build(String[] parts) {
        String cur = parts[idx++];
        if (cur.equals("N")) return null;
        TreeNode node = new TreeNode(Integer.parseInt(cur));
        node.left = build(parts);
        node.right = build(parts);
        return node;
    }
    static TreeNode buildTree(Integer[] a) {
        if (a.length == 0 || a[0] == null) return null;
        TreeNode root = new TreeNode(a[0]);
        Queue<TreeNode> q = new ArrayDeque<>();
        q.offer(root);
        int i = 1;
        while (!q.isEmpty() && i < a.length) {
            TreeNode cur = q.poll();
            if (i < a.length && a[i] != null) { cur.left = new TreeNode(a[i]); q.offer(cur.left); }
            i++;
            if (i < a.length && a[i] != null) { cur.right = new TreeNode(a[i]); q.offer(cur.right); }
            i++;
        }
        return root;
    }
    public static void main(String[] args) {
        TreeNode t1 = buildTree(new Integer[]{1, 2, 3, null, null, 4, 5});
        String s1 = serialize(t1);
        System.out.println(s1);
        assert serialize(deserialize(s1)).equals(s1);
        String s2 = serialize(null);
        System.out.println(s2);
        assert s2.equals("N,") && deserialize(s2) == null;
        TreeNode t3 = buildTree(new Integer[]{1, null, 2});
        String s3 = serialize(t3);
        System.out.println(s3);
        assert serialize(deserialize(s3)).equals(s3);
        System.out.println("二叉树的序列化与反序列化：全部用例通过");
    }
}
', '二叉树', '困难', 51 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '二叉树的序列化与反序列化');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '验证二叉搜索树', '判断二叉树是否为合法 BST', '【题目】给定二叉树，判断它是否为合法二叉搜索树：左子树所有值 < 根值 < 右子树所有值，且左右子树本身也是 BST。

【思路】只比较父子节点值是不够的（如根 5、左孩子 1、1 的右孩子 6，6 比 5 大却藏在左子树）。正确做法是携带上下界递归：节点值必须落在开区间 (lo,hi) 内；递归左子树时上界收紧为当前值，递归右子树时下界收紧为当前值。任一处违反即 false。中序遍历输出严格递增也可判定，等价。

【复杂度】时间 O(n)，空间 O(h)。

【易错点】1) 上下界要用 long（或特判），因为节点值本身可能等于 Integer.MIN_VALUE/MAX_VALUE，用 int 边界会误判；2) 是开区间，相等即非法（BST 不允许重复值）；3) 「左子树最大值 < 根 < 右子树最小值」的整体约束必须传递到所有后代，仅靠父子比较是经典错误。', 'import java.util.*;
class Main {
    static class TreeNode {
        int val;
        TreeNode left, right;
        TreeNode(int v) { val = v; }
    }
    public static boolean isValidBST(TreeNode root) {
        return check(root, Long.MIN_VALUE, Long.MAX_VALUE);
    }
    static boolean check(TreeNode node, long lo, long hi) {
        if (node == null) return true;
        if (node.val <= lo || node.val >= hi) return false;
        return check(node.left, lo, node.val) && check(node.right, node.val, hi);
    }
    static TreeNode build(Integer[] a) {
        if (a.length == 0 || a[0] == null) return null;
        TreeNode root = new TreeNode(a[0]);
        Queue<TreeNode> q = new ArrayDeque<>();
        q.offer(root);
        int i = 1;
        while (!q.isEmpty() && i < a.length) {
            TreeNode cur = q.poll();
            if (i < a.length && a[i] != null) { cur.left = new TreeNode(a[i]); q.offer(cur.left); }
            i++;
            if (i < a.length && a[i] != null) { cur.right = new TreeNode(a[i]); q.offer(cur.right); }
            i++;
        }
        return root;
    }
    public static void main(String[] args) {
        boolean r1 = isValidBST(build(new Integer[]{2, 1, 3}));
        System.out.println(r1);
        assert r1;
        boolean r2 = isValidBST(build(new Integer[]{5, 1, 4, null, null, 3, 6}));
        System.out.println(r2);
        assert !r2;
        boolean r3 = isValidBST(build(new Integer[]{1, 1}));
        System.out.println(r3);
        assert !r3;
        System.out.println("验证二叉搜索树：全部用例通过");
    }
}
', '二叉搜索树', '中等', 52 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '验证二叉搜索树');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '二叉搜索树中第K小的元素', '求 BST 中第 k 小的值', '【题目】给定二叉搜索树和整数 k，返回树中第 k 小的元素（1-indexed）。

【思路】BST 的中序遍历是有序序列，第 k 小就是中序第 k 个节点。用迭代中序：栈 + cur 指针，一路向左入栈，弹栈时计数，数到 k 就返回值，然后转向右子树。迭代版可以在数到 k 时提前结束，平均不必遍历全树。若同一棵树要频繁查询第 k 小，可在节点中维护子树大小，把查询降到 O(h)。

【复杂度】时间 O(h+k)，空间 O(h)。

【易错点】1) 中序是「左-根-右」，先一路压左链再弹栈处理根；2) k 从 1 开始计数，--k==0 时返回；3) 递归写法要注意不能提前终止时仍需遍历，迭代更灵活；4) 题目保证 k 合法，否则返回约定值即可。', 'import java.util.*;
class Main {
    static class TreeNode {
        int val;
        TreeNode left, right;
        TreeNode(int v) { val = v; }
    }
    public static int kthSmallest(TreeNode root, int k) {
        Deque<TreeNode> stack = new ArrayDeque<>();
        TreeNode cur = root;
        while (cur != null || !stack.isEmpty()) {
            while (cur != null) {
                stack.push(cur);
                cur = cur.left;
            }
            cur = stack.pop();
            if (--k == 0) return cur.val;
            cur = cur.right;
        }
        return -1;
    }
    static TreeNode build(Integer[] a) {
        if (a.length == 0 || a[0] == null) return null;
        TreeNode root = new TreeNode(a[0]);
        Queue<TreeNode> q = new ArrayDeque<>();
        q.offer(root);
        int i = 1;
        while (!q.isEmpty() && i < a.length) {
            TreeNode cur = q.poll();
            if (i < a.length && a[i] != null) { cur.left = new TreeNode(a[i]); q.offer(cur.left); }
            i++;
            if (i < a.length && a[i] != null) { cur.right = new TreeNode(a[i]); q.offer(cur.right); }
            i++;
        }
        return root;
    }
    public static void main(String[] args) {
        int r1 = kthSmallest(build(new Integer[]{3, 1, 4, null, 2}), 1);
        System.out.println(r1);
        assert r1 == 1;
        int r2 = kthSmallest(build(new Integer[]{5, 3, 6, 2, 4, null, null, 1}), 3);
        System.out.println(r2);
        assert r2 == 3;
        int r3 = kthSmallest(build(new Integer[]{1}), 1);
        System.out.println(r3);
        assert r3 == 1;
        System.out.println("二叉搜索树中第K小的元素：全部用例通过");
    }
}
', '二叉搜索树', '中等', 53 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '二叉搜索树中第K小的元素');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '从前序与中序遍历构造二叉树', '由前序和中序序列重建二叉树', '【题目】给定前序遍历 preorder 和中序遍历 inorder（无重复元素），重建二叉树。

【思路】前序首元素必为根；根在中序中的位置 pos 把中序分成左子树部分（长度 leftSize=pos-il）和右子树部分。于是前序中紧随根的 leftSize 个元素属于左子树，其余属于右子树，递归构建即可。用哈希表预存「中序值 → 下标」，把每次查找根的 O(n) 降到 O(1)，总复杂度 O(n)。

【复杂度】时间 O(n)，空间 O(n)。

【易错点】1) 切分依据是 leftSize 而不是猜中点，四个区间边界 [pl+1, pl+leftSize]、[pl+leftSize+1, pr] 要推一遍再写；2) 下标映射必须建立在 inorder 上；3) 递归终止 pl>pr；4) 与「中序+后序」版本对比记忆：后序取根在末尾，切分思路相同。', 'import java.util.*;
class Main {
    static class TreeNode {
        int val;
        TreeNode left, right;
        TreeNode(int v) { val = v; }
    }
    static Map<Integer, Integer> idx;
    public static TreeNode buildTree(int[] preorder, int[] inorder) {
        idx = new HashMap<>();
        for (int i = 0; i < inorder.length; i++) idx.put(inorder[i], i);
        return build(preorder, 0, preorder.length - 1, 0);
    }
    static TreeNode build(int[] pre, int pl, int pr, int il) {
        if (pl > pr) return null;
        TreeNode root = new TreeNode(pre[pl]);
        int pos = idx.get(pre[pl]);
        int leftSize = pos - il;
        root.left = build(pre, pl + 1, pl + leftSize, il);
        root.right = build(pre, pl + leftSize + 1, pr, pos + 1);
        return root;
    }
    static String preStr(TreeNode r) {
        StringBuilder sb = new StringBuilder();
        pre(r, sb);
        return sb.toString().trim();
    }
    static void pre(TreeNode r, StringBuilder sb) {
        if (r == null) return;
        sb.append(r.val).append('' '');
        pre(r.left, sb);
        pre(r.right, sb);
    }
    public static void main(String[] args) {
        TreeNode t1 = buildTree(new int[]{3, 9, 20, 15, 7}, new int[]{9, 3, 15, 20, 7});
        String r1 = preStr(t1);
        System.out.println(r1);
        assert r1.equals("3 9 20 15 7");
        TreeNode t2 = buildTree(new int[]{1, 2}, new int[]{2, 1});
        String r2 = preStr(t2);
        System.out.println(r2);
        assert r2.equals("1 2");
        TreeNode t3 = buildTree(new int[]{1}, new int[]{1});
        String r3 = preStr(t3);
        System.out.println(r3);
        assert r3.equals("1");
        System.out.println("从前序与中序遍历构造二叉树：全部用例通过");
    }
}
', '二叉树', '中等', 54 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '从前序与中序遍历构造二叉树');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '二叉树的最大路径和', '求任意两节点路径的最大节点和', '【题目】二叉树中路径是任意两节点间经过的节点序列（每节点至多一次），路径和为节点值之和，求最大路径和。节点值可为负。

【思路】对每个节点，「经过它并拐一个弯」的路径和 = 自身值 + 左支最大贡献 + 右支最大贡献，其中负贡献按 0 计（不如不要）。递归函数 gain(node) 返回「以 node 为端点向下延伸的最大贡献」= node.val + max(0, 左右贡献较大者)，同时在每个节点用全局变量尝试更新答案。返回值服务父节点，全局值收集「拐弯」最优，二者缺一不可。

【复杂度】时间 O(n)，空间 O(h)。

【易错点】1) 全局 best 初值必须是 -∞ 而不是 0，否则全负树会错返回 0；2) 负贡献取 0 的剪枝只对「向上提供」的部分成立，拐弯处的节点值本身再负也要算；3) 每个节点都要尝试更新 best，最优路径可能不经过根。', 'import java.util.*;
class Main {
    static class TreeNode {
        int val;
        TreeNode left, right;
        TreeNode(int v) { val = v; }
    }
    static int best;
    public static int maxPathSum(TreeNode root) {
        best = Integer.MIN_VALUE;
        gain(root);
        return best;
    }
    static int gain(TreeNode node) {
        if (node == null) return 0;
        int l = Math.max(0, gain(node.left));
        int r = Math.max(0, gain(node.right));
        best = Math.max(best, node.val + l + r);
        return node.val + Math.max(l, r);
    }
    static TreeNode build(Integer[] a) {
        if (a.length == 0 || a[0] == null) return null;
        TreeNode root = new TreeNode(a[0]);
        Queue<TreeNode> q = new ArrayDeque<>();
        q.offer(root);
        int i = 1;
        while (!q.isEmpty() && i < a.length) {
            TreeNode cur = q.poll();
            if (i < a.length && a[i] != null) { cur.left = new TreeNode(a[i]); q.offer(cur.left); }
            i++;
            if (i < a.length && a[i] != null) { cur.right = new TreeNode(a[i]); q.offer(cur.right); }
            i++;
        }
        return root;
    }
    public static void main(String[] args) {
        int r1 = maxPathSum(build(new Integer[]{1, 2, 3}));
        System.out.println(r1);
        assert r1 == 6;
        int r2 = maxPathSum(build(new Integer[]{-10, 9, 20, null, null, 15, 7}));
        System.out.println(r2);
        assert r2 == 42;
        int r3 = maxPathSum(build(new Integer[]{-3}));
        System.out.println(r3);
        assert r3 == -3;
        System.out.println("二叉树的最大路径和：全部用例通过");
    }
}
', '二叉树', '困难', 55 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '二叉树的最大路径和');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '翻转二叉树', '交换每个节点的左右子树', '【题目】给定二叉树根节点，翻转它（每个节点的左右子树互换）并返回根。

【思路】递归三行：空树返回 null；否则先交换左右孩子指针，再递归翻转左右子树。先交换还是先递归都可以——递归的对象是交换后的新左/右子树，顺序不影响正确性。这就是著名的「Homebrew 删库跑路」梗出处题，本身是对递归分治最纯粹的练习。

【复杂度】时间 O(n)，空间 O(h)。

【易错点】1) 交换要用临时变量，直接 root.left=root.right 会丢子树；2) 递归必须对两个孩子都调用，漏一个就只翻了一半；3) 返回 root 供上层挂接；4) 也可 BFS 迭代：队列逐层出队并交换左右指针。', 'import java.util.*;
class Main {
    static class TreeNode {
        int val;
        TreeNode left, right;
        TreeNode(int v) { val = v; }
    }
    public static TreeNode invertTree(TreeNode root) {
        if (root == null) return null;
        TreeNode tmp = root.left;
        root.left = invertTree(root.right);
        root.right = invertTree(tmp);
        return root;
    }
    static TreeNode build(Integer[] a) {
        if (a.length == 0 || a[0] == null) return null;
        TreeNode root = new TreeNode(a[0]);
        Queue<TreeNode> q = new ArrayDeque<>();
        q.offer(root);
        int i = 1;
        while (!q.isEmpty() && i < a.length) {
            TreeNode cur = q.poll();
            if (i < a.length && a[i] != null) { cur.left = new TreeNode(a[i]); q.offer(cur.left); }
            i++;
            if (i < a.length && a[i] != null) { cur.right = new TreeNode(a[i]); q.offer(cur.right); }
            i++;
        }
        return root;
    }
    static String levelStr(TreeNode root) {
        StringBuilder sb = new StringBuilder();
        Queue<TreeNode> q = new ArrayDeque<>();
        if (root != null) q.offer(root);
        while (!q.isEmpty()) {
            TreeNode cur = q.poll();
            sb.append(cur.val).append('' '');
            if (cur.left != null) q.offer(cur.left);
            if (cur.right != null) q.offer(cur.right);
        }
        return sb.toString().trim();
    }
    public static void main(String[] args) {
        String r1 = levelStr(invertTree(build(new Integer[]{4, 2, 7, 1, 3, 6, 9})));
        System.out.println(r1);
        assert r1.equals("4 7 2 9 6 3 1");
        String r2 = levelStr(invertTree(build(new Integer[]{2, 1, 3})));
        System.out.println(r2);
        assert r2.equals("2 3 1");
        String r3 = levelStr(invertTree(build(new Integer[]{})));
        System.out.println("[" + r3 + "]");
        assert r3.equals("");
        System.out.println("翻转二叉树：全部用例通过");
    }
}
', '二叉树', '简单', 56 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '翻转二叉树');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '二叉树的右视图', '返回每层最右侧节点的值', '【题目】给定二叉树，想象站在它右侧，自顶向下返回能看到的节点值列表。

【思路】右视图 = 每层的第一个「被看到」的节点。DFS 先右后左：维护 depth 与结果列表，当 depth==ans.size() 说明这是该层第一次到达的节点，记录之。因为先递归右子树，每层最先到达的必然是最右节点。BFS 版本则更直观：层序遍历时每层取最后一个节点。两种写法都该会。

【复杂度】时间 O(n)，空间 O(h)（DFS 栈）。

【易错点】1) 必须「先右后左」，先左后右得到的其实是左视图；2) 判定条件 depth==ans.size() 而不是 >=，每层只记一次；3) 树不对称时右视图不等于「每层最右孩子」，比如只有左链时右视图就是这条左链，DFS 写法天然正确。', 'import java.util.*;
class Main {
    static class TreeNode {
        int val;
        TreeNode left, right;
        TreeNode(int v) { val = v; }
    }
    public static List<Integer> rightSideView(TreeNode root) {
        List<Integer> ans = new ArrayList<>();
        dfs(root, 0, ans);
        return ans;
    }
    static void dfs(TreeNode node, int depth, List<Integer> ans) {
        if (node == null) return;
        if (depth == ans.size()) ans.add(node.val);
        dfs(node.right, depth + 1, ans);
        dfs(node.left, depth + 1, ans);
    }
    static TreeNode build(Integer[] a) {
        if (a.length == 0 || a[0] == null) return null;
        TreeNode root = new TreeNode(a[0]);
        Queue<TreeNode> q = new ArrayDeque<>();
        q.offer(root);
        int i = 1;
        while (!q.isEmpty() && i < a.length) {
            TreeNode cur = q.poll();
            if (i < a.length && a[i] != null) { cur.left = new TreeNode(a[i]); q.offer(cur.left); }
            i++;
            if (i < a.length && a[i] != null) { cur.right = new TreeNode(a[i]); q.offer(cur.right); }
            i++;
        }
        return root;
    }
    public static void main(String[] args) {
        List<Integer> r1 = rightSideView(build(new Integer[]{1, 2, 3, null, 5, null, 4}));
        System.out.println(r1);
        assert r1.toString().equals("[1, 3, 4]");
        List<Integer> r2 = rightSideView(build(new Integer[]{1, null, 3}));
        System.out.println(r2);
        assert r2.toString().equals("[1, 3]");
        List<Integer> r3 = rightSideView(build(new Integer[]{}));
        System.out.println(r3);
        assert r3.isEmpty();
        System.out.println("二叉树的右视图：全部用例通过");
    }
}
', 'DFS', '中等', 57 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '二叉树的右视图');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '二叉树展开为链表', '原地前序展开二叉树为右斜链表', '【题目】把二叉树原地展开为单链表：所有 left 置空，right 按前序遍历顺序串联。

【思路】迭代「找前驱」法（类似 Morris）：cur 从根开始，只要 cur 有左子树，就找到左子树的最右节点 pre（左子树前序的最后一个），把 cur.right 接到 pre.right 上，再把左子树整体提到右边（cur.right=cur.left; cur.left=null）。然后 cur 前进到 cur.right。每步都把左子树「塞」到正确位置，最终形成前序右斜链。

【复杂度】时间 O(n)（每条边至多被走两次），空间 O(1)。

【易错点】1) 必须先保存 cur.right 再改接，顺序错了会丢右子树；2) 找前驱是在左子树里一路向右到底；3) 展开后顺序是前序（根-左-右），不是层序；4) 不要新建节点，题目要求原地。', 'import java.util.*;
class Main {
    static class TreeNode {
        int val;
        TreeNode left, right;
        TreeNode(int v) { val = v; }
    }
    public static void flatten(TreeNode root) {
        TreeNode cur = root;
        while (cur != null) {
            if (cur.left != null) {
                TreeNode pre = cur.left;
                while (pre.right != null) pre = pre.right;
                pre.right = cur.right;
                cur.right = cur.left;
                cur.left = null;
            }
            cur = cur.right;
        }
    }
    static TreeNode build(Integer[] a) {
        if (a.length == 0 || a[0] == null) return null;
        TreeNode root = new TreeNode(a[0]);
        Queue<TreeNode> q = new ArrayDeque<>();
        q.offer(root);
        int i = 1;
        while (!q.isEmpty() && i < a.length) {
            TreeNode cur = q.poll();
            if (i < a.length && a[i] != null) { cur.left = new TreeNode(a[i]); q.offer(cur.left); }
            i++;
            if (i < a.length && a[i] != null) { cur.right = new TreeNode(a[i]); q.offer(cur.right); }
            i++;
        }
        return root;
    }
    static String chainStr(TreeNode root) {
        StringBuilder sb = new StringBuilder();
        for (TreeNode p = root; p != null; p = p.right) {
            if (p.left != null) return "left not null!";
            sb.append(p.val).append('' '');
        }
        return sb.toString().trim();
    }
    public static void main(String[] args) {
        TreeNode t1 = build(new Integer[]{1, 2, 5, 3, 4, null, 6});
        flatten(t1);
        String r1 = chainStr(t1);
        System.out.println(r1);
        assert r1.equals("1 2 3 4 5 6");
        TreeNode t2 = build(new Integer[]{1, 2, 3});
        flatten(t2);
        String r2 = chainStr(t2);
        System.out.println(r2);
        assert r2.equals("1 2 3");
        TreeNode t3 = build(new Integer[]{});
        flatten(t3);
        System.out.println("[" + chainStr(t3) + "]");
        assert chainStr(t3).equals("");
        System.out.println("二叉树展开为链表：全部用例通过");
    }
}
', '二叉树', '中等', 58 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '二叉树展开为链表');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '爬楼梯', '每次爬 1 或 2 阶，求爬到 n 阶的方法数', '【题目】楼梯共 n 阶，每次可以爬 1 或 2 阶，求有多少种不同的爬法。

【思路】到达第 i 阶的最后一步只有两种可能：从 i-1 爬 1 阶，或从 i-2 爬 2 阶，故 f(i)=f(i-1)+f(i-2)，即斐波那契数列（初值 f(1)=1, f(2)=2）。递推即可，无需真的递归。把 DP 数组压缩成两个滚动变量 a、b，空间降到 O(1)。理解「最后一步来自哪里」是设计这类线性 DP 的通用入口。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) 初值是 f(1)=1、f(2)=2，不是 1、1，差一全错；2) 不要写成指数级朴素递归（会 TLE）；3) 滚动更新顺序：c=a+b; a=b; b=c，写反就丢状态；4) n=1、2 的边界可直接返回。', 'class Main {
    public static int climbStairs(int n) {
        if (n <= 2) return n;
        int a = 1, b = 2;
        for (int i = 3; i <= n; i++) {
            int c = a + b;
            a = b;
            b = c;
        }
        return b;
    }
    public static void main(String[] args) {
        int r1 = climbStairs(2);
        System.out.println(r1);
        assert r1 == 2;
        int r2 = climbStairs(3);
        System.out.println(r2);
        assert r2 == 3;
        int r3 = climbStairs(10);
        System.out.println(r3);
        assert r3 == 89;
        System.out.println("爬楼梯：全部用例通过");
    }
}
', '动态规划', '简单', 59 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '爬楼梯');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '最大子数组和', '求具有最大和的连续子数组', '【题目】给定整数数组 nums（含负数），求和最大的连续子数组的和。

【思路】Kadane 算法：定义 cur 为「以 i 结尾的子数组的最大和」。转移只有两种选择——接上前面的 cur（cur+nums[i]）或从 nums[i] 重新开始，取较大者：cur=max(nums[i], cur+nums[i])。全局答案 best 沿途取 max。直觉是：前面的和为负时带着它只会拖后腿，不如重开一段。全程一次遍历。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) cur 与 best 初值都应是 nums[0] 而不是 0，全负数组时才能返回最大的负数；2) 「子数组」必须连续，别与「子序列」混淆；3) 若要输出具体子数组，在 cur 重置时记录起点、更新 best 时记录终点即可。', 'class Main {
    public static int maxSubArray(int[] nums) {
        int cur = nums[0], best = nums[0];
        for (int i = 1; i < nums.length; i++) {
            cur = Math.max(nums[i], cur + nums[i]);
            best = Math.max(best, cur);
        }
        return best;
    }
    public static void main(String[] args) {
        int r1 = maxSubArray(new int[]{-2, 1, -3, 4, -1, 2, 1, -5, 4});
        System.out.println(r1);
        assert r1 == 6;
        int r2 = maxSubArray(new int[]{1});
        System.out.println(r2);
        assert r2 == 1;
        int r3 = maxSubArray(new int[]{5, 4, -1, 7, 8});
        System.out.println(r3);
        assert r3 == 23;
        System.out.println("最大子数组和：全部用例通过");
    }
}
', '动态规划', '简单', 60 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '最大子数组和');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '最长递增子序列', '求最长严格递增子序列的长度', '【题目】给定整数数组 nums，返回最长严格递增子序列（不要求连续）的长度。

【思路】O(n²) DP：dp[i] 表示以 nums[i] 结尾的 LIS 长度，dp[i]=max(dp[j]+1)（j<i 且 nums[j]<nums[i]）。更优的 O(nlogn) 做法维护数组 tail：tail[k] 表示长度为 k+1 的递增子序列的最小结尾值。每个 x 用二分找第一个 ≥x 的位置替换（或追加到末尾），tail 长度即答案。tail 本身不一定是 LIS，但长度正确。

【复杂度】时间 O(nlogn)，空间 O(n)。

【易错点】1) 严格递增用「第一个 ≥x」的下界二分，写成 > 会把相等值追加成非严格递增；2) tail 数组是「最小结尾」的候选结构，不能当作真实 LIS 输出；3) 全相等数组答案是 1；4) DP 定义是「以 i 结尾」，答案是 dp 数组最大值而非 dp[n-1]。', 'import java.util.*;
class Main {
    public static int lengthOfLIS(int[] nums) {
        int[] tail = new int[nums.length];
        int size = 0;
        for (int x : nums) {
            int lo = 0, hi = size;
            while (lo < hi) {
                int mid = (lo + hi) / 2;
                if (tail[mid] < x) lo = mid + 1;
                else hi = mid;
            }
            tail[lo] = x;
            if (lo == size) size++;
        }
        return size;
    }
    public static void main(String[] args) {
        int r1 = lengthOfLIS(new int[]{10, 9, 2, 5, 3, 7, 101, 18});
        System.out.println(r1);
        assert r1 == 4;
        int r2 = lengthOfLIS(new int[]{0, 1, 0, 3, 2, 3});
        System.out.println(r2);
        assert r2 == 4;
        int r3 = lengthOfLIS(new int[]{7, 7, 7, 7});
        System.out.println(r3);
        assert r3 == 1;
        System.out.println("最长递增子序列：全部用例通过");
    }
}
', '动态规划', '中等', 61 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '最长递增子序列');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '编辑距离', '求两字符串的最小编辑操作次数', '【题目】给定两个单词 word1、word2，每次操作可插入、删除或替换一个字符，求把 word1 变成 word2 的最少操作数。

【思路】二维 DP：dp[i][j] 表示 word1 前 i 个字符变成 word2 前 j 个字符的最少操作数。边界 dp[i][0]=i（全删）、dp[0][j]=j（全插）。转移：若 w1[i-1]==w2[j-1]，dp[i][j]=dp[i-1][j-1]；否则取三种操作的最小值加一：替换 dp[i-1][j-1]、删除 dp[i-1][j]、插入 dp[i][j-1]。压缩成一维数组时，用 prev 保存「上一行的 dp[j-1]」（即二维里的 dp[i-1][j-1]），每格更新前先暂存旧值。

【复杂度】时间 O(mn)，空间 O(n)（滚动数组）。

【易错点】1) 一维压缩时「删除」对应旧 dp[j]、「插入」对应新 dp[j-1]，三者别混；2) 边界初始化 dp[j]=j 是第 0 行；3) 每行开头 prev 要先存 dp[0] 再把它改成 i。', 'class Main {
    public static int minDistance(String w1, String w2) {
        int m = w1.length(), n = w2.length();
        int[] dp = new int[n + 1];
        for (int j = 0; j <= n; j++) dp[j] = j;
        for (int i = 1; i <= m; i++) {
            int prev = dp[0];
            dp[0] = i;
            for (int j = 1; j <= n; j++) {
                int tmp = dp[j];
                if (w1.charAt(i - 1) == w2.charAt(j - 1)) dp[j] = prev;
                else dp[j] = 1 + Math.min(prev, Math.min(dp[j], dp[j - 1]));
                prev = tmp;
            }
        }
        return dp[n];
    }
    public static void main(String[] args) {
        int r1 = minDistance("horse", "ros");
        System.out.println(r1);
        assert r1 == 3;
        int r2 = minDistance("intention", "execution");
        System.out.println(r2);
        assert r2 == 5;
        int r3 = minDistance("", "abc");
        System.out.println(r3);
        assert r3 == 3;
        System.out.println("编辑距离：全部用例通过");
    }
}
', '动态规划', '困难', 62 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '编辑距离');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '0-1背包问题', '容量限制下选物品使价值最大', '【题目】有 n 件物品，第 i 件重 weight[i]、价值 value[i]，背包容量 capacity，每件最多选一次，求能装下的最大总价值。

【思路】二维 DP 定义 dp[i][w] 为前 i 件物品在容量 w 下的最大价值：不选第 i 件则 dp[i-1][w]，选则 dp[i-1][w-weight[i]]+value[i]（需 w≥weight[i]），取 max。压缩成一维时，容量必须倒序枚举（从 capacity 到 weight[i]），保证 dp[w-weight[i]] 还是「上一轮」的值，即每件物品只用一次——这是 0-1 背包与完全背包（正序枚举）的唯一区别，也是最重要的考点。

【复杂度】时间 O(n·capacity)，空间 O(capacity)。

【易错点】1) 一维写法容量循环必须倒序，正序会变成「每件无限选」；2) 倒序的下界是 weight[i]，再小装不下；3) 这是伪多项式复杂度，capacity 巨大时另需办法。', 'import java.util.*;
class Main {
    public static int knapsack(int[] weight, int[] value, int capacity) {
        int[] dp = new int[capacity + 1];
        for (int i = 0; i < weight.length; i++) {
            for (int w = capacity; w >= weight[i]; w--) {
                dp[w] = Math.max(dp[w], dp[w - weight[i]] + value[i]);
            }
        }
        return dp[capacity];
    }
    public static void main(String[] args) {
        int r1 = knapsack(new int[]{1, 3, 4}, new int[]{15, 20, 30}, 4);
        System.out.println(r1);
        assert r1 == 35;
        int r2 = knapsack(new int[]{2, 3, 4, 5}, new int[]{3, 4, 5, 6}, 5);
        System.out.println(r2);
        assert r2 == 7;
        int r3 = knapsack(new int[]{1}, new int[]{1}, 0);
        System.out.println(r3);
        assert r3 == 0;
        System.out.println("0-1背包问题：全部用例通过");
    }
}
', '动态规划', '中等', 63 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '0-1背包问题');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '打家劫舍', '不能偷相邻两家，求能偷到的最大金额', '【题目】一排房屋，每家有现金 nums[i]，小偷不能偷相邻两家，求能偷到的最大金额。

【思路】对每个位置只有两种决策：偷（则前一家不能偷，金额 = prev+i 家值）或不偷（金额 = cur）。用两个滚动变量：prev 表示「到 i-1 为止不含第 i 家的最优」，cur 表示「到 i 为止的最优」。遍历中 tmp=max(cur, prev+nums[i])，然后 prev=cur、cur=tmp。本质是同一条 DP 的状态压缩：dp[i]=max(dp[i-1], dp[i-2]+nums[i])。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) 滚动更新顺序不能乱：先算出 tmp 再依次平移；2) 初值 prev=0、cur=0 表示空屋状态；3) 「不能相邻」约束体现在偷 i 时用 prev（i-2 的最优）而非 cur；4) 扩展题「环形房屋」（打家劫舍 II）需拆成两条链分别求解。', 'class Main {
    public static int rob(int[] nums) {
        int prev = 0, cur = 0;
        for (int x : nums) {
            int tmp = Math.max(cur, prev + x);
            prev = cur;
            cur = tmp;
        }
        return cur;
    }
    public static void main(String[] args) {
        int r1 = rob(new int[]{1, 2, 3, 1});
        System.out.println(r1);
        assert r1 == 4;
        int r2 = rob(new int[]{2, 7, 9, 3, 1});
        System.out.println(r2);
        assert r2 == 12;
        int r3 = rob(new int[]{2, 1});
        System.out.println(r3);
        assert r3 == 2;
        System.out.println("打家劫舍：全部用例通过");
    }
}
', '动态规划', '中等', 64 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '打家劫舍');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '不同路径', '机器人从左上到右下有多少条路径', '【题目】m×n 网格，机器人从左上角出发，每步只能向右或向下，求到达右下角的不同路径总数。

【思路】到达格子 (i,j) 只能从上方 (i-1,j) 或左方 (i,j-1) 走来，故 paths(i,j)=paths(i-1,j)+paths(i,j-1)，第一行与第一列都只有 1 种走法。用一维数组滚动：dp[j] 更新为 dp[j]（上方）+dp[j-1]（左方），注意内层 j 从 1 开始正序遍历，dp[j-1] 是本轮刚更新的值，恰好对应「左方」。数学上答案也是组合数 C(m+n-2, m-1)。

【复杂度】时间 O(mn)，空间 O(n)。

【易错点】1) 一维压缩时内层必须正序，倒序会把「左方」错当成上一行的值；2) 初始化全 1 对应第一行；3) 与「不同路径 II（有障碍物）」区分：障碍格 dp 置 0 即可。', 'import java.util.*;
class Main {
    public static int uniquePaths(int m, int n) {
        int[] dp = new int[n];
        Arrays.fill(dp, 1);
        for (int i = 1; i < m; i++) {
            for (int j = 1; j < n; j++) {
                dp[j] += dp[j - 1];
            }
        }
        return dp[n - 1];
    }
    public static void main(String[] args) {
        int r1 = uniquePaths(3, 7);
        System.out.println(r1);
        assert r1 == 28;
        int r2 = uniquePaths(3, 2);
        System.out.println(r2);
        assert r2 == 3;
        int r3 = uniquePaths(1, 1);
        System.out.println(r3);
        assert r3 == 1;
        System.out.println("不同路径：全部用例通过");
    }
}
', '动态规划', '中等', 65 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '不同路径');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '最长公共子序列', '求两字符串最长公共子序列的长度', '【题目】给定两个字符串 text1、text2，返回它们最长公共子序列（LCS，不要求连续）的长度。

【思路】二维 DP：dp[i][j] 为 text1 前 i 字符与 text2 前 j 字符的 LCS 长度。若两串当前字符相等，dp[i][j]=dp[i-1][j-1]+1；不等则 dp[i][j]=max(dp[i-1][j], dp[i][j-1])（舍去一端）。压缩成一维时用 prev 暂存「左上角」旧值，角色与编辑距离一致：相等走 prev+1，不等取 max(旧 dp[j], 新 dp[j-1])。LCS 是编辑距离、最长回文子序列等一串问题的母体。

【复杂度】时间 O(mn)，空间 O(n)。

【易错点】1) 一维压缩必须每格先存 tmp 再更新，prev 链不能断；2) 字符相等时只能用 prev+1，不能取 max 再多加；3) 答案是 dp[n] 而非某个中间值；4) 求具体子序列需回溯 DP 表。', 'class Main {
    public static int longestCommonSubsequence(String t1, String t2) {
        int m = t1.length(), n = t2.length();
        int[] dp = new int[n + 1];
        for (int i = 1; i <= m; i++) {
            int prev = 0;
            for (int j = 1; j <= n; j++) {
                int tmp = dp[j];
                if (t1.charAt(i - 1) == t2.charAt(j - 1)) dp[j] = prev + 1;
                else dp[j] = Math.max(dp[j], dp[j - 1]);
                prev = tmp;
            }
        }
        return dp[n];
    }
    public static void main(String[] args) {
        int r1 = longestCommonSubsequence("abcde", "ace");
        System.out.println(r1);
        assert r1 == 3;
        int r2 = longestCommonSubsequence("abc", "abc");
        System.out.println(r2);
        assert r2 == 3;
        int r3 = longestCommonSubsequence("abc", "def");
        System.out.println(r3);
        assert r3 == 0;
        System.out.println("最长公共子序列：全部用例通过");
    }
}
', '动态规划', '中等', 66 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '最长公共子序列');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '最长回文子序列', '求最长回文子序列的长度', '【题目】给定字符串 s，求其中最长回文子序列（不要求连续）的长度。

【思路】区间 DP：dp[i][j] 表示 s[i..j] 内最长回文子序列长度。若 s[i]==s[j]，则 dp[i][j]=dp[i+1][j-1]+2；否则 dp[i][j]=max(dp[i+1][j], dp[i][j-1])（去掉一端）。i 从大到小、j 从小到大遍历，保证依赖项已算好。一维压缩时，prev 扮演 dp[i+1][j-1]（左上角），tmp 保存旧 dp[j]（即 dp[i+1][j]）。它等价于「s 与 reverse(s) 的 LCS」，但区间 DP 写法更直接。

【复杂度】时间 O(n²)，空间 O(n)。

【易错点】1) 遍历顺序必须是 i 倒序、j 正序，否则依赖未计算的值；2) 单个字符 dp[i][i]=1；3) 与「最长回文子串」不同：子序列不要求连续，不能用中心扩展。', 'class Main {
    public static int longestPalindromeSubseq(String s) {
        int n = s.length();
        int[] dp = new int[n];
        for (int i = n - 1; i >= 0; i--) {
            dp[i] = 1;
            int prev = 0;
            for (int j = i + 1; j < n; j++) {
                int tmp = dp[j];
                if (s.charAt(i) == s.charAt(j)) dp[j] = prev + 2;
                else dp[j] = Math.max(dp[j], dp[j - 1]);
                prev = tmp;
            }
        }
        return n == 0 ? 0 : dp[n - 1];
    }
    public static void main(String[] args) {
        int r1 = longestPalindromeSubseq("bbbab");
        System.out.println(r1);
        assert r1 == 4;
        int r2 = longestPalindromeSubseq("agbdba");
        System.out.println(r2);
        assert r2 == 5;
        int r3 = longestPalindromeSubseq("a");
        System.out.println(r3);
        assert r3 == 1;
        System.out.println("最长回文子序列：全部用例通过");
    }
}
', '动态规划', '中等', 67 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '最长回文子序列');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '零钱兑换', '凑成总金额所需的最少硬币数', '【题目】给定面额数组 coins 和总金额 amount，求凑成 amount 所需的最少硬币个数，每种面额无限供应；凑不出返回 -1。

【思路】完全背包求最少件数：dp[a] 表示凑 a 的最少硬币数，初值全部设为 amount+1（不可能达到的「无穷大」），dp[0]=0。对每个面额 c、每个金额 a≥c：dp[a]=min(dp[a], dp[a-c]+1)。完全背包每件物品可重复选，所以一维写法中金额正序枚举（与 0-1 背包的倒序相对）。最后 dp[amount]>amount 即无解。

【复杂度】时间 O(面额数·amount)，空间 O(amount)。

【易错点】1) 与 0-1 背包区分：正序=可重复，倒序=只一次；2) 「无穷大」用 amount+1 而不是 Integer.MAX_VALUE，避免 +1 溢出；3) 先面额后金额与先金额后面额都能得到正确最少数量（求方案数时顺序才有讲究）；4) amount=0 答案是 0。', 'import java.util.*;
class Main {
    public static int coinChange(int[] coins, int amount) {
        int[] dp = new int[amount + 1];
        Arrays.fill(dp, amount + 1);
        dp[0] = 0;
        for (int c : coins) {
            for (int a = c; a <= amount; a++) {
                dp[a] = Math.min(dp[a], dp[a - c] + 1);
            }
        }
        return dp[amount] > amount ? -1 : dp[amount];
    }
    public static void main(String[] args) {
        int r1 = coinChange(new int[]{1, 2, 5}, 11);
        System.out.println(r1);
        assert r1 == 3;
        int r2 = coinChange(new int[]{2}, 3);
        System.out.println(r2);
        assert r2 == -1;
        int r3 = coinChange(new int[]{1}, 0);
        System.out.println(r3);
        assert r3 == 0;
        System.out.println("零钱兑换：全部用例通过");
    }
}
', '动态规划', '中等', 68 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '零钱兑换');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '最长有效括号', '求最长有效括号子串的长度', '【题目】给定只含 ( 和 ) 的字符串，求最长有效（合法匹配）括号子串的长度。

【思路】DP：dp[i] 表示以 s[i] 结尾的最长有效括号长度（只有 s[i]=='')'' 时可能非零）。分两种情形：1) s[i-1]==''(''，形如 ...()，dp[i]=dp[i-2]+2；2) s[i-1]=='')''，形如 ...))，若与 s[i] 配对的 ''('' 位于 i-dp[i-1]-1 且该处确实是 ''(''，则 dp[i]=dp[i-1]+2，再加上这段 ''('' 之前的有效长度 dp[i-dp[i-1]-2]。栈解法（存下标）同样经典，可对照学习。

【复杂度】时间 O(n)，空间 O(n)。

【易错点】1) 第二种情形必须连「再往前一段」的有效长度也加上，漏加是最大坑；2) 所有下标访问前先判越界；3) 只有 '')'' 才可能刷新答案，遍历中维护 max；4) 空串答案 0。', 'class Main {
    public static int longestValidParentheses(String s) {
        int[] dp = new int[s.length()];
        int best = 0;
        for (int i = 1; i < s.length(); i++) {
            if (s.charAt(i) == '')'') {
                if (s.charAt(i - 1) == ''('') {
                    dp[i] = (i >= 2 ? dp[i - 2] : 0) + 2;
                } else if (i - dp[i - 1] - 1 >= 0 && s.charAt(i - dp[i - 1] - 1) == ''('') {
                    dp[i] = dp[i - 1] + 2 + (i - dp[i - 1] - 2 >= 0 ? dp[i - dp[i - 1] - 2] : 0);
                }
                best = Math.max(best, dp[i]);
            }
        }
        return best;
    }
    public static void main(String[] args) {
        int r1 = longestValidParentheses("(()");
        System.out.println(r1);
        assert r1 == 2;
        int r2 = longestValidParentheses(")()())");
        System.out.println(r2);
        assert r2 == 4;
        int r3 = longestValidParentheses("");
        System.out.println(r3);
        assert r3 == 0;
        System.out.println("最长有效括号：全部用例通过");
    }
}
', '动态规划', '困难', 69 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '最长有效括号');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '俄罗斯套娃信封问题', '最多能套多少个信封', '【题目】信封有宽高 (w,h)，只有严格 w 和 h 都更大才能套进去，求最多能套几层。

【思路】先排序把二维问题降维：按宽升序、宽相同按高降序排列。此时按顺序枚举宽高都递增等价于在「高」的序列上求最长严格递增子序列（LIS）——宽相同的高按降序排，保证同宽信封不会被同时选中（降序使它们无法构成递增）。对高度跑 O(nlogn) 的 LIS（tail 数组 + 二分），长度即答案。

【复杂度】时间 O(nlogn)，空间 O(n)。

【易错点】1) 排序规则是「宽升、同宽高降」，若高也升序，同宽信封会被 LIS 误选；2) LIS 必须严格递增（宽高都不允许相等），二分用下界（第一个 ≥h 的位置）；3) 这与 0-1 背包无关，是「排序 + LIS」的复合模型。', 'import java.util.*;
class Main {
    public static int maxEnvelopes(int[][] envelopes) {
        Arrays.sort(envelopes, (a, b) -> a[0] == b[0] ? b[1] - a[1] : a[0] - b[0]);
        int[] tail = new int[envelopes.length];
        int size = 0;
        for (int[] e : envelopes) {
            int lo = 0, hi = size;
            while (lo < hi) {
                int mid = (lo + hi) / 2;
                if (tail[mid] < e[1]) lo = mid + 1;
                else hi = mid;
            }
            tail[lo] = e[1];
            if (lo == size) size++;
        }
        return size;
    }
    public static void main(String[] args) {
        int r1 = maxEnvelopes(new int[][]{{5, 4}, {6, 4}, {6, 7}, {2, 3}});
        System.out.println(r1);
        assert r1 == 3;
        int r2 = maxEnvelopes(new int[][]{{1, 1}, {1, 1}, {1, 1}});
        System.out.println(r2);
        assert r2 == 1;
        int r3 = maxEnvelopes(new int[][]{{2, 3}, {5, 4}});
        System.out.println(r3);
        assert r3 == 2;
        System.out.println("俄罗斯套娃信封问题：全部用例通过");
    }
}
', '动态规划', '困难', 70 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '俄罗斯套娃信封问题');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '买卖股票的最佳时机', '一次买卖股票能获得的最大利润', '【题目】数组 prices 表示每天股价，最多完成一笔交易（先买后卖），求最大利润；无法盈利返回 0。

【思路】遍历到第 i 天时，最优策略是「在 i 之前的最低点买入、今天卖出」。于是维护历史最低价 min，每天尝试用 prices[i]-min 更新最大利润。一次遍历同时完成两个动作。它也可看作 DP：dp 状态为「是否持股」，本题简化为扫描。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) 先更新 min 还是先算利润都行，因为同一天买卖利润为 0 不影响结果；2) 利润初值设 0 而不是负无穷，下跌行情应返回 0（可以不做交易）；3) 只允许一笔交易，别写成累加所有上涨段（那是第二题）。', 'class Main {
    public static int maxProfit(int[] prices) {
        int min = Integer.MAX_VALUE, best = 0;
        for (int p : prices) {
            min = Math.min(min, p);
            best = Math.max(best, p - min);
        }
        return best;
    }
    public static void main(String[] args) {
        int r1 = maxProfit(new int[]{7, 1, 5, 3, 6, 4});
        System.out.println(r1);
        assert r1 == 5;
        int r2 = maxProfit(new int[]{7, 6, 4, 3, 1});
        System.out.println(r2);
        assert r2 == 0;
        int r3 = maxProfit(new int[]{1, 2});
        System.out.println(r3);
        assert r3 == 1;
        System.out.println("买卖股票的最佳时机：全部用例通过");
    }
}
', '动态规划', '简单', 71 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '买卖股票的最佳时机');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '买卖股票的最佳时机II', '可多次买卖，求最大总利润', '【题目】数组 prices 表示每天股价，可以多次买卖（同一时刻最多持一股，卖后才能再买），求最大总利润。

【思路】贪心：只要明天比今天贵，就今天买明天卖，把所有上涨的「小段差价」全部收入囊中。数学依据：任何一段整体上涨区间的总利润 = 区间内逐日正差价之和，拆开吃与整段吃等价；而下跌段不做交易即可。因此直接累加所有 prices[i]-prices[i-1]>0 的差值。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) 与第一题的本质区别：多次交易可以累加所有正差，第一题只能取最大单段；2) 不需要真的模拟买卖时点，累加差值即可；3) 全程下跌返回 0；4) 后续第 III、IV 题引入交易次数限制，就要回到状态机 DP。', 'class Main {
    public static int maxProfit(int[] prices) {
        int best = 0;
        for (int i = 1; i < prices.length; i++) {
            if (prices[i] > prices[i - 1]) best += prices[i] - prices[i - 1];
        }
        return best;
    }
    public static void main(String[] args) {
        int r1 = maxProfit(new int[]{7, 1, 5, 3, 6, 4});
        System.out.println(r1);
        assert r1 == 7;
        int r2 = maxProfit(new int[]{1, 2, 3, 4, 5});
        System.out.println(r2);
        assert r2 == 4;
        int r3 = maxProfit(new int[]{7, 6, 4, 3, 1});
        System.out.println(r3);
        assert r3 == 0;
        System.out.println("买卖股票的最佳时机II：全部用例通过");
    }
}
', '贪心', '简单', 72 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '买卖股票的最佳时机II');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '最小路径和', '网格中从左上到右下的最小路径和', '【题目】给定 m×n 非负整数网格，从左上走到右下，每步只能向右或向下，求路径上数字之和的最小值。

【思路】到达 (i,j) 只能来自上方或左方，故 dp[i][j]=min(dp[i-1][j], dp[i][j-1])+grid[i][j]。第一行只能从左来、第一列只能从上来，分别单独处理。压缩成一维：dp[j] 表示「当前行第 j 列」的最小和，转移时 dp[j]（旧值，上方）与 dp[j-1]（新值，左方）取小再加当前格。

【复杂度】时间 O(mn)，空间 O(n)。

【易错点】1) 一维写法中 dp[j] 在被更新前代表上一行同列的值，正是「上方」；2) 首行首列边界要单独写，不能依赖默认值；3) 与「不同路径」转移结构相同，只是求和换 min、再加格子值；4) 非负限制若去掉，本题 DP 依然成立（每格只走一次）。', 'class Main {
    public static int minPathSum(int[][] grid) {
        int m = grid.length, n = grid[0].length;
        int[] dp = new int[n];
        for (int i = 0; i < m; i++) {
            for (int j = 0; j < n; j++) {
                if (i == 0 && j == 0) dp[j] = grid[0][0];
                else if (i == 0) dp[j] = dp[j - 1] + grid[i][j];
                else if (j == 0) dp[j] = dp[j] + grid[i][j];
                else dp[j] = Math.min(dp[j], dp[j - 1]) + grid[i][j];
            }
        }
        return dp[n - 1];
    }
    public static void main(String[] args) {
        int r1 = minPathSum(new int[][]{{1, 3, 1}, {1, 5, 1}, {4, 2, 1}});
        System.out.println(r1);
        assert r1 == 7;
        int r2 = minPathSum(new int[][]{{0, 1}, {1, 0}});
        System.out.println(r2);
        assert r2 == 1;
        int r3 = minPathSum(new int[][]{{5}});
        System.out.println(r3);
        assert r3 == 5;
        System.out.println("最小路径和：全部用例通过");
    }
}
', '动态规划', '中等', 73 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '最小路径和');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '解码方法', '数字串按 A=1..Z=26 有多少种解码', '【题目】数字字符串按 ''A''->1、''B''->2、…、''Z''->26 解码，求有多少种不同解码方式，如 "226" 有 "BZ"、"VF"、"BBF" 三种。

【思路】线性 DP：以第 i 位结尾的解码数 = 单字符解码（s[i]≠''0'' 时 + dp[i-1] 种）+ 双字符解码（s[i-1..i] 组成 10~26 时 + dp[i-2] 种）。用 prev、cur 两个滚动变量即可。''0'' 是最大陷阱：它不能单独解码，只能跟在 1 或 2 后面组成 10、20。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) 首位为 ''0'' 直接返回 0；2) 单字符贡献要求 s[i]≠''0''，双字符贡献要求组合值在 [10,26]；3) 遇到 "06"、"30" 这类串要能正确归零；4) 滚动更新 prev=cur; cur=next 的顺序别写反。', 'class Main {
    public static int numDecodings(String s) {
        if (s.isEmpty() || s.charAt(0) == ''0'') return 0;
        int prev = 1, cur = 1;
        for (int i = 1; i < s.length(); i++) {
            int next = 0;
            if (s.charAt(i) != ''0'') next += cur;
            int two = (s.charAt(i - 1) - ''0'') * 10 + (s.charAt(i) - ''0'');
            if (two >= 10 && two <= 26) next += prev;
            prev = cur;
            cur = next;
        }
        return cur;
    }
    public static void main(String[] args) {
        int r1 = numDecodings("12");
        System.out.println(r1);
        assert r1 == 2;
        int r2 = numDecodings("226");
        System.out.println(r2);
        assert r2 == 3;
        int r3 = numDecodings("06");
        System.out.println(r3);
        assert r3 == 0;
        System.out.println("解码方法：全部用例通过");
    }
}
', '动态规划', '中等', 74 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '解码方法');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '全排列', '生成数组的所有排列', '【题目】给定不含重复数字的数组 nums，返回其所有可能的全排列。

【思路】回溯三部曲：路径 path、选择列表（未用过的数字）、结束条件（path 长度等于 n）。用 used 数组标记已选元素：每轮从未使用的数字中挑一个加入 path，递归后撤销（弹出并复位标记）。每次递归用一个数字，深度 n 层，恰好覆盖所有排列。交换法（把第 i 个数换到当前位）可以省掉 used 数组，也值得掌握。

【复杂度】时间 O(n·n!)（n! 个排列，每个拷贝 O(n)），空间 O(n)（不计输出）。

【易错点】1) 回溯后必须恢复现场：path 弹出、used 复位，两者缺一不可；2) 加入答案时要 new ArrayList<>(path) 拷贝，直接存引用会被后续修改污染；3) 有重复数字的版本（全排列 II）需先排序再按值去重。', 'import java.util.*;
class Main {
    public static List<List<Integer>> permute(int[] nums) {
        List<List<Integer>> ans = new ArrayList<>();
        backtrack(nums, new boolean[nums.length], new ArrayList<>(), ans);
        return ans;
    }
    static void backtrack(int[] nums, boolean[] used, List<Integer> path, List<List<Integer>> ans) {
        if (path.size() == nums.length) {
            ans.add(new ArrayList<>(path));
            return;
        }
        for (int i = 0; i < nums.length; i++) {
            if (used[i]) continue;
            used[i] = true;
            path.add(nums[i]);
            backtrack(nums, used, path, ans);
            path.remove(path.size() - 1);
            used[i] = false;
        }
    }
    public static void main(String[] args) {
        List<List<Integer>> r1 = permute(new int[]{1, 2, 3});
        System.out.println(r1.size());
        assert r1.size() == 6;
        List<List<Integer>> r2 = permute(new int[]{0, 1});
        System.out.println(r2);
        assert r2.size() == 2;
        List<List<Integer>> r3 = permute(new int[]{1});
        System.out.println(r3);
        assert r3.toString().equals("[[1]]");
        System.out.println("全排列：全部用例通过");
    }
}
', '回溯', '中等', 75 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '全排列');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '子集', '生成数组的所有子集（幂集）', '【题目】给定不含重复元素的数组 nums，返回所有可能的子集（幂集），共 2^n 个。

【思路】回溯树中每个节点都是一个合法子集：进入递归就先把当前 path 收入答案（不是只在叶子收），然后枚举从 start 开始的元素，选入后递归（下一层从 i+1 开始避免重复选同一元素），返回后弹出。start 参数是「组合型回溯」的去重核心——它保证集合内元素按下标递增被挑选，不会出现 [1,2] 与 [2,1] 重复。

【复杂度】时间 O(n·2^n)，空间 O(n)（不计输出）。

【易错点】1) 每个节点都收答案，而不是只在 path 满或遍历完才收；2) 递归传 i+1 不是 start+1 也不是 i；3) 有重复元素的版本（子集 II）先排序，同层跳过 nums[i]==nums[i-1]；4) 空集 [] 也是合法子集，包含在结果中。', 'import java.util.*;
class Main {
    public static List<List<Integer>> subsets(int[] nums) {
        List<List<Integer>> ans = new ArrayList<>();
        backtrack(nums, 0, new ArrayList<>(), ans);
        return ans;
    }
    static void backtrack(int[] nums, int start, List<Integer> path, List<List<Integer>> ans) {
        ans.add(new ArrayList<>(path));
        for (int i = start; i < nums.length; i++) {
            path.add(nums[i]);
            backtrack(nums, i + 1, path, ans);
            path.remove(path.size() - 1);
        }
    }
    public static void main(String[] args) {
        List<List<Integer>> r1 = subsets(new int[]{1, 2, 3});
        System.out.println(r1.size());
        assert r1.size() == 8;
        List<List<Integer>> r2 = subsets(new int[]{0});
        System.out.println(r2);
        assert r2.toString().equals("[[], [0]]");
        List<List<Integer>> r3 = subsets(new int[]{1, 2});
        System.out.println(r3);
        assert r3.size() == 4;
        System.out.println("子集：全部用例通过");
    }
}
', '回溯', '中等', 76 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '子集');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '组合总和', '找和为 target 的所有组合（元素可重复用）', '【题目】给定无重复元素的数组 candidates 和目标 target，找出所有和为 target 的组合；每个元素可无限次重复使用，组合不计顺序。

【思路】回溯 + start 去重：枚举从 start 开始的候选，选 c[i] 后下一层仍从 i 开始（允许重复选自己），余量 remain-c[i] 递归；remain==0 收答案。先排序再用「c[i]>remain 就 break」剪枝，可大幅砍掉无效分支——排序后当前值都超了，后面更大更不必看。start 保证组合内下标非递减，避免 [2,3] 与 [3,2] 重复。

【复杂度】时间 O(S)，S 为所有合法组合规模；剪枝后实际远小于 2^n 级别，空间 O(target/min)（递归深度）。

【易错点】1) 递归传 i 而不是 i+1，这是「可重复选」与「不可重复选」的唯一区别；2) 剪枝依赖排序，不排序只能 continue 不能 break；3) 收答案时拷贝 path。', 'import java.util.*;
class Main {
    public static List<List<Integer>> combinationSum(int[] candidates, int target) {
        List<List<Integer>> ans = new ArrayList<>();
        Arrays.sort(candidates);
        backtrack(candidates, target, 0, new ArrayList<>(), ans);
        return ans;
    }
    static void backtrack(int[] c, int remain, int start, List<Integer> path, List<List<Integer>> ans) {
        if (remain == 0) {
            ans.add(new ArrayList<>(path));
            return;
        }
        for (int i = start; i < c.length; i++) {
            if (c[i] > remain) break;
            path.add(c[i]);
            backtrack(c, remain - c[i], i, path, ans);
            path.remove(path.size() - 1);
        }
    }
    public static void main(String[] args) {
        List<List<Integer>> r1 = combinationSum(new int[]{2, 3, 6, 7}, 7);
        System.out.println(r1);
        assert r1.toString().equals("[[2, 2, 3], [7]]");
        List<List<Integer>> r2 = combinationSum(new int[]{2, 3, 5}, 8);
        System.out.println(r2);
        assert r2.size() == 3;
        List<List<Integer>> r3 = combinationSum(new int[]{2}, 1);
        System.out.println(r3);
        assert r3.isEmpty();
        System.out.println("组合总和：全部用例通过");
    }
}
', '回溯', '中等', 77 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '组合总和');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', 'N皇后', 'N 皇后问题的所有摆法', '【题目】在 n×n 棋盘上放 n 个皇后，使其互不攻击（不同行、列、对角线），返回所有摆法，每个摆法用 ''.'' 和 ''Q'' 的二维字符数组表示。

【思路】按行回溯：每行选一个列放皇后。由于逐行放置，行天然不冲突，只需检查列与两条对角线。valid 检查当前列上方、左上斜线、右上斜线是否有皇后。逐行递归 n 层，每层尝试 n 列，非法即跳过。可以用三个布尔数组（列、主对角线 row-col+n-1、副对角线 row+col）把检查降到 O(1)，是大规模 n 的优化方向。

【复杂度】时间 O(n!) 级别，空间 O(n)（递归深度与棋盘）。

【易错点】1) 对角线检查只需往「上方」看，因为下方还没放；2) 放与撤要成对：board[row][col]=''Q'' 递归后恢复 ''.''；3) n=2、3 无解返回空列表；4) 收集答案时把每行 char[] 转成字符串快照。', 'import java.util.*;
class Main {
    public static List<List<String>> solveNQueens(int n) {
        List<List<String>> ans = new ArrayList<>();
        char[][] board = new char[n][n];
        for (char[] row : board) Arrays.fill(row, ''.'');
        backtrack(board, 0, ans);
        return ans;
    }
    static void backtrack(char[][] board, int row, List<List<String>> ans) {
        int n = board.length;
        if (row == n) {
            List<String> one = new ArrayList<>();
            for (char[] r : board) one.add(new String(r));
            ans.add(one);
            return;
        }
        for (int col = 0; col < n; col++) {
            if (!valid(board, row, col)) continue;
            board[row][col] = ''Q'';
            backtrack(board, row + 1, ans);
            board[row][col] = ''.'';
        }
    }
    static boolean valid(char[][] b, int row, int col) {
        for (int i = 0; i < row; i++) if (b[i][col] == ''Q'') return false;
        for (int i = row - 1, j = col - 1; i >= 0 && j >= 0; i--, j--) if (b[i][j] == ''Q'') return false;
        for (int i = row - 1, j = col + 1; i >= 0 && j < b.length; i--, j++) if (b[i][j] == ''Q'') return false;
        return true;
    }
    public static void main(String[] args) {
        List<List<String>> r1 = solveNQueens(4);
        System.out.println(r1.size());
        assert r1.size() == 2;
        List<List<String>> r2 = solveNQueens(1);
        System.out.println(r2);
        assert r2.toString().equals("[[Q]]");
        List<List<String>> r3 = solveNQueens(8);
        System.out.println(r3.size());
        assert r3.size() == 92;
        System.out.println("N皇后：全部用例通过");
    }
}
', '回溯', '困难', 78 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = 'N皇后');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '括号生成', '生成所有 n 对合法括号组合', '【题目】给定 n，生成所有由 n 对括号组成的合法（有效匹配）组合。

【思路】回溯构造，用 open、close 计数控制合法性：只要 open<n 就可以放左括号；只要 close<open 就可以放右括号（右括号永远不能超过已放的左括号）。长度达到 2n 时收答案。这两个剪枝条件保证生成的每个串必然合法，无需事后校验。答案是卡特兰数 C(n)，n=3 时为 5。

【复杂度】时间 O(4^n/√n)（卡特兰数量级），空间 O(n)（递归深度）。

【易错点】1) 右括号的放行条件是 close<open，写成 close<n 会生成 ")(" 这类非法串；2) StringBuilder 回溯后要 deleteCharAt 撤销；3) 先放左再放右的顺序使结果自然按字典序输出；4) 不需要 visited 数组，计数即状态。', 'import java.util.*;
class Main {
    public static List<String> generateParenthesis(int n) {
        List<String> ans = new ArrayList<>();
        backtrack(ans, new StringBuilder(), 0, 0, n);
        return ans;
    }
    static void backtrack(List<String> ans, StringBuilder sb, int open, int close, int n) {
        if (sb.length() == 2 * n) {
            ans.add(sb.toString());
            return;
        }
        if (open < n) {
            sb.append(''('');
            backtrack(ans, sb, open + 1, close, n);
            sb.deleteCharAt(sb.length() - 1);
        }
        if (close < open) {
            sb.append('')'');
            backtrack(ans, sb, open, close + 1, n);
            sb.deleteCharAt(sb.length() - 1);
        }
    }
    public static void main(String[] args) {
        List<String> r1 = generateParenthesis(3);
        System.out.println(r1);
        assert r1.size() == 5;
        List<String> r2 = generateParenthesis(1);
        System.out.println(r2);
        assert r2.toString().equals("[()]");
        List<String> r3 = generateParenthesis(2);
        System.out.println(r3);
        assert r3.toString().equals("[(()), ()()]");
        System.out.println("括号生成：全部用例通过");
    }
}
', '回溯', '中等', 79 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '括号生成');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '单词搜索', '判断单词是否在网格中相邻连通', '【题目】给定 m×n 字符网格和单词 word，判断 word 是否存在于网格中：字母必须水平或垂直相邻连接，同一格子不能重复使用。

【思路】从每个格子出发 DFS：当前字符与 word 第 k 位匹配才继续向四个方向扩展，k 到达词尾即成功。防止重复使用的手段是「访问标记」——进入格子时把字符改成占位符（如 #），回溯结束时恢复原字符。与岛屿问题不同，这里必须恢复现场，因为同一个格子可能参与其他起点的匹配。

【复杂度】时间 O(mn·3^L)，L 为词长（每个格子出发、每步最多 3 个新方向），空间 O(L)（递归深度）。

【易错点】1) 越界与字符不匹配的判断放在递归入口，先判 k==len 成功再判边界；2) 恢复现场不能省，否则网格被永久污染；3) 剪枝优化：统计网格与单词的字符频次，不足直接 false；或从稀有端点开始搜。', 'class Main {
    public static boolean exist(char[][] board, String word) {
        for (int i = 0; i < board.length; i++) {
            for (int j = 0; j < board[0].length; j++) {
                if (dfs(board, word, i, j, 0)) return true;
            }
        }
        return false;
    }
    static boolean dfs(char[][] b, String w, int i, int j, int k) {
        if (k == w.length()) return true;
        if (i < 0 || i >= b.length || j < 0 || j >= b[0].length || b[i][j] != w.charAt(k)) return false;
        char tmp = b[i][j];
        b[i][j] = ''#'';
        boolean found = dfs(b, w, i + 1, j, k + 1) || dfs(b, w, i - 1, j, k + 1)
                     || dfs(b, w, i, j + 1, k + 1) || dfs(b, w, i, j - 1, k + 1);
        b[i][j] = tmp;
        return found;
    }
    public static void main(String[] args) {
        char[][] board = {
            {''A'', ''B'', ''C'', ''E''},
            {''S'', ''F'', ''C'', ''S''},
            {''A'', ''D'', ''E'', ''E''}
        };
        boolean r1 = exist(board, "ABCCED");
        System.out.println(r1);
        assert r1;
        boolean r2 = exist(board, "SEE");
        System.out.println(r2);
        assert r2;
        boolean r3 = exist(board, "ABCB");
        System.out.println(r3);
        assert !r3;
        System.out.println("单词搜索：全部用例通过");
    }
}
', '回溯', '中等', 80 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '单词搜索');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '岛屿数量', '统计二维网格中岛屿的个数', '【题目】给定 2D 网格，''1'' 表示陆地、''0'' 表示水，上下左右相邻的陆地连成一座岛，求岛屿数量。

【思路】扫描网格，每遇到一座未访问的 ''1''，岛屿数加一，然后从这个点 DFS/BFS 把整座岛「淹没」（置为 ''0''）。这样后续扫描到该岛的任何格子都不会重复计数。淹没式 DFS 无需 visited 数组，直接改原网格，代码极简。若不允许修改输入，先拷贝一份或用 visited 标记。

【复杂度】时间 O(mn)，空间 O(mn)（最坏递归深度，全为陆地时）。

【易错点】1) 计数只在主循环遇到 ''1'' 时进行，DFS 内部只负责淹没，两处职责别混；2) DFS 边界判断把所有越界和非 ''1'' 情况合并提前返回；3) 四个方向递归顺序无所谓；4) 对角相邻不算同一座岛，别写成八方向。', 'class Main {
    public static int numIslands(char[][] grid) {
        int count = 0;
        for (int i = 0; i < grid.length; i++) {
            for (int j = 0; j < grid[0].length; j++) {
                if (grid[i][j] == ''1'') {
                    count++;
                    sink(grid, i, j);
                }
            }
        }
        return count;
    }
    static void sink(char[][] g, int i, int j) {
        if (i < 0 || i >= g.length || j < 0 || j >= g[0].length || g[i][j] != ''1'') return;
        g[i][j] = ''0'';
        sink(g, i + 1, j);
        sink(g, i - 1, j);
        sink(g, i, j + 1);
        sink(g, i, j - 1);
    }
    public static void main(String[] args) {
        char[][] g1 = {
            {''1'', ''1'', ''0''},
            {''0'', ''1'', ''0''},
            {''0'', ''0'', ''1''}
        };
        int r1 = numIslands(g1);
        System.out.println(r1);
        assert r1 == 2;
        char[][] g2 = {
            {''0'', ''0''},
            {''0'', ''0''}
        };
        int r2 = numIslands(g2);
        System.out.println(r2);
        assert r2 == 0;
        char[][] g3 = {{''1''}};
        int r3 = numIslands(g3);
        System.out.println(r3);
        assert r3 == 1;
        System.out.println("岛屿数量：全部用例通过");
    }
}
', 'DFS', '中等', 81 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '岛屿数量');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '腐烂的橘子', '求所有橘子腐烂所需的最少分钟数', '【题目】网格中 0 为空、1 为新鲜橘子、2 为腐烂橘子。每分钟腐烂会向四邻扩散，求全部腐烂所需分钟数；若有永远烂不到的返回 -1。

【思路】多源 BFS：把所有初始腐烂橘子同时入队作为第 0 分钟，逐层扩展——每处理完一层当前队列（大小先固定），时间加一分钟。fresh 计数跟踪剩余新鲜橘子，烂一个减一个。结束时 fresh>0 说明有孤岛，返回 -1；否则返回总分钟数。「多源同时扩散」用队列天然模拟，逐层计时靠固定每层 size。

【复杂度】时间 O(mn)，空间 O(mn)。

【易错点】1) 初始就要统计 fresh 数并把全部源点入队，漏一个源点结果就错；2) 只有 fresh>0 时才该计时扩展，若队列非空但没有新鲜橘子（全烂完或初始无新鲜），分钟数不再增加——用 while(!q.isEmpty() && fresh>0) 同时保护两种边界；3) 格子烂过要置 2，防止重复入队。', 'import java.util.*;
class Main {
    public static int orangesRotting(int[][] grid) {
        int m = grid.length, n = grid[0].length;
        Queue<int[]> q = new ArrayDeque<>();
        int fresh = 0;
        for (int i = 0; i < m; i++) {
            for (int j = 0; j < n; j++) {
                if (grid[i][j] == 2) q.offer(new int[]{i, j});
                else if (grid[i][j] == 1) fresh++;
            }
        }
        int minutes = 0;
        int[][] dirs = {{1, 0}, {-1, 0}, {0, 1}, {0, -1}};
        while (!q.isEmpty() && fresh > 0) {
            minutes++;
            int size = q.size();
            for (int s = 0; s < size; s++) {
                int[] cur = q.poll();
                for (int[] d : dirs) {
                    int x = cur[0] + d[0], y = cur[1] + d[1];
                    if (x < 0 || x >= m || y < 0 || y >= n || grid[x][y] != 1) continue;
                    grid[x][y] = 2;
                    fresh--;
                    q.offer(new int[]{x, y});
                }
            }
        }
        return fresh == 0 ? minutes : -1;
    }
    public static void main(String[] args) {
        int r1 = orangesRotting(new int[][]{{2, 1, 1}, {1, 1, 0}, {0, 1, 1}});
        System.out.println(r1);
        assert r1 == 4;
        int r2 = orangesRotting(new int[][]{{2, 1, 1}, {0, 1, 1}, {1, 0, 1}});
        System.out.println(r2);
        assert r2 == -1;
        int r3 = orangesRotting(new int[][]{{0, 2}});
        System.out.println(r3);
        assert r3 == 0;
        System.out.println("腐烂的橘子：全部用例通过");
    }
}
', 'BFS', '中等', 82 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '腐烂的橘子');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '课程表', '判断课程依赖能否全部修完（判环）', '【题目】有 numCourses 门课，prerequisites[i]=[a,b] 表示学 a 前必须先学 b，判断能否完成所有课程。

【思路】这是有向图判环问题，用 Kahn 拓扑排序：建图（b→a 的边）并统计每门课入度；入度为 0 的课入队；每弹出一门课，修读数加一，并把它指向的课程入度减一，减到 0 入队。最终修读数等于总课程数则无环、可以完成，否则存在循环依赖。也可用 DFS 三色标记判环。

【复杂度】时间 O(V+E)，空间 O(V+E)。

【易错点】1) 边的方向别建反：prerequisite [a,b] 是 b→a；2) 队列初始装入所有入度 0 的点，不止一门；3) 判断依据是「出队计数是否等于课程总数」，而不是队列是否为空；4) 与「课程表 II」区分：后者要输出一种拓扑序，过程相同只是记录顺序。', 'import java.util.*;
class Main {
    public static boolean canFinish(int numCourses, int[][] prerequisites) {
        List<List<Integer>> graph = new ArrayList<>();
        for (int i = 0; i < numCourses; i++) graph.add(new ArrayList<>());
        int[] indegree = new int[numCourses];
        for (int[] p : prerequisites) {
            graph.get(p[1]).add(p[0]);
            indegree[p[0]]++;
        }
        Queue<Integer> q = new ArrayDeque<>();
        for (int i = 0; i < numCourses; i++) if (indegree[i] == 0) q.offer(i);
        int done = 0;
        while (!q.isEmpty()) {
            int cur = q.poll();
            done++;
            for (int next : graph.get(cur)) {
                if (--indegree[next] == 0) q.offer(next);
            }
        }
        return done == numCourses;
    }
    public static void main(String[] args) {
        boolean r1 = canFinish(2, new int[][]{{1, 0}});
        System.out.println(r1);
        assert r1;
        boolean r2 = canFinish(2, new int[][]{{1, 0}, {0, 1}});
        System.out.println(r2);
        assert !r2;
        boolean r3 = canFinish(4, new int[][]{{1, 0}, {2, 1}, {3, 2}});
        System.out.println(r3);
        assert r3;
        System.out.println("课程表：全部用例通过");
    }
}
', '拓扑排序', '中等', 83 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '课程表');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '单词接龙', '求单词到单词的最短转换序列长度', '【题目】字典 wordList 中每次只能改一个字母且新词必须在字典里，求从 beginWord 到 endWord 的最短转换序列长度（含两端），不存在返回 0。

【思路】无权最短路径 → BFS。每轮扩展一层：取出当前词，枚举每个位置替换成 a-z 的 26 种可能，若新词在字典集合中则入队并立刻从集合删除（删除即标记访问，防止重复入队，也天然保证最短）。按层推进，层数即序列长度。27 个字母级别的常数优化：用集合做 O(1) 查询；endWord 不在字典直接返回 0。

【复杂度】时间 O(n·L·26)，n 为词数、L 为词长；空间 O(n)。

【易错点】1) 「入队即删字典」是关键，延迟删除会导致同一词被多条路径重复入队；2) 答案在「出队时命中 endWord」返回当前层数+1 的语义要统一，本实现 step 从 1 开始、入队时属于下一层；3) 双向 BFS 可从两端同时扩，实际更快；4) 别忘 endWord 必须在字典中。', 'import java.util.*;
class Main {
    public static int ladderLength(String beginWord, String endWord, List<String> wordList) {
        Set<String> dict = new HashSet<>(wordList);
        if (!dict.contains(endWord)) return 0;
        Queue<String> q = new ArrayDeque<>();
        q.offer(beginWord);
        int step = 1;
        while (!q.isEmpty()) {
            int size = q.size();
            for (int s = 0; s < size; s++) {
                String cur = q.poll();
                if (cur.equals(endWord)) return step;
                char[] cs = cur.toCharArray();
                for (int i = 0; i < cs.length; i++) {
                    char old = cs[i];
                    for (char c = ''a''; c <= ''z''; c++) {
                        cs[i] = c;
                        String next = new String(cs);
                        if (dict.contains(next)) {
                            dict.remove(next);
                            q.offer(next);
                        }
                    }
                    cs[i] = old;
                }
            }
            step++;
        }
        return 0;
    }
    public static void main(String[] args) {
        int r1 = ladderLength("hit", "cog", Arrays.asList("hot", "dot", "dog", "lot", "log", "cog"));
        System.out.println(r1);
        assert r1 == 5;
        int r2 = ladderLength("hit", "cog", Arrays.asList("hot", "dot", "dog", "lot", "log"));
        System.out.println(r2);
        assert r2 == 0;
        int r3 = ladderLength("a", "c", Arrays.asList("a", "b", "c"));
        System.out.println(r3);
        assert r3 == 2;
        System.out.println("单词接龙：全部用例通过");
    }
}
', 'BFS', '困难', 84 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '单词接龙');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '被围绕的区域', '把被 X 完全包围的 O 翻成 X', '【题目】m×n 棋盘由 ''X'' 和 ''O'' 组成，把所有「被 X 完全包围」的 ''O'' 区域翻转为 ''X''；与边界相连的 ''O'' 不算被包围。

【思路】正难则反：不被包围的 O 一定与边界连通。从四条边界上的所有 O 出发 DFS，把它们标记为安全（临时改成 #）；之后全盘扫描：剩下的 O 都是被包围的翻成 X，# 恢复成 O。边界 DFS 时四个方向越界即返回，天然处理了边界格。这个「从边界反向标记」的套路在「太平洋大西洋水流」等题中反复出现。

【复杂度】时间 O(mn)，空间 O(mn)（最坏递归深度）。

【易错点】1) 出发点包括四条边的每一格，重复出发无害（已标记会跳过）；2) 最后要统一做两轮转换：O→X、#→O，别只转换一种；3) 被包围的判定要求整个连通区域都不触边界，DFS 整体标记正好保证这一点；4) 直接先翻 X 再找 O 的思路容易漏，反着做更稳。', 'import java.util.*;
class Main {
    public static void solve(char[][] board) {
        int m = board.length, n = board[0].length;
        for (int i = 0; i < m; i++) {
            dfs(board, i, 0);
            dfs(board, i, n - 1);
        }
        for (int j = 0; j < n; j++) {
            dfs(board, 0, j);
            dfs(board, m - 1, j);
        }
        for (int i = 0; i < m; i++) {
            for (int j = 0; j < n; j++) {
                if (board[i][j] == ''O'') board[i][j] = ''X'';
                else if (board[i][j] == ''#'') board[i][j] = ''O'';
            }
        }
    }
    static void dfs(char[][] b, int i, int j) {
        if (i < 0 || i >= b.length || j < 0 || j >= b[0].length || b[i][j] != ''O'') return;
        b[i][j] = ''#'';
        dfs(b, i + 1, j);
        dfs(b, i - 1, j);
        dfs(b, i, j + 1);
        dfs(b, i, j - 1);
    }
    public static void main(String[] args) {
        char[][] b1 = {
            {''X'', ''X'', ''X'', ''X''},
            {''X'', ''O'', ''O'', ''X''},
            {''X'', ''X'', ''O'', ''X''},
            {''X'', ''O'', ''X'', ''X''}
        };
        solve(b1);
        System.out.println(Arrays.deepToString(b1));
        assert Arrays.deepToString(b1).equals(
            "[[X, X, X, X], [X, X, X, X], [X, X, X, X], [X, O, X, X]]");
        char[][] b2 = {{''O''}};
        solve(b2);
        System.out.println(Arrays.deepToString(b2));
        assert b2[0][0] == ''O'';
        char[][] b3 = {
            {''X'', ''O''},
            {''O'', ''X''}
        };
        solve(b3);
        System.out.println(Arrays.deepToString(b3));
        assert Arrays.deepToString(b3).equals("[[X, O], [O, X]]");
        System.out.println("被围绕的区域：全部用例通过");
    }
}
', 'DFS', '中等', 85 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '被围绕的区域');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '有效的括号', '判断括号字符串是否有效匹配', '【题目】给定只含六种括号的字符串 s，判断括号是否有效：左括号必须用同类型右括号闭合，且顺序正确。

【思路】栈是处理「最近配对」问题的天选结构。遍历字符：遇左括号就把「它期待的右括号」压栈；遇右括号时，栈顶若正是期待的字符则弹出抵消，否则（栈空或字符不匹配）直接 false。遍历结束后栈必须为空，否则有未闭合的左括号。把左括号转换成期待右括号再入栈的技巧，让匹配判断只剩一次比较。

【复杂度】时间 O(n)，空间 O(n)。

【易错点】1) 弹栈前必须判空，否则空栈 pop 抛异常——用 || 短路把 isEmpty 放前面；2) 结束时的 isEmpty 检查不能漏，"(" 这类会漏网；3) 三类括号混合时类型必须一一对应，"(]" 是非法的。', 'import java.util.*;
class Main {
    public static boolean isValid(String s) {
        Deque<Character> stack = new ArrayDeque<>();
        for (char c : s.toCharArray()) {
            if (c == ''('') stack.push('')'');
            else if (c == ''['') stack.push('']'');
            else if (c == ''{'') stack.push(''}'');
            else if (stack.isEmpty() || stack.pop() != c) return false;
        }
        return stack.isEmpty();
    }
    public static void main(String[] args) {
        boolean r1 = isValid("()");
        System.out.println(r1);
        assert r1;
        boolean r2 = isValid("()[]{}");
        System.out.println(r2);
        assert r2;
        boolean r3 = isValid("(]");
        System.out.println(r3);
        assert !r3;
        boolean r4 = isValid("([)]");
        System.out.println(r4);
        assert !r4;
        System.out.println("有效的括号：全部用例通过");
    }
}
', '栈', '简单', 86 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '有效的括号');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '最小栈', 'O(1) 时间获取栈中最小元素', '【题目】设计栈，支持 push、pop、top，并在 O(1) 时间内检索最小元素 getMin。

【思路】双栈法：data 栈正常存值，mins 栈与 data 同步推拉，栈顶始终是当前 data 的最小值。push(v) 时 mins 压入 min(v, mins栈顶)；pop 时两栈同弹。这样 mins 的栈顶随 data 变化自动维护，所有操作都是 O(1)。另一种常见写法是单栈存「值与最小值的差」，但双栈更直观不易错。

【复杂度】各操作时间 O(1)，空间 O(n)。

【易错点】1) mins 栈必须与 data 栈等长同步，push、pop 都要成对；2) push 第一个元素时 mins 为空，要特判直接压入；3) getMin 返回 mins.peek() 而不是 mins.pop()；4) 重复最小值没问题：两个相同最小值各占一层，弹一个还剩一个。', 'import java.util.*;
class Main {
    static class MinStack {
        Deque<Integer> data = new ArrayDeque<>();
        Deque<Integer> mins = new ArrayDeque<>();
        public void push(int v) {
            data.push(v);
            mins.push(mins.isEmpty() ? v : Math.min(v, mins.peek()));
        }
        public void pop() {
            data.pop();
            mins.pop();
        }
        public int top() { return data.peek(); }
        public int getMin() { return mins.peek(); }
    }
    public static void main(String[] args) {
        MinStack s1 = new MinStack();
        s1.push(-2);
        s1.push(0);
        s1.push(-3);
        System.out.println(s1.getMin());
        assert s1.getMin() == -3;
        s1.pop();
        System.out.println(s1.top() + " " + s1.getMin());
        assert s1.top() == 0 && s1.getMin() == -2;
        MinStack s2 = new MinStack();
        s2.push(5);
        s2.push(-7);
        s2.push(3);
        System.out.println(s2.getMin());
        assert s2.getMin() == -7;
        s2.pop();
        s2.pop();
        System.out.println(s2.getMin());
        assert s2.getMin() == 5;
        System.out.println("最小栈：全部用例通过");
    }
}
', '栈', '简单', 87 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '最小栈');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '每日温度', '求每天之后第一次升温要等几天', '【题目】给定每日气温数组，对每一天求还要等几天才会遇到更高温度，若之后不升温则为 0。

【思路】单调栈（存下标，栈内温度从栈底到栈顶递减）。遍历第 i 天：只要栈非空且今天温度高于栈顶那天的温度，说明栈顶那天的「答案」就是 i-栈顶下标，弹出并记录；然后把 i 入栈。每个下标恰好入栈、出栈一次，均摊 O(1)。栈中留下的都是「至今未升温」的日子，结果保持 0。递减栈解决「找下一个更大元素」是通杀模板。

【复杂度】时间 O(n)，空间 O(n)。

【易错点】1) 栈里存下标而不是温度，答案需要下标差；2) 比较是「严格大于」才弹出，相等温度不算升温；3) while 而不是 if，一天可能同时了结多个历史日子；4) 数组末尾未出栈的元素答案就是 0，无需处理。', 'import java.util.*;
class Main {
    public static int[] dailyTemperatures(int[] temperatures) {
        int[] ans = new int[temperatures.length];
        Deque<Integer> stack = new ArrayDeque<>();
        for (int i = 0; i < temperatures.length; i++) {
            while (!stack.isEmpty() && temperatures[i] > temperatures[stack.peek()]) {
                int idx = stack.pop();
                ans[idx] = i - idx;
            }
            stack.push(i);
        }
        return ans;
    }
    public static void main(String[] args) {
        int[] r1 = dailyTemperatures(new int[]{73, 74, 75, 71, 69, 72, 76, 73});
        System.out.println(Arrays.toString(r1));
        assert Arrays.equals(r1, new int[]{1, 1, 4, 2, 1, 1, 0, 0});
        int[] r2 = dailyTemperatures(new int[]{30, 40, 50, 60});
        System.out.println(Arrays.toString(r2));
        assert Arrays.equals(r2, new int[]{1, 1, 1, 0});
        int[] r3 = dailyTemperatures(new int[]{30, 30, 30});
        System.out.println(Arrays.toString(r3));
        assert Arrays.equals(r3, new int[]{0, 0, 0});
        System.out.println("每日温度：全部用例通过");
    }
}
', '单调栈', '中等', 88 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '每日温度');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '接雨水', '求柱状图下雨后能接多少水', '【题目】给定柱状图高度数组，求下雨后能接多少单位的水。

【思路】单调栈按「行」计算：维护高度递减的下标栈。遇到比栈顶高的柱子时，弹出栈顶作为「谷底」，此时新栈顶是「左墙」、当前柱子是「右墙」，积水 = (min(左墙高,右墙高) - 谷底高) × 两墙间距，累加后继续弹，直到栈空或不再更高。每个位置至多进出栈一次。另两种经典解法：预处理左右最大值数组（O(n) 空间），或双指针（O(1) 空间），都值得对照掌握。

【复杂度】时间 O(n)，空间 O(n)。

【易错点】1) 弹出的谷底若栈已空（没有左墙）要直接 break，不能计算；2) 水量按「一层层横条」累计，宽度是 i-left-1 不是 i-left；3) 栈存下标而非高度；4) 数组首尾无需特判，栈空保护已覆盖。', 'import java.util.*;
class Main {
    public static int trap(int[] height) {
        Deque<Integer> stack = new ArrayDeque<>();
        int ans = 0;
        for (int i = 0; i < height.length; i++) {
            while (!stack.isEmpty() && height[i] > height[stack.peek()]) {
                int bottom = stack.pop();
                if (stack.isEmpty()) break;
                int left = stack.peek();
                ans += (Math.min(height[left], height[i]) - height[bottom]) * (i - left - 1);
            }
            stack.push(i);
        }
        return ans;
    }
    public static void main(String[] args) {
        int r1 = trap(new int[]{0, 1, 0, 2, 1, 0, 1, 3, 2, 1, 2, 1});
        System.out.println(r1);
        assert r1 == 6;
        int r2 = trap(new int[]{4, 2, 0, 3, 2, 5});
        System.out.println(r2);
        assert r2 == 9;
        int r3 = trap(new int[]{1, 0, 1});
        System.out.println(r3);
        assert r3 == 1;
        System.out.println("接雨水：全部用例通过");
    }
}
', '单调栈', '困难', 89 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '接雨水');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '合并K个升序链表', '合并 k 条升序链表', '【题目】给定 k 条升序链表，合并为一条升序链表并返回。

【思路】k 路归并：用最小堆（优先队列）维护 k 条链表当前未处理的最小节点。每次弹出堆顶（全局最小）接到结果尾部，并把该节点的 next 入堆递补。这样堆中始终各链一个「候选」，弹出 k 条链中最小者。也可用分治两两合并（把 k 条链两两归并 logk 轮），复杂度相同，写法不同。

【复杂度】时间 O(nlogk)（n 为总节点数，堆大小恒为 k），空间 O(k)。

【易错点】1) 入堆前判空节点，链表本身为空也要跳过；2) 弹出节点后必须递补其 next，否则该链后续节点丢失；3) 结果仍用哑节点尾插，返回 dummy.next；4) 比较器按节点 val，注意 val 相减溢出时用 Integer.compare。', 'import java.util.*;
class Main {
    static class ListNode {
        int val;
        ListNode next;
        ListNode(int v) { val = v; }
    }
    public static ListNode mergeKLists(ListNode[] lists) {
        PriorityQueue<ListNode> pq = new PriorityQueue<>((a, b) -> a.val - b.val);
        for (ListNode node : lists) {
            if (node != null) pq.offer(node);
        }
        ListNode d = new ListNode(0), t = d;
        while (!pq.isEmpty()) {
            ListNode cur = pq.poll();
            t.next = cur;
            t = t.next;
            if (cur.next != null) pq.offer(cur.next);
        }
        return d.next;
    }
    static ListNode build(int[] a) {
        ListNode d = new ListNode(0), t = d;
        for (int x : a) { t.next = new ListNode(x); t = t.next; }
        return d.next;
    }
    static String str(ListNode h) {
        StringBuilder sb = new StringBuilder();
        for (; h != null; h = h.next) {
            sb.append(h.val);
            if (h.next != null) sb.append("->");
        }
        return sb.toString();
    }
    public static void main(String[] args) {
        String r1 = str(mergeKLists(new ListNode[]{
            build(new int[]{1, 4, 5}), build(new int[]{1, 3, 4}), build(new int[]{2, 6})}));
        System.out.println(r1);
        assert r1.equals("1->1->2->3->4->4->5->6");
        String r2 = str(mergeKLists(new ListNode[]{build(new int[]{})}));
        System.out.println("[" + r2 + "]");
        assert r2.equals("");
        String r3 = str(mergeKLists(new ListNode[]{}));
        System.out.println("[" + r3 + "]");
        assert r3.equals("");
        System.out.println("合并K个升序链表：全部用例通过");
    }
}
', '堆', '困难', 90 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '合并K个升序链表');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '前K个高频元素', '返回数组中出现频率前 k 的元素', '【题目】给定整数数组 nums 和整数 k，返回出现频率最高的 k 个元素。

【思路】先哈希统计频率，再用「大小为 k 的最小堆」筛选：遍历频率表，入堆后若堆大小超过 k 就弹出堆顶（频率最小者）。遍历完，堆中留下的就是频率最高的 k 个。为什么用最小堆而不是最大堆：我们要淘汰的是「前 k 名里最差的」，最小堆顶正好是它，淘汰成本 O(logk)。总复杂度优于全排序。

【复杂度】时间 O(nlogk)，空间 O(n)。

【易错点】1) 堆的比较键是频率不是元素值；2) 超容量时弹堆顶（频率最低），方向搞反会留下低频元素；3) 结果顺序不限，演示时可排序后断言；4) 桶排序可按频率分桶做到 O(n)，但堆写法更通用。', 'import java.util.*;
class Main {
    public static int[] topKFrequent(int[] nums, int k) {
        Map<Integer, Integer> cnt = new HashMap<>();
        for (int x : nums) cnt.merge(x, 1, Integer::sum);
        PriorityQueue<int[]> pq = new PriorityQueue<>((a, b) -> a[1] - b[1]);
        for (Map.Entry<Integer, Integer> e : cnt.entrySet()) {
            pq.offer(new int[]{e.getKey(), e.getValue()});
            if (pq.size() > k) pq.poll();
        }
        int[] ans = new int[k];
        for (int i = 0; i < k; i++) ans[i] = pq.poll()[0];
        return ans;
    }
    static int[] sorted(int[] a) {
        int[] b = a.clone();
        Arrays.sort(b);
        return b;
    }
    public static void main(String[] args) {
        int[] r1 = topKFrequent(new int[]{1, 1, 1, 2, 2, 3}, 2);
        System.out.println(Arrays.toString(r1));
        assert Arrays.equals(sorted(r1), new int[]{1, 2});
        int[] r2 = topKFrequent(new int[]{1}, 1);
        System.out.println(Arrays.toString(r2));
        assert Arrays.equals(r2, new int[]{1});
        int[] r3 = topKFrequent(new int[]{4, 4, 4, 2, 2, 3, 3, 3, 3}, 2);
        System.out.println(Arrays.toString(r3));
        assert Arrays.equals(sorted(r3), new int[]{3, 4});
        System.out.println("前K个高频元素：全部用例通过");
    }
}
', '堆', '中等', 91 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '前K个高频元素');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '数据流的中位数', '动态维护数据流的中位数', '【题目】设计数据结构，支持 addNum 添加整数、findMedian 返回当前所有数的中位数（偶数个取中间两数均值）。

【思路】对顶双堆：大顶堆放较小的一半，小顶堆放较大的一半，始终保持两堆大小差 ≤1。addNum 时先把数放进大顶堆，再把大顶堆堆顶（较小半区的最大值）挪给小顶堆，若小顶堆更大则再挪回来——这一来一回保证：1) 所有小数在大顶堆、大数在小顶堆；2) 数量均衡。findMedian 时奇数取大顶堆堆顶，偶数取两堆顶均值，全部 O(1)。

【复杂度】addNum O(logn)，findMedian O(1)，空间 O(n)。

【易错点】1) 大顶堆用 Collections.reverseOrder() 或 (a,b)->b-a 构造；2) 均衡方向必须固定套路（先全进大顶堆再调剂），随意放会破坏「大顶堆元素都 ≤ 小顶堆元素」的不变量；3) 偶数个时 (a+b)/2.0 用 double 防整除与溢出。', 'import java.util.*;
class Main {
    static class MedianFinder {
        PriorityQueue<Integer> small = new PriorityQueue<>(Collections.reverseOrder());
        PriorityQueue<Integer> large = new PriorityQueue<>();
        public void addNum(int num) {
            small.offer(num);
            large.offer(small.poll());
            if (large.size() > small.size()) small.offer(large.poll());
        }
        public double findMedian() {
            if (small.size() > large.size()) return small.peek();
            return (small.peek() + large.peek()) / 2.0;
        }
    }
    public static void main(String[] args) {
        MedianFinder f1 = new MedianFinder();
        f1.addNum(1);
        f1.addNum(2);
        System.out.println(f1.findMedian());
        assert f1.findMedian() == 1.5;
        f1.addNum(3);
        System.out.println(f1.findMedian());
        assert f1.findMedian() == 2.0;
        MedianFinder f2 = new MedianFinder();
        f2.addNum(5);
        f2.addNum(15);
        System.out.println(f2.findMedian());
        assert f2.findMedian() == 10.0;
        System.out.println("数据流的中位数：全部用例通过");
    }
}
', '堆', '困难', 92 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '数据流的中位数');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', 'LRU缓存', '设计最近最少使用缓存', '【题目】设计 LRU 缓存：get(key) 与 put(key,value) 都 O(1)；超出容量时淘汰最久未使用的项；被访问过的项视为「最近使用」。

【思路】哈希表 + 双向链表：哈希表 key→节点 提供 O(1) 定位；双向链表按使用先后排序，头部是最近使用、尾部是最久未用。get 命中后把节点移到头部；put 若已存在则更新值并移到头部，否则新建插入头部，超容量时删除尾节点并在哈希表中除名。用 dummy 头尾节点消除空表特判。Java 的 LinkedHashMap（accessOrder=true）三行就能实现，但面试要求手写。

【复杂度】get/put 均 O(1)，空间 O(capacity)。

【易错点】1) 双向链表删除节点要同时改前后两个指针；2) 淘汰尾节点时别忘了从哈希表移除，否则脏数据导致 get 穿透；3) put 已存在的 key 不增加容量；4) 移到头部 = 先摘除再头插，两步都要写全。', 'import java.util.*;
class Main {
    static class LRUCache {
        static class Node {
            int key, val;
            Node prev, next;
            Node(int k, int v) { key = k; val = v; }
        }
        private final int capacity;
        private final Map<Integer, Node> map = new HashMap<>();
        private final Node head = new Node(0, 0), tail = new Node(0, 0);
        LRUCache(int capacity) {
            this.capacity = capacity;
            head.next = tail;
            tail.prev = head;
        }
        public int get(int key) {
            Node node = map.get(key);
            if (node == null) return -1;
            moveToHead(node);
            return node.val;
        }
        public void put(int key, int value) {
            Node node = map.get(key);
            if (node != null) {
                node.val = value;
                moveToHead(node);
            } else {
                Node fresh = new Node(key, value);
                map.put(key, fresh);
                addToHead(fresh);
                if (map.size() > capacity) {
                    Node last = tail.prev;
                    remove(last);
                    map.remove(last.key);
                }
            }
        }
        private void moveToHead(Node node) {
            remove(node);
            addToHead(node);
        }
        private void remove(Node node) {
            node.prev.next = node.next;
            node.next.prev = node.prev;
        }
        private void addToHead(Node node) {
            node.next = head.next;
            node.prev = head;
            head.next.prev = node;
            head.next = node;
        }
    }
    public static void main(String[] args) {
        LRUCache c = new LRUCache(2);
        c.put(1, 1);
        c.put(2, 2);
        System.out.println(c.get(1));
        assert c.get(1) == 1;
        c.put(3, 3);
        System.out.println(c.get(2));
        assert c.get(2) == -1;
        c.put(4, 4);
        System.out.println(c.get(1));
        assert c.get(1) == -1;
        System.out.println(c.get(3) + " " + c.get(4));
        assert c.get(3) == 3 && c.get(4) == 4;
        System.out.println("LRU缓存：全部用例通过");
    }
}
', '设计', '中等', 93 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = 'LRU缓存');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '用栈实现队列', '只用两个栈实现先进先出队列', '【题目】仅用两个栈实现队列，支持 push、pop、peek、empty，要求均摊 O(1)。

【思路】栈是后进先出，两个栈一倒就成了先进先出：in 栈负责接收 push；out 栈负责出队——只要 out 非空，栈顶就是全队最早元素；out 空了就把 in 的元素全部倒入 out（倒序后最早的在栈顶）。倒腾动作「懒惰」地进行：只有需要出队且 out 为空时才搬运，每个元素一生恰好进出两个栈各一次，均摊 O(1)。

【复杂度】push O(1)，pop/peek 均摊 O(1)，空间 O(n)。

【易错点】1) 搬运前必须确认 out 为空，否则会把队列中间元素提前置顶，破坏 FIFO 顺序；2) empty 要同时看两个栈；3) peek 与 pop 共用搬运逻辑，别复制粘贴出错；4) 面试常追问「两个队列实现栈」，思想对偶。', 'import java.util.*;
class Main {
    static class MyQueue {
        Deque<Integer> in = new ArrayDeque<>();
        Deque<Integer> out = new ArrayDeque<>();
        public void push(int x) { in.push(x); }
        public int pop() {
            move();
            return out.pop();
        }
        public int peek() {
            move();
            return out.peek();
        }
        public boolean empty() {
            return in.isEmpty() && out.isEmpty();
        }
        private void move() {
            if (out.isEmpty()) {
                while (!in.isEmpty()) out.push(in.pop());
            }
        }
    }
    public static void main(String[] args) {
        MyQueue q = new MyQueue();
        q.push(1);
        q.push(2);
        q.push(3);
        System.out.println(q.peek());
        assert q.peek() == 1;
        System.out.println(q.pop());
        assert q.pop() == 2;
        System.out.println(q.empty());
        assert !q.empty();
        q.push(4);
        int v3 = q.pop();
        int v4 = q.pop();
        System.out.println(v3 + " " + v4);
        assert v3 == 3 && v4 == 4;
        assert q.empty();
        System.out.println("用栈实现队列：全部用例通过");
    }
}
', '栈', '简单', 94 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '用栈实现队列');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '柱状图中最大的矩形', '求柱状图中能勾勒出的最大矩形面积', '【题目】给定柱状图各柱高度（宽度均为 1），求在其中能勾勒出的最大矩形面积。

【思路】以某根柱子为高时，矩形能扩展到「左右第一个更矮柱子」之间。单调栈一次遍历求出所有柱的左右边界：维护高度递增的下标栈，当当前高度 h[i] 小于栈顶高度时，栈顶柱的右边界就是 i、左边界是新栈顶，面积 = h[栈顶]×(i-新栈顶-1)，弹出并循环。数组首尾各补一根高度 0 的哨兵柱，既保证所有柱子都能被弹出结算，又免去栈空判断。

【复杂度】时间 O(n)，空间 O(n)。

【易错点】1) 宽度是 i-stack.peek()-1（两根「更矮柱」之间不含端点）；2) 弹栈后要立刻用新栈顶算左边界，不能保存旧栈顶之后再用；3) 哨兵柱（首尾补 0）是本写法最省心的技巧，但记得遍历时用的是补长后的数组；4) 每根柱至多进出栈一次，均摊 O(n)。', 'import java.util.*;
class Main {
    public static int largestRectangleArea(int[] heights) {
        int n = heights.length;
        int[] h = new int[n + 2];
        System.arraycopy(heights, 0, h, 1, n);
        Deque<Integer> stack = new ArrayDeque<>();
        int best = 0;
        for (int i = 0; i < h.length; i++) {
            while (!stack.isEmpty() && h[i] < h[stack.peek()]) {
                int height = h[stack.pop()];
                best = Math.max(best, height * (i - stack.peek() - 1));
            }
            stack.push(i);
        }
        return best;
    }
    public static void main(String[] args) {
        int r1 = largestRectangleArea(new int[]{2, 1, 5, 6, 2, 3});
        System.out.println(r1);
        assert r1 == 10;
        int r2 = largestRectangleArea(new int[]{2, 4});
        System.out.println(r2);
        assert r2 == 4;
        int r3 = largestRectangleArea(new int[]{1});
        System.out.println(r3);
        assert r3 == 1;
        System.out.println("柱状图中最大的矩形：全部用例通过");
    }
}
', '单调栈', '困难', 95 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '柱状图中最大的矩形');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '快速排序', '实现快速排序', '【题目】实现快速排序，将整数数组原地升序排序。

【思路】分治：选基准 pivot，一趟划分把 ≤pivot 的放左、≥pivot 的放右，再对左右两段递归。本实现用「双指针从两端向中间夹」的 Hoare 风格划分：i 从左找 ≥pivot 的，j 从右找 ≤pivot 的，交换后各自前进，直到 i>j；递归区间为 [lo,j] 与 [i,hi]。基准取中点元素，避免在已有序数组上退化成 O(n²)。

【复杂度】平均时间 O(nlogn)，最坏 O(n²)（可用随机基准规避），空间 O(logn)（递归栈）。

【易错点】1) 内层 while(a[i]<pivot) 不加 i<=j 保护的前提是 pivot 取自数组内部，必能拦住指针；2) 递归边界是 j 和 i 而不是 mid±1，Hoare 划分最易写错这里；3) lo>=hi 作为递归终止；4) 与归并排序对比：快排原地但不稳定，归并稳定但需 O(n) 空间。', 'import java.util.*;
class Main {
    public static void quickSort(int[] a, int lo, int hi) {
        if (lo >= hi) return;
        int pivot = a[(lo + hi) / 2];
        int i = lo, j = hi;
        while (i <= j) {
            while (a[i] < pivot) i++;
            while (a[j] > pivot) j--;
            if (i <= j) {
                int t = a[i];
                a[i] = a[j];
                a[j] = t;
                i++;
                j--;
            }
        }
        quickSort(a, lo, j);
        quickSort(a, i, hi);
    }
    public static void main(String[] args) {
        int[] a = {3, 6, 1, 8, 2, 9, 4};
        quickSort(a, 0, a.length - 1);
        System.out.println(Arrays.toString(a));
        assert Arrays.equals(a, new int[]{1, 2, 3, 4, 6, 8, 9});
        int[] b = {5, 5, 5};
        quickSort(b, 0, b.length - 1);
        System.out.println(Arrays.toString(b));
        assert Arrays.equals(b, new int[]{5, 5, 5});
        int[] c = {2, 1};
        quickSort(c, 0, c.length - 1);
        System.out.println(Arrays.toString(c));
        assert Arrays.equals(c, new int[]{1, 2});
        System.out.println("快速排序：全部用例通过");
    }
}
', '排序', '中等', 96 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '快速排序');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '归并排序', '实现归并排序', '【题目】实现归并排序，将整数数组升序排序。

【思路】分治：递归把数组对半劈开分别排序，再合并两个有序半区。合并借助辅助数组 tmp：双指针 i、j 分别指向两半，每次取较小者写入 tmp，最后把 tmp 段拷回原数组。本实现加了「已有序提前返回」的小优化：a[mid]<=a[mid+1] 时两半天然有序，跳过合并。归并是稳定排序，也是链表排序与外部排序（海量数据）的基础。

【复杂度】时间 O(nlogn)（最坏也是），空间 O(n)。

【易错点】1) 合并循环条件 i<=mid || j<=hi，两个半区剩余元素都要处理，短路求值的顺序保证不越界；2) 拷回时范围是 [lo,hi] 不是整个数组；3) tmp 只开一次全局复用，别在递归里反复 new；4) 与快排对比记忆：归并稳定、最坏 O(nlogn)，但需要 O(n) 辅助空间。', 'import java.util.*;
class Main {
    static int[] tmp;
    public static void mergeSort(int[] a) {
        tmp = new int[a.length];
        sort(a, 0, a.length - 1);
    }
    static void sort(int[] a, int lo, int hi) {
        if (lo >= hi) return;
        int mid = (lo + hi) / 2;
        sort(a, lo, mid);
        sort(a, mid + 1, hi);
        if (a[mid] <= a[mid + 1]) return;
        int i = lo, j = mid + 1, k = lo;
        while (i <= mid || j <= hi) {
            if (j > hi || (i <= mid && a[i] <= a[j])) tmp[k++] = a[i++];
            else tmp[k++] = a[j++];
        }
        for (i = lo; i <= hi; i++) a[i] = tmp[i];
    }
    public static void main(String[] args) {
        int[] a = {38, 27, 43, 3, 9, 82, 10};
        mergeSort(a);
        System.out.println(Arrays.toString(a));
        assert Arrays.equals(a, new int[]{3, 9, 10, 27, 38, 43, 82});
        int[] b = {1};
        mergeSort(b);
        System.out.println(Arrays.toString(b));
        assert Arrays.equals(b, new int[]{1});
        int[] c = {4, 3, 2, 1};
        mergeSort(c);
        System.out.println(Arrays.toString(c));
        assert Arrays.equals(c, new int[]{1, 2, 3, 4});
        System.out.println("归并排序：全部用例通过");
    }
}
', '排序', '中等', 97 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '归并排序');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '搜索旋转排序数组', '在旋转过的升序数组中查找目标值', '【题目】升序数组（无重复）在某未知下标处旋转，如 [4,5,6,7,0,1,2]，要求 O(logn) 查找 target 的下标，不存在返回 -1。

【思路】旋转数组的特点是：任意一刀下去，两半中至少有一半仍然有序。二分判断哪半有序，再判断 target 是否落在有序半的范围内：在则缩到该半，不在则去另一半。以 nums[lo]<=nums[mid] 判定左半有序（相等是因为 lo==mid 时也算有序）；左半有序时 target∈[nums[lo],nums[mid]) 才在左半，否则去右半，右半对称处理。

【复杂度】时间 O(logn)，空间 O(1)。

【易错点】1) 判有序的等号（nums[lo]<=nums[mid]）必须带，lo==mid 时漏掉会死循环；2) 范围判断用半开半闭，mid 本身已经单独判过相等；3) 有重复元素时该法退化为 O(n)（本题保证无重复）；4) 与「旋转数组找最小值」是姊妹题，思路一致。', 'class Main {
    public static int search(int[] nums, int target) {
        int lo = 0, hi = nums.length - 1;
        while (lo <= hi) {
            int mid = (lo + hi) / 2;
            if (nums[mid] == target) return mid;
            if (nums[lo] <= nums[mid]) {
                if (nums[lo] <= target && target < nums[mid]) hi = mid - 1;
                else lo = mid + 1;
            } else {
                if (nums[mid] < target && target <= nums[hi]) lo = mid + 1;
                else hi = mid - 1;
            }
        }
        return -1;
    }
    public static void main(String[] args) {
        int r1 = search(new int[]{4, 5, 6, 7, 0, 1, 2}, 0);
        System.out.println(r1);
        assert r1 == 4;
        int r2 = search(new int[]{4, 5, 6, 7, 0, 1, 2}, 3);
        System.out.println(r2);
        assert r2 == -1;
        int r3 = search(new int[]{1}, 0);
        System.out.println(r3);
        assert r3 == -1;
        int r4 = search(new int[]{5, 1, 3}, 5);
        System.out.println(r4);
        assert r4 == 0;
        System.out.println("搜索旋转排序数组：全部用例通过");
    }
}
', '二分查找', '中等', 98 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '搜索旋转排序数组');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '二分查找', '在升序数组中查找目标值', '【题目】给定升序整数数组 nums 和 target，找到返回下标，找不到返回 -1，要求 O(logn)。

【思路】闭区间 [lo,hi] 写法：每轮取中点 mid，相等即返回；nums[mid]<target 说明目标只可能在右半，lo=mid+1；否则 hi=mid-1。区间每轮至少缩一半，logn 轮结束。中点用 lo+(hi-lo)/2 防止 lo+hi 溢出（Java 中 int 相加可能溢出，虽然本题数据范围一般碰不到，但这是必须养成的习惯）。

【复杂度】时间 O(logn)，空间 O(1)。

【易错点】1) 循环条件 lo<=hi（闭区间）与缩边 mid±1 必须配套；若写 lo<hi 配 hi=mid 是另一套「左闭右开」模板，两套混用必死循环或漏解；2) 数组必须有序，这是前提；3) 返回值是下标不是元素值。', 'class Main {
    public static int binarySearch(int[] nums, int target) {
        int lo = 0, hi = nums.length - 1;
        while (lo <= hi) {
            int mid = lo + (hi - lo) / 2;
            if (nums[mid] == target) return mid;
            if (nums[mid] < target) lo = mid + 1;
            else hi = mid - 1;
        }
        return -1;
    }
    public static void main(String[] args) {
        int r1 = binarySearch(new int[]{-1, 0, 3, 5, 9, 12}, 9);
        System.out.println(r1);
        assert r1 == 4;
        int r2 = binarySearch(new int[]{-1, 0, 3, 5, 9, 12}, 2);
        System.out.println(r2);
        assert r2 == -1;
        int r3 = binarySearch(new int[]{5}, 5);
        System.out.println(r3);
        assert r3 == 0;
        System.out.println("二分查找：全部用例通过");
    }
}
', '二分查找', '简单', 99 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '二分查找');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '查找元素的首尾位置', '在排序数组中找 target 的起止下标', '【题目】升序数组 nums（可含重复）中查找 target，返回它第一次和最后一次出现的下标，不存在返回 [-1,-1]，要求 O(logn)。

【思路】两次「下界」二分：lowerBound(t) 返回第一个 ≥t 的下标。那么 first=lowerBound(target)，last=lowerBound(target+1)-1。先检查 first 是否越界或 nums[first]≠target（不存在）。下界二分模板：lo<hi、nums[mid]<t 时 lo=mid+1，否则 hi=mid，收敛到第一个不小于 t 的位置。这套模板比「分别找左右边界」的两套定制二分更不易错。

【复杂度】时间 O(logn)，空间 O(1)。

【易错点】1) 找到 first 后必须先验证 nums[first]==target，否则会把「插入位置」误当答案；2) lowerBound 循环条件是 lo<hi 且 hi 取 mid 而不是 mid-1，与闭区间模板不同，混用会死循环；3) 空数组天然返回 [-1,-1]，注意越界保护。', 'import java.util.*;
class Main {
    public static int[] searchRange(int[] nums, int target) {
        int first = lowerBound(nums, target);
        if (first == nums.length || nums[first] != target) return new int[]{-1, -1};
        int last = lowerBound(nums, target + 1) - 1;
        return new int[]{first, last};
    }
    static int lowerBound(int[] nums, int target) {
        int lo = 0, hi = nums.length;
        while (lo < hi) {
            int mid = (lo + hi) / 2;
            if (nums[mid] < target) lo = mid + 1;
            else hi = mid;
        }
        return lo;
    }
    public static void main(String[] args) {
        int[] r1 = searchRange(new int[]{5, 7, 7, 8, 8, 10}, 8);
        System.out.println(Arrays.toString(r1));
        assert Arrays.equals(r1, new int[]{3, 4});
        int[] r2 = searchRange(new int[]{5, 7, 7, 8, 8, 10}, 6);
        System.out.println(Arrays.toString(r2));
        assert Arrays.equals(r2, new int[]{-1, -1});
        int[] r3 = searchRange(new int[]{}, 0);
        System.out.println(Arrays.toString(r3));
        assert Arrays.equals(r3, new int[]{-1, -1});
        System.out.println("查找元素的首尾位置：全部用例通过");
    }
}
', '二分查找', '中等', 100 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '查找元素的首尾位置');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '分发饼干', '用最少饼干满足最多孩子', '【题目】每个孩子有胃口 g[i]，每块饼干有尺寸 s[j]，饼干尺寸 ≥ 胃口才能满足该孩子，每块饼干最多分给一个孩子，求最多能满足多少孩子。

【思路】贪心 + 双指针：把胃口和饼干都排序，用最小的饼干去试最小的孩子——能满足就立刻配对（双方指针都前进），不能满足就换更大的饼干（只动饼干指针）。直觉证明：如果最小饼干能满足最小胃口，那把它留给任何其他孩子都不会更优；若不满足，只能换饼干。排序后一次扫描即得最优。

【复杂度】时间 O(nlogn+mlogm)（主要是排序），空间 O(logn)（排序栈）。

【易错点】1) 是两个数组都排序，只排一个会让双指针失去单调性；2) 指针推进条件：s[j]>=g[i] 时 i++，无论是否满足 j 都 ++；3) 返回值是 i（满足的孩子数），不是 j。', 'import java.util.*;
class Main {
    public static int findContentChildren(int[] g, int[] s) {
        Arrays.sort(g);
        Arrays.sort(s);
        int i = 0, j = 0;
        while (i < g.length && j < s.length) {
            if (s[j] >= g[i]) i++;
            j++;
        }
        return i;
    }
    public static void main(String[] args) {
        int r1 = findContentChildren(new int[]{1, 2, 3}, new int[]{1, 1});
        System.out.println(r1);
        assert r1 == 1;
        int r2 = findContentChildren(new int[]{1, 2}, new int[]{1, 2, 3});
        System.out.println(r2);
        assert r2 == 2;
        int r3 = findContentChildren(new int[]{10, 9, 8, 7}, new int[]{5, 6, 7, 8});
        System.out.println(r3);
        assert r3 == 2;
        System.out.println("分发饼干：全部用例通过");
    }
}
', '贪心', '简单', 101 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '分发饼干');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '跳跃游戏', '判断能否跳到数组最后一个下标', '【题目】数组每个元素表示在该位置最多可跳的步数，从下标 0 出发，判断能否到达最后一个下标。

【思路】贪心维护「当前能到达的最远下标」reach：从左到右扫描，若某个下标 i 已经超过 reach，说明它根本到不了，直接 false；否则用 i+nums[i] 更新 reach。扫完即到达（或越过）终点。无需记录具体跳法，覆盖范围单调扩张的性质保证贪心正确：任何位置能到达当且仅当它的下标不超过某次扩张后的 reach。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) 先判 i>reach 再更新 reach，顺序颠倒会用「到不了的位置」去扩张；2) reach 只增不减，取 max；3) 单元素数组直接 true；4) 「跳跃游戏 II」求最少跳数，用「当前步覆盖边界 + 下一步最远」双变量贪心，是进阶版。', 'class Main {
    public static boolean canJump(int[] nums) {
        int reach = 0;
        for (int i = 0; i < nums.length; i++) {
            if (i > reach) return false;
            reach = Math.max(reach, i + nums[i]);
        }
        return true;
    }
    public static void main(String[] args) {
        boolean r1 = canJump(new int[]{2, 3, 1, 1, 4});
        System.out.println(r1);
        assert r1;
        boolean r2 = canJump(new int[]{3, 2, 1, 0, 4});
        System.out.println(r2);
        assert !r2;
        boolean r3 = canJump(new int[]{0});
        System.out.println(r3);
        assert r3;
        System.out.println("跳跃游戏：全部用例通过");
    }
}
', '贪心', '中等', 102 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '跳跃游戏');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '只出现一次的数字', '找出只出现一次的数字', '【题目】数组中除某个元素只出现一次外，其余元素都出现两次，找出那个只出现一次的元素，要求 O(n) 时间 O(1) 空间。

【思路】异或运算两条性质：a^a=0、a^0=a，且异或满足交换律结合律。把全部元素异或起来，成对的数两两抵消为 0，剩下的就是落单的那个。全程不需要额外数据结构，正是位运算题的入门招牌。

【复杂度】时间 O(n)，空间 O(1)。

【易错点】1) 初值必须是 0（0^x=x），误用 1 或第一个元素都会错；2) 顺序无关，异或满足交换律；3) 若题目变成「一个数出现一次其余出现三次」，位异或失效，需按位统计 1 的个数对 3 取模；4) Java 中 int 异或对负数同样按补码正确工作。', 'class Main {
    public static int singleNumber(int[] nums) {
        int ans = 0;
        for (int x : nums) ans ^= x;
        return ans;
    }
    public static void main(String[] args) {
        int r1 = singleNumber(new int[]{2, 2, 1});
        System.out.println(r1);
        assert r1 == 1;
        int r2 = singleNumber(new int[]{4, 1, 2, 1, 2});
        System.out.println(r2);
        assert r2 == 4;
        int r3 = singleNumber(new int[]{1});
        System.out.println(r3);
        assert r3 == 1;
        System.out.println("只出现一次的数字：全部用例通过");
    }
}
', '位运算', '简单', 103 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '只出现一次的数字');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '汉明距离', '求两个整数二进制位不同的位数', '【题目】两个整数之间的汉明距离是它们二进制表示中不同位的个数，给定 x、y 求汉明距离。

【思路】先异或：x^y 的每一位恰好标记了「x 与 y 在该位是否不同」——相同为 0、不同为 1。问题退化为统计异或结果的 1 位数：不断取最低位（xor&1）累加，再无符号右移一位，直到 xor 为 0。也可用技巧 xor&=(xor-1) 每次消去最低位的 1，循环次数等于 1 的个数。

【复杂度】时间 O(位数)=O(1)（int 固定 32 位），空间 O(1)。

【易错点】1) 右移必须用无符号 >>>，用 >> 时负数的符号位会补 1 导致死循环或多数；2) Integer.bitCount(x^y) 是现成 API，但面试要求手写；3) 循环条件是 xor!=0 而不是固定位数，提前结束更快。', 'class Main {
    public static int hammingDistance(int x, int y) {
        int xor = x ^ y, count = 0;
        while (xor != 0) {
            count += xor & 1;
            xor >>>= 1;
        }
        return count;
    }
    public static void main(String[] args) {
        int r1 = hammingDistance(1, 4);
        System.out.println(r1);
        assert r1 == 2;
        int r2 = hammingDistance(3, 1);
        System.out.println(r2);
        assert r2 == 1;
        int r3 = hammingDistance(0, 0);
        System.out.println(r3);
        assert r3 == 0;
        System.out.println("汉明距离：全部用例通过");
    }
}
', '位运算', '简单', 104 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '汉明距离');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '数组中的第K个最大元素', '求数组第 k 大的元素', '【题目】给定整数数组 nums 和 k，返回第 k 大的元素（排序后从大到小第 k 个）。

【思路】大小为 k 的最小堆：遍历数组，元素入堆，堆大小超过 k 就弹堆顶。结束时堆中恰好保留最大的 k 个元素，堆顶（其中最小者）就是第 k 大。为什么用最小堆：要淘汰的是「前 k 大里最差的」，最小堆顶正是它。另一种主流解法是快速选择（Quickselect）：平均 O(n)，利用快排划分定位第 k 大，面试中常被追问。

【复杂度】堆法时间 O(nlogk)，空间 O(k)；快速选择平均 O(n)。

【易错点】1) 「第 k 大」对应升序第 n-k 小，别与第 k 小混淆；2) 弹堆顶的条件是 size>k 不是 size==k；3) 返回堆顶用 peek 不是 poll；4) 有重复值时按「含重复的排名」计，本实现天然正确。', 'import java.util.*;
class Main {
    public static int findKthLargest(int[] nums, int k) {
        PriorityQueue<Integer> pq = new PriorityQueue<>();
        for (int x : nums) {
            pq.offer(x);
            if (pq.size() > k) pq.poll();
        }
        return pq.peek();
    }
    public static void main(String[] args) {
        int r1 = findKthLargest(new int[]{3, 2, 3, 1, 2, 4, 5, 5, 6}, 4);
        System.out.println(r1);
        assert r1 == 4;
        int r2 = findKthLargest(new int[]{3, 2, 1, 5, 6, 4}, 2);
        System.out.println(r2);
        assert r2 == 5;
        int r3 = findKthLargest(new int[]{1}, 1);
        System.out.println(r3);
        assert r3 == 1;
        System.out.println("数组中的第K个最大元素：全部用例通过");
    }
}
', '堆', '中等', 105 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '数组中的第K个最大元素');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', 'x的平方根', '求非负整数平方根的整数部分', '【题目】给定非负整数 x，计算并返回 x 的算术平方根（只保留整数部分，即向下取整），不允许用内置函数。

【思路】在 [1, x/2] 上二分（x≥2 时 sqrt(x)≤x/2）：mid 的平方 ≤x 则它是候选答案，记录后向右找更大的；否则向左收缩。最终记录值即 ⌊√x⌋。用 long 存 mid 与 mid*mid，避免 x 接近 Integer.MAX_VALUE 时平方溢出。x=0、1 直接返回自身。

【复杂度】时间 O(logx)，空间 O(1)。

【易错点】1) mid*mid 必须 long，int 会溢出导致死循环或错误答案；2) 记录答案的时机是「mid²≤x」，不是等于才记录；3) 二分上下界用 long 统一类型；4) 与「二分查找」模板对照：这是「找满足条件的最大值」型二分。', 'class Main {
    public static int mySqrt(int x) {
        if (x < 2) return x;
        long lo = 1, hi = x / 2, ans = 0;
        while (lo <= hi) {
            long mid = (lo + hi) / 2;
            if (mid * mid <= x) {
                ans = mid;
                lo = mid + 1;
            } else {
                hi = mid - 1;
            }
        }
        return (int) ans;
    }
    public static void main(String[] args) {
        int r1 = mySqrt(4);
        System.out.println(r1);
        assert r1 == 2;
        int r2 = mySqrt(8);
        System.out.println(r2);
        assert r2 == 2;
        int r3 = mySqrt(2147483647);
        System.out.println(r3);
        assert r3 == 46340;
        System.out.println("x的平方根：全部用例通过");
    }
}
', '二分查找', '简单', 106 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = 'x的平方根');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '寻找两个正序数组的中位数', 'O(log(m+n)) 求两有序数组中位数', '【题目】给定两个升序数组 nums1、nums2，求它们合并后的中位数，要求 O(log(m+n))。

【思路】在较短的数组上二分「分割线」：在 nums1 中取 i 个元素放左边，则 nums2 必须取 j=(m+n+1)/2-i 个。分割线合法 ⟺ nums1 左边最大值 ≤ nums2 右边最小值 且 nums2 左边最大值 ≤ nums1 右边最小值。满足时：总长为奇数，中位数=两边左端最大值；偶数，为左右端 max 与 min 的均值。不合法时按比较结果收缩 i 的二分区间。边界用 ±∞ 哨兵统一处理。

【复杂度】时间 O(logmin(m,n))，空间 O(1)。

【易错点】1) 一定在较短数组上二分，否则 j 可能越界；2) (m+n+1)/2 让奇数情况左边多一个，奇偶统一；3) i==0、i==m、j==0、j==n 四个边界用 MIN_VALUE/MAX_VALUE 哨兵，不要写 if 分支堆判断；4) 是 O(log) 要求把「合并后取中」的 O(m+n) 排除掉。', 'class Main {
    public static double findMedianSortedArrays(int[] a, int[] b) {
        if (a.length > b.length) return findMedianSortedArrays(b, a);
        int m = a.length, n = b.length;
        int lo = 0, hi = m;
        while (lo <= hi) {
            int i = (lo + hi) / 2;
            int j = (m + n + 1) / 2 - i;
            int aLeft = i == 0 ? Integer.MIN_VALUE : a[i - 1];
            int aRight = i == m ? Integer.MAX_VALUE : a[i];
            int bLeft = j == 0 ? Integer.MIN_VALUE : b[j - 1];
            int bRight = j == n ? Integer.MAX_VALUE : b[j];
            if (aLeft <= bRight && bLeft <= aRight) {
                if ((m + n) % 2 == 1) return Math.max(aLeft, bLeft);
                return (Math.max(aLeft, bLeft) + Math.min(aRight, bRight)) / 2.0;
            } else if (aLeft > bRight) {
                hi = i - 1;
            } else {
                lo = i + 1;
            }
        }
        throw new IllegalArgumentException("输入不是有序数组");
    }
    public static void main(String[] args) {
        double r1 = findMedianSortedArrays(new int[]{1, 3}, new int[]{2});
        System.out.println(r1);
        assert r1 == 2.0;
        double r2 = findMedianSortedArrays(new int[]{1, 2}, new int[]{3, 4});
        System.out.println(r2);
        assert r2 == 2.5;
        double r3 = findMedianSortedArrays(new int[]{}, new int[]{1});
        System.out.println(r3);
        assert r3 == 1.0;
        System.out.println("寻找两个正序数组的中位数：全部用例通过");
    }
}
', '二分查找', '困难', 107 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '寻找两个正序数组的中位数');
INSERT INTO course_contents (module, category, title, summary, content, code, tag, difficulty, sort) SELECT 'java', 'code', '位1的个数', '统计整数二进制中 1 的个数', '【题目】给定一个整数（按 32 位无符号处理），返回它二进制表示中 1 的个数（汉明重量）。

【思路】两种经典写法。其一：不断 n&(n-1)——这个操作恰好消去 n 最低位的 1，循环次数就是 1 的个数，稀疏时极快。其二：逐位检查 n&1 并无符号右移 >>>。本实现用第一种，它是「位1的个数」「只出现一次的数字 II」等一串位运算题的基本功。Java 也有现成 Integer.bitCount，但面试要求手写。

【复杂度】时间 O(1 的个数)（最多 32 次），空间 O(1)。

【易错点】1) 参数为负数时按补码处理，如 -3 的 32 位补码有 31 个 1，位运算天然正确；2) 若用右移法必须 >>>（无符号），>> 会让负数死循环；3) n&(n-1) 对 n=0 会得 0，循环条件 n!=0 先判即可。', 'class Main {
    public static int hammingWeight(int n) {
        int count = 0;
        while (n != 0) {
            n &= (n - 1);
            count++;
        }
        return count;
    }
    public static void main(String[] args) {
        int r1 = hammingWeight(11);
        System.out.println(r1);
        assert r1 == 3;
        int r2 = hammingWeight(128);
        System.out.println(r2);
        assert r2 == 1;
        int r3 = hammingWeight(-3);
        System.out.println(r3);
        assert r3 == 31;
        System.out.println("位1的个数：全部用例通过");
    }
}
', '位运算', '简单', 108 WHERE NOT EXISTS (SELECT 1 FROM course_contents WHERE module = 'java' AND category = 'code' AND title = '位1的个数');
