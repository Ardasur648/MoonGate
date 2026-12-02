local base = require("Controllers.ctrl_base")

local M = {}

function M.index(body)
    return base.text_response("Welcome to MoonGate 1.0 Server")
end

function M.health(body)
    return base.json_response('{"status":"UP","uptime":' .. os.time() .. '}')
end

return M