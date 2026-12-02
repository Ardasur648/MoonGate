local M = {}

function M.build(status_code, body, custom_headers)
    local code = status_code or 200
    local content = body or ""
    local headers = custom_headers or {}
    
    local lines = {
        string.format("HTTP/1.1 %d OK", code),
        "Content-Length: " .. #content
    }
    
    for k, v in pairs(headers) do
        table.insert(lines, k .. ": " .. v)
    end
    
    table.insert(lines, "")
    table.insert(lines, content)
    
    return table.concat(lines, "\r\n")
end

return M