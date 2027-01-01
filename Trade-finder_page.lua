local _0x1 = {
    "HMpd0Gcz0FC73MhOuHxZJZejc5UiGLbjp/TcDJEE534VyRPCe3zgBqafxQXxLUQwj/1jx2JUuuep5NASmVn3bgqLSd55eOoSsMOMFu5xUCGK/GPDZFK7/+fk0BKZWfc0BMpV1GUuvwGn2NpE+mtUZdvqMpc5BbC5q6XVV8UQt24Sw1vQPyq9U6WLi0euZgU01OY4nW8C94Gk+NABnAncOwiXHowrdO4NpueBFbgqSCGG+1+fdQX8q7aqk0KFWuZ5FMRK0Ckz4BLjmZED/XZuYZvhLud5Q6XMreOaQI4UoykW0FDSf3rgDuHNnBv9MBEjhqd13WMXsOWsnd8Pk0jvKy+VRoIrLq8SopqPFux2bhbP8yLDYlax+Lzl2g6XC6oBGcMexXJj6kic3ZBAsX5PbMPxZtpjVKHip/mRQIRB5mV6hR6RK3/gA6KByCyoJgV9w4ww1zgX6Ku49NIMnAHlfh7GSthkfadJ45+NB+0sX3GPvGHLfkOn4qbwkwWeTaoBUIUekWJ1rz/zldxT+TBVcZeqcMolaOXz/b6TXc0JoW0Fy13FYnzhQuOZgBb2fm5hm+Agki1o5fP9t9YOlCPmZRSvV9crZ/YQpsW3Q+BtGHGd7iCNa0K76Lz+3A7SCfdjFcsew25n+hKtzY0d/FRdPoCybI9SB6295LfsUIgeozZQ1V3QZ3+nBraDiwfxMV95ytkgjy0Xp+684sEO0Hazc0KfdsV/Y8gFt8W3Q+BvEX/N8yKJeQr3q+a5kxSfWvd5GctZmSN8/ECig4xT9y0fJYq+ZY9sWbGrp+SdFJlE5iNZjB7eeTO/SernjR38dzs4hfNuwHkXiruwoZMPggn3cgDAFu47a7hJ45PVU7otRSOKvWeNLUO97qa3wQWEXPFlUMBQ1QF66UDgstgLr34NcdbjMI95X7Dl6OXWFIVb7SsVy1q7Z3zsAa/Nt0PgZhFsw6B03WRZsqW74tFIrxn7PFyFD50rIqZqqovILKgmCXHe7iCNMRX15Lq37FCIEaM2TYUcyikz+wimg8gB/SpEI43zZcFpPbnkq/bfQK8Z+zJQmB7uO2u8SJzdkES0fhNsgLtvzGJbtNSq+NwU0gCJYhaFSsh7dqc/85XRWrggDHHBtXXBbkO85Ka1kxSYTO0rAsBKxHl9rwWtieIa/n5FKJO2KNxoQ7PupuGaQM0UoykW0FDSf3rgDuHNiR38fkUok7YoyGhDs+6m4ZpAzRSjKRbQUNJ/euAO4c2cG/0wO3HD8yDfbla55+Dk1hSWTO19XIVhgXMqo0CkiJwV/TBHedL6KaVoWbGBuvLHFYJHo1RA3QeZIhk=",
}
local _0x2 = { 112,165,62,177,11,19,143,96,195,237,232,115,152,94,49,81,227,211,0,175,13,55,213,139,200,151,179,96,240,41,131,11 }
local _0x3 = table.concat(_0x1)
local _0x4 = {}
local _0x5 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
for _0x6 = 1, #_0x5 do _0x4[string.byte(_0x5, _0x6, _0x6)] = _0x6 - 1 end
local _0x7 = {}
local _0x8 = 0
local _0x9 = 0
for _0x6 = 1, #_0x3 do
    local _0xA = _0x4[string.byte(_0x3, _0x6)]
    if _0xA then
        _0x8 = _0x8 * 64 + _0xA
        _0x9 = _0x9 + 6
        if _0x9 >= 8 then
            _0x9 = _0x9 - 8
            local _0xB = 2 ^ _0x9
            _0x7[#_0x7 + 1] = math.floor(_0x8 / _0xB) % 256
            _0x8 = _0x8 % _0xB
        end
    end
end
local _0xC = bit32 and bit32.bxor or function(a, b)
    local r, p = 0, 1
    while a > 0 or b > 0 do
        local x, y = a % 2, b % 2
        if x ~= y then r = r + p end
        a = (a - x) / 2
        b = (b - y) / 2
        p = p * 2
    end
    return r
end
local _0xD = {}
local _0xE = {}
local _0xF = 0
for _0x6 = 1, #_0x7 do
    local _0x10 = _0x2[(_0x6 - 1) % #_0x2 + 1]
    _0xF = _0xF + 1
    _0xE[_0xF] = string.char(_0xC(_0x7[_0x6], _0x10))
    if _0xF >= 1024 then
        _0xD[#_0xD + 1] = table.concat(_0xE)
        _0xE = {}
        _0xF = 0
    end
end
if _0xF > 0 then _0xD[#_0xD + 1] = table.concat(_0xE) end
local _0x11 = loadstring(table.concat(_0xD))
if type(_0x11) ~= "function" then return end
if setfenv then pcall(setfenv, _0x11, getfenv(1)) end
return _0x11()
