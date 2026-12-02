local socket = require("socket")
local firewall = require("sec_firewall")
local ratelimit = require("sec_ratelimit")
local audit = require("sec_audit")

local M = {}

function M.listen(host, port, callback)
    local server = assert(socket.bind(host, port))
    local ip, real_port = server:getsockname()
    audit.log_event("INFO", ip, "Server started on " .. ip .. ":" .. real_port)

    while true do
        local client = server:accept()
        client:settimeout(30)
        local client_ip, client_port = client:getpeername()

        if not firewall.check_ip(client_ip) then
            audit.log_event("WARN", client_ip, "Blocked by firewall")
            client:close()
        elseif not ratelimit.is_allowed(client_ip) then
            audit.log_event("WARN", client_ip, "Rate limit exceeded")
            client:send("HTTP/1.1 429 Too Many Requests\r\n\r\n")
            client:close()
        else
            local request, err = client:receive()
            if not err and request then
                local response = callback(request, client_ip)
                client:send(response)
            end
            client:close()
        end
    end
end

return M