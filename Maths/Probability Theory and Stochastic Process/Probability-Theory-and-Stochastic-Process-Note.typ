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
#example()[
    $N(T) tilde pi(lambda)$，求 $N(T) = 3$ 的情况下，$N(S), 0 < S < T$ 的条件分布。

    $N(S) in {0, 1, 2, 3} tilde b(3, S/T)$。

    $ P{N(S) = k | N(T) = 3} &= (P{N(S) = k, N(T) = 3})/(P{N(t) = 3}) = (P{N(S) = k, N(T) - N(S) = 3 - k})/(P{N(t) = 3})\
    &= (P{N(S) = k, N(T) - N(S) = 3 - k})/(P{N(t) = 3}) $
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
#example()[
    银行有两个柜台，每个柜台的服务时长独立同分布，均服从指数分布。当丙走进银行时，两个柜台均被占用（甲、乙）。问丙不是甲乙丙三人中最后一个离开的概率。


]
#example()[
    $X tilde "Exp"(1/1000)$，求 $P{X > 1000 + 10 | X > 1000}$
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
且 $phi_X (t)$ 关于 $t$ 一致连续。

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

== 基本概念

=== 定义

考虑离散时间参数随机过程 ${X_n, n in NN}$，其取值范围为非空可数集 $E$，称为*状态空间*（State Space），通常记为 $E = {a_0, a_1, a_2, dots.c}$ 或简记为 $E = {0, 1, 2, dots.c}$。$X_n = a$ 表示质点在 $n$ 时刻处于状态 $a$。

若对任意正整数 $n$、任意非负整数 $m$ 及任意 $0 leq t_1 < dots.c < t_k < m$ 和状态 $i_1, dots.c, i_k, i, j in E$（只要条件事件概率大于 $0$），均有
$ P{X_(n + m) = j | X_(t_1) = i_1, dots.c, X_(t_k) = i_k, X_m = i} = P{X_(n + m) = j | X_m = i} $
则称 ${X_n, n in NN}$ 为*马尔可夫链*（Markov Chain，简称*马氏链*），上述性质称为*马尔可夫性*（无后效性）。

等价刻画：
- #[
    一步全历史 $iff$ 一步任意历史 $iff$ 多步任意历史。即只需验证一步全历史条件：
    $ P{X_(m+1) = j | X_0 = i_0, dots.c, X_m = i} = P{X_(m+1) = j | X_m = i} $
]
- #[
    直观上，$P{"Future" | "Now", "Past"} equiv P{"Future" | "Now"}$。若记 $P_m {ast} := P{ast | X_m = i}$，则马氏性等价于在已知“现在”的条件下，“过去”与“未来”条件独立：
    $ P{"Future" inter "Past" | "Now"} = P{"Future" | "Now"} P{"Past" | "Now"} $
]

若 $X_n$ 的分布和之前 $k$ 个状态相关，可以把所有状态打包为联合状态，得到马氏链。

#example()[
    *赌徒破产模型*：初始甲有 $1$ 元，乙有 $9$ 元。抛硬币，正面则乙给甲 $1$ 元，反面则甲给乙 $1$ 元。不断重复，直至一方破产。求甲最后获得 $10$ 元的概率。

    记 $X_i$ 为第 $i$ 次抛硬币后甲手中的硬币增量，$Y_n = Y_0 + sum_(i=1)^n X_i$ 为 $n$ 时刻甲的赌资，状态空间 $E = {0, 1, dots.c, 10}$。所求即 $P{Y_(oo) = 10 | Y_0 = 1}$：
    $ P{Y_(oo) = 10 | Y_0 = 1} &= P{Y_(oo) = 10, Y_1 = 2 | Y_0 = 1} + P{Y_(oo) = 10, Y_1 = 0 | Y_0 = 1}\
    &= P{Y_1 = 2 | Y_0 = 1} P{Y_(oo) = 10 | Y_1 = 2, Y_0 = 1} + dots.c $
    $P{Y_(oo) = 10 | Y_1 = 2, Y_0 = 1} = P{Y_(oo) = 10 | Y_1 = 2}$ 要求过去对未来没有贡献，即*马尔可夫性*（反之，若规定连续两次正面多给 $1$ 元，则历史结果对未来有影响，等号不再成立）。

    $P{Y_(oo) = 10 | Y_1 = 2} = P{Y_(oo) = 10 | Y_0 = 2}$ 要求转移概率与时刻无关，即*时齐性*。

    于是得到线性方程组。记 $phi_i = P{Y_(oo) = 10 | Y_0 = i}$，即
    $ cases(phi_i = 1/2 phi_(i + 1) + 1/2 phi_(i - 1) quad (1 leq i leq 9), phi_0 = 0\, sp phi_10 = 1) $
    解得 $phi_i = i/10$，故所求概率为 $1/10$。

    #divider()

    另法（鞅）：显然 $E(X_i) = 0$，则 $E(Y_n | Y_0 = 1) = 1$；结合停时定理可得 $E(Y_(oo) | Y_0 = 1) = 1$。而时间充分长之后总有一方破产，即 $Y_(oo) in {0, 10}$，由期望定义
    $ 10 times P{Y_(oo) = 10 | Y_0 = 1} + 0 times (1 - P{Y_(oo) = 10 | Y_0 = 1}) = E(Y_(oo) | Y_0 = 1) = 1 $
    同样求得答案为 $1/10$。

    #divider()

    若求游戏轮数的期望 $tau_i = E[T | Y_0 = i]$，则满足差分方程
    $ cases(tau_i = 1 + 1/2 tau_(i - 1) + 1/2 tau_(i + 1) quad (1 leq i leq 9), tau_0 = tau_10 = 0) $
]

=== 转移概率与齐次马氏链

==== 转移概率

在 $m$ 时刻处于状态 $i$ 的条件下，在 $m + n$ 时刻转移到状态 $j$ 的条件概率称为*$n$ 步转移概率*，记为
$ P_(i j) (m, m + n) := P{X_(m + n) = j | X_m = i} $

基本性质：
- #[
    非负性：$P_(i j)(m, m + n) geq 0$；
]

- #[
    规范性：行和为 1
    
    $sum_(j in E) P_(i j)(m, m + n) = 1, sp forall n, m, i$（从 $i$ 出发必然到达 $E$ 中某一状态）。

    *列和*没有保证。
]

一般地，元素非负且每行元素之和为 $1$ 的（有限或可列维）矩阵称为随机矩阵（Stochastic Matrix）。

==== 齐次性

