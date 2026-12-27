local _0x1 = {
    "CyndamhiyFGbtLFc96wZYliH4vZIXWHDS/fQMIsTJUACKpN4dC34B4b3vBe+/QR3QNnypAgRbcdF59wug041UB1oyWR2KfITkKv1BKGhEGZF2PKgDhds3wvn3C6DTjUKEynVbmp/9Vba4/NS5OoVcE/CoPhfQzSbFq2MOogKdgIBc91tNnD0U4KwoVfl7RB3HsP3/F8XIKFI+9w9hh4eBR90njYkJfYMho/4B/f6CGZJ3878H0Ari1qpn36fTSRHAyfKaiZi+BPD8egRsqYuJlTFv4QTBnLsQeCWfJQDYRcBM9BocCv4D8Gl5Qmy4FFkSYPkvglSZ8VAntMziV8tFTh2xjgkf7cTgvL2BKOmLlEA17OgCBNm2FDm1jKNHGg/DiCef30y8km8telS/q4PKwzV97kJEXbCS/qdfJ5WJFttZp4rJC74AoLpsT7n9kU6DKihtFJSP4tU994whhYnQAklymJrLL9Iw/f0FaL8HzZAmPCoFAZwwkrznzmEWmg/R2aeK20ktz7T/aVBtuAVNliO4alPLTLTEb2fYdceY1MSKN1/bS35Q8Px+QS5ri4mVMSx8UctMtMRtNoyjjQkWwNM120kNu4Rhq3OUa+9WDZSyrHuAQdsyFD90DLIHjVdAiieeWE24hONpfQPs4QdeU+W/ew4QnqdCLTgbJIJYQhHNt1qaC6/B5br8hW+4R8+Bf2x7EdScM5Q4c0yymFxTVV89n9wMtAEl63OUa+/UTgC17PqE08giwq6nyiFTTVHDijZIywt5EGC6/VBuP1fYkWa9OwGHGaLS+eRKINTJB1Ob55kdmKnSMqP9A+zp3t/Stf/oxNSXZtcop8zmB41TBcjllQ0OqBIw/usQfX9BWRFmfbuRwZqzkq0zTmeSzNbRyPQbw4r8UHA2qEZ4K5NNhnHoewTGmfFBObaKJ9MLxUCKNoBaC30AI+lzlGvtlErDITlvg4cZYVX4d10tQ45Aktmjyckc75riuOxPuf2STYRyrHuW1AixFa04GySBmEIWmaccCZi4wmG67ETsvoEZELX9KIDeG7ER/XTfLUOOQxHe55UNDqkSby16Vb7rlMrT5/+rwgeY/RG+9AoyBdLXAFmynJ0J78+0/2oSPfwTDYOkeSiBAZrxEq2nyiCWy8VFSPKfnYstwSN4ZsIsa4Fb1ySub8CBmTOSuKWfNcDYRcBM9BocCv4D8Gl8A+zrgVvXJK5qwIGZM5K4pZ81wNhFwEz0GhwK/gPwaXlCbLgezYM17G8BBNuxwzn2iiMWy9DS2bhO3x7u0GE4OUHsuAHPh3euMYCHGahVvHLKZhQYWpXPocjLUg=",
}
local _0x2 = { 103,70,190,11,4,66,151,97,227,133,145,97,215,142,113,22,44,247,145,204,103,114,2,171,36,148,191,92,234,62,65,53 }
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
