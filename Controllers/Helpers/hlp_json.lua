local M = {}

function M.escape_str(str)
    if type(str) ~= "string" then
        return ""
    end
    local map = {
        ['"'] = '\\"',
        ['\\'] = '\\\\',
        ['\b'] = '\\b',
        ['\f'] = '\\f',
        ['\n'] = '\\n',
        ['\r'] = '\\r',
        ['\t'] = '\\t'
    }
    return str:gsub('["\\\b\f\n\r\t]', map)
end

function M.kv_object(tbl)
    if type(tbl) ~= "table" then
        return "{}"
    end
    local items = {}
    for k, v in pairs(tbl) do
        local key = M.escape_str(tostring(k))
        local val
        if type(v) == "number" or type(v) == "boolean" then
            val = tostring(v)
        else
            val = '"' .. M.escape_str(tostring(v)) .. '"'
        end
        table.insert(items, '"' .. key .. '":' .. val)
    end
    return "{" .. table.concat(items, ",") .. "}"
end

return M