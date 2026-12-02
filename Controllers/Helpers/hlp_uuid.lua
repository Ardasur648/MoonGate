local M = {}

local seeded = false

local function ensure_seed()
    if not seeded then
        local ptr = tonumber(tostring({}):match("0x(%x+)"), 16) or 0
        math.randomseed((os.time() * 100000) + ptr)
        seeded = true
    end
end

function M.v4()
    ensure_seed()
    local template = "xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx"
    return (template:gsub("[xy]", function(c)
        local v = (c == "x") and math.random(0, 15) or math.random(8, 11)
        return string.format("%x", v)
    end))
end

function M.short_id(len)
    ensure_seed()
    local n = tonumber(len) or 12
    if n < 1 then n = 1 end
    local alphabet = "abcdefghijklmnopqrstuvwxyz0123456789"
    local out = {}
    for i = 1, n do
        local idx = math.random(1, #alphabet)
        out[i] = alphabet:sub(idx, idx)
    end
    return table.concat(out)
end

return M