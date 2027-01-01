/* packages */
#import "/__Lib/Typst/Packages.typ": *
#show: environment

/* abbrs */
#import "/__Lib/Typst/Abbrs.typ": *
#let proof = proof-template.with(prefix: [证明：]) // more recommended by GPT 5.6 Luna, and get ce when try to use set/show
#let example = proof-template.with(prefix: [e.g.])
#let dist-law = proof-template.with(prefix: [d.l.])

#let var = "Var"
#let cov = $C o v$
#let limm = math.op("l.i.m.", limits: true)

/*
    字体设置
    Times New Roman 不支持中文
    NSimSun 新宋体
    默认小四号
*/
#set text(
    font: ("Times New Roman", "NSimSun"),
    size: 小四
)

/*
    页面设置
    A4
    页边缘：上下 2.54cm；左右 1.91cm
*/
#set page(
    paper: "a4",
    margin: (x: 2.54cm, y: 1.91cm), 
    numbering: "1"
)

/* specific math abbr. */
#let opp(x) = math.overline(x)
#let upr(x) = math.upright(x)
#let eve(x, y) = $upright(#x)_(#y)$

#let upra = $upr(A)$
#let uprb = $upr(B)$
#let oppa = $opp(upr(A))$
#let oppb = $opp(upr(B))$

#page(numbering: none)[
    #align(center + horizon)[

        #text(size: 40pt)[
            #set par(spacing: 40pt)
            
            Probability Theory

            &

            Stochastic Process
        ]

        #v(1em)
        #text(size: 20pt)[
            1001
        ]

        #v(6em)
        #text(size: 20pt)[
            #datetime.today().display()
        ]
    ]
]
#counter(page).update(1)

#set heading(numbering: "A.a.1.")

#set align(center)
#text(size: 四号)[
    #outline(
        title: [
            #v(0.5em)
            #text(size: 初号)[目录]
            #v(1em)
        ],
        indent: n => n * 1em,
        depth: 3 // only Part, Chapter & Section will display
    )
]

#pagebreak()
#counter(page).update(1)
#set align(start)

#show heading: it => {
    let arr = counter(heading).get()
    
    if it.level == 1 {
        pagebreak(weak: true)
        set align(center)
        set text(size: 初号)
        it
        v(1em)
    }
    else if it.level == 2 {
        set align(center)
        set text(size: 二号)
        it
    }
    else if it.level == 3 {
        it
    }
    else {
        it.body
    }
}

= 基础

== 随机事件及运算

=== 随机事件

随机试验：可重复，所有可能结果可知，结果不可预知。
Trial / Experiment, T/E

样本空间 $SS$：样本点的集合

事件 $A subset SS$：样本空间的子集，触发任意一个样本点均属发生 \
基本事件 ${e}$ \
不可能事件 $emptyset$ \
必然事件 $SS$

=== 事件的关系

#table(
    columns: 3, 
    [$A subset B$], [$B$ 包含 $A$], [$A$ 发生 $arrow$ $B$ 发生], 
    [$A = B$], [$A$ 和 $B$ 相等], [$A subset B and B subset A$], 
    [], [$A$ 和 $B$ 互不相容/互斥], [$A B = emptyset$],
    [], [$A$ 和 $B$ 互为对立事件], [$A union B = SS and A inter B = emptyset$]
)

=== 事件的运算

#table(
    columns: 3,
    [$A union B$], [和事件], [$A$ 和 $B$ 有一个发生], 
    [$A inter B slash A B$], [积事件], [$A$ 和 $B$ 都发生], 
    [$A - B$], [差事件], [$A$ 发生 $B$ 不发生], 
    [$opp(A)$], [逆事件], [$A$ 不发生]
)

运算律：
- 交换律，结合律，分配律
- De Morgan's：对至多可列个事件，$opp(union.big A) = inter.big opp(A)$，$opp(inter.big A) = union.big opp(A)$

汉语转化为式子：从后往前（a.k.a. 定语从内到外），有 #imply $union$；量词；否定 #imply $opp(A)$

== 事件的概率

- 客观概率：事件可多次重复，如“抛硬币正面的概率”。
- 主观概率：事件不可多次重复，如“明天下雨的概率”。

=== 历史

==== 统计定义

$n to oo space f_n (A) to P(A)$ 频率估计概率。

==== 古典概型

基本事件概率必须一样。

- #[
    放球问题：$n$ 个球 $N$ 个盒

    球在哪个盒：$SS_1 = {(p_1, dots.c, p_n): p_i in [1, N] inter NN}$

    盒有哪些球：$SS_2 = {(S_1, dots.c, S_N): S_i subset [1, n] inter NN, S_i inter S_j = emptyset, union.big S_i = [1, n] inter NN}$
]

- 生日悖论

==== 几何概型

古典概型推广，记 $L$ 为度量，$P(A) := (L(A))/(L(Omega))$

Bertrand Paradox：单位圆随机弦，长度超过内接等边三角形边长 $sqrt(3)$ 的概率？
- 定一点 $A$，圆上随机取 $B$：$P = 1/3$
- 弦心距 $< 1/2$：$P = 1/2$
- 弦中点在 $r = 1/2$ 的小圆内：$P = 1/4$

=== 公理化

$cal(F)$ 为样本空间 $Omega$ 上的 $sigma$-代数（$tilde cal(F) = 2^Omega$），$P: cal(F) arrow.r.hook RR$，若 $P$ 满足：
#[
    #set enum(numbering: "a.")
    + $forall A in cal(F)$, $P(A) gt.slant 0$
    + $P(Omega) = 1$
    + #[
        可列可加性：
        若 $A_i in cal(F)$, $i = 1, dots.c$ 满足 $A_i inter A_j = emptyset$，则
        $ P(union.big_(i = 1)^oo A_i) = sum_(i = 1)^oo P(A_i) $
    ]
]
则称 $P$ 为定义在 $(Omega, cal(F))$ 上的概率，概率空间 $(Omega, cal(F), P)$

性质：
+ #[
    $P(emptyset) = 0$
]

+ #[
    若 ${A_n}$ 为一列两两互不相容事件，则
    $ P(union.big_(i = 1)^n A_i) = sum_(i = 1)^n P(A_i) $

    证明：补 $emptyset$，但需说明 $A_i ' A_j ' = emptyset$
]
+ #[
    $P(A) = 1 - P(opp(A))$
]
+ #[
    单调性：若 $A subset B$，则 $P(B - A) = P(B) - P(A)$，于是 $P(A) leq P(B)$
]
+ #[
    $P(A union B) = P(A) + P(B) - P(A B)$

    推广：$ P(union.big_(i = 1)^(n) A_i) = sum_(S subset {1, dots.c, n}) (-1)^(|S| - 1) P(product_(i in S) A_i) $

    证明：$A union B = A union (B - A B)$，二者互不相容。又 $A B subset B$，$P(B - A B) = P(B) - P(A B)$
]
+ #[
    连续性：\
    a. 若 $A_1 subset A_2 subset dots.c$，记 $A = union.big A_i$，则 $P(A) = lim P(A_i)$ \
    b. 若 $A_1 supset A_2 supset dots.c$，记 $A = inter.big A_i$，则 $P(A) = lim P(A_i)$

    #proof()[
        a. 单调有界有极限。取 $B_1 = A_1, B_i = A_i - A_(i - 1)$，则 $A = union.big B_i$。

        b. 依单调性，$P(A_1) geq P(A_2) geq dots.c geq P(A) geq 0$。
    ]
]

== 条件概率

=== 定义

给定 $(Omega, cal(F), P)$，设事件 $B$ 满足 $P(B) > 0$，定义映射
$ P(ast | B): cal(F) arrow.hook RR\
P(A | B) arrow.bar P(A B)/P(B) $
依次验证 $P(ast | B)$ 满足公理化的 3 个条件，故其确为概率，称条件概率。继而概率的 6 条性质可以迁移到条件概率。

// === 公式

=== 乘法公式

$P(B) > 0$ 时，$P(A B) = P(A) times P(A | B) = P(B) times P(B | A)$

推广：若 $P(A_1 dots.c A_(n - 1)) > 0$，则
$ P(A_1 dots.c A_n) = P(A_1) times P(A_2 | A_1) times P(A_3 | A_1 A_2) times dots.c times P(A_n | A_1 dots.c A_(n - 1)) $

于是 $n$ 个事件的交可视为 $n$ 个事件依次发生。

=== 全概率公式

一个 $SS$ 的划分 ${B_n}$ 是满足如下条件的一列事件：\
a. $B_i B_j = emptyset$ \
b. $union.big B_i = SS$

取一列划分 ${B_n}$，则：
$ P(A) = sum P(A | B_i) P(B_i) $
#proof()[
    $A = A SS = A (union B_i) = union (A B_i)$，而 $(A B_i) inter (A B_j) = emptyset$。由可列可加性展开，再基于乘法公式。
]

推论：$min{P(A | B_i)} leq P(A) leq max{P(A | B_i)}$

=== 贝叶斯公式

- #[
    两枚硬币：一枚正反一样，一枚正常。等概率随机取一枚，在连抛两次都是正面的条件下，第三次是正面的概率？

    记事件 $eve(A, i)$ 为第 $i$ 次为正面，$upr(F)$ 为使用正常硬币。已知 $P(eve(A, ast) | upr(F)) = 1/2 en P(eve(A, ast) | opp(upr(F))) = 1$

    在第一次实验前：$P(upr(F)) = 1/2 en P(opp(upr(F))) = 1/2$

    在第一次实验后 a.k.a. 第二次实验前：
    $ P(upr(F) | eve(A, 1)) &= P(upr(F)eve(A, 1))/P(eve(A, 1))
    = (P(eve(A, 1) | upr(F)) P(upr(F)))/(P(eve(A, 1) | upr(F)) P(upr(F)) sp + sp P(eve(A, 1) | upr(opp(F))) P(opp(upr(F)))) \
    &= (1/2 times 1/2)/(1/2 times 1/2 + 1 times 1/2) = 1/3 $

    第二次实验后，将其视为在第一次基础上的实验，第一次的后验概率变为第二次的先验概率：（形式上，所有推演套在 $P(ast | eve(A, 1))$ 中。亦可看作 $P(upr(F) eve(A, 1) eve(A, 2))  slash P(eve(A, 1) eve(A, 2))$ *上下同除* $P(eve(A, 1))$。）
    $ P(upr(F) | eve(A, 1) eve(A, 2)) &= (P(upr(F) eve(A, 2) | eve(A, 1)))/(P(eve(A, 2) | eve(A, 1)))
    = (P(eve(A, 2) | upr(F) eve(A, 1)) P(upr(F) | eve(A, 1)))/(P(eve(A, 2) | upr(F) eve(A, 1)) P(upr(F) | eve(A, 1)) + P(eve(A, 2) | opp(upr(F)) eve(A, 1)) P(opp(upr(F)) | eve(A, 1))) \
    &= (1/2 times 1/3)/(1/2 times 1/3 + 1 times 2/3) = 1/5 $
    
    另一方面，把第一次的式子代入第二次：
    $ &quad P(upr(F) | eve(A, 1) eve(A, 2)) \
    &= (P(eve(A, 2) | upr(F) eve(A, 1)) P(upr(F) | eve(A, 1)))/(P(eve(A, 2) | upr(F) eve(A, 1)) P(upr(F) | eve(A, 1)) + P(eve(A, 2) | opp(upr(F)) eve(A, 1)) P(opp(upr(F)) | eve(A, 1))) \
    &= (P(eve(A, 2) | upr(F) eve(A, 1)) times (P(eve(A, 1) | upr(F)) P(upr(F)))/(P(eve(A, 1) | upr(F)) P(upr(F)) + P(eve(A, 1) | upr(opp(F))) P(opp(upr(F)))))/(P(eve(A, 2) | upr(F) eve(A, 1)) times (P(eve(A, 1) | upr(F)) P(upr(F)))/(P(eve(A, 1) | upr(F)) P(upr(F)) + P(eve(A, 1) | upr(opp(F))) P(opp(upr(F)))) + P(eve(A, 2) | opp(upr(F)) eve(A, 1)) times (P(eve(A, 1) | opp(upr(F))) P(opp(upr(F))))/(P(eve(A, 1) | upr(F)) P(upr(F)) + P(eve(A, 1) | upr(opp(F))) P(opp(upr(F)))))\
    &= (P(eve(A, 2) | upr(F) eve(A, 1)) P(eve(A, 1) | upr(F)) P(upr(F)))/(P(eve(A, 2) | upr(F) eve(A, 1)) P(eve(A, 1) | upr(F)) P(upr(F)) sp + sp P(eve(A, 2) | opp(upr(F)) eve(A, 1)) P(eve(A, 1) | opp(upr(F))) P(opp(upr(F))))\
    &= (1/2 times 1/2 times 1/2)/(1/2 times 1/2 times 1/2 + 1 times 1 times 1/2) = 1/5 $

    可见使用两次贝叶斯公式和使用一次是等价的。

    最后，
    $ P(eve(A, 3) | eve(A, 1) eve(A, 2)) &= P(eve(A, 3) | upr(F) eve(A, 1) eve(A, 2)) P(upr(F) | eve(A, 1) eve(A, 2)) + P(eve(A, 3) | opp(upr(F)) eve(A, 1) eve(A, 2)) P(opp(upr(F)) | eve(A, 1) eve(A, 2)) \
    &= 1/2 times 1/5 + 1 times 4/5 = 9/10 $
]

#divider()

记 ${B_n}$ 为 $SS$ 的一个划分，若 $P(upr(A)) > 0$ 且 $forall i, P(B_i) > 0$，则：
$ P(B_t | upr(A)) = (P(upr(A) B_t))/(P(upr(A))) = (P(upr(A) | B_t) P(B_t))/(sum P(upr(A) | B_i) P(B_i)) $
核心源自乘法公式的交换性 Exchangability，算两次：$P(A B) = P(A) times P(A | B) = P(B) times P(B | A)$

推论：找主要原因看*乘积*而非单项 Product Matters !
$ arg max_t P(B_t | upr(A)) &= arg max_t (P(upr(A) | B_t) P(B_t))/(sum P(upr(A) | B_i) P(B_i)) \
&= arg max_t P(upr(A) | B_t) P(B_t) $

假设现有一列样本 ${x_n}$，视为一次实验与 $n$ 次连续实验是等价的，这称贝叶斯公式的相合性 Coherence。证明无非展开与归纳。于是可以递推 Recursive：
$ P(theta_t | x_1 dots.c x_(n + 1)) = (P(x_(n + 1) | theta_t sp x_1 dots.c x_n) times P(theta_t | x_1 dots.c x_n))/(sum P(x_(n + 1) | theta_i sp x_1 dots.c x_n) times P(theta_i | x_1 dots.c x_n)) $

若 $P(x_(n + 1) | theta sp x_1 dots.c x_n) equiv P(?|theta)$（实验相互独立？），则运算只是对右侧的反复替换。

== 独立性

=== 两个事件的独立性

若事件 $upright(A), upright(B)$ 满足
$ P(upright(A B)) = P(upright(A)) P(upright(B)) $
则称 A, B 为相互独立的事件 / A, B 相互独立。

独立性依赖概率：如考虑 $Omega = {1, 2, 3, 4}$，$cal(F) = 2^Omega$，$upr(A) = {1, 2}, upr(B) = {1, 3}$
- #[
    $P_1: P_1({1}) = P_1({2}) = P_1({3}) = P_1({4}) = 1/4$

    $ cases(reverse: #true,
        P(upr(A B)) = P({1}) = 1/4,
        P(A) = P(B) = 1/2) imply P(upr(A B)) = P(upr(A)) P(upr(B)) $
]
- #[
    $P_2: P_1({1}) = 1/2, P_1({2}) = P_1({3}) = 1/4,  P_1({4}) = 0$

    $ cases(reverse: #true,
        P(upr(A B)) = P({1}) = 1/2,
        P(A) = P(B) = 1/2 + 1/4 = 3/4) imply P(upr(A B)) != P(upr(A)) P(upr(B)) $
]

性质：
+ #[
    若 $upr(A), upr(B)$ 相互独立，则 $opp(upr(A)), upr(B)$、$upr(A), opp(upr(B))$ 和 $opp(upr(A)), opp(upr(B))$ 均相互独立。

    只需说明 $upr(A), upr(B) imply opp(upr(A)), upr(B)$，其它均由其替换而得。$upr(B) = upr(A B) union opp(upr(A))upr(B) and (upr(A B)) inter (opp(upr(A))upr(B)) = emptyset$，于是 $P(upr(B)) = P(upr(A B)) + P(opp(upr(A))upr(B)) = P(upra)P(uprb) + P(oppa uprb)$。移项 $P(oppa uprb) = P(uprb)(1 - P(upra)) = P(oppa)P(uprb)$。
]

+ #[
    若 $P(upr(A)) > 0, P(upr(B)) > 0$，则 $upr(A), upr(B)$ 相互独立，与 $upr(A), upr(B)$ 互不相容不能同时成立。

    若同时成立，则 $P(upr(A)) P(upr(B)) =^("独立性") P(upr(A B)) =^("互不相容") P(emptyset) = 0$，与 $P(upr(A)) > 0, P(upr(B)) > 0$ 矛盾。
]
+ #[
    若 $P(upr(A)) > 0$，则 $upr(A), upr(B)$ 相互独立的*充要条件*是
    $ P(upr(B) | upr(A)) = P(upr(B)) $
]

=== 多个事件的独立性

==== 两两独立

若一列事件 ${upr(A)_n}$ 满足 $ P(upr(A)_i upr(A)_j) = P(upr(A)_i) P(upr(A)_j) med forall i != j $
称 ${upr(A)_n}$ 两两独立。

两两独立*不一定* $P(product upr(A)) = product P(upr(A))$。如掷两次骰子，$upra$ 为第一次为偶数，$uprb$ 为第二次为奇数，$upr(C)$ 为两次奇偶性相同。可得 $P(upra) = P(uprb) = P(upr(C)) = 1/2$，$P(upra uprb) = P(upra upr(C)) = P(uprb upr(C)) = 1/4$ 故两两独立。但显然 $P(upra uprb upr(C)) = 0$。

==== 相互独立

若一列事件 ${upr(A)_n}$ 满足 $ P(product_(i in S) upr(A)_i) = product_(i in S) P(upr(A)_i) med forall S subset {1, dots.c, n} and |S| geq 2 $
称 ${upr(A)_n}$ 相互独立。

性质：
+ #[
    若 ${upr(A)_n}$ 相互独立，则从中任取 $m leq n$ 个事件，这些事件也相互独立。
]

+ #[
    若 ${upr(A)_n}$ 相互独立，则把任意 $m leq n$ 个事件 $upr(A)_i$ 换成其对立事件 $opp(upr(A)_i)$，这些事件仍相互独立。

    只需说明换一个 $upra to oppa$ 无影响，而其证明与两个事件的情景本质相同。
]

== 伯努利试验

- #[
    伯努利试验：结果只有 $upra slash oppa$，$P(upra) = p$
]

- #[
    $n$ 重伯努利试验：满足如下约定：
    + #[结果只有 $upra slash oppa$。]
    + #[$P(upra_i) equiv p$（概率不变）。]
    + #[$upra_1, dots.c, upra_n$ 相互独立 / $n$ 次试验相互独立。]
    + #[进行了 $n$ 次。]
]

$n$ 次发生 $k$ 次：$P = binom(n, k) med p^k med q^(n - k) quad (q = 1 - p)$

= 一元随机变量

== 定义

=== 随机变量

$X: Omega to RR$，则 ${omega in Omega: X(omega) leq x} in cal(F)$ 是一个事件，简记为 ${X leq x}$

$P{X leq x}$ 是 $P compose X: RR to^X Omega to^P RR$ 的映射。

随机变量 r.v. (random variable) $X, Y, Z, dots.c$ 本质是映射。

=== 分布函数

分布函数 d.f. (distribution function) $F_X (x) := P{X leq x}$

e.g. 抛一次硬币，记 $X$ 为正面的次数，且令正面向上的概率为 0.7。则 $ F_X (x) = cases(0 &x < 0, 0.3 sp &0 leq x < 1, 1 &x geq 1) $

性质：
+ #[
    $F(x)$ 不减。
]

+ #[
    $lim_(x to -oo) F(x) = 0$, $lim_(x to +oo) F(x) = 1$

    $F(x)$ 单调且有界，$x to oo slash -oo$ 的极限均存在。$emptyset subset dots.c subset {X leq x} subset dots.c subset Omega$，前者逼近 $emptyset$，后者逼近 $Omega$。
]
+ #[
    $F(x)$ 右连续，即 $F(x) = F(x^+)$。

    取一列 ${x_n} to x_0^+$，有 ${X leq x_1} supset {X leq x_2} supset dots.c supset {X leq x_0}$，依概率的连续性可得。而 $F(x)$ 不一定左连续，见上例。
]

间断点不可去，事实上 $x_0$ 处间断说明 $P(X = x_0) > 0$。

若函数 $f: RR to RR$ 满足分布函数的三条性质，则存在 $(Omega, cal(F), P)$ 和 $X: Omega to RR$ 满足其分布函数恰为 $f$。

计算：
+ #[
    $P(a < X leq b) = F(b) - F(a)$
]

+ #[
    $P(X = b) = F(b) - F(b^-)$
]

离散型和连续性不构成随机变量的分类。

== 离散型随机变量

=== 定义

$X$ 的取值是至多可列种。

分布律 d.l. (distribution law): $P(X = x_k) = p_k quad k = 1, dots.c$

d.f. $F(x) = sum_(x_k leq x) p_k$

// === 常见分布

=== 0-1 分布

扔一次硬币，正面概率 $p$，正面次数 $X in {0, 1}$。

$X tilde (0-1)$

d.l. $P{X = k} = p^k (1 - p)^k quad k in {0, 1}$

=== 二项分布

同一枚硬币扔 $n$ 次，正面概率均为 $p$，正面次数 $X in {0, dots.c , n}$。

$X tilde b(n, p)$

$X = sum X_i quad X_i tilde (0-1)$

#dist-law()[
    $P{X = k} = display(binom(n, k) p^k q^(n - k)) to^"Poisson" (n p)^k/(k!)exp(-n p)$
    
    单峰 $(n + 1)p - 1 leq k leq (n + 1)p$ a.k.a. $floor((n + 1)p) sp slash sp ceil((n + 1)p)$
]

=== 泊松分布

泊松定理：若 $n p_n = lambda$ 为常数且 $X_n tilde b(n, p_n)$，则
$ lim_(n to oo) P{X_n = k} = (lambda^k exp(-lambda))/(k!) $
#proof()[
    $ & quad lim_(n to oo) binom(n, k) p^k q^(n - k)\ &= lim_(n to oo)(n(n - 1) dots.c (n - k + 1))/(k!) (lambda/n)^k (1 - lambda/n)^(n - k)\
    &= lim_(n to oo) lambda^k / k! dot (1 - lambda/n)^n dot (1 - lambda/n)^(-k) dot [1 (1 - 1/n)(1 - 2/n) dots.c (1 - (k - 1)/n)]\
    &= lambda^k / k! dot e^(-k) dot 1 dot 1 = lambda^k / k! exp(-lambda) $
]

$X tilde pi(lambda)$

d.l. $P{X = k} = display((lambda^k exp(-lambda))/(k!))$

#example()[
    $X tilde pi(lambda)$, $Y tilde pi(mu)$，则 $Z = X + Y tilde pi(lambda + mu)$
]

=== 几何分布

重复独立进行伯努利试验，直到 $upra$ 出现（其概率为 $p$）。试验次数 $X in NN_+ union {oo}$

考虑事件“$upra$ 从未发生”，可记为 ${X = oo}$，需说明 $P{X = oo} = 0$。
- #[
    取 $union_(k = 1)^oo {X = k}$，这不含 ${X = oo}$。$P{X = oo} = 1 - P(union_(k = 1)^oo {X = k})$
]
- #[
    取 $lim_(k to oo) {X geq k}$，这包含 ${X = oo}$。$P{X = oo} = lim_(k to oo) P{X geq k}$
]

#dist-law()[
    $P{X = k} = p q^(k - 1)$

    $P{X > k} = p q^k (1 + q + q^2 + dots.c) = p q^k 1/(1 - q) = q^k$
]

无记忆性：
$ P{X > m + n | X > m} &= P{X > m + n, X > m}/P{X > m} = P{X > m + n}/P{X > m}\
&= (p q^(m + n) (1 + q + q^2 + dots.c))/(p q^m (1 + q + q^2 + dots.c)) = q^n \
&= P{X > n} $

几何分布具有无记忆性，反之具有无记忆性的随机变量必然为几何分布（$p_(m + n) = p_m p_n imply {p_n}$ 为指数数列）

无记忆性源自独立、同分布。

=== 帕斯卡分布

概率为 $p$ 的伯努利试验，$upra$ 出现 $r$ 次时的试验次数 $X in {r, r + 1, dots.c}$

d.l. $P{X = k} = binom(k - 1, r - 1) p^r q^(k - r)$

记 $X_i$ 为在出现 $i - 1$ 次 $upra$ 后，出现第 $i$ 次 $upra$ 的试验次数，则 $X_i$ 服从几何分布\
$X = sum X_i$

=== 超几何分布

$N$ 件物品中 $M leq N$ 件有标记，不放回地取出 $n leq N$ 件物品，有标记的物品数量 $X in {0, dots.c, min{n, M}}$

d.l. $P{X = k} = display((binom(M, k)binom(N - M, n - k))/binom(N, n)) quad 0 leq k leq min{n, M}$

== 连续型随机变量

=== 定义

称 $X$ 为连续型随机变量，若存在 $f(x) geq 0$ 使其分布函数 $F(x)$ 满足
$ F(x) = integral_(-oo)^x f(t) dif t $
称 $f(x)$ 为概率密度函数 p.d.f. (probability density function)

事件：随机点落到确定区间

$F(x)$ 性质：
+ #[$F(x)$ 连续；]
+ #[$P{X = a} = 0$（但概率为0/1不代表不可能/必然事件）]

$f(x)$ 性质：
+ #[$F(x) = integral_(-oo)^x f(x) dif x$, $f(x) = F'(x)$]

// === 常见分布

=== 均匀分布

若 $X$ 具有概率密度
$ f(x) = cases(1/(b - a) & sp x in (a, b), 0 & sp x in.not (a, b)) $
称 $X$ 服从均匀分布。

$X tilde U(a, b)$

r.v. X, satisfy:
+ #[If $(a, b) subset overline((c, d))$, $P{a < X < b} = 0$]
+ #[If $(a, b) subset (c, d)$, $P{a leq X leq b} prop (b - a)$]
prove that $X tilde U(c, d)$ (trivial)

=== 指数分布

（在短期内，）“寿命”具有无记忆性，当前不受历史的影响。实际意义是外因固定（？）。$lambda$ 表示单位时间内 $upra$ 发生的次数（e.g. 选定一个群体 $N$，那么单位时间后会有 $N lambda$ 次，如死亡率）。

p.d.f.
$ f(x) = cases(lambda exp(-lambda x) & sp x > 0, 0 & sp x leq 0) $

d.f.
$ F(x) = cases(1 - exp(-lambda x) & sp x > 0, 0 & sp x leq 0) $

$P{X > k} = 1 - F(k) = exp(-lambda k)$

无记忆性：$P{X > m + n | X > m} = P{X > n}$
#proof()[
    $ P{X > m + n | X > m} &= P{X > m + n, X > m}/P{X > m} = P{X > m + n}/P{X > m}\
    &= exp(-lambda (m + n))/exp(-lambda m) = exp(-lambda n)\
    &= P{X > n} $
]

若 r.v. $X$ 满足如下条件，则服从指数分布：
+ #[$forall x < 0$, $F_X (x) = 0$]
+ #[无记忆性]
+ #[连续函数]
#proof()[$g(x + y) = g(x) g(y)$，在 $QQ$ 上为指数函数，连续则 $RR$ 上也是。]

#example()[
    若元件在 $t$ 时间内发生故障的次数 $N(t) tilde pi(lambda t)$，那么相邻两次故障间隔 $T$ 服从指数分布。

    $P{T > t} = P{N(t) = 0} = (lambda t)^0 / 0! exp(-lambda t) = exp(-lambda t)$

    $F(t) = P{T leq t} = 1 - exp(-lambda t)$
]

=== 正态分布

#example()[
    $f(x) = exp(A x^2 + B x + C)$ 是某随机变量 $X$ 的概率密度函数，$A, B, C$ 关系？

    $C$ 用于调面积。$A > 0$ 时显然发散；$A = 0$ 时，$exp(B x)$ 也发散（于是指数分布只能定义半个实轴）；因此 $A < 0$。

    考虑用高斯积分处理 $exp(-x^2)$，于是配方 $A x^2 + B x = A(x + B/(2A))^2 -B^2/(4A)$
    
    换元 $t = sqrt(-A)(x + B/(2A))$，$dif t = sqrt(-A) dif x$，于是
    $ integral_(-oo)^(oo) exp(A x^2 + B x) dif x &= integral_(-oo)^(oo) exp(-t^2 - B^2/(4A)) dot 1/sqrt(-A) dif t\
    &= 1/sqrt(-A) exp(-B^2/(4A)) integral_(-oo)^(oo) exp(-t^2) dif t\
    &= exp(-B^2/(4A)) sqrt(pi/(-A)) $

    为使其成为概率密度函数，需
    $ exp(C - B^2/(4A)) sqrt(pi/(-A)) = 1 imply C = ln sqrt(-A/pi) + B^2/(4A) $

    凑正态分布公式。记 $sigma = 1/sqrt(-2A)$，则 $A = -1/(2 sigma^2)$；记 $mu = sigma^2 B$，则 $B = mu/sigma^2$，进而有
    $ C = ln sqrt(1/(2 pi sigma^2)) + mu^2/sigma^4 dot (-sigma^2/2) = ln 1/(sigma sqrt(2 pi)) - mu^2/(2 sigma^2) $

    带回原式：
    $ f(x) &= exp(A x^2 + B x + C) = exp(-1/(2 sigma^2) x^2 + mu/sigma^2 x + ln 1/(sigma sqrt(2 pi)) - mu^2/(2 sigma^2))\
    &= 1/(sigma sqrt(2 pi)) exp(-1/(2 sigma^2) x^2 + mu/sigma^2 x - mu^2/(2 sigma^2))\
    &= 1/(sigma sqrt(2 pi)) exp(-1/2 ((x - mu)/sigma)^2) $

    这即正态分布。
]

p.d.f.
$ f(x) = 1/(sigma sqrt(2 pi)) exp(-1/2 ((x - mu)/sigma)^2) $

$X tilde N(mu, sigma^2)$, $sigma > 0$

换元 $t = (x - mu)/sigma$, $dif x = sigma dif t$，则
$ integral_(-oo)^oo f(x) dif x &= integral_(-oo)^oo 1/sqrt(2 pi) e^(-1/2 t) dif t $

标准正态分布 $X tilde N(0, 1)$，特别地，其概率密度/分布函数用 $phi slash Phi$

- #[
    一张表
    $ integral_(a)^b f(x) dif x &= integral_(-a)^b 1/sqrt(2 pi) e^(-1/2 t) dif t \
    &=^(t = (x - mu) slash sigma) integral_((a - mu)/sigma)^((b - mu)/sigma) phi(t) dif t \
    &= Phi((b - mu)/sigma) - Phi((a - mu)/sigma) $
]
- #[
    $Phi(-z) = 1 - Phi(z)$ 这对任意偶函数均成立。
]
- #[
    $P{abs(X - mu) leq sigma} = 68.3%$\
    $P{abs(X - mu) leq 2 sigma} = 95.4%$\
    $P{abs(X - mu) leq 3 sigma} = 99.7%$
]

== 随机变量的函数

=== 定义
r.v. $X: Omega to RR^n$, 连续函数 $g: RR^n to RR^m$, $g(X): Omega to RR^m$

// === 做法

=== 离散型

trivial

=== 连续型

为求 $Y = g(X)$ 的 p.d.f. $f_Y$，先求 d.f. $F_Y$，另记 $I_y = {x: g(x) leq y}$

$F_Y (y) = P{Y leq y} = P{g(X) leq y} = P{X in I_y} = integral_(I_y) f_X (x) dif x = integral_(g(X) leq y) f_X (x) dif x$

之后 $f_Y (y) = dif/(dif y) F_Y (y)$

用 $F_X (x)$ 暂存 $integral_(g(X) leq y) f_X (x) dif x$，再用链式法则打开，省去一步积分。

#example()[
    r.v. $X$, p.d.f. $f_X (x)$，求 $Y = X^2$

    $y leq 0$: $F_Y (y) = 0 sp imply sp f_Y (y) = 0$

    $y > 0$:
    $ F_Y (y) &= P{-sqrt(y) leq X leq sqrt(y)}\
    &= F_X (sqrt(y)) - F_X (-sqrt(y))\
    f_Y (y) &= dif/(dif y) F_Y (y) = f_X (sqrt(y)) dot 1/(2sqrt(y)) - f_X (-sqrt(y)) dot (-1)/(2 sqrt(y)) quad "(chain rule)"\
    &= (f_X (sqrt(y)) + f_X (-sqrt(y)))/(2 sqrt(y)) $
]
#example()[
    r.v. $X tilde N(mu, sigma^2)$，证明 $Y = a X + b sp (a != 0)$ 也服从正态分布

    不妨 $a > 0$，
    $F_Y (y) = P{a X + b leq y} = P{X leq (y - b)/a} = F_X ((y - b)/a)$

    $ f_Y (y) &= dif/(dif y) F_X ((y - b)/a) = f_X ((y - b)/a) dot 1/a\
    &= 1/(sigma sqrt(2 pi)) exp( (( (y - b)/a -mu)/sigma)^2 ) dot 1/a\
    &= 1/((a sigma) sqrt(2 pi)) exp(( (y - (a mu + b))/(a sigma) )^2) $

    于是 $Y tilde N(a mu + b, a sigma)$
]

=== 生成随机数

记 r.v. $X$ 的 d.f. $F_X (x): RR to [0, 1]$，考虑 r.v. $Y = F_X (x)$

