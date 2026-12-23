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

== 均方收敛

=== 定义

设二阶矩随机序列 ${X_n, n = 1, 2, dots.c}$ 与随机变量 $X$ 满足 $E[|X|^2] < oo$。若
$ lim_(n -> oo) E(|X_n - X|^2) = 0, $
则称 ${X_n}$ 均方收敛于 $X$，记作 $"l.i.m"_(n -> oo) X_n = X$（limit in mean）。

=== 均方极限的性质

设 $E[X_n^2] < oo, E[Y_n^2] < oo$：
+ #[若 $"l.i.m"_(n -> oo) X_n = X$，则 $E[X^2] < oo$。]
+ #[唯一性（均方意义下）：若 $"l.i.m"_(n -> oo) X_n = X$ 且 $"l.i.m"_(n -> oo) X_n = Y$，则 $E[(X - Y)^2] = 0$。]
+ #[线性性：若 $"l.i.m"_(n -> oo) X_n = X, "l.i.m"_(n -> oo) Y_n = Y$，则 $"l.i.m"_(n -> oo) (alpha X_n + beta Y_n) = alpha X + beta Y$。]

=== 与期望的关系

若 $"l.i.m"_(n -> oo) X_n = X$，$"l.i.m"_(n -> oo) Y_n = Y$，则：
+ #[$lim_(n -> oo) E(X_n) = E(X)$（即 $lim E = E "l.i.m"$）；]
+ #[$lim_(n -> oo) E(X_n^2) = E(X^2)$；]
+ #[$lim_(n, m -> oo) E(X_n Y_m) = E(X Y)$。]

=== 均方收敛准则

设 $E[X_n^2] < oo$，以下条件等价：
+ #[存在 $X$ 使得 $"l.i.m"_(n -> oo) X_n = X$；]
+ #[存在实数 $C$ 使得 $lim_(n, m -> oo) E(X_n X_m) = C$；]
+ #[$lim_(n, m -> oo) E|X_n - X_m|^2 = 0$（柯西准则）。]

== 均方连续

=== 定义

设 ${X(t), t in T}$ 为二阶矩过程。若对某 $t_0 in T$ 有
$ "l.i.m"_(t -> t_0) X(t) = X(t_0) quad ("即" lim_(h -> 0) E|X(t_0 + h) - X(t_0)|^2 = 0), $
则称 ${X(t)}$ 在 $t_0$ 处均方连续；若对任意 $t in T$ 均方连续，则称在 $T$ 上均方连续。

=== 与期望函数的关系

若 ${X(t), t in T}$ 在 $T$ 上均方连续，则其期望函数 $mu_X (t) = E[X(t)]$ 在 $T$ 上连续。

=== 与自相关函数的关系

- 定理：${X(t), t in T}$ 在 $t in T$ 处均方连续 $iff$ 其自相关函数 $R_X (s, t) = E[X(s) X(t)]$ 在 $(t, t)$ 点连续。
- 推论：若 $R_X (s, t)$ 在一切 $(t, t)$ 点连续，则在一切 $(s, t)$ 点连续。

== 均方积分

=== 定义与推广

设 ${X(t), t in T}$ 为二阶矩过程，$[a, b] subset T$，$f(t)$ 为 $[a, b]$ 上的普通实值函数。对任意分划 $Delta: a = t_0 < t_1 < dots.c < t_n = b$，任取 $u_j in [t_(j-1), t_j]$，记 $Delta t_j = t_j - t_(j-1)$，$|Delta| = max_j Delta t_j$。若存在与分划和选点无关的随机变量 $Y$ 使得
$ "l.i.m"_(|Delta| -> 0) sum_(j=1)^n f(u_j) X(u_j) Delta t_j = Y, $
则称 $f(t) X(t)$ 在 $[a, b]$ 上均方可积，记作 $Y = integral_a^b f(t) X(t) dif t$。

推广：
+ #[$f(t)$ 可推广为复值函数（按复模定义均方收敛）；]
+ #[$f(t)$ 可推广为二元函数 $h(s, t)$，定义新的随机过程 $Y(s) = integral_a^b h(s, t) X(t) dif t$；]
+ #[积分区间可推广为 $[a, +oo)$ 或 $(-oo, +oo)$。]

=== 与期望、相关函数的关系

设 ${X(t)}$ 为随机过程，$f(t), g(t)$ 为 $[a, b]$ 上的实值连续函数，则积分与期望可交换次序：
+ #[$E[integral_a^b f(t) X(t) dif t] = integral_a^b f(t) mu_X (t) dif t$；]
+ #[
    $ &quad E[integral_a^b f(s) X(s) dif s integral_a^b g(t) X(t) dif t] \
      &= integral_a^b integral_a^b f(s) g(t) R_X (s, t) dif s dif t. $
]

