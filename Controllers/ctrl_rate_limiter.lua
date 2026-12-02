local M = {}
local hits = {}

function M.check(key, limit, window)
    local now = os.time()
    local record = hits[key]
    if not record or (now - record.start) > (window or 60) then
        hits[key] = { count = 1, start = now }
        return true
    end
    if record.count < (limit or 10) then
        record.count = record.count + 1
        return true
    end
    return false
end

return M