定义 $F_X^(-1) (y) = inf{x: F_X (x) geq y}$
- #[
    $F_X$ 在 $y$ 处连续：$F_Y (y) &= P{F_X (x) leq y} = P{x leq F^(-1) (y)} = F_X ( F_X^(-1) (y) ) = y$
]
- #[
    $F_X$ 在 $y$ 处间断：记 $x = F_X^(-1) (y)$，则 $P{X = x} = F_X (x) - F_X (x^-)$，也恰为 $Y tilde U(0, 1)$ 时落在 $(F_X (x^-), F_X (x)]$ 的概率。
]

对于任意分布 $F_X$，只需均匀分布 $[0, 1]$ 上的随机数 $y$，取 $x = F_X^(-1) (y)$ 即得。

= 多元随机变量

== 定义

$X: Omega to RR^n$, $omega hookto (X_1 (omega), dots.c, X_n (omega))$

=== 联合分布

（联合）分布函数 $F(x_1, dots.c, x_n) = P{X_1 leq x_1, dots.c, x_n leq x_n} = P( inter.big {X_i leq x_i} )$

性质：
+ #[$F(x, y)$ 关于 $x slash y$ 均不减]

+ #[
    $F(-oo, y) = F(x, -oo) = 0$, $F(+oo, +oo) = 1$

    $0 leq F(x, y) leq F(x, +oo) = F_X (x)$，令 $x to -oo$ 得 $F(-oo, y) to 0$
]
+ #[$F(x, y)$ 关于 $x slash y$ 均右连续]
+ #[
    $forall (x_1, y_1) leq (x_2, y_2)$, $F(x_2, y_2) - F(x_1, y_2) - F(x_2, y_1) + F(x_1, y_1) geq 0$
]

计算：
+ #[
    $P{x_1 < X leq x_2, y_1 < Y leq y_2} = F(x_2, y_2) - F(x_1, y_2) - F(x_2, y_1) + F(x_1, y_1)$
]
+ #[
    $P(inter.big {l_i < X_i leq r_i}) = sum (-1)^(|S|) F(r_i, l_j) sp forall i in S, j in.not S$
]

=== 边缘分布

$F_X (x) sp slash sp F_Y (y)$ 是 $(X, Y)$ 关于 $X slash Y$ 的边缘分布函数。

$F_X (x) = F(x, +oo)$

== 离散型

（联合）分布律 $P{X = x_i, Y = y_j} = p_(i j)$

边缘分布律 $p_(i dot) = P{X = x_i} = sum_j p_(i j)$

- #[
    一般地，记 $X in {x_n}, Y in {y_m}$，并假设 $n, m geq 2$ 以排除无趣情况。若仅知边缘分布律 ${p_(i dot)}, {p_(dot j)}$，有 $n + m$ 个方程和 $n m$ 个未知数，显然通常不能唯一解出。考虑 $n = m = 2$，此时 $n m = n + m$，是否唯一确定？

    通常不能。记方程为 $r_(1, 2), c_(1, 2)$，有 $r_1 + r_2 = c_1 + c_2 = sum sum p_(i, j)$，方程组线性相关，于是无唯一解。然而有限制 $p_(i, j) geq 0$，特殊情况下解唯一。e.g. $p_(0 dot) = p_(dot 0) = 0, p_(1 dot) = p_(dot 1) = 1 sp imply sp p_(1 1) = 1$
]

== 连续型

=== 定义

（联合）概率密度 $f(x, y)$ s.t. $F(x, y) = integral_(-oo)^x integral_(-oo)^y f(u, v) dif u dif v$

性质：
+ #[
    若 $f(x, y)$ 在 $(x, y)$ 连续，则 $f(x, y) = (partial^2 F)/(partial x partial y) (x, y)$
]

边缘概率密度 $f_X (x) = integral_(-oo)^(oo) f(x, y) dif y$

=== 均匀分布

记区域 $G subset R^2$ 的面积为 $S$，则
$ f(x, y) = cases(1/S sp &(x, y) in G, 0 &(x, y) in.not G) $

=== 正态分布

$ f(x, y) = &1/(2 pi sigma_X sigma_Y sqrt(1 - rho^2)) times\ &exp(-1/(2 (1-rho^2)) (((x - mu_X)/sigma_X)^2 - 2 rho (x - mu_X)/sigma_X (y - mu_Y)/sigma_Y + ((y - mu_Y)/sigma_Y)^2)) $

$(X, Y) tilde N(mu_X, mu_Y, sigma_X^2, sigma_Y^2, rho)$

$rho in [-1, 1]$ 为相关系数，$rho = "cov"(X, Y)/(sigma_X sigma_Y)$

==== 几何

等高线为椭圆，中心 $(mu_X, mu_Y)$。

$rho$ 影响椭圆的旋转，$bold(Sigma)$ 的特征向量 $v_1, v_2$ 为椭圆的长短轴方向，轴长正比于 $sqrt(lambda_1)$, $sqrt(lambda_2)$。对称正定矩阵一定存在两个正特征实根，也一定可以选出一对正交的特征向量。（$lambda_1 = lambda_2$ 时退化为圆）

==== 分解

配方
$ &((x - mu_X)/sigma_X)^2 - 2 rho (x - mu_X)/sigma_X (y - mu_Y)/sigma_Y + ((y - mu_Y)/sigma_Y)^2\
=& ((x - mu_X)/sigma_X - rho (y - mu_Y)/sigma_Y)^2 + (1 - rho^2)((y - mu_Y)/sigma_Y)^2 $

于是
$ f(x, y) = &1/(2 pi sigma_X sigma_Y sqrt(1 - rho^2)) exp(-1/2 ((y - mu_Y)/sigma_Y)^2 - 1/(2(1 - rho^2)) ((x - mu_X)/sigma_X - rho (y - mu_Y)/sigma_Y)^2)\
= &1/(sigma_Y sqrt(2 pi)) exp(-1/2 ((y - mu_Y)/sigma_Y)^2) times\
 &1/(sigma_X sqrt(2 pi) sqrt(1 - rho^2)) exp(-1/(2(1 - rho^2)) ((x - mu_X)/sigma_X - rho (y - mu_Y)/sigma_Y)^2)\
= &1/(sigma_Y sqrt(2 pi)) exp(-1/2 ((y - mu_Y)/sigma_Y)^2) times\
&1/(sigma_X sqrt(2 pi) sqrt(1 - rho^2)) exp(-1/(2(1 - rho^2)) ((x - (mu_X + rho sigma_X/sigma_Y (y - mu_Y)))/sigma_X)^2) $

第一项为 $N(mu_Y, sigma_Y^2)$ 的 p.d.f.，第二项为 $N(mu_X + rho sigma_X/sigma_Y (y - mu_Y), sigma_X^2(1 - rho^2))$ 的 p.d.f.

对称地，若对 $y$ 配方，则第一项为 $N(mu_X, sigma_X^2)$ 的 p.d.f.，第二项为 $N(mu_Y + rho sigma_Y/sigma_X (x - mu_X), sigma_Y^2(1 - rho^2))$ 的 p.d.f.

后面可以看到，这即是 $p(x, y) = p(x) p(y | x) = p(y) p(x | y)$ 的两种表示。

==== 边缘分布

$ f_X (x) = &integral_(-oo)^(oo) f(x, y) dif y\
= &integral_(-oo)^(oo) 1/(sigma_X sqrt(2 pi)) exp(-1/2 ((x - mu_X)/sigma_X)^2) times\
&1/(sigma_Y sqrt(2 pi) sqrt(1 - rho^2)) exp(-1/(2(1 - rho^2)) ((y - mu_Y)/sigma_Y - rho (x - mu_X)/sigma_X)^2) $

换元 $t = 1/sqrt(1 - rho^2)((y - mu_Y)/sigma_Y - rho (x - mu_X)/sigma_X)$，于是 $dif y = sigma_Y sqrt(1 - rho^2) dif t$

$ f_X (x) = & 1/(sigma_X sqrt(2 pi)) exp(-1/2 ((x - mu_X)/sigma_X)^2) times integral_(-oo)^(oo) 1/sqrt(2 pi) exp(-1/2 t^2) dif t\
= & 1/(sigma_X sqrt(2 pi)) exp(-1/2 ((x - mu_X)/sigma_X)^2) $

由此，$X tilde N(mu_X, sigma_X^2)$, $Y tilde N(mu_Y, sigma_Y^2)$。而 $rho$ 在过程中被约去，于是仅知 $f_X, f_Y$ 不能确定 $rho$。

==== $n$ 元情景

记 $bold(Sigma)$ 为 $n$ 阶正定对称矩阵，则定义 $n$ 元正态分布 $N(bold(mu), bold(Sigma))$
$ p(bold(x)) = 1/((2 pi)^(n/2) sqrt(det bold(Sigma))) exp(-1/2 (bold(x - mu))bold(Sigma)^(-1)(bold(x - mu))^T) $
$n = 2$ 时 $bold(mu) = (mu_X, mu_Y)^T, sp bold(sigma) = mat(sigma_X^2, rho sigma_X sigma_Y; rho sigma_X sigma_Y, sigma_Y^2)$

#proof-template(prefix: "Th.")[
    $(X_1, dots.c, X_n)$ 服从 $n$ 维正态分布 $iff$ 对任意不全为零的系数 ${alpha_n}$，$sum alpha_i X_i$ 服从一维正态分布。
]

#divider()

#example()[
    正态分布 $X, Y$ 相互独立

    $f(x, y) = f_X (x) f_Y (y) sp iff sp rho = 0$
]

#example()[
    $X_i tilde N(mu_i, sigma_i^2)$ 且相互独立，则 $X = sum X_i tilde N(sum mu_i, sum sigma_i^2)$

    由期望和方差的性质：\
    $E(sum X_i) = sum E(X_i) = sum mu_i$\
    $D(sum X_i) = sum D(X_i) = sum sigma_i^2$（因为独立）
]

== 独立性

取 $upra = {x_1 < X leq x_2}$, $uprb = {y_1 < Y leq y_2}$。二者独立则 $P(upra uprb) = P(upra) P(uprb)$。特别地，取 $(-oo, x), (-oo, y)$，则 $P{X leq x, Y leq y} = P{X leq x} P{Y leq y}$，也即
$ F(x, y) = F_X (x) F_Y (y) $

此时
$ &P{x_1 < X leq x_2, y_1 < Y leq y_2}\
= &F(x_2, y_2) - F(x_1, y_2) - F(x_2, y_1) + F(x_1, y_1) quad "(property of d.f.)"\
= &F_X (x_2) F_Y (y_2) - F_X (x_1) F_Y (y_2) - F_X (x_2) F_Y (y_1) + F_X (x_1) F_Y (y_1) quad "(independence)"\
= &(F_X (x_2) - F_X (x_1)) times (F_Y (y_2) - F_Y (y_1))\
= &P{x_1 < X leq x_2} times P{y_1 < Y leq y_2} $

于是 $F(x, y) = F_X (x) F_Y (Y)$ 是独立性的充要条件。

一般地，若 $F(x_1, dots.c, x_n) = product F_(X_i) (x_i)$，称 ${X_n}$ 相互独立。此时 $g_i (X_i)$ 也相互独立（${g_n}$ 为任意一列连续函数）。

#divider()

- #[
    离散型：$p_(i, j) = p_i p_j$
]
- #[
    连续型：$f(x, y) = f_X (x) f_Y (y)$

    合理猜测：$p arrow.l.r f dif quad imply quad p_(i, j) = p_i p_j arrow.l.r f dif x dif y = f_X dif x f_Y dif y$    

    充分性：$F(x, y) = integral integral f(u, v) = integral f(u) integral f(v) = F_X (x) F_Y (y)$\
    必要性：$f(x, y) = (partial^2 F)/(partial x partial y) = (partial^2 F_X F_Y)/(partial x partial y) = (dif f(x) F_Y)/(dif y) = f_X (x) f_Y (y)$

]

== 条件分布

==== 离散型

$P{X = x_i | Y = y_j} = p_(i, j)/p_(dot, j)$

==== 连续型

$P{X leq x | Y = y} = P{X leq x, Y = y}/P{Y = y}$ 为 0/0 型极限。为此，把 $Y = y$ 拓宽为 $abs(Y - y) < epsilon$，改为 $epsilon to 0^+$ 时的极限。（不用 $X = x$ 是因为取到单点的概率为 0）

$ &P{X leq x | Y = y}\
= &lim_(epsilon to 0^+) P{X leq x | abs(Y - y) < epsilon}
= lim_(epsilon to 0^+) P{X leq x, |Y - y| < epsilon}/P{|Y - y| < epsilon}\
= &lim_(epsilon to 0^+) (F(x, Y + epsilon) - F(x, Y - epsilon))/(F_Y (Y + epsilon) - F_Y (Y - epsilon))\
= &(partial F(x, y))/(partial y) sp slash sp ((dif F_Y (y))/(dif y)) quad ("div" 2 epsilon "on both")\
= &integral_(-oo)^x f(t, y)/(f_Y (y)) dif t $

需额外限制 $f_Y (y) > 0$ 且 $f, f_Y$ 均在 $(x, y)$ 连续。（若不成立，则无法定义条件概率。特别地，$f_Y (y) = 0$ 处均不在 $f_(X | Y)$ 定义域内。*需要声明定义域*。）

在 $Y = y$ 条件下 $X$ 的条件概率密度
$ f_(X | Y)(x | y) = f(x, y)/(f_Y (y)) $

#divider()

#example()[
    正态分布 $(x, y) tilde N(mu_1, mu_2, sigma_1, sigma_2, rho)$，求 $f_(Y | X) (y | x)$

    由分解及边缘分布即得，服从 $N(mu_2 + rho sigma_2/sigma_1 (x - mu_1), sigma_2^2 (1 - rho^2))$
]

== 函数分布

$X: Omega to RR^n$, $g: RR^n to RR^m$, $g(X): Omega to RR^m$

=== 例子

- #[
    $Z = X + Y$

    $ F_Z (z) &= P{X + Y leq z} = integral_(-oo)^(oo) dif x integral_(-oo)^(z - x) f(x, y) dif y\
    &= integral_(-oo)^z dif u integral_(-oo)^(+oo) f(x, u - x) dif x quad ("let" u = x + y)\
    imply f_Z (z) &= (dif F_Z (z))/(dif z) = integral_(-oo)^(+oo) f(x, z - x) dif x $

    若 $X, Y$ 相互独立，则 $f(x, z - x) = f_X (x) f_Y (z - x)$，于是
    $ f_Z (z) = integral_(-oo)^(oo) f_X (x) f_Y (z - x) $
    也即 $f_X$ 和 $f_Y$ 的卷积 $f_X ast f_Y$
]

- #[
    $Z = max{X_n}$

    $ F_Z (z) = P{max{X_n} leq z} = integral_(forall x_i leq z) f(x_1, dots.c, x_n) dif x_1 dots.c dif x_n $

    若 ${X_n}$ 相互独立，则
    $ F_Z (z) = P{max{X_n} leq z} = product P{X_i leq z} = product F_(X_i) (z) $
]
- #[
    $Z = min{X_n}$

    $ F_Z (z) &= P{min{X_n} leq z}\
    1 - F_Z (z) &= P{min{X_n} > z} = integral_(forall x_i > z) f(x_1, dots.c, x_n) dif x_1 dots.c dif x_n $

    若 ${X_n}$ 相互独立，则
    $ F_Z (z) &= 1 - P{min{X_n} > z} = 1 - product P{X_i > z}\
    &= 1 - product (1 - F_(X_i) (z)) $
]

=== 换元

已知随机向量 $bold(X) = (X_1, dots.c, X_n)$ 的分布 $f_(bold(X)) (bold(x))$。又有可逆映射 $phi: RR^n to RR^n$，映 $bold(Y) = (Y_1 (X_1, dots.c, X_n), dots.c, Y_n (X_1, dots.c, X_n))$，希望求 $f_Y (bold(y))$

具体地，要求 Jacobi 行列式 $J = (partial(x_1, dots.c, x_n))/(partial(y_1, dots.c, y_n))$ 处处不为零。其中 $x_i = x_i (y_1, dots.c, y_n)$ 为逆映射。于是有
$ &integral_(Omega) f_(bold(X)) (bold(x)) dif bold(x) = 1\
imply &integral_(phi^(-1)(Omega)) f_(bold(X)) (bold(x)(bold(y))) sp abs(J) sp dif bold(y) = 1 $

而 $integral f_(bold(Y)) (bold(y)) dif bold(Y) = 1$，对比两式即得
$ f_(bold(Y)) (bold(y)) = abs(J) f_(bold(X)) (bold(x)) quad "where" phi(bold(x)) = bold(y) $

求 $J$ 不必显式求出逆映射，求全微分。

= 数字特征

== 期望

=== 定义
- #[
    离散型

    d.l. $P{X = x_i} = p_i$，若级数 $sum x_i p_i$ 绝对收敛 a.k.a. $sum |x_i| p_i$ 收敛，则定义
    $ E(X) := sum x_i p_i $
]
- #[
    连续型

    同样要求 $integral x f(x) dif x$ 绝对收敛。
    $ E(X) := integral_(-oo)^(oo) x f(x) dif x $
]

普适的定义：$E(X) = integral_(-oo)^(oo) x dif F(x)$

=== 性质

- #[
    线性性
    $ E(a X + b Y) = a E(X) + b E(Y) $
]

- #[
    若 $X,Y$ 相互独立，则 $E(X Y) = E(X) E(Y)$

    $E(X Y) = integral f(x, y) dif x dif y =^("independence") = integral f_X (x) f_Y (y) dif x dif y = integral f_X (x) dif x integral f_Y (y) dif y$
]

=== 例子

- #[
    0-1 分布：$E(X) = p$
]

- #[
    $X tilde b(n, p)$：$E(X) = n p$
]
- #[
    $X tilde pi(lambda)$：$E(X) = lambda$

    $E(X) = sum_(k = 0)^(oo) k (lambda^k)/(k!) exp(-lambda) = lambda exp(-lambda) sum_(k = 0)^(oo) (lambda^k)/(k!) = lambda exp(-lambda) exp(lambda) = lambda$\
    另一方面，$lambda = n p$，和伯努利分布的期望是一致的。
]
- #[
    几何分布：$E(X) = 1/p$

    $E(X) = sum_(k = 1) k p q^(k - 1) = p sum_(k = 1) k q^(k - 1) = p dif(sum_(k = 1) q^k) = p dif (q/(1 - q)) = p 1/(1 - q)^2 = 1/p$
]

#example()[
    若 $X geq 1$（严谨地，这是说 $P{X < 1} = 0$），则 $E(X) = sum_k P{X geq k}$

    证明是平凡地交换求和符，绝对收敛保证交换律和结合律。
]

#divider()

- #[
    $X tilde U(a, b)$：$E(X) = (a + b)/2$
]

- #[
    $X tilde N(mu, sigma^2)$：$E(X) = mu$
]
- #[
    指数分布：$E(X) = 1/lambda$

    $ E(X) &= integral_(0)^(oo) x lambda exp(-lambda x) dif x = -integral_(0)^(oo) x dif exp(-lambda x) \
    &= -x exp(-lambda x)|_(0)^(oo) + integral_(0)^(oo) exp(-lambda x) dif x = -1/lambda exp(-lambda x)|_(0)^(oo)
    = 1/lambda $
]

#example()[
    柯西分布 $E(X)$ 不存在

    $ f(x) = 1/pi 1/(1 + x^2) sp imply sp integral_(-oo)^(oo) |x| 1/pi 1/(1 + x^2) dif x = oo $
]

== 方差

=== 定义

$ D(X) := E((X - E(X))^2) $

Var$(X)$，标准差 $sigma(X) = sqrt(D(X))$

=== 性质

- #[
    $D(X) = E(X^2) - [E(X)]^2$

    $ D(X) &= E[(X - E X)^2] = E(X^2 - 2 X E(X) + (E X)^2) \
    &= E(X^2) - 2 E(X) E(X) + (E X)^2 = E(X^2) - [E(X)]^2 $
]

#divider()

- #[
    $D(C) = 0$
]

- #[
    $D(a X) = a^2 D(X)$

    $D(a X) = E[(a X - E(a X))^2] = a^2 E[(X - E X)^2] = a^2 D(X)$
]

于是 $D(a X + b) = a^2 D(X)$

- #[
    $forall c != E X, sp D(X) < E (X - c)^2$

    $ E(X - c)^2 &= E(X^2) - 2 c E(X) + c^2 \
    &= D(X) + (E X)^2 - 2 c E(X) + c^2 = D(X) + (E X - c)^2 $
    $c = E X$ 使 $E(X - c)^2$ 最小。
]

标准化 $X^ast := (X - mu)/sigma$，使得 $E X^ast = 0, sp D X^ast = 1$

#divider()

$ D(a X + b Y) &= E[ (a X + b Y - E(a X + b Y))^2 ]\
&= E[ (a(X - E X) + b(Y - E Y))^2 ]\
&= a^2 D(X) + b^2 D(Y) + 2 a b E[(X - E X)(Y - E Y)]\
&= a^2 D(X) + b^2 D(Y) + 2 a b cov(X, Y) \
&= vec(a, b)^T mat(D(X), cov(X, Y); cov(X, Y), D(Y)) vec(a, b) $

- #[
    若 $X, Y$ 相互独立，则 $D(X plus.minus Y) = D(X) + D(Y)$

    进一步，若 ${X_n}$ 相互独立，则 $D(sum X_i) = sum D(X_i)$
]

=== 例子

- #[
    $(0-1)$ 分布

    $E(X^2) = E(X) = p sp imply sp D(X) = p - p^2 = p(1 - p)$
]

- #[
    $b(n, p)$

    $n$ 次独立的伯努利试验，由性质 $D(X) = n D(X_1) = n p (1 - p)$
]
- #[
    $pi(lambda)$：$D(X) = lambda$

    和 $E(X)$ 同理，$E(X^2) = lambda^2 + lambda$。
]

#divider()

- #[
    $U(a, b)$：$D(X) = display((b - a)^2/12)$
]

- #[
    $N(mu, sigma^2)$：$D(X) = sigma^2$
]
- #[
    指数分布：$D(X) = display(1/lambda^2)$
]

=== Chebyshev Inequality

$ P{abs(X - E X) > epsilon} &< D(X)/epsilon^2\
P{abs(X - E X) < epsilon} &> 1 - D(X)/epsilon^2 $

#proof()[
    仅证一式，后者是平凡推论。
    $ P{abs(X - E X) > epsilon} &= integral_(abs(x - E X) > epsilon) f(x) dif x < integral_(abs(x - E X) > epsilon) (x - E X)^2/epsilon^2 f(x) dif x\
    &= 1/epsilon^2 integral_(abs(x - E X) > epsilon) (x - E X)^2 f(x) dif x\
    &leq 1/epsilon^2 integral_(-oo)^(oo) (x - E X)^2 f(x) dif x = D(X)/epsilon^2 $
]

推论：$D(X) = 0$ 等价于 $P{X = mu} = 1$（$X$ 以1的概率取常值）。

== 协方差

=== 定义

令 $g(x, y) = (x - E X)(y - E Y)$，则 $cov(X, Y) = E(g(X, Y))$

记全体一维随机变量构成空间 $V$，在 $V$ 上定义了加法 $X + Y$ 和标量乘法 $k X, k in RR$，进而启发把 $V$ 视为线性空间。

Cov 是 $V$ 上的一个内积，而相关系数 $rho$ 是向量夹角余弦。
#proof()[
    $cov(X, Y) := E[(X - E X)(Y - E Y)]$

    - #[
        $cov(X, X) = E[(X - E X)^2] = D(X) geq 0$

    ]
    - #[
        $cov(X, Y) = E[(X - E X)(Y - E Y)] = cov(Y, X)$
    ]
    - #[
        $cov(lambda X + mu Y, Z) = lambda cov(X, Z) + mu cov(Y, Z)$，用期望的线性性展开。
    ]
]
但 $cov(X, X) = 0$ 的 $X$ 不唯一，于是 $V$ 不是真正的线性空间（需唯一零元），不过无影响。取商空间可构造。

#divider()

- #[
    零元 $cov(X, X) = D(X) = 0$，说明 $X$ 以 1 的概率取常数 $C = mu$。（切比雪夫不等式）
]

- #[
    $cov(X, c) = E[(X - E X)(c - E c)] = E[(X - E X)(c - c)] = E(0) = 0$

    几何上，向量和 $bold(0)$ 的内积为零。
]

#divider()

- #[
    $cov(X, Y) = E(X Y) - E(X) E(Y)$

    基于定义，用期望的线性性化简。
]

=== 相关系数
$ rho_(X Y) := cov(X, Y)/(sqrt(D(X)) sqrt(D(Y))) in [-1, 1] $

$rho in [-1, 1]$ 由 Cauchy-Schwarz Inequality 得出。

$rho = 1 slash -1$ 表示 $exists k, b sp "s.t." P{Y = k X + b} = 1$（几乎必然有线性关系）；\
$rho > 0$ 称正相关；$rho < 0$ 称负相关；$rho = 0$ 称不相关。（另定义常数 $c$ 和 $X$ 的相关系数 $rho = 0$）。

相关系数只是对 $X, Y$ 线性程度的描述。

- #[
    这四条性质等价：
    + $cov(X, Y) = 0$
    + $X, Y$ 不相关
    + $E(X Y) = E(X) E(Y)$
    + $D(X + Y) = D(X) + D(Y)$

    1,2 显然；$cov(X, Y) = E(X Y) - E(X) E(Y) = 0$ 得 3；4 由 $D(X + Y) = D(X) + D(Y) + 2 cov(X, Y)$ 可得。
]

- #[
    若 $X, Y$ 相互独立，则 $rho = 0$ a.k.a. $X, Y$ 不相关。

    $(x - E X)(y - E Y)f(x, y) dif x dif y = [(x - E X) f_X (x) dif x] dot [(y - E Y)f_Y (y) dif y]$
]

然而 $rho = 0$ 不能推出独立性，也不代表 $X, Y$ 之间无明确的函数关系。

#divider()

#example()[
    若 $a, c != 0$，考虑 $X = a xi + b, Y = c eta + d$，证明：\
    i. $a, c$ 同号则 $cov(X, Y) = cov(xi, eta)$\
    ii. $a, c$ 异号则 $cov(X, Y) = -cov(xi, eta)$

    用内积的线性性展开，和 $D(X) = a^2 D(xi)$。几何上，$b, d$ 是零元，而 $a, c$ 是伸缩倍数，于是结论是显然的。
]


#example()[
    证 $(X, Y) tilde N(0, 0, 1, 1, rho)$ 时，相关系数为 $rho$；继而证明 $(X, Y)$ 服从任意二维正态分布时，相关系数均为 $rho$。

    后者是容易的。换元 $(X^ast, Y^ast) = ((X - mu_1)/sigma_1, (Y - mu_2)/sigma_2) tilde N(0, 0, 1, 1, rho)$，于是 $cov(X, Y) = sigma_1 sigma_2 cov(X^ast, Y^ast) = sigma_1 sigma_2 rho D(X^ast) D(Y^ast) = sigma_1 sigma_2 rho$，依定义 $rho_(X Y) = rho$

    对于前者，希望求 $E(X Y)$。式子为关于 $x, y$ 的齐次对称式，考虑换元 $u = x + y, v = x - y$，于是 $x^2 + y^2 = (u^2 + v^2)/2, x y = (u^2 - v^2)/4$。$det partial(u, v)/partial(x, y) = -2$，从而 $2 dif x dif y = dif u dif v$。化简可得:
    $ E(X Y) = 1/(4 pi sqrt(1 - rho^2)) integral.double_(RR^2) (u^2 - v^2)/4 exp(-u^2/(4(1 + rho)))exp(-v^2/(4(1 - rho))) dif u dif v $

    可以积分。但若记 $U = X + Y$，$V = X - Y$，则式子为 $E((U^2 - V^2)/4)$。联合分布为
    $ f(u, v) &= 1/(4 pi sqrt(1 - rho^2)) exp(-u^2/(4(1 + rho)))exp(-v^2/(4(1 - rho)))\
    &= 1/(sqrt(2(1 + rho)) sqrt(2 pi)) exp[-1/2 (u/sqrt(2(1 + rho)))^2]\
    &times 1/(sqrt(2(1 - rho)) sqrt(2 pi)) exp[-1/2 (u/sqrt(2(1 - rho)))^2] $

    于是 $U tilde N(0, 2(1 + rho)), sp V tilde N(0, 2(1 - rho))$ 且 $U, V$ 独立。
    $ E(X Y) &= 1/4 E(U^2 - V^2)\
    &= 1/4 (D U - D V) quad ("because" E U = E V = 0)\
    &= rho $
    从而 $cov(X, Y) = E(X Y) - E X E Y = rho - 0 = rho$，于是 $rho_(X Y) = cov(X, Y)/(1 times 1) = rho$
]

== 矩

// === 定义

矩 moment

- #[
    $k$ 阶原点矩 $E(X^k)$
]
- #[
    $k$ 阶中心矩 $E((X - E X)^k)$
]
- #[
    $k + l$ 阶混和矩 $E(X^k Y^l)$；$k + l$ 阶混和中心矩 $E((X - E X)^k (Y - E Y)^l)$
]

若 $k$ 阶原点/中心矩存在，则所有低阶原点/中心矩均存在。
#proof()[
    $forall x in RR$，$abs(x)^(k - 1) leq 1 + abs(x)^k$。对 $abs(x) leq 1$ 和 $abs(x) > 1$ 简单讨论即得。\
    于是 $abs(x^(k - 1) f(x) dif x) leq abs(x)^(k - 1) f(x) dif x leq (abs(x)^k + 1) f(x) dif x$，从而积分绝对收敛。中心距同理。
]

$E X^k = E[(X - E X) + E X]^2, sp E (X - E X)^k$。展开得 $k$ 阶原点矩和 $k$ 阶中心矩同时存在，或同时不存在。

#divider()

期望是一阶原点矩；方差是二阶中心矩；协方差是二阶混和中心矩。

== 特征函数

特征函数：
$ phi_X (t) = E(exp(i t X)), quad t in RR $

特征函数总是存在，并满足
$ phi_X (0) = 1, quad abs(phi_X (t)) leq 1, quad phi_X (-t) = Re(phi_X (t)) - i Im(phi_X (t)) $
且 $phi_X(t)$ 关于 $t$ 一致连续。

=== 基本性质

- 若 $Y = a X + b$，则 $phi_Y (t) = exp(i t b) med phi_X (a t)$。
- 若 $X, Y$ 相互独立，则 $phi_(X + Y)(t) = phi_X (t) phi_Y (t)$。特别地，独立随机变量之和的特征函数是各自特征函数的乘积。
- #[
    若 $X tilde N(mu, sigma^2)$，则
    $ phi_X (t) = exp(i mu t - sigma^2 t^2/2) $
    因而相互独立的正态随机变量之和仍服从正态分布。
]

=== 唯一性定理

随机变量的分布由其特征函数唯一确定。特别地，若 $phi_X (t) = phi_Y (t)$ 对所有 $t in RR$ 成立，则 $X$ 与 $Y$ 同分布。

若 $E(X^2) < oo$，则特征函数在原点二阶可导，且
$ phi_X '(0) = i E(X), quad phi_X ''(0) = -E(X^2), quad D(X) = -phi_X ''(0) + (phi_X '(0))^2 $

=== 特征函数连续定理

设 $X_n$ 的特征函数为 $phi_n$。若对每个 $t in RR$，$phi_n (t) -> phi(t)$，且 $phi$ 在 $0$ 处连续，则 $phi$ 是某个随机变量 $X$ 的特征函数，并且
$ X_n arrow.r^(d) X $
反之，若 $X_n arrow.r^(d) X$，则其特征函数逐点收敛：$phi_n (t) -> phi_X (t)$。因此，依分布收敛可通过特征函数的逐点收敛（及极限在原点连续）来判定。

= 大数定律与中心极限定理

== 收敛

=== 依概率收敛

若随机变量序列 ${Y_n}$ 满足 $forall epsilon > 0$，
$ lim_(n -> oo) P(abs(Y_n - Y) < epsilon) = 1 quad ( lim_(n -> oo) P(abs(Y_n - Y) > epsilon) = 0 ) $
则称 $Y_n$ 依概率收敛 (convergence in probability) 于随机变量 $Y$，记为 $Y_n arrow.r^(P) Y$。

=== 依分布收敛

若随机变量 $Y_n, Y$ 的分布函数分别为 $F_n, F$，且对 $F$ 的每个连续点 $x$ 都有
$ F_n (x) -> F(x) $
则称 $Y_n$ 依分布收敛 (convergence in distribution) 于 $Y$，记为 $Y_n arrow.r^(d) Y$。

#example()[
    考虑一个概率集中在 $1/n$ 的退化分布
    $ F_n (x) = display(cases(0 quad & x leq 1/n, 1 quad & x > 1/n)) $
    令 $n -> oo$，自然地得到 $F(x) = [x geq 0]$。然而 $med F_n (0) equiv 0$ 与 $F(0) = 1$ 矛盾，并非处处收敛。因此定义只对连续点考虑。
]

=== $r$ 阶收敛

随机变量 $Y_n, Y$ 满足 $E(abs(Y_n)^r) < oo$、$E(abs(Y)^r) < oo$，其中 $r > 0$ 为常数，若
$ lim_(n -> oo) E(abs(Y_n - Y)^r) = 0 $
则称 ${Y_n}$ $r$ 阶收敛 (convergence in r-order mean) 于 $Y$，记为 $Y_n ->^(r) Y$

=== 以概率 1 收敛

若
$ P{lim_(n -> oo) Y_n = Y} = 1 $
则称 ${Y_n}$ 以概率 1 收敛 (convergence in probability 1) 于 $Y$，又称 ${Y_n}$ 几乎处处收敛于 $Y$，记为 $Y_n ->^("a.s.") Y$

=== 性质

- #[
    $Y_n ->^r Y sp => sp Y_n ->^P Y sp => sp Y_n ->^d Y$
]

- #[
    $Y_n ->^P C sp <=> sp Y_n ->^d C$
]
- #[
    $Y_n ->^"a.s." Y sp => sp Y_n ->^P Y$
]

== 大数定律

=== 定义

若随机变量序列 ${X_n}$ 的期望存在，记 $S_n = sum_(k = 1)^n X_k$。若存在常数 $a$ 使得
$ S_n/n arrow.r^(P) a $
则称 ${X_n}$ 服从（弱）大数定律。特别地，当 $E(X_k) = mu$ 时，变为 $S_n/n arrow.r^(P) mu$。

