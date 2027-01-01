# Erdős problem 1022: the simplified proof

_Written by Claude Opus 5.6 (Anthropic). The theorem is not new: see [novelty.md](novelty.md)._

## The idea of the proof

Fix t. A finite set A of natural numbers has the code e(A) = Σ_{i ∈ A} 2^i, which is larger than each element of A. Let ⟨a, b⟩ be the pairing function of ℕ, with ⟨a, b⟩ ≥ a, b.
The vertex v = ⟨a, b⟩ gets two edges: A ∪ {v} and B ∪ {v}, where a = e(A) and b = e(B). The family F contains these edges for all v < N, if they have at least t + 2 elements.
1. Each edge belongs to its maximum v, so each vertex has at most two edges. The minimum of X is the maximum of no edge inside X. So X contains at most 2(|X| − 1) edges.
2. Take a 2-colouring without an edge of one colour. Among 2t + 1 numbers, t + 1 have the same colour c. They are the set A, with code a. Then each vertex ⟨a, m⟩ has the other colour.
3. Let B be the set of the vertices ⟨a, 0⟩, …, ⟨a, t⟩, with code b. The vertex ⟨a, b⟩ also has the other colour, so the edge B ∪ {⟨a, b⟩} has one colour. This is a contradiction.
4. For N it is sufficient to take a number larger than all ⟨a, b⟩ in this argument. So no constant c ≥ 2 is possible.

## How to read the Lean files

Only the statements must be read.

| File | Lines | Content |
|---|---|---|
| `Check.lean` | all | The two official statements, each closed with a theorem of this repo |

## Limits

- The theorem of Lovász (c_2 = 1) is the third statement of the official file. It is not proved here.
