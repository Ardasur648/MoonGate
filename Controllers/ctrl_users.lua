local base = require("Controllers.ctrl_base")

local M = {}
local users = {
    {id = 1, name = "Admin"},
    {id = 2, name = "Operator"}
}

function M.list(body)
    local parts = {}
    for _, u in ipairs(users) do
        table.insert(parts, string.format('{"id":%d,"name":"%s"}', u.id, u.name))
    end
    return base.json_response("[" .. table.concat(parts, ",") .. "]")
end

function M.create(body)
    if not body or body == "" then
        return base.error_response("Empty body", 400)
    end
    return base.json_response('{"created":true}')
end

return M