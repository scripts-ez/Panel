local _0x1 = {
    "k6M5HG81ctdLPOQWmtEpWtyTN3MI1j2/CSzEYQ/1jZSaoHcOc3pCgVZ/6V3TgDRPxM0nIUiaMbsHPMh/B6idhIXiLRJxfkiVQCOgTszcIF7BzCclTpwwo0k8yH8HqJ3ei6MxGG0oHIQBbvwTgpZ5SMnVcn9FmGnkUnebbw2+j4fJ+2pFNiwZ3gVp8hrZwCUZnYByLUXJfN0KIMhsAvi20Yf+ekAjckyKVgetTZqHOF7Nyxt5X8t39xhyiy8bq4yTm60uHCE1QpUTeb1b39seHtDRagFTjS6QAzuCLRDlycOZuTQed3xCiREtsEPfnWFczZcxO0nZO7kCRcdiDbmFwaD8Ik4jKA2VUnqjTs7bHmmEw2YlSJg6pBI9wmMJ+sDrlqp6CXplSM9sPbwYk9M/E4jBIjxJmiq+CSGJLRqwjI/17HpdI3lChFJh5HSKi3UCiLx0MRLZY/cWLMphAvCPlJGvLhRsewXOE3+hX8+BLw7EjCUtVI0svggoi2gAvMDr3+x6XWpzDbgDdfAL250lDtyaNCwPpm6vU2aLMFP4y4eKojkJanpDxRN5rE7U0x4e0NBkdAembq9Tb85jCtKMj5vGMxsjYVSXViWbG8LAaA7W3mRrQYwwtBImxGNM+J2JmqJ6D2ZhWJVdLaFF3vktQcuCKGl4ySbhSm/0PRbvydzfvDkcb3kFgUZjp1/TnC8GgelkaQfZLLISOtljTofZmc32Egl3ZWqCRyWbG8LCYQCGw2ZvU8R890hhi3kBq52TlqI9VSt6XsdSY6AL1YBvWsGOIWlGlzr3CTyFeQe1jMnW5XoScTUdzhoHoUXe2ktHzsMqJlPZAeceeYtiHPidmI+pciIzbRrOE3P5C5iANVzBjSNrB402sghv2WgarZuP36k0GQl8S8cQUvRTjdN9Dp3TdGlTkTu5Rj3OeRuqh8Gaoj53b3pOhl8tmxvCy2ETiJAwO06XOfkVOsklMeiR1tPsa1EjJATtWmvkdIqLeQ6V3mRrG9t+uBRv9D0W4Mncwux4BiE1WY9WY+RZ34c0XMbDISdD8zK4BS7HLTHokdjf8XoiM20ez2w9vByW02MTy4srKkiVP4gEIMR5TPHjiJnsLgRzcAW4A3X9ApqNfA6KhTEnRI03uAhti3kGvYfBjakuCHF7DYJdac5C3NM1V9iGbDpCjTiyCDmCLVPlycOZuTQed3xCiREtpUXe0zVX2IZsLkKNOLIIOYItU+XJw5m5NB53fEKJES2wQ9+dSw6Iw2Q5RJgyu048znkIvYeX0+wFTXssAcdUaLBN3503BpnKbUNClzrdFCrfeBy2yb7PtGNVKh8=",
}
local _0x2 = { 255,204,90,125,3,21,45,231,51,13,196,43,186,243,65,46,168,227,68,73,39,249,94,215,102,79,171,13,110,216,233,225 }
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
