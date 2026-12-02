local M = {}

function M.safe_require(module_name)
    if type(module_name) ~= "string" or module_name == "" then
        return nil, "INVALID_MODULE_NAME"
    end
    local ok, mod = pcall(require, module_name)
    if not ok then
        return nil, tostring(mod)
    end
    return mod, nil
end

function M.has_module(module_name)
    local mod = M.safe_require(module_name)
    return mod ~= nil
end

return M