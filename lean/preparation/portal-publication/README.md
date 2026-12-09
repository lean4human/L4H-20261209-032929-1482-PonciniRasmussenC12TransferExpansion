# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Poncini–Rasmussen Conjecture C.12 on the central factorial expansion of the eight-vertex transfer matrix

## Original statement

    For every algebraically closed field $F$ of characteristic zero, every integer $n\ge 1$, and every $u\in F$, does the transfer matrix $\check T_n(u)$ of the eight-vertex model specified below satisfy the following identity?
    
    $$
    \check T_n(u)=2\sum_{k=0}^{n-1}(1+u^2)^{n-k}(2u)^k
     \sum_{j=0}^{\lfloor k/2\rfloor}
     \left(\!\binom{n-k-2+2j}{2j}\!\right)
     \frac{(-1)^j\,m_{k-2j}(h_n)}{(k-2j)!}.
    $$

## Source or original work

    Xavier Poncini and Jørgen Rasmussen, Integrability of planar-algebraic models. arXiv:2206.14462v2, Conjecture C.12 and equations (C.65)–(C.66), p. 47. The domain convention is on p. 4. The model is defined by (C.9)–(C.15), p. 42, and the Hamiltonian and polynomials by (C.40) and (C.44), p. 45.

## Definitions and assumptions

    Take $V=F^2$ with basis $(e_1,e_2)$. The two-site matrix on an ordered pair of sites $a,b$ is given by $R_{a,b}(u)(e_j\otimes e_l)=\sum_{k,m=1}^2R^{km}_{jl}(u)e_k\otimes e_m$ on those sites and acts by the identity on all other sites. In (C.15) the coefficients are
    
    $$
    R^{km}_{jl}(u)=
    \begin{cases}
    1 & j=m,\ l=k,\\
    u & j=l,\ k=m,\ j\ne k,\\
    u & j=k,\ l=m,\ j\ne l,\\
    0 & \text{otherwise},
    \end{cases}
    \qquad K^k_j(u)=\bar K^k_j(u)=\delta_{jk}.
    $$
    
    The one-site boundaries $K_1(u)$ and $\bar K_{n+1}(u)$ use the indicated Kronecker delta coefficients. The partial trace $\operatorname{Tr}_{n+1}$ contracts the last, auxiliary factor of $V^{\otimes(n+1)}$. Use the following order from (C.12)–(C.13).
    
    $$
    \check T_n(u)=\operatorname{Tr}_{n+1}\!
     \bigl(R_{n,n+1}(u)\cdots R_{1,n+1}(u)\,K_1(u)\,
           R_{n+1,1}(u)\cdots R_{n+1,n}(u)\,\bar K_{n+1}(u)\bigr).
    $$
    
    Write $X_i$ for the bit flip $e_1\leftrightarrow e_2$ on site $i$ of $V^{\otimes n}$. The Hamiltonian, the polynomials for $r\ge 0$, and the double factorial coefficients are
    
    $$
    h_n=\sum_{i=1}^{n-1}X_iX_{i+1},\qquad
    m_r(x)=\prod_{a=0}^{r-1}\bigl(x-(r-1-2a)\bigr),\qquad
    \left(\!\binom{A}{B}\!\right)=\frac{A!!}{B!!(A-B)!!}.
    $$
    
    Use $(-1)!!=0!!=1$ and $s!!=s(s-2)!!$ for integers $s\ge 1$. The empty product is $m_0=1$ and the empty sum is $h_1=0$. The expression $m_r(h_n)$ denotes matrix polynomial evaluation and the scalar quotients are taken in $F$. The identity includes every $u\in F$, including the zeros of $1+u^2$.
