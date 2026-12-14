# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Shellability of four-cut complexes of single-layer hexagonal grid graphs

## Original statement

    For every pair of positive integers $m,n$, is the four-cut complex $\Delta_4(H_{1\times m\times n})$ shellable? This is the case $k=4$ of Chandrakar's Question 5.1.
    
    For a graph $G$ with vertex set $V$, the facets of $\Delta_4(G)$ are the sets $V\setminus T$ for which $T\subseteq V$, $|T|=4$, and the induced subgraph $G[T]$ is disconnected. The faces are all subsets of these facets.
    
    A shelling is an ordering $F_1,\ldots,F_s$ of all the facets such that for every $1\le i<j\le s$ there are $1\le \ell<j$ and $v\in F_j\setminus F_i$ with $F_\ell\cap F_j=F_j\setminus\{v\}$. If there are no facets, the complex is void and the empty ordering is a shelling.

## Source or original work

    Himanshu Chandrakar, On Shellability of 3-Cut Complexes of Hexagonal Grid Graphs, third preprint version, December 2026. Question Five dot One on page seventeen, restricted to the four-cut case.

## Definitions and assumptions

    Let $m,n$ be positive integers, and set $q=n+mn$ and $h=m+q$. The graph $H_{1\times m\times n}$ is the simple graph from Definition 2.1. Its vertex labels are the integers in $[1,2m+2n+2mn]$. All intervals below contain only integers and include both endpoints. The undirected edge set is the union of four families.
    
    $$
    \begin{aligned}
    E_1&=\bigl\{\{i,i+h\}:i\in[1,m]\cup[q+1,h]\bigr\},\\
    E_2&=\bigl\{\{i,i+q\}:i\in[m+1,h]\bigr\},\\
    E_3&=\bigl\{\{i,i+h+1\}:i\in[1,h-1]\bigr\},\\
    E_4&=\bigcup_{t=1}^{n-1}\bigl\{\{i,i+h+2\}:t(m+1)\le i\le t(m+1)+m-1\bigr\}.
    \end{aligned}
    $$
    
    The fourth family is empty when $n=1$.

## Source attribution

Authors: Himanshu Chandrakar

Location: Question Five dot One on page seventeen of the third preprint version, for cut size four and all positive grid dimensions.

Himanshu Chandrakar posed the question for all cut sizes starting at four. The same preprint proves shellability at cut size three. Trureturing formalized an affirmative answer at cut size four for every positive pair of grid dimensions.

Previous manuscript commit: `bb430e8d7891812333b7f27b5aae767f82307e05`

## 中文题名

单层六边形网格图的四割复形是否可壳

## 中文题面

对任意正整数 $m,n$，四割复形 $\Delta_4(H_{1\times m\times n})$ 是否可壳？这是 Chandrakar 第 5.1 问中 $k=4$ 的情形。

设图 $G$ 的顶点集为 $V$。$\Delta_4(G)$ 的极大面为所有满足以下条件的 $V\setminus T$：$T\subseteq V$，$|T|=4$，且诱导子图 $G[T]$ 不连通。各极大面的所有子集构成复形的面。

一个壳序是所有极大面的排序 $F_1,\ldots,F_s$，使得对每个 $1\le i<j\le s$，都存在 $1\le \ell<j$ 和 $v\in F_j\setminus F_i$，满足 $F_\ell\cap F_j=F_j\setminus\{v\}$。若没有极大面，所得复形为虚复形，空排序是一个壳序。

## 中文假设

设 $m,n$ 为正整数，令 $q=n+mn$，$h=m+q$。$H_{1\times m\times n}$ 采用定义 2.1 中的简单图，顶点标签为 $[1,2m+2n+2mn]$ 内的整数。以下区间均取整数并包含端点。无向边集为以下四族的并。

$$
\begin{aligned}
E_1&=\bigl\{\{i,i+h\}:i\in[1,m]\cup[q+1,h]\bigr\},\\
E_2&=\bigl\{\{i,i+q\}:i\in[m+1,h]\bigr\},\\
E_3&=\bigl\{\{i,i+h+1\}:i\in[1,h-1]\bigr\},\\
E_4&=\bigcup_{t=1}^{n-1}\bigl\{\{i,i+h+2\}:t(m+1)\le i\le t(m+1)+m-1\bigr\}.
\end{aligned}
$$

当 $n=1$ 时，第四族为空。

## 中文来源说明

Himanshu Chandrakar，《六边形网格图三割复形的可壳性》，arXiv 预印本第三版，二〇二六年十二月九日。第十七页问题五点一询问从四起的所有割数。本条记录四割情形。所引 Trureturing 定理证明任意一对正整数网格尺寸对应的四割复形均可壳。
