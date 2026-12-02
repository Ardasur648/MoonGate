local audit = require("sec_audit")

local M = {}
local is_running = false

function M.startup()
    is_running = true
    audit.log_event("INFO", "SYSTEM", "MoonGate lifecycle initialized")
end

function M.shutdown()
    is_running = false
    audit.log_event("INFO", "SYSTEM", "MoonGate lifecycle terminated gracefully")
end

function M.status()
    return is_running
end

return M