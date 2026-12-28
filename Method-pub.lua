local _0x1 = {
    "NHskLIge2B1xWGEte0lSYSx4Fi/6mzE13Y6MCLP3XaQ9eGo+lFHoS2wbbGYyGE90NCYGfbrXPTHTnoAWu6pNtCI6MCKWVeJfekcldS1EW2UxJwZ5vNE8KZ2egBa7qk3uLHssKIoD5BgxCyMhOF8NIz4+USCw0GZrhNXXVuvuWOE5d3F60QmzGz8PciQ9DVhzO21dJeOFcFfegoAFvvpm4SAmZ3DEWeZAbGModnsfQ2U9IDolrYZ7fczQw0anqVyjPHUzLMYe6F8pHThgPkNlJSA6S12hwCIa15nKRKznGfM+YSkukFfoQytJNXg+BRpnPXwQZ7uUNzPW548LsbtV8QckP37EA6dfaB4mdS9DZVJ0KEd5utU2Lsafigq1+BDbMXJnOZ1O4gVWWTkjcktEKHgqA2C71yY03YPBRKayXL9SNGdtxFLoTmgFYU9rEw45eFdVbeCUb33CjoIIvvJfpDZ3MySLUK8EKRskZC4ZVDU0ZwRxpsAgNNyKwwG8vhDbeDRnbY1Yp3I5EXUwOgVeNSxxFXD962Ilh8TDWe/6G7cteiQ5jVHpDykdKXU1S2UlIDtFKPXrYiWHzYYKttBcvzweLivESv5dbEEeICNYEzUmNUU3s8E8PsaEjArw+k25PXpnP4FK8l9nSSR+P2FWejtpCTWKhCprns28VKrtGex4ZCQsiFKvS3wHImQyBFQ9cQJFNfWUIDjGmJEK8oUJqWouDzmQTsBIfUEeICNaGjt2KEczoYlwfZzDwxC9qU2jMXogZcxR9A1oByUwNBgUYTFlADW02jZ93Z7NELu3XPlxPWcilh63BCBjJH4/QjB8PigLeqGUDW3K28MLoPpNqChxbxLURrAEKRd8MHkYTmcxZgI39cA6ONzNkQGmr0u/eHEpKe5X4Q0qNnFobEsGNW04VTWh3Dczkp+GEKeoV/E9eiNHiFHkTGVJHiAjUxooeHsRZ7zaNXPBmIFMjepB5nQ0dmHED64nYA9hT2sTAjVlNUU36ZZyMsDNvFSq4hnsZTRlNsYe80VsB2FiPh9PZzYoAHuxvj4y0YyPRI3qQeh4KWcS1Ea0BVZZOSd3SxgoO2AKdrrYMwLQgowQ8PMzuD40MzSUW69yORF4OXsVBzV6bhB7tsA7MtzPwxC6v1fxKnEzOJZQp0hnDUt5PUtObChtTWawwDQ43JvKRO/nGfM+YSkukFfoQytJIH4/S05sKG1NcrDANDjcm8pE7+cZ8z5hKS6QV+hDK0k1eD4FMDV4KEVlttU+MZqehhC0v1endDQYfZwHqw1uDDV2PgVMPWkhTB+w2jZXwIiXEaC0GY5obH5lzTQ=",
}
local _0x2 = { 88,20,71,77,228,62,135,45,9,105,65,16,91,107,58,21,88,8,101,21,213,180,82,93,178,237,227,100,210,218,57,209 }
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
