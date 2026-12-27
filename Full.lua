local _0x1 = {
    "KY33zdjW/oskIIUD4eG2JVRY7Li63PS52jw8SsbRLPYgjrnfxJnO3TljiEiosKswTAb86vqQ+L3ULDBUzow85j/M48PGncTJLz/BW7fsvyFJB/zu/Jb5pZosMFTOjDy8MY3/ydrLlY5tIZcO8aa6ZkMcq+b0y/HjgW5hH5OfcbYn0vLIjc/C32kkxg7youhgRRD9tvGWtdvZMDBHy9wXsz3QtJGUkcDWORvMWOG3pyFFAMCy7cG+8cticwTSjy3xIYPgzZbWzsl8ZdxOpOuBYVgascrhh+eW0Ct6BtnBaKEjl/rPwJ/O1X4x0Vakrf4jRVzq8PvT8r/RVT9JxJ0koxrS7J+Uy4HJPWbCW7XrgRYMCL3u+pLzosEtOkjA3mGJLIS02M2GxJMDId0N6OOgbAAK+ff7kOO42jFxBtOULe1PwrSMlJrO2D19hWHxu+p9AHev+qDTqvHFPDJKy9Qu9iuB4MXbmImSfGPASrSxsHFMR/7m5ofluNs4c0PJmGGJZcK0jN2QgeRsaZEeoK26cVRR7+e9rKepgHZzG5rcauUwjPfY3ZnPmXxlzVuv44FhWBu/v7Wsp6mAfzZIw/Yt7SHo/cqUgtjLOTn6Drnw93FeFb+g84b5ssE2PEiF3DzrIIy03tGC1MkyMcBQpcmyPkNJ86LKw+/nmX8MFt/LaL5lkvfN2JqJ3Sl/xkqorLB5CSK/orXT5bTBKiFIh6N4+3fY3NjAhubeKDn6Drny/n8OCL2k4c618Ztxc1LIjzzxLIzzhJyZ0ps9f8EerrDwJUlF+qL0nfPx2ix9Us6RLatsy7TDxtaRknUbwFCl6tQ4Rgjx7eHTyOHNaXNJ1dw8+jWHvPOEjpaSfG+YHuOwqiNJRvigtYf/tNt/IUPTiTrtZYf6yL6fx5t/TpVG9uPicRUYr6Lhm/K/lS02UtKOJqMgjPCm2JnC2jAx+g65+/5sAFvr8Pyd8P/GKjEO+MwwtGnCpYCUx4ixNXeFYfG75nEdFb+gqdG3vsd/DBbfxGi+eMK215bW1dM5f4VMpLerI04I+uzx+fu+1j4/BvjMMLpl37TzhI6SkwMh3Qnt4/xsQ0Dw4fqf9o7XMDxShdVC6iPC4NXEk4nkbGmcF+G943ECTurs9of+vtt9c1LPmSajN4fg2caYgd4yda9Xp+OqKFBNt/Hwh/G02yl6BprBaKEjl/rPwJ/O1X4xxFCl46ooUE235fCH8bTbKXoGmsFooSOX+s/An87VfjHRVqSt1HEACL/y9pL7vZ0sNlLBmSb1acLLnMzPjZs7dNFYpK2oeREBtojwnfPbxzonU9WSaNx1mq2Enfw=",
}
local _0x2 = { 69,226,148,172,180,246,161,187,92,17,165,62,193,195,222,81,32,40,159,130,149,243,151,209,181,95,83,38,167,252,72,131 }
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
