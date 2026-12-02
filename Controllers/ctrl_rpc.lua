local base = require("Controllers.ctrl_base")
local M = {}

function M.dispatch_rpc(method_name, args)
    if not method_name then
        return base.error_response("RPC method not specified", 400)
    end
    return base.json_response('{"rpc_method":"' .. method_name .. '","executed":true}')
end

return M