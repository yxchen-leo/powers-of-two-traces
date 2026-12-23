# Version history

## v1.2.0 · 24 December 2026

- Add Section 8 on countable monoids, finite ratios, sequence and parameter tests, and Laurent examples with arbitrary boundary subgroups.
- Compare 29 statements and audit 271 additional declarations. Express positivity in the boundary monoid directly by the two addition lemmas, keeping the independently compiled definitions aligned.
- Give the arithmetic input to the finite-unit argument explicitly. Section 9 records the scope of the formal proofs.

## v1.1.0 · 20 December 2026

* Prove boundedness for every countable complex predicate in the graph language and extend Theorem 2.2 to arbitrary finite tuples of complex parameters. Derive the original existence disproof with no parameters as a separate comparison.
* Prove the unit equation and the quotient calculations in the examples, including the exact index for all nonzero multipliers and the obstruction to a common automorphism lift.
* Clarify the two tests in the classification, the finite lists, the uses of the ultrapower and the scope of each proof. The revised manuscript is 12 pages.
* Pin Lean 4.35.0. Compare eight results with independent statements and replay the proof closure, with 41 axiom reports. The new [inventory](lean/audit.json) replaces the earlier replay list.
* [PR #303536](https://github.com/lefttosolve2/open-math-agents/pull/303536) merged into the upstream project on 18 December 2026 at 19:33:41 UTC in [1abc87c2d5d6](https://github.com/lefttosolve2/open-math-agents/commit/1abc87c2d5d6b4aca0ec4c1a8690b25cc0ab08c0). It covers the parameter-free problem.

## Repository release v1.0.1 · 18 December 2026

Distinguish the answer to the title of MathOverflow 484017 from the answer to its existence question. Make the set of nonnegative powers visible in GitHub math. The manuscript and proof sources are unchanged from v1.0.0.

## 1.0.0 · 18 December 2026

First standalone edition of *Parameter-free traces on finitely generated multiplicative monoids*.

We characterize parameter-free traces on finitely generated multiplicative submonoids of the complex numbers in the restricted addition and multiplication graphs. Infinite units require an independence condition as well as a symmetry test.

The earlier formal solution to [MathOverflow 484017](https://mathoverflow.net/questions/484017) was submitted on 2026-12-16 UTC in [Left to Solve pull request #303536](https://github.com/lefttosolve2/open-math-agents/pull/303536) by [yxchen-leo](https://github.com/yxchen-leo). The reference revision is [`a432b9431d54`](https://github.com/lefttosolve2/open-math-agents/blob/a432b9431d54cbdfc8fdb692590c8ec09f206f13/proofs/mo-484017.lean). This standalone edition builds on that public submission. The link records provenance and carries no assertion about merger, external review or credit allocation.

The [tagged release](https://github.com/yxchen-leo/powers-of-two-traces/releases/tag/v1.0.0) includes the PDF and a TeX archive. The [verification manifest](https://github.com/yxchen-leo/powers-of-two-traces/blob/v1.0.0/verification/manifest.json) identifies the checked files, toolchain and scope. The release date follows the author's local calendar.
