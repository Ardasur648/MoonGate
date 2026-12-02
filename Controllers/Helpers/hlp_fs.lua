local M = {}

function M.read_file(filepath)
    if type(filepath) ~= "string" or filepath == "" then
        return nil, "INVALID_PATH"
    end
    local f, err = io.open(filepath, "rb")
    if not f then
        return nil, tostring(err)
    end
    local content = f:read("*a")
    f:close()
    return content, nil
end

function M.write_file(filepath, content)
    if type(filepath) ~= "string" or filepath == "" then
        return false, "INVALID_PATH"
    end
    local f, err = io.open(filepath, "wb")
    if not f then
        return false, tostring(err)
    end
    f:write(tostring(content or ""))
    f:close()
    return true, nil
end

function M.exists(filepath)
    if type(filepath) ~= "string" or filepath == "" then
        return false
    end
    local f = io.open(filepath, "r")
    if f then
        f:close()
        return true
    end
    return false
end

return M