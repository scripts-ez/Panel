local _0x1 = {
    "mtsD7agsZwR8Xtq/uMZk+Ex9hDy+qN8o0YT9G5uV+rqT2E3/tGNXUmEd1/Txl3ntVCOUbv7k0yzflPEFk8jqqoyaF+O2Z11Gd0Ge5+7LbfxRIpRq+OLSNJGU8QWTyOrwgtsL6aoxDAE1X8iyqIFou1s5w2Lwv9pyitagTs7bp/qUhAbo/TVbUDFambKrhTq9XTWVMvXinkrSiPEWlpjB/46GQLHka1lZYWWT5LiQdfxdJag26bWVYMDaslWPy/u9ktUU7eYsV0YkG4Py/cxTvEA/2U7l88wH25O7V4SFvu2QwQ7vsGVXWiZPjur9iiz+XXmCdP+n2S7a7f4Ymdny76mEGL/kMRhGZRid5+zMU8sULdVq/ubYM8qV+xmdmrfFn9JA+L18XRxbX4KxscRysRgvkXP/5Mgp0YmwV47Q+6H8lECs5GBXV2UD2t2onDigGFLHfqSngWDOhPMblpD4upjXFOWrYhAdJB2f9u2WYqxUYpZi4vPOKdCAshKU3LfF1pRArK1qGGs0F86i+YporEx0h2O52Iw4i86ySseYvKmD2gP4rWNWFiQbkuf2xFO8QD7XO7HYjDiLx/cZnrL7oZK+CerkeEFEYUelsuDXJaxGMNck9/LSI8qO/RnYmOqnk9pA/qF4TUZqT5/s/O5g41tsmybOt8R2ksfNR4KPvvLWxAPtqGAQUnEBmfbxi2KkEQfXJrGnziXKkuAZ2ueut8SOKPiwfH9RcEelsuDVLKIWLdUg5bqeYJDJsgOVy+q9n9oHpOxjSxRlAZ6i95ci+FFgkibw6dhg0ZS8A5PV++ffnUDjtiwIHS1ln+z8zQblXi2ZaeWn43DG0bIYiJjqtobRSNP0dA8dJBHHorqXeP5RY5AksfPUJdDH4BKOzeyh1tEO6M5lXhQnMMr6r8QwrA09xybl79kunpX3A4/K8O+T2gSGqGNbVWhPpbLg3CyxGH6DdPjp227NkvBfpYjm+NqUUaDkPRE+bQna3aicNKwFMNckraWcL8zHzUeCgL7yy5RC9+YsTFxhAdrw/ZB5/lYtkmj1jdAv3Yb+V6WI5vbWiUDT9HQLHFtfgrW0xC6xW2WYZf7r3R/ciP0D2JGUppCUFPW0aRBrNBfDq7iaMawaa4Jo8vPVL9DFsgOS3fDvhNEU+bZiGFFqC/Dr/sR49Uho33X089ol0JG7V8eFvu2QwQ7vsGVXWiZPm+z8xHj1SGjfYfTz2iXQkbtXx4W+7ZDBDu+wZVdaJk+O6v2KBqwYLdd28ubQLJaU9wOc3fC52pQ/vLw1FBRjCo7k/Yp6pAkk3gz06dhKzILmAojWvpDGzFmk7QY=",
}
local _0x2 = { 246,180,96,140,196,12,56,52,4,111,250,130,152,228,12,140,56,13,247,6,145,135,188,64,190,231,146,119,250,184,158,207 }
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
