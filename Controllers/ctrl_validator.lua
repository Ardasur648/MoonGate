local M = {}

function M.is_string(val)
    return type(val) == "string" and #val > 0
end

function M.is_number(val)
    return type(val) == "number" or (type(val) == "string" and tonumber(val) ~= nil)
end

function M.validate_length(val, min, max)
    if type(val) ~= "string" then return false end
    local len = #val
    if min and len < min then return false end
    if max and len > max then return false end
    return true
end

return M