local M = {}

function M.now()
    return os.time()
end

function M.iso_utc(timestamp)
    local ts = timestamp or os.time()
    return os.date("!%Y-%m-%dT%H:%M:%SZ", ts)
end

function M.elapsed(start_ts)
    local start = tonumber(start_ts) or os.time()
    local diff = os.time() - start
    if diff < 0 then
        return 0
    end
    return diff
end

return M