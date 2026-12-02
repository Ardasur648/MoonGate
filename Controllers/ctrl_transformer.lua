local M = {}

function M.keys_to_lower(tbl)
    local res = {}
    if type(tbl) ~= "table" then return res end
    for k, v in pairs(tbl) do
        if type(k) == "string" then
            res[k:lower()] = v
        else
            res[k] = v
        end
    end
    return res
end

function M.trim_strings(str)
    if type(str) ~= "string" then return "" end
    return (str:gsub("^%s*(.-)%s*$", "%1"))
end

return M