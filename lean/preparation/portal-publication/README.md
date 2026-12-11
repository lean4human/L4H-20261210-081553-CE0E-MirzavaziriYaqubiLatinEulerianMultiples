# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mirzavaziri–Yaqubi Latin Eulerian conjecture on interior multiples

## Original statement

    Prove that for every integer $n\ge 5$ and every integer $k$ with $2\le k\le n-3$, there exists an order-$n$ Latin square $L$ whose total number of column ascents is $\Sigma(L)=kn$.

## Source or original work

    Madjid Mirzavaziri and Daniel Yaqubi, Latin Eulerian Numbers, arXiv:2609.25100v1 (19 September 2026), DOI 10.48550/arXiv.2609.25100. §4, Remark 4.16(i), p. 11, the interior-multiples part of Conjecture 4.15 on p. 10.

## Definitions and assumptions

    An order-$n$ Latin square is an $n\times n$ array with symbols $1,\ldots,n$ in which each symbol occurs exactly once in each row and each column. In column $c$, an ascent occurs at row $i$ if $1\le i<n$ and $L(i,c)<L(i+1,c)$. $\Sigma(L)$ is the sum of these counts over all columns.

## Source attribution

Authors: Madjid Mirzavaziri, Daniel Yaqubi

Location: §4, Remark 4.16(i), p. 11, the interior-multiples part of Conjecture 4.15 on p. 10.

Mirzavaziri and Yaqubi established the two unattainable values in Theorem 4.4 and identified the remaining interior multiples in Corollary 4.7. TrureTuring’s fixed theorem result proves that every one of those multiples is attained.

Previous manuscript commit: `2c0f9e1b608f7d2d19454725c59418876a47b9fc`

## 中文题面

证明对每个整数 $n\ge 5$ 和每个满足 $2\le k\le n-3$ 的整数 $k$，都存在一个 $n$ 阶拉丁方 $L$，使其各列的上升数之和为 $\Sigma(L)=kn$。

## Mathematical value

Corollary Four dot Seven identifies the interior multiples of the order missed by row permutations of the cyclic Latin square. Attaining them would fill the remaining gaps in total ascent counts identified by the authors.

## 中文价值说明

推论四点七指出，循环拉丁方只重排行时无法取到阶数的内部倍数。证明这些倍数都可取到，就能填补作者指出的总上升数取值缺口。
