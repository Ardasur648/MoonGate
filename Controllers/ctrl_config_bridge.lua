local M = {}
local local_settings = {
    debug = false,
    max_items = 100
}

function M.get(key)
    return local_settings[key]
end

function M.set(key, value)
    if local_settings[key] ~= nil then
        local_settings[key] = value
        return true
    end
    return false
end

return M