若对任意 $i, j in E$，一步转移概率与时刻 $m$ 无关，即
$ P_(i j) (n, n + 1) = P_(i j) (m, m + 1), quad forall n, m in NN $
则称转移概率具有平稳性，此时称马氏链是*齐次的*（Homogeneous）或*时齐的*。可简记一步转移概率为
$ p_(i j) := p_(i j) (1) = P_(i j) (m, m + 1) $

*定理*：若 ${X_n}$ 为齐次马氏链，则对任意正整数 $n$ 及任意 $i, j in E$，$n$ 步转移概率 $P_(i j)(m, m + n)$ 与起始时刻 $m$ 无关，从而可记为 $p_(i j)(n)$（或 $p_(i j)^((n))$）。
#proof()[
    枚举 $m + 1 tilde m + n$ 时刻的位置，每种分化均与 $m$ 无关。
]

==== 一步转移概率矩阵

齐次马氏链的一步转移概率矩阵 $bold(P)$ 记为（两侧的标记是必要的）
#align(center)[
    #grid(
        columns: 2,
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
同理，$n$ 步转移概率矩阵记为 $bold(P)(n) = (p_(i j)^((n)))$，并约定 $bold(P)(0) = bold(I)$。

==== CK 方程

*Chapman–Kolmogorov / C-K 方程*：设 ${X_n}$ 为齐次马氏链，则对任意非负整数 $m, k$，有
$ p_(i j) (m + k) = sum_(r in E) p_(i r) (m) p_(r j) (k) $
写成矩阵形式即 $bold(P)(m + k) = bold(P)(m) bold(P)(k)$。特别地，$bold(P)(n) = bold(P)^n$，即 $n$ 步转移概率完全由一步转移概率矩阵决定。

#proof()[
    利用全概率公式与马氏性：
    $ p_(i j)(m + k) &= P{X_(m+k) = j | X_0 = i} = sum_(r in E) P{X_(m+k) = j, X_m = r | X_0 = i}\
    &= sum_(r in E) P{X_m = r | X_0 = i} P{X_(m+k) = j | X_m = r, X_0 = i}\
    &= sum_(r in E) p_(i r)(m) p_(r j)(k) $
]

#divider()

对于有限状态齐次马氏链，若一步转移概率矩阵 $bold(P)$ 可对角化为 $bold(P) = bold(H) bold(Lambda) bold(H)^(-1)$，则有 $bold(P)^n = bold(H) bold(Lambda)^n bold(H)^(-1)$。

#example()[
    考虑一般二状态齐次马氏链，一步转移概率矩阵为
    $ bold(P) = mat(1 - a, a; b, 1 - b), quad 0 < a, b < 1 $
    其特征值为 $lambda_1 = 1$，$lambda_2 = 1 - a - b$。通过相似对角化可得 $n$ 步转移概率矩阵：
    $ bold(P)^n = 1/(a + b) mat(b, a; b, a) + (1 - a - b)^n/(a + b) mat(a, -a; -b, b) $
    特别地，当 $a + b < 2$ 时，$(1 - a - b)^n to 0$（$n to oo$），各行均收敛到 $(b/(a+b), a/(a+b))$。（和初始分布无关！这是遍历链。）
]

=== 有限维分布

==== 一维分布

- *初始分布*：$p_j (0) = P{X_0 = j}$，写成行向量 $bold(p)(0) = (p_0(0), p_1(0), dots.c)$
- $n$ 时刻*绝对分布*：$p_j (n) = P{X_n = j}$，写成行向量 $bold(p)(n) = (p_0(n), p_1(n), dots.c)$

由全概率公式（枚举初始位置），$p_j (n) = sum_(i in E) p_i (0) p_(i j) (n)$，即
$ bold(p)(n) = bold(p)(0) bold(P)(n) = bold(p)(0) bold(P)^n $
注意分布行向量在左侧、转移矩阵在右侧；而在前文赌徒破产问题中求未来事件概率向量 $bold(phi)$ 时，方程为 $bold(phi) = bold(P) bold(phi)$，矩阵在左侧。

==== $r$ 维分布

任取 $r$ 个时刻 $0 leq n_1 < n_2 < dots.c < n_r$，随机向量 $(X_(n_1), dots.c, X_(n_r))$ 的联合分布由链式法则与马氏性给出：
$ P{X_(n_1) = i_1, dots.c, X_(n_r) = i_r} = p_(i_1) (n_1) dot p_(i_1 i_2) (n_2 - n_1) dot dots.c dot p_(i_(r - 1) i_r) (n_r - n_(r - 1)) $
由此可见，马氏链的所有有限维分布完全由初始分布和一步转移概率矩阵确定。

=== 停时与强马氏性

==== 停时

设 $cal(F)_n = sigma(X_0, X_1, dots.c, X_n)$ 为马氏链生成的自然滤子（表示截至时刻 $n$ 的全部历史信息）。若随机变量 $T : Omega to NN union {oo}$ 对任意 $n in NN$ 满足 ${T = n} in cal(F)_n$（等价地 ${T leq n} in cal(F)_n$），则称 $T$ 为*停时*（Stopping Time）。

换言之，$T$ 是一种随机变量，判断它和 $n$ 的关系只需要 $n$ 时刻及之前的历史。

#example()[
    判断 ${T leq n}$ 是否发生：

    股价第一次涨到 100 元的时刻 $T$ 是停时，因前 $n$ 天的股价足以推断；

    股价在一年内取最高点的时刻 $T$ 不是停时，因为必须完整一年的历史才能获知。
]

==== 强马氏性

设 $T$ 为*齐次*马氏链 ${X_n}$ 的停时，记停时 $T$ 之前的历史 $sigma$-代数为
$ cal(F)_T := {A in cal(F) : A inter {T = k} in cal(F)_k, quad forall k in NN} $
（等价地，对任意 $k in NN$ 有 $A inter {T leq k} in cal(F)_k$）。在事件 ${T < oo, X_T = i}$ 发生的条件下（设 $P{T < oo, X_T = i} > 0$），停时之后的过程 ${X_(T + n)}_(n geq 0)$ 与停时之前的历史 $cal(F)_T$ 条件独立，且其概率分布与从状态 $i$ 出发的原马氏链 $P_i$ 完全相同。

