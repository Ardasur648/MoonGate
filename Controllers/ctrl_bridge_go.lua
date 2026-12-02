local base = require("Controllers.ctrl_base")
local M = {}

function M.handle_go_request(payload)
    if not payload or payload == "" then
        return base.error_response("Invalid Go payload", 400)
    end
    return base.json_response('{"bridge":"go","status" : "processed","bytes":' .. #payload .. '}')
end

function M.verify_go_signature(sig)
    return sig and #sig > 0
end

return M