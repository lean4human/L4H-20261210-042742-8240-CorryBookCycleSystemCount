# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Corry et al.’s Conjecture 6.5, first clause (counting cycle systems of book graphs)

## Original statement

    For each integer $n\ge 3$, form the book graph $G_n$ by gluing $n-2$ triangles along a single common edge, with distinct third vertices. The number of cycle systems of the graphic matroid of $G_n$ is $(n-1)^{n-3}$.

## Source or original work

    Scott Corry, Anton Dochtermann, Solís McClain, David Perkinson, and Lixing Yi. Cycle Systems, Coparking Functions, and h-Vectors of Matroids. arXiv:2509.11460v1, 14 September 2025. DOI 10.48550/arXiv.2509.11460. §6.1, Conjecture 6.5, first clause (exact enumeration), p. 22 in the text and PDF. See §2.1, pp. 5–6, and §3, Definitions 3.1 and 3.3, pp. 7–8, for the graphic matroid and cycle systems.

## Definitions and assumptions

    A circuit of the graphic matroid is the edge set of a simple graph cycle. A matroid cycle is a union of circuits. The connected book graph $G_n$ has $2n-3$ edges and $n$ vertices, so its graphic matroid has corank $(2n-3)-(n-1)=n-2$. A cycle system is an unordered set $\mathcal C$ of $n-2$ matroid cycles. For every nonempty subfamily $\mathcal S\subseteq\mathcal C$, the set of edges occurring in exactly one member of $\mathcal S$ must contain a circuit. Different families of edge sets in the fixed graph are counted individually, including those related by a graph automorphism.
