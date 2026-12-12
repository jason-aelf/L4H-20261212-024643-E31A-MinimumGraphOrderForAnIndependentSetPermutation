# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Minimum number of vertices realizing a given independent set permutation

## Original statement

    For every integer $m\ge 1$ and every permutation $\pi$ of $[m]$, determine the exact minimum number of vertices $g(\pi)$ of a graph $G$ with $\alpha(G)=m$ whose independent set counts satisfy
    $$
    i_{\pi(1)}(G)\le i_{\pi(2)}(G)\le \cdots \le i_{\pi(m)}(G).
    $$
    Give an explicit determination of $g$ from the input permutation. Prove that a graph on exactly $g(\pi)$ vertices realizes the permutation and that every graph realizing $\pi$ has at least $g(\pi)$ vertices.

## Source or original work

    Taylor Ball, David Galvin, Catherine Hyry, and Kyle Weingartner, Independent set and matching permutations, Journal of Graph Theory, published in 2022. Section Four, Problem Four dot One, on page fifteen of the second author manuscript version.

## Definitions and assumptions

    Here $[m]=\{1,\ldots,m\}$. All graphs are finite and simple. An independent set is a set of pairwise nonadjacent vertices. The independence number $\alpha(G)$ is the largest size of such a set, and $i_k(G)$ is the number of independent sets with exactly $k$ vertices. The comparison uses sizes from $1$ through $m$ and permits ties.
