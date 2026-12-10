# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hutton–Mehta–Vukovic Conjecture 1.5 on minimum output overlap for orthogonal C–Q inputs

## Original statement

    Let $n,d,k$ be natural numbers with $2\le k\le n$. Take any density matrices $\sigma_1,\ldots,\sigma_n\in M_d(\mathbb{C})$ and any orthonormal family $u_1,\ldots,u_k\in\mathbb{C}^n$. The classical–quantum channel specified by the $\sigma_i$ sends the pure input $u_r$ to
    
    $$
    \tau_r = \sum_{i=1}^{n} |u_{r,i}|^2\,\sigma_i.
    $$
    
    Let $\mathcal{I}_{n,k}$ be the set of ordered $k$-tuples of pairwise distinct indices in $[n]=\{1,\ldots,n\}$. Is the following inequality always true?
    
    $$
    \frac{1}{k(k-1)}\sum_{r\ne s}\operatorname{Tr}(\tau_r\tau_s)
    \;\ge\;
    \min_{(i_1,\ldots,i_k)\in\mathcal{I}_{n,k}}
    \frac{1}{k(k-1)}\sum_{r\ne s}\operatorname{Tr}(\sigma_{i_r}\sigma_{i_s}).
    $$
    
    Each sum over $r\ne s$ runs over ordered pairs in $[k]$. The value on the right is attained by taking the computational basis vectors $u_r=e_{i_r}$ from a minimizing tuple.

## Source or original work

    Kiera Hutton, Arthur Mehta, and Andrej Vukovic, Deciding Whether a C–Q Channel Preserves a Bit is QCMA-Complete, arXiv:2508.10664v1 (14 August 2025). DOI 10.48550/arXiv.2508.10664. §1, Conjecture 1.5, printed p. 3 and PDF p. 3.

## Definitions and assumptions

    Each $\sigma_i$ is positive semidefinite with $\operatorname{Tr}(\sigma_i)=1$. For all $r,s\in[k]$, $\sum_{i=1}^n\overline{u_{r,i}}\,u_{s,i}=\delta_{rs}$. The normalization uses $2\le k$, and $k\le n$ ensures that $\mathcal{I}_{n,k}$ is nonempty.