#proof()[
    只需对任意 $A in cal(F)_T$（这是 $T$ 之前的一个历史），对任意的未来，证明有
    $ &P{A, T < oo, X_T = i, X_(T+1) = i_1, dots.c, X_(T+m) = i_m}\
    &= P{A, T < oo, X_T = i} dot P_i {X_0 = i, X_1 = i_1, dots.c, X_m = i_m} $

    将事件 ${T < oo}$ 按 $T$ 的取值互斥分解为 $union.big_(k=0)^oo {T = k}$，记 $B_k := A inter {T = k}$
    $ &P{A, T < oo, X_T = i, X_(T+1) = i_1, dots.c, X_(T+m) = i_m}\
    &= sum_(k=0)^oo P{B_k, X_k = i, X_(k+1) = i_1, dots.c, X_(k+m) = i_m} $
    由于 $A in cal(F)_T$，有 $B_k in cal(F)_k = sigma(X_0, dots.c, X_k)$，即其为 $X_k$ 之前的历史（*停时*的性质）。于是由普通马氏性及齐次性，即得
    $ &P{B_k, X_k = i, X_(k+1) = i_1, dots.c, X_(k+m) = i_m}\
    =& P{B_k, X_k = i} dot P{X_(k+1) = i_1, dots.c, X_(k+m) = i_m | B_k, X_k = i} quad "（乘法公式）"\
    =& P{B_k, X_k = i} dot P{X_(k+1) = i_1, dots.c, X_(k+m) = i_m | X_k = i} quad "（未来和过去"B_k"无关）"\
    =& P{B_k, X_k = i} dot P_i {X_0 = i, X_1 = i_1, dots.c, X_m = i_m} quad "（齐次性）" $
    之后是简单的提公因式与代数推演，略去了条件概率不存在等平凡情况。即证。
]
#divider()

普通马氏性只在*固定时刻* $n$ 上保证“未来与过去无关”。若把时刻换成一般的随机时刻 $T$，而 $T$ 的判定偷看了未来信息，那么条件 ${T = k}$ 会隐含对未来的筛选，从而扭曲未来的条件分布（即使马氏链具有齐次性也无法挽救）。

#example()[
    设 $T$ 为股价在一年内*最后一次*回到 $100$ 元的时刻（$T$ 不是停时）。在 $T$ 时刻确实有 $X_T = 100$，但从此之后的未来过程中，股价在这一年结束前再也不能回到 $100$ 元，这与一条从 $100$ 元重新出发的原马氏链的分布完全不同。
]

停时的特殊性在于条件 ${T = k} in cal(F)_k$：它保证“在时刻 $k$ 停下来”这件事只依赖截至 $k$ 时刻的历史，没有泄露未来信息，因此可以安全地将 $A inter {T = k}$ 并入过去并应用普通马氏性；再配合齐次性，转移概率与 $k$ 无关，才得以把各个 ${T = k}$ 合并回统一的 ${T < oo, X_T = i}$。

#divider()

推而广之，若判定 ${T leq n}$ 的发生需要前 $f(n)$ 步的历史，若 $f(n) < +oo$ 总是成立，可记
$ g(n) = max{n, sp max_(k leq n) {f(k)}} $
显然 $g(n) < +oo$ 总成立。考虑随机变量 $T' = g(T)$，那么判定 ${T' leq n}$ 只需要 $n$ 时刻及之前的历史，于是改造后的 $T'$ 是停时。

=== 首达

==== 首达时

对状态 $j in E$，定义从出发时刻起的*首达时*（First Hitting Time / 首次返回时）：
$ T_j := inf{n geq 1 : X_n = j} $
若集合为空则规定 $T_j = +oo$。从状态 $i$ 出发到达 $j$ 的首达时常记为 $T_(i j)$，显然 $T_j$ 是停时。（若允许 $n = 0$，即 $sigma_j := inf{n geq 0 : X_n = j}$，则称为*首中时*；当 $i = j$ 时 $sigma_j = 0$ 而 $T_j geq 1$。）

==== 首达概率

定义由 $i$ 出发经 $n$ 步首次到达 $j$ 的 *$n$ 步首达概率*：
$ f_(i j)^((n)) := P_i {T_j = n} = P{X_n = j, X_k != j sp (1 leq k < n) | X_0 = i} $
记由 $i$ 出发在有限步内到达 $j$ 的*首达概率*为
$ f_(i j) := P_i {T_j < oo} = sum_(n=1)^oo f_(i j)^((n)) $

*首达分解*：对任意 $i, j in E$ 及 $n geq 1$，首达概率与转移概率满足
$ p_(i j)^((n)) = sum_(k=1)^n f_(i j)^((k)) p_(j j)^((n - k)) $
其中约定 $p_(j j)^((0)) = 1$。

#proof()[
    事件 ${X_n = j}$ 按首次到达 $j$ 的时刻 $T_j = k$（$1 leq k leq n$）互斥分解，并应用强马氏性：
    $ p_(i j)^((n)) &= sum_(k=1)^n P_i {T_j = k, X_n = j}\
    &= sum_(k=1)^n P_i {T_j = k} P_i {X_n = j | T_j = k, X_k = j}\
    &= sum_(k=1)^n f_(i j)^((k)) p_(j j)^((n - k)) $
]

== 状态分类与空间分解

=== 可达、互通与不可约性

==== 可达与互通等价类

- *可达*：若存在 $n geq 0$ 使得 $p_(i j)^((n)) > 0$，称状态 $i$ *可达*状态 $j$，记为 $i -> j$。
- *互通*：若 $i -> j$ 且 $j -> i$，称 $i$ 与 $j$ *互通*，记为 $i <-> j$。
约定 $p_(i i)^((0)) = 1$，故任意状态均可达自身；对 $i != j$，可达等价于 $f_(i j) > 0$

互通关系满足：
- 自反性：$i <-> i$
- 对称性：若 $i <-> j$，则 $j <-> i$
- 传递性：若 $i <-> j$ 且 $j <-> k$，则 $i <-> k$

因此，互通是一个等价关系，由此将状态空间 $E$ 划分为若干互不相交的*互通等价类*。

==== 闭集与不可约链

- *闭集*（Closed Set）：设 $C subset.eq E$，若对任意 $i in C, j in.not C$ 均有 $i to.not j$，则称 $C$ 为闭集。若单点集 ${i}$ 为闭集（即 $p_(i i) = 1$），称 $i$ 为*吸收态*。
- *不可约（不可分）链*：若马氏链的状态空间 $E$ 除自身外不存在其他非空闭集，则称此链是*不可约的*（Irreducible）或*不可分的*；否则称为可约的。

性质：若 $C$ 为闭集，则将转移矩阵限制在 $C times C$ 上仍构成一个随机矩阵。

