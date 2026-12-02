local M = {}

function M.parse_query(query_string)
    local params = {}
    if not query_string then return params end
    for k, v in query_string:gmatch("([^&=]+)=([^&=]+)") do
        params[k] = v
    end
    return params
end

function M.parse_headers(header_block)
    local headers = {}
    if not header_block then return headers end
    for line in header_block:gmatch("[^\r\n]+") do
        local k, v = line:match("^([^:]+):%s*(.+)$")
        if k and v then
            headers[k:lower()] = v
        end
    end
    return headers
end

return M