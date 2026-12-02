local M = {}

function M.process(input, funcs)
    local data = input
    if type(funcs) ~= "table" then return data end
    for _, fn in ipairs(funcs) do
        if type(fn) == "function" then
            data = fn(data)
        end
    end
    return data
end

return M