强大数定律是 $S_n/n ->^"a.s." a$。

=== 切比雪夫大数定理

设 ${X_n}$ 相互独立，且 $E(X_k) = mu$、$D(X_k) = sigma^2 < oo$ 对所有 $k$ 成立，则
$ 1/n sum_(k = 1)^n X_k arrow.r^(P) mu $

#proof()[
    由独立性，
    $ E(S_n/n) = mu, quad D(S_n/n) = 1/n^2 sum_(k = 1)^n D(X_k) = sigma^2/n $
    对任意 $epsilon > 0$，切比雪夫不等式给出
    $ P(abs(S_n/n - mu) > epsilon) leq sigma^2/(n epsilon^2) -> 0 $
    故结论成立。
]

=== 伯努利大数定理

在 $n$ 次独立重复试验中，事件 $A$ 每次发生的概率为 $p$，发生次数记为 $n_A$，则
$ n_A/n arrow.r^(P) p $

#proof()[
    令 $X_k = 1$ 表示第 $k$ 次试验中 $A$ 发生，否则令 $X_k = 0$。则 $X_k$ 相互独立，且
    $ E(X_k) = p, quad D(X_k) = p(1 - p), quad n_A = sum_(k = 1)^n X_k $
    由切比雪夫大数定理，$n_A/n$ 依概率收敛于 $p$。
]

=== 辛钦大数定理

设 ${X_n}$ 相互独立同分布，且 $E(abs(X_1)) < oo$、$E(X_1) = mu$，则
$ 1/n sum_(k = 1)^n X_k arrow.r^(P) mu $

#proof()[
    对 $M > 0$，令 $X_k^(M) = X_k 1_(abs(X_k) leq M)$，并记 $mu_M = E(X_1^(M))$。由 $E(abs(X_1)) < oo$，当 $M -> oo$ 时，
    $ E(abs(X_1 - X_1^(M))) -> 0, quad mu_M -> mu $
    给定 $epsilon > 0$，取 $M$ 充分大，使得 $abs(mu_M - mu) < epsilon/3$。由三角不等式和 Markov 不等式，
    $ P(abs(S_n/n - mu) > epsilon)
    leq P(abs(1/n sum_(k = 1)^n (X_k - X_k^(M))) > epsilon/3)
    + P(abs(1/n sum_(k = 1)^n X_k^(M) - mu_M) > epsilon/3) $
    $ leq 3/epsilon E(abs(X_1 - X_1^(M)))
    + 9 D(X_1^(M))/(n epsilon^2) $
    第二项使用了有界随机变量 $X_k^(M)$ 的有限方差以及独立性。先令 $n -> oo$，再令 $M -> oo$，上式右端趋于 $0$，故结论成立。
]

=== 马尔可夫大数定理

若 $E(X_k) = mu$，且 $D(S_n)/n^2 -> 0$，则
$ S_n/n arrow.r^(P) mu $

此方差条件称为马尔可夫条件。它不要求 ${X_n}$ 相互独立；独立性只是计算 $D(S_n)$ 的一种充分条件。

#proof()[
    $ E(S_n/n) = mu$，且 $D(S_n/n) = D(S_n)/n^2 -> 0$。依然由切比雪夫不等式，$forall epsilon > 0$
    $ P(abs(S_n/n - mu) > epsilon) leq D(S_n)/(n^2 epsilon^2) -> 0 $
]

切比雪夫大数定理是其推论：在该定理条件下，$D(S_n) = n sigma^2$，从而 $D(S_n)/n^2 = sigma^2/n -> 0$。

== 中心极限定理

大数定律只说明频率 $mu_n/n$ 趋于概率 $p$，而中心极限定理能给出渐进分布。

=== 独立同分布中心极限定理

设 ${X_n}$ 相互独立同分布，且 $E(X_k) = mu$、$D(X_k) = sigma^2 < oo$。则
$ (sum X_k - E(sum X_k))/sqrt(D(sum X_k)) = (sum X_k - n mu)/(sigma sqrt(n)) arrow.r^(d) N(0, 1) $
等价地，当 $n$ 充分大时，$sum_(k = 1)^n X_k$ 近似服从 $N(n mu, n sigma^2)$。

#proof()[
    令 $Z_k = (X_k - mu)/sigma$，则 $E(Z_k) = 0$、$E(Z_k^2) = 1$。记其特征函数为 $phi(t)$。由 $Z_k$ 有有限二阶矩，在 $t -> 0$ 时
    $ phi(t) = 1 - t^2/2 + o(t^2) $
    （这是 $exp(i t Z_k)$ 的二阶 Taylor 展开取期望；余项除以 $t^2$ 后由支配收敛定理趋于 $0$。）
    于是标准化和的特征函数为
    $ E(exp(i t sum_(k = 1)^n Z_k/sqrt(n))) = phi(t/sqrt(n))^n
    = (1 - t^2/(2 n) + o(1/n))^n -> exp(-t^2/2) $
    右端是标准正态分布 $N(0, 1)$ 的特征函数。由特征函数连续定理，标准化和依分布收敛于 $N(0, 1)$。
]

// === 李雅普诺夫中心极限定理

// 设 ${X_n}$ 相互独立，$E(X_k) = mu_k$、$D(X_k) = sigma_k^2 < oo$，并令
// $ B_n^2 = sum_(k = 1)^n sigma_k^2 > 0 $
// 若存在 $delta > 0$ 使
// $ 1/B_n^(2 + delta) sum_(k = 1)^n E(abs(X_k - mu_k)^(2 + delta)) -> 0 $
// 则
// $ (sum_(k = 1)^n X_k - sum_(k = 1)^n mu_k)/B_n arrow.r^(d) N(0, 1) $

// #proof()[
//     记 $Y_k = X_k - mu_k$。设 $eta = min(delta, 1)$；由 Hölder 不等式，题设的 Lyapunov 条件也蕴含将 $delta$ 换成 $eta$ 后的同一条件。对固定 $t$，利用 $E(Y_k) = 0$ 及二阶 Taylor 展开，
//     $ E(exp(i t Y_k/B_n)) = 1 - t^2 sigma_k^2/(2 B_n^2) + r_(k,n) $
//     且存在只依赖于 $eta$ 的常数 $C$ 使
//     $ sum_(k = 1)^n abs(r_(k,n))
//     leq C abs(t)^(2 + eta)/B_n^(2 + eta) sum_(k = 1)^n E(abs(Y_k)^(2 + eta)) -> 0 $
//     同时 Lyapunov 条件保证 $max_(k leq n) sigma_k^2/B_n^2 -> 0$。由独立性，标准化和的特征函数为上述各因子的乘积；各因子中二次项之和为
//     $ -t^2/(2 B_n^2) sum_(k = 1)^n sigma_k^2 = -t^2/2 $
//     令各因子减 $1$ 后的增量为 $u_(k,n)$。上述估计给出 $sum u_(k,n) -> -t^2/2$ 且 $max abs(u_(k,n)) -> 0$，故 $sum abs(u_(k,n))^2 -> 0$。利用 $log(1 + u) = u + O(abs(u)^2)$，因子乘积趋于 $exp(-t^2/2)$。再由特征函数连续定理，结论成立。
// ]

=== 德莫弗–拉普拉斯定理

若 $eta_n tilde b(n, p)$，其中 $0 < p < 1$，则
$ (eta_n - n p)/sqrt(n p (1 - p)) arrow.r^(d) N(0, 1) $

#proof()[
    将 $eta_n$ 写成 $n$ 个独立的 $0$–$1$ 随机变量之和：$eta_n = sum_(k = 1)^n X_k$，其中 $E(X_k) = p$、$D(X_k) = p(1 - p) > 0$。由独立同分布中心极限定理，
    $ (eta_n - n p)/sqrt(n p(1 - p))
    = (sum_(k = 1)^n X_k - n p)/sqrt(n p(1 - p))
    arrow.r^(d) N(0, 1) $
    即得结论。
]

= 马尔可夫过程

#example()[
    初始甲有 1 元，乙有 9 元。抛硬币，正面则乙给甲一元，反面则甲给乙一元。不断重复，直至一方破产。则甲最后获得 10 元的概率为？

    记 $X_i$ 为第 $i$ 次抛硬币后，甲手中的硬币增量。另记 $Y_n = Y_0 + sum X_i$ 为 $n$ 时刻甲的赌资。即求 $P{Y_(oo) = 10 | Y_0 = 1}$
    $ P{Y_(oo) = 10 | Y_0 = 1} &= P{Y_(oo) = 10, Y_1 = 2 | Y_0 = 1} + P{Y_(oo) = 10, Y_1 = 0 | Y_0 = 1}\
    &= P{Y_1 = 2 | Y_0 = 1} P{Y_(oo) = 10 | Y_1 = 2, Y_0 = 1} + dots.c $
    $P{Y_(oo) = 10 | Y_1 = 2, Y_0 = 1} =^? P{Y_(oo) = 10 | Y_1 = 2}$ 需要过去对未来没有贡献，这称马尔可夫条件。（反之，如增加连续两次正面多给 1 元，则第一次的结果对未来有影响，等号不成立）

    $P{Y_(oo) = 10 | Y_1 = 2} =^? P{Y_(oo) = 10 | Y_0 = 2}$ 需要保证同分布，这称时齐性。

    于是得到一个线性方程组。记 $phi_i = P{Y_(oo) = 10 | Y_0 = i}$，即
    $ cases(phi_i = 1/2 phi_(i + 1) + 1/2 phi_(i - 1), phi_0 = phi_10 = 1) $
    解得 $phi_i = i/10$

    #divider()

    另法：显然 $E(X_i) = 0$，则 $E(Y_n | Y_0 = 1) = 1$，自然地认为 $E(Y_(oo) | Y_0 = 1) = 1$（证明？）

    而时间充分长之后，总有人会破产（证明？），于是也可以认为 $Y_(oo) in {0, 10}$（证明？）

    由期望定义
    $ 10 times P{Y_(oo) = 10 | Y_0 = 1} + 0 times (1 - P{Y_(oo) = 10 | Y_0 = 1}) = E(Y_(oo) | Y_0 = 1) = 1 $
    也可以求得答案为 $1/10$

    这称“鞅”。

    #divider()

    游戏轮数的期望？
    $ cases(tau_i = 1 + 1/2 tau_(i - 1) + 1/2 tau_(i + 1), tau_0 = tau_10 = 0) $
]

// == 定义

== Markov Chain

有一列随机变量 ${X_n}$
- #[
    状态空间 State Space $E$：$X_n$ 的取值范围
]
- #[
    $X_n = a$：$n$ 时刻随机质点位于 $a$ 位置
]

若 $forall n, m in NN_+$ 和任意 $0 leq t_1 < dots.c < t_k < m$，均有
$ P{X_(n + m) = j | X_(t_1) = i_1, dots.c, X_(t_k) = i_k, X_m = i} = P{X_(n + m) = j | X_m = i} $
则称 ${X_n}$ 为马氏链。

一步全历史 $iff$ 一步任意历史 $iff$ 多步任意历史

等价地，$P{"Future" | "Now", "Past"} equiv P{"Furute" | "Now"}$

另一种，记 $P{ast} := P{ast | "Now"}$，则前文指 $P{"Future" | "Past"} = P{"Future"}$

== Homogeneous Markov Chain

在 $m$ 时刻处于 $i$ 的条件下，在 $n + m$ 时刻转移到 $j$ 的概率，称转移概率，记为
$ P_(i j) (m, n + m) := P{X_(n + m) = j | X_m = i} $

性质：
- #[
    $P_(i j) geq 0$
]
- #[
    $sum_j P_(i j) (m, n + m) = 1 sp forall n, m, i$，即从一个位置出发必然到达某位置，不会超出 $S$
]

若 $forall i, j$，均有
$ P_(i j) (n, n + 1) = P_(i j) (m, m + 1) sp forall n, m $
即转移概率与时刻无关，则称转移概率具有平稳性 / 马尔可夫链是齐次的 / 齐时的。

于是可记
$ p_(i j) := p_(i j) (1) = P_(i j) (m, m + 1) $
称一步转移概率。

一步转移概率矩阵：
// $ P := mat(delim: #none,
//     , a_1 a_2;
//     vec(delim: #none ,a_1, a_2, dots.v), mat(p_(11), p_(12), dots.c;
//     p_(21), dots.down;
//     dots.v)
// ) $
#align(center)[
  #grid(
    columns: 2,
    // align: (left, top),
    column-gutter: 1em,
    row-gutter: 1em,

    [],
    $mat(delim: #none, a_1, a_2, dots.h, a_j, dots.h)$,

    $mat(delim: #none, a_1; a_2; dots.v; a_i; dots.v)$,
    $mat(
      delim: "[",
      p_11, p_12, dots.h, p_(1j), dots.h;
      p_21, p_22, dots.h, p_(2j), dots.h;
      dots.v, dots.v, dots.h, dots.v, dots.h;
      p_(i 1), p_(i 2), dots.h, p_(i j), dots.h;
      dots.v, dots.v, dots.h, dots.v, dots.h
    )$
  )
]

- #[
    若 ${X_n}$ 为齐次马氏链，则 $forall n, i, j$，有 $P{X_(n + m) = j | X_m = i}$ 与 $m$ 无关。 
]

C-K 方程：若 ${X_n}$ 为齐次马氏链，则 $forall k, m$，有
$ P_(i j) (m + k) = sum_r P_(i r) (m) P_(r j) (k) $
特别地，$bold(P)(n) = bold(P)^n$

== 有限维分布

==== 一维分布

- 初始分布：$p_j (0)$
- 绝对分布：$p_j (n)$

$ bold(p)(n) = bold(p)(0) bold(upr(P))(n) $

矩阵在右侧！在 $phi_(0 tilde 10)$ 的例子里，未来向现在转移，矩阵在左侧。

==== $r$ 维分布

任取 $r$ 个时刻 $n_1, dots.c, n_r$，考察随机向量 $(X_(n_1), dots.c, X_(n_r))$ 的分布。

$P(bold(X)) = p_(i_1) (n_1) dot p_(i_1 i_2) (n_2 - n_1) dot dots.c dot p_(i_(r - 1) i_r) (n_r - n_(r - 1))$

== 状态的分类

若 $i$ 在有限时间内到达 $j$ 的概率非零，称可达，记为 $i -> j$

若 $i -> j and j -> i$，则称互通，记为 $i <-> j$

互通是一个等价关系，由此给出互通等价类。

互通等价类性质：
- #[
    常返性：有限时间内能返回的概率为 1

    另一种定义：$E (sum_n^(oo) [X_n = i]) = +oo$

    #proof()[
        记 $p_i$ 为有限时间返回的概率。恰 $k$ 次返回的概率为 $p^k (1 - p)$（齐时性保证每次 $p$ 不变），于是 $sum [X_n = i]$？ 服从几何分布 $"Ge"(1 - p)$，期望 $1/(1 - p)$
    ]
    // #divider()
]

- #[
    返回时间期望存在性
]
- #[
    周期性
]

#divider()

正常返：返回时间期望 $< +oo$

零常返：上述期望为 $+oo$，如一维随机游走。零常返只可能出现在无限状态空间的过程中。

#divider()

闭集：$C subset E$，且 $forall i in C, j in.not C$，有 $i to.not j$

不可分/不可约：$E$ 自身是唯一的等价类

首达时间：Transient
$ T_(i j) = cases(min{n: X_n = j, X_0 = 1} sp &, oo & "if the set is empty") $

$T_(i j) = oo$ 表示无法到达，而 $union_n^(oo) (T_(i j) = n)$ 表示有限时间内可达。

记 $mu_j := E[T_(j j)]$，即返回的期望时间。

- 在 $f_(j j) = 1$ 的情况下，求 $mu$？

#divider()

$d = gcd{n: p_(i i)^((n)) > 0}$。若 $d > 1$，则称状态 $i$ 是周期的；否则 $d = 1$ 称非周期的。

若 $i$ 是正常返的，并且是非周期的，则称是遍历的。

#divider()

判定
- #[
    $j$ 常返 $iff$ $sum_n^oo p_(j j)^((n)) = oo$
]

- #[
    $j$ 常返 $iff$ $sum_n^oo p_(j j)^((n)) = 1/(1 - f_(j j))$
]

推论：$j$ 非常返，则 $lim_(n to oo) p_(j j)^((n)) = 0$

#divider()

todo

$p times mu$：频率乘周期

#divider()

Th. 有限状态 Markov Chain 必存在常返态。

#proof()[
    若无常返态，不妨从 1 出发，则在某个时刻之后再也回不去 1。假设此时在 2，如法炮制，此后也回不去 1&2。最终所有状态均被排除，无处可去，显然是矛盾的。
]

Th. 有限状态 Markov Chain 的常返态均为正常返。

== 平稳分布

考虑一个分布 $pi$。
$ pi = pi P $

有限链恒有平稳分布：至少有特征值 $1$。$P$ 行和为 $1$，而右特征值也是左特征值。

若有两个平稳分布 $pi_1, pi_2$，则任意组合 $lambda pi_1 + (1 - lambda) pi_2$ 也是平稳分布。


Mixing Time

= 独立增量过程

== 定义与性质

=== 定义

设随机过程 ${X(t), t geq 0}$，对 $0 leq s < t$，称 $X(t) - X(s)$ 为过程在区间 $[s, t]$ 上的增量。

若对任意正整数 $n$ 及任意 $0 leq t_0 < t_1 < dots.c < t_n$，增量
$ X(t_1) - X(t_0), space X(t_2) - X(t_1), space dots.c, space X(t_n) - X(t_(n-1)) $
相互独立，则称 ${X(t), t geq 0}$ 为独立增量过程。

注：教材《应用随机过程》（定义 2.1.17）要求对任意 $0 < t_1 < dots.c < t_n$，随机变量 $X(0), X(t_1) - X(0), dots.c, X(t_n) - X(t_(n-1))$ 相互独立。当 $X(0) = 0$（或为常数）时二者等价。

=== 平稳（齐次）增量

若对任意 $t, s > 0$（或任意 $0 leq s + h < t + h$），增量 $X(t + s) - X(t)$ 与 $X(s) - X(0)$（即 $X(t + h) - X(s + h)$ 与 $X(t) - X(s)$）同分布，则称增量具有平稳性，称相应的过程为平稳增量过程。

同时具有独立增量与平稳增量的过程称为独立平稳增量过程（或齐次/时齐独立增量过程）。

=== 有限维分布

在 $X(0) = 0$ 的条件下，独立增量过程 ${X(t), t geq 0}$ 的有限维分布完全由增量 $X(t) - X(s)$（$0 leq s < t$）的分布确定。

#proof()[
    任取 $0 = t_0 < t_1 < dots.c < t_n$，令 $Y_k = X(t_k) - X(t_(k-1))$（$k = 1, dots.c, n$）。由独立增量性，$Y_1, dots.c, Y_n$ 相互独立，故其联合分布函数为各增量分布函数之积：
    $ F_(Y_1, dots.c, Y_n) (y_1, dots.c, y_n) = product_(k=1)^n F_(Y_k) (y_k). $
    又因 $X(t_k) = sum_(j=1)^k Y_j$ 是 $(Y_1, dots.c, Y_n)$ 的可逆线性变换（下三角矩阵，行列式为 $1$），故 $(X(t_1), dots.c, X(t_n))$ 的联合分布完全由增量的分布确定。
]

=== 协方差函数

在 $X(0) = 0$ 且为二阶矩过程的条件下，对任意 $s, t geq 0$，
$ cov(X(s), X(t)) = D(X(min{s, t})) $

#proof()[
    不妨设 $0 leq s < t$。记 $Y(u) = X(u) - E[X(u)]$，则 $Y(u)$ 仍具有独立增量且 $Y(0) = 0, E[Y(u)] = 0$。于是
    $ cov(X(s), X(t)) &= cov(X(s), X(t) - X(s) + X(s))\
    &= cov(X(s) - X(0), X(t) - X(s)) + cov(X(s), X(s))\
    &= cov(X(s), X(s)) = D(X(s)). $
    由 $X(s) - X(0)$ 与 $X(t) - X(s)$ 独立，得其协方差为 $0$。$t leq s$ 时同理。
]

== 泊松过程

=== 计数过程

称随机过程 ${N(t), t geq 0}$ 为计数过程，若 $N(t)$ 表示 $[0, t]$ 内事件 $A$（或质点）出现的次数，且满足：
+ #[$N(t) geq 0$；]
+ #[$N(t)$ 取非负整数；]
+ #[若 $0 leq s < t$，则 $N(s) leq N(t)$（单调不减）；]
+ #[当 $s < t$ 时，$N(t) - N(s)$ 等于区间 $(s, t]$ 上事件 $A$ 发生的次数。]

记 $N(s, t) := N(t) - N(s)$（$0 leq s < t$）。

=== 等价定义

==== 基于泊松分布与独立增量

称计数过程 ${N(t), t geq 0}$ 为参数（速率/强度）为 $lambda > 0$ 的泊松过程，若满足：
+ #[$N(0) = 0$；]
+ #[独立增量：在互不相交时段内事件发生的次数相互独立；]
+ #[平稳泊松增量：对任意 $s, t geq 0$，$N(t + s) - N(s) tilde pi(lambda t)$，即
    $ P{N(t + s) - N(s) = k} = (lambda t)^k / (k!) exp(-lambda t), quad k = 0, 1, 2, dots.c $
]

==== 基于无穷小条件

称计数过程 ${N(t), t geq 0}$ 为参数 $lambda > 0$ 的泊松过程，若满足：
+ #[$N(0) = 0$；]
+ #[独立增量：在互不相交时段内事件发生的次数相互独立；]
+ #[短时间内至多发生一次（普通性/稀疏性）与强度条件：对任意 $t geq 0$，当 $Delta t to 0^+$ 时，
    $ P{N(t, t + Delta t) = 1} = lambda Delta t + o(Delta t), \
      P{N(t, t + Delta t) geq 2} = o(Delta t). $
]

注：教材命题 2.1.18 给出了等价表述：若独立增量计数过程满足
$ lim_(s to 0^+) (P(N_(t+s) - N_t != 0)) / s
  = lim_(s to 0^+) (P(N_(t+s) - N_t = 1)) / s
  = lambda, $
则为速率 $lambda$ 的泊松过程。

#proof()[（与“基于泊松分布与独立增量”定义等价）
    设前者为条件 (A)，本条为条件 (B)。

    *(A) $imply$ (B)*：条件 (1)、(2) 相同。对任意 $t geq 0$ 与 $Delta t > 0$，由 $N(t, t + Delta t) tilde pi(lambda Delta t)$ 及泰勒展开：
    $ P{N(t, t + Delta t) = 1}
      &= lambda Delta t dot e^(-lambda Delta t) \
      &= lambda Delta t (1 - lambda Delta t + o(Delta t))
      = lambda Delta t + o(Delta t), $
    $ P{N(t, t + Delta t) geq 2}
      &= 1 - P{N(t, t + Delta t) = 0} - P{N(t, t + Delta t) = 1} \
      &= 1 - (1 + lambda Delta t) e^(-lambda Delta t) \
      &= 1 - (1 + lambda Delta t)(1 - lambda Delta t + (lambda Delta t)^2 / 2 + o((Delta t)^2)) \
      &= (lambda Delta t)^2 / 2 + o((Delta t)^2) = o(Delta t). $

    *(B) $imply$ (A)*：设 $o(Delta t)$ 条件配合平稳增量（或过程随机连续/余项关于 $t$ 一致）保证概率函数连续。固定 $s geq 0$，记
    $ P_k (t) := P{N(s, s + t) = k}, quad t geq 0, space k = 0, 1, 2, dots.c $
    由 $N(s, s) = 0$，有初始条件 $P_0 (0) = 1$，$P_k (0) = 0$（$k geq 1$）。注意到
    $ P{N(t, t + Delta t) = 0}
      &= 1 - P{N(t, t + Delta t) = 1} - P{N(t, t + Delta t) geq 2} \
      &= 1 - lambda Delta t + o(Delta t). $

    - 当 $k = 0$ 时，对任意 $t geq 0$ 和 $Delta t > 0$，由独立增量性：
      $ P_0 (t + Delta t)
        &= P{N(s, s + t) = 0, space N(s + t, s + t + Delta t) = 0} \
        &= P_0 (t) [1 - lambda Delta t + o(Delta t)]. $
      移项除以 $Delta t$ 并令 $Delta t to 0^+$，得 $P_0' (t^+) = -lambda P_0 (t)$。同理对 $t > 0$ 考虑 $t - Delta t$ 到 $t$ 的分解得左导数也为 $-lambda P_0 (t)$，故
      $ P_0' (t) = -lambda P_0 (t), quad P_0 (0) = 1. $
      解此微分方程得 $P_0 (t) = e^(-lambda t)$。

    - 当 $k geq 1$ 时，按 $N(s + t, s + t + Delta t)$ 的取值 $0, 1, geq 2$ 分解并利用独立增量性：
      $ P_k (t + Delta t)
        &= P_k (t) [1 - lambda Delta t + o(Delta t)]
           + P_(k-1) (t) [lambda Delta t + o(Delta t)] \
        &quad + sum_(j=2)^k P_(k-j) (t) P{N(s + t, s + t + Delta t) = j}. $
      其中最后一项满足
      $ 0 &leq sum_(j=2)^k P_(k-j) (t) P{N(s + t, s + t + Delta t) = j} \
          &leq P{N(s + t, s + t + Delta t) geq 2} = o(Delta t). $
      故移项除以 $Delta t$ 并令 $Delta t to 0^+$（左导数同理），得柯尔莫哥洛夫前向微分方程：
      $ P_k' (t) = -lambda P_k (t) + lambda P_(k-1) (t), quad P_k (0) = 0. $

    下面用数学归纳法求解。假设 $P_(k-1) (t) = (lambda t)^(k-1) / ((k-1)!) e^(-lambda t)$（$k = 1$ 时即已证的 $P_0 (t) = e^(-lambda t)$）。两边同乘积分因子 $e^(lambda t)$：
    $ dif / (dif t) (e^(lambda t) P_k (t))
      = lambda e^(lambda t) P_(k-1) (t)
      = lambda dot (lambda t)^(k-1) / ((k-1)!). $
    从 $0$ 到 $t$ 积分并代入 $P_k (0) = 0$，得
    $ e^(lambda t) P_k (t) = (lambda t)^k / (k!)
      imply P_k (t) = (lambda t)^k / (k!) e^(-lambda t). $
    该结果不依赖于 $s$，故对任意 $s, t geq 0$ 均有 $N(s + t) - N(s) tilde pi(lambda t)$。
]

==== 基于指数分布与等待时间

设 $xi_1, xi_2, dots.c$ 独立同分布，且 $xi_i tilde "Exp"(lambda)$（称为等待时间）。令 $S_0 := 0$，第 $n$ 次到达时刻为
$ S_n = xi_1 + xi_2 + dots.c + xi_n, quad n geq 1, $
称 ${S_n : n geq 1}$ 为泊松流。定义
$ N(t) := |{n geq 1 : S_n leq t}| = sup{n geq 0 : S_n leq t}, quad t geq 0, $
则 ${N(t), t geq 0}$ 为速率 $lambda$ 的泊松过程。反之，也可由泊松过程恢复到达时刻与等待时间：
$ S_n = inf{t geq 0 : N(t) geq n}, quad xi_n = S_n - S_(n-1). $

#proof()[（验证 $N(t) tilde pi(lambda t)$）
    $k = 0$ 时，$P{N(t) = 0} = P{xi_1 > t} = exp(-lambda t)$。

    $k geq 1$ 时，${N(t) = k} = {S_k leq t < S_(k+1)}$。记 $s_k = x_1 + dots.c + x_k$，锥形区域 $C(k; t) = {bold(x) in RR^k : x_i geq 0, space s_k leq t}$，其体积为 $t^k / (k!)$。对 $(xi_1, dots.c, xi_(k+1))$ 的联合密度积分：
    $ P{N(t) = k}
      &= integral_(C(k; t)) lambda^k e^(-lambda s_k)
         (integral_(t - s_k)^oo lambda e^(-lambda x_(k+1)) dif x_(k+1))
         dif x_1 dots.c dif x_k \
      &= integral_(C(k; t)) lambda^k e^(-lambda t) dif x_1 dots.c dif x_k \
      &= (lambda t)^k / (k!) exp(-lambda t). $
    由指数分布的无记忆性，对任意固定 $T > 0$，剩余等待时间仍服从 $"Exp"(lambda)$ 且与 $N(T)$ 独立，从而可得独立平稳增量性。
]

=== 基本性质

==== 数字特征与马氏性

- 均值函数：$mu_N (t) = E[N(t)] = lambda t$（$lambda$ 表示单位时间内的平均到达次数）。
- 方差函数：$D[N(t)] = lambda t$。
- 协方差函数与自相关函数：由独立增量过程的协方差性质，
  $ cov(N(s), N(t)) = lambda min{s, t}, \
    R_N (s, t) = E[N(s) N(t)] = lambda min{s, t} + lambda^2 s t. $
- 马氏性（推论 2.1.8）：对任意 $0 leq t_1 < dots.c < t_r < t < t + s$ 及 $0 leq k_1 leq dots.c leq k_r leq k leq l$，
  $ &quad P(N(t+s) = l | N(t) = k, N(t_1) = k_1, dots.c, N(t_r) = k_r) \
    &= P(N(t+s) = l | N(t) = k) = P(N(s) = l - k). $
- 独立增量等价刻画：上述三种定义等价。

==== 到达时刻的条件分布

将泊松流视作 $RR_+$ 的随机子集 $Xi = {S_1, S_2, dots.c}$。给定 $T > 0$ 与事件 ${N(T) = k}$（$k geq 1$）：
- $k = 1$ 时，$P(S_1 leq s | N(T) = 1) = s/T$（$0 < s < T$），即 $S_1 | {N(T) = 1} tilde U(0, T)$。
- 一般 $k geq 1$ 时，$(S_1, dots.c, S_k)$ 在 ${N(T) = k}$ 下的条件联合密度为
  $ &quad f_(S_1, dots.c, S_k | N(T) = k) (s_1, dots.c, s_k) \
    &= (k!) / (T^k) dot bold(1)_({0 < s_1 < dots.c < s_k < T}), $
  即与 $k$ 个独立同分布的 $U(0, T)$ 随机变量的顺序统计量 $U_((1)), dots.c, U_((k))$ 同分布。

#proof()[（$k = 1$）
    $ P(S_1 leq s | N(T) = 1)
      &= P(xi_1 leq s, xi_2 > T - xi_1) / P(N(T) = 1) \
      &= (integral_0^s integral_(T-u)^oo lambda e^(-lambda u) lambda e^(-lambda v) dif v dif u) / (e^(-lambda T) lambda T) \
      &= (integral_0^s lambda e^(-lambda T) dif u) / (e^(-lambda T) lambda T) = s/T. $
]

==== 由泊松分布与均匀分布构造

将 $[0, oo)$ 划分为长度为 $1$ 的区间 $[n-1, n)$（$n = 1, 2, dots.c$）。设 $Z_n$ 与 $U_(n, i)$（$n, i geq 1$）相互独立，且 $Z_n tilde pi(lambda)$，$U_(n, i) tilde U(n-1, n)$，则
$ Xi := union.big_(n=1)^oo {U_(n, 1), dots.c, U_(n, Z_n)} $
构成速率为 $lambda$ 的泊松流。

=== 合并与细分

==== 泊松流/泊松过程的合并

- 设 $Xi$ 与 $hat(Xi)$ 是相互独立的泊松流，速率分别为 $lambda_1, lambda_2$，则 $Xi union hat(Xi)$ 是速率为 $lambda_1 + lambda_2$ 的泊松流。
- 等价地，设 ${X(t)}$ 与 ${Y(t)}$ 是相互独立的泊松过程，速率分别为 $lambda_1, lambda_2$，则 $Z(t) = X(t) + Y(t)$ 是速率为 $lambda_1 + lambda_2$ 的泊松过程。

直观解释：两个独立指数闹钟（$xi tilde "Exp"(lambda_1), eta tilde "Exp"(lambda_2)$）同时工作，下一个响铃时刻 $min{xi, eta} tilde "Exp"(lambda_1 + lambda_2)$，且由 $X$ 先响的概率为 $lambda_1 / (lambda_1 + lambda_2)$。

==== 泊松流的细分

设 $Xi = {S_1, S_2, dots.c}$ 是速率为 $lambda$ 的泊松流。对每个到达时刻 $S_n$，独立地以概率 $p$ 归入第一类（标记 $phi_n = 1$）、以概率 $1 - p$ 归入第二类（标记 $phi_n = 0$），设 ${phi_n}$ i.i.d. 且独立于 $Xi$。则拆分得到的两条流 $tilde(Xi)$ 与 $hat(Xi)$ 是相互独立的泊松流，速率分别为 $lambda p$ 与 $lambda (1 - p)$。

直观解释：若 $V tilde "Geom"(p)$ 独立于 i.i.d. 的 $zeta_n tilde "Exp"(lambda)$，则 $zeta_1 + dots.c + zeta_V tilde "Exp"(lambda p)$。

=== 推广

==== 复合泊松过程

设 ${N(t), t geq 0}$ 是速率为 $lambda$ 的泊松过程，${Y_n, n geq 1}$ 是独立同分布的随机变量序列且独立于 ${N(t)}$。定义
$ Z(t) := sum_(k=1)^(N(t)) Y_k quad (N(t) = 0 "时取" 0), $
称 ${Z(t)}$ 为复合泊松过程。它仍是独立平稳增量过程，且当 $Y_k$ 具有二阶矩时：
- $E[Z(t)] = lambda t E[Y_1]$；
- $D[Z(t)] = lambda t E[Y_1^2]$；
- $cov(Z(s), Z(t)) = lambda min{s, t} E[Y_1^2]$。

常见特例：多个相互独立、速率为 $lambda_k$ 的泊松过程按权重 $a_k$ 线性叠加 $sum_k a_k X^((k))(t)$ 也是复合泊松过程。

==== 泊松点过程

将泊松流 $Xi$ 作为 $RR_+$ 的随机子集，推广到一般空间与测度 $lambda$，若满足：
+ #[若 $lambda(A) < oo$，则 $|Xi inter A| tilde pi(lambda(A))$；]
+ #[若 $A inter B = emptyset$，则 $|Xi inter A|$ 与 $|Xi inter B|$ 相互独立，]
则称 $Xi$ 为（强度测度为 $lambda$ 的）泊松点过程。$RR_+$ 上取 $lambda$ 为勒贝格测度的常数倍时即退化为普通泊松流。

