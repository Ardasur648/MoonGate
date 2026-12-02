local M = {}

local allowed_custom_headers = {
    ["x-moongate-client"] = true,
    ["x-request-id"] = true
}

function M.validate_header(name, value)
    if not name or not value then return false end
    local lower_name = name:lower()
    if allowed_custom_headers[lower_name] then
        return #value > 0
    end
    return false
end

return M