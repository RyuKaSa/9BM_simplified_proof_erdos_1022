# Verification

Three separate levels. A higher level does not replace a lower level.

## Level 1: Lean kernel

- **Status:** passed, 2027-01-01.
- **Command:** `lake build` in `proof/`, with Lean 4.36.0 and Mathlib v4.36.0 (arm64 macOS). All files build without errors.
- **Output:** the 2 theorems listed in [README.md](README.md) depend only on `propext`, `Classical.choice` and `Quot.sound`, the three standard axioms of Lean.
- **Replay:** `leanchecker` (part of the Lean toolchain) replayed the modules `Proof`, `Check` in the kernel without errors, one module in each call. It trusts Mathlib.
- **Search of the files:** no `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `extern` or `unsafe`.

## Level 2: statement fidelity (Claude, AI review)

- **Status:** passed, 2027-01-01. This first check was done by the model that wrote the proof, in the same session. It is not an independent review.
- **Method:** a script copied the statements, with the definitions that they use, from the file 1022 of google-deepmind/formal-conjectures (version of 1 January 2027) into `proof/Check.lean`.
  In the statements, only `sorry` was replaced, by a theorem of this repo or a short term that uses one. Lean accepts all of them.
- **Differences from the original file:** it imports `FormalConjecturesUtil`; `proof/Check.lean` imports only the proof and Mathlib. The name of the namespace is different,
  and the attributes (`@[category ...]`), the docstrings and the module header are left out. This does not change the meaning.
- **Trust in the official statements:** whether these statements say what Erdős asked is decided by the Formal Conjectures project.

### Second AI review (Claude Opus 5.6, 2027-01-01)

RyuKaSa left the review to Claude. This is a second AI review in a new session, which had not seen the session that wrote the proof. It is not a human review.

- **Statements:** the official file 1022 was downloaded again. A script compared the three definitions and the two statements without comments and spaces: they are identical.
- **Meaning:** not empty. X must be non-empty in the definition. The bound c < 2 is strict, and the proof also excludes c = 2.
- **Lean:** all proof files were read. They contain no macro, new notation, `set_option` or axiom, and nothing that hides a name of Mathlib. `Proof.lean` and `Check.lean` were compiled again from the source. `leanchecker` passes, and a separate test file gives the same axioms.
- **Written proof:** the steps of [solution.md](solution.md) are correct.
- **New numerical test** (written from the definitions; the script is not in the repo): for t = 0 and 1, the number of edges inside X was never more than 2(|X| − 1): all non-empty X for N = 6, 10 and 14, and 3,000 random X for each of N = 100 and 1000.
  For t = 0 and N = 6 a complete search finds no 2-colouring. The argument that no 2-colouring exists was checked for t = 0 to 3 with exact integers (170 cases).
- **Numbers:** the line counts of this repo and of all public files in the table of [novelty.md](novelty.md) were counted again. They agree. One longer public proof was added to the table.
- **Not checked:** the paper of Wood.

## Level 3: human review (RyuKaSa)

- **Status:** not done. RyuKaSa left this review to Claude (see "Second AI review" above).
- **To read:** `proof/Check.lean`, next to the official statement and the problem page.
- **Expert review:** not yet.