== 高斯过程（正态过程）

=== 高斯分布与特征函数

设列随机向量 $bold(X) = (X_1, dots.c, X_n)^T$。若 $Sigma$ 为 $n times n$ 实对称正定矩阵且联合密度为
$ f(bold(x))
  = 1 / sqrt((2 pi)^n |Sigma|)
    exp(-1/2 (bold(x) - bold(m))^T Sigma^(-1) (bold(x) - bold(m))), $
则称 $bold(X) tilde N(bold(m), Sigma)$ 服从 $n$ 维正态分布，其特征函数为
$ phi_(bold(X)) (bold(t))
  = E[exp(i bold(t)^T bold(X))]
  = exp(i bold(t)^T bold(m) - 1/2 bold(t)^T Sigma bold(t)). $

#proof()[（特征函数）
    因 $Sigma$ 对称正定，存在可逆对称正定矩阵 $Sigma^(1/2)$ 使得 $Sigma = (Sigma^(1/2))^2$。作变量代换 $bold(z) = Sigma^(-1/2) (bold(x) - bold(m))$，雅可比行列式为 $|Sigma^(1/2)| = sqrt(|Sigma|)$，于是 $bold(Z) = Sigma^(-1/2) (bold(X) - bold(m))$ 的联合密度为
    $ f_(bold(Z)) (bold(z))
      = 1 / sqrt((2 pi)^n) exp(-1/2 bold(z)^T bold(z))
      = product_(k=1)^n 1 / sqrt(2 pi) exp(-z_k^2 / 2), $
    即 $Z_1, dots.c, Z_n$ 相互独立且均服从 $N(0, 1)$。利用一维标准正态分布的特征函数 $phi_(Z_k) (u_k) = e^(-u_k^2 / 2)$，得
    $ phi_(bold(Z)) (bold(u))
      = E[exp(i bold(u)^T bold(Z))]
      = product_(k=1)^n exp(-u_k^2 / 2)
      = exp(-1/2 bold(u)^T bold(u)). $
    又因 $bold(X) = bold(m) + Sigma^(1/2) bold(Z)$，令 $bold(u) = Sigma^(1/2) bold(t)$，即得
    $ phi_(bold(X)) (bold(t))
      &= E[exp(i bold(t)^T (bold(m) + Sigma^(1/2) bold(Z)))] \
      &= exp(i bold(t)^T bold(m)) phi_(bold(Z)) (Sigma^(1/2) bold(t)) \
      &= exp(i bold(t)^T bold(m) - 1/2 bold(t)^T Sigma bold(t)). $
]

一般地，若 $Sigma$ 为实对称半正定矩阵（允许不可逆/退化），且 $bold(X)$ 的特征函数具有上述形式，则称 $bold(X)$ 服从 $n$ 维高斯分布。高斯分布对任意线性变换封闭，而正态分布仅对非退化线性变换封闭：

*引理（线性变换封闭性）*：若 $bold(X) tilde N(bold(m), Sigma)$，则对任意 $bold(A) in RR^(k times n)$ 与 $bold(b) in RR^k$，有
$ bold(Y) = bold(A) bold(X) + bold(b)
  tilde N(bold(A) bold(m) + bold(b), space bold(A) Sigma bold(A)^T). $

#proof()[
    对任意 $bold(s) in RR^k$，
    $ phi_(bold(Y)) (bold(s))
      &= E[exp(i bold(s)^T (bold(A) bold(X) + bold(b)))]
      = exp(i bold(s)^T bold(b)) phi_(bold(X)) (bold(A)^T bold(s)) \
      &= exp(i bold(s)^T (bold(A) bold(m) + bold(b))
         - 1/2 bold(s)^T (bold(A) Sigma bold(A)^T) bold(s)). $
    且 $bold(A) Sigma bold(A)^T$ 实对称，对任意 $bold(s) in RR^k$ 有 $bold(s)^T bold(A) Sigma bold(A)^T bold(s) = (bold(A)^T bold(s))^T Sigma (bold(A)^T bold(s)) geq 0$，故半正定。由特征函数唯一性定理即得结论。特别地，若 $Sigma$ 正定且 $"rank"(bold(A)) = k$，则 $bold(A) Sigma bold(A)^T$ 正定，此时 $bold(Y)$ 仍为非退化正态分布。
]

=== 定义

设随机过程 ${X(t), t in T}$。若对任意正整数 $n$ 及任意 $t_1, dots.c, t_n in T$，随机向量 $(X(t_1), dots.c, X(t_n))^T$ 服从 $n$ 维高斯（正态）分布，则称 ${X(t), t in T}$ 为高斯过程（正态过程）。

高斯过程必为二阶矩过程，记其均值函数为 $mu_X (t) = E[X(t)]$，协方差函数为 $C_X (s, t) = cov(X(s), X(t))$。

=== 性质

+ #[
    *统计特性完全由一、二阶矩决定*：对任意 $t_1, dots.c, t_n in T$，$(X(t_1), dots.c, X(t_n))^T$ 的分布完全由 $mu_X (t)$ 与 $C_X (s, t)$ 确定。反之，给定任意实函数 $mu(t)$ 与对称非负定二元函数 $C(s, t)$，存在高斯过程使其均值和协方差函数恰好为 $mu$ 和 $C$。

    #proof()[
        对任意 $t_1, dots.c, t_n in T$，均值向量 $bold(m) = (mu_X (t_1), dots.c, mu_X (t_n))^T$ 与协方差矩阵 $Sigma = (C_X (t_i, t_j))_(n times n)$ 完全决定了特征函数 $phi_(bold(X)) (bold(t)) = exp(i bold(t)^T bold(m) - 1/2 bold(t)^T Sigma bold(t))$；由特征函数唯一性定理，全部有限维分布唯一确定。反之，给定 $mu(t)$ 与对称非负定 $C(s, t)$，任意有限时刻集上均存在对应高斯分布，且满足边缘相容性（由线性变换封闭性取坐标投影即得），故由柯尔莫哥洛夫扩张定理存在相应高斯过程。
    ]
]
+ #[
    *独立过程判别*：称 ${X(t), t in T}$ 为独立随机过程，若对任意 $n geq 2$ 及互异的 $t_1, dots.c, t_n in T$，$X(t_1), dots.c, X(t_n)$ 相互独立。高斯过程是独立随机过程的充要条件是对任意 $s != t$ 有 $C_X (s, t) = 0$（对高斯向量，两两不相关等价于相互独立）。

    #proof()[
        必要性：相互独立蕴含两两独立，且高斯过程具有二阶矩，故对任意 $s != t$ 有 $C_X (s, t) = cov(X(s), X(t)) = 0$。

        充分性：任取 $n geq 2$ 及互异的 $t_1, dots.c, t_n in T$，记 $bold(X) = (X(t_1), dots.c, X(t_n))^T$，均值 $m_k = mu_X (t_k)$，方差 $sigma_k^2 = C_X (t_k, t_k)$。由条件知协方差矩阵为对角阵 $Sigma = "diag"(sigma_1^2, dots.c, sigma_n^2)$，故特征函数分解为
        $ phi_(bold(X)) (bold(t))
          &= exp(i sum_(k=1)^n m_k t_k - 1/2 sum_(k=1)^n sigma_k^2 t_k^2) \
          &= product_(k=1)^n exp(i m_k t_k - 1/2 sigma_k^2 t_k^2)
          = product_(k=1)^n phi_(X(t_k)) (t_k). $
        由特征函数唯一性定理知 $X(t_1), dots.c, X(t_n)$ 相互独立。
    ]
]
+ #[
    *线性组合判别*：${X(t)}$ 为高斯过程 $iff$ 其任意有限多个随机变量的任意实线性组合为一维高斯（正态）随机变量。

    #proof()[
        任取 $t_1, dots.c, t_n in T$，记 $bold(X) = (X(t_1), dots.c, X(t_n))^T$。

        必要性：对任意 $bold(a) in RR^n$，一维变量 $bold(a)^T bold(X)$ 是高斯向量 $bold(X)$ 的线性变换，由引理知其服从一维高斯分布 $N(bold(a)^T bold(m), bold(a)^T Sigma bold(a))$。

        充分性：假设对任意 $bold(a) in RR^n$，$bold(a)^T bold(X)$ 服从一维高斯分布。特别地，取 $bold(a)$ 为标准基向量知每个 $X(t_k)$ 为一维高斯变量，故具有有限二阶矩，从而存在均值向量 $bold(m) = E[bold(X)]$ 与半正定协方差矩阵 $Sigma = cov(bold(X))$。对任意 $bold(t) in RR^n$，一维高斯变量 $Y = bold(t)^T bold(X)$ 满足 $E[Y] = bold(t)^T bold(m)$ 与 $D[Y] = bold(t)^T Sigma bold(t)$，于是
        $ phi_(bold(X)) (bold(t))
          = E[exp(i bold(t)^T bold(X))]
          = phi_Y (1)
          = exp(i bold(t)^T bold(m) - 1/2 bold(t)^T Sigma bold(t)). $
        因此 $bold(X) tilde N(bold(m), Sigma)$，即 ${X(t)}$ 为高斯过程。
    ]
]

#example()[
    设 $X(t) = U cos omega_0 t + V sin omega_0 t$（$t geq 0$），其中 $U, V$ 独立且均服从 $N(0, sigma^2)$。对任意 $a_1, dots.c, a_n$ 与 $t_1, dots.c, t_n$，
    $ sum_(k=1)^n a_k X(t_k)
      &= (sum_(k=1)^n a_k cos omega_0 t_k) U \
      &quad + (sum_(k=1)^n a_k sin omega_0 t_k) V $
    是两独立正态变量的线性组合，仍为正态变量，故 ${X(t)}$ 为高斯过程。其 $mu_X (t) = 0$，$C_X (t_1, t_2) = sigma^2 cos omega_0 (t_1 - t_2)$。
]

== 维纳过程（布朗运动）

=== 定义与构造

==== 定义

是独立增量过程。

每个水分子对花粉的力独立同分布，由中心极限定理，合力服从正态分布。进一步地，认为位移也服从正态分布。

$ vec(W(1), W(2)) = mat(1, 0; 1, 1) vec(W(1) - W(0), W(2) - W(1)) $

一般定义：给定随机过程 ${W(t), t geq 0}$，若满足：
+ #[$W(0) = 0$；]
+ #[独立增量过程：对任意 $0 leq t_0 < t_1 < dots.c < t_n$，$W(t_1) - W(t_0), dots.c, W(t_n) - W(t_(n-1))$ 相互独立；]
+ #[平稳正态增量：对任意 $t > s geq 0$，$W(t) - W(s) tilde N(0, sigma^2 (t - s))$；]
+ #[轨道连续性（教材定义 3.2.1）：$P(W(t) "关于" t "连续") = 1$。]

当 $sigma = 1$ 时称为（一维）标准布朗运动（或标准维纳过程），常记为 ${B_t : t geq 0}$。

注：与泊松过程对比，二者均为从 $0$ 出发的独立平稳增量过程；区别在于泊松过程取离散整数值、轨道为右连续阶梯函数、增量为泊松分布；维纳过程取连续实数值、轨道几乎处处连续、增量为正态分布。

==== 正态过程与数字特征

维纳过程 ${W(t), t geq 0}$ 是高斯（正态）过程。

#proof()[
    任取 $0 leq t_1 < dots.c < t_n$ 与 $u_1, dots.c, u_n in RR$，利用 $W(t_k) = sum_(j=1)^k (W(t_j) - W(t_(j-1)))$ 并交换求和次序，可将 $sum_(k=1)^n u_k W(t_k)$ 写为独立正态增量 $W(t_j) - W(t_(j-1))$ 的线性组合，故仍服从正态分布。
]

其数字特征为：
- 均值函数：$mu_W (t) = E[W(t)] = 0$；
- 协方差函数与自相关函数：$C_W (s, t) = R_W (s, t) = sigma^2 min{s, t}$（由独立增量过程性质直接得到）。

对 $0 < t_1 < dots.c < t_n$，标准布朗运动 $(B_(t_1), dots.c, B_(t_n))$ 的联合密度为
$ p_(t_1, dots.c, t_n) (x_1, dots.c, x_n) = product_(k=1)^n p_(t_k - t_(k-1)) (x_(k-1), x_k), $
其中 $t_0 = 0, x_0 = 0$，转移密度 $p_t (x, y) = 1 / sqrt(2 pi t) exp(-(y - x)^2 / (2 t))$。

==== 变换不变性

若 ${W(t), t geq 0}$ 是标准维纳过程（$sigma = 1$），则下列变换得到的新过程仍为标准维纳过程：
+ #[缩放不变性：对任意 $c > 0$，$W_1 (t) = c W(t / c^2)$（$t geq 0$）；]
+ #[时间反演：$W_2 (t) = cases(t W(1/t) & t > 0, 0 & t = 0)$；]
+ #[时间平移增量：对任意 $h > 0$，$W_3 (t) = W(t + h) - W(h)$（$t geq 0$）；]
+ #[对称性：$W_4 (t) = -W(t)$（$t geq 0$）。]

注：验证时只需说明新过程为均值 $0$、协方差函数为 $min{s, t}$ 且轨道几乎处处连续的高斯过程（并注意 $W_2$ 在 $t = 0$ 处的连续性）。

==== 莱维构造

用于证明标准布朗运动的存在性（在 $[0, 1]$ 上构造，再拼接到 $[0, oo)$）。核心引理：若 $X, tilde(X)$ 独立同分布于 $N(0, sigma^2)$，则
$ Y := 1/2 (X + tilde(X)), quad Z := 1/2 (X - tilde(X)) $
独立同分布于 $N(0, sigma^2 / 2)$，且 $X = Y + Z$。

构造步骤：
+ #[令 $B_0 = 0$，取 $B_1 = xi_(0, 1) tilde N(0, 1)$。]
+ #[利用上述引理不断将区间二等分，递归地将第 $n$ 层的增量 $xi_(n, i) = B_(i/2^n) - B_((i-1)/2^n) tilde N(0, 2^(-n))$ 分解为第 $n+1$ 层的两个独立同分布增量 $xi_(n+1, 2i-1), xi_(n+1, 2i) tilde N(0, 2^(-(n+1)))$，并定义所有二进分点上的值 $B_(i/2^n)$。]
+ #[用分段线性函数插值得到连续函数列 ${B^((n))_t : 0 leq t leq 1}$，可证其以概率 $1$ 一致收敛到一条连续轨道 ${B_t : 0 leq t leq 1}$，且满足独立正态增量性。]

=== 轨道性质

==== 首达时与强马氏性

对任意 $a in RR$，定义标准布朗运动首次到达 $a$ 的时刻（首达时）为
$ tau_a := inf{t geq 0 : B_t = a}. $
（类似地，对任意 $r geq 0$，可定义时刻 $r$ 之后首达 $a$ 的时刻 $tau_a^((r)) := inf{t geq r : B_t = a}$。）

- *强马氏性*（定理 3.4.1）：设 $tau$ 为首达时（如 $tau_a$ 或 $tau_a^((r))$），令 $hat(B)_t = B_(tau + t) - B_tau$，则在已知 ${tau < oo}$ 条件下，${hat(B)_t : t geq 0}$ 是标准布朗运动，且与 $tau$ 相互独立。

  #proof()[
      首先注意到由轨道连续性，对任意 $s geq 0$，
      $ {tau_a leq s}
        = {inf_(q in QQ inter [0, s]) |B_q - a| = 0}
        in sigma(B_u : 0 leq u leq s), $
      故 $tau$ 为停时（$tau_a^((r))$ 同理）。作二进离散逼近：在 ${(k-1)/2^n leq tau < k/2^n}$（$k geq 1$）上定义 $tau_n := k/2^n$，在 ${tau = oo}$ 上令 $tau_n = oo$。于是 $tau_n$ 仅取可数个值，$tau_n arrow.b tau$，且每个事件 ${tau_n = k/2^n}$ 仅依赖时刻 $k/2^n$ 之前的轨道。

      任取 $0 < t_1 < dots.c < t_m$，任意有界连续函数 $f: RR^m to RR$，以及任意事件 $A = {tau leq u}$（$u geq 0$，满足 $A subset {tau < oo}$）。记 $A_(n, k) := A inter {tau_n = k/2^n}$，其仍仅依赖时刻 $k/2^n$ 之前的轨道。由独立平稳增量性，在固定时刻 $k/2^n$ 之后，增量向量 $(B_(k/2^n + t_1) - B_(k/2^n), dots.c, B_(k/2^n + t_m) - B_(k/2^n))$ 与 $A_(n, k)$ 独立，且与 $(B_(t_1), dots.c, B_(t_m))$ 同分布。对 $k geq 1$ 求和得
      $ &quad E[f(B_(tau_n + t_1) - B_(tau_n), dots.c, B_(tau_n + t_m) - B_(tau_n)) bold(1)_A] \
        &= sum_(k=1)^oo E[f(B_(k/2^n + t_1) - B_(k/2^n), dots.c, B_(k/2^n + t_m) - B_(k/2^n)) bold(1)_(A_(n, k))] \
        &= sum_(k=1)^oo E[f(B_(t_1), dots.c, B_(t_m))] P(A_(n, k)) \
        &= E[f(B_(t_1), dots.c, B_(t_m))] P(A). $
      在 ${tau < oo}$ 上，因 $tau_n arrow.b tau$ 且布朗轨道几乎处处连续，有 $B_(tau_n + t_j) - B_(tau_n) to B_(tau + t_j) - B_tau = hat(B)_(t_j)$（a.s.）。由 $f$ 的有界连续性及控制收敛定理，令 $n to oo$ 得
      $ E[f(hat(B)_(t_1), dots.c, hat(B)_(t_m)) bold(1)_A]
        = E[f(B_(t_1), dots.c, B_(t_m))] P(A). $
      （上述等式对 $A = {tau < oo}$ 同样成立，只需令 $u to oo$。）由此可见：在条件 $P(dot | tau < oo)$ 下，${hat(B)_t}$ 的全部有限维分布与 ${B_t}$ 相同，且轨道几乎处处连续，故为标准布朗运动；同时它与 ${tau leq u}$（任意 $u geq 0$）相互独立，即与 $tau$ 相互独立。
  ]

- *反射原理*（推论 3.4.2）：对任意 $a > 0$，
  $ P_0 (tau_a < t, B_t > a) = P_0 (tau_a < t, B_t < a). $

  #proof()[
      令 $hat(B)_s := B_(tau_a + s) - B_(tau_a) = B_(tau_a + s) - a$（$s geq 0$）。在 ${tau_a < t}$ 上有 $tau_a < oo$ 及 $B_t - a = hat(B)_(t - tau_a)$。由强马氏性，在 ${tau_a < oo}$ 条件下 ${hat(B)_s}$ 为标准布朗运动且与 $tau_a$ 独立。利用正态分布关于 $0$ 的对称性，对任意 $u in [0, t)$ 均有 $P(hat(B)_(t - u) > 0) = P(hat(B)_(t - u) < 0) = 1/2$。按 $tau_a$ 取条件（或用全概率公式/积分），得
      $ P_0 (tau_a < t, B_t > a)
        &= P_0 (tau_a < t, hat(B)_(t - tau_a) > 0) \
        &= 1/2 P_0 (tau_a < t) \
        &= P_0 (tau_a < t, hat(B)_(t - tau_a) < 0)
        = P_0 (tau_a < t, B_t < a). $
  ]

- *首达时分布*（命题 3.4.3）：对任意 $a > 0$，$P_0 (tau_a leq t) = 2 P_0 (B_t > a)$，其概率密度函数为
  $ p(t) = cases(a / sqrt(2 pi t^3) exp(-a^2 / (2 t)) & t > 0, 0 & "其他") $
  特别地，$P_0 (tau_a < oo) = 1$（常返），但 $E[tau_a] = oo$（零常返）。

  #proof()[
      因 $P_0 (B_t = a) = 0$，结合反射原理得
      $ P_0 (tau_a < t)
        &= P_0 (tau_a < t, B_t > a) + P_0 (tau_a < t, B_t < a) \
        &= 2 P_0 (tau_a < t, B_t > a). $
      又因 $B_0 = 0 < a$ 且轨道连续，由介值定理有 ${B_t > a} subset {tau_a < t}$，且 $B_t / sqrt(t) =^d B_1 tilde N(0, 1)$，于是
      $ P_0 (tau_a < t) = 2 P_0 (B_t > a) = 2 P_0 (B_1 > a / sqrt(t)). $
      令 $t to oo$，得 $P_0 (tau_a < oo) = 2 P_0 (B_1 > 0) = 1$。再对 $s to t^+$ 取极限得分布函数
      $ P_0 (tau_a leq t)
        = lim_(s -> t^+) P_0 (tau_a < s)
        = 2 P_0 (B_1 > a / sqrt(t))
        = 2 (1 - Phi(a / sqrt(t))). $
      对 $t > 0$ 求导得密度函数：
      $ p(t)
        &= dif / (dif t) [2 (1 - Phi(a / sqrt(t)))]
        = -2 phi(a / sqrt(t)) dot (-a / (2 sqrt(t^3))) \
        &= a / sqrt(2 pi t^3) exp(-a^2 / (2 t)). $
      最后，因当 $t to oo$ 时 $exp(-a^2 / (2 t)) to 1$ 且 $integral_1^oo t^(-1/2) dif t = oo$，有
      $ E[tau_a]
        = a / sqrt(2 pi) integral_0^oo t^(-1/2) exp(-a^2 / (2 t)) dif t
        = oo. $
  ]

- *首达时过程*（例 3.4.5–3.4.6）：将 $a geq 0$ 视为时间参数，${tau_a : a geq 0}$ 为独立平稳增量过程，满足尺度关系 $tau_(a c) =^d c^2 tau_a$（$c > 0$），且其拉普拉斯变换为
  $ f(lambda, a) := E[e^(-lambda tau_a)] = e^(beta sqrt(lambda) a) quad (lambda > 0, space beta < 0), $
  其中具体常数 $beta = -sqrt(2)$。

  #proof()[
      对任意 $a, b > 0$，因轨道连续，由 $B_0 = 0$ 出发到达 $a + b$ 必先经过 $a$，故 $tau_(a+b) - tau_a$ 恰好是新布朗运动 $hat(B)_t := B_(tau_a + t) - B_(tau_a)$ 首次到达 $b$ 的时刻。由强马氏性，$tau_(a+b) - tau_a$ 与 $tau_a$ 相互独立且与 $tau_b$ 同分布（多段增量同理），故 ${tau_a : a geq 0}$ 是独立平稳增量过程。

      对尺度变换，取 $c > 0$，令 $X_t := B_(c^2 t) / c$，则 ${X_t}$ 仍是标准布朗运动，其首达 $a$ 的时刻满足
      $ hat(tau)_a
        = inf{t : B_(c^2 t) = a c}
        = 1 / c^2 inf{s : B_s = a c}
        = 1 / c^2 tau_(a c), $
      从而 $tau_(a c) =^d c^2 tau_a$。

      对拉普拉斯变换，固定 $lambda > 0$，由独立平稳增量性：
      $ f(lambda, a + b)
        &= E[e^(-lambda tau_a) e^(-lambda (tau_(a+b) - tau_a))] \
        &= E[e^(-lambda tau_a)] E[e^(-lambda tau_b)]
        = f(lambda, a) f(lambda, b). $
      又因 $a mapsto tau_a$ 单调递增，故 $ln f(lambda, a)$ 关于 $a$ 单调递减且可加，必为线性函数 $ln f(lambda, a) = beta(lambda) a$，其中 $beta(lambda) = ln f(lambda, 1) < 0$。再由 $tau_a =^d a^2 tau_1$ 得
      $ f(a^2 lambda, 1) = E[e^(-lambda a^2 tau_1)] = E[e^(-lambda tau_a)] = f(lambda, a)
        imply beta(a^2 lambda) = beta(lambda) a. $
      取 $lambda = 1$ 并把 $a^2$ 记为 $lambda$，得 $beta(lambda) = beta(1) sqrt(lambda)$。记 $beta := beta(1) < 0$ 即得 $f(lambda, a) = e^(beta sqrt(lambda) a)$。（直接积分首达时密度或由鞅 $e^(sqrt(2 lambda) B_t - lambda t)$ 可得 $beta = -sqrt(2)$。）
  ]

==== 局部性质与不可微性

- *任意区间内非单调*（命题 3.4.10）：以概率 $1$，布朗运动轨道在任意非空开区间 $(a, b)$ 上都不是单调的。

  #proof()[
      对任意 $0 < r < s$，记事件 $A_(r, s) := {B_t "在" [r, s] "上单调"}$。对任意正整数 $n$，将 $[r, s]$ 作 $n$ 等分，记 $r_(n, m) = r + m(s - r)/n$（$m = 0, 1, dots.c, n$）。则 $n$ 个增量 $B_(r_(n, m)) - B_(r_(n, m-1))$ 独立同分布于 $N(0, (s - r)/n)$。若 $A_(r, s)$ 发生，则这 $n$ 个增量必须全部 $geq 0$ 或全部 $leq 0$，于是
      $ P_0 (A_(r, s))
        &leq P_0 (B_(r_(n, m)) - B_(r_(n, m-1)) geq 0, space forall m) \
        &quad + P_0 (B_(r_(n, m)) - B_(r_(n, m-1)) leq 0, space forall m) \
        &= 2 dot 2^(-n). $
      由 $n$ 的任意性得 $P_0 (A_(r, s)) = 0$。对任意开区间 $(a, b)$（$a < b$），总存在有理数 $r, s in QQ$ 满足 $a < r < s < b$，若 $B_t$ 在 $(a, b)$ 上单调则必在 $[r, s]$ 上单调，故由可数次可加性：
      $ &quad P_0 (exists a < b, space B_t "在" (a, b) "上单调") \
        &leq P_0 (union.big_(r, s in QQ, space 0 < r < s) A_(r, s)) \
        &leq sum_(r, s in QQ, space 0 < r < s) P_0 (A_(r, s))
        = 0. $
  ]

- *处处不可微*（命题 3.4.11）：布朗运动的轨道以概率 $1$ 处处不可微。

  #proof()[
      对整数 $N geq 0$，记事件
      $ A_N := {exists t_0 in [N, N + 1], space lim_(t in [N, N+1], space t -> t_0) (B_t - B_(t_0)) / (t - t_0) "存在"}. $
      由平稳增量性知 $P_0 (A_N) = P_0 (A_0)$，又 ${exists t_0 geq 0 "处可微"} subset union.big_(N=0)^oo A_N$，故只需证明 $P_0 (A_0) = 0$。

      若 $A_0$ 发生且 $t_0 in [0, 1]$ 为可微点，则存在正整数 $M$ 及充分小的 $delta > 0$，使得
      $ |B_t - B_(t_0)| leq M |t - t_0|, quad forall t in [0, 1] inter [t_0 - delta, t_0 + delta]. $
      取整数 $N_0 geq 8$ 使得 $4 / N_0 < delta$。对任意 $n geq N_0$，由于 $4 / n leq 1/2$，必存在 $0 leq k leq n - 3$ 使得 $(k + i)/n in [0, 1] inter [t_0 - delta, t_0 + delta]$（$i = 0, 1, 2, 3$）：若 $t_0 leq 1/2$ 可取 $k = ceil(n t_0)$，若 $t_0 > 1/2$ 可取 $k = floor(n t_0) - 3$。于是对 $i = 0, 1, 2, 3$ 有 $|B_((k+i)/n) - B_(t_0)| leq 4 M / n$，由三角不等式得
      $ |B_((k+i)/n) - B_((k+i-1)/n)| leq 8 M / n, quad i = 1, 2, 3. $
      记该事件为 $A_(M, n, k)$，则有包含关系
      $ A_0 subset union.big_(M=1)^oo union.big_(N_0=8)^oo inter.big_(n=N_0)^oo union.big_(k=0)^(n-3) A_(M, n, k). $
      固定 $M, n, k$，三个增量 $B_((k+i)/n) - B_((k+i-1)/n)$（$i = 1, 2, 3$）相互独立且均与 $B_1 / sqrt(n)$ 同分布。由于
      $ P_0 (1 / sqrt(n) |B_1| leq (8 M) / n)
        = integral_(-8M / sqrt(n))^(8M / sqrt(n)) 1 / sqrt(2 pi) e^(-x^2 / 2) dif x
        leq 16 M / sqrt(2 pi n)
        leq 8 M / sqrt(n), $
      得 $P_0 (A_(M, n, k)) leq (8 M / sqrt(n))^3$。因此对任意固定的 $M, N_0$ 及任意 $n geq N_0$，
      $ P_0 (inter.big_(m=N_0)^oo union.big_(k=0)^(m-3) A_(M, m, k))
        leq sum_(k=0)^(n-3) P_0 (A_(M, n, k))
        leq n (8 M / sqrt(n))^3
        = 512 M^3 / sqrt(n) arrow.r^(n -> oo) 0. $
      对可数个 $M, N_0$ 取并，即得 $P_0 (A_0) = 0$。
  ]

==== 反正弦律

令 $L_t := sup{s in [0, t] : B_s = 0}$ 表示 $[0, t]$ 内布朗运动最后一次经过零点的时刻。对任意 $t geq s geq 0$，
$ P_0 (L_t leq s) = 2 / pi arcsin sqrt(s / t), $
其概率密度函数为
$ p(s) = cases(1 / (pi sqrt(s(t - s))) & s in (0, t), 0 & "其他") $
含义：布朗运动在 $[0, t]$ 内的最后零点反而更容易落在靠近端点 $0$ 或 $t$ 的位置，而非中间。

#proof()[（命题 3.4.14）
    仅需考虑 $s in (0, t)$（端点处由连续性/极限即得）。因 $P_0 (B_s = 0) = 0$，以下默认 $B_s != 0$。事件 ${L_t leq s}$ 即轨道在 $[s, t]$ 中没有零点，等价于时刻 $s$ 之后的第一个零点大于 $t$。令 $tilde(B)_u := B_(u + s) - B_s$（$u geq 0$），则 ${tilde(B)_u}$ 是标准布朗运动且与 $B_s$ 相互独立；记
    $ tau := inf{u geq 0 : B_(u + s) = 0} = inf{u geq 0 : tilde(B)_u = -B_s}, $
    则 $P_0 (L_t leq s) = P_0 (tau > t - s)$。

    给定 $B_s = x != 0$，$tau$ 即 ${tilde(B)_u}$ 首达 $-x$ 的时刻 $tilde(tau)_(-x)$。由对称性及首达时分布命题 3.4.3：
    $ P_0 (tilde(tau)_(-x) > t - s)
      &= 1 - P_0 (tilde(tau)_(|x|) leq t - s) \
      &= 1 - 2 P_0 (tilde(B)_(t - s) > |x|)
      = P_0 (|tilde(B)_(t - s)| leq |x|). $
    由 $B_s$ 与 ${tilde(B)_u}$ 独立，对 $B_s$ 的密度积分得
    $ P_0 (L_t leq s)
      = integral_(-oo)^oo p_s (0, x) P_0 (|tilde(B)_(t - s)| leq |x|) dif x
      = P_0 (|tilde(B)_(t - s)| leq |B_s|). $
    作标准化：$W := B_s / sqrt(s)$，$Z := tilde(B)_(t - s) / sqrt(t - s)$，则 $W, Z$ 独立同分布于 $N(0, 1)$。改用极坐标 $W = R cos U$，$Z = R sin U$（$R > 0, U in (-pi, pi)$），由二维标准正态分布的旋转不变性知 $U tilde U(-pi, pi)$。于是
    $ P_0 (L_t leq s)
      &= P(sqrt(t - s) |Z| leq sqrt(s) |W|)
      = P(|tan U| leq sqrt(s / (t - s))) \
      &= P(|U| leq arcsin sqrt(s / t))
         + P(|U| geq pi - arcsin sqrt(s / t)) \
      &= 4 dot 1 / (2 pi) arcsin sqrt(s / t)
      = 2 / pi arcsin sqrt(s / t). $
    最后对 $s in (0, t)$ 求导得密度函数：
    $ p(s)
      &= 2 / pi dot 1 / sqrt(1 - s / t) dot dif / (dif s) (sqrt(s / t)) \
      &= 2 / pi sqrt(t / (t - s)) dot 1 / (2 sqrt(s t))
      = 1 / (pi sqrt(s(t - s))). $
]

= 随机分析

动机与几何视角：经典微积分研究确定性函数，而随机过程对每个样本点 $omega$ 是一条时间轨道。实际问题中往往难以刻画每条样本轨道的逐点行为，却能掌握一、二阶矩信息（均值与相关函数）。因此我们将极限、连续、求导、积分放在*均方收敛*（$L^2$ 收敛）意义下建立，把随机过程的分析运算转化为均值函数 $mu_X (t)$ 与自相关函数 $R_X (s, t)$ 上的经典分析。

为统一处理实随机变量与复随机变量，记定义在同一概率空间 $(Omega, scr(F), P)$ 上的全体二阶矩随机变量集合为
$ H := {X : E[ abs(X)^2 ] < +oo}. $
在 $H$ 上定义内积、范数与距离（将几乎处处相等的随机变量视为同一元素）：
$ chevron.l X, Y chevron.r := E[X overline(Y)], quad
  norm(X)_2 := sqrt(E[ abs(X)^2 ]), quad
  d(X, Y) := norm(X - Y)_2 = sqrt(E[ abs(X - Y)^2 ]). $
（实随机变量情形下 $overline(Y) = Y$，内积退化为 $E[X Y]$。）$H = L^2 (Omega, scr(F), P)$ 是一个完备内积空间（希尔伯特空间）。下文几乎所有证明都归结为两个基本几何不等式：
- *柯西–施瓦兹不等式*：$|chevron.l X, Y chevron.r| = abs(E[X overline(Y)]) leq norm(X)_2 norm(Y)_2$；
- *三角不等式（闵可夫斯基不等式）*：$norm(X + Y)_2 leq norm(X)_2 + norm(Y)_2$。

在此视角下，一个二阶矩随机过程 ${X(t), t in T}$ 可直观地看作希尔伯特空间 $H$ 中的一条*向量值曲线* $t mapsto X(t)$。

== 均方收敛

