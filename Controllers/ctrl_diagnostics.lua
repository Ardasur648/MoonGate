local base = require("Controllers.ctrl_base")

local M = {}

function M.report()
    local lua_ver = _VERSION or "Lua"
    local mem = collectgarbage("count")
    local info = string.format('{"engine":"%s","memory_kb":%.2f,"os_time":%d}', lua_ver, mem, os.time())
    return base.json_response(info)
end

return M