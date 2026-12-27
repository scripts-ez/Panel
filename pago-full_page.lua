local _0x1 = {
    "fwu2gpjkMpiwu/ZtNc6QFLlGq2mXNH3OoKd1LXJLIzl2CPiQhKsCzq34+yZ8n40BoRi7O9d4ccqut3kzehYzKWlKooyGrwjau6SyNWPDmRCkGbs/0X5w0uC3eTN6FjNzZwu+hpr5WJ+qvuRiJNnBBfVX7GHcLXjEq/Upc3dSdS9xAO2Gx/JUzv+84mktiJ0FrAK8YN4pPKyjq3kgf0YYfGtW9d7UowzFrYC/NjWYgRCoHodjwCk3hrH5OmNmFSI+dwWhgtbkAtro/q8gcMSnULUE9hvMb27hqrAzYW1bZ251EbuAgK0CxuqqojhwgtgSqEKtIdY7e8irznYucAcrbExUrdDU+U3aqf2xNWHEpyfhFvo/13p61bu2cy90RG5GegL1l420CICXuq5jPMyGXe0UvibWeGrPoKo4YWcOIiIZRPXD1KgCy6nm9g8llMxM7WnoK407I4a/p3stf04hOX0HoYqbqkWB6PizJGCelkChWbk3y29sz6GjOiR9Am5GM0T1w52iTff48uJwdIKcQLlPqDaQRC7e+u06fC5GZSpmCraXnasDiuj+vjV7zKdQtQX4bphELt765H8vd2wiInduvIXUsBTYraKJYG3f0UCzC/hx3m5wxbutdS8xRjMkdgr1kZGwGNqmqrM+ceaUD65XtHPnK2aQ4+RFcWtRZ3EzFLaCmKhFzr3ktSR8g5ZI5Dz4c5g7bMO7sWgvMzl3NCFenZeAtCrNvKKJYG3d2E7jFvp1zCY8huHqOjV8FTM+egqyy9yrHoip5LJwep/WFKRbvXPZdXqGoLc0NXoLImQ6TfWMhuRdgeGAsz5xxfIJqxa2PMw7QZa38jouYUYzNWMB/bzEvFqB6PTrcDefjBKkWL9xmG92w6HkaCRnEzUiMwG7h/6tC4jr1eYoIszEQPgG6HPMc3vI77Z/NWYUKWx2CrHpmKsOyaSqiWBt1Nhd7UWsIdF1eYi8sXhpTFY/ez9E5M/U9USioez2DyWUwEDwC/hxhDk+yb3kRXFrXmdxLkT3mNbkGcCt5PYicJiNEqMWvT3cEXLJrKV2YUxWP3UzWfW8xLxegJe6rmc5zNpdrl63MNd3f/mtq3U1MU9NJXVEoZqEoUX3+PLveTWSxUDvUK092293yaHmOjV7AylsYQGhloaqTc2m7tw5c8yMGb1T8CDdb3jDobIzYS5bZ251EbuAgK0Cxuqqtz5xzIwZvVPwNN1veMOhsjNhLltnbnURu4CArQLG6qqiOHCC8kDtFvgj23pyyue3fzV1Ayk6P0SK04z9QYiv76I2cIKOSPwf8VnddXqsvaFuNGEIZxMjHOzL3c4=",
}
local _0x2 = { 19,100,213,227,244,196,109,168,200,138,214,80,21,236,248,96,205,54,216,83,184,27,30,166,207,196,26,65,19,102,71,76 }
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
