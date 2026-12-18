# Parameter-free traces on finitely generated multiplicative monoids

**Chen Yanxi** · Research paper and companion software · Repository v1.0.1 · 10 pages · 18 December 2026

[Read the paper](output/pdf/PowersOfTwo.pdf) · [TeX source](paper/main.tex) · [Lean statements](lean/Challenge.lean) · [Proofs](lean/Solution.lean) · [Releases](https://github.com/yxchen-leo/powers-of-two-traces/releases) · [BibTeX](citation.bib)

Let $D$ be a finitely generated multiplicative submonoid of $\mathbb C^\times$. Give $D$ just equality and the ternary graphs of addition and multiplication restricted to $D$. When can every parameter-free relation on $D^n$ induced by the complex field with a predicate for $D$ be defined in that smaller language without parameters?

* For finite units, exactly when each automorphism of the restricted structure extends to the field $\mathbb Q(D)$.
* In general, Theorem 1.2 combines an algebraic independence condition with a finite set of compatible symmetries. Example 7.4 shows why actual automorphisms alone can miss an obstruction.

For $D=\lbrace 2^m : m\in\mathbb Z, m\ge0\rbrace$, **the powers of two are conservatively embedded**. Equivalently, the answer to the existence question in [Noah Schweber's post](https://mathoverflow.net/questions/484017) is **no**. The expanded complex field induces no additional parameter-free relation on $D$. A direct proof uses binary carries. Theorem 2.2 allows finitely many complex parameters on the ambient side while the internal definition still uses none.

## What has been checked

**Lean 4.33.1** covers the parameter-free case of Theorem 2.2, in the relational languages of the original question.

The formal statement asks if an additional relation exists. Its negation is the positive conservative embedding result. The arbitrary-parameter extension and the general monoid classification are proved on paper.

See the [theorem map](docs/theorem-map.md) for all 3 audited declarations, the [proof outline](docs/proof-outline.md) for the paper argument and the [verification record](verification/README.md) for the tests and their limits.

## Reproduce the checks

From a checkout with Python 3.10 or later, run

```sh
python -B scripts/verify_all.py --quick
```

This verifies the recorded digests, source inventory, finite computations and TeX archive. For the Lean rebuild, fresh kernel replay and PDF build, follow [the full instructions](docs/reproducibility.md). The automated GitHub workflow runs the quick checks only.

## Attribution and citation

Noah Schweber posed the problem. The statement used here was contributed by deepqntm. AIagentPRO78 proposed an earlier formulation. James E. Hanson and pastebee pointed out related real-field work in the original discussion.

This is an author release with extensive AI assistance. See [contributions and prior work](docs/contributions.md), [version history](HISTORY.md) and [Lean metadata](formalization.yaml). No independent peer review or priority determination is claimed.

Use [CITATION.cff](CITATION.cff) or the [BibTeX entries](citation.bib). The original software is distributed under [Apache-2.0](LICENSE). The manuscript, TeX sources and PDF are [all rights reserved](paper/RIGHTS.md). See [NOTICE](NOTICE) for attribution and exclusions.
