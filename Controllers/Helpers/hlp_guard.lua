local M = {}

function M.require_type(val, expected_type, name)
    if type(val) ~= expected_type then
        error((name or "value") .. " must be of type " .. expected_type .. ", got " .. type(val), 2)
    end
    return val
end

function M.non_empty_string(val, name)
    if type(val) ~= "string" or #val == 0 then
        error((name or "string") .. " must be a non-empty string", 2)
    end
    return val
end

function M.clamp_num(val, min_val, max_val)
    local n = tonumber(val) or 0
    if min_val and n < min_val then
        n = min_val
    end
    if max_val and n > max_val then
        n = max_val
    end
    return n
end

return M