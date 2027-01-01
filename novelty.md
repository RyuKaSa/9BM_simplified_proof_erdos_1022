# Novelty

**Status:** known theorem. Only the shorter formal proof is claimed, and "no shorter one found" is the result of a search, not a proof.

## Credits for the mathematics

- Problem 1022: D. Wood (2013), and independently KoishiChan in the comments of the [problem page](https://www.erdosproblems.com/1022).
  First Lean proof: Aristotle and B. Alexeev, from the construction of KoishiChan.

## Public Lean proofs, measured on 1 January 2027

| Problem | File or repository | Lines of code | Characters |
|---|---|---|---|
| 1022 | **this repo, `Proof.lean`** (c_t < 2 and the main statement) | **64** | **3,464** |
| 1022 | znhjsnb/palomar-proofs-8, `erdos_1022/Solution.lean` (c_t < 2) | 129 | 5,163 |
| 1022 | lefttosolve2/open-math-agents (c_t < 2) | 200 | 7,998 |
| 1022 | Doug1990/formal-conjectures-lean-proofs, `erdos1022_lt_two.lean` (both statements) | 203 | 8,651 |
| 1022 | KilianTheMagnificent/open-proofs, three files (both statements) | 303 | 12,061 |
| 1022 | ChironTheCentaur/formal-conjectures-proofs, `Erdos1022WoodFC.lean` (c_t < 2) | 334 | 13,204 |
| 1022 | Jayyhk/erdos-lean (main statement) | 373 | 23,371 |
| 1022 | plby/lean-proofs, `Erdos1022.lean` (main statement) | 676 | 25,356 |

**Problem 1022.** The construction is not new. It was written down here before the public proofs were read, but it is almost the construction of KoishiChan
in the file of plby: points, then a vertex for each pair of sets of points, then a second level. New here is only the coding: the vertices are natural numbers,
and the vertex ⟨e(A), e(B)⟩ with e(A) = Σ 2^i is larger than all elements of A and B. So each edge belongs to its maximum, and the count of the edges is short.
atlas-lean has only the two statements.

Limits of this comparison:
- Most of the public files were not written to be short. The files of plby/lean-proofs come from the prover Aristotle.
- The files use different versions of Mathlib. Newer tactics (`grind`) make the files of this repo shorter.

## Search for shorter proofs (night of 31 December 2026 to 1 January 2027)

1. GitHub: code search, repository search, the collections plby/lean-proofs, Jayyhk/erdos-lean, rjwalters/lean-genius and facebookresearch/atlas-lean, and the Palomar registry.
2. Web and arXiv.
3. The complete file lists of about 1,640 Lean repositories (2.8 million names of Lean files), read with `git` and not with the search of GitHub.
   They were filtered by the number of the problem, and only partly by words of the topic. Proofs in files without this number can be missed.

**Not part of this search:** the site erdosproblems.com does not allow AI agents (see its `robots.txt`). A short proof that is only posted on its problem pages or in its forum can be missed.
