local M = {}

local blacklist = {}
local whitelist = {}
local use_whitelist = false

function M.set_whitelist_mode(enabled)
    use_whitelist = enabled
end

function M.block_ip(ip)
    blacklist[ip] = true
end

function M.unblock_ip(ip)
    blacklist[ip] = nil
end

function M.allow_ip(ip)
    whitelist[ip] = true
end

function M.check_ip(ip)
    if not ip then
        return false
    end
    if blacklist[ip] then
        return false
    end
    if use_whitelist and not whitelist[ip] then
        return false
    end
    return true
end

return M