# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Connectivity of prefix-normal word chain generators

## Original statement

    Let $n\ge 1$. A binary word is prefix normal if every contiguous factor contains at most as many ones as the prefix of the same length. A permutation of $1,\ldots,n$ is a prefix-normal word chain generator if, starting with $1^n$ and setting the positions to zero in the order specified by the permutation, all $n+1$ states are prefix normal, including $1^n$ and $0^n$.
    
    For every $n$, can any two such generators be joined by a finite sequence of swaps of entries at neighboring positions of the permutation, with every permutation along the sequence still a prefix-normal word chain generator? The sequence may have zero swaps.

## Source or original work

    Duncan Adamson, Moritz Dudey, Pamela Fleischmann, and Annika Huch, Word Chain Generators for Prefix Normal Words, arXiv:2508.19619v1 (27 August 2025). §3, paragraph before Figure 4 (PDF p. 9). “A question arises whether all prefix normal word chain generators of a certain length are connected by such swaps.” §4 Conclusion (PDF pp. 17–18). “Is there a path from any prefix normal generator to all others, just by swapping neighbouring numbers?” Definitions 1–3 and 6 give prefix normality and the flip chain (PDF pp. 4–5).

## Definitions and assumptions

    The length $n$ is a positive integer. The two endpoints are permutations of $1,\ldots,n$ whose full flip-to-zero chains consist of prefix-normal words.
