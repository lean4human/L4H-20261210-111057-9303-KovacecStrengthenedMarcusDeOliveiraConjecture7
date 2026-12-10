# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kovačec’s strengthened Marcus–de Oliveira conjecture (Conjecture 7)

## Original statement

    Let $A=\{a_1,\ldots,a_n\}$ and $B=\{b_1,\ldots,b_n\}$ be multisets of complex numbers. Write $D_A=\operatorname{diag}(a_1,\ldots,a_n)$ and $D_B=\operatorname{diag}(b_1,\ldots,b_n)$. Define the determinant range by
    $$
    \Delta(A,B)=\{\det(D_A+UD_BU^*):U\in\mathrm{U}(n)\}.
    $$
    
    For $\sigma\in S_n$, put $z_\sigma=\prod_{i=1}^n(a_i+b_{\sigma(i)})$. Form the graph $G(A,B)$ by taking the union of the closed straight line segments $[z_\sigma,z_{\sigma\circ(i\,j)}]$ over $\sigma\in S_n$ and distinct indices $i,j$. A point $p\in\mathbb{C}$ is exterior to $G(A,B)$ if for every real $M>0$ there is a $q\in\mathbb{C}$ with $|p-q|=M$ and $[p,q]\cap G(A,B)=\varnothing$.
    
    Suppose the boundary $J$ of the set of exterior points is a Jordan curve. Let $J(A,B)$ be the bounded connected component of $\mathbb{C}\setminus J$. Must
    $$
    \Delta(A,B)\subseteq\overline{J(A,B)}
    $$
    hold for every such pair $A,B$?

## Source or original work

    Alexander Kovačec, “A conjecture more precise and stronger than the one by Marcus and de Oliveira,” DMUC Preprint 26-11, v1 (2026). DMUC Preprint 26-11, v1, §2, p. 5, Conjecture 7 and Definition 6(b). The determinant range and permutation products are defined in §1, p. 2, and the graph is described in §2, p. 4. The linked TrureTuring source note preserves the v1 wording. The cited DMUC PDF is v2 (4 November 2026), A Large Polygonal Region Contained in a Simply Connected Marcus de Oliveira Region, which reports the counterexamples in §4, PDF pp. 8–9.

## Definitions and assumptions

    Repetitions in either multiset are allowed. Here $S_n$ is the permutation group, $(i\,j)$ swaps positions $i$ and $j$, $U^*$ is the conjugate transpose, and closure and boundary use the usual topology of $\mathbb{C}$. The Jordan curve hypothesis gives a unique bounded component of the complement. The Lean formulation quantifies over each point of the complement whose connected component is bounded.
