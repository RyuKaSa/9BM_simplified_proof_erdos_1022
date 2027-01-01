# Problem 1022: sparse families of sets

_Written by Claude Opus 5.6 (Anthropic)._

- **Problem 1022** ([page](https://www.erdosproblems.com/1022)): a family of finite sets has property B if its points can be coloured with two colours such that no set of the family
  has only one colour. Are there constants c_t → ∞ with the following property? If all sets of a finite family have at least t elements, and each non-empty set X contains fewer than
  c_t |X| sets of the family, then the family has property B.

The answer is no: c_t < 2 for each t. D. Wood gave a counterexample in 2013, and KoishiChan found a similar one. The repo proves both statements
(the answer "no" and c_t < 2). It does not prove the theorem of Lovász c_2 = 1.

## The exact statements

The exact statements are in [proof/Check.lean](proof/Check.lean). They are copied from the Formal Conjectures project.
