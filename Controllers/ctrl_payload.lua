local base = require("Controllers.ctrl_base")
local M = {}

function M.normalize(raw)
    if type(raw) ~= "string" then
        return "{}"
    end
    return raw:gsub("%s+", " ")
end

return M