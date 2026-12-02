local M = {}

local config = {
    host = "127.0.0.1",
    port = 8080,
    max_connections = 500,
    timeout = 30,
    log_path = "security.log"
}

function M.set(key, value)
    if config[key] ~= nil then
        config[key] = value
    end
end

function M.get(key)
    return config[key]
end

function M.load_from_table(tbl)
    if type(tbl) ~= "table" then
        return false
    end
    for k, v in pairs(tbl) do
        if config[k] ~= nil then
            config[k] = v
        end
    end
    return true
end

return M