（复值函数情形下，第 (2) 式中将 $g(t)$ 替换为其共轭 $overline(g(t))$。）

= 平稳过程

== 定义

motivation: if cannot find d.f. of $X$

try to find:
- #[
    $E(X(t)) = M_X (t)$
]
- #[
    $cov_X (s, t) = E(X(s) X(t)) - E(X(s)) E(X(t))$
]

因此关键是 $E X$ 和 $E(X_s X_t)$

=== 严平稳过程

对任意正整数 $n$，任意 $t_1, dots.c, t_n in T$ 及任意 $h$（满足 $t_k + h in T$），$(X(t_1), dots.c, X(t_n))$ 与 $(X(t_1 + h), dots.c, X(t_n + h))$ 具有相同的联合分布函数。

=== 宽平稳过程

（宽）平稳过程：
- #[
    $forall t$，$E(X^2 (t))$ 存在 i.e. 二阶矩过程
]
- #[
    $M_X (t)$ 是关于 $t$ 的常值函数（记作 $mu_X$）
]
- #[
    $R_X (t, t + tau) := E(X(t) X(t + tau))$ 是只和 $tau$ 有关，和 $t$ 无关的函数（记作 $R_X (tau)$；离散时间记作 $R_X (m)$）。
]

维纳过程不是平稳过程。第三点不满足。

=== 高斯过程的平稳性

若 ${X(t)}$ 为高斯（正态）过程，则其为严平稳过程 $iff$ 其为宽平稳过程（因高斯过程的有限维分布完全由均值函数与自相关函数决定）。

== 相关函数

=== 自相关函数的性质

设平稳过程 ${X(t)}$ 的自相关函数为 $R_X (tau)$：
+ #[$R_X (0) = E[X^2 (t)] geq 0$；]
+ #[偶函数：$R_X (-tau) = R_X (tau)$；]
+ #[有界性：$|R_X (tau)| leq R_X (0)$（柯西-施瓦兹不等式）；]
+ #[非负定性：对任意 $n$、任意实数 $a_1, dots.c, a_n$、任意 $t_1, dots.c, t_n in T$，有
    $ sum_(i=1)^n sum_(j=1)^n a_i a_j R_X (t_i - t_j) geq 0; $
]
+ #[周期性：若 $X(t) = X(t + k)$，则 $R_X (tau)$ 以 $k$ 为周期。]

#example()[
    $W = X + Y$，若 $X, Y$ 是平稳过程，则 $W$？

    非负可测函数的期望存在；$E[W^2] = E[(X + Y)^2] leq E[2X^2 + 2Y^2] < oo$。于是 $W$ 是二阶矩过程。
    进一步地，若 $X, Y$ 平稳相关（见下），则 $R_W (tau) = R_X (tau) + R_(X Y) (tau) + R_(X Y) (-tau) + R_Y (tau)$ 仅依赖于 $tau$，故 $W$ 也为平稳过程。
]

=== 联合平稳与互相关函数

设 ${X(t)}, {Y(t)}$ 为两个平稳过程。若互相关函数 $R_(X Y) (t, t + tau) = E[X(t) Y(t + tau)]$ 仅依赖于 $tau$，记作 $R_(X Y) (tau)$，则称二者平稳相关或联合平稳。

基本性质：
+ #[$R_(X Y) (tau) = R_(Y X) (-tau)$，不说明 $R_(X Y)$ / $R_(Y X)$ 的奇偶性；]
+ #[$|R_(X Y) (tau)| leq sqrt(R_X (0) R_Y (0)) leq 1/2 (R_X (0) + R_Y (0))$。]

=== 均方连续性与自相关函数的关系

设平稳过程 ${X(t), t in T}$ 的自相关函数为 $R_X (tau)$，则以下条件等价：
+ #[${X(t)}$ 在 $T$ 上均方连续；]
+ #[${X(t)}$ 在 $t = 0$ 处均方连续；]
+ #[$R_X (tau)$ 在 $tau = 0$ 处连续；]
+ #[$R_X (tau)$ 在 $T$ 上连续。]

== 各态历经性（遍历性）

=== 时间平均与定义

思想：用单条样本轨道的时间平均替代集合（统计）平均。定义时间均值与时间相关函数：
$ chevron.l X(t) chevron.r := lim_(T -> +oo) 1 / (2 T) integral_(-T)^T X(t) dif t, \
  chevron.l X(t) X(t + tau) chevron.r := lim_(T -> +oo) 1 / (2 T) integral_(-T)^T X(t) X(t + tau) dif t. $