=== 定义

设 $X_n, X in H$（$n = 1, 2, dots.c$）。若
$ lim_(n -> oo) E[ abs(X_n - X)^2 ] = 0 quad ("即" lim_(n -> oo) norm(X_n - X)_2 = 0), $
则称随机序列 ${X_n}$ *均方收敛*于 $X$，或称 $X$ 是 ${X_n}$ 的均方极限，记作
$ limm_(n -> oo) X_n = X quad "或" quad X_n arrow.r^(L^2) X, $
其中 `l.i.m.` 为 limit in mean 的缩写。

几何直观：${X_n}$ 在 $H$ 中按欧氏（$L^2$）距离逼近 $X$。由切比雪夫不等式 $P(abs(X_n - X) geq epsilon) leq (E[ abs(X_n - X)^2 ]) / (epsilon^2)$ 知，均方收敛强于依概率收敛（$X_n arrow.r^(L^2) X imply X_n arrow.r^P X$）。

=== 均方极限的性质

设 $X_n, Y_n in H$（$n = 1, 2, dots.c$），$alpha, beta$ 为常数（实或复）：
+ #[
    *封闭性*（引理 8.4.1(1)）：若 $X_n in H$ 且 $limm_(n -> oo) X_n = X$，则 $X in H$（即 $H$ 对均方极限封闭）。

    #proof()[
        由三角不等式及柯西–施瓦兹不等式，对任意 $n$ 有
        $ E[ abs(X)^2 ]
          &= E[ abs(X - X_n + X_n)^2 ] \
          &leq E[ abs(X - X_n)^2 ] + 2 E[ abs(X_n) abs(X - X_n) ] + E[ abs(X_n)^2 ] \
          &leq (sqrt(E[ abs(X - X_n)^2 ]) + sqrt(E[ abs(X_n)^2 ]))^2. $
        因 $lim_(n -> oo) E[ abs(X - X_n)^2 ] = 0$，取充分大的 $n$ 即可保证右端有限，故 $E[ abs(X)^2 ] < +oo$，即 $X in H$。
    ]
]
+ #[
    *唯一性（均方意义下）*：若 $limm_(n -> oo) X_n = X$ 且 $limm_(n -> oo) X_n = Y$，则 $E[ abs(X - Y)^2 ] = 0$（即 $X = Y$ a.s.）。

    #proof()[
        由三角不等式，
        $ norm(X - Y)_2 = norm((X - X_n) + (X_n - Y))_2 leq norm(X - X_n)_2 + norm(X_n - Y)_2 arrow.r^(n -> oo) 0. $
        由于 $norm(X - Y)_2$ 不依赖 $n$ 且非负，必有 $norm(X - Y)_2 = 0$，即 $E[ abs(X - Y)^2 ] = 0$。
    ]
]
+ #[
    *线性性*：若 $limm_(n -> oo) X_n = X$ 且 $limm_(n -> oo) Y_n = Y$，则 $limm_(n -> oo) (alpha X_n + beta Y_n) = alpha X + beta Y$。

    #proof()[
        由三角不等式与范数齐次性，
        $ norm((alpha X_n + beta Y_n) - (alpha X + beta Y))_2
          &= norm(alpha (X_n - X) + beta (Y_n - Y))_2 \
          &leq abs(alpha) norm(X_n - X)_2 + abs(beta) norm(Y_n - Y)_2
          arrow.r^(n -> oo) 0. $
        平方即得 $lim_(n -> oo) E[ abs((alpha X_n + beta Y_n) - (alpha X + beta Y))^2 ] = 0$。
    ]
]

=== 与期望及内积的关系

设 $X_n, Y_m in H$，且 $limm_(n -> oo) X_n = X$，$limm_(m -> oo) Y_m = Y$，则：
+ #[
    *期望与均方极限可交换*（引理 8.4.1(2)）：$lim_(n -> oo) E[X_n] = E[X]$，即 $E[limm_(n -> oo) X_n] = lim_(n -> oo) E[X_n]$。
]
+ #[
    *二阶矩（范数）连续性*：$lim_(n -> oo) E[ abs(X_n)^2 ] = E[ abs(X)^2 ]$。
]
+ #[
    *内积联合连续性*（引理 8.4.2）：$lim_(n, m -> oo) E[X_n overline(Y)_m] = E[X overline(Y)]$（实情形即 $lim_(n, m -> oo) E[X_n Y_m] = E[X Y]$）。
]

几何解释：第 (1) 条即与常向量 $1 in H$ 作内积 $X mapsto chevron.l X, 1 chevron.r = E[X]$ 的连续性；第 (2) 条是范数 $X mapsto norm(X)_2$ 的连续性；第 (3) 条是内积 $(X, Y) mapsto chevron.l X, Y chevron.r$ 的联合连续性。

#proof()[
    *(1)* 由詹森/柯西–施瓦兹不等式（视 $E[X_n - X] = chevron.l X_n - X, 1 chevron.r$ 且 $norm(1)_2 = 1$）：
    $ abs(E[X_n] - E[X]) = abs(E[X_n - X]) leq E[ abs(X_n - X) ] leq sqrt(E[ abs(X_n - X)^2 ]) arrow.r^(n -> oo) 0. $

    *(2)* 由三角不等式得逆三角不等式 $abs(norm(X_n)_2 - norm(X)_2) leq norm(X_n - X)_2$，即
    $ abs(sqrt(E[ abs(X_n)^2 ]) - sqrt(E[ abs(X)^2 ])) leq sqrt(E[ abs(X_n - X)^2 ]) arrow.r^(n -> oo) 0. $
    两边平方极限相等，故 $lim_(n -> oo) E[ abs(X_n)^2 ] = E[ abs(X)^2 ]$。

    *(3)* 拆项并两次使用柯西–施瓦兹不等式：
    $ abs(E[X_n overline(Y)_m] - E[X overline(Y)])
      &= abs(E[X_n (overline(Y)_m - overline(Y)) + (X_n - X) overline(Y)]) \
      &leq E[ abs(X_n) abs(Y_m - Y) ] + E[ abs(X_n - X) abs(Y) ] \
      &leq norm(X_n)_2 norm(Y_m - Y)_2 + norm(X_n - X)_2 norm(Y)_2. $
    由 (2) 知 $norm(X_n)_2 to norm(X)_2 < +oo$，故序列 ${norm(X_n)_2}$ 有界。又 $norm(Y_m - Y)_2 to 0$、$norm(X_n - X)_2 to 0$ 且 $norm(Y)_2 < +oo$，从而当 $n, m -> oo$ 时右端趋于 $0$。
]

=== 均方收敛准则

动机：直接验证 $lim_(n -> oo) E[ abs(X_n - X)^2 ] = 0$ 需要事先知道极限随机变量 $X$；而下面的准则无需已知 $X$，仅依赖序列自身的二阶矩（即相关量 $E[X_n overline(X)_m]$）。

*定理（均方收敛准则）*：设 $X_n in H$（$n = 1, 2, dots.c$），则以下三个条件等价：
+ #[存在 $X in H$ 使得 $limm_(n -> oo) X_n = X$；]
+ #[*Loève（勒韦）准则*：存在常数 $C$ 使得 $lim_(n, m -> oo) E[X_n overline(X)_m] = C$；]
+ #[*柯西准则*：$lim_(n, m -> oo) E[ abs(X_n - X_m)^2 ] = 0$。]

#proof()[
    *(1) $imply$ (2)*：在引理 8.4.2 中取 $Y_m = X_m$、$Y = X$，立即得到
    $ lim_(n, m -> oo) E[X_n overline(X)_m] = E[X overline(X)] = E[ abs(X)^2 ] =: C in [0, +oo). $

    *(2) $imply$ (3)*：由条件知，特别地当 $n = m -> oo$ 时 $E[ abs(X_n)^2 ] = E[X_n overline(X)_n] to C$，故 $C$ 必为非负实数（$overline(C) = C$）。又 $E[X_m overline(X)_n] = overline(E[X_n overline(X)_m]) to overline(C) = C$。展开平方得
    $ E[ abs(X_n - X_m)^2 ]
      &= E[ abs(X_n)^2 ] - E[X_n overline(X)_m] - E[X_m overline(X)_n] + E[ abs(X_m)^2 ] \
      &to C - C - C + C = 0 quad (n, m -> oo). $

    *(3) $imply$ (1)*：这正是希尔伯特空间 $H = L^2 (Omega, scr(F), P)$ 的完备性（Riesz–Fischer 定理）。其构造思路为：由柯西条件可递归选取严格递增子列 ${X_(n_k)}$，使得对所有 $k geq 1$ 有 $norm(X_(n_(k+1)) - X_(n_k))_2 < 2^(-k)$。利用三角不等式与单调收敛定理得
    $ E[ sum_(k=1)^oo abs(X_(n_(k+1)) - X_(n_k)) ]
      = sum_(k=1)^oo E[ abs(X_(n_(k+1)) - X_(n_k)) ]
      leq sum_(k=1)^oo norm(X_(n_(k+1)) - X_(n_k))_2
      < sum_(k=1)^oo 2^(-k) = 1 < +oo, $
    故级数 $X_(n_1) + sum_(k=1)^oo (X_(n_(k+1)) - X_(n_k))$ 几乎处处绝对收敛，记其几乎处处极限为 $X$（在零测集上设为 $0$）。对任意 $epsilon > 0$，由柯西条件取 $N$ 使 $n, m geq N$ 时 $E[ abs(X_n - X_m)^2 ] < epsilon$。固定 $n geq N$，令 $k -> oo$（使 $n_k geq N$）并应用法图（Fatou）引理：
    $ E[ abs(X_n - X)^2 ]
      = E[ liminf_(k -> oo) abs(X_n - X_(n_k))^2 ]
      leq liminf_(k -> oo) E[ abs(X_n - X_(n_k))^2 ]
      leq epsilon. $
    因此 $limm_(n -> oo) X_n = X$，且由引理 8.4.1(1) 知 $X in H$。
]

== 均方连续

以下均假定所讨论的随机过程 ${X(t), t in T}$ 是实的或复的二阶矩过程，记均值函数 $mu_X (t) := E[X(t)]$，自相关函数 $R_X (s, t) := E[X(s) overline(X(t))]$（实过程为 $E[X(s) X(t)]$）。

=== 定义

设 ${X(t), t in T}$ 为二阶矩过程。若对某 $t_0 in T$ 有
$ limm_(h -> 0) X(t_0 + h) = X(t_0) quad ("即" lim_(h -> 0) E[ abs(X(t_0 + h) - X(t_0))^2 ] = 0), $
则称 ${X(t)}$ 在 $t_0$ 处*均方连续*；若在每一点 $t in T$ 处均方连续，则称 ${X(t)}$ 在 $T$ 上均方连续。几何上，这表示向量值曲线 $t mapsto X(t)$ 在 $H$ 中连续。

=== 与期望函数的关系

若 ${X(t), t in T}$ 在 $t$ 处均方连续，则其期望函数 $mu_X (t) = E[X(t)]$ 在 $t$ 处连续；若在 $T$ 上均方连续，则 $mu_X (t)$ 在 $T$ 上连续。

#proof()[
    由引理 8.4.1(2)（或直接用柯西–施瓦兹不等式）：
    $ abs(mu_X (t + h) - mu_X (t))
      = abs(E[X(t + h) - X(t)])
      leq sqrt(E[ abs(X(t + h) - X(t))^2 ])
      arrow.r^(h -> 0) 0. $
]

=== 与自相关函数的关系

- *定理 8.4.1（均方连续准则）*：随机过程 ${X(t), t in T}$ 在 $t in T$ 处均方连续 $iff$ 其自相关函数 $R_X (s, t) = E[X(s) overline(X(t))]$ 在 $(t, t)$ 点连续。

  #proof()[
      *充分性*：设 $R_X (s, t)$ 在 $(t, t)$ 点连续。展开均方增量：
      $ &quad E[ abs(X(t + h) - X(t))^2 ] \
        &= E[ (X(t + h) - X(t)) overline((X(t + h) - X(t))) ] \
        &= R_X (t + h, t + h) - R_X (t, t + h) - R_X (t + h, t) + R_X (t, t). $
      当 $h -> 0$ 时，前三项分别收敛于 $R_X (t, t)$、$R_X (t, t)$、$R_X (t, t)$，故极限为 $0$，即 ${X(t)}$ 在 $t$ 处均方连续。

      *必要性*：设 ${X(t)}$ 在 $t$ 处均方连续，则 $limm_(h -> 0) X(t + h) = X(t)$ 且 $limm_(h' -> 0) X(t + h') = X(t)$。由引理 8.4.2（内积联合连续性）得
      $ lim_(h -> 0, space h' -> 0) R_X (t + h, t + h')
        = lim_(h -> 0, space h' -> 0) E[X(t + h) overline(X(t + h'))]
        = E[X(t) overline(X(t))]
        = R_X (t, t), $
      即 $R_X (s, t)$ 在 $(t, t)$ 点连续。
  ]

  几何解释：两点间距离平方 $norm(X(t+h) - X(t))_2^2$ 完全由内积核 $R_X$ 在对角点 $(t, t)$ 附近的值决定；而对角连续反过来又锁定了整个曲线的局部几何。

- *推论*：若 $R_X (s, t)$ 在一切对角点 $(t, t)$ 处连续，则在一切 $(s, t) in T times T$ 处连续。

  #proof()[
      由定理 8.4.1 知 ${X(t)}$ 在每一点均方连续。任取 $(s, t) in T times T$，有 $limm_(l -> 0) X(s + l) = X(s)$ 与 $limm_(h -> 0) X(t + h) = X(t)$。再由引理 8.4.2 得
      $ lim_(l -> 0, space h -> 0) R_X (s + l, t + h)
        = lim_(l -> 0, space h -> 0) E[X(s + l) overline(X(t + h))]
        = E[X(s) overline(X(t))]
        = R_X (s, t). $
  ]

#example()[（教材例 8.4.1：泊松过程的均方连续性）
    设 ${N(t), t geq 0}$ 是强度为 $lambda$ 的泊松过程，则 $mu_N (t) = lambda t$，$C_N (s, t) = lambda min{s, t}$，故
    $ R_N (s, t)
      = lambda min{s, t} + lambda^2 s t
      = lambda (s + t - abs(s - t)) / 2 + lambda^2 s t. $
    由于 $s + t$、$abs(s - t)$ 及 $s t$ 均为 $(s, t)$ 的连续函数，所以 $R_N (s, t)$ 在任意 $(t, t)$ 处连续，由定理 8.4.1 知 ${N(t)}$ 在 $[0, +oo)$ 上均方连续。

    *直观点评*：泊松过程的每条样本轨道都是阶梯函数，存在跳跃间断点，并非样本轨道连续。但在任一固定时刻 $t$，发生跳跃的概率为 $0$，且 $E[(N(t + h) - N(t))^2] = lambda abs(h) + lambda^2 h^2 to 0$（$h -> 0$），故它在平均意义（均方意义）下是连续的。这清楚地说明了*均方连续与样本轨道连续是不同的概念*。
]

== 均方导数

=== 定义

