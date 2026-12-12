# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The refined Bessis–Moussa–Villani product lower bound at (8,4) in all finite dimensions

## Original statement

    Let $d$ be any positive integer, and let $A,B\in M_d(\mathbb C)$ be positive semidefinite, including singular matrices. Let $\mathcal W_{8,4}$ consist of all $\binom{12}{4}=495$ ordered words with eight copies of the first letter and four copies of the second. For $w\in\mathcal W_{8,4}$, write $w(A,B)$ for the matrix product in the order prescribed by $w$.
    
    Does the following inequality hold for every such $d,A,B$?
    $$
    \operatorname{Tr}\bigl((A^2B)^4\bigr)
    \le \frac{1}{495}\sum_{w\in\mathcal W_{8,4}}\operatorname{Tr}\bigl(w(A,B)\bigr).
    $$
    
    Here $\operatorname{Tr}$ is the ordinary matrix trace. Reversing the letters conjugates the trace and permutes the words, so the sum is real. Cyclicity of trace gives $\operatorname{Tr}((A^2B)^4)=\operatorname{Tr}((ABA)^4)$, which is real because $ABA$ is Hermitian. The Lean statement takes real parts and clears the denominator $495$.

## Source or original work

    Daniel Hägele, arXiv preprint 2611.00129 version one, October 29, 2026. Page two, Section One, states the general product trace comparison. This manuscript specializes it to eight copies of the first factor and four of the second. Theorem Two on that page proves this case in dimensions at most two. Page three, Section Two, Lemma Two derives the corresponding exponential trace lower bound.

## Definitions and assumptions

    The dimension is any positive integer and both matrices are complex positive semidefinite of the same size. The products are averaged over all 495 letter orderings.

## Source attribution

Authors: Daniel Hägele

Location: Hägele, arXiv 2611.00129 version one. Page two, Section One, general product trace comparison specialized in this manuscript to eight copies of the first factor and four of the second. See Theorem Two on page two for the partial proof and Lemma Two on page three for the passage to the exponential lower bound.

Daniel Hägele states the general product trace comparison and proves the case recorded here for dimensions at most two in Theorem Two. Trureturing contributors give a Lean proof covering arbitrary finite dimension, including singular complex positive semidefinite factors.

Previous manuscript commit: `763593b5c2a6d294d4a4e17abf870323d1bb78bd`

## 中文题面

设 $d$ 为任意正整数，$A,B\in M_d(\mathbb C)$ 为半正定矩阵，允许奇异。令 $\mathcal W_{8,4}$ 为由八个第一种字母和四个第二种字母组成的全部 $\binom{12}{4}=495$ 个有序字。对每个 $w\in\mathcal W_{8,4}$，记 $w(A,B)$ 为按字母顺序得到的矩阵乘积。

对所有这样的 $d,A,B$，下式是否成立？
$$
\operatorname{Tr}\bigl((A^2B)^4\bigr)
\le \frac{1}{495}\sum_{w\in\mathcal W_{8,4}}\operatorname{Tr}\bigl(w(A,B)\bigr).
$$

这里 $\operatorname{Tr}$ 是通常的矩阵迹。反转字母顺序会使迹取复共轭，并置换整个字集，因此迹之和为实数。由迹的循环性，$\operatorname{Tr}((A^2B)^4)=\operatorname{Tr}((ABA)^4)$，而 $ABA$ 为厄米矩阵，所以该迹为实数。Lean 命题取迹的实部并消去分母 $495$。

## 中文来源说明

Daniel Hägele，arXiv 预印本 2611.00129 第一版，2026 年 10 月 29 日。第 2 页第一节给出一般乘积迹比较，本稿取第一个因子出现八次、第二个因子出现四次的情形。同页定理二证明该情形在维数至多为二时成立。第 3 页第二节引理二由此推出相应的指数迹下界。

## Mathematical value

The regularly spaced product is the square of the first factor times the second. The trace of its fourth power bounds the full ordered word trace average from below, even for singular positive semidefinite factors. Lemma Two yields the exponential lower bound at the same multiplicities by using exponentials of Hermitian matrices.

## 中文价值说明

均匀排列的乘积是第一个因子的平方乘以第二个因子。其四次幂的迹给出全部有序字的平均迹的下界，也适用于奇异的半正定因子。将厄米矩阵的指数代入乘积迹比较，引理二给出同一重数的指数迹下界。
