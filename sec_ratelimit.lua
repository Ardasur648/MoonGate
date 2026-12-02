local M = {}

local clients = {}
local max_requests = 60
local window_seconds = 60

function M.configure(limit, window)
    max_requests = limit or max_requests
    window_seconds = window or window_seconds
end

function M.is_allowed(ip)
    local now = os.time()
    local record = clients[ip]

    if not record or (now - record.start_time) >= window_seconds then
        clients[ip] = {
            count = 1,
            start_time = now
        }
        return true
    end

    if record.count < max_requests then
        record.count = record.count + 1
        return true
    end

    return false
end

function M.cleanup()
    local now = os.time()
    for ip, record in pairs(clients) do
        if (now - record.start_time) >= window_seconds then
            clients[ip] = nil
        end
    end
end

return M