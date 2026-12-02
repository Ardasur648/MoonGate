local base = require("Controllers.ctrl_base")

local M = {}

function M.get_stats(body)
    local memory = collectgarbage("count")
    local info = string.format('{"memory_kb":%.2f,"time":%d}', memory, os.time())
    return base.json_response(info)
end

return M