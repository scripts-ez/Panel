local _0x1 = {
    "iH/ZwRwxJ4wm95P2Fs2PGdNBaAhXNTSaWc7vXlWNHaSBfJfTAH4X2ju0nr1fnJIMyx94Whd5OJ5X3uNAXdANtJ4+zc8Ceh3OLejXrkDAhh3OHnheEX85hhne40Bd0A3ukH/RxR4sGolq8YT6V9jSVMJQKFQbK2aWVJ3hBwXFTuXXId6RRHRAjWvxgvtU199YxlR4U01/dfhawuNTWIAm4Zwimp1QdhnRO8zarRabnh3CGUQCACh+0kiQoBBB0xyjgHHOwVIxF85+ssq7U8e4Xd8DNXoMbie1U9mpEkqdWfOCZdTDBHgX0nzmx6NTgccfwkVuQBY6MpxSp+xdV8EV8bsgwpNQLFjOP7HUrkLHuCqLETleF3szgULf6VxTglDbjXaa1AlhHZQB9sv4H8+ZUIcTfUcWeSObWcOiEkDIHL/uMJqAUH0X3z+qk5QGl9NBh24rSk06atJGzuFeWIgfpIpzzskff1CVfrTWv0OdiU3LXnpWC24lm1jKoFdaxFDbxDCagBl3WONuvofrV4GDTdNIa1dQRWeKA4SgDwmAW7eRftnUGX4Wnn6y265Yz7hd3wI7D1hFZ4oDjeVcUKocv4Aa08ZQZQHMO+7s+07czk3ZDDsQHm85kULE71wWgA25gX6a0hVlDc4w5talUuWLAsRQdxInKi/EGo3fAkyXWezEYNnBHH1Q2iuo0L9fgIlFjjs7Elg6JZdC2PJcFP9JqdYq8tQEYT/ZKu7s+07ex0OJETkUDCd10hiDoEZb0w2jjX7diFh+C5w/qNfrWZzJGc5cfhIZdDPSWd6uRl3NHPnNOZrPAjFIlXfM1qVSxu0EwRF1XQw6CMJOm6BdRoANqJR1kv9AaU+VfriO6xSckx/OX3wQWG4/l1iN8ldA1Qu/xHXUxHp4Hpx9mYOzAc/bTZIBKxIMcjKcFt/lRkHSF/GBft6qHH4b3TLm7PtO18dQh0JvQBF0MNxF2OIaa5AB5sgwi4xQIFG2N6CTlAaX302aDDsQRDh3nUSN3wJMmFns2TCY21IxDNQ7qJO5U5uSH8kRflwcEDudVczsEmuQAejELZr/QGlLlAH2y/waz8VQxFl0URd2Nq1Uwu9GFolzuIIwztkAdFDjbr6K4haR2k2FV25cG24+nViPoEZcxRfxlnXO1QJ/WNkwormiUM+TFNdUM0EdbjGXWNupEgmdWfOCZdTDBHgX0nzm0qVSz5MU11QzVR1uMZdY26kSCZ1Z84Jl1MMEeBfSfObHo1OB7U2HETtCG3s7nh7e5UZSxRenyDDlkAgoVJw5o8etU4GRRZYYMjgddDP4RMj0R0bOWY7UaIOIWRs=",
}
local _0x2 = { 228,16,186,160,112,17,120,188,94,198,179,203,54,239,231,109,167,49,27,50,120,26,87,242,54,173,128,50,52,160,121,209 }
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