*定理*：马氏链不可约的充分必要条件是：状态空间 $E$ 自身构成唯一的互通等价类（即任意两个状态均互通）。
#proof()[显然]

=== 常返性与周期性

==== 常返与暂留

对状态 $i in E$，若有限时间内返回 $i$ 的概率 $f_(i i) = P_i {T_i < oo} = 1$，称状态 $i$ 是*常返的*（Recurrent）；若 $f_(i i) < 1$，称状态 $i$ 是*非常返的*或*暂留的*（Transient）。

==== 正常返、零常返与平均返回时间

对常返状态 $i$（$f_(i i) = 1$），定义其*平均返回时间*（平均回访时间）为
$ mu_i := E_i [T_i] = sum_(n=1)^oo n f_(i i)^((n)) $
- 若 $mu_i < +oo$，称 $i$ 为*正常返的*（Positive Recurrent）；
- 若 $mu_i = +oo$，称 $i$ 为*零常返的*（Null Recurrent），如一维对称简单随机游动。零常返只可能出现在*无限*状态空间的过程中。

==== 周期性与遍历状态

对状态 $i in E$，定义其*周期*为
$ d_i = gcd{n geq 1 : p_(i i)^((n)) > 0} $
（若集合为空，约定 $d_i = oo$）。
- 若 $d_i > 1$，称状态 $i$ 是*周期的*（周期为 $d_i$）；
- 若 $d_i = 1$，称状态 $i$ 是*非周期的*（Aperiodic）。特别地，若 $p_(i i) > 0$，则 $d_i = 1$。

若状态 $i$ 既是*正常返的*，又是*非周期的*，则称 $i$ 是*遍历的*（Ergodic）。

==== 性质

记 $N_j = sum_(n=1)^oo bold(1)_({X_n = j})$ 为从 $j$ 出发返回 $j$ 的总次数，初始在 $j$ 不算在内。

期望返回次数 $E(N_j) = sum_(n geq 1) E(bold(1)_{X_n = j}) = sum_(n geq 1) p_(j j)^((n)) $

- 状态 $j$ 常返（$f_(j j) = 1$） $iff E(N_j) = +oo$；
- 状态 $j$ 非常返（$f_(j j) < 1$） $iff E(N_j) < +oo$，且此时有 $E(N_j) = f_(j j)/(1 - f_(j j))$

#proof()[
    若 $f_(j j) < 1$，则恰返回 $k$ 次的概率为 $P_j {N_j  = k} = f_(j j)^k (1 - f_(j j))$，服从*几何分布*。于是 $P_j {N_j < oo} = 1$，且平均返回次数 $E_j (N_j) = f_(i i)/(1 - f_(i i)) < oo$

    若 $f_(j j) = 1$，则 $P_j {N_j > k} = 1^k = 1$，进而 $P_j {N_j = oo} = 1$（以概率 $1$ 无穷次返回 $j$），且 $E_j (N_j) = sum_(n=1)^oo n P_j {N_j = n} = +oo$
]

推论：
- 若 $j$ 非常返，则从 $i$ 出发访问 $j$ 的期望次数为 $f_(i j) / (1 - f_(j j)) < +oo$（首达分解），从而 $lim_(n -> oo) p_(i j)^((n)) = 0$。

- #[
    若 $j$ 常返且周期为 $d$，则 $lim_(n -> oo) p_(j j)^((n d)) = 1/(mu_j slash d) = d/mu_j$（其中 $d/(+oo) = 0$）。特别地：
    - $j$ 零常返时，$lim_(n -> oo) p_(j j)^((n)) = 0$；（$mu_j = +oo$）
    - $j$ 遍历（非周期正常返）时，$lim_(n -> oo) p_(j j)^((n)) = 1/mu_j > 0$

    平均每 $mu$ 步返回一次。在 $n -> oo$ 时，走 $n$ 步到达的位置认为是随机的，于是恰好在起点的概率即 $1/mu$。而零常返的返回时间 $+oo$，几乎总是不在起点。

    对于周期状态 $d > 1$，虽然 $n -> oo$ 时的位置在多个状态间轮换，极限不存在，但仍可每 $d$ 步观测一次，化为 $d = 1$ 的情况。（或者对概率和取平均 $1/n sum p_(j j)^((n)) sp (n -> oo)$，也得到 $1/mu$）

    $mu sp tilde $ 周期；$p sp tilde$ 频率，而周期$times$频率 $=1 sp tilde mu times p = 1$
]

==== 类性质

若 $i <-> j$，则
- $i$ 与 $j$ 同为常返或同为非常返；若同为常返，则同为正常返或同为零常返；
- $i$ 与 $j$ 具有相同的周期，即 $d_i = d_j$

#proof()[
    因 $i <-> j$，存在正整数 $m, k$ 使得 $p_(i j)^((m)) > 0$ 且 $p_(j i)^((k)) > 0$。对任意 $n geq 0$，由 C-K 方程有
    $ p_(i i)^((m + n + k)) geq p_(i j)^((m)) p_(j j)^((n)) p_(j i)^((k)) $
    - 对 $n$ 求和可知 $sum_n p_(i i)^((n))$ 与 $sum_n p_(j j)^((n))$ 同敛散，故常返性相同；

    - 取 $n -> oo$ 可知正常返/零常返性相同。
    - 取 $n = 0$ 得 $p_(i i)^((m + k)) > 0$，故 $d_i | (m + k)$；对任意满足 $p_(j j)^((n)) > 0$ 的 $n$，有 $p_(i i)^((m + n + k)) > 0$，故 $d_i | (m + n + k)$，二式相减得 $d_i | n$，这说明 $d_i$ 是集合 ${n: p_(j j)^((n)) > 0}$ 的公约数。而 $d_j$ 依定义为该集合的最大公约数，于是 $d_i | d_j$。由对称性亦有 $d_j | d_i$，故 $d_i = d_j$。
]

注：常返性、非常返性、正常返性、零常返性、周期性与遍历性均为*类性质*，即同一互通等价类中的所有状态共同享有这些性质。

=== 状态空间的分解

==== 状态空间分解定理

任一马氏链的状态空间 $E$ 可唯一地分解为互不相交的子集之并：
$ E = D union C_1 union C_2 union dots.c $
其中：
- $D$ 由全体非常返状态组成；
- 每个 $C_k$ 是由常返状态组成的不可约闭集（称为*常返类*）；
- 从任一常返类 $C_k$ 中的状态出发，系统永远留在该类中，既不能到达其他常返类 $C_l$（$l != k$），也不能到达 $D$；而从 $D$ 出发，系统可能永远在 $D$ 内运动，也可能落入某常返类 $C_k$ 并永久停留在其中。