定义（均方遍历性）：
+ #[设 ${X(t)}$ 为均方连续的平稳过程，若时间均值在均方意义下存在且 $chevron.l X(t) chevron.r = mu_X$，称关于均值具有遍历性。]
+ #[若对固定 $tau$，${X(t) X(t + tau)}$ 也为均方连续的平稳过程，且 $chevron.l X(t) X(t + tau) chevron.r = R_X (tau)$，称关于自相关函数具有遍历性。]
+ #[若 (1)、(2) 均成立，则称 ${X(t)}$ 为遍历过程。]

（注：定义在 $[0, +oo)$ 上的平稳过程，将积分区间替换为 $[0, T]$ 并除以 $T$。）

=== 均值遍历性定理

均方连续的平稳过程关于均值具有遍历性
$ iff lim_(T -> +oo) 1/T integral_0^(2 T) (1 - tau / (2 T)) [R_X (tau) - mu_X^2] dif tau = 0. $

- 推论 1：等价于 $lim_(T -> +oo) 1/T integral_0^(2 T) (1 - tau / (2 T)) R_X (tau) dif tau = mu_X^2$。
- 推论 2：若 $integral_(-oo)^(+oo) |R_X (tau)| dif tau < +oo$，则关于均值具有均方遍历性 $iff mu_X = 0$。

=== 自相关函数遍历性定理

设 ${X(t)}$ 均方连续平稳，且对给定 $tau$，${X(t) X(t + tau)}$ 也是均方连续的平稳过程，则 ${X(t)}$ 关于自相关函数具有遍历性
$ iff lim_(T -> +oo) 1/T integral_0^(2 T) (1 - tau_1 / (2 T)) [B(tau_1) - R_X^2 (tau)] dif tau_1 = 0, $
其中 $B(tau_1) = E[X(t) X(t + tau) X(t + tau_1) X(t + tau + tau_1)]$。

= 谱分析

== 功率谱密度

=== 时间函数的能谱密度

$scr(F)(x(t)) := $ $x(t)$ 的傅里叶变换

傅里叶变换是正交变换，线性映射，保距。

若 $x(t)$（$-oo < t < +oo$）绝对可积且满足狄利克雷条件，其傅里叶变换与反变换为
$ F(omega) &= integral_(-oo)^(+oo) x(t) e^(-i omega t) dif t, \
  x(t) &= 1 / (2 pi) integral_(-oo)^(+oo) F(omega) e^(i omega t) dif omega. $
巴塞瓦尔（Parseval）等式：
$ integral_(-oo)^(+oo) x^2 (t) dif t = 1 / (2 pi) integral_(-oo)^(+oo) |F(omega)|^2 dif omega, $
称 $S(omega) = |F(omega)|^2$ 为能谱密度。

=== 时间函数的功率谱密度

对总能量无限的函数，作截尾函数 $x_T (t) = x(t) bold(1)_(|t| leq T)$，其傅里叶变换记作 $F_T (omega)$。平均功率的谱表示为
$ &quad lim_(T -> +oo) 1 / (2 T) integral_(-T)^T x^2 (t) dif t \
  &= 1 / (2 pi) integral_(-oo)^(+oo) (lim_(T -> +oo) |F_T (omega)|^2 / (2 T)) dif omega. $

=== 随机过程的平均功率与功率谱密度

设 ${X(t), -oo < t < +oo}$ 为均方连续随机过程，截尾过程 $X_T (t) = X(t) bold(1)_(|t| leq T)$ 的傅里叶变换为 $F_X (omega, T) = integral_(-T)^T X(t) e^(-i omega t) dif t$。定义：
- 平均功率：$P = lim_(T -> +oo) 1 / (2 T) integral_(-T)^T E[X^2 (t)] dif t$（平稳过程时即 $R_X (0)$）；
- 功率谱密度（自谱密度）：
  $ S_X (omega) = lim_(T -> +oo) 1 / (2 T) E[|F_X (omega, T)|^2], $
  满足 $P = 1 / (2 pi) integral_(-oo)^(+oo) S_X (omega) dif omega$。

=== 平稳序列的谱密度

设 ${X_n, n = 0, plus.minus 1, plus.minus 2, dots.c}$ 为平稳序列，若 $sum_(m=-oo)^(+oo) |R_X (m)| < +oo$，定义其谱密度为
$ S_X (omega) = sum_(m=-oo)^(+oo) R_X (m) e^(-i m omega), quad omega in [-pi, pi]. $

== 功率谱密度的性质

=== 基本性质

