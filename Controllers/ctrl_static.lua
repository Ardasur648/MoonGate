local base = require("Controllers.ctrl_base")

local M = {}

function M.get_page(path)
    if not path or path == "" then
        return base.error_response("Path not specified", 404)
    end
    return base.text_response("Static content for: " .. path)
end

return M