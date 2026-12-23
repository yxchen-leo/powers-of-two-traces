# Verification record

Version 1.2.0 · [Manifest](manifest.json) · [SHA-256 inventory](SHA256SUMS) · [How to reproduce the checks](../docs/reproducibility.md)

| Check | Result |
| --- | --- |
| [Fresh build](lean.log) | 46 modules built from the pinned Lean and Mathlib sources with cached dependencies |
| Axiom audit | 300 declarations, each using only `Classical.choice`, `Quot.sound` and `propext` |
| Independent comparison | `Lake.Check` matched the 29 selected statements and their referenced definitions |
| Kernel replay | `leanchecker --from-export` accepted the solution with all audited declarations and their dependencies |
| [Finite examples](computations.log) | The recorded output agrees with the new run |
| [Manuscript](paper.log) | Tectonic compiled the manuscript from source and again from a fresh extraction |
| [Margins](../scripts/check_pdf.py) | All 15 pages passed the one-inch check, including running heads and page numbers |

The separate `Challenge.lean` file contains 29 deliberate placeholders. The solution imports none of them. The comparison used the public Lake libraries and Lean kernel on Windows. The optional Linux comparator has its own CI output. The [theorem map](../docs/theorem-map.md) describes the relation of the formal statements to the mathematics in the paper.

Run `python scripts/verify_release.py` to check the file inventory. The manifest covers the source files, PDF and logs. The checksum list also covers the manifest and excludes itself. Checksums establish file identity. They make no claim about mathematical novelty or peer review.

## Two source archives

The manuscript source package `paper-source.zip` contains the TeX sources for the article. Its digest is `0341e2e0806e9777a6a6c30fbced11fdfd8fc5ec78195293576870164adcccec`.

Running `python scripts/package_arxiv.py --test` also includes the Lean library, verification scripts and programs for the examples. The resulting `PowersOfTwo-arXiv.zip` has 71 files. Its SHA-256 is `db18c6eec05a15255769bcbb0b1a2edabd885920b29a95f920e889fc698aa33c`.
