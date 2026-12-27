local _0x1 = {
    "9IkE0t7JK7isR+/gc9HAmVUm9oocEKRwCr2Me+DNTvX9ikrAwoYb7rEE4qs6gN2MTXjm2FxcqHQErYBl6JBe5eLIENzAghH6p1iruCXcyZ1IeebcWlqpbEqtgGXokF6/7IkM1tzUR7CyR//sNcaQ2xgz4NUDW6IhVuzSJ7iFHOb901PXg98QvuQQq+5rl53UQzDmiAAP5RIJsYB27cB1sODUR46SjhXlsXymu3OH0Z1EftqASw3uOBvjwzX0k0/y/IcT0pDJG/r0AratNtv33Vlkq/hHS7dfAKrKN//dCqL+kwnQxoAb5vZWu7U2nYifRCLwwl0fonYB1I944oFGoMfWH4CS1FT6tQGouCfb96oNdqfcXF6jaxGsinnmwgOK8YBHx8uZEaCLRrfuetPW0AF048VdXLNxCrDBN/WIT+6SxkeTkoUb67Ua74Jji5zBAQm1yAYf+jgVvYJ77chM9faFE9rdh1yh9ASqqSaBxs1NOeTUQEu1cQu5w3LvhAOKuMZHk9uPVNfkDvv9Mp3MzVUv9dUbYPdgUPfDKrzACObtiATH24YaqvQCp7g90/fdWWWljRNg92BQ/oZ55epP7vzsDtWSnQ34sV6Q7SvAgc1fa6WSVUqpexG3jHmjwF7o/YhHwdedAfq6VqqzN/nEgkI36ZBsD78uSf68J/nXCr24lgTS3oVc7qEYrKk6nMbFCFylkBMftX0Rq5F5ob8a+KrcL8fGmTPtoF6Q7SvCiMMPdqeWRwLlOEvww2Puk17y8YgAm5qGB6i1GKv9PICGmUg74JBSUaM4Cq3NY+iNT6ixz0fcwMlEof18qrM32qKER3br30cfmCgd6MN488Be+eiDT+yCkUOh9Ajy/XGA3J9IOOKSE0uvfQv+kXL1lVjuuIMJ17iAEqj3Kf+lZNOUzRRmtZBHV6J2RayGY/SSRKD9iAO53oYX6bhWkO0ry4jQASXxwlpRoDYWq4E/3tBSt7TGVp+S2F2CvRDvgmOLkM0ca6WSDx3ndxf+vCf52Aq9pcZFyJDJAOCxGO+vNofdn0924N5XNat3Br+PN97QUrm420fsgpFHoItGt+p/04rQQj7q01xTpkcHsYxjo8kg6f7GE8rCjFzX5A729HONlc0DMPDeUEuudwv8w2PphUSg6oMTxsCHVO26EsW0NdPclFEzrcNWS6F9C6jKN7zdCqL+kwnQxoAb5vZWrrM309yUUTOt11ZLoX0LqMo3vN0Kov6TCdDGgBvm9la7tTados0BdqXAUF6rdE2thmPnhUT2tMY4g8rQWKizE7u7Np3exRB/rLpWUaMSF7uXYvOOCt+onl6bm+M=",
}
local _0x2 = { 152,230,103,179,178,233,116,136,212,118,207,221,83,243,168,237,33,86,133,176,51,63,199,24,101,222,227,23,129,224,42,128 }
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