设 ${X(t), t in T}$ 为二阶矩过程。对 $t in T$，若存在随机变量 $X'(t) in H$ 使得
$ limm_(h -> 0) (X(t + h) - X(t)) / h = X'(t), $
即 $lim_(h -> 0) E[ abs((X(t + h) - X(t)) / h - X'(t))^2 ] = 0$，则称 ${X(t)}$ 在 $t$ 处*均方可导（均方可微）*，称 $X'(t)$ 为其在 $t$ 处的*均方导数*。若在每一点 $t in T$ 处均方可导，则称其在 $T$ 上均方可导，记作 $X'(t)$ 或 $(dif X(t)) / (dif t)$。

几何直观：$X'(t)$ 就是向量值曲线 $t mapsto X(t)$ 在希尔伯特空间 $H$ 中的切向量。

=== 均方导数的数字特征

*定理 8.4.3*：设 ${X(t), t in T}$ 的均值函数为 $mu_X (t)$，相关函数为 $R_X (s, t)$，在 $T$ 上的均方导数为 $X'(t)$，则：
+ #[$mu_(X') (t) = mu_X' (t)$（即求导与取期望可交换）；]
+ #[$R_(X' X) (s, t) = E[X'(s) overline(X(t))] = (partial R_X (s, t)) / (partial s)$，$R_(X X') (s, t) = E[X(s) overline(X'(t))] = (partial R_X (s, t)) / (partial t)$；]
+ #[$R_(X') (s, t) = E[X'(s) overline(X'(t))] = (partial^2 R_X (s, t)) / (partial s partial t)$。]

#proof()[
    *(1)* 由引理 8.4.1(2) 交换期望与均方极限：
    $ mu_(X') (t)
      = E[ limm_(h -> 0) (X(t + h) - X(t)) / h ]
      = lim_(h -> 0) (E[X(t + h)] - E[X(t)]) / h
      = mu_X' (t). $

    *(2)* 由引理 8.4.2 交换内积与均方极限：
    $ R_(X' X) (s, t)
      &= E[ (limm_(h -> 0) (X(s + h) - X(s)) / h) overline(X(t)) ] \
      &= lim_(h -> 0) (E[X(s + h) overline(X(t))] - E[X(s) overline(X(t))]) / h
      = lim_(h -> 0) (R_X (s + h, t) - R_X (s, t)) / h
      = (partial R_X (s, t)) / (partial s). $
    同理（对实参数 $h$ 有 $overline(h) = h$），
    $ R_(X X') (s, t)
      = lim_(h -> 0) (R_X (s, t + h) - R_X (s, t)) / h
      = (partial R_X (s, t)) / (partial t). $

    *(3)* 再利用第 (2) 式与引理 8.4.2：
    $ R_(X') (s, t)
      &= E[ X'(s) overline((limm_(h -> 0) (X(t + h) - X(t)) / h)) ] \
      &= lim_(h -> 0) 1 / h (E[X'(s) overline(X(t + h))] - E[X'(s) overline(X(t))]) \
      &= lim_(h -> 0) 1 / h ((partial R_X (s, t + h)) / (partial s) - (partial R_X (s, t)) / (partial s))
      = (partial^2 R_X (s, t)) / (partial s partial t). $
]

*推论（平稳过程的均方导数，教材习题 8 \#8）*：若宽平稳过程 ${X(t)}$（均值 $mu_X$，自相关函数 $R_X (tau)$，此处按 $R_X (t, s) = R_X (t - s)$ 记）在 $T$ 上均方可导，则 ${X'(t)}$ 也是宽平稳过程且与 ${X(t)}$ 联合平稳，满足：
$ mu_(X') = 0, quad
  R_(X' X) (tau) = (dif R_X (tau)) / (dif tau), quad
  R_(X X') (tau) = -(dif R_X (tau)) / (dif tau), quad
  R_(X') (tau) = -(dif^2 R_X (tau)) / (dif tau^2). $
（*约定提醒*：若改按 $R_(X Y) (tau) = E[X(t) overline(Y(t + tau))]$ 记互相关，则有 $R_(X X') (tau) = R_X' (tau)$、$R_(X' X) (tau) = -R_X' (tau)$，符号仅差一个取负，均来自 $dif / (dif t) (t - s) = 1$ 与 $dif / (dif s) (t - s) = -1$。）

#proof()[
    因 $mu_X$ 为常数，故 $mu_(X') (t) = mu_X' (t) = 0$。令 $tau = s - t$，则 $partial / (partial s) = dif / (dif tau)$、$partial / (partial t) = -dif / (dif tau)$。由定理 8.4.3 得
    $ R_(X' X) (s, t) &= (partial R_X (s - t)) / (partial s) = R_X' (s - t), \
      R_(X X') (s, t) &= (partial R_X (s - t)) / (partial t) = -R_X' (s - t), \
      R_(X') (s, t) &= (partial^2 R_X (s - t)) / (partial s partial t) = -R_X'' (s - t). $
    （若按 $R_X (t, t + tau) = R_X (tau)$ 定义，则 $E[X(t) overline(X'(t + tau))] = (dif R_X (tau)) / (dif tau)$。）以上均仅依赖于时间差 $tau$，故 ${X'(t)}$ 宽平稳且与 ${X(t)}$ 联合平稳。
]

*几何解释*：对实平稳过程，$R_X (tau)$ 是偶函数且在 $0$ 点可导，故 $R_X' (0) = 0$，从而 $E[X(t) X'(t)] = 0$，即*任意时刻 $X(t)$ 与其均方导数 $X'(t)$ 正交*。在 $H$ 中这非常直观：由于 $norm(X(t))_2 = sqrt(R_X (0))$ 为常数，曲线 $t mapsto X(t)$ 始终在以原点为球心的固定球面上运动，因此其切向量 $X'(t)$ 必定与径向向量 $X(t)$ 垂直！

=== 均方可导准则

*定理 8.4.4（均方可导准则）*：随机过程 ${X(t), t in T}$ 在 $t in T$ 处均方可导 $iff$ 双极限
$ lim_(h -> 0, space h' -> 0) (R_X (t + h, t + h') - R_X (t, t + h') - R_X (t + h, t) + R_X (t, t)) / (h h') $
存在。若存在，此极限即为 $E[ abs(X'(t))^2 ]$（也就是广义二阶混合偏导 $lr((partial^2 R_X (s, t)) / (partial s partial t) |)_(s=t)$）。

#proof()[
    对 $h != 0$ 定义差商随机变量 $Y_h := (X(t + h) - X(t)) / h in H$。直接计算内积：
    $ E[Y_h overline(Y_(h'))]
      &= 1 / (h h') E[ (X(t + h) - X(t)) overline((X(t + h') - X(t))) ] \
      &= (R_X (t + h, t + h') - R_X (t, t + h') - R_X (t + h, t) + R_X (t, t)) / (h h'). $
    由连续参数版本的 Loève 均方收敛准则知，$limm_(h -> 0) Y_h$ 存在 $iff lim_(h, h' -> 0) E[Y_h overline(Y_(h'))]$ 存在；且存在时极限值即为 $E[ abs(X'(t))^2 ]$。
]

*推论（平稳过程的均方可导准则）*：对于均方连续的实（或复）平稳过程，若 $R_X (tau)$ 在 $tau = 0$ 处存在二阶导数 $R_X'' (0)$，则其在任意 $t$ 处均方可导（且 $E[ abs(X'(t))^2 ] = -R_X'' (0)$）。特别地，对实平稳过程，由对称性与二阶差分极限知，在 $T$ 上均方可导 $iff R_X'' (0)$ 存在。

=== 典型例题

#example()[（教材例 8.4.2：维纳过程的均方不可微性与白噪声）
    设 ${W(t), t geq 0}$ 为维纳过程，$mu_W (t) = 0$，$R_W (s, t) = sigma^2 min{s, t}$。讨论其均方可微性。

    解：取 $h' = h > 0$ 并令 $h -> 0^+$，由 $t < t + h$ 得
    $ &quad (R_W (t + h, t + h) - R_W (t, t + h) - R_W (t + h, t) + R_W (t, t)) / (h^2) \
      &= (sigma^2 (t + h) - sigma^2 t - sigma^2 t + sigma^2 t) / (h^2)
      = (sigma^2) / h arrow.r^(h -> 0^+) +oo. $
    由定理 8.4.4 知，${W(t), t geq 0}$ 在任意 $t geq 0$ 处均*不是*均方可微的。

    *几何解释*：维纳过程增量满足 $norm(W(t + h) - W(t))_2 = sigma sqrt(abs(h))$，范数按 $sqrt(h)$ 而非 $h$ 缩放，因此差商长度 $norm((W(t+h)-W(t))/h)_2 = sigma / sqrt(abs(h)) to +oo$，曲线在每一点都没有有限长的切向量。

    *广义微分（白噪声）注记*：虽然维纳过程不具有普通意义下的均方导数，但形式地计算
    $ R_W (s, t) = cases(sigma^2 t\, quad &s > t, sigma^2 s\, quad &s leq t)
      imply (partial R_W (s, t)) / (partial s) = cases(0\, quad &s > t, sigma^2\, quad &s < t)
      = sigma^2 u(t - s), $
    其中 $u$ 为单位阶跃函数。在广义函数意义下再对 $t$ 求导得
    $ (partial^2 R_W (s, t)) / (partial s partial t) = sigma^2 delta(t - s). $
    因此工程与概率论中常把均值为 $0$、相关函数为 $sigma^2 delta(t - s)$ 的广义随机过程（即*理想白噪声*，见谱分析章）视作维纳过程的广义微分过程 ${W'(t), t geq 0}$。
]

#example()[（教材习题 8 \#7：平滑过程通过微分器）
    设随机过程 ${X(t)}$ 的均值函数为 $mu_X (t) = 5 sin t$，自相关函数为 $R_X (s, t) = 3 e^(-0.5 (s - t)^2)$，求其均方导数 $Y(t) = X'(t)$ 的均值函数与自相关函数。

    解：由于 $R_X (s, t)$ 无穷次光滑，由定理 8.4.4 知 $X(t)$ 处处均方可导。由定理 8.4.3：
    $ mu_Y (t) &= mu_X' (t) = 5 cos t, \
      (partial R_X (s, t)) / (partial s) &= -3 (s - t) e^(-0.5 (s - t)^2), \
      R_Y (s, t) &= (partial^2 R_X (s, t)) / (partial s partial t)
        = 3 [1 - (s - t)^2] e^(-0.5 (s - t)^2). $
    （注：若 $R_X$ 与 $mu_X$ 对应同一合法过程，须满足 $R_X (t, t) geq (mu_X (t))^2$；本题数据仅用于分别演示定理 8.4.3 的求导公式。）
]

== 均方积分

=== 定义与推广

设 ${X(t), t in T}$ 为二阶矩过程，$[a, b] subset T$，$f(t)$ 为 $[a, b]$ 上的确定性（实值或复值）函数。对 $[a, b]$ 的任意分割
$ Delta : a = t_0 < t_1 < dots.c < t_n = b, $
记 $Delta_k = t_k - t_(k-1)$，$|Delta| = max_(1 leq k leq n) Delta_k$，在 $[t_(k-1), t_k]$ 内任取点 $u_k$，构造黎曼和
$ I(Delta) := sum_(k=1)^n f(u_k) X(u_k) Delta_k in H. $
若存在与分割 $Delta$ 及选点 ${u_k}$ 无关的随机变量 $Y in H$，使得
$ limm_(|Delta| -> 0) I(Delta) = Y quad ("即" lim_(|Delta| -> 0) E[ abs(sum_(k=1)^n f(u_k) X(u_k) Delta_k - Y)^2 ] = 0), $
则称 $f(t) X(t)$ 在 $[a, b]$ 上*均方可积*，并称 $Y$ 为其在 $[a, b]$ 上的*均方积分*，记作
$ Y = integral_a^b f(t) X(t) dif t. $

*存在性判据（Loève 准则）*：由均方收敛准则可直接计算
$ E[I(Delta) overline(I(Delta'))]
  = sum_(k=1)^n sum_(j=1)^m f(u_k) overline(f(v_j)) R_X (u_k, v_j) Delta_k Delta'_j, $
故 $f(t) X(t)$ 在 $[a, b]$ 上均方可积 $iff$ 二重黎曼积分 $integral_a^b integral_a^b f(s) overline(f(t)) R_X (s, t) dif s dif t$ 存在。特别地，若 $f(t)$ 在 $[a, b]$ 上连续且 ${X(t)}$ 在 $[a, b]$ 上均方连续（由定理 8.4.1 知 $R_X (s, t)$ 在 $[a, b]^2$ 上连续），则 $f(t) X(t)$ 必均方可积。

推广：
+ #[$f(t)$ 可为复值函数（上述定义已按复模 $abs(dot)$ 统一给出）；]
+ #[$f(t)$ 可推广为二元核函数 $h(s, t)$，从而定义新的随机过程 $Y(t) = integral_a^b X(s) h(s, t) dif s$（线性滤波器的数学原型）；]
+ #[积分区间可推广为半无穷或全无穷区间，如 $integral_a^(+oo) f(t) X(t) dif t := limm_(b -> +oo) integral_a^b f(t) X(t) dif t$。]

=== 与期望、相关函数的关系

*定理 8.4.5*：设 $f(t), g(t)$ 在 $[a, b]$ 上连续（实值或复值），${X(t)}$ 在 $[a, b]$ 上均方连续，则均方积分与数学期望/内积可交换次序：
+ #[$E[ integral_a^b f(t) X(t) dif t ] = integral_a^b f(t) mu_X (t) dif t$；]
+ #[
    $ E[ (integral_a^b f(s) X(s) dif s) overline((integral_a^b g(t) X(t) dif t)) ]
      = integral_a^b integral_a^b f(s) overline(g(t)) R_X (s, t) dif s dif t. $
]
（当 $f, g$ 与 $X$ 均为实值时，省去共轭线即可。）

#proof()[
    *(1)* 由均方积分定义知 $limm_(|Delta| -> 0) I(Delta) = integral_a^b f(t) X(t) dif t$。利用引理 8.4.1(2) 交换期望与均方极限：
    $ E[ integral_a^b f(t) X(t) dif t ]
      &= E[ limm_(|Delta| -> 0) sum_(k=1)^n f(u_k) X(u_k) Delta_k ] \
      &= lim_(|Delta| -> 0) sum_(k=1)^n f(u_k) E[X(u_k)] Delta_k \
      &= lim_(|Delta| -> 0) sum_(k=1)^n f(u_k) mu_X (u_k) Delta_k
      = integral_a^b f(t) mu_X (t) dif t, $
    最后一个等号由 $f(t)$ 与 $mu_X (t)$ 在 $[a, b]$ 上连续保证普通黎曼积分存在。

    *(2)* 记 $I := integral_a^b f(s) X(s) dif s$，$J := integral_a^b g(t) X(t) dif t$，并取对应的黎曼和
    $ I(Delta) = sum_(k=1)^n f(u_k) X(u_k) Delta s_k arrow.r^(L^2) I, quad
      J(Delta') = sum_(j=1)^m g(v_j) X(v_j) Delta t_j arrow.r^(L^2) J. $
    由引理 8.4.2（内积联合连续性），当 $|Delta|, |Delta'| -> 0$ 时：
    $ E[I overline(J)]
      &= lim_(|Delta|, space |Delta'| -> 0) E[ I(Delta) overline(J(Delta')) ] \
      &= lim_(|Delta|, space |Delta'| -> 0) sum_(k=1)^n sum_(j=1)^m f(u_k) overline(g(v_j)) E[X(u_k) overline(X(v_j))] Delta s_k Delta t_j \
      &= lim_(|Delta|, space |Delta'| -> 0) sum_(k=1)^n sum_(j=1)^m f(u_k) overline(g(v_j)) R_X (u_k, v_j) Delta s_k Delta t_j \
      &= integral_a^b integral_a^b f(s) overline(g(t)) R_X (s, t) dif s dif t. $
    最后一个等号由 $f(s) overline(g(t)) R_X (s, t)$ 在 $[a, b]^2$ 上连续保证二重黎曼积分存在。
]

= 平稳过程

== 定义

*动机*：刻画一般随机过程最完整的信息是其全部有限维分布，但在实际与理论问题中，有限维分布通常极难求出。工程与物理中最常见的稳态随机现象（如热噪声、稳态振动、稳态信号）满足“统计规律不随时间原点平移而改变”的特征，因此退而抓住最关键的一、二阶矩数字特征：
- 均值函数：$mu_X (t) = E[X(t)]$；
- 自相关函数：$R_X (s, t) = E[X(s) X(t)]$，以及协方差函数 $cov_X (s, t) = R_X (s, t) - mu_X (s) mu_X (t)$。

*几何直观*：在希尔伯特空间 $H = L^2 (Omega, scr(F), P)$ 中，宽平稳过程的曲线 $t mapsto X(t)$ 始终停留在以原点为球心、半径为 $sqrt(R_X (0))$ 的固定球面上；时间平移算子 $U_tau : X(t) mapsto X(t + tau)$ 保持长度与内积不变（$chevron.l X(t + tau), X(s + tau) chevron.r = chevron.l X(t), X(s) chevron.r = R_X (t - s)$），因而是曲线所在线性张成子空间上的*等距（酉）变换*。

=== 严平稳过程

*定义 8.1.1*：设随机过程 ${X(t), t in T}$。若对任意正整数 $n$、任意 $t_1, dots.c, t_n in T$ 及任意平移量 $h$（满足 $t_1 + h, dots.c, t_n + h in T$），随机向量 $(X(t_1), dots.c, X(t_n))$ 与 $(X(t_1 + h), dots.c, X(t_n + h))$ 具有相同的联合分布函数（即全部有限维分布不随时间平移而改变），则称 ${X(t)}$ 为*严（强、狭义）平稳过程*。

典型例子（教材 p. 192）：
+ #[*泊松增量过程*：设 ${N(t), t geq 0}$ 为强度 $lambda$ 的泊松过程，固定 $l > 0$，令 $X(t) := N(t + l) - N(t)$（$t geq 0$），表示区间 $[t, t + l]$ 内的到达次数。因泊松过程具有平稳独立增量性（从任意时刻 $s$ 重新计时的过程仍为同强度泊松过程），故 ${X(t)}$ 是严平稳过程。]
+ #[*随机电报信号*：设 ${N(t), t geq 0}$ 为泊松过程，$X_0$ 与其独立且 $P(X_0 = 1) = P(X_0 = -1) = 1 / 2$，令 $X(t) := X_0 (-1)^(N(t))$（$t geq 0$）。在任一时刻 $t$，无论 $N(t)$ 取何值，$X(t)$ 都等可能取 $plus.minus 1$，且泊松过程在任意时刻后的增量仍为同分布泊松过程，故 ${X(t)}$ 是严平稳过程。]

*定理 8.1.1*：若严平稳过程 ${X(t), t in T}$ 又是二阶矩过程（即 $forall t in T, space E[X^2 (t)] < +oo$），则：
+ #[$mu_X (t) = E[X(t)]$ 为常值函数（记作 $mu_X$）；]
+ #[$R_X (t, t + tau) = E[X(t) X(t + tau)]$ 仅依赖于时间差 $tau$，与 $t$ 无关。]

#proof()[
    *(1)* 对任意 $s, t in T$，在严平稳定义中取 $n = 1$、$h = t - s$，知 $X(s)$ 与 $X(t)$ 同分布，故 $E[X(s)] = E[X(t)]$，即 $mu_X (t)$ 为常数。

    *(2)* 对任意 $t_1, t_2$ 及 $tau$（满足 $t_1, t_1 + tau, t_2, t_2 + tau in T$），取 $n = 2$、$h = t_2 - t_1$，知 $(X(t_1), X(t_1 + tau))$ 与 $(X(t_2), X(t_2 + tau))$ 同分布，因此
    $ R_X (t_1, t_1 + tau)
      = E[X(t_1) X(t_1 + tau)]
      = E[X(t_2) X(t_2 + tau)]
      = R_X (t_2, t_2 + tau), $
    即 $R_X (t, t + tau)$ 只依赖于 $tau$。
]

=== 宽平稳过程

*定义 8.1.2*：若二阶矩过程 ${X(t), t in T}$ 满足：
+ #[$forall t in T$，$E[X^2 (t)] < +oo$（二阶矩存在）；]
+ #[$mu_X (t) = E[X(t)] = mu_X$ 为与 $t$ 无关的常数；]
+ #[对任意 $t, t + tau in T$，$R_X (t, t + tau) := E[X(t) X(t + tau)]$ 仅依赖于时间差 $tau$，记作 $R_X (tau)$（离散时间 $t = n, tau = m$ 时记作 $R_X (m)$）。]
则称 ${X(t), t in T}$ 为*宽（弱、广义）平稳过程*。以下除特别说明外，“平稳过程”均指宽平稳过程。

*严平稳与宽平稳的关系*：一般而言二者互不蕴含。宽平稳只约束一、二阶矩，未必能推出高阶联合分布不变，故宽平稳未必严平稳；反之，严平稳过程未必具有有限二阶矩（例如独立同分布柯西随机变量序列），故严平稳未必宽平稳。仅当严平稳过程同时是二阶矩过程时，由定理 8.1.1 知其必为宽平稳过程。

*反例*：维纳过程 ${W(t), t geq 0}$ 不是平稳过程，尽管均值 $mu_W (t) = 0$ 为常数，但其自相关函数 $R_W (t, t + tau) = sigma^2 min{t, t + tau}$ 依赖于 $t$ 而非仅依赖于 $tau$。

=== 高斯过程的平稳性

*定理*：设 ${X(t), t in T}$ 为高斯（正态）过程，则 ${X(t)}$ 为严平稳过程 $iff {X(t)}$ 为宽平稳过程。

#proof()[
    *$imply$*：高斯过程必为二阶矩过程，由定理 8.1.1 立即推出宽平稳性。

    *$arrow.l.double$*：设 ${X(t)}$ 为宽平稳高斯过程，则 $mu_X (t) = mu_X$ 为常数，$R_X (t, t + tau) = R_X (tau)$ 只与 $tau$ 有关。任取正整数 $n$、$t_1, dots.c, t_n in T$ 及平移量 $h$（使 $t_k + h in T$）。需证随机向量
    $ bold(X)_1 = (X(t_1), dots.c, X(t_n))^T quad "与" quad bold(X)_2 = (X(t_1 + h), dots.c, X(t_n + h))^T $
    同分布。由于高斯向量的分布完全由其均值向量与协方差矩阵决定，比较二者的一、二阶矩：
    $ mu_X (t_i + h) &= mu_X = mu_X (t_i), \
      cov_X (t_i + h, t_j + h)
      &= R_X (t_i + h, t_j + h) - mu_X (t_i + h) mu_X (t_j + h) \
      &= R_X (t_i, t_j) - mu_X^2
      = cov_X (t_i, t_j), $
    即均值向量与协方差矩阵完全相同，故 $bold(X)_1$ 与 $bold(X)_2$ 具有相同的特征函数与联合分布，${X(t)}$ 为严平稳过程。
]

=== 平稳性判别典型例题

#example()[（教材例 8.1.1：互不相关平稳序列 / 离散白噪声）
    设 ${X_n, n = 0, plus.minus 1, plus.minus 2, dots.c}$ 为互不相关的随机变量列，且 $E[X_n] = 0$、$E[X_n^2] = sigma^2 > 0$。则 $E[X_n^2] < +oo$，$mu_X (n) = 0$，且
    $ R_X (n, n + m) = E[X_n X_(n + m)] = cases(sigma^2\, quad &m = 0, 0\, quad &m != 0) $
    仅依赖于 $m$，故 ${X_n}$ 为宽平稳序列。
]

#example()[（教材例 8.1.2：随机相位周期信号）
    设 $S(t)$ 为周期为 $T$ 的确定函数，$Theta tilde U(0, T)$，称 $X(t) = S(t + Theta)$ 为随机相位周期信号。利用 $S$ 的周期性做代换 $phi.alt = t + theta$：
    $ E[X(t)] &= 1 / T integral_0^T S(t + theta) dif theta
      = 1 / T integral_t^(t + T) S(phi.alt) dif phi.alt
      = 1 / T integral_0^T S(phi.alt) dif phi.alt = mu_X, \
      R_X (t, t + tau) &= 1 / T integral_0^T S(t + theta) S(t + tau + theta) dif theta
      = 1 / T integral_0^T S(phi.alt) S(phi.alt + tau) dif phi.alt = R_X (tau), $
    且（设 $S$ 平方可积）$E[X^2 (t)] = R_X (0) = 1 / T integral_0^T S^2 (phi.alt) dif phi.alt < +oo$，故 ${X(t)}$ 宽平稳。

    *重要特例（随机相位正弦波）*：取 $X(t) = a cos(omega_0 t + Theta)$（$a, omega_0$ 为常数，$Theta tilde U(0, 2 pi)$），易得
    $ mu_X = 0, quad R_X (tau) = (a^2) / 2 cos(omega_0 tau). $
]

#example()[（教材例 8.2.1：随机电报信号及其自相关函数）
    设 $X(t) = X_0 (-1)^(N(t))$（$t geq 0$），其中 $P(X_0 = I) = P(X_0 = -I) = 1 / 2$，${N(t)}$ 是参数为 $lambda$ 的泊松过程且与 $X_0$ 独立。讨论其平稳性并求 $R_X (tau)$。

    解：显然 $E[X^2 (t)] = I^2 < +oo$，且 $E[X(t)] = E[X_0] E[(-1)^(N(t))] = 0$。对 $tau > 0$，利用 $X_0^2 = I^2$ 与 $(-1)^(2 N(t)) = 1$：
    $ P(X(t) X(t + tau) = I^2)
      &= P(N(t + tau) - N(t) "为偶数")
      = sum_(k=0)^oo ((lambda tau)^(2 k)) / ((2 k)!) e^(-lambda tau), \
      P(X(t) X(t + tau) = -I^2)
      &= P(N(t + tau) - N(t) "为奇数")
      = sum_(k=1)^oo ((lambda tau)^(2 k - 1)) / ((2 k - 1)!) e^(-lambda tau). $
    故
    $ R_X (t, t + tau)
      = I^2 e^(-lambda tau) sum_(k=0)^oo ((-lambda tau)^k) / (k!)
      = I^2 e^(-2 lambda tau). $
    当 $tau = 0$ 时，$R_X (t, t) = E[X^2 (t)] = I^2$；当 $tau < 0$ 时，令 $t' = t + tau$，有 $R_X (t, t + tau) = R_X (t', t' + abs(tau)) = I^2 e^(-2 lambda abs(tau))$。综上，
    $ R_X (tau) = I^2 e^(-2 lambda abs(tau)) quad (tau in RR), $
    仅依赖于 $tau$，故 ${X(t)}$ 为宽平稳过程。
]

#example()[（PPT 例 1 / 教材例 8.2.2：离散平稳序列）
    设 $X_n = sin(2 pi n alpha)$（$n = 1, 2, dots.c$），其中 $alpha tilde U(0, 1)$。讨论平稳性。

    解：因 $abs(X_n) leq 1$，有 $E[X_n^2] leq 1 < +oo$（二阶矩过程）。又
    $ E[X_n] = integral_0^1 sin(2 pi n x) dif x = 0, $
    $ R_X (n, n + m)
      &= integral_0^1 sin(2 pi n x) sin(2 pi (n + m) x) dif x \
      &= 1 / 2 integral_0^1 [cos(2 pi m x) - cos(2 pi (2 n + m) x)] dif x
      = cases(1 / 2\, quad &m = 0, 0\, quad &m != 0) $
    仅依赖于 $m$，故 ${X_n}$ 为宽平稳序列。
]

#example()[（教材例 8.2.3：非平稳反例）
    设 $X(t) = t Y$（$t in RR$），其中 $0 < E[Y^2] < +oo$。若 $E[Y] != 0$，则 $mu_X (t) = t E[Y]$ 依赖于 $t$；若 $E[Y] = 0$，则 $R_X (t, t + tau) = t(t + tau) E[Y^2]$ 仍依赖于 $t$（因 $E[Y^2] > 0$）。故 ${X(t)}$ 必非平稳。
]

#example()[（教材习题 8 \#3：正余弦随机线性组合的平稳充要条件）
    设 $Z(t) = X cos(omega_0 t) + Y sin(omega_0 t)$（$omega_0 > 0$），其中 $X, Y$ 具有有限二阶矩。证明：${Z(t)}$ 为宽平稳过程 $iff E[X] = E[Y] = 0$、$D[X] = D[Y]$ 且 $cov(X, Y) = 0$。

    #proof()[
        均值函数为 $mu_Z (t) = E[X] cos(omega_0 t) + E[Y] sin(omega_0 t)$。由 $cos(omega_0 t)$ 与 $sin(omega_0 t)$ 线性无关（或分别代入 $t = 0$ 与 $t = pi / (2 omega_0)$），$mu_Z (t)$ 为常数 $iff E[X] = E[Y] = 0$。

        在此前提下，记 $sigma_X^2 = E[X^2]$、$sigma_Y^2 = E[Y^2]$、$r = E[X Y] = cov(X, Y)$。利用积化和差展开自相关函数：
        $ &quad R_Z (t, t + tau) \
          &= sigma_X^2 cos(omega_0 t) cos(omega_0 t + omega_0 tau)
             + sigma_Y^2 sin(omega_0 t) sin(omega_0 t + omega_0 tau) \
          &quad + r sin(2 omega_0 t + omega_0 tau) \
          &= (sigma_X^2 + sigma_Y^2) / 2 cos(omega_0 tau)
             + (sigma_X^2 - sigma_Y^2) / 2 cos(2 omega_0 t + omega_0 tau)
             + r sin(2 omega_0 t + omega_0 tau). $
        由 $cos(2 omega_0 t + omega_0 tau)$ 与 $sin(2 omega_0 t + omega_0 tau)$ 关于 $t$ 线性无关，$R_Z (t, t + tau)$ 与 $t$ 无关 $iff sigma_X^2 = sigma_Y^2$ 且 $r = 0$。此时 $R_Z (tau) = sigma_X^2 cos(omega_0 tau)$。
    ]
]

== 相关函数与复平稳过程

=== 自相关函数的性质

设实平稳过程 ${X(t), t in T}$ 的自相关函数为 $R_X (tau)$，则：
+ #[*非负性（平均功率）*：$R_X (0) = E[X^2 (t)] =: Psi_X^2 geq 0$。]
+ #[*偶函数*：$R_X (-tau) = R_X (tau)$。]
+ #[*有界性（$0$ 点取最大值）*：$abs(R_X (tau)) leq R_X (0)$。]
+ #[*非负定性*：对任意 $n geq 1$、任意实数 $a_1, dots.c, a_n$、任意 $t_1, dots.c, t_n in T$，有
    $ sum_(j=1)^n sum_(k=1)^n a_j a_k R_X (t_j - t_k) geq 0. $
]
+ #[*周期性*：若 $X(t) = X(t + l)$（周期过程，周期为 $l$），则 $R_X (tau + l) = R_X (tau)$，即 $R_X (tau)$ 亦以 $l$ 为周期。]

#proof()[
    *(1)* 由定义 $R_X (0) = E[X(t) X(t)] = E[X^2 (t)] geq 0$。

    *(2)* 由平稳性及乘法交换律：
    $ R_X (tau) = E[X(t) X(t + tau)] = E[X(t + tau) X((t + tau) - tau)] = R_X (-tau). $

    *(3)* 由柯西–施瓦兹不等式：
    $ abs(R_X (tau))^2
      = (E[X(t) X(t + tau)])^2
      leq E[X^2 (t)] E[X^2 (t + tau)]
      = R_X^2 (0)
      imply abs(R_X (tau)) leq R_X (0). $

    *(4)* 利用期望线性性及 $R_X (t_j - t_k) = E[X(t_j) X(t_k)]$：
    $ sum_(j=1)^n sum_(k=1)^n a_j a_k R_X (t_j - t_k)
      = E[ sum_(j=1)^n sum_(k=1)^n a_j a_k X(t_j) X(t_k) ]
      = E[ (sum_(j=1)^n a_j X(t_j))^2 ]
      geq 0. $

    *(5)* $R_X (tau + l) = E[X(t) X(t + tau + l)] = E[X(t) X(t + tau)] = R_X (tau)$。
]

*线性代数解释（Gram 矩阵与 Toeplitz 矩阵）*：性质 (4) 说明对任意采样时刻 $t_1, dots.c, t_n$，相关矩阵 $bold(R) = (R_X (t_j - t_k))_(n times n)$ 是希尔伯特空间 $H$ 中向量组 $X(t_1), dots.c, X(t_n)$ 的 *Gram 矩阵*，因此必为实对称半正定矩阵（所有特征值 $geq 0$）。当取等距采样 $t_k = k Delta t$ 时，矩阵元只依赖于指标差 $j - k$，$bold(R)$ 是一个对称 *Toeplitz 矩阵*（每条斜对角线上的元素相等）。（在谱分析一章中，我们会看到傅里叶变换正是将这一连续 Toeplitz 算子对角化的工具！）

=== 复平稳过程

*定义*：设复随机过程 $X(t) = X_1 (t) + i X_2 (t)$（$X_1, X_2$ 为实二阶矩过程）。若：
+ #[$mu_X (t) = E[X(t)] = mu_(X_1) + i mu_(X_2)$ 为复常数；]
+ #[$R_X (t, t + tau) := E[X(t) overline(X(t + tau))]$ 仅依赖于 $tau$（记作 $R_X (tau)$），]
则称 ${X(t)}$ 为*复平稳过程*。

*自相关函数的性质*：
+ #[$R_X (0) = E[ abs(X(t))^2 ] =: Psi_X^2 geq 0$；]
+ #[*Hermitian（共轭）对称*：$R_X (tau) = overline(R_X (-tau))$；]
+ #[*有界性*：$abs(R_X (tau)) leq R_X (0)$；]
+ #[*Hermitian 非负定性*：对任意 $t_1, dots.c, t_n in T$ 及任意复数 $a_1, dots.c, a_n in CC$，有
    $ sum_(j=1)^n sum_(k=1)^n a_j overline(a_k) R_X (t_j - t_k) geq 0. $
]

#proof()[
    *(1)* 由定义即得。

    *(2)* $R_X (tau) = E[X(t) overline(X(t + tau))] = overline(E[X(t + tau) overline(X(t))]) = overline(R_X (-tau))$。

    *(3)* 由复柯西–施瓦兹不等式：
    $ abs(R_X (tau))^2
      = abs(E[X(t) overline(X(t + tau))])^2
      leq E[ abs(X(t))^2 ] E[ abs(X(t + tau))^2 ]
      = R_X^2 (0). $

    *(4)* 若按 $R_X (t_j - t_k) = E[X(t_j) overline(X(t_k))]$（与 $E[X(t) overline(X(t + tau))]$ 只差共轭，转置/共轭不改变二次型值），有
    $ sum_(j=1)^n sum_(k=1)^n a_j overline(a_k) E[X(t_j) overline(X(t_k))]
      = E[ abs(sum_(j=1)^n a_j X(t_j))^2 ]
      geq 0. $
    （若严格代入 $R_X (t_j - t_k) = E[X(t_k) overline(X(t_j))]$，同理等于 $E[ abs(sum_(j=1)^n overline(a_j) X(t_j))^2 ] geq 0$。）
]

#example()[（教材例 8.2.4：$n$ 个复正弦波的叠加）
    设 $X(t) = sum_(k=1)^n X_k e^(i omega_k t)$（$t in RR$），其中 $omega_k > 0$ 为角频率，${X_k}$ 为互不相关的实随机变量且 $E[X_k] = 0$、$E[X_k^2] = sigma_k^2 > 0$。则
    $ E[X(t)] &= sum_(k=1)^n E[X_k] e^(i omega_k t) = 0, \
      R_X (t, t + tau)
      &= E[ (sum_(k=1)^n X_k e^(i omega_k t)) (sum_(j=1)^n X_j e^(-i omega_j (t + tau))) ] \
      &= sum_(k=1)^n sum_(j=1)^n E[X_k X_j] e^(i [(omega_k - omega_j) t - omega_j tau])
      = sum_(k=1)^n sigma_k^2 e^(-i omega_k tau), $
    仅依赖于 $tau$，故 ${X(t)}$ 为复平稳过程。注意到 $R_X (tau)$ 是复值函数，满足 $R_X (tau) = overline(R_X (-tau))$，但一般不是偶函数。
]

=== 联合平稳与互相关函数

*定义 8.3.1*：设 ${X(t), t in T}$、${Y(t), t in T}$ 为两个平稳过程。若它们的互相关函数
$ R_(X Y) (t, t + tau) := E[X(t) Y(t + tau)] $
仅依赖于 $tau$（记作 $R_(X Y) (tau)$），则称 ${X(t)}$ 与 ${Y(t)}$ *平稳相关*或*联合平稳*，称 $R_(X Y) (tau)$ 为其*互相关函数*。

基本性质：
+ #[$R_(X Y) (0) = R_(Y X) (0)$；]
+ #[$R_(X Y) (tau) = R_(Y X) (-tau)$（注意：这*不*说明 $R_(X Y)$ 或 $R_(Y X)$ 是奇函数或偶函数，一般二者既非奇也非偶！）；]
+ #[$abs(R_(X Y) (tau))^2 leq R_X (0) R_Y (0)$，即 $abs(R_(X Y) (tau)) leq sqrt(R_X (0) R_Y (0))$；]
+ #[$abs(R_(X Y) (tau)) leq 1 / 2 [R_X (0) + R_Y (0)]$。]

#proof()[
    *(1)* $R_(X Y) (0) = E[X(t) Y(t)] = E[Y(t) X(t)] = R_(Y X) (0)$。

    *(2)* 令 $t' = t + tau$，则 $R_(X Y) (tau) = E[X(t) Y(t + tau)] = E[Y(t') X(t' - tau)] = R_(Y X) (-tau)$。

    *(3)* 由柯西–施瓦兹不等式：
    $ abs(R_(X Y) (tau))^2
      = (E[X(t) Y(t + tau)])^2
      leq E[X^2 (t)] E[Y^2 (t + tau)]
      = R_X (0) R_Y (0). $

    *(4)* 由 (3) 与均值不等式 $sqrt(a b) leq (a + b) / 2$（$a, b geq 0$）立即得证。
]

#example()[（PPT 例 1：加法器输出平稳性）
    将两个平稳过程 $X(t), Y(t)$ 输入加法器得到 $W(t) = X(t) + Y(t)$。首先由 $(X + Y)^2 leq 2 X^2 + 2 Y^2$ 知 $E[W^2 (t)] leq 2 E[X^2 (t)] + 2 E[Y^2 (t)] < +oo$，故 $W(t)$ 为二阶矩过程，且 $mu_W = mu_X + mu_Y$ 为常数。

    若进一步假设 $X(t), Y(t)$ 联合平稳，则
    $ &quad E[W(t) W(t + tau)] \
      &= E[X(t) X(t + tau)] + E[X(t) Y(t + tau)] + E[Y(t) X(t + tau)] + E[Y(t) Y(t + tau)] \
      &= R_X (tau) + R_(X Y) (tau) + R_(X Y) (-tau) + R_Y (tau) $
    仅依赖于 $tau$，故 $W(t)$ 也为平稳过程。

    *注意*：若 $X, Y$ 各自平稳但不联合平稳，则 $W = X + Y$ 未必平稳（见教材习题 8 \#2）。
]

#example()[（PPT 例 2 / 教材例 8.3.1：相移随机相位正弦波）
    设 $X(t) = A sin(omega_0 t + Theta)$，$Y(t) = B sin(omega_0 t + Theta - phi.alt)$，其中 $A, B, omega_0, phi.alt$ 为常数，$Theta tilde U(0, 2 pi)$。易验证 $X, Y$ 均为平稳过程。计算互相关函数：
    $ R_(X Y) (t, t + tau)
      &= (A B) / (2 pi) integral_0^(2 pi) sin(omega_0 t + theta) sin(omega_0 t + omega_0 tau + theta - phi.alt) dif theta \
      &= (A B) / (4 pi) integral_0^(2 pi) [cos(omega_0 tau - phi.alt) - cos(2 omega_0 t + omega_0 tau + 2 theta - phi.alt)] dif theta \
      &= (A B) / 2 cos(omega_0 tau - phi.alt), $
    仅依赖于 $tau$，故 ${X(t)}$ 与 ${Y(t)}$ 联合平稳，且 $R_(Y X) (tau) = R_(X Y) (-tau) = (A B) / 2 cos(omega_0 tau + phi.alt)$。特别地，取 $A = B = 1, phi.alt = -pi / 2$ 并平移相位即得 $X(t) = cos(omega_0 t + Theta), Y(t) = sin(omega_0 t + Theta)$ 的互相关函数 $R_(X Y) (tau) = 1 / 2 sin(omega_0 tau)$（教材例 8.3.1）。
]

=== 均方连续性与自相关函数的关系

*定理 8.4.2*：设实或复平稳过程 ${X(t), t in T}$（设 $T$ 为连续参数集且 $0 in T$）的自相关函数为 $R_X (tau) = E[X(t) overline(X(t + tau))]$，则以下四个条件等价：
+ #[${X(t)}$ 在 $T$ 上均方连续；]
+ #[${X(t)}$ 在 $t = 0$ 处均方连续；]
+ #[$R_X (tau)$ 在 $tau = 0$ 处连续；]
+ #[$R_X (tau)$ 在 $T$ 上连续。]

#proof()[
    *(1) $imply$ (2)*：由定义显然成立。

    *(2) $imply$ (3)*：由柯西–施瓦兹不等式及 $R_X (tau) = E[X(0) overline(X(tau))]$（与 $overline(R_X (tau))$ 模相等）：
    $ abs(R_X (tau) - R_X (0))^2
      &= abs(E[X(0) overline((X(tau) - X(0)))])^2 \
      &leq E[ abs(X(0))^2 ] E[ abs(X(tau) - X(0))^2 ]
      = R_X (0) E[ abs(X(tau) - X(0))^2 ]
      arrow.r^(tau -> 0) 0. $

    *(3) $imply$ (4)*：对任意 $t in T$，利用平稳性及 $E[ abs(X(t + tau) - X(t))^2 ] = 2 R_X (0) - R_X (tau) - overline(R_X (tau))$：
    $ abs(R_X (t + tau) - R_X (t))^2
      &= abs(E[X(0) overline((X(t + tau) - X(t)))])^2 \
      &leq R_X (0) E[ abs(X(t + tau) - X(t))^2 ] \
      &= R_X (0) [2 R_X (0) - R_X (tau) - overline(R_X (tau))]
      arrow.r^(tau -> 0) 0, $
    （其中用到 $R_X (tau)$ 在 $0$ 处连续且 $R_X (0) in RR$，故 $R_X (tau) + overline(R_X (tau)) to 2 R_X (0)$。）

    *(4) $imply$ (1)*：对任意 $t in T$，
    $ E[ abs(X(t + tau) - X(t))^2 ]
      = 2 R_X (0) - R_X (tau) - overline(R_X (tau))
      arrow.r^(tau -> 0) 0. $
]

*几何解释*：因平移算子是 $H$ 中的等距（酉）变换，曲线在任意时刻 $t$ 附近的局部几何与 $t = 0$ 处完全全等；故只需要检验原点处的连续性（即 $R_X$ 在 $0$ 点连续），就能保证整条曲线处处均方连续。

== 各态历经性（遍历性）

=== 动机、时间平均与定义

*动机*：对平稳过程，理论上求均值 $mu_X$ 与自相关函数 $R_X (tau)$ 需要知道一、二维概率密度，或通过大量独立重复实验获取样本曲线 $x_1 (t), dots.c, x_N (t)$ 作集合（统计）平均：
$ mu_X approx 1 / N sum_(k=1)^N x_k (t), quad
  R_X (s, t) approx 1 / N sum_(k=1)^N x_k (s) x_k (t). $
然而在实际工程（如测一台接收机的噪声）中，往往只能得到*单条样本曲线* $x(t)$ 随时间的长时间记录。我们自然要问：能否用*单条轨道的时间平均*代替*集合平均*？

（按收敛标准不同，遍历性定理分为两类：① 对严平稳过程的几乎处处收敛意义下的遍历性定理；② 对宽平稳过程的均方收敛意义下的遍历性定理。本章讨论后者。）

设 ${X(t), t in RR}$ 为均方连续的平稳过程，在均方极限意义下定义*时间均值*与*时间相关函数*：
$ chevron.l X(t) chevron.r := limm_(T -> +oo) 1 / (2 T) integral_(-T)^T X(t) dif t, \
  chevron.l X(t) X(t + tau) chevron.r := limm_(T -> +oo) 1 / (2 T) integral_(-T)^T X(t) X(t + tau) dif t. $

*定义（均方遍历性，教材定义 8.5.1–8.5.3）*：
+ #[若时间均值在均方意义下存在，且 $chevron.l X(t) chevron.r = mu_X$ 以概率 $1$ 成立，称 ${X(t)}$ *关于均值具有均方遍历性*。]
+ #[若对固定 $tau$，${X(t) X(t + tau)}$ 也是均方连续的平稳过程，时间相关函数在均方意义下存在且 $chevron.l X(t) X(t + tau) chevron.r = R_X (tau)$ 以概率 $1$ 成立，称 ${X(t)}$ *关于自相关函数具有均方遍历性*。]
+ #[若 (1)、(2) 均成立，则称 ${X(t)}$ 具有遍历性，或称其为*遍历过程*（各态历经过程）。]

*注（必要非充分条件与工程应用）*：
- 遍历性以平稳性为前提，故遍历过程必为平稳过程；但平稳过程未必遍历。
- 对仅定义在半轴 $[0, +oo)$ 上的平稳过程，将上述时间平均替换为 $limm_(T -> +oo) 1 / T integral_0^T (dot) dif t$。
- 实际测量中若已知过程具有遍历性且观测时间 $T$ 充分长，则只需一条样本轨道 $x(t)$（$0 leq t leq T$）即可估计：
  $ mu_X approx 1 / T integral_0^T x(t) dif t, quad
    R_X (tau) approx 1 / (T - tau) integral_0^(T - tau) x(t) x(t + tau) dif t. $

#example()[（正例，PPT Slide 3–4 / 教材例 8.5.1：随机相位正弦波）
    设 $X(t) = a cos(omega_0 t + Theta)$（$a, omega_0 > 0$ 为常数，$Theta tilde U(0, 2 pi)$），已知 $mu_X = 0$，$R_X (tau) = (a^2) / 2 cos(omega_0 tau)$。计算其时间平均：
    $ 1 / (2 T) integral_(-T)^T X(t) dif t
      = (a sin(omega_0 T) cos Theta) / (omega_0 T)
      arrow.r^(L^2) 0 = mu_X quad (T -> +oo), $
    （因 $abs((a sin(omega_0 T) cos Theta) / (omega_0 T)) leq a / (omega_0 T) to 0$。）再计算时间相关函数：
    $ &quad 1 / (2 T) integral_(-T)^T X(t) X(t + tau) dif t \
      &= (a^2) / (4 T) integral_(-T)^T [cos(2 omega_0 t + omega_0 tau + 2 Theta) + cos(omega_0 tau)] dif t \
      &= (a^2) / 2 cos(omega_0 tau)
         + (a^2) / (8 omega_0 T) lr([sin(2 omega_0 t + omega_0 tau + 2 Theta)]|)_(t=-T)^T \
      &arrow.r^(L^2) (a^2) / 2 cos(omega_0 tau) = R_X (tau) quad (T -> +oo). $
    故随机相位正弦波既是均值遍历的，也是自相关遍历的，是遍历过程。
]

#example()[（反例，PPT Slide 8–9：常值随机过程）
    设 $X(t) equiv Y$（$t in RR$），其中 $Y$ 为二阶矩但非单点分布（$D[Y] > 0$）的随机变量。显然 ${X(t)}$ 平稳（$mu_X = E[Y], R_X (tau) = E[Y^2]$）。但
    $ chevron.l X(t) chevron.r = limm_(T -> +oo) 1 / (2 T) integral_(-T)^T Y dif t = Y, \
      chevron.l X(t) X(t + tau) chevron.r = limm_(T -> +oo) 1 / (2 T) integral_(-T)^T Y^2 dif t = Y^2. $
    由于 $Y$ 非退化，时间平均仍是随机变量，不能等于确定常数 $E[Y]$ 和 $E[Y^2]$。直观上，一旦选定样本轨道，$X(t)$ 就被“锁死”在 $Y$ 的单一取值上，永远无法经历其它状态，故不具有遍历性。
]

=== 均值遍历性定理

*定理 1（均值遍历性定理，式 8.5.1）*：均方连续的实平稳过程 ${X(t), t in RR}$ 关于均值具有均方遍历性
$ iff lim_(T -> +oo) 1 / T integral_0^(2 T) (1 - tau / (2 T)) [R_X (tau) - mu_X^2] dif tau = 0. $

#proof()[
    记时间均值的有限截断为 $overline(X)_T := 1 / (2 T) integral_(-T)^T X(t) dif t$。按定义只需证 $lim_(T -> +oo) E[(overline(X)_T - mu_X)^2] = 0$ 与定理右式等价。展开平方并利用定理 8.4.5 交换期望与均方积分：
    $ &quad E[(overline(X)_T - mu_X)^2] \
      &= E[ 1 / (4 T^2) (integral_(-T)^T X(s) dif s) (integral_(-T)^T X(t) dif t)
            - (mu_X) / T integral_(-T)^T X(t) dif t + mu_X^2 ] \
      &= 1 / (4 T^2) integral_(-T)^T integral_(-T)^T R_X (t - s) dif s dif t
         - (mu_X) / T integral_(-T)^T mu_X dif t + mu_X^2 \
      &= 1 / (4 T^2) integral_(-T)^T integral_(-T)^T R_X (t - s) dif s dif t - mu_X^2. $
    对二重积分作变量代换
    $ cases(tau_1 = s + t, tau_2 = t - s) quad iff quad cases(s = (tau_1 - tau_2) / 2, t = (tau_1 + tau_2) / 2), $
    雅可比行列式绝对值为 $abs((partial (s, t)) / (partial (tau_1, tau_2))) = 1 / 2$。正方形区域 $[-T, T]^2$ 映射为菱形 $D = {(tau_1, tau_2) : abs(tau_1) + abs(tau_2) leq 2 T}$。因被积函数 $R_X (tau_2)$ 仅依赖 $tau_2$ 且为偶函数，在四个象限对称积分：
    $ integral_(-T)^T integral_(-T)^T R_X (t - s) dif s dif t
      &= 1 / 2 integral.double_D R_X (tau_2) dif tau_1 dif tau_2 \
      &= 2 integral_0^(2 T) R_X (tau_2) (integral_0^(2 T - tau_2) dif tau_1) dif tau_2 \
      &= 2 integral_0^(2 T) (2 T - tau) R_X (tau) dif tau. $
    （等价地可写成 $integral_(-2 T)^(2 T) (2 T - abs(tau)) R_X (tau) dif tau$。）代入上式并利用三角权重归一化 $1 / T integral_0^(2 T) (1 - tau / (2 T)) dif tau = 1$：
    $ E[(overline(X)_T - mu_X)^2]
      &= 1 / (4 T^2) dot 2 integral_0^(2 T) (2 T - tau) R_X (tau) dif tau - mu_X^2 \
      &= 1 / T integral_0^(2 T) (1 - tau / (2 T)) R_X (tau) dif tau - mu_X^2 \
      &= 1 / T integral_0^(2 T) (1 - tau / (2 T)) [R_X (tau) - mu_X^2] dif tau. $
    令 $T -> +oo$ 即得充要条件。
]

*直观解释*：注意到 $C_X (tau) = R_X (tau) - mu_X^2$ 正是自协方差函数。上述定理本质上是*连续时间版的弱大数定律*：有限时间平均 $overline(X)_T$ 是无偏估计量，其方差恰为 $C_X (tau)$ 的三角形加权平均（切萨罗平均）。只要相隔较远的时刻之间相关性充分衰减（“过程会遗忘过去”），大量几乎不相关的观测平均起来方差就趋于 $0$。

*推论*：
+ #[*推论 1*：均方连续的平稳过程关于均值具有均方遍历性 $iff lim_(T -> +oo) 1 / T integral_0^(2 T) (1 - tau / (2 T)) R_X (tau) dif tau = mu_X^2$。]
+ #[*推论 2（PPT Slide 14）*：若 $integral_(-oo)^(+oo) abs(R_X (tau)) dif tau < +oo$，则关于均值具有均方遍历性 $iff mu_X = 0$。

    #proof()[
        由于 $0 leq 1 - tau / (2 T) leq 1$（$tau in [0, 2 T]$），有
        $ 1 / T abs(integral_0^(2 T) (1 - tau / (2 T)) R_X (tau) dif tau)
          leq 1 / T integral_0^(2 T) abs(R_X (tau)) dif tau
          leq 1 / T integral_0^(+oo) abs(R_X (tau)) dif tau
          arrow.r^(T -> +oo) 0. $
        由推论 1 知均值遍历性等价于 $0 = mu_X^2$，即 $mu_X = 0$。
    ]
]
+ #[*推论 3（教材习题 8 \#12：自协方差绝对可积充分条件）*：若自协方差函数 $C_X (tau) = R_X (tau) - mu_X^2$ 满足 $integral_(-oo)^(+oo) abs(C_X (tau)) dif tau < +oo$，则不论 $mu_X$ 取何值，${X(t)}$ 必关于均值具有均方遍历性。

    #proof()[
        与推论 2 同理：
        $ 1 / T abs(integral_0^(2 T) (1 - tau / (2 T)) C_X (tau) dif tau)
          leq 1 / T integral_0^(+oo) abs(C_X (tau)) dif tau
          arrow.r^(T -> +oo) 0, $
        直接满足定理 1 的充要条件。
    ]
    （对比推论 2 与推论 3：若 $mu_X != 0$，则 $R_X (tau)$ 含常数项 $mu_X^2$ 不会绝对可积，故应检验扣掉均值后的 $C_X (tau)$。）
]

