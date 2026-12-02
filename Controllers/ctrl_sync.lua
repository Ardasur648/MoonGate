local base = require("Controllers.ctrl_base")
local M = {}

function M.sync_session(session_id)
    if not session_id then
        return base.error_response("Session required", 400)
    end
    return base.json_response('{"session":"' .. session_id .. '","synced":true}')
end

return M