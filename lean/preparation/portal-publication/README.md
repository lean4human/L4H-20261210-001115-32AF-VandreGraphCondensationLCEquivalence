# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Vandré et al. Conjecture 16 on preservation of LC equivalence under graph condensation

## Original statement

    Let $G$ and $G'$ be finite simple connected graphs on the same labelled vertex set $V$, and let $C \subseteq V$. In each of the two graphs, suppose every vertex of $C$ has at most one neighbor in $V \setminus C$.
    
    Conjecture 16 asserts that if $G$ and $G'$ are LC-equivalent, then their condensations $G_C$ and $G'_C$ are LC-equivalent.

## Source or original work

    Lina Vandré, Jarn de Jong, Frederik Hahn, Adam Burchardt, Otfried Gühne and Anna Pappa, Distinguishing Graph States by the Properties of Their Marginals, arXiv:2406.09956v2 (2025), DOI 10.48550/arXiv.2406.09956. §V, p. 13, Conjecture 16. The paper sets the simple connected graph convention in §II.A, p. 2, defines local complementation in §II.C.2, Definition 4, pp. 4–5, and defines condensation in §V, Definition 13, p. 12.

## Definitions and assumptions

    Local complementation at a vertex toggles adjacency between each pair of its distinct neighbors. LC equivalence means that a finite sequence of local complementations takes one graph to the other with vertex labels fixed.
    
    To form $G_C$, replace $C$ by a fresh vertex $c$, retain all edges between vertices in $V \setminus C$, and join $c$ to an outside vertex exactly when that vertex has a neighbor in $C$. Use the same fresh label for both condensations. The conjecture bounds the outside neighbors in $G$ and $G'$, the two graphs being compared.
