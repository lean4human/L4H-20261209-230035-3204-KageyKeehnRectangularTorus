# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kagey–Keehn Conjecture 5.1.1 on square-torus representations of rectangular torus tilings

## Original statement

    Let $n,m$ be positive integers, let $R$ be a subgroup of the square's dihedral group $D_8$, and let $T$ be a set of tile designs with a right $R$-action. Let $F$ be the decorated plane obtained by periodically lifting an $n\times m$ torus tiling with designs in $T$. Suppose $F$ is fixed by a cyclic shift followed by one of $r,r^3,rf,r^3f$ belonging to $R$, with the same element acting on the tile designs. For $g=\gcd(n,m)$, does there exist a $g\times g$ torus tiling with designs in $T$ whose periodic lift agrees with $F$ at every cell?

## Source or original work

    Peter Kagey and William Keehn, Counting tilings of the n × m grid, cylinder, and torus, arXiv:2311.13072v1 (2023). §5.1, p. 23, Conjecture 5.1.1. Figure 11 on p. 24 illustrates the 6 × 4 and 2 × 2 presentations of the same plane tiling.

## Definitions and assumptions

    An $n\times m$ torus tiling is a map $B\colon(\mathbb{Z}/n\mathbb{Z})\times(\mathbb{Z}/m\mathbb{Z})\to T$. Its plane lift is $F(x,y)=B([x]_n,[y]_m)$ on $\mathbb{Z}^2$. Write $r$ for the $90^\circ$ rotation and $f$ for reflection across a vertical line. For $h=r,r^3,rf,r^3f$, the linear part $A_h$ sends $(x,y)$ to $(-y,x),(y,-x),(y,x),(-y,-x)$, respectively. With an integer representative $u$ of the cyclic shift and an integral affine offset $c$ for the symmetry, fixedness means
    $$F(A_h(z+u)+c)=F(z)\cdot h\qquad(z\in\mathbb{Z}^2).$$
