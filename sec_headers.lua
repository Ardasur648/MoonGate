local M = {}

local default_headers = {
    ["X-Content-Type-Options"] = "nosniff",
    ["X-Frame-Options"] = "DENY",
    ["X-XSS-Protection"] = "1; mode=block",
    ["Referrer-Policy"] = "strict-origin-when-cross-origin",
    ["Content-Security-Policy"] = "default-src 'self'",
    ["Strict-Transport-Security"] = "max-age=31536000; includeSubDomains"
}

function M.set_header(name, value)
    default_headers[name] = value
end

function M.apply(response_headers)
    local result = response_headers or {}
    for k, v in pairs(default_headers) do
        if not result[k] then
            result[k] = v
        end
    end
    return result
end

function M.serialize()
    local lines = {}
    for k, v in pairs(default_headers) do
        table.insert(lines, k .. ": " .. v)
    end
    return table.concat(lines, "\r\n")
end

return M