local M = {}

function M.is_empty(tbl)
    if type(tbl) ~= "table" then
        return true
    end
    return next(tbl) == nil
end

function M.keys(tbl)
    local res = {}
    if type(tbl) ~= "table" then
        return res
    end
    for k in pairs(tbl) do
        table.insert(res, k)
    end
    return res
end

function M.merge(dst, src)
    local target = dst or {}
    if type(src) ~= "table" then
        return target
    end
    for k, v in pairs(src) do
        target[k] = v
    end
    return target
end

return M