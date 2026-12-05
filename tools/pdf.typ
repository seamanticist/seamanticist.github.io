// Typst rules added to every PDF (see tools/pdf.yaml).

#set par(spacing: 1.2em)
#show heading: set block(above: 1.6em, below: 0.9em, sticky: true)
#show link: set text(fill: rgb("#1a4d8f"))
#show raw: set text(size: 1.1em)

#show table: set par(justify: false)
#show table: set text(size: 0.85em, hyphenate: false)
// Booktabs: thick top and bottom rules, thin rule under the header (Pandoc emits it), shaded alternate body rows.
#set table(
  inset: (x: 5pt, y: 4pt),
  stroke: none,
  fill: (_, y) => if y > 0 and calc.even(y) { luma(242) },
)
#set table.hline(stroke: 0.5pt)
#show table: it => box(stroke: (top: 1pt, bottom: 1pt), it)
#show table.cell.where(y: 0): set text(weight: "bold")

// Keep tables and code on one page, unless taller than a page, where keeping would overflow it.
#let keep(it, spacing: auto) = block(above: spacing, below: spacing, layout(size => {
  let h = measure(block(width: size.width, it)).height
  block(breakable: h > size.height, width: 100%, it)
}))
#show figure.where(kind: table): set block(breakable: true)
// Extra space sets tables apart from the surrounding paragraphs.
#show figure.where(kind: table): keep.with(spacing: 2.5em)
#show raw.where(block: true): it => keep(block(width: 100%, inset: 6pt, fill: luma(245), it))
