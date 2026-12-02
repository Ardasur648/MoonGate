local base = require("Controllers.ctrl_base")

local M = {}
local endpoints = {}

function M.add(route, fn)
    if type(route) == "string" and type(fn) == "function" then
        endpoints[route] = fn
    end
end

function M.call(route, payload)
    local fn = endpoints[route]
    if not fn then
        return base.error_response("Endpoint not found", 404)
    end
    return fn(payload)
end

return M