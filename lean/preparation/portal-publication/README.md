# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ptaszyński’s sharp lower endpoint for skewness plus kurtosis in a unidirectional Markov cycle

## Original statement

    Consider a unidirectional Markov cycle on $n\ge 2$ states. Let $k_i>0$ be the rate from state $i$ to its successor modulo $n$, and set $R_j(k)=\sum_{i=0}^{n-1}(k_i^{-1})^j$. The winding-current skewness $S$ and kurtosis $K$ are the third-to-first and fourth-to-second scaled current-cumulant ratios. The appendix gives the formulas
    $$
    S(k)=\frac{3R_2(k)^2}{R_1(k)^4}-\frac{2R_3(k)}{R_1(k)^3},
    \qquad
    K(k)=\frac{15R_2(k)^2}{R_1(k)^4}-\frac{20R_3(k)}{R_1(k)^3}
         +\frac{6R_4(k)}{R_1(k)^2R_2(k)}.
    $$
    
    Is $-8/27$ the sharp lower endpoint in the following sense? For every finite $n\ge 2$ and every such rate vector $k$, one has $S(k)+K(k)>-8/27$. For every $\varepsilon>0$ there is some $n\ge 2$ and some such $k$ with $S(k)+K(k)<-8/27+\varepsilon$. Thus the endpoint is the infimum over all sizes and is never attained by a finite positive cycle.
    
    Ptaszyński obtained the candidate endpoint in Eq. (79) using the numerically conjectured extremal pattern of one rate $ab$ and $n-1$ rates $b$. The calculation takes $a=A/n$, $A=1/2$, and $n\to\infty$. The inequality above ranges over arbitrary positive rates.

## Source or original work

    Krzysztof Ptaszyński, Bounds on skewness and kurtosis of steady state currents, arXiv:2204.08421v4 (2022), Phys. Rev. E 106, 024119, DOI 10.1103/PhysRevE.106.024119.

## Definitions and assumptions

    The state count $n$ is a finite integer with $n\ge 2$. Only jumps to the cyclic successor are allowed as in Eq. (75), with a strictly positive rate at each state. For $n=2$ a complete turn uses both successor jumps, $1\to2$ and $2\to1$. The two current ratios use the same rate vector. State counts and rates may both vary for sharpness.
