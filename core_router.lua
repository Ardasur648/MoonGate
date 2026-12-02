local sanitizer = require("sec_sanitizer")
local headers = require("sec_headers")

local M = {}
local routes = {}

function M.register(method, path, handler)
    if not routes[method] then
        routes[method] = {}
    end
    routes[method][path] = handler
end

function M.dispatch(method, raw_path, body)
    local path = sanitizer.sanitize_path(raw_path)
    local method_routes = routes[method]

    if not method_routes or not method_routes[path] then
        local resp_body = "404 Not Found"
        local hdrs = headers.serialize()
        return string.format("HTTP/1.1 404 Not Found\r\n%s\r\nContent-Length: %d\r\n\r\n%s", hdrs, #resp_body, resp_body)
    end

    local handler = method_routes[path]
    local success, result = pcall(handler, body)

    if not success then
        local resp_body = "500 Internal Server Error"
        local hdrs = headers.serialize()
        return string.format("HTTP/1.1 500 Internal Server Error\r\n%s\r\nContent-Length: %d\r\n\r\n%s", hdrs, #resp_body, resp_body)
    end

    local hdrs = headers.serialize()
    return string.format("HTTP/1.1 200 OK\r\n%s\r\nContent-Length: %d\r\n\r\n%s", hdrs, #result, result)
end

return M