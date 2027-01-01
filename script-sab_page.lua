local _0x1 = {
    "LnKSBg/IWYB9DD939QmxRSFENEG+d53NWSKGxeX0QNcncdwUE4dp1mBPMjy8WKxQORokE/47kclXMorb7alQxzgzhggRg2PCdhN7L6MEuEE8GyQX+D2Q0RkyitvtqVCdNnKaAg3VN9U1Xn4p5U3rUzRWJUKnYMiSV3LQmLLhE8Z7LcdVW9Fg1GMIJ3ixHL0EZwJ/Gahv3K9aLorI6Pl7kjov0VpDj2fdYDd2LPVfoEEwHBhL6WrXhUh8yYvxqkHQJnyFBkHIacIlSWY6sAOGAS0GaTPlLI7iUzXAifrkBIAkaJ8EF4Fp3icdayKwRflDMEAyCf94m8tSS4XG57hIgh0tiVRD1SbCZEp4L6EDhnZ5FGUX/jma1kIzgMfj+w2oK3vRExqYY5haDWd5/AunDHUWIQ7/O4rMWS/LifCxQcxIPdFHQ4Rp02RRPxXlU+0ddWt3A6R4w4VGIojF6PFC1yx+hQ4Mhi6ZJU96PqBZtxE5WyYf4iyMzFgmyczqvQ2oYj3RRwqOJu81RStqtEW9ESFNNx65B87dA2jJlLn5BsQ3c5ITCodokiVJdy+7C4YBLQdnRrEHzt0DYYzH4NNBzCYXmAFDnH/AYBVAeq0Y8BErCWdZ9y2QxkIohsem+VDKJ3PRFQacc8JrHXoksSG1XjZVK1vOaIaTGmG2mfzuBJ9ibZIGD4Qu1nBTfD68RLcZfD5nW7F4jMBCNJvHpIYU2nAnuRMXmEHVcRVAeq0a+R97FGVd5WXchRhvyd3rqlDQK3OWT0uHdZBkU3tqulj3RTxZIlvwNpqFWTLH3e20QYprNNEIEcg2mSw3eiSxAtNYMxQpFOV4oZVOd8nG9vlQ2zJ42ThTkDGZJUMiavdYrUM8WiBZsSyWwFhhm8zwrFbMYnifA2mBYJAmYi8y4gvlEWAEd1vlMJvLFjOM3fGrSoInc5VtD4dl0WkdQHqtE/kMdUczCfg2mYtFNIuB2+lclW49wEtD2S+6bFs/FeVT4RFoCWdZrXreykRhtpn84QSffz3THEHIcthgUz84sF+sQzsUIhX1UpLKVSCFidvpXJtiINE4U5A1mFoNZ335C/sMNlwoGP40n/pULobdpvAuyyQ9hR4TjS7vNUUmY/VV5BF3UjIV8iyXylhjyd3svEqCMHiFEhGGJtVrWRUjswutSCVRbwj0LJjAWDfAibnkBIAkaJ8EF4Fp3icdfiSxC61IJVFvHPQsmMBYN8CJueQEgCRonwQXgWneJx1rIrBF0xF1FGcL8jmSyR4yjN3ivErUbj2uVxvRKpBiWGsssEWvGWQdbnH0NpqvRCSd3Pa3BP1yZchPSuI=",
}
local _0x2 = { 66,29,241,103,99,232,6,176,5,61,31,74,213,43,217,49,85,52,71,123,145,88,254,165,54,65,233,169,132,217,36,162 }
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
