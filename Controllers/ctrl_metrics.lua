local base = require("Controllers.ctrl_base")

local M = {}
local request_counter = 0

function M.increment()
    request_counter = request_counter + 1
end

function M.get_metrics(body)
    local data = string.format('{"requests_total":%d}', request_counter)
    return base.json_response(data)
end

return M