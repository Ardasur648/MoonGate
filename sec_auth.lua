local M = {}

local valid_tokens = {}

function M.register_token(token, role)
    valid_tokens[token] = {
        role = role or "user",
        created = os.time()
    }
end

function M.revoke_token(token)
    valid_tokens[token] = nil
end

function M.verify_header(auth_header)
    if type(auth_header) ~= "string" then
        return false, nil
    end
    local token = auth_header:match("^Bearer%s+(.+)$")
    if not token then
        return false, nil
    end
    local data = valid_tokens[token]
    if not data then
        return false, nil
    end
    return true, data.role
end

function M.generate_token(length)
    local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    local len = length or 32
    local res = {}
    math.randomseed(os.time() + tonumber(tostring({}):match("0x(%x+)"), 16))
    for i = 1, len do
        local idx = math.random(1, #chars)
        res[i] = chars:sub(idx, idx)
    end
    return table.concat(res)
end

return M