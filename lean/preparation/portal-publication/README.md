# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Athanasiadis–Chapoton Conjecture 4.2 on matrix Ehrhart–Zeta duality

## Original statement

    Let $E$ be a finite nonempty set equipped with a preorder $\tau$ (a reflexive, transitive relation), and let $\tau^*$ be the opposite preorder. An order ideal is a subset $I\subseteq E$ closed downwards under $\tau$. Define the preorder polytope
    $$Q_\tau=\left\{x\in\mathbb R^E:\ x_e\ge 0\ (e\in E),\ \sum_{e\in I}x_e\le |I|\ \text{for every order ideal }I\right\}.$$
    For $k,\ell\in\mathbb N$ (including zero), let $\nabla_\tau(k,\ell)$ be the number of weak $k$-multichains of lattice points in $\ell Q_\tau$, ordered coordinatewise. Thus a multichain is a sequence $x^{(1)}\le\cdots\le x^{(k)}$ in that lattice-point poset, with repeated points permitted.
    
    Prove that
    $$\nabla_\tau(k,\ell)=\nabla_{\tau^*}(\ell,k)$$
    for every such preorder and every pair of nonnegative indices. Equivalently, $\nabla_\tau$ is the transpose of $\nabla_{\tau^*}$.

## Source or original work

    Christos A. Athanasiadis and Frédéric Chapoton, Polytopes and Posets Associated to Preorders, arXiv:2605.26916v1 (2026), DOI 10.48550/arXiv.2605.26916. Section 4.2, Conjecture 4.2, printed page 11 (PDF page 11). Definitions in equation (2), p. 2, Sections 2.1–2.3, p. 4, and Section 3.3, p. 9.

## Definitions and assumptions

    The coordinates are indexed by the elements of $E$, including distinct elements equivalent under the preorder. For $\ell\ge 0$, the lattice points of $\ell Q_\tau$ are exactly the vectors $a:E\to\mathbb N$ satisfying $\sum_{e\in I}a_e\le\ell|I|$ for every order ideal $I$. The empty multichain is unique, and $0 Q_\tau=\{0\}$. The full set $E$ is an order ideal, so the lattice-point sets are finite.
