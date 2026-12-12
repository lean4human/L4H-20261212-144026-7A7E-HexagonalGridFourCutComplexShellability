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
