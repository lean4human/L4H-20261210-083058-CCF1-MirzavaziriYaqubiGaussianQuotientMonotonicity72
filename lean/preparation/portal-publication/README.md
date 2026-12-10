# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mirzavaziri–Yaqubi Problem 7.2 on monotonicity and signs of Gaussian quotients

## Original statement

    Let $N,k,a,b$ be integers with $0\le k\le N$ and $a,b\ge 1$. For $r\ge 1$ let $[r]_q=1+q+\cdots+q^{r-1}$. The Gaussian binomial polynomial is
    $$
    \genfrac{[}{]}{0pt}{}{N}{k}_q=\prod_{j=1}^{k}\frac{1-q^{N-k+j}}{1-q^j}.
    $$
    Suppose the two quotients
    $$
    U(q)=\frac{\genfrac{[}{]}{0pt}{}{N}{k}_q}{[a]_q},
    \qquad P(q)=\frac{U(q)}{[b]_q}
    $$
    are polynomials in $\mathbb{Z}[q]$. Write $u_s$ for the coefficient of $q^s$ in $U$, and $p_t$ for the coefficient of $q^t$ in $P$. Set $D=\deg P$. If $u_{s-1}\le u_s$ for every integer $2\le s\le\lfloor\deg U/2\rfloor$, must $p_1=p_{D-1}=-1$ and $p_t\ge 0$ for every $t\ge 0$ outside $\{1,D-1\}$?

## Source or original work

    Madjid Mirzavaziri and Daniel Yaqubi, Graph binomial coefficients and a positivity conjecture of Guo and Krattenthaler, arXiv:2610.19249v1 (13 October 2026). DOI 10.48550/arXiv.2610.19249. §7, Problem 7.2, printed p. 16, the final question beginning “In particular, is this always the case”. The definitions of the Gaussian polynomial and the q-integer are in §1, p. 1.

## Definitions and assumptions

    An empty product equals $1$. Coefficients beyond the degree of a polynomial equal $0$. In degree zero the index $D-1$ is interpreted as $0$, using natural-number subtraction.
