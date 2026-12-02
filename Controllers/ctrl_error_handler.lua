local base = require("Controllers.ctrl_base")

local M = {}

function M.handle(err, code)
    local status = code or 500
    local msg = tostring(err or "Unknown error")
    return base.error_response(msg, status)
end

function M.wrap(fn, payload)
    local ok, res = pcall(fn, payload)
    if not ok then
        return M.handle(res, 500)
    end
    return res
end

return M