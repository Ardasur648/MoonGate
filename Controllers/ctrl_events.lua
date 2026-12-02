local M = {}
local listeners = {}

function M.on(event_name, handler)
    if not listeners[event_name] then
        listeners[event_name] = {}
    end
    table.insert(listeners[event_name], handler)
end

function M.emit(event_name, data)
    local handlers = listeners[event_name]
    if not handlers then return end
    for _, fn in ipairs(handlers) do
        if type(fn) == "function" then
            fn(data)
        end
    end
end

return M