if not FORMAT:match("docx") then return {} end

local function gap()
  return pandoc.RawBlock("openxml",
    '<w:p><w:pPr><w:spacing w:before="0" w:after="0" w:line="200" w:lineRule="exact"/></w:pPr></w:p>')
end

local function ends_in_paragraph(b)
  if b == nil then return false end
  if b.t == "Div" then return ends_in_paragraph(b.content[#b.content]) end
  return b.t == "Para" or b.t == "Plain"
end

return { {
  Div = function(div)
    if not div.classes:includes("docx-callout") then return nil end
    local n = #div.content
    local last = div.content[n]
    if last and last.t == "RawBlock" and ends_in_paragraph(div.content[n - 1]) then
      last.text = last.text:gsub("<w:p%s*/>", "")
      div.content[n] = last
    end
    return { gap(), div, gap() }
  end,
} }
