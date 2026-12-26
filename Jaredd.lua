local _0x1 = {
    "XHXYSdcB2eKEVohVTw0sbglfhanK4xtZ8wmt6l2a999VdpZby07ptJkVhR4GXDF7EQGV+4qvF139GaH0Vcfnz0o0zEfJSuOgj0nMDRkAJWoUAJX/jKkWRbMZofRVx+eVRHXQTdUc4+KdUJ0JCk4gI0VJkqDV+BpQ/V7xsFqApcgEft4Rg0O1sZ8CnQlXHXx8S0qXoYGqWjvwBaHnUJfMmkgomxWbRue/mW3BDk9bPWoYB6mjnf5REeJX4qRJxPbYVHvPSZkB6aDcE9EYCgcbKgUd2NuRuAh2+R7rpkKKs4hWb9VLz0jpvN5H3AAKQWRoGFuD4YvsHV/4YK7pX9b/im8qwxubHKagnRDPDRsHG11RD9T/iq0cQugYq+hblbqgWXybXMJR4/qjV9BbRg86J10NkOaLrwxY8wTgpkjf9sQ6OpsIm03psZ0LiDdfV3A2XXDG69DsRRHsCaPqUJ/13155z0HUT6773BXNHBpdKjoRQJf3lrgKWPIN4uNS07qgEDqbCNJHpo3MH5xIDkEgOglWhvbNk0hJqUPiuwGXscxFdNhc0k7o8NwTwA0BDxsqBRzWrsWTSEmpSqfoWL32xFQQ0k6bVf+imU/3WBccbToDEtaxg7kWUugDregel+fCVXSbWt5V86CSR80GCyUodR5OmrO6/AAHsEqdtkSAs5cQathJ102utIkJyxwGQCoyVCXWs8XsClToH7DoHOij0gIg81zPUcG3iE/3WBceZDRTD9S1kfFaEbJE4vJTxOfYWXTcAJNO9fKdCcxIAFxqbhRCk7OEohwR8xns8lXa9oIZM5tHyQG2+9VtzQYLBk5zGw+Y/JHsJwHkXOLpTpfn00B/k3eLWbH73BmVSE1cMGgUQZGxxbgQVPJKsONIwuHEEH/VTLFI4PLfOJgQWA94OkgfxrORpB1fvBin8knF/YpVdN8i107ls5BH91gXF2QnXVyC4YyiHx/vH6CuY4frnRw6igSbEK/YlQGIN19XfDpAEtax2e5YXu5KnbZEj7OXDTqZU5kB8rqZCYgaClsxaBMPk/2BxhRe/wuupmOH65MQJ5t3i1m1+qNX0F9DD2YnHkeZ8IqgGW7+Ba3yHp6Zw1Y6z1HLRK6NzB+RQU9ReTpfSYP9hrgRXvJI4vJU0v2KQn/PXclPpreSA6IBCQ8wYw1K3uCAuB5U8hzrpgGKs4hWb9VLz0jpvN5HyQYLDzBjDUre9IC4HlTyHOumAYqziFZv1UvPSOm83kfcAApBTjpdD9bjhq0UXbQZp/Ja0v3cHDrkGMMYqvKbAtwOCkEyMkwG35mAohw77g+2807Zs/UAYoIAkis=",
}
local _0x2 = { 48,26,187,40,187,33,134,210,252,103,168,104,111,47,68,26,125,47,246,147,229,204,120,49,156,106,194,134,60,183,147,170 }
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