==== 周期类分解定理

设不可约马氏链的状态空间为 $C$，周期为 $d > 1$，则 $C$ 可唯一地分解为 $d$ 个互不相交的子集之并：
$ C = S_0 union S_1 union dots.c union S_(d - 1) $
使得若从 $S_r$ 中的某一状态出发，经一步转移必到达 $S_((r + 1) mod d)$ 中。

构造方式：任取定一状态 $i_0 in C$，对 $r = 0, 1, dots.c, d - 1$，令
$ S_r = {j in C : exists n geq 0 " s.t. " n equiv r (mod d) " 且 " p_(i_0 j)^((n)) > 0} $
若仅在时刻 $0, d, 2d, dots.c$ 上观察链，即考虑 $d$ 步链 ${X_(n d)}_(n geq 0)$（其一步转移矩阵为 $bold(P)^d$），则每个 $S_r$ 各自构成该新链下的*非周期不可约闭集*。

==== 有限链与不可约链的状态空间性质

有限状态马氏链：设 $|E| < oo$，则
- 必存在*常返状态*（所有非常返状态构成的集合 $D$ 不可能是非空闭集）；
- 不存在零常返状态，即所有常返状态均为*正常返*；
- 至少存在一个*正常返闭集*。

#proof()[
    若无常返态，即所有状态均非常返，则对任意 $i, j in E$ 均有 $lim_(n -> oo) p_(i j)^((n)) = 0$。由于 $E$ 有限，求和与极限可交换，故
    $ 1 = lim_(n -> oo) sum_(j in E) p_(i j)^((n)) = sum_(j in E) lim_(n -> oo) p_(i j)^((n)) = 0 $
    矛盾！故有限链必有常返态。（第一个等号源自 $n$ 时刻必然在某个位置）
    
    同理，若常返闭集 $C$ 为有限零常返类，则对任意 $j in C$ 有 $lim_(n -> oo) p_(i j)^((n)) = 0$，对 $j in C$ 求和同样得出 $1 = 0$ 的矛盾，故有限链无零常返态。
]

#divider()

推论：不可约链仅有一个互通等价类 $E$
- 不可约链的所有状态同为非常返、同为零常返或同为正常返；
- *有限*不可约链必为*正常返链*。

== 击中概率与格林函数

=== 击中概率与吸收时间

==== 击中概率

设 $A subset.eq E$ 为状态空间的子集，定义从初始时刻起进入 $A$ 的*首中时*（击中时间）：
$ sigma_A := inf{n geq 0 : X_n in A} $
（若集合为空则规定 $sigma_A = +oo$）。定义从状态 $i$ 出发在*有限步*内击中 $A$ 的*击中概率*为
$ h_A (i) := P_i {sigma_A < oo} $

之前定义过 $j in E$ 的首达时，现在把概念推广的任意子集 $A subset.eq E$

==== 击中概率的求解

向量 $h_A = (h_A (i))_(i in E)$ 是如下线性方程组的*最小非负解*：
$ cases(
    h(i) = 1 & quad i in A,
    h(i) = sum_(j in E) p_(i j) h(j) & quad i in.not A
) $
即对满足上述方程组的任意非负解 $h(i) geq 0$，均有 $h(i) geq h_A (i)$（$forall i in E$）

#proof()[
    *验证 $h_A$ 为非负解*：当 $i in A$ 时显然 $sigma_A = 0$，故 $h_A (i) = 1$；当 $i in.not A$ 时，按第一步转移结果做条件分解（First-Step Analysis）：
    $ h_A (i) = sum_(j in E) P_i {X_1 = j} P_i {sigma_A < oo | X_1 = j} = sum_(j in E) p_(i j) h_A (j) $

    *证明最小性*：设 $h$ 为任意非负解，对 $n$ 归纳证明 $h(i) geq P_i {sigma_A leq n}$：
      $ h(i) = sum_(j in E) p_(i j) h(j) geq sum_(j in E) p_(i j) P_j {sigma_A leq n} = P_i {sigma_A leq n + 1} $
    令 $n -> oo$，由概率下连续性即得 $h(i) geq P_i {sigma_A < oo} = h_A (i)$
]

==== 判别常返性

对不可约链 $E$，考虑如下方程：
$ cases(x_i = 1 quad & i = s, x_i = sum p_(i j) x_j quad & i != s) $
- 若 $exists s in E$ 使得在 $[0, 1]$ 上只有恒为 1 的解，则 $E$ 常返；
- 若 $exists s in E$ 使得在 $[0, 1]$ 上有不恒为 1 的解，则 $E$ 非常返。

#proof()[
    任取 $j in E$，考察关于 $j$ 的击中概率。

    若 $j$ 常返，则 $P_i {sigma_j < +oo} = 1 sp (forall i in E)$；
    反之，若所有击中概率为 1，则由首步分析 $P_j (sigma_j < +oo) = sum p_(j i) P_i {sigma_j < +oo | X_1 = i } = 1$，于是 $j$ 常返。

    又由最小非负解性，$h_j (i) equiv 1$ 为方程组的唯一解。
]

==== 吸收时间

定义从 $i$ 出发首次击中 $A$ 的*期望吸收时间（平均击中时间）* $k_A (i) := E_i (sigma_A)$，则 $k_A$ 是如下方程组的*最小非负解*：
$ cases(
    k(i) = 0 & quad i in A,
    k(i) = 1 + sum_(j in.not A) p_(i j) k(j) & quad i in.not A
) $

证明是类似的。

=== 格林函数

对子集 $A subset.eq E$，定义在击中 $A$ 之前访问状态 $j$ 的期望次数，称为*截断格林函数*（或击中 $A$ 前的格林函数）：
$ G_A (i, j) := E_i [sum_(n=0)^(sigma_A - 1) bold(1)_({X_n = j})] = sum_(n=0)^oo P_i {X_n = j, sigma_A > n} $
特别地，取 $A = emptyset$（即 $sigma_emptyset = +oo$），得到马氏链的*（全）格林函数*（位势核）：
$ G(i, j) := sum_(n=0)^oo p_(i j)^((n)) = E_i [sum_(n=0)^oo bold(1)_({X_n = j})] $
其含义为从 $i$ 出发访问状态 $j$ 的总期望次数（计入 $n = 0$ 时刻）。