*半轴 $[0, +oo)$ 版本（PPT Slide 16）*：若平稳过程仅定义在 $t geq 0$ 上，将时间平均改为 $1 / l integral_0^l X(t) dif t$，则均值遍历性充要条件为
$ lim_(l -> +oo) 1 / l integral_0^l (1 - tau / l) [R_X (tau) - mu_X^2] dif tau = 0. $

#example()[（PPT Slide 13 / 教材例 8.5.2：随机电报信号的均值遍历性）
    已知随机电报信号 $mu_X = 0$，$R_X (tau) = I^2 e^(-2 lambda abs(tau))$（$lambda > 0$）。判断其均值遍历性。

    解：代入定理 1（精确积分得）：
    $ &quad 1 / T integral_0^(2 T) (1 - tau / (2 T)) I^2 e^(-2 lambda tau) dif tau \
      &= (I^2) / T lr([ -(1 - tau / (2 T)) (e^(-2 lambda tau)) / (2 lambda) + (e^(-2 lambda tau)) / (8 lambda^2 T) ]|)_(tau=0)^(2 T) \
      &= (I^2) / (2 lambda T) - (I^2 (1 - e^(-4 lambda T))) / (8 lambda^2 T^2)
      arrow.r^(T -> +oo) 0. $
    （亦可由 $integral_(-oo)^(+oo) abs(R_X (tau)) dif tau = (I^2) / lambda < +oo$ 及 $mu_X = 0$，由推论 2 直接判定。）故随机电报信号关于均值具有均方遍历性。
]

#example()[（教材习题 8 \#14：辨析——均值遍历但自相关未必遍历）
    设 $X(t) = A cos(omega_0 t + Phi)$（$omega_0 > 0$），其中 $A$ 与 $Phi$ 独立，$E[A^2] < +oo$ 且 $Phi tilde U(0, 2 pi)$。易得 $mu_X = 0$，$R_X (tau) = (E[A^2]) / 2 cos(omega_0 tau)$。
    - *均值遍历性*：代入推论 1，
      $ 1 / T integral_0^(2 T) (1 - tau / (2 T)) (E[A^2]) / 2 cos(omega_0 tau) dif tau
        = (E[A^2]) / (4 omega_0^2 T^2) [1 - cos(2 omega_0 T)]
        arrow.r^(T -> +oo) 0 = mu_X^2, $
      故 ${X(t)}$ *关于均值遍历*。
    - *自相关遍历性*：对 $tau = 0$，时间均方值收敛于 $chevron.l X^2 (t) chevron.r = (A^2) / 2$，而统计均方值为 $R_X (0) = (E[A^2]) / 2$。若随机振幅 $A$ 的平方非常数，则二者不相等，故 ${X(t)}$ *关于自相关函数不遍历*。
]

=== 自相关函数遍历性定理

*定理 2（自相关函数遍历性定理，式 8.5.3）*：设 ${X(t), t in RR}$ 为均方连续的实平稳过程，且对给定的 $tau$，过程 $Y_tau (t) := X(t) X(t + tau)$ 也是均方连续的平稳过程（涉及四阶矩存在）。则 ${X(t)}$ 关于自相关函数具有均方遍历性
$ iff lim_(T -> +oo) 1 / T integral_0^(2 T) (1 - (tau_1) / (2 T)) [B(tau_1) - R_X^2 (tau)] dif tau_1 = 0, $
其中四阶矩函数 $B(tau_1) := E[X(t) X(t + tau) X(t + tau_1) X(t + tau + tau_1)]$。

#proof()[
    固定 $tau$，对均方连续的平稳过程 $Y_tau (t) = X(t) X(t + tau)$ 注意到：
    - 其均值函数为 $mu_(Y_tau) = E[X(t) X(t + tau)] = R_X (tau)$；
    - 其自相关函数为 $R_(Y_tau) (tau_1) = E[Y_tau (t) Y_tau (t + tau_1)] = E[X(t) X(t + tau) X(t + tau_1) X(t + tau + tau_1)] = B(tau_1)$。
    根据定义，${X(t)}$ 关于自相关函数在 $tau$ 处遍历，恰好等价于 ${Y_tau (t)}$ 关于均值遍历。直接套用定理 1（均值遍历性定理）即得结论。
]

*注*：
- 在定理 2 中令 $tau = 0$，即得过程*关于均方值 $E[X^2 (t)]$ 具有均方遍历性*的充要条件。
- 对仅定义在半轴 $[0, +oo)$ 上的平稳过程，将上式替换为 $lim_(l -> +oo) 1 / l integral_0^l (1 - (tau_1) / l) [B(tau_1) - R_X^2 (tau)] dif tau_1 = 0$。

= 谱分析

*动机*：上一章在*时域*中用均值与自相关函数 $R_X (tau)$ 描述平稳过程的统计规律；本章转向*频域*，研究过程的平均功率如何在不同角频率 $omega$ 上分布（功率谱密度 $S_X (omega)$）。正如白光经三棱镜色散为各色光谱一样，傅里叶变换把复杂的时间波形分解为纯粹的简谐振荡成分，从而极大地简化随机过程通过线性时不变系统的分析。

== 预备知识：傅里叶分析的几何直观与常用性质

=== 线性代数与几何解释

在有限维复欧氏空间 $CC^n$ 中，若 ${bold(e)_1, dots.c, bold(e)_n}$ 是一组标准正交基，则任意向量 $bold(x)$ 都可以做正交分解 $bold(x) = sum_k chevron.l bold(x), bold(e)_k chevron.r bold(e)_k$，且满足勾股定理（Parseval 恒等式）$norm(bold(x))^2 = sum_k |chevron.l bold(x), bold(e)_k chevron.r|^2$。

把这一几何图景推广到无穷维函数空间 $L^2 (RR)$（定义内积 $chevron.l f, g chevron.r := integral_(-oo)^(+oo) f(t) overline(g(t)) dif t$）：
+ #[*广义正交基*：复指数函数族 ${e^(i omega t)}_(omega in RR)$ 构成 $L^2 (RR)$ 的“连续正交基”，其广义正交关系为
    $ chevron.l e^(i omega_1 t), e^(i omega_2 t) chevron.r
      = integral_(-oo)^(+oo) e^(i (omega_1 - omega_2) t) dif t
      = 2 pi delta(omega_1 - omega_2). $
]
+ #[*坐标投影（傅里叶变换）*：
    $ F(omega) = scr(F)(x(t)) := integral_(-oo)^(+oo) x(t) e^(-i omega t) dif t
      = chevron.l x(t), e^(i omega t) chevron.r, $
    正是向量 $x$ 在频率为 $omega$ 的复指数基方向上的“坐标分量”（复数模长给出振幅，辐角给出相位）。
]
+ #[*正交合成（傅里叶反变换）*：
    $ x(t) = scr(F)^(-1)(F(omega)) := 1 / (2 pi) integral_(-oo)^(+oo) F(omega) e^(i omega t) dif omega, $
    将各频率基按坐标 $F(omega)$ 加权叠加还原原信号（因子 $1 / (2 pi)$ 来自基的归一化常数）。
]
+ #[*保内积与保范数（正交/酉变换）*：Plancherel / Parseval 等式
    $ integral_(-oo)^(+oo) f_1 (t) overline(f_2 (t)) dif t
      = 1 / (2 pi) integral_(-oo)^(+oo) F_1 (omega) overline(F_2 (omega)) dif omega, quad
      integral_(-oo)^(+oo) abs(x(t))^2 dif t
      = 1 / (2 pi) integral_(-oo)^(+oo) abs(F(omega))^2 dif omega, $
    表明傅里叶变换是*线性映射*，且（除常数缩放因子 $1 / sqrt(2 pi)$ 外）*保内积、保长度、保角度*，即*酉（正交）变换*——这是无穷维版本的勾股定理。（若改用普通频率 $f = omega / (2 pi)$ 作为变量，即 $hat(x)(f) = integral x(t) e^(-i 2 pi f t) dif t$，则常数因子变为 $1$，是严格的酉算子。）
]

=== 单位冲激函数与傅里叶变换常用性质（整合教材附录 2）

*单位冲激函数（$delta$-函数）*：在广义函数意义下，由矩形脉冲序列
$ delta_epsilon (t) := cases(1 / epsilon\, quad &0 leq t leq epsilon, 0\, quad &"其他") $
的弱极限定义：对任意无穷次可微函数 $f(t)$，满足
$ integral_(-oo)^(+oo) f(t) delta(t) dif t := lim_(epsilon -> 0^+) integral_(-oo)^(+oo) delta_epsilon (t) f(t) dif t = f(0). $
核心性质：
+ #[*归一性*：$integral_(-oo)^(+oo) delta(t) dif t = 1$；直观上 $delta(t) = 0$（$t != 0$），$delta(0) = +oo$。]
+ #[*筛选性*：$integral_(-oo)^(+oo) f(t) delta(t - t_0) dif t = f(t_0)$（偶函数性：$delta(-t) = delta(t)$）。]
+ #[*基本变换对*（记号 $f(t) arrow.l.r F(omega)$）：
    $ delta(t) arrow.l.r 1, quad
      1 arrow.l.r 2 pi delta(omega) quad ("等价于" 1 / (2 pi) arrow.l.r delta(omega)), $
    $ integral_(-oo)^(+oo) cos(omega tau) dif tau = 2 pi delta(omega), quad
      u(t) = cases(0\, quad &t < 0, 1\, quad &t geq 0) arrow.l.r 1 / (i omega) + pi delta(omega), $
    $ cos(omega_0 t) arrow.l.r pi [delta(omega - omega_0) + delta(omega + omega_0)], quad
      sin(omega_0 t) arrow.l.r i pi [delta(omega + omega_0) - delta(omega - omega_0)]. $
]

*傅里叶变换常用性质速查表*（设 $f(t) arrow.l.r F(omega)$，$f_k (t) arrow.l.r F_k (omega)$，$alpha, beta, t_0, omega_0$ 为常数）：

#align(center)[
#table(
    columns: (auto, auto, auto),
    align: (left, center, center),
    inset: 6pt,
    table.header([*性质*], [*时域*], [*频域*]),
    [线性性], [$alpha f_1 (t) + beta f_2 (t)$], [$alpha F_1 (omega) + beta F_2 (omega)$],
    [时移性], [$f(t plus.minus t_0)$], [$e^(plus.minus i omega t_0) F(omega)$],
    [频移性], [$f(t) e^(plus.minus i omega_0 t)$], [$F(omega minus.plus omega_0)$],
    [微分性（$|t| to oo$ 时 $f(t) to 0$）], [$f'(t)$], [$i omega F(omega)$],
    [积分性（$t to +oo$ 时积分趋于 $0$）], [$integral_(-oo)^t f(s) dif s$], [$(F(omega)) / (i omega)$],
    [时域卷积], [$(f_1 ast.op f_2)(t) =$ \ $integral_(-oo)^(+oo) f_1 (tau) f_2 (t - tau) dif tau$], [$F_1 (omega) F_2 (omega)$],
    [频域卷积], [$f_1 (t) f_2 (t)$], [$1 / (2 pi) (F_1 ast.op F_2)(omega)$],
    [共轭性], [$overline(f(t))$], [$overline(F(-omega))$],
)
]

（*教材勘误提示*：教材附录 2 p. 303 第 (8) 条将共轭性质印作 $overline(f(t)) arrow.l.r overline(F(omega))$，正确结果应为 $overline(F(-omega))$，验证：$integral overline(f(t)) e^(-i omega t) dif t = overline(integral f(t) e^(i omega t) dif t) = overline(F(-omega))$。）

== 功率谱密度

=== 时间函数的能谱密度

设实非周期时间函数 $x(t)$（$t in RR$）总能量有限 $integral_(-oo)^(+oo) x^2 (t) dif t < +oo$。若 $x(t)$ *绝对可积*（$integral_(-oo)^(+oo) abs(x(t)) dif t < +oo$）且在任意有限区间满足*狄利克雷条件*（连续或只有有限个第一类间断点、极大值与极小值数目有限），则傅里叶变换存在，且在连续点处反变换成立：
$ F(omega) = integral_(-oo)^(+oo) x(t) e^(-i omega t) dif t, quad
  x(t) = 1 / (2 pi) integral_(-oo)^(+oo) F(omega) e^(i omega t) dif omega. $
对实函数 $x(t)$，有共轭对称性：
$ F(-omega) = integral_(-oo)^(+oo) x(t) e^(i omega t) dif t = overline(F(omega)), quad
  "从而" abs(F(omega))^2 = F(omega) overline(F(omega)) = F(omega) F(-omega). $

*巴塞瓦尔（Parseval）等式*：
$ integral_(-oo)^(+oo) x^2 (t) dif t = 1 / (2 pi) integral_(-oo)^(+oo) abs(F(omega))^2 dif omega. $

#proof()[（教材 p. 209，假设可交换积分次序）
    将反变换代入左侧积分并利用 $overline(F(omega)) = integral_(-oo)^(+oo) overline(x(t)) e^(i omega t) dif t$：
    $ integral_(-oo)^(+oo) abs(x(t))^2 dif t
      &= integral_(-oo)^(+oo) overline(x(t)) [ 1 / (2 pi) integral_(-oo)^(+oo) F(omega) e^(i omega t) dif omega ] dif t \
      &= 1 / (2 pi) integral_(-oo)^(+oo) F(omega) [ integral_(-oo)^(+oo) overline(x(t)) e^(i omega t) dif t ] dif omega \
      &= 1 / (2 pi) integral_(-oo)^(+oo) F(omega) overline(F(omega)) dif omega
      = 1 / (2 pi) integral_(-oo)^(+oo) abs(F(omega))^2 dif omega. $
]

*物理意义*：若把 $x(t)$ 看作 $1 space Omega$ 电阻上的电流或电压，左端 $integral_(-oo)^(+oo) x^2 (t) dif t$ 是总能量；故称偶函数 $S(omega) := abs(F(omega))^2$ 为 $x(t)$ 的*能谱密度*，Parseval 等式给出总能量在频域上的分解。

=== 时间函数的功率谱密度

*动机*：实际中绝大多数持续稳态信号（如周期波、常驻噪声）并不衰减到 $0$，其总能量 $integral_(-oo)^(+oo) x^2 (t) dif t = +oo$，经典傅里叶变换不存在；此时只能转而研究其*平均功率* $lim_(T -> +oo) 1 / (2 T) integral_(-T)^T x^2 (t) dif t$。

为此构造*截尾函数* $x_T (t) := x(t) bold(1)_(abs(t) leq T)$，它在有限区间 $[-T, T]$ 上能量有限，其傅里叶变换为
$ F_x (omega, T) := integral_(-oo)^(+oo) x_T (t) e^(-i omega t) dif t = integral_(-T)^T x(t) e^(-i omega t) dif t. $
对 $x_T (t)$ 应用 Parseval 等式并两边同除以 $2 T$：
$ 1 / (2 T) integral_(-T)^T x^2 (t) dif t
  = 1 / (2 pi) integral_(-oo)^(+oo) (abs(F_x (omega, T))^2) / (2 T) dif omega. $
令 $T -> +oo$ 并假定极限与积分可交换，得平均功率的谱表示：
$ lim_(T -> +oo) 1 / (2 T) integral_(-T)^T x^2 (t) dif t
  = 1 / (2 pi) integral_(-oo)^(+oo) ( lim_(T -> +oo) (abs(F_x (omega, T))^2) / (2 T) ) dif omega, $
称 $overline(S)(omega) := lim_(T -> +oo) (abs(F_x (omega, T))^2) / (2 T)$ 为时间函数 $x(t)$ 的*功率谱密度*。

=== 随机过程的平均功率与功率谱密度

*动机*：对随机过程 ${X(t), t in RR}$，截尾过程 $X_T (t) := X(t) bold(1)_(abs(t) leq T)$ 的傅里叶变换
$ F_X (omega, T) := integral_(-T)^T X(t) e^(-i omega t) dif t $
仍是随机变量，故需同时作*时间平均*与*概率平均（数学期望）*。

*定义 9.1.1*：设 ${X(t), t in RR}$ 为均方连续随机过程（可为实或复），若相关极限存在，称
$ Q = Psi^2 := lim_(T -> +oo) E[ 1 / (2 T) integral_(-T)^T abs(X(t))^2 dif t ]
  = lim_(T -> +oo) 1 / (2 T) integral_(-T)^T E[ abs(X(t))^2 ] dif t $
为 ${X(t)}$ 的*平均功率*；称
$ S_X (omega) := lim_(T -> +oo) 1 / (2 T) E[ abs(F_X (omega, T))^2 ] $
为 ${X(t)}$ 在角频率 $omega$ 处的*功率谱密度*（简称*自谱密度*）。对截尾过程应用 Parseval 等式、取期望并除以 $2 T$、令 $T -> +oo$（假设可换序），得到平均功率的谱表示式：
$ Q = 1 / (2 pi) integral_(-oo)^(+oo) S_X (omega) dif omega. $

*平稳过程特例*：若 ${X(t)}$ 为均方连续的平稳过程，因 $E[ abs(X(t))^2 ] = R_X (0)$ 为常数，故
$ Q = Psi_X^2 = R_X (0) = 1 / (2 pi) integral_(-oo)^(+oo) S_X (omega) dif omega. $

#example()[（PPT 8.1 例 1 / 教材例 9.2.1：平稳与非平稳正弦波的平均功率）
    设 $X(t) = a cos(omega_0 t + Theta)$（$a, omega_0 > 0$ 为常数），求下列两种情形的平均功率：
    - *(1) $Theta tilde U(0, 2 pi)$*：此时 ${X(t)}$ 平稳，$E[X^2 (t)] = R_X (0) = (a^2) / 2$，故 $Q = R_X (0) = (a^2) / 2$。
    - *(2) $Theta tilde U(0, pi / 2)$*：计算二阶矩
      $ E[X^2 (t)]
        &= (a^2) / 2 + (a^2) / 2 dot 2 / pi integral_0^(pi / 2) cos(2 omega_0 t + 2 theta) dif theta \
        &= (a^2) / 2 - (a^2) / pi sin(2 omega_0 t), $
      依赖于 $t$，故 ${X(t)}$ *非平稳*。但对时间取平均后振荡项抵消：
      $ Q = lim_(T -> +oo) 1 / (2 T) integral_(-T)^T [ (a^2) / 2 - (a^2) / pi sin(2 omega_0 t) ] dif t = (a^2) / 2. $
]

=== 平稳序列的谱密度

设 ${X_n, n = 0, plus.minus 1, plus.minus 2, dots.c}$ 为离散时间平稳序列，若 $sum_(m=-oo)^(+oo) abs(R_X (m)) < +oo$，定义其*谱密度*（周期为 $2 pi$ 的函数）为
$ S_X (omega) := sum_(m=-oo)^(+oo) R_X (m) e^(-i m omega), quad omega in [-pi, pi]. $
其反演公式为
$ R_X (m) = 1 / (2 pi) integral_(-pi)^pi S_X (omega) e^(i m omega) dif omega, quad m in ZZ. $

#proof()[（反演公式：傅里叶级数正交性）
    由 $sum_(k=-oo)^(+oo) abs(R_X (k)) < +oo$ 知级数一致收敛，可逐项积分：
    $ 1 / (2 pi) integral_(-pi)^pi S_X (omega) e^(i m omega) dif omega
      = sum_(k=-oo)^(+oo) R_X (k) [ 1 / (2 pi) integral_(-pi)^pi e^(i (m - k) omega) dif omega ]
      = R_X (m), $
    其中用到三角函数系正交性 $1 / (2 pi) integral_(-pi)^pi e^(i (m - k) omega) dif omega = delta_(m k)$。
]

== 功率谱密度的性质

=== 基本性质

设 ${X(t), t in RR}$ 为均方连续的实平稳过程，其功率谱密度为 $S_X (omega)$：
+ #[*实、非负的偶函数*：$S_X (omega) in RR$，$S_X (omega) geq 0$，$S_X (-omega) = S_X (omega)$。]
+ #[*可积性*：$integral_(-oo)^(+oo) S_X (omega) dif omega = 2 pi R_X (0) < +oo$。]
+ #[*有理功率谱密度的结构（PPT 8.2 Slide 2）*：若 $S_X (omega)$ 是 $omega$ 的有理函数，则其形式必为
    $ S_X (omega) = S_0 (omega^(2 n) + a_(2 n - 2) omega^(2 n - 2) + dots.c + a_0) / (omega^(2 m) + b_(2 m - 2) omega^(2 m - 2) + dots.c + b_0), $
    其中系数 $a_(2 n - i), b_(2 m - j)$ 为实常数，且满足 $S_0 > 0$、$m > n$、分母在实轴上无实根。
]

#proof()[
    *(1)* 由 $abs(F_X (omega, T))^2 geq 0$ 知 $E[ abs(F_X (omega, T))^2 ]$ 为非负实数，取极限后仍有 $S_X (omega) geq 0$ 且为实值。又因 $X(t)$ 为实过程，有 $overline(F_X (omega, T)) = F_X (-omega, T)$，从而
    $ abs(F_X (-omega, T))^2
      = F_X (-omega, T) overline(F_X (-omega, T))
      = overline(F_X (omega, T)) F_X (omega, T)
      = abs(F_X (omega, T))^2, $
    取期望并令 $T -> +oo$ 得 $S_X (-omega) = S_X (omega)$。

    *(2)* 由平均功率谱表示 $1 / (2 pi) integral_(-oo)^(+oo) S_X (omega) dif omega = R_X (0) = E[X^2 (t)] < +oo$（平稳过程为二阶矩过程）即得。

    *(3)* 偶函数性要求分子分母可约化为仅含 $omega$ 的偶次幂多项式；$abs(omega) -> +oo$ 时 $S_X (omega) tilde S_0 omega^(2(n - m))$，非负性要求 $S_0 > 0$，可积性要求 $2(n - m) leq -2$ 即 $m > n$；分母若在实轴上有奇点（实根），且不被分子抵消，则会产生不可积奇点或在奇点两侧变号（偶重根时亦发散导致不可积），故约分后的分母无实根。
]

#example()[（教材习题 9 \#5：合法功率谱密度判别）
    判断下列函数能否作为某实平稳过程的功率谱密度：
    + #[$S_1 (omega) = (omega^2 + 9) / ((omega^2 + 4)(omega + 1)^2)$：*不能*。非偶函数（含 $(omega + 1)^2$），且分母有实根 $omega = -1$ 导致不可积。]
    + #[$S_2 (omega) = (omega^2 + 1) / (omega^4 + 5 omega^2 + 6)$：*能*。实、非负、偶函数，分母 $(omega^2 + 2)(omega^2 + 3)$ 无实根，分母次数 $4 > 2$ 可积。]
    + #[$S_3 (omega) = (omega^2 + 4) / (omega^4 - 4 omega^2 + 3)$：*不能*。分母 $(omega^2 - 1)(omega^2 - 3)$ 有实根 $plus.minus 1, plus.minus sqrt(3)$，且在 $1 < abs(omega) < sqrt(3)$ 区间为负。]
    + #[$S_4 (omega) = (e^(-i omega^2)) / (omega^2 + 2)$：*不能*。取复值，不满足实非负性。]
    + #[$S_5 (omega) = delta(omega) + (omega^2) / (omega^4 + 1)$：*能*（广义谱密度意义下）。$delta(omega)$ 对应直流分量，第二项为合法有理谱密度，整体满足实、非负、偶且总积分有限。]
]

=== 维纳–辛钦公式

*定理 9.2.1（维纳–辛钦公式，Wiener–Khinchin）*：设 ${X(t), t in RR}$ 为均方连续的平稳过程，$R_X (tau)$ 与 $S_X (omega)$ 分别为其自相关函数与功率谱密度。若 $R_X (tau)$ 绝对可积（$integral_(-oo)^(+oo) abs(R_X (tau)) dif tau < +oo$），则二者构成傅里叶变换对：
$ S_X (omega) = integral_(-oo)^(+oo) R_X (tau) e^(-i omega tau) dif tau, \
  R_X (tau) = 1 / (2 pi) integral_(-oo)^(+oo) S_X (omega) e^(i omega tau) dif omega. $

#proof()[
    按功率谱密度定义并利用定理 8.4.5 交换期望与均方积分：
    $ S_X (omega)
      &= lim_(T -> +oo) 1 / (2 T) E[ abs(integral_(-T)^T X(t) e^(-i omega t) dif t)^2 ] \
      &= lim_(T -> +oo) 1 / (2 T) E[ (integral_(-T)^T X(t_2) e^(-i omega t_2) dif t_2) (integral_(-T)^T overline(X(t_1)) e^(i omega t_1) dif t_1) ] \
      &= lim_(T -> +oo) 1 / (2 T) integral_(-T)^T integral_(-T)^T E[X(t_2) overline(X(t_1))] e^(-i omega (t_2 - t_1)) dif t_1 dif t_2. $
    （对实过程有 $E[X(t_2) X(t_1)] = R_X (t_2 - t_1)$。）作与均值遍历性定理完全相同的变量代换 $tau_1 = t_1 + t_2$、$tau = t_2 - t_1$（雅可比行列式绝对值为 $1 / 2$），积分域 $[-T, T]^2$ 化为菱形 $abs(tau_1) + abs(tau) leq 2 T$。对 $tau_1$ 积分得长度 $2(2 T - abs(tau))$，从而
    $ S_X (omega)
      &= lim_(T -> +oo) 1 / (2 T) integral_(-2 T)^(2 T) (2 T - abs(tau)) R_X (tau) e^(-i omega tau) dif tau \
      &= lim_(T -> +oo) integral_(-2 T)^(2 T) (1 - abs(tau) / (2 T)) R_X (tau) e^(-i omega tau) dif tau. $
    定义截断函数 $R_X^T (tau) := (1 - abs(tau) / (2 T)) R_X (tau) bold(1)_(abs(tau) leq 2 T)$。对每个固定的 $tau in RR$，有 $lim_(T -> +oo) R_X^T (tau) e^(-i omega tau) = R_X (tau) e^(-i omega tau)$，且统一被可积函数控制：$abs(R_X^T (tau) e^(-i omega tau)) leq abs(R_X (tau))$。由勒贝格控制收敛定理得
    $ S_X (omega) = integral_(-oo)^(+oo) R_X (tau) e^(-i omega tau) dif tau. $
    再由傅里叶反变换公式即得 $R_X (tau) = 1 / (2 pi) integral_(-oo)^(+oo) S_X (omega) e^(i omega tau) dif omega$。
    （*初等验证余项趋零*：也可写成 $integral_(-oo)^(+oo) R_X (tau) e^(-i omega tau) dif tau - integral_(abs(tau) > 2 T) R_X (tau) e^(-i omega tau) dif tau - 1 / (2 T) integral_(-2 T)^(2 T) abs(tau) R_X (tau) e^(-i omega tau) dif tau$。对任意 $epsilon > 0$，取 $M$ 使 $integral_(abs(tau) > M) abs(R_X (tau)) dif tau < epsilon$，则后一项的模不超过 $(M / (2 T)) integral_(-M)^M abs(R_X (tau)) dif tau + integral_(M < abs(tau) leq 2 T) abs(R_X (tau)) dif tau < (M / (2 T)) norm(R_X)_1 + epsilon$，令 $T -> +oo$ 再令 $epsilon -> 0$ 即得趋于 $0$。）
]

*推论*（实平稳过程，因 $R_X (tau)$ 与 $S_X (omega)$ 均为偶函数，虚部 $sin$ 积分为 $0$）：
+ #[*余弦变换形式*：
    $ S_X (omega) = 2 integral_0^(+oo) R_X (tau) cos(omega tau) dif tau, \
      R_X (tau) = 1 / pi integral_0^(+oo) S_X (omega) cos(omega tau) dif omega. $
]
+ #[*均方值（总平均功率）*：取 $tau = 0$ 得 $Psi_X^2 = R_X (0) = 1 / (2 pi) integral_(-oo)^(+oo) S_X (omega) dif omega = 1 / pi integral_0^(+oo) S_X (omega) dif omega$。]

*线性代数与几何解释（Bochner 定理视角）*：在平稳过程中，相关核 $R_X (t - s)$ 定义了一个平移不变的连续 *Toeplitz 积分算子* $(scr(R) f)(t) = integral_(-oo)^(+oo) R_X (t - s) f(s) dif s$。直接检验复指数函数 $e^(i omega t)$ 的作用：
$ (scr(R) e^(i omega dot))(t)
  = integral_(-oo)^(+oo) R_X (t - s) e^(i omega s) dif s
  = (integral_(-oo)^(+oo) R_X (tau) e^(-i omega tau) dif tau) e^(i omega t)
  = S_X (omega) e^(i omega t). $
这揭示了一个极为深刻的几何事实：*傅里叶基 ${e^(i omega t)}$ 是自相关算子 $scr(R)$ 的特征函数，而功率谱密度 $S_X (omega)$ 正是对应的连续特征值谱！* 由此一切性质都变得不言而喻：
- $R_X (tau)$ 非负定（半正定矩阵） $iff$ 所有特征值 $S_X (omega) geq 0$；
- 总平均功率 $R_X (0)$（对角元 / 迹的平均值）$=$ 特征值总和 $1 / (2 pi) integral_(-oo)^(+oo) S_X (omega) dif omega$。

*广义推广（引入 $delta$-函数，PPT 8.2 Slide 10）*：工程中 $R_X (tau)$ 常出现三种情形：① $tau to oo$ 时 $R_X (tau) to 0$（普通傅氏变换存在）；② $tau to oo$ 时 $R_X (tau) to mu_X^2 != 0$（含直流分量，在 $omega = 0$ 处产生 $delta(omega)$ 冲激）；③ $tau to oo$ 时 $R_X (tau)$ 呈周期振荡（含周期分量，在相应频率 $plus.minus omega_0$ 处产生 $delta(omega minus.plus omega_0)$ 冲激）。引入 $delta$-函数后，维纳–辛钦公式在广义函数意义下统一适用。

=== 谱密度与自相关函数互求典型例题

#example()[（PPT 8.2 例 1 / 教材例 9.2.2：指数型自相关 / 随机电报信号）
    设 $R_X (tau) = A e^(-beta abs(tau))$（$A > 0, beta > 0$），求 $S_X (omega)$。

    解：拆分区间 $( -oo, 0 )$ 与 $( 0, +oo )$ 直接积分：
    $ S_X (omega)
      &= A integral_(-oo)^0 e^((beta - i omega) tau) dif tau
         + A integral_0^(+oo) e^(-(beta + i omega) tau) dif tau \
      &= A ( 1 / (beta - i omega) + 1 / (beta + i omega) )
      = (2 A beta) / (beta^2 + omega^2). $
    （亦可利用余弦变换 $S_X (omega) = 2 A integral_0^(+oo) e^(-beta tau) cos(omega tau) dif tau$ 分部积分两次求解。）

    *核心高频变换对*：
    $ A e^(-beta abs(tau)) arrow.l.r (2 A beta) / (beta^2 + omega^2) quad (beta > 0). $
]

#example()[（PPT 8.2 例 2 / 教材例 9.2.3：有理谱密度反求自相关函数与均方值）
    *(1)* 已知 $S_X (omega) = (omega^2 + 4) / (omega^4 + 10 omega^2 + 9)$，求 $R_X (tau)$ 和均方值 $Psi_X^2$。

    解：分母因式分解为 $(omega^2 + 1)(omega^2 + 9)$，部分分式展开并配成上例标准型 $(2 A beta) / (beta^2 + omega^2)$：
    $ S_X (omega)
      = 1 / 8 ( 3 / (omega^2 + 1) + 5 / (omega^2 + 9) )
      = 1 / 8 ( (2 dot (3 / 2) dot 1) / (1^2 + omega^2) + (2 dot (5 / 6) dot 3) / (3^2 + omega^2) ). $
    逐项反变换得
    $ R_X (tau) = 1 / 8 ( 3 / 2 e^(-abs(tau)) + 5 / 6 e^(-3 abs(tau)) )
      = 1 / 48 (9 e^(-abs(tau)) + 5 e^(-3 abs(tau))), $
    均方值 $Psi_X^2 = R_X (0) = 14 / 48 = 7 / 24$。

    *(2)* 已知 $S_X (omega) = 5 / (omega^4 + 13 omega^2 + 36)$，求 $R_X (tau)$ 和 $Psi_X^2$。

    解：因式分解并配对：
    $ S_X (omega)
      = 5 / ((omega^2 + 4)(omega^2 + 9))
      = 1 / (omega^2 + 4) - 1 / (omega^2 + 9)
      = (2 dot (1 / 4) dot 2) / (2^2 + omega^2) - (2 dot (1 / 6) dot 3) / (3^2 + omega^2), $
    故 $R_X (tau) = 1 / 4 e^(-2 abs(tau)) - 1 / 6 e^(-3 abs(tau))$，均方值 $Psi_X^2 = R_X (0) = 1 / 4 - 1 / 6 = 1 / 12$。
]

#example()[（PPT 8.2 例 3：指数衰减余弦调制）
    设 $R_X (tau) = e^(-a abs(tau)) cos(omega_0 tau)$（$a > 0$，$omega_0$ 为实常数），求 $S_X (omega)$。

    解：利用欧拉公式及频移性质 $f(tau) e^(plus.minus i omega_0 tau) arrow.l.r F(omega minus.plus omega_0)$（配合 $e^(-a abs(tau)) arrow.l.r (2 a) / (a^2 + omega^2)$）：
    $ S_X (omega)
      &= 1 / 2 scr(F)(e^(-a abs(tau)) e^(i omega_0 tau) + e^(-a abs(tau)) e^(-i omega_0 tau)) \
      &= a / (a^2 + (omega - omega_0)^2) + a / (a^2 + (omega + omega_0)^2). $
    （亦可利用余弦变换与积化和差得到完全相同的结果。）直观上，乘以 $cos(omega_0 tau)$ 把原本集中在 $omega = 0$ 的谱峰对称地搬移到了 $plus.minus omega_0$ 两处。
]

