# seamanticist

Papers by seamanticist, published at <https://seamanticist.github.io/>.

Each paper is one Markdown file. Hugo builds the site, Pandoc renders every paper (web page and PDF alike), and Typst typesets the PDFs.

## Writing a paper

Drop a file into `content/papers/`:

```markdown
---
title: "On Semantic Drift"
date: 2025-12-06
abstract: |
  One paragraph. *Markdown* and $math$ work here.
tags: [linguistics]
---

# Introduction

Text, $inline$ math, footnotes^[like this], tables...
```

It is published at `/papers/<file-name>/`, with a PDF beside it.

If the paper has figures or a bibliography, make it a folder instead: `content/papers/<name>/index.md`, with the files next to it.

`hugo new content papers/<name>.md` creates a file with the header filled in.

### Header

| Key        | Effect                                                    |
|------------|-----------------------------------------------------------|
| `title`    | Required.                                                 |
| `date`     | Orders the listing. Future dates stay unpublished.        |
| `abstract` | Shown under the title, in listings and in the PDF.        |
| `tags`     | Grouped at `/tags/<tag>/`.                                |
| `author`   | Defaults to `author` in `config/_default/params.yaml`.    |
| `draft`    | `true` keeps it off the site (visible in `make serve`).   |
| `pdf`      | `false` skips the PDF.                                    |

### Citations

Hugo hides the header from Pandoc, so the bibliography and citation style go in a second block at the end of the file. Paths are relative to the repository root:

```markdown
As shown by @knuth1984 [p. 12].

# References {.unnumbered}

::: {#refs}
:::

---
bibliography: content/papers/<name>/references.bib
csl: tools/acm.csl
link-citations: true
...
```

Citations use the ACM style (`tools/acm.csl`, from [citation-style-language/styles](https://github.com/citation-style-language/styles/blob/c18c1a491dc6c5db555185e9858561c8357af943/association-for-computing-machinery.csl), CC BY-SA 3.0) and link to their reference entry. `make pdf` fails if a paper has a `bibliography:` without both of these lines.

See `content/papers/example/` (a draft) for a full example.

## Building

Requires Hugo, Pandoc and Typst.

```sh
make serve   # preview at http://localhost:1313, drafts included
make build   # PDFs, then the site into public/
make clean
```

Pushing to `master` publishes via `.github/workflows/publish.yml`. One-time setup: repository Settings -> Pages -> Source: GitHub Actions.

PDFs are rebuilt by `make pdf`; `make serve` does not watch for changes to them.

## Licences

- Papers (`content/`): [CC BY 4.0](content/LICENSE)
- Everything else: [MIT](LICENSE)
