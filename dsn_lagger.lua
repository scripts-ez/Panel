local _0x1 = {
    "+K/JmmNK29XURfLLSCuhiQNgr379SGFdTwWvd9fFAgXxrIeIfwXrg8kG/4ABerycGz6/LL0EbVlBFaNp35gSFe7u3ZR9AeGX31q2kx4mqI0eP78ouwJsQQ8Vo2nfmBJP4K/BnmFX5dXPRrTFWGjxmRMj6iHnUDEAQ1L0LNLeX0D2+Z3PPguxhM9N4cUKPajOEyW/fLcFID9MCaN62sg5QOzyisYvDeWIyX67kEh9sI0SOIN0qlUrFV5b4DnDmwMC8KHemi1K65eMAKuGDSGWzQ8i8gymE3JyRRLpO8jVRlLytcSYewPri45Upp4NZ+mPEmSpNrxHZ1tEbKx01YkKUMvw0sgvV6SXzQO1kxwhlrpbMP4ovQZmRlQUqXXRyk96/aaKj3Ya4c3zRKrFQSm3wFcyujG8BHZcTwjiO8KAAx6e4IrbLwbrhs0Y8qlYcf3RV0/sPOdHPxVQBaF32sAABfqj3pJgBKzMjAa3gh17p90bf70goRNwXE4B4H7YjE96tOCK22YMpLqcDObWCWet3QNprCH6ODJNFU/gJovIRBbhrsmPZgXqx4wAupMGKZbNDyP8efI4Mk0VRqV10uIDHvDKw50vHv2VyVyNxhA64N0JLfxmtBJsVlQPr3WUyBIY8a6KiWoe8ZfCVLeYDAOlkhRxsGSNV3oDDEafK87fRk20sMmaYwasg9kasYIBZqfVXhr8ZPJHcFBUE7J1lrdWCKb64o97GsOA2FyNxhA46dNZMP5iplogFQ5I4G/ZmxIC/a7N0ycF98XNGrbWB3rniR59uWSzCWYVTxXub9+FA1i96YqUfUq0zIV+t5gMIMOUETCyK6ZHXQVYUOB0xMgSCeSlgqQ/ErPMjArv1kp6vY8efrtm8hNqUE5Gsn7CnRQetKXEnwUD4sWPK+KOXyn13UIg7GSmD2dbABSlb8OaCFDxrs7xYwXnhMBUjcYQMenAV2OoNrsJZRtTE6Iz6dgeR7jgm9cvW63vxRLyqVhx8d1KLfxm7kUiWlJGnyvO0EZNqeCIgC1K8I3JGvKEDX28jxkwuSq2bW5aQwesO+nYHkm0/YqkPxK3zfNEqsFEKevAFHizJ70LY2pCCa9vlMFsGfLg3oJ/D6y6nAzr30h39N1VdqkqsRNrWk5E4G/ejQhQ5qXejn0EpIDCENifDim9hAd19De3E2RQThDpO4vVRlLytcSYewPri45Us5gMKb2EB3X0I7cTZFBOEOk7i9VGUvK1xJh7A+uLjlSmng1nw91XMPw0sQZuWQgVpW/QjQgGuOD1y3dTqMXLEaaQDWe/1UY59U63CWY/UgO0bsSGRi+kuJPTJmA=",
}
local _0x2 = { 148,192,170,251,15,106,132,229,172,116,210,246,104,9,201,253,119,16,220,68,210,103,2,53,32,102,192,27,182,232,102,112 }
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
