local M = {}
local store = {}
local ttl_map = {}

function M.set(key, value, ttl)
    store[key] = value
    ttl_map[key] = os.time() + (ttl or 60)
end

function M.get(key)
    local expire = ttl_map[key]
    if not expire or os.time() > expire then
        store[key] = nil
        ttl_map[key] = nil
        return nil
    end
    return store[key]
end

function M.clear()
    store = {}
    ttl_map = {}
end

return M