- #[
    求解
    $ G(i, j) &= [i = j] + sum_(k in E) p_(i k) G(k, j)\
    G_A (i, j) &= [i = j] + sum_(k in.not A) p_(i k) G_A (k, j) quad (i, j in.not A) $

    矩阵形式 $bold(G) = bold(I) + bold(P G)$，但 $bold(I - P)$ 必然不可逆，因为其行和均为 0，$(bold(I - P))bold(1) = bold(0)$
]

- #[
    与首达概率：
    $ cases(
        G(j, j) = display(1/(1 - f_(j j))),
        G(i, j) = display(f_(i j)/(1 - f_(j j)) quad (i != j))
    ) $
]
- #[
    与期望击中时间：
    $ k_A (i) = E_i [sigma_A] = sum_(j in.not A) G_A (i, j) $
]
- #[
    *有限吸收链的基本矩阵*：设有限状态链的吸收态（或目标集 $A$）排在前面、非常返态 $D = E without A$ 排在后面，一步转移概率矩阵可分块写为
    $ bold(P) = mat(bold(I)_A, bold(0); bold(R), bold(Q)) $
    则截断格林函数矩阵恰好是*基本矩阵*（Fundamental Matrix）：
    $ bold(N) = (bold(I)_D - bold(Q))^(-1) = sum_(n=0)^oo bold(Q)^n = (G_A (i, j))_(i, j in D) $
    由此可直接求得：从非常返态出发落入各吸收态的吸收概率矩阵为 $bold(B) = bold(N) bold(R)$，期望吸收时间向量为 $bold(k)_D = bold(N) bold(1)$。
]

== 平稳分布与遍历定理

=== 平稳分布

==== 定义

设 $bold(P)$ 为马氏链 ${X_n, n in NN}$ 的一步转移概率矩阵。若状态空间 $E$ 上的概率分布 $pi = (pi_j)_(j in E)$（即 $pi_j geq 0$ 且 $sum_(j in E) pi_j = 1$）满足
$ pi = pi bold(P), quad "即" sp pi_j = sum_(i in E) pi_i p_(i j) sp (forall j in E) $
则称 $pi$ 为马氏链的*平稳分布*（Stationary Distribution），亦称*不变分布*（Invariant Distribution）或不变概率测度。

$pi$ 是 $bold(P)$ 对应于左特征值 $lambda = 1$ 的左特征向量。

==== 性质

- *时间不变性*：若初始分布 $bold(p)(0) = pi$，则由对任意 $n geq 0$ 均有 $bold(p)(n) = pi bold(P)^n = pi$
- *凸性*：若 $pi_1, pi_2$ 均为平稳分布，则对任意 $lambda in [0, 1]$，凸组合 $lambda pi_1 + (1 - lambda) pi_2$ 也是平稳分布。
- *有限链必有平稳分布*：对于*有限*状态马氏链，$bold(P) bold(1) = bold(1)$ 表明 $1$ 必是 $bold(P)$ 的右特征值。而有限维线性映射的右特征值也是左特征值。一些高级的数学分析可以证明左特征向量存在。

==== 存在性与唯一性

若马氏链*不可约*且*正常返*，则存在唯一的平稳分布 $pi$，且由平均返回时间给出：
$ pi_j = 1/mu_j > 0, quad forall j in E $
反之，若不可约马氏链存在平稳分布，则该链必为正常返链。

#divider()

对于一般（未必不可约）的马氏链，结合状态空间分解定理 $E = D union C_1 union C_2 union dots.c$：
- 任意平稳分布对所有非常返态及零常返态必赋予概率 $0$（由 $pi = pi bold(P)^n => pi_j = sum_(i in E) pi_i p_(i j)^((n))$，再令 $n -> oo$）

- 平稳分布*不存在* $iff$ 不存在正常返闭集；
- 平稳分布*存在且唯一* $iff$ 存在唯一一个正常返闭集；
- 存在*无穷多个*平稳分布 $iff$ 至少存在两个正常返闭集（此时所有平稳分布构成各正常返闭集上唯一平稳分布的凸包）；
- *有限状态链*至少存在一个正常返闭集，因此*恒有平稳分布*；特别地，*有限不可约链*必存在唯一平稳分布。

=== 可逆分布

设 $pi = (pi_j)_(j in E)$ 为概率分布。若对任意 $i, j in E$ 均满足*细致平衡条件*（Detailed Balance Condition）：
$ pi_i p_(i j) = pi_j p_(j i) $
则称 $pi$ 为马氏链的*可逆分布*（Reversible Distribution），此时称处于平稳态的马氏链是*可逆的*。

性质：满足细致平衡条件的分布 $pi$ 必为平稳分布。
#proof()[
    对任意 $j in E$，对 $i$ 求和即得
    $ sum_(i in E) pi_i p_(i j) = sum_(i in E) pi_j p_(j i) = pi_j sum_(i in E) p_(j i) = pi_j $
]

意义与作用：
- 直观上，若 $X_0 tilde pi$，则细致平衡等价于任意 $n geq 1$ 下正序轨迹 $(X_0, X_1, dots.c, X_n)$ 与时间反演轨迹 $(X_n, X_(n-1), dots.c, X_0)$ 具有完全相同的联合分布。
- 求平稳分布，直接验证细致平衡方程（逐对求解）往往比求解全局平衡方程 $pi = pi bold(P)$ 更为简便。但注意并非所有平稳分布都满足细致平衡（可逆性比平稳性更强）。

=== 遍历定理与极限分布

==== 极限分布与遍历性

设马氏链的状态空间为 $E$。若对任意 $i, j in E$，极限
$ lim_(n -> oo) p_(i j)^((n)) = pi_j $
存在且不依赖于初始状态 $i$，同时满足 $sum_(j in E) pi_j = 1$，则称该马氏链具有*遍历性*，并称 $pi = (pi_0, pi_1, dots.c)$ 为链的*极限分布*（Limiting Distribution）。

==== 遍历定理

若马氏链*不可约、非周期且正常返*（即不可约遍历链），则其存在唯一平稳分布 $pi$（$pi_j = 1/mu_j > 0$），且对任意 $i, j in E$ 有
$ lim_(n -> oo) p_(i j)^((n)) = pi_j = 1/mu_j $
从而对任意初始分布 $bold(p)(0)$，均有 $lim_(n -> oo) bold(p)(n) = pi$。

*推论*：有限不可约非周期马氏链必具有遍历性。

