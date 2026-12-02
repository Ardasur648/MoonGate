local M = {}

function M.hex_encode(str)
    if type(str) ~= "string" then
        return ""
    end
    return (str:gsub(".", function(c)
        return string.format("%02x", string.byte(c))
    end))
end

function M.hex_decode(hex)
    if type(hex) ~= "string" or #hex % 2 ~= 0 then
        return nil
    end
    if hex:find("[^0-9a-fA-F]") then
        return nil
    end
    return (hex:gsub("..", function(h)
        return string.char(tonumber(h, 16))
    end))
end

return M