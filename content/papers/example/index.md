---
title: "An Example Paper"
date: 2025-12-06
draft: true
abstract: |
  A short demonstration of what a paper can contain: sections, *emphasis*, inline math such as $e^{i\pi} + 1 = 0$, display equations, footnotes, a table and citations.
tags: [example]
---

# Introduction

Papers are plain Pandoc Markdown. The header above controls the site; the block at the end controls citations.

Inline math sits in the text, $\nabla \cdot \mathbf{E} = \rho / \varepsilon_0$, and display math stands alone:

$$
\int_{-\infty}^{\infty} e^{-x^2} \, dx = \sqrt{\pi}
$$

# Discussion

Citations use Pandoc syntax [@knuth1984; see also @lamport1994, p. 12].^[Footnotes are numbered and collected at the end.]

| Symbol | Meaning |
|--------|---------|
| $\pi$  | circle constant |
| $e$    | Euler's number |

# References {.unnumbered}

::: {#refs}
:::

---
bibliography: content/papers/example/references.bib
csl: tools/acm.csl
...
