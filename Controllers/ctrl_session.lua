local M = {}
local sessions = {}

function M.create(user_id)
    local token = "sess_" .. os.time() .. "_" .. math.random(1000, 9999)
    sessions[token] = {
        user_id = user_id,
        created_at = os.time()
    }
    return token
end

function M.get(token)
    return sessions[token]
end

function M.destroy(token)
    sessions[token] = nil
end

return M