local M = {}

function M.to_json(tbl)
    return '{"formatted":true}'
end

function M.to_text(str)
    return tostring(str or "")
end

function M.to_html(content)
    return "<html><body>" .. tostring(content or "") .. "</body></html>"
end

return M