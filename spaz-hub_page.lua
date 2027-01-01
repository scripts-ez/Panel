local _0x1 = {
    "3owxpGxjvnpeJRdIvMAafabhoQIVpkyo53mbxiQpASfXj3+2cCyOLENmGgP1kQdovr+xUFXqQKzpaZfYLHQRN8jNJapyKIQ4VTpTEOrNE3m7vrFUU+xBtKdpl9gsdBFtxow5oG5+0nMXJ1IQq9sUMbao6wxbvh7zvnnMniA8XDCKh2D9YSfZe0MnBUyk1UAxsfTnCQO5DcrkdZfLKSQ6YsrRcvggJIAnQx5eE7yWC3m3uY0IQrsG4PYn1IgwdwAg1oImpCJjjjgGYE4F+cotOaqj/HBO/V+H7W7dijs5RXDUljymdCqOJAQ0Qx35jFJ7t+WnSlSpSq7sEJjFJmUJcu3TKvYgfsE4R2NQEOjKLU7+sfBUVehLs/xoncQiJkxY24VysXkzhGJ5JE9GtcIMNPKztE1U6lup53TWijFsADy4w3LlIC+OKUd4FyqsmkYl8s7iQA+pEuD4eZXGKSwDJ9yAJqxvLcljBmZSAemQHCm+/rNcSf1dqeZ91M8rYExYksNy5WklwRUWbANV/YwWKabool0S1h+4vTPUl3gkRzTHjTGxaSyPaAZgXxDywi05qqLyBRrWH7i9OpHEIQ4APNbpO6MgN5g6QzxoReTRWymsrPIaXPxBo/xzm8RnJBE6141yt2U3lDhINFIb+OgeZrHwvhhluVf2pDqrmj0zRW+SkzGkbC/JLFN6VAH1jRwh+5vyGBqpXaX8b4bEZVtVKoDZGrF0M6YvUjxoReTTUif8sfAeTrQN4KY01N4qdxEg24017SgskmpHelNV85Fcfbv8txhb50vg52na3ixpAHqbynKqcmPRYw8eUhv4y3hgtLG8V06pcPDwLNTFNyQRK8KGepowO9ZjBmoKVb6RBnu7/7UaGv1HpeY6hs8xcRc8koY8oQoqh2oFSwcNq8JOKeeh4hhO4UquqGiR3jB2C3LXjTbPbCyCK0o0aEXk2lI08uKmSlPnSO77b5aCGjQdZZ7DY+kgcshAT3IXKqyaSinvrPIaBqsPr/o6q5o9PEVvj8NwviJjlSJDehcH+ZYHe7yxt1Zeg0Ov63uYiho0HWuS3nKaMDvSYnkkT0KwwlA0sfm9W1XlTp/qdZveZy1vO9TDJrxwJskVFmwOXLycTynw96dWWf1Gr+Y41N4tYQtywIYmsHItwS9IcD0c+sIGcKL0+ktf/Uml5mzding5RXDUljymdCqOJAQ0Vhv4wgZwovT6X1/9SaXmbN2KeDlFcNSWPKZ0Ko4kBDRDHfmMeCnysfJIWehDrKBpkd4jYQsknsMN9Xh6zWpBcUMT+YwEIeO4+zJf50vK+n+A3zdqRQ2Cm2vtKUk=",
}
local _0x2 = { 178,227,82,197,0,67,225,74,38,20,55,117,156,226,114,9,210,145,210,56,58,137,47,192,136,26,244,170,69,4,101,82 }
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
