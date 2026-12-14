# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Koutschan, Krattenthaler and Schlosser’s conjecture on the third shifted binomial determinant family

## Original statement

    Prove that for every nonnegative integer $x$ and every positive integer $n$ with $n\ge x$,
    
    $$
    E_{2,x,2-x,2-3x}(n)=
    \frac{\mu_0(x)}{n}\,\Xi(x)\,(-1)^{\lfloor(x+1)/3\rfloor}
    \prod_{i=2}^{n}
    \frac{2^{i-3}(4i)!}{9(3i-1)!\left(\frac{i-1}{3}\right)_{i+1}}.
    $$
    
    Here $(a)_k=\prod_{h=0}^{k-1}(a+h)$ for $k\ge 0$. This is the rational form of the authors’ Gamma product, using $\Gamma(r)=(r-1)!$ for positive integers $r$ and $\Gamma(a)/\Gamma(a+k)=1/(a)_k$ for positive $a$ and nonnegative integers $k$.

## Source or original work

    Christoph Koutschan, Christian Krattenthaler and Michael J. Schlosser, Determinant evaluations inspired by Di Francesco’s determinant for twenty-vertex configurations, arXiv preprint, first version, January 2024. Section Seven, page twenty-two, Conjecture Thirteen, equation seven dot twenty-one.

## Definitions and assumptions

    For integer shifts $\alpha,\beta,\gamma,\delta$, define the determinant over $\mathbb Q$ by
    
    $$
    E_{\alpha,\beta,\gamma,\delta}(n)
    =\det_{0\le i,j<n}\left(
    3^{i+\beta}\binom{i+3j+\gamma}{3j+\alpha}
    +\binom{-i+3j+\delta}{3j+\alpha}
    \right).
    $$
    
    For integers $a$ and $b$, use the generalized binomial coefficient
    
    $$
    \binom{a}{b}=
    \begin{cases}
    \dfrac{\prod_{h=0}^{b-1}(a-h)}{b!},& b\ge 0,\\
    0,& b<0.
    \end{cases}
    $$
    
    Use the factors
    
    $$
    \Xi(x)=\prod_{i=2}^{x}
    \frac{3(i-1)!(4i-4)!(4i-3)!}{2\bigl((3i-3)!\bigr)^2(3i-2)!},
    \qquad
    \mu_m(x)=
    \begin{cases}
    2,&3\mid(x-m),\\
    1,&\text{otherwise}.
    \end{cases}
    $$
    
    where $m$ is an integer and empty products equal $1$. Integer powers with negative exponents are evaluated as reciprocals. The original conjecture gives $x\ge 0$ and $n\ge x$. This part takes $n$ to be positive because the printed formula divides by $n$.
