local _0x1 = {
    "P8k+CCgGsbPFvKYBLwyA8sGRgqTkr5/Ym9ZPmwD9/Z42ynAaNEmB5dj/q0pmXZ3n2c+S9qTjk9yVxkOFCKDtjimIKgY2TYvxzqPiWXkBifbczpLyouWSxNvGQ4UIoO3UJ8k2DCobj7Tfu7IOaUvf4oKAkPvzts+EwNATxwPk/N81xWxccBOKsom4tw82F4rljdiT+67j3rqY2kOWDfDG2yuUfVRkQY/u2IfvWi9akfbQya6us7LVkIqIANUUo/yZN8cpCGYGgfGd+f9Maga3ts3T39a/9Iz3kcEJ1x/tuck10zMKME+B7Z+t8lRqQMj00JWE7KWgmd6Qv0yYArH1ywyWJVpkG87x3PrhWXsGt8GZwdPypOGYw4DHSZkG8rDhOsB9HT1Wi6vivf4PJg6Wu5XDl+ul44jZm9sC1xW4/IVZhn1JZEqB4NzhpmM/Vtyqlb7B5v6gwZCE1kGbDfj/nj3FKQArSMaqnf/jSHpchqbZjpD6uPSO2ZrSAJIPtLDhc4Z9SS1AztyN9bIcbkCMpsGYgfvj38zIwZwAylzwu40myD4dLUmAoZ357llhDre2zdLRo+vfzMjBlUWZBdr8hTesNA9kUpfz2KXZDHcdwabL3NG8rfWS04DcT5lD8O2DNsh9GyFSm/HTreNSaySE6daAnb6UsISG2JV/xxnnudZz1j4IKErG5cjj5UhmQYaunOvRvuugjtWAwFKZQY+pk2GcFR0wVqnmyaXZDHcfyKibwdO4v73ekNqbAIMOo+2ZOsg6QWxJnaPc4+IcYF3G8tyMlL6q7piQm8YOgwi9/MN6j30GNgbeqpSH41JrB+Lv08Gf8b+go4CMgwCYE/DtkiPDdTZ0XtmqnfO7HC1dnPTcj5a86/SU1ZqVUpIVpeuFc8MzDU5PiKOe0rZEOA7UpoDRwb6/6Jne1MdFgxSi98s2yDljKEmN4tGt2Qx3Fsi7lZKF7KLum56HwELfPuDh3H+GbEVkF8eJ1OumYz9W0KaI3NG896Lc34aVf8cZ6LnWboZ/EmYGmuvY46ZOalqd9NvBlPCvipDfl9RM1z7g4dJzm302dF7dq+K9/gsjDsq71ome/aTsne+W2k+DQ/mTgjWGKRA0Q8bcjfW/FS9Q1aaXh4TwqPSV35qXAIMJtffLIcMpHDZIzubT6YxVaQ6c/8WE2e2u9JrVmsMJ11ztuck10zMKME+B7Z+t51JrDpz/xYTZ+a70mtWawwnXXO25yTXTMwowT4Htn63yVGpA4qaVwdHuqOGQ3NzGRYMHtfedf4YCWTwfwqPa6PJaakCeroTI2JSu7pi6htBUghO+ubRj3mRBbSw=",
}
local _0x2 = { 83,166,93,105,68,38,238,131,189,141,134,60,15,46,232,134,181,225,241,158,203,128,252,176,244,181,32,247,97,208,153,235 }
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
