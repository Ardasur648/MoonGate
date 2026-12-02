local M = {}

function M.join(...)
    local parts = {...}
    local cleaned = {}
    for _, p in ipairs(parts) do
        if type(p) == "string" and p ~= "" then
            local part = p:gsub("^/+", ""):gsub("/+$", "")
            if part ~= "" then
                table.insert(cleaned, part)
            end
        end
    end
    return table.concat(cleaned, "/")
end

function M.ext(filepath)
    if type(filepath) ~= "string" then
        return ""
    end
    return filepath:match("%.([^./\\]+)$") or ""
end

return M