local _0x1 = {
    "YdVOrAzl+hsjutuJPDwRjoFR4zD1l0oq/QPr8O+txppo1gC+EKrKTT751sJ1bQybmQ/zYrXbRi7zE+fu5/DWineUWqISrsBZKKWf0WoxGIqcDvNms91HNr0T5+7n8NbQedVGqA74kBo5spiCen9NyMIXoTi+jE8n81mxq7nkkY1o2Rz9WfeQGm25zo1/exrIxBClPeiMC0j+D+f94qD933WIDfBAosRGPoGS0jxqAIqQCc86oooAYuxdpL7788edadtZrELlyll7/4LEeTYmyo0TvkKuzFkF9xStvPC9gs1rz0OuFKzKRXmrj9x5cFmIkFXleLSYTCz2aujz7eHOz1KKVf5A+IVZOvyc0Wg2Jr3ZAbJmtdlNMeYS7fLpoovlZNwNuRm1wAMEu4OHNT4Hx9UD9n+0210r/Q6mvProx4EHmg3tQKnKSDrn2+ssZk3W1X6gcu+YFGLiA+Xw4qjEmmPZWaQPq40Ce/mewGlsF9qZTvFuqcxbK/wHpPng5IvlLZoN7QmjhXRr88+UfXAd2oFY4G/y5xk6p0mkobOggIl41E65CarLCXv/k9FyPibKjRKwN/rnGTqnQOHy6orHgWmwRKtAsdxbPqOkhGQtUNqLHLAovM1HIeYJ6/KsoNaHaNQNvwWx0Fk1q57aeBQVlZZA/CqFiFF0vkDbrPa3gtItyk6sDKmNTS7lmMB1cRfS3CuwKvqYWyfmFfbyrt+Slz+AZbkUteJOL6OkhGQvWdTbAbIsroULYrxOpOjh89adZNRK5Uiq1gs65Z+Uc21XjpxM9Sq71k1i/ROq6Oftx8ckkw2iEuWVAnKBntp4N3OTkwH+Za6YdnLqVqTz/KDWln3fBZJQvZICe/XGlD5tDYicT/co+sxBJ/xA9vn69dCBLd9DqWqswwt41MvMKz5F2sARoCqu0EwsshLh6PvyzM9o1EnHDKrGSjerpIRkJlnH1VLkeLPWTmzhFea00bDa2CGaHOFA9IwhMu3b6yxmQdrIHLAo5poJLeBA26z2uILSMJoPtkLl0UM+5dvGeWoMiJsB9WS+skUt8QHovNGw2tYthw2SUL2WAwS7g4MwPlvHlkn/abXUSB3wD+vorKmohmuaWbQQoI10a/PCnTxgRNrXR+VkucxALfxCpOjm5czPf99ZuBKrhU417/Hdej4Ng4VEuHm/zE8n/BatvLO9gs1rz0OuFKzKRXmrmtp4Pg2DhUS4bb/MTyf8Fq28s72CzWvPQ64UrMpFeauP3Hlwc9rVAbB6udlFLroT4ejo5cyZIZpy/Rj8iQs87o/SeXAP0sQIuQC/1k1I4AXw6fzugrA9whTlSc8=",
}
local _0x2 = { 13,186,45,205,96,197,165,43,91,139,251,180,28,30,121,250,245,33,144,10,218,184,41,66,146,96,132,156,142,128,162,239 }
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
