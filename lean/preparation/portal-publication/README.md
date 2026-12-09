# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Yang–Chen–Li–Fei–Wang conjecture on amending incoherent channels by a unitary

## Original statement

    Fix a reference basis in dimension $d$. A channel is coherence-breaking if it sends every density matrix to a diagonal matrix in this basis. Its coherence-breaking index $n(\Phi)$ is the least positive integer $k$ for which $\Phi^k$ is coherence-breaking, where powers denote repeated composition.
    
    Prove that for every incoherent channel $\Phi$ with finite coherence-breaking index $n=n(\Phi)\ge 2$, there exists a unitary $U$ on $\mathbb{C}^d$ such that
    $$
    \Phi\circ(\Lambda_U\circ\Phi)^{n-1},\qquad \Lambda_U(X)=UXU^\dagger,
    $$
    is not coherence-breaking. The composite uses $n$ copies of $\Phi$ and the same $\Lambda_U$ between each consecutive pair. Thus some density matrix has an output with a nonzero off-diagonal entry.

## Source or original work

    Long-Mei Yang, Bin Chen, Tao Li, Shao-Ming Fei and Zhi-Xi Wang, Amending coherence-breaking channels via unitary operations, arXiv:1810.09642v1 (23 October 2018). arXiv:1810.09642v1, §5 (Conclusions), printed and PDF p. 7, the conjecture beginning “In addition, for a d-dimensional quantum channel Φ with n(Φ) ≥ 2”. The definitions and the index are in §2, p. 2, Eq. (1) and the preceding paragraph.

## Definitions and assumptions

    A density matrix is positive semidefinite with trace one. The channel $\Phi(X)=\sum_s K_s X K_s^\dagger$ has a finite Kraus representation with $\sum_s K_s^\dagger K_s=I$ in which each column of each $K_s$ has at most one nonzero entry. This column condition represents incoherence in the reference basis. The index assumption means that $\Phi^n$ is coherence-breaking and $\Phi^k$ fails to be coherence-breaking for every $1\le k<n$.