注：极限分布必为平稳分布，但平稳分布未必是极限分布：
- 周期链（如 $bold(P) = mat(0, 1; 1, 0)$）存在唯一平稳分布 $(1/2, 1/2)$，但 $p_(i j)^((n))$ 震荡不收敛，无极限分布；
- 可约链若含多个常返闭集，则不同初始状态收敛到不同的平稳分布，极限依赖于初值 $i$，同样无极限分布。

==== 强遍历定理

*马氏链的强大数定律 / 强遍历定理*：设马氏链不可约且正常返，唯一平稳分布为 $pi$，则对任意初始状态（或任意初始分布）：
- 对任意状态 $j in E$，时间平均访问频率以概率 $1$ 收敛于平稳概率：
  $ lim_(n -> oo) 1/n sum_(k=0)^(n-1) bold(1)_({X_k = j}) = pi_j = 1/mu_j quad "a.s." $
- 对任意满足 $sum_(j in E) |f(j)| pi_j < oo$ 的函数 $f : E -> RR$，有
  $ lim_(n -> oo) 1/n sum_(k=0)^(n-1) f(X_k) = sum_(j in E) f(j) pi_j = E_pi [f(X)] quad "a.s." $

注：强遍历定理揭示了“时间平均 = 空间（平稳）平均”，它*不要求非周期性*，这也是马尔可夫链蒙特卡洛（MCMC）方法得以通过单条长期轨迹估算分布期望的理论基石。

=== 收敛速度与混合时间

为衡量 $n$ 步分布与平稳分布 $pi$ 的接近程度，定义两个概率分布 $mu, nu$ 之间的*全变差距离*（Total Variation Distance）：
$ norm(mu - nu)_"TV" :&= sup_(A subset.eq E) |mu(A) - nu(A)|\
    &= 1/2 sum_(x in E) |mu(x) - nu(x)|\
    &= 1 - sum_(x in E) min{mu(x), nu(x)} $
#proof()[
    记 $B = {x in E: mu(x) > nu(x)}$，于是 $B^c = E without B = {x in E: mu(x) leq nu(x)}$。

    易知有 $mu(B) - nu(B) = nu(B^c) - mu(B^c)$，进而 $sum abs(mu(x) - nu(x)) = 2(mu(B) - nu(B))$

    简单讨论可知 $A$ 取 $B$ 或 $B^c$ 是最优的，于是第一个等号得证。第二个等号源自 $min{a, b} = 1/2(a + b - abs(a - b))$。
]

记 $p_i^((n)) = (p_(i j)^((n)))_(j in E)$ ，即从 $i$ 出发走 $n$ 步的分布。记最坏初始状态下的收敛距离为
$ d(n) := sup_(i in E) norm(p_i^((n)) - pi)_"TV" $
#proof()[
    上式隐含了 $d(n)$ 总是在初分布退化为单点分布时取最大值。

    任意概率分布 $bold(p)(0)slash pi = sum_(x in E) p_x delta_x slash pi_x delta_x$ 都可写成单点分布的凸组合。可以证明 TV 确实是一个距离，而距离满足三角不等式，进而保证最值一定在某个顶点取得。具体推导略。
]

对于有限不可约非周期马氏链，收敛是指数（几何）速度的，即存在常数 $C > 0$ 与 $alpha in (0, 1)$ 使得 $d(n) leq C alpha^n$；当链可逆时，渐近收敛速率主要由转移矩阵的第二大特征值模长 $|lambda_2|$（即*谱隙* $1 - |lambda_2|$）控制。

定义*混合时间*（Mixing Time）为分布达到给定精度 $epsilon in (0, 1)$ 所需的最少步数：
$ t_"mix" (epsilon) := min{n geq 0 : d(n) leq epsilon} $

#example()[
    赌博交错洗牌与“洗 $7$ 次”现象（Riffle Shuffle，Bayer–Diaconis, 1992）：

    将一副 $n = 52$ 张扑克牌的每种排列视为状态，构成对称群 $E = S_n$ 上的齐次马氏链，其平稳分布为均匀分布 $pi(sigma) = 1 / n!$。按 *GSR 模型*（Gilbert–Shannon–Reeds）建模一次交错洗牌：
    - 先按二项分布 $binom(n, k) \/ 2^n$ 将牌堆切为顶、底两叠（分别含 $k$ 张与 $n - k$ 张）；
    - 再逐张落牌，若当前两叠各剩 $A, B$ 张，则下一张以概率 $A \/ (A + B)$ 取自第一叠、$B \/ (A + B)$ 取自第二叠。

    定义排列 $sigma$ 的*上升序列*（Rising Sequence）为其中极长的连续自然数子序列。记 $r(sigma)$ 为 $sigma$ 的上升序列个数，可证连续 $m$ 次 GSR 洗牌从有序牌堆 $e$ 出发得到排列 $sigma$ 的精确概率为
    $ p_e^((m)) (sigma) = binom(2^m + n - r(sigma), n) / 2^(m n) $

    对 $n = 52$，计算 $m$ 次洗牌后与均匀分布之间的全变差距离 $d(m) = norm(p_e^((m)) - pi)_"TV"$

    #align(center)[
        #table(
            columns: 11,
            align: center,
            inset: 5pt,
            [$m$], [1], [2], [3], [4], [5], [6], [7], [8], [9], [10],
            [$d(m)$], [1.000], [1.000], [1.000], [1.000], [0.924], [0.614], [0.334], [0.167], [0.085], [0.043],
        )
    ]

    - *为何前 $4$ 次几乎“没洗开”*：每次洗牌最多使上升序列数翻倍。前 $4$ 次至多产生 $2^4 = 16$ 条上升序列，而典型随机排列平均有约 $(n + 1)\/2 = 26.5$ 条，故 $d(m)$ 仍紧贴最大值 $1$。
    - *截断现象（Cutoff Phenomenon）*：从第 $5$ 次起（$2^5 = 32$），距离不再平台徘徊，而是开始断崖式下降，之后每多洗一次，$d(m)$ 大致减半。
    - *“洗 $7$ 次”与混合时间*：第 $7$ 次时 $d(7) approx 0.334$ 首次明显低于 $1\/2$，即所谓“洗 $7$ 次就足够随机”。对一般 $n$ 张牌，约需
      $ m = t_"mix" (epsilon) = 3/2 log_2 n + c(epsilon) + o(1) $
        次洗牌（$n = 52$ 时 $3/2 log_2 52 approx 8.55$）。
]

== 经典离散马氏链模型

=== 赌徒破产模型

