local M = {}
local log_target = "controllers.log"

function M.set_target(path)
    if path and type(path) == "string" then
        log_target = path
    end
end

function M.write(level, tag, message)
    local entry = string.format("[%s] [%s] [%s] %s\n", os.date("%Y-%m-%d %H:%M:%S"), level or "INFO", tag or "GENERAL", message or "")
    local file = io.open(log_target, "a")
    if file then
        file:write(entry)
        file:close()
    end
end

return M