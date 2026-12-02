local M = {}

local max_body_size = 1048576
local max_header_size = 8192
local log_file = "security.log"

function M.configure(body_limit, header_limit, path)
    max_body_size = body_limit or max_body_size
    max_header_size = header_limit or max_header_size
    log_file = path or log_file
end

function M.check_payload_size(headers_raw, body_raw)
    if headers_raw and #headers_raw > max_header_size then
        return false, "HEADER_TOO_LARGE"
    end
    if body_raw and #body_raw > max_body_size then
        return false, "PAYLOAD_TOO_LARGE"
    end
    return true, nil
end

function M.log_event(level, ip, message)
    local timestamp = os.date("%Y-%m-%d %H:%M:%S")
    local entry = string.format("[%s] [%s] [%s] %s\n", timestamp, level, ip or "UNKNOWN", message)
    local file = io.open(log_file, "a")
    if file then
        file:write(entry)
        file:close()
    end
end

return M