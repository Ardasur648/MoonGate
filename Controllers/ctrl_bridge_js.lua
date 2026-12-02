local base = require("Controllers.ctrl_base")
local M = {}

function M.handle_js_event(data)
    if not data then
        return base.error_response("Missing JS event data", 400)
    end
    return base.json_response('{"bridge":"js","received":true}')
end

function M.format_json_response(tbl_str)
    return base.json_response(tbl_str or "{}")
end

return M