local M = {}

function M.sanitize_path(path)
    if type(path) ~= "string" then
        return "/"
    end
    local clean = path:gsub("%.%.", "")
    clean = clean:gsub("//+", "/")
    clean = clean:gsub("[%c%z]", "")
    if clean:sub(1, 1) ~= "/" then
        clean = "/" .. clean
    end
    return clean
end

function M.escape_html(str)
    if type(str) ~= "string" then
        return ""
    end
    local replacements = {
        ["&"] = "&amp;",
        ["<"] = "&lt;",
        [">"] = "&gt;",
        ['"'] = "&quot;",
        ["'"] = "&#39;"
    }
    return str:gsub('[&<>"\']', replacements)
end

function M.is_safe_header(key, value)
    if type(key) ~= "string" or type(value) ~= "string" then
        return false
    end
    if key:find("[\r\n]") or value:find("[\r\n]") then
        return false
    end
    return true
end

return M