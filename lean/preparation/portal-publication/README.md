# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Romik’s dyadic rationality conjecture for half-plane link patterns

## Original statement

    For every finite link pattern $\Pi'$, the probability that $\Pi'$ is a submatching of the boundary matching in the upper half-plane loop model is dyadic. With $\mathcal H$ denoting the upper half-plane and $\Pi_\omega$ the matching induced by the loop configuration, the assertion is
    $$
    \mathbb P_{\mathcal H}\bigl(\Pi'\text{ is a submatching of }\Pi_\omega\bigr)\in\mathbb Z[1/2].
    $$
    Equivalently, for each $\Pi'$ there exist an integer $a$ and a nonnegative integer $m$ such that this probability is $a/2^m$.

## Source or original work

    Dan Romik, Connectivity patterns in loop percolation I: the rationality phenomenon and constant term identities, Conjecture One dot Three, rationality assertion. Melda Akyazi-Zavadski, Nathanaël Berestycki and Sunil Chhita restate the assertion in Conjecture Two dot Five on printed page nine and report a full solution by Romik in Remark One dot Five on printed page five.

## Definitions and assumptions

    Place the two noncrossing plaquette types with equal probability, independently at each unit square of the lattice $\mathbb Z\times\mathbb Z_{\ge 0}$. Each type connects the four side midpoints in two pairs of adjacent sides. Identify midpoints on shared sides to obtain the interfaces of the completely packed $O(1)$ loop model. Almost surely the boundary interface paths are finite and pair the bottom edge midpoints. Label those midpoints in increasing order so that label $j$ has coordinates $(j-\tfrac12,0)$.
    
    A link pattern of order $k$ is a fixed-point-free involution $\pi$ of $\{1,\ldots,2k\}$ satisfying the noncrossing condition. There are no $a<b<c<d$ with $\pi(a)=c$ and $\pi(b)=d$. The boundary matching has this submatching when every point labelled $i$ from $1$ through $2k$ is connected by an interface to the point labelled $\pi(i)$.
