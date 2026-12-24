if not FORMAT:match("docx") then return {} end

local function convert(list, base, level, numbered)
  local suffix = level == 1 and "" or (" " .. math.min(level, 3))
  local out = pandoc.List()
  if list.t == "OrderedList" and not numbered then
    numbered = true
    if list.start == 1 then
      out:insert(pandoc.RawBlock("openxml",
        '<w:p><w:pPr><w:pStyle w:val="ListRestart"/></w:pPr></w:p>'))
    end
  end
  for _, item in ipairs(list.content) do
    local first = true
    for _, block in ipairs(item) do
      if block.t == "BulletList" then
        out:extend(convert(block, "List Bullet", level + 1, numbered))
      elseif block.t == "OrderedList" then
        out:extend(convert(block, "List Number", level + 1, numbered))
      else
        if block.t == "Plain" then block = pandoc.Para(block.content) end
        local style = (first and base or "List Continue") .. suffix
        out:insert(pandoc.Div({ block }, pandoc.Attr("", {}, { ["custom-style"] = style })))
        first = false
      end
    end
  end
  return out
end

return { {
  traverse = "topdown",
  HorizontalRule = function()
    return pandoc.RawBlock("openxml",
      '<w:p><w:pPr><w:pStyle w:val="HorizontalLine"/></w:pPr></w:p>')
  end,
  BulletList = function(el) return convert(el, "List Bullet", 1), false end,
  OrderedList = function(el) return convert(el, "List Number", 1), false end,
} }
