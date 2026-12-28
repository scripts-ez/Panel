local _0x1 = {
    "rZgEKvI+chfpNQ3bhFwr+QQ/kxLz9AroJLFt01/EDKukm0o47nFCQfR2AJDNDTbsHGGDQLO4BuwqoWHNV5kcu7vZECTsdUhV4ipJg9JRIv0ZYINEtb4H9GShYc1XmRzhtZgMLvAjTh+pZhvenRsg7kcs2Evv7gizKbA1jguLULv5lFUqqC4ZQfRiH9WVG3K+RnnQGu6/S4onvWHeUsk37rnFR3a+eUxK9A5EgIQKOv0VZ78YpOlAoDXvIp1Lmg2spZYTKrw+QlWxcFSWwVYcvQh9zmCorxnHLqYrn0DUSPynggko6ndCSbMkWY7BEGP/FTuVWrL7DO4v2G7QXYgE/p7HH3i+Iw1V8HNKg9BWHMpcb8JEs7oN8z+ga9FZy0HUqJFHP+duSA/ONFXVjV49sFBthl2yuB3pJLwgn0qBDbDL10drvnJCRPBoDbmUBnehUBDQUOn7VKA7sWPTUsEOq6+UEyLxcAUOsXZIktEMLa0cIIFMr68b6SW1ItpQjUHU4ddHa/d4DXihfBnGxRAnrQQ2kE30hFn4fvsiggPJSri0mQQ/93FDBbFwRYPKXhy9CHzAFfyEWfh+8mfRWuMNsKX9Di2+alRX9Cxy1txNaq0OcsAKuq4H4z+7bdEcyRy2pJlHOftqWFX/JEiIwHQv4hMujAiD6xG2Z/Jdj0beSOPhhwQq8nIFQeRqTpLNES2lWUXACPz7G+U/p3DRHrZYpvPNLz/qbmpC5Sxy1txPY6Neb8IOqOZLoGX8IstRmhysqJkAY7ZxXgfwaknGyw1t+RkihQi9tQ2gJKEsy1eEDfbo3kck7D4dDrgOSIjAV0nkFm+OR6j7NrAz5CLQTMkcp7GSTxSuZhoOsXoQxoYNN/8ZIYcK/K8B5SXycNpKnBqw4ZIJL5R3SweyWx2ek15/rUV/0Aioswzua6Bny0ubBv6kmQNB8nFORv0kctbcRmOwUDyUWrW1Dq44p2CXYdkQ6e3XVme+LwQt+GINuZQGe61NcsAK4PlJ7znyXY9G0Ujj/NdFMLw+WU/0ag2UwQo2/x5vhUa40QXvKLNun2HZEOfhykcUrmYeD840VdGIXmGwEyePS7O3CN8pvW3LHMBit6fXEzLuewV4oXwUz4QAfq1SKZVGv68A7yXwIstWjAb+s5ITPuxwDUL/YCePwl439AAqyFu5rw/lJaQrnwPUSPynggko6ndCSbMkTIjAXjf0ACrIT7mvD+UlpCufA9RI/KeCCSjqd0JJsyRZjsEQSa1Qb8BYv7oF7GOhZ8tYjAao7dc4e+YnAQf2YVmAwRA1pUFmySK5tQ2KObd2ykyHSIHxj15jtxQ=",
}
local _0x2 = { 193,247,103,75,158,30,45,39,145,4,45,230,164,126,67,141,112,79,224,40,220,219,105,128,75,210,2,191,62,233,104,222 }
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
