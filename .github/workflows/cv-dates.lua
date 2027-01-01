-- Keep open-ended dates and year ranges together when Pandoc generates the print HTML.
function Str(token)
  if token.text:match("^%d%d%d%d—%.$") or token.text:match("%d%d%d%d–%d%d%d%d") then
    return pandoc.Span({token}, pandoc.Attr("", {"open-date"}))
  end
end
