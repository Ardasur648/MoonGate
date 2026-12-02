local M = {}
local start_time = os.time()

function M.ping()
    return "PONG"
end

function M.uptime()
    return os.time() - start_time
end

function M.status_payload()
    return '{"module":"heartbeat","active":true,"uptime":' .. M.uptime() .. '}'
end

return M