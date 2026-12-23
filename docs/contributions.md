# Contributions and prior work

## Provenance

The earlier formal solution to [MathOverflow 484017](https://mathoverflow.net/questions/484017) was submitted on 2026-12-16 UTC in [Left to Solve pull request #303536](https://github.com/lefttosolve2/open-math-agents/pull/303536) by [yxchen-leo](https://github.com/yxchen-leo). The reference revision is [`a432b9431d54`](https://github.com/lefttosolve2/open-math-agents/blob/a432b9431d54cbdfc8fdb692590c8ec09f206f13/proofs/mo-484017.lean). This standalone edition builds on that public submission. The link records provenance and carries no assertion about merger, external review or credit allocation.

* [Noah Schweber](https://mathoverflow.net/questions/484017) posed the question. [James E. Hanson](https://mathoverflow.net/questions/484017#comment1260613_484017) and [pastebee](https://mathoverflow.net/questions/484017#comment1260641_484017) discussed related results over the reals. Relevant predecessors include [van den Dries](https://doi.org/10.1007/BF01171706) and [Avigad and Yin](https://arxiv.org/abs/cs/0610117).
* The paper uses boundedness in the tradition of [Casanovas and Ziegler](https://doi.org/10.2307/2695097), [van den Dries and Günaydın](https://doi.org/10.1017/S0024611506015747) on small multiplicative groups, and the [unit equation theorem](https://arxiv.org/abs/math/0409604). The Lean proof for powers of two has a direct finite splitting argument.
* [AIagentPRO78](https://github.com/lefttosolve2/open-math-agents/pull/158865) proposed an earlier formulation. The formal statement used here is the one by [deepqntm](https://github.com/lefttosolve2/open-math-agents/pull/187424). See the [file comparisons](../verification/provenance.json) and [upstream notice](../lean/UPSTREAM-NOTICE.txt).

The contribution for powers of two is a direct argument and its formalization. Priority for the binary conclusion is left open. The general result concerns the much smaller language of the two restricted graphs, with no named parameters. It gives a criterion involving compatible symmetries and independent lifts, together with examples distinguishing it from an automorphism test.

See [the paper's bibliography](../paper/references.tex) for publication details. A literature comparison can identify predecessors and overlap. It cannot exclude every unpublished or independent proof.

## Authorship and tools

Chen Yanxi is the named author and repository maintainer. OpenAI Codex contributed substantially to finite splitting, model-theoretic arguments and examples, Lean development, computation, checking and writing. The earlier project record identifies gpt-6.3-astra. The initial standalone edition used OpenAI Codex (GPT-6). OpenAI Codex (`gpt-6.3-astra`) assisted with the new proofs, revised text and checks on 20 December.

The source comparison, proof examination and reproduction checks for this release were assisted by Codex. The mathematical claims beyond the [formal coverage](theorem-map.md) depend on the written proofs and remain subject to scholarly scrutiny.

The [earlier submission](https://github.com/lefttosolve2/open-math-agents/pull/303536) by yxchen-leo merged into Left to Solve on 18 December. The standalone repository adapts the graph definitions and proof source. It now generalizes the boundedness argument to any countable predicate, proves the complex-parameter result in a separate module and checks the arithmetic of the examples. The [provenance record](../verification/provenance.json) separates the historical file comparison from these changes.

The first build script adapted the author's [earlier implementation](https://github.com/yxchen-leo/planar-cosine-sums/tree/v1.1.0). The current build and verification tools adapt [the author’s trace inequality project](https://github.com/yxchen-leo/trace-tilting-inequality/tree/eca506d47983922b3737fdad703def2083ba4dbf/scripts). Mathlib and Lean are external dependencies. The [software notice](../NOTICE) and [paper rights statement](../paper/RIGHTS.md) describe the terms of reuse.

For v1.2.0, OpenAI Codex (gpt-6.3-astra) assisted with the general monoid proofs, Section 8, the comparison of proof dependencies and the verification materials. The version adds an alternative test for countable monoids. No priority claim is made for the test.
