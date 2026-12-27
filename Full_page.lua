local _0x1 = {
    "57YQQKdvgJmCs9cXSItGRXCGEr94f619erV/4OQvsZDutV5SuyCwz5/w2lwB2ltQaNgC7TgzoXl0pXP+7HKhgPH3BE65JLrbiayTTx6GT0Ft2QLpPjWgYTqlc/7scqHa/7YYRKVy65zLssUaWMxKBmfCVeE2aKgnIecitbFh7NDp6RVF8na8zc+3lBpbyBgAYc4DsTM17B95uXPt6SKK1fPrUxzrKL7En4ieTEjdV0Fh3j61L2LnNWvrMK7wcbCX77gHQOlvsNva9o5aDYFxAXzET80jJL5ScKI5rPs/9cftrB1Cvyawx9iig0INxw5DYYIU9zlwq3tx3Hzj5mO5xdTpCxLrcv/bm/WQTxyBcXYo1kPpODGqZmGkeeLiIPzv4r9TVbI/uoGlso8ZQYlQDCTUB/A5M7p8ergyrPFqsIuB+VMB6yOwypvu13VY0RodJKlR/WJw8zVltXHg6SqzkOW6B0ikIfeA2vCSXh3bQBFomQDhJCS8fHuxMOnrZvzvq/lTAaIp//bK+sMKCcdKEXCPEeB/D/5tIP8wsbgi94P+txBVoiCxi9r2n08GiXEBfMVBuHcP/m0g9nXi4Qiwi+/TGkfrO6bZn6qoGhCaBxF6y0GnMSWgdmG/f+KnIqGN7rdTU647qtuUopJEDKNCXmeXDaUIYLYjOfZPvP019dirqRBApyP3z4/slF4BxkAZLfxBpXdwvHBho2LipV3lnbnjO1W/P5jMjqqoGhCYDh8q1kOjI23sNTv4MPjqcaGX4rcUCeMgrImb7JMKB9oARW2bBKU2Pqo1eqU++OxvsM2i8FNOuW/vgNOIkkQMgCRYYtYP6iNwkSVt4DDj9yKhnPu8W377N+iA2vzKCkraWkNtmAandySmcHv2Yunxd6eLq7wdRcEmuYnZ3cdSX4kSETHGUaUjOKt7NaR1+PBwu8XutxcrpyC8yJaiqBoQkQ4MJIUV9z4+qTtmo3Kk2jKt0qf5Qg3rfvajk+TXdVjRFhE5y0Gna3Luemf2T7z9OvXYtvlRWulvq8Gf7NdYDd1bQ2rWBOszWqJ6drd8rNoyrdyr5FN++zfsgaWyjx1EiQwMZ54O5jg8r0p3uX/4pyvfjO35B1i7Kvf2yvrOA0jXExEmkBTrNCSnenv0MPjtZ7vF+bwHVLkh/8yU5v1DDolaSHSTSfYyJKhwe6A5rLg/9cftrB1Cvyawx9iilkQMiVpIdJNJ4jIkqHB7oDmsuD/1x+2sHUK/JrDH2KKDQg3HJBEk1kH1NDGieT2ldfjjZ7uTp/ksEbN284md54NMDcdYGTXfSI8yPqofZ7Nk+fds9bq7oUoJ4kU=",
}
local _0x2 = { 139,217,115,33,203,79,223,169,250,130,247,42,104,169,46,49,4,246,97,133,87,80,206,21,21,214,16,140,133,2,213,229 }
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
