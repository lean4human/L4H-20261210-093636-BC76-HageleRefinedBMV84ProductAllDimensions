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

    Daniel Hägele, arXiv:2611.00129v1 (29 October 2026), §1, p. 2, inequality (Eₙ,ₘ) with n = 8 and m = 4, and Theorem 2. Lemma 2 in §2, p. 3, relates the product and exponential comparisons.

## Definitions and assumptions

    The dimension is any positive integer and both matrices are complex positive semidefinite of the same size. The products are averaged over all 495 letter orderings.