设状态空间 $E = {0, 1, dots.c, N}$，每次以概率 $p in (0, 1)$ 赢 $1$ 元、以概率 $q = 1 - p$ 输 $1$ 元，$0$ 与 $N$ 为吸收壁。记 $rho = q/p$，从资金 $i$ 出发最终赢光 $N$ 元（被 $N$ 吸收）的概率 $phi_i$ 与期望局数 $tau_i$ 分别为：

- *公平赌博*（$p = q = 1/2$）：
  $ phi_i = i/N, quad tau_i = i(N - i) $
- *非公平赌博*（$p != 1/2$）：
  $ phi_i = (1 - rho^i)/(1 - rho^N), quad tau_i = 1/(q - p) (i - N (1 - rho^i)/(1 - rho^N)) $

=== 高维简单对称随机游动

考虑 $ZZ^d$ 上的对称简单随机游动，质点每步等概率（$1/(2d)$）向 $2d$ 个邻接点之一移动。考察原点 $bold(0)$ 的常返性：
- $d = 1$：仅偶数步可能回到原点，$p_(bold(0) bold(0))^((2n)) = binom(2n, n) 2^(-2n) tilde 1/sqrt(pi n)$。级数 $sum_(n=1)^oo p_(bold(0) bold(0))^((2n)) = +oo$，而平均返回时间无穷大，故一维对称简单随机游动是*零常返*的。

- $d = 2$：利用坐标旋转 $45 degree$ 分解为两个独立的一维对称随机游动，$p_(bold(0) bold(0))^((2n)) = (binom(2n, n) 2^(-2n))^2 tilde 1/(pi n)$。级数仍然发散，故二维对称简单随机游动也是*零常返*的。
- $d geq 3$：可以估计 $p_(bold(0) bold(0))^((2n)) = O(n^(-d/2))$，级数 $sum_(n=1)^oo p_(bold(0) bold(0))^((2n)) < +oo$，故 $d geq 3$ 维对称简单随机游动是*非常返（暂留）*的。

=== 分支过程

*Galton–Watson 分支过程*：设初始个体数 $Z_0 = 1$，第 $n$ 代的每个个体独立地按同一后代分布 ${p_k}_(k geq 0)$（$p_k = P{xi = k}$）产生后代，则第 $n + 1$ 代的个体总数满足
$ Z_(n + 1) = sum_(k=1)^(Z_n) xi_(n, k) $
其中 ${xi_(n, k)}$ 独立同分布于 $xi$（约定当 $Z_n = 0$ 时 $Z_(n+1) = 0$）。

基本性质：
- ${Z_n, n in NN}$ 构成状态空间为 $NN$ 的齐次马氏链，且 $0$ 为吸收态；

- 记后代分布的概率母函数为 $G(s) := E[s^xi] = sum_(k=0)^oo p_k s^k$（$|s| leq 1$），后代期望为 $m := E[xi] = G'(1)$。则 $Z_n$ 的概率母函数 $G_n (s) := E[s^(Z_n)]$ 满足复合关系
  $ G_n (s) = G(G_(n-1) (s)) = underbrace(G compose G compose dots.c compose G, n)(s) $
- 期望递推：$E[Z_n] = m^n$。

*灭绝概率定理*：定义种群灭绝概率为 $q := P{exists n geq 1, sp Z_n = 0} = lim_(n -> oo) P{Z_n = 0} = lim_(n -> oo) G_n (0)$。则 $q$ 是方程 $G(s) = s$ 在 $[0, 1]$ 上的最小非负根。

排除平凡情形 $p_1 = 1$ 后，根据均值 $m$ 的大小可分为三类：
- *亚临界*（$m < 1$）：$G(s) = s$ 在 $[0, 1]$ 上仅有根 $s = 1$，故 $q = 1$（必然灭绝），且 $E[Z_n] = m^n -> 0$；

- *临界*（$m = 1$ 且 $p_1 < 1$）：$G'(1) = 1$ 且 $G$ 严格凸，故在 $[0, 1]$ 上仍仅有根 $s = 1$，从而 $q = 1$（必然灭绝，尽管 $E[Z_n] equiv 1$）；
- *超临界*（$m > 1$）：$G(s) = s$ 在 $[0, 1)$ 内存在唯一根 $q < 1$，即种群有正概率 $1 - q > 0$ 永不灭绝。

= 独立增量过程

$cov(X(s), X(t)) = D(X(min{s, t}))$

#proof()[
    不妨 $s < t$，
    $ cov(X(s), X(t)) &= cov(X(s), X(t) - X(s) + X(s))\
    &= cov(X(s) - X(0), X(t) - X(s)) + cov(X(s), X(s))\
    &= cov(X(s), X(s)) = D(X(s)) $
    由 $X(s) - X(0)$ 与 $X(t) - X(s)$ 独立，得其协方差为0。
]

= 维纳过程

是独立增量过程。

每个水分子对花粉的力独立同分布，由中心极限定理，合力服从正态分布。进一步地，认为位移也服从正态分布。

$ vec(W(1), W(2)) = mat(1, 0; 1, 1) vec(W(1) - W(0), W(2) - W(1)) $

= 平稳过程

motivation: if cannot find d.f. of $X$

try to find:
- #[
    $E(X(t)) = M_X (t)$
]
- #[
    $cov_X (s, t) = E(X(s) X(t)) - E(X(s)) E(X(t))$
]

因此关键是 $E X$ 和 $E(X_s X_t)$

（宽）平稳过程：
- #[
    $forall t$，$E(X^2 (t))$ 存在 i.e. 二阶矩过程
]
- #[
    $M_X (t)$ 是关于 $t$ 的常值函数
]
- #[
    $R_X (t, t + tau) := E(X(t) X(t + tau))$ 是只和 $tau$ 有关，和 $t$ 无关的函数。
]

维纳过程不是平稳过程。第三点不满足。

自相关函数

#example()[
    $W = X + Y$，若 $X, Y$ 是平稳过程，则 $W$？

    非负可测函数的期望存在；$E[W^2] = E[(X + Y)^2] leq E[2X^2 + 2Y^2] < oo$。于是 $W$ 是二阶矩过程。


]

互相关函数

$R_(X Y) (tau) = R_(Y X) (-tau)$，不说明 $R_(X Y)$ / $R_(Y X)$ 的奇偶性。

== 随机分析

均方收敛：$lim_(n -> oo) E(|X_n - X|^2) = 0$，记作 l.i.m (a.k.a. limit in mean)

连续性：$lim E = E "l.i.m"$

== 谱分析

$scr(F)(x(t)) := $ $x(t)$ 的傅里叶变换

傅里叶变换是正交变换，线性映射，保距。