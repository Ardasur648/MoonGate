local M = {}

function M.trim(str)
    if type(str) ~= "string" then
        return ""
    end
    return (str:gsub("^%s*(.-)%s*$", "%1"))
end

function M.split(str, sep)
    local result = {}
    if type(str) ~= "string" then
        return result
    end
    local delimiter = sep or ","
    local pattern = "([^" .. delimiter .. "]+)"
    for match in str:gmatch(pattern) do
        table.insert(result, match)
    end
    return result
end

function M.starts_with(str, prefix)
    if type(str) ~= "string" or type(prefix) ~= "string" then
        return false
    end
    return str:sub(1, #prefix) == prefix
end

return M