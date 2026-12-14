# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hägele’s refined Bessis–Moussa–Villani product trace lower bound

## Original statement

    Let $d\ge1$, $n\ge0$ and $m\ge1$ be integers, and let $A,B\in M_d(\mathbb C)$ be positive semidefinite. Let $\mathcal W_{n,m}$ be the set of ordered words with $n$ first letters and $m$ second letters. Write $w(X,Y)$ for their product in word order and put
    $$
    A_{n,m}(X,Y)=\binom{n+m}{m}^{-1}\sum_{w\in\mathcal W_{n,m}}\operatorname{Tr}(w(X,Y))
    $$
    If $A=U\operatorname{diag}(\lambda_i)U^*$ with $U$ unitary and $\lambda_i\ge0$, define $A^{n/m}$ by $U\operatorname{diag}(\lambda_i^{n/m})U^*$, with $0^0=1$. Does the following inequality hold for every such choice?
    $$
    A_{n,m}(A,B)\ge\operatorname{Tr}\bigl((A^{n/m}B)^m\bigr)
    $$
    Both sides are real. Word reversal conjugates the trace and permutes the words, while cyclicity identifies the product trace with the trace of the $m$th power of the positive semidefinite matrix $A^{n/(2m)}BA^{n/(2m)}$.

## Source or original work

    Daniel Hägele, arXiv:2611.00129v1, 29 October 2026, page 2, Section 1, display E and Theorem 2. Page 3, Lemma 2 derives the exponential lower bound.

## Definitions and assumptions

    The dimension is an arbitrary positive integer. The number of first letters is any nonnegative integer and the number of second letters is any positive integer. Both factors are complex positive semidefinite matrices of the same size and may be singular.

## Source attribution

Authors: Daniel Hägele

Location: Section 1, printed and PDF page 2, general product trace comparison.

Daniel Hägele proves several low degree and low dimension cases. Trureturing verifies the two multiplicities eight and four in arbitrary dimensions.

Previous manuscript commit: `f800198c2ade9f557092f1cd0d9a9612dc0684b6`

## 中文题名

Hägele 的精细 Bessis–Moussa–Villani 乘积迹下界

## 中文题面

设 $d\ge1$、$n\ge0$、$m\ge1$ 为整数，$A,B\in M_d(\mathbb C)$ 为半正定矩阵。令 $\mathcal W_{n,m}$ 为含有 $n$ 个第一种字母与 $m$ 个第二种字母的全部有序字，$w(X,Y)$ 表示按字母顺序相乘所得的矩阵，并记
$$
A_{n,m}(X,Y)=\binom{n+m}{m}^{-1}\sum_{w\in\mathcal W_{n,m}}\operatorname{Tr}(w(X,Y))
$$
若 $A=U\operatorname{diag}(\lambda_i)U^*$，其中 $U$ 为酉矩阵且 $\lambda_i\ge0$，则将 $A^{n/m}$ 定义为 $U\operatorname{diag}(\lambda_i^{n/m})U^*$，约定 $0^0=1$。对所有上述参数和矩阵，下式是否成立？
$$
A_{n,m}(A,B)\ge\operatorname{Tr}\bigl((A^{n/m}B)^m\bigr)
$$
两侧均为实数。反转字母顺序会使迹取复共轭，并置换全部有序字。由迹的循环性，乘积迹等于半正定矩阵 $A^{n/(2m)}BA^{n/(2m)}$ 的 $m$ 次幂的迹。

## 中文假设

维数为任意正整数。第一种字母出现任意非负整数次，第二种字母出现任意正整数次。两个因子为同阶复半正定矩阵，允许奇异。

## 中文来源说明

Daniel Hägele，arXiv:2611.00129v1，2026 年 10 月 29 日，第 2 页第 1 节的乘积比较式及定理 2。第 3 页引理 2 推出指数迹下界。

## Mathematical value

The question concerns the product-trace bound for general multiplicities and arbitrary finite dimension. For eight copies of the first factor and four of the second, a fixed formal proof establishes the lower bound for arbitrary finite dimension, including singular positive semidefinite factors. Hägele's Lemma 2 gives the exponential trace bound at those same multiplicities.

## 中文价值说明

原问涉及一般重数和任意有限维数的乘积迹下界。固定形式化结果已证明第一个因子八份、第二个因子四份的有限维情形，也涵盖奇异的半正定因子。Hägele 的引理 2 可据此推出同一重数的指数迹下界。
