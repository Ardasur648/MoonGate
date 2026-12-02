local M = {}
local queue = {}

function M.enqueue(task_name, payload)
    table.insert(queue, {
        name = task_name,
        data = payload,
        time = os.time()
    })
    return #queue
end

function M.pop()
    if #queue == 0 then return nil end
    return table.remove(queue, 1)
end

function M.size()
    return #queue
end

return M