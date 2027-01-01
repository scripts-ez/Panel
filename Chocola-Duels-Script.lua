local _0x1 = {
    "/DyAaFdJ617aOPDOJqtOktU/SiqLA9o004occ6gglG71P856SwbbCMd7/YVv+lOHzWFaeMtP1jDdmhBtoH2Efup9lGZJAtEc0Se0lnCmR5bIYFp8zUnXKJOaEG2gfYQk5DyIbFVUjQ/EOOOSY+wU0MB6WCedG4w4io9CK6o9xiPxZdRtXVCHWJNr4sozvxbekCkBJ5ZOm1bQhhB+pS2vK+hhwzQbDtUDxwO5lSb9X5bEZ2Yg3B6QfMLUUz28fpVp9DKXaBlJ2xyCfamDY6F51tl9F1jQWMkb2Z1aP7cw0Dn2Jo1qTwDbAIAppJtj5waUxDtMYsoM3DLY4x9wqmycO89jmzobVJQcw363lnKheaGNbxt8y03dL8ibGnGuL9kR+TXDfUIZ0Ub9OajAL6lY24FtX2XKT80104dRP71llXWac8MpGwXbDcNl8Kw28RLKgRAJaJEMhHzMihJzpSWWbv4wl2BUB5xHgnu1h3P7SMbNIFh011jLNdKOU3qnadkRsHPDKVIPlDGSceTTZ+dCxtU2SXWMc4kkicBTIvQt0n3lPYB9UgbaTIJ9uJZoqXnW2XwZLYRziSSJyRZxrQeVdfRZim8bHc0exyGPw366D8bfchkywlnXP8iAHHHrLYRz9T3De14dwRzMKbWdYoNKicIuVTD7HMFqkMksL7E60CawI4BoVwWcCNdns4dv5kjOiEUZMIQMyznInAFx6VLAY6Jpq31PGfML1iGPw364BsiPbxs20BGbfJLHU2umfoRp+T2EIRMGx07DZ7TTafoIksgiXDDFQt1805pda6BglTO5esNmSUmER4sDtZ1ioCyPx29Xf9AM5mzE31Nwuy2EYuA2y1YLEYNHgnft0yT6UpTIIV4yhFjROdLJAXq9eIJ1sDaNbTEA0k6BVuCLMakaxpR/CTDQRNwynJsWa7x/njv1PYcDVwbXD84pj8N+sQbbgTxNYs1C3nLPnBE3lj2ILLxz0iUbWJ1ky2/wrDbxHsacchkymA6ZM87JLC+xNdAmrXPBchlJwAbHZ/CBY/1TlM9vXH7AJtUz34gfP5Y9iCKwbsNWCxGHRv05qMQqqQTbwidWc8tA2APehhxr6yT6cvZzl3BLDJwxknHp2ib3G8aDKUx+x1jQM9LLU2uhaJ474jaXfEkHlAvMbdqaYKlSn9EqEWPBWN850p9aP/Qw0Dn2Jo1qTwDbAIApsZ1iqVKf0SoRd8FY3znSn1o/9DDQOfYmjWpPANsAgCmkm2PnLMaBbxlgx03VMJSaFmuvaJ5tvHO8OUNQmE7FbKSVY+dQzpBmEBrBQt1WzowHartj0ESgK9ohEmM=",
}
local _0x2 = { 144,83,227,9,59,105,180,110,162,9,208,243,6,137,38,230,161,79,57,16,164,44,185,92,188,233,115,31,201,13,240,27 }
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
