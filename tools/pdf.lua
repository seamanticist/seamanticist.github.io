-- Pandoc filter for PDFs (see tools/pdf.yaml).

-- Dash counts in Markdown tables set fixed column widths; let Typst size columns to their content instead.
function Table(t)
  for i, spec in ipairs(t.colspecs) do
    t.colspecs[i] = {spec[1], nil}
  end
  return t
end

-- `::: landscape` prints its content on a sideways page; the web page ignores the class.
function Div(div)
  if div.classes:includes("landscape") then
    local blocks = pandoc.Blocks({pandoc.RawBlock("typst", "#page(flipped: true)[")})
    blocks:extend(div.content)
    blocks:insert(pandoc.RawBlock("typst", "]"))
    return blocks
  end
end