+ #[$S_X (omega)$ 是 $omega$ 的实的、非负的偶函数；]
+ #[可积性：$integral_(-oo)^(+oo) S_X (omega) dif omega = 2 pi R_X (0) < +oo$；]
+ #[若 $S_X (omega)$ 为 $omega$ 的有理函数，则必为偶数次多项式之比，且 $S_0 > 0$，分母次数大于分子次数、无实根。]

=== 维纳-辛钦公式

若平稳过程 ${X(t)}$ 的自相关函数 $R_X (tau)$ 绝对可积（$integral_(-oo)^(+oo) |R_X (tau)| dif tau < +oo$），则 $R_X (tau)$ 与 $S_X (omega)$ 构成傅里叶变换对：
$ S_X (omega) = integral_(-oo)^(+oo) R_X (tau) e^(-i omega tau) dif tau, \
  R_X (tau) = 1 / (2 pi) integral_(-oo)^(+oo) S_X (omega) e^(i omega tau) dif omega. $
因二者均为偶函数，也可写成余弦变换形式：
$ S_X (omega) = 2 integral_0^(+oo) R_X (tau) cos(omega tau) dif tau, \
  R_X (tau) = 1 / pi integral_0^(+oo) S_X (omega) cos(omega tau) dif omega. $

=== 白噪声

==== 理想白噪声

均值为 $0$、功率谱密度在全频轴上为正常数的平稳过程：
$ S_N (omega) = N_0 / 2 quad (omega in RR), quad R_N (tau) = N_0 / 2 delta(tau). $

==== 限带白噪声

功率谱密度仅在有限频带上为正常数、频带外为 $0$：
- 低通型：$S_N (omega) = N_0 / 2 bold(1)_(|omega| leq W)$；
- 带通型：$S_N (omega) = N_0 / 2 bold(1)_(omega_0 - W/2 leq |omega| leq omega_0 + W/2)$。

=== 复平稳过程的功率谱密度

对复平稳过程 $Z(t)$，定义
$ S_Z (omega) &= integral_(-oo)^(+oo) R_Z (tau) e^(-i omega tau) dif tau, \
  R_Z (tau) &= 1 / (2 pi) integral_(-oo)^(+oo) S_Z (omega) e^(i omega tau) dif omega. $
此时 $S_Z (omega)$ 为实值（但未必是偶函数）。

== 联合平稳过程的互谱密度

=== 定义

设联合平稳过程 $X(t), Y(t)$ 的互相关函数 $R_(X Y) (tau)$ 绝对可积，称其傅里叶变换为互谱密度：
$ S_(X Y) (omega) = integral_(-oo)^(+oo) R_(X Y) (tau) e^(-i omega tau) dif tau. $

=== 性质

+ #[傅里叶变换对：$R_(X Y) (tau) = 1 / (2 pi) integral_(-oo)^(+oo) S_(X Y) (omega) e^(i omega tau) dif omega$；]
+ #[共轭对称性：$S_(X Y) (omega) = overline(S_(Y X) (omega)) = S_(Y X) (-omega)$；]
+ #[截尾表示：$S_(X Y) (omega) = lim_(T -> +oo) 1 / (2 T) E[F_X (omega, T) overline(F_Y (omega, T))]$。]

== 线性系统中的平稳过程

=== 线性时不变系统

用脉冲响应函数 $h(t)$ 描述线性时不变系统，输入 $x(t)$ 与输出 $y(t)$ 满足卷积关系：
$ y(t) = integral_(-oo)^(+oo) h(u) x(t - u) dif u. $
系统的频率响应函数为 $H(omega) = scr(F)(h(t)) = integral_(-oo)^(+oo) h(t) e^(-i omega t) dif t$。

=== 随机过程通过线性系统

设输入平稳过程 ${X(t)}$ 通过脉冲响应为 $h(t)$、频率响应为 $H(omega)$ 的线性时不变系统，输出为 ${Y(t)}$。则 ${Y(t)}$ 也是平稳过程，且与 ${X(t)}$ 联合平稳，满足：
+ #[$mu_Y = mu_X integral_(-oo)^(+oo) h(t) dif t$；]
+ #[
    $ R_Y (tau)
      = integral_(-oo)^(+oo) integral_(-oo)^(+oo)
        h(tau_1) h(tau_2) R_X (tau + tau_1 - tau_2)
        dif tau_1 dif tau_2; $
]
+ #[$R_(X Y) (tau) = integral_(-oo)^(+oo) R_X (lambda) h(tau - lambda) dif lambda$；]
+ #[$S_Y (omega) = |H(omega)|^2 S_X (omega)$；]
+ #[$S_(X Y) (omega) = H(omega) S_X (omega)$。]