#example()[（PPT 8.2 例 4 / 教材例 9.2.4：三角窗自相关函数）
    设 $R_X (tau) = cases(1 - abs(tau)\, quad &abs(tau) leq 1, 0\, quad &"其他")$，求 $S_X (omega)$。

    解：由余弦变换形式并分部积分（$omega != 0$）：
    $ S_X (omega)
      &= 2 integral_0^1 (1 - tau) cos(omega tau) dif tau \
      &= 2 lr([ (1 - tau) (sin(omega tau)) / omega - (cos(omega tau)) / (omega^2) ]|)_(tau=0)^1
      = (2 (1 - cos omega)) / (omega^2)
      = (sin^2 (omega / 2)) / ((omega / 2)^2). $
    当 $omega = 0$ 时连续延拓取 $S_X (0) = 1$（验证：$2 integral_0^1 (1 - tau) dif tau = 1$）。
]

#example()[（PPT 8.2 Slide 14–17 / 教材例 9.2.5：利用 $delta$-函数求含直流或周期分量的谱密度）
    - *(a) 随机相位正弦波*：$X(t) = a cos(omega_0 t + Theta)$，$R_X (tau) = (a^2) / 2 cos(omega_0 tau)$。
      $ S_X (omega)
        &= (a^2) / 4 integral_(-oo)^(+oo) (e^(-i (omega - omega_0) tau) + e^(-i (omega + omega_0) tau)) dif tau \
        &= (a^2 pi) / 2 [delta(omega - omega_0) + delta(omega + omega_0)]. $
      物理意义：纯单频正弦波的全部功率都集中在 $plus.minus omega_0$ 两条零宽度谱线上。
    - *(b) 含直流分量的随机电报信号*：$R_X (tau) = 1 / 4 (1 + 1 / 4 e^(-2 lambda abs(tau)))$（$lambda > 0$）。拆为常数项 $R_1 (tau) = 1 / 4$ 与衰减项 $R_2 (tau) = 1 / 16 e^(-2 lambda abs(tau))$：
      $ S_X (omega)
        = 1 / 4 dot 2 pi delta(omega) + 1 / 16 dot (2 dot (2 lambda)) / ((2 lambda)^2 + omega^2)
        = pi / 2 delta(omega) + lambda / (4 (4 lambda^2 + omega^2)). $
    - *(c) 直流分量加余弦分量*：$R_X (tau) = 1 / 2 (1 + cos(omega_0 tau))$。直接叠加 $1 arrow.l.r 2 pi delta(omega)$ 与 $cos(omega_0 tau) arrow.l.r pi [delta(omega - omega_0) + delta(omega + omega_0)]$：
      $ S_X (omega)
        = pi delta(omega) + pi / 2 [delta(omega - omega_0) + delta(omega + omega_0)]
        = pi / 2 [2 delta(omega) + delta(omega - omega_0) + delta(omega + omega_0)]. $
]

=== 白噪声

==== 理想白噪声

均值为 $0$、功率谱密度在全频轴上为正常数的广义平稳过程称为*理想白噪声*（类比白光包含所有频率且均匀分布）：
$ S_N (omega) = (N_0) / 2 quad (omega in RR)
  quad arrow.l.r quad
  R_N (tau) = 1 / (2 pi) integral_(-oo)^(+oo) (N_0) / 2 e^(i omega tau) dif omega = (N_0) / 2 delta(tau). $
*注*：
+ 其平均功率 $Psi_N^2 = R_N (0) = +oo$，故理想白噪声并非物理可实现过程，而是理想化数学模型（当实际噪声带宽远大于系统有用频带且谱密度近似平坦时可作白噪声处理）。
+ “白噪声”仅限定二阶谱结构，不限制概率分布（若同时为高斯过程则称*高斯白噪声*）。
+ 与第 H 章呼应：维纳过程的广义微分 $W'(t)$ 的相关函数正是 $sigma^2 delta(t - s)$，即强度 $N_0 = 2 sigma^2$ 的高斯白噪声。

==== 限带白噪声

功率谱密度仅在有限频带内为正常数 $S_0$（常写作 $(N_0) / 2$）、频带外为 $0$：
+ #[*低通型*：$S_X (omega) = S_0 bold(1)_(abs(omega) leq W)$（$W > 0$）。反变换得：
    $ R_X (tau)
      = 1 / (2 pi) integral_(-W)^W S_0 e^(i omega tau) dif omega
      = (S_0) / (2 pi) dot (e^(i W tau) - e^(-i W tau)) / (i tau)
      = (W S_0) / pi dot (sin(W tau)) / (W tau), $
    其中 $tau = 0$ 处取极限 $R_X (0) = (W S_0) / pi$。特别地，在 $tau = (k pi) / W$（$k = plus.minus 1, plus.minus 2, dots.c$）处 $R_X (tau) = 0$，即相隔这些周期的采样互不相关；且当 $W -> +oo$ 时归一化相关函数 $(R_X (tau)) / (R_X (0)) = (sin(W tau)) / (W tau)$ 逐点趋于 $bold(1)_(tau = 0)$（教材习题 9 \#7）。
]
+ #[*带通型*：$S_X (omega) = S_0 bold(1)_(omega_0 - W / 2 < abs(omega) < omega_0 + W / 2)$（$omega_0 > W / 2 > 0$）。利用偶函数余弦反变换及和差化积：
    $ R_X (tau)
      &= (S_0) / pi integral_(omega_0 - W / 2)^(omega_0 + W / 2) cos(omega tau) dif omega \
      &= (S_0) / (pi tau) [sin((omega_0 + W / 2) tau) - sin((omega_0 - W / 2) tau)] \
      &= (2 S_0) / (pi tau) sin((W tau) / 2) cos(omega_0 tau)
      = (W S_0) / pi dot (sin(W tau / 2)) / (W tau / 2) cos(omega_0 tau). $
    （*教材勘误提示*：教材 p. 216 将此式末尾的 $cos(omega_0 tau)$ 误印为 $sin(omega_0 tau)$；显然由 $R_X (0) = (W S_0) / pi > 0$ 及 $R_X (tau)$ 为偶函数知必为 $cos(omega_0 tau)$，与 PPT 8.2 Slide 19 一致。）
]

=== 复平稳过程的功率谱密度

设 ${Z(t)}$ 为复平稳过程，自相关函数 $R_Z (tau) = E[Z(t) overline(Z(t + tau))]$ 绝对可积，定义：
$ S_Z (omega) := integral_(-oo)^(+oo) R_Z (tau) e^(-i omega tau) dif tau, \
  R_Z (tau) = 1 / (2 pi) integral_(-oo)^(+oo) S_Z (omega) e^(i omega tau) dif omega. $

*性质*：$S_Z (omega)$ 是 $omega$ 的*实值函数*（但一般不再是偶函数，因 $R_Z (tau)$ 为复值）。

#proof()[
    利用复平稳过程自相关函数的 Hermitian 共轭对称性 $overline(R_Z (tau)) = R_Z (-tau)$，并做代换 $u = -tau$：
    $ overline(S_Z (omega))
      = integral_(-oo)^(+oo) overline(R_Z (tau)) e^(i omega tau) dif tau
      = integral_(-oo)^(+oo) R_Z (-tau) e^(i omega tau) dif tau
      = integral_(-oo)^(+oo) R_Z (u) e^(-i omega u) dif u
      = S_Z (omega). $
    故 $S_Z (omega) in RR$。
]

== 联合平稳过程的互谱密度

=== 定义

设 ${X(t)}, {Y(t)}$ 为联合平稳过程，记互相关函数为 $R_(X Y) (tau) := E[X(t) Y(t + tau)]$（实过程；复过程时取 $E[overline(X(t)) Y(t + tau)]$）。若 $R_(X Y) (tau)$ 绝对可积，称其傅里叶变换为 $X(t)$ 与 $Y(t)$ 的*互谱密度*：
$ S_(X Y) (omega) := integral_(-oo)^(+oo) R_(X Y) (tau) e^(-i omega tau) dif tau, \
  S_(Y X) (omega) := integral_(-oo)^(+oo) R_(Y X) (tau) e^(-i omega tau) dif tau. $

*截尾极限表示*（与上述 $R_(X Y) (tau) = E[X(t) Y(t + tau)]$ 约定严格一致）：
$ S_(X Y) (omega) = lim_(T -> +oo) 1 / (2 T) E[ overline(F_X (omega, T)) F_Y (omega, T) ], $
验证如下：
$ &quad lim_(T -> +oo) 1 / (2 T) E[ (integral_(-T)^T overline(X(t_1)) e^(i omega t_1) dif t_1) (integral_(-T)^T Y(t_2) e^(-i omega t_2) dif t_2) ] \
  &= lim_(T -> +oo) 1 / (2 T) integral_(-T)^T integral_(-T)^T R_(X Y) (t_2 - t_1) e^(-i omega (t_2 - t_1)) dif t_1 dif t_2 \
  &= lim_(T -> +oo) integral_(-2 T)^(2 T) (1 - abs(tau) / (2 T)) R_(X Y) (tau) e^(-i omega tau) dif tau
  = integral_(-oo)^(+oo) R_(X Y) (tau) e^(-i omega tau) dif tau. $

*符号约定注记*：若另一套教材采用相反顺序 $tilde(R)_(X Y) (tau) := E[X(t + tau) Y(t)]$（即 $tilde(R)_(X Y) (tau) = R_(Y X) (tau)$），则截尾表示相应变为 $tilde(S)_(X Y) (omega) = lim_(T -> +oo) 1 / (2 T) E[F_X (omega, T) overline(F_Y (omega, T))]$，且与本笔记 $S_(X Y) (omega)$ 互为共轭（即 $S_(Y X)$）。原教材式 (9.3.1)/(9.4.11) 与式 (9.4.9)/例 9.4.2 之间即存在这两种约定混用；本笔记全程严格统一采用 $R_(X Y) (tau) = E[X(t) Y(t + tau)]$，确保前后公式 100% 自洽。

=== 性质

设 ${X(t)}, {Y(t)}$ 为联合平稳实过程：
+ #[*傅里叶变换对*：
    $ R_(X Y) (tau) = 1 / (2 pi) integral_(-oo)^(+oo) S_(X Y) (omega) e^(i omega tau) dif omega, quad
      R_(Y X) (tau) = 1 / (2 pi) integral_(-oo)^(+oo) S_(Y X) (omega) e^(i omega tau) dif omega. $
]
+ #[*共轭对称性*：$S_(X Y) (omega) = overline(S_(Y X) (omega)) = S_(Y X) (-omega)$（一般互谱密度为复值函数，既非实也非偶）。]
+ #[*截尾极限表示*：$S_(X Y) (omega) = lim_(T -> +oo) 1 / (2 T) E[ overline(F_X (omega, T)) F_Y (omega, T) ]$（已于定义中验证；对实过程亦可写成 $lim_(T -> +oo) 1 / (2 T) E[F_X (-omega, T) F_Y (omega, T)]$）。]
+ #[*互谱不等式（PPT 8.3 Slide 5）*：$abs(S_(X Y) (omega))^2 leq S_X (omega) S_Y (omega)$。]
+ #[*实部偶、虚部奇*：$Re[S_(X Y) (omega)]$ 为 $omega$ 的偶函数，$Im[S_(X Y) (omega)]$ 为 $omega$ 的奇函数。]
+ #[*不相关过程的互谱密度（PPT 8.3 Slide 7）*：若 ${X(t)}$ 与 ${Y(t)}$ 互不相关（即 $R_(X Y) (tau) equiv mu_X mu_Y$），则
    $ S_(X Y) (omega) = S_(Y X) (omega) = 2 pi mu_X mu_Y delta(omega). $
    特别地，若至少其一零均值，则 $S_(X Y) (omega) equiv 0$。
]

#proof()[
    *(2)* 由 $R_(X Y) (tau) = R_(Y X) (-tau)$ 及代换 $u = -tau$：
    $ S_(X Y) (omega)
      &= integral_(-oo)^(+oo) R_(Y X) (-tau) e^(-i omega tau) dif tau
      = integral_(-oo)^(+oo) R_(Y X) (u) e^(i omega u) dif u
      = S_(Y X) (-omega) \
      &= overline(integral_(-oo)^(+oo) R_(Y X) (u) e^(-i omega u) dif u)
      = overline(S_(Y X) (omega)). $

    *(4)* 由截尾表示与柯西–施瓦兹不等式：
    $ abs(S_(X Y) (omega))^2
      &= lim_(T -> +oo) 1 / (4 T^2) abs(E[ overline(F_X (omega, T)) F_Y (omega, T) ])^2 \
      &leq lim_(T -> +oo) 1 / (4 T^2) E[ abs(F_X (omega, T))^2 ] E[ abs(F_Y (omega, T))^2 ]
      = S_X (omega) S_Y (omega). $
    *几何解释*：这正是柯西–施瓦兹不等式在频率 $omega$ 处的体现。比值 $gamma_(X Y)^2 (omega) := (abs(S_(X Y) (omega))^2) / (S_X (omega) S_Y (omega)) in [0, 1]$ 称为*相干函数（平方相干性）*，刻画了两个过程在特定频率 $omega$ 上线性相关的紧密程度（类似相关系数的平方）。

    *(5)* 将 $e^(-i omega tau) = cos(omega tau) - i sin(omega tau)$ 代入定义：
    $ S_(X Y) (omega)
      = integral_(-oo)^(+oo) R_(X Y) (tau) cos(omega tau) dif tau
        - i integral_(-oo)^(+oo) R_(X Y) (tau) sin(omega tau) dif tau. $
    因 $R_(X Y) (tau)$ 为实函数，$cos(omega tau)$ 关于 $omega$ 为偶函数，$sin(omega tau)$ 关于 $omega$ 为奇函数，故 $Re[S_(X Y) (omega)]$ 为偶、$Im[S_(X Y) (omega)]$ 为奇。

    *(6)* 当 $X(t), Y(t)$ 互不相关时，$R_(X Y) (tau) = E[X(t)] E[Y(t + tau)] = mu_X mu_Y$，由 $1 arrow.l.r 2 pi delta(omega)$ 立即得
    $ S_(X Y) (omega) = integral_(-oo)^(+oo) mu_X mu_Y e^(-i omega tau) dif tau = 2 pi mu_X mu_Y delta(omega) = S_(Y X) (omega). $
]

*推论（平稳过程线性叠加的谱密度，教材习题 9 \#9）*：
- 若 $X(t), Y(t)$ 联合平稳且 $Z(t) = X(t) + Y(t)$，则对 $R_Z (tau) = R_X (tau) + R_(X Y) (tau) + R_(Y X) (tau) + R_Y (tau)$ 作傅氏变换得
  $ S_Z (omega) = S_X (omega) + S_(X Y) (omega) + S_(Y X) (omega) + S_Y (omega)
    = S_X (omega) + S_Y (omega) + 2 Re[S_(X Y) (omega)]. $
- 若 $X_1 (t), dots.c, X_N (t)$ 平稳且*两两正交*（$E[X_j (t) X_k (t + tau)] = 0$，$j != k$），则 $Z(t) = sum_(k=1)^N alpha_k X_k (t)$ 满足
  $ S_Z (omega) = sum_(k=1)^N alpha_k^2 S_(X_k) (omega) $
  （即两两正交的平稳过程叠加时，功率谱直接相加——无穷维勾股定理）。

=== 例题

#example()[（PPT 8.3 例 3.12：相移随机振动过程的互谱密度）
    设 $X(t) = A sin(omega_0 t + Theta)$，$Y(t) = B sin(omega_0 t - phi.alt + Theta)$（$A, B, omega_0, phi.alt$ 为常数，$Theta tilde U(0, 2 pi)$）。由平稳过程章例题知 $X, Y$ 联合平稳且
    $ R_(X Y) (tau) = (A B) / 2 cos(omega_0 tau - phi.alt). $
    利用欧拉公式求互谱密度：
    $ S_(X Y) (omega)
      &= (A B) / 4 integral_(-oo)^(+oo) (e^(i (omega_0 tau - phi.alt)) + e^(-i (omega_0 tau - phi.alt))) e^(-i omega tau) dif tau \
      &= (A B) / 4 [ e^(-i phi.alt) integral_(-oo)^(+oo) e^(-i (omega - omega_0) tau) dif tau
         + e^(i phi.alt) integral_(-oo)^(+oo) e^(-i (omega + omega_0) tau) dif tau ] \
      &= (pi A B) / 2 [ e^(-i phi.alt) delta(omega - omega_0) + e^(i phi.alt) delta(omega + omega_0) ]. $
    直观解释：互谱的模长给出两信号在 $plus.minus omega_0$ 上的共同幅度强度，而两信号间的*相位差 $phi.alt$ 被完整编码在了互谱的复辐角 $e^(minus.plus i phi.alt)$ 中*！
]

#example()[（教材例 9.3.1：单边指数互相关函数）
    设 $R_(X Y) (tau) = cases(9 e^(-3 tau)\, quad &tau geq 0, 0\, quad &tau < 0)$，求 $S_(X Y) (omega)$ 与 $S_(Y X) (omega)$。

    解：
    $ S_(X Y) (omega)
      = 9 integral_0^(+oo) e^(-(3 + i omega) tau) dif tau
      = 9 / (3 + i omega), \
      S_(Y X) (omega)
      = S_(X Y) (-omega) = overline(S_(X Y) (omega))
      = 9 / (3 - i omega). $
    可见 $Re[S_(X Y) (omega)] = 27 / (9 + omega^2)$ 为偶函数，$Im[S_(X Y) (omega)] = (-9 omega) / (9 + omega^2)$ 为奇函数。
]

#example()[（教材例 9.3.2：有限频带线性互谱反求互相关）
    设 $S_(X Y) (omega) = cases(a + i (b omega) / C\, quad &abs(omega) < C, 0\, quad &"其他")$（$C > 0$，$a, b in RR$），求 $R_(X Y) (tau)$。

    解：当 $tau = 0$ 时（奇函数 $omega$ 在对称区间积分为 $0$）：
    $ R_(X Y) (0) = 1 / (2 pi) integral_(-C)^C (a + i (b omega) / C) dif omega = (a C) / pi. $
    当 $tau != 0$ 时，第二项用分部积分：
    $ R_(X Y) (tau)
      &= a / (2 pi) integral_(-C)^C e^(i omega tau) dif omega
         + (i b) / (2 pi C) integral_(-C)^C omega e^(i omega tau) dif omega \
      &= (a sin(C tau)) / (pi tau)
         + (i b) / (2 pi C) lr([ (omega e^(i omega tau)) / (i tau) - (e^(i omega tau)) / (i^2 tau^2) ]|)_(omega=-C)^C \
      &= (a sin(C tau)) / (pi tau)
         + b / (2 pi C tau) [ C (e^(i C tau) + e^(-i C tau)) + i / tau (e^(i C tau) - e^(-i C tau)) ] \
      &= (a sin(C tau)) / (pi tau)
         + (b [C tau cos(C tau) - sin(C tau)]) / (pi C tau^2) \
      &= 1 / (pi C tau^2) [(a C tau - b) sin(C tau) + b C tau cos(C tau)]. $
]

== 线性系统中的平稳过程

=== 线性时不变系统

将确定性系统视作算子 $L$，输入 $x(t)$ 产生输出 $y(t) = L[x(t)]$。
- *线性性*：对任意常数 $alpha, beta$ 及任意输入 $x_1, x_2$，$L[alpha x_1 (t) + beta x_2 (t)] = alpha L[x_1 (t)] + beta L[x_2 (t)]$。
- *脉冲响应函数*：由 $delta$-函数筛选性 $x(t) = integral_(-oo)^(+oo) x(tau) delta(t - tau) dif tau$ 及线性性（可交换积分与 $L$），定义*脉冲响应函数* $h(t, tau) := L[delta(t - tau)]$，则 $y(t) = integral_(-oo)^(+oo) x(tau) h(t, tau) dif tau$。
- *时不变性*：若系统响应只依赖于输入施加后经过的时间，即 $h(t, tau) = h(t - tau)$，称为*线性时不变（LTI）系统*，输入输出满足卷积关系：
  $ y(t) = (x ast.op h)(t) = integral_(-oo)^(+oo) x(tau) h(t - tau) dif tau = integral_(-oo)^(+oo) h(u) x(t - u) dif u. $
- *稳定性（BIBO 稳定）*：$integral_(-oo)^(+oo) abs(h(t)) dif t < +oo$（保证有界输入产生有界输出，并保证后续随机积分存在）。
- *频率响应函数*：定义 $H(omega) := scr(F)(h(t)) = integral_(-oo)^(+oo) h(t) e^(-i omega t) dif t$。由卷积定理得频域代数关系：
  $ Y(omega) = H(omega) X(omega). $

*线性代数特征函数解释*：将纯复指数信号 $x(t) = e^(i omega t)$ 输入 LTI 系统，计算其输出：
$ L[e^(i omega t)]
  = integral_(-oo)^(+oo) h(u) e^(i omega (t - u)) dif u
  = (integral_(-oo)^(+oo) h(u) e^(-i omega u) dif u) e^(i omega t)
  = H(omega) e^(i omega t). $
这说明：*复指数族 ${e^(i omega t)}$ 是任意 LTI 系统的特征函数，频率响应 $H(omega)$ 正是对应的特征值！* 因此，傅里叶变换相当于找到了一组把卷积算子 $L$ *完全对角化*的特征基：在频域中，各频率成分互不耦合，系统对每个频率成分 $omega$ 仅独立地乘以复增益 $H(omega)$（于是功率谱自然乘以特征值的模平方 $abs(H(omega))^2$）。

*常见一阶电路系统的 $H(omega)$ 与 $h(t)$ 速查表（教材表 9-1，$t < 0$ 时 $h(t) = 0$）*：

#align(center)[
#table(
    columns: (auto, auto, auto, auto),
    align: (center, left, center, center),
    inset: 6pt,
    table.header([*类型*], [*电路结构*], [*频率响应 $H(omega)$*], [*脉冲响应 $h(t)$（$t geq 0$）*]),
    [(a)], [RC 低通（串联 $R$，$C$ 两端输出）], [$1 / (1 + i omega R C)$], [$1 / (R C) e^(-t / (R C))$],
    [(b)], [CR 高通/微分（串联 $C$，$R$ 两端输出）], [$(i omega R C) / (1 + i omega R C)$], [$delta(t) - 1 / (R C) e^(-t / (R C))$],
    [(c)], [LR 低通（串联 $L$，$R$ 两端输出）], [$R / (R + i omega L)$], [$R / L e^(-(R / L) t)$],
    [(d)], [RL 高通（串联 $R$，$L$ 两端输出）], [$(i omega L) / (R + i omega L)$], [$delta(t) - R / L e^(-(R / L) t)$],
)
]

=== 随机过程通过线性系统

*定理 9.4.1 & 9.4.2*：设实平稳过程 ${X(t), t in RR}$（均值 $mu_X$、自相关函数 $R_X (tau)$、功率谱密度 $S_X (omega)$）通过稳定的 LTI 系统（脉冲响应 $h(t)$、频率响应 $H(omega)$），输出为均方积分过程
$ Y(t) = integral_(-oo)^(+oo) h(u) X(t - u) dif u = integral_(-oo)^(+oo) X(tau) h(t - tau) dif tau. $
则输出 ${Y(t)}$ 也是*平稳过程*，且与输入 ${X(t)}$ *联合平稳*，满足：
+ #[$mu_Y = mu_X integral_(-oo)^(+oo) h(t) dif t = mu_X H(0)$；]
+ #[
    $ R_Y (tau)
      = integral_(-oo)^(+oo) integral_(-oo)^(+oo)
        h(tau_1) h(tau_2) R_X (tau + tau_1 - tau_2)
        dif tau_1 dif tau_2; $
]
+ #[$R_(X Y) (tau) = integral_(-oo)^(+oo) R_X (lambda) h(tau - lambda) dif lambda = (R_X ast.op h)(tau)$（从而 $R_(Y X) (tau) = R_(X Y) (-tau)$）；]
+ #[$S_Y (omega) = abs(H(omega))^2 S_X (omega)$；]
+ #[$S_(X Y) (omega) = H(omega) S_X (omega)$，$S_(Y X) (omega) = H(-omega) S_X (omega) = overline(H(omega)) S_X (omega)$。]

（*符号约定呼应*：在 $R_(X Y) (tau) = E[X(t) Y(t + tau)]$ 约定下，第 (3) 式为 $R_(X Y) = R_X ast.op h$，故第 (5) 式必然是 $S_(X Y) (omega) = H(omega) S_X (omega)$。若按教材式 (9.4.11) 改用 $tilde(R)_(X Y) (tau) = E[X(t + tau) Y(t)]$，则会写成 $tilde(S)_(X Y) (omega) = H(-omega) S_X (omega)$；事实上教材例 9.4.2 p. 223 反求 $R_(X Y) (tau)$ 时实际代入的仍是 $H(omega) S_X (omega)$。）

#proof()[
    *(1)* 利用稳定性与定理 8.4.5 交换期望与积分：
    $ mu_Y (t)
      = E[ integral_(-oo)^(+oo) h(u) X(t - u) dif u ]
      = integral_(-oo)^(+oo) h(u) E[X(t - u)] dif u
      = mu_X integral_(-oo)^(+oo) h(u) dif u
      = mu_X H(0), $
    为与 $t$ 无关的常数。

    *(2)* 交换期望与二重积分：
    $ R_Y (t, t + tau)
      &= E[ (integral_(-oo)^(+oo) h(tau_1) X(t - tau_1) dif tau_1) (integral_(-oo)^(+oo) h(tau_2) X(t + tau - tau_2) dif tau_2) ] \
      &= integral_(-oo)^(+oo) integral_(-oo)^(+oo) h(tau_1) h(tau_2) E[X(t - tau_1) X(t + tau - tau_2)] dif tau_1 dif tau_2 \
      &= integral_(-oo)^(+oo) integral_(-oo)^(+oo) h(tau_1) h(tau_2) R_X (tau + tau_1 - tau_2) dif tau_1 dif tau_2, $
    仅依赖于 $tau$，故 ${Y(t)}$ 为平稳过程。（由稳定性条件及 $abs(R_X (dot)) leq R_X (0)$ 知上述二重积分绝对收敛，从而 $E[Y^2 (t)] = R_Y (0) leq R_X (0) (integral_(-oo)^(+oo) abs(h(u)) dif u)^2 < +oo$。）

    *(3)* 同样交换期望与积分，并作代换 $lambda = tau - u$：
    $ R_(X Y) (t, t + tau)
      &= E[ X(t) integral_(-oo)^(+oo) h(u) X(t + tau - u) dif u ]
      = integral_(-oo)^(+oo) h(u) R_X (tau - u) dif u \
      &= integral_(-oo)^(+oo) R_X (lambda) h(tau - lambda) dif lambda
      = (R_X ast.op h)(tau), $
    仅依赖于 $tau$，故 ${X(t)}$ 与 ${Y(t)}$ 联合平稳。

    *(4)* 对第 (2) 式作傅里叶变换，内层对 $tau$ 积分并作代换 $lambda = tau + tau_1 - tau_2$（即 $tau = lambda - tau_1 + tau_2$）：
    $ S_Y (omega)
      &= integral_(-oo)^(+oo) integral_(-oo)^(+oo) h(tau_1) h(tau_2) [ integral_(-oo)^(+oo) R_X (tau + tau_1 - tau_2) e^(-i omega tau) dif tau ] dif tau_1 dif tau_2 \
      &= (integral_(-oo)^(+oo) h(tau_1) e^(i omega tau_1) dif tau_1)
         (integral_(-oo)^(+oo) h(tau_2) e^(-i omega tau_2) dif tau_2)
         (integral_(-oo)^(+oo) R_X (lambda) e^(-i omega lambda) dif lambda) \
      &= overline(H(omega)) H(omega) S_X (omega)
      = abs(H(omega))^2 S_X (omega). $

    *(5)* 对第 (3) 式 $R_(X Y) (tau) = (R_X ast.op h)(tau)$ 直接应用傅里叶卷积定理：
    $ S_(X Y) (omega) = scr(F)(R_X ast.op h)(omega) = H(omega) S_X (omega). $
    再由互谱共轭对称性 $S_(Y X) (omega) = overline(S_(X Y) (omega)) = S_(X Y) (-omega)$ 得
    $ S_(Y X) (omega) = overline(H(omega)) S_X (omega) = H(-omega) S_X (omega). $
]

*推论（与第 H 章均方导数的呼应）*：理想微分系统 $Y(t) = X'(t)$ 对应的频率响应为 $H(omega) = i omega$（由微分性质 $f' arrow.l.r i omega F$），故
$ S_(X') (omega) = abs(i omega)^2 S_X (omega) = omega^2 S_X (omega). $
这与 $R_(X') (tau) = -R_X'' (tau)$ 两边取傅里叶变换得 $S_(X') (omega) = -(i omega)^2 S_X (omega) = omega^2 S_X (omega)$ 完全吻合！

=== 典型例题

#example()[（PPT 8.4 例 / 教材例 9.4.1 & 9.4.2：白噪声通过 RC 低通电路，双解对比）
    理想白噪声电压 $X(t)$（$mu_X = 0$，$R_X (tau) = (N_0) / 2 delta(tau)$，$S_X (omega) = (N_0) / 2$）输入一阶 RC 低通电路，脉冲响应为 $h(t) = alpha e^(-alpha t) bold(1)_(t geq 0)$（其中 $alpha = 1 / (R C) > 0$）。求：(1) 输出自相关函数 $R_Y (tau)$；(2) 输出平均功率 $Psi_Y^2$；(3) 互相关函数 $R_(X Y) (tau)$ 与 $R_(Y X) (tau)$。

    *方法一（时域法）*：
    - *(1)* 代入定理 9.4.1(2) 并用 $delta$-函数筛选：
      $ R_Y (tau)
        &= (N_0) / 2 integral_(-oo)^(+oo) h(tau_1) [ integral_(-oo)^(+oo) h(tau_2) delta(tau + tau_1 - tau_2) dif tau_2 ] dif tau_1 \
        &= (N_0) / 2 integral_(-oo)^(+oo) h(tau_1) h(tau + tau_1) dif tau_1
        = (alpha N_0) / 2 integral_0^(+oo) e^(-alpha tau_1) h(tau + tau_1) dif tau_1. $
      作代换 $u = tau + tau_1$：
      $ R_Y (tau)
        = (alpha N_0) / 2 e^(alpha tau) integral_tau^(+oo) e^(-alpha u) h(u) dif u
        = cases(
            (alpha^2 N_0) / 2 e^(alpha tau) integral_0^(+oo) e^(-2 alpha u) dif u\, quad &tau < 0,
            (alpha^2 N_0) / 2 e^(alpha tau) integral_tau^(+oo) e^(-2 alpha u) dif u\, quad &tau geq 0,
          )
        = (alpha N_0) / 4 e^(-alpha abs(tau)). $
    - *(2)* $Psi_Y^2 = E[Y^2 (t)] = R_Y (0) = (alpha N_0) / 4$。
    - *(3)* 代入定理 9.4.1(3)：
      $ R_(X Y) (tau)
        = integral_(-oo)^(+oo) (N_0) / 2 delta(lambda) h(tau - lambda) dif lambda
        = (N_0) / 2 h(tau)
        = cases((alpha N_0) / 2 e^(-alpha tau)\, quad &tau geq 0, 0\, quad &tau < 0), $
      且 $R_(Y X) (tau) = R_(X Y) (-tau) = cases(0\, quad &tau geq 0, (alpha N_0) / 2 e^(alpha tau)\, quad &tau < 0)$。

    *方法二（频域法）*：由 $H(omega) = alpha / (alpha + i omega)$ 得 $abs(H(omega))^2 = (alpha^2) / (alpha^2 + omega^2)$，故
    $ S_Y (omega) &= abs(H(omega))^2 S_X (omega) = (N_0 alpha^2) / (2 (alpha^2 + omega^2))
      = (2 dot ((alpha N_0) / 4) dot alpha) / (alpha^2 + omega^2), \
      S_(X Y) (omega) &= H(omega) S_X (omega) = (alpha N_0) / (2 (alpha + i omega)), \
      S_(Y X) (omega) &= H(-omega) S_X (omega) = (alpha N_0) / (2 (alpha - i omega)). $
    利用常用变换对直接反变换（无需做繁琐的二重卷积！）：
    - *(1)* $R_Y (tau) = (alpha N_0) / 4 e^(-alpha abs(tau))$；
    - *(2)* $Psi_Y^2 = R_Y (0) = (alpha N_0) / 4$；
    - *(3)* $R_(X Y) (tau) = (alpha N_0) / 2 e^(-alpha tau) bold(1)_(tau geq 0)$，$R_(Y X) (tau) = (alpha N_0) / 2 e^(alpha tau) bold(1)_(tau leq 0)$。

    *直观点评*：频域法几乎一步到位，并清晰展示了物理图景——RC 低通滤波器把总功率无限的理想白噪声“修剪”成了总功率有限（$N_0 / (4 R C)$）、具有指数衰减记忆（相关时间约为 $R C$）的平稳过程（即 Ornstein–Uhlenbeck 过程）。
]

#example()[（教材例 9.4.3：白噪声通过 CR 微分/高通电路）
    理想白噪声 $S_X (omega) = (N_0) / 2$ 输入一阶 CR 微分电路（表 9-1 类型 (b)，$alpha = 1 / (R C)$），其频率响应为 $H(omega) = (i omega) / (alpha + i omega)$。求输出自相关函数 $R_Y (tau)$。

    解：
    $ S_Y (omega)
      = abs(H(omega))^2 S_X (omega)
      = (N_0) / 2 dot (omega^2) / (alpha^2 + omega^2)
      = (N_0) / 2 ( 1 - (alpha^2) / (alpha^2 + omega^2) ). $
    分别反变换（$1 / (2 pi) integral e^(i omega tau) dif omega = delta(tau)$ 与 $(2 A alpha) / (alpha^2 + omega^2) arrow.l.r A e^(-alpha abs(tau))$）：
    $ R_Y (tau) = (N_0) / 2 delta(tau) - (alpha N_0) / 4 e^(-alpha abs(tau)). $
    物理意义：高通/微分电路保留了高频白噪声分量（表现为 $(N_0) / 2 delta(tau)$），仅扣除了被 RC 低通部分滤走的那一份指数相关分量。
]