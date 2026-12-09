# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Brinkley–Fickus–Jasper–Mixon Problem 4.3 on eventual existence of stratified unit norm tight frames

## Original statement

    For each field $\mathbb{F}\in\{\mathbb{R},\mathbb{C}\}$ and each pair of integers $N\ge D>1$, is there a positive integer $R_{\mathbb{F}}(D,N)$ such that a stratified unit norm tight frame $\operatorname{SUNTF}_{\mathbb{F}}(D,N,R)$ exists for every integer $R\ge R_{\mathbb{F}}(D,N)$?

## Source or original work

    William J. Brinkley, Matthew Fickus, John Jasper, and Dustin G. Mixon. Incoherent filter banks. arXiv:2610.05302v1 (4 October 2026). DOI 10.48550/arXiv.2610.05302. Section 4, Problem 4.3, printed p. 24. Definition 3.2, p. 9, specifies the frames. Corollary 4.11, p. 31, settles the complex prime-power case and its real cases when the dimension or the prime-power cardinality is odd.

## Definitions and assumptions

    A $\operatorname{SUNTF}_{\mathbb{F}}(D,N,R)$ has $R$ layers and the same $N$ vector labels in each layer. The vectors $\varphi_{r,i}$ in layer $r$ lie in a $D$-dimensional Euclidean space $E_r$ over $\mathbb{F}$. Each has norm one, and each layer admits a real $c_r>0$ such that
    $$
    \sum_{i=1}^{N}|\langle\varphi_{r,i},x\rangle|^2=c_r\lVert x\rVert^2\qquad (x\in E_r).
    $$
    There is a single real $\Lambda\ge 0$ for the whole stack such that
    $$
    \frac{1}{R}\sum_{r=1}^{R}|\langle\varphi_{r,i},\varphi_{r,j}\rangle|^2=\Lambda\qquad (i\ne j).
    $$
    Theorem 4.1(a) gives $\Lambda=(N-D)/(D(N-1))$. The indexed families may contain repetitions. The Lean target uses the standard Euclidean coordinate space in each layer and finite types of sizes $R$ and $N$ for layers and vector labels.
