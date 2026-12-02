local M = {}

function M.json_response(data)
    return '{"status":"success","data":' .. tostring(data) .. '}'
end

function M.text_response(text)
    return tostring(text or "")
end

function M.error_response(message, code)
    return string.format('{"status":"error","code":%d,"message":"%s"}', code or 400, message or "Bad Request")
end

return M