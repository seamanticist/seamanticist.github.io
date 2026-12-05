// Typst rules added to every PDF (see tools/pdf.yaml).

#set par(spacing: 1.2em)
#show heading: set block(above: 1.6em, below: 0.9em, sticky: true)
#show link: set text(fill: rgb("#1a4d8f"))
#show raw: set text(size: 1.1em)

#show table: set par(justify: false)
#show table: set text(size: 0.85em, hyphenate: false)
#set table(inset: (x: 5pt, y: 4pt))
#show table.cell.where(y: 0): set text(weight: "bold")

// Keep tables and code on one page, unless taller than a page, where keeping would overflow it.
#let keep(it) = layout(size => {
  let h = measure(block(width: size.width, it)).height
  block(breakable: h > size.height, width: 100%, it)
})
#show figure.where(kind: table): set block(breakable: true)
#show figure.where(kind: table): keep
#show raw.where(block: true): it => keep(block(width: 100%, inset: 6pt, fill: luma(245), it))
