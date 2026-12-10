# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s modulo 9 conjecture for OEIS A381364

## Original statement

    Let $A(x)=\sum_{n\ge 0}a(n)x^n\in\mathbb Z[[x]]$ be the normalized generating series for OEIS A381364, with $a(0)=1$, defined by the coefficientwise identity
    
    $$
    \frac13=\sum_{j\in\mathbb Z}x^j A(x)^j
      \bigl(A(x)^j+2x\bigr)^{j-1}
      \bigl(x^j+2A(x)\bigr)^{j-1}.
    $$
    
    Hanna conjectured that for every integer $n>0$,
    
    $$
    a(n)\equiv 6\pmod{9}.
    $$

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A381364 (entry dated 21 February 2025), COMMENTS and FORMULA (1).

## Definitions and assumptions

    All powers in the summand are taken in the field $\mathbb Q((x))$ of formal Laurent series. In degree $N\ge 0$, use the terms with $-K\le j\le K$ for any integer $K\ge N$. The $j>0$ terms have order at least $j$, and the $j=-k<0$ terms have order at least $k^2$. The $j=0$ term is $(1+2x)^{-1}(1+2A(x))^{-1}$. Thus each summand lies in $\mathbb Q[[x]]$, and each coefficient sum stabilizes in the indicated window.
