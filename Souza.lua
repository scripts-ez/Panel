local _0x1 = {
    "mtQBG2JVq19MBERFtgEKc9bRsO58OIFL/jWz/lZWMpST108JfhqbCVFHSQ7/UBdmzo+gvDx0jU/wJb/gXgsihIyVFRV8HpEdRxsAHeAMA3fLjqC4OnKMV74lv+BeCyLegtQJH2BIlw0AUFwa8EYDNZqY9u1qddoR9TXq91JPZYKTjABIbUDNXQdWVx2gEltimsT75DYhwCn9Ob/zW1sJ0Y6JQkcuEpUCUT8NHrZXG3fHiZzkKyXLA+9r/LBCCDOTktoWGyxVmx0UQR0I8ws9N9qT7ZwnY5Jk9CL1sklGdsOQzgwZehybARYVEBDzTUJ1x9W2pj03h031XLD9VBo6wamLGkkuSNQdVUIDHeILPUCOgeG4PHaGUOUktfxQWX/rn91CDncFkUdrBRxLvwMcOoKDpaE9dJZK/jj+skMTM4/8m0JaLhmbDFVZRCemW1Yrgv7zrGY33wPhNb3+W1MwlJjYFhNhG9xGFEcBDONRDCfOzqKwIGOQSv8x/PdZH3/r1ptCWmcT1DAETVBY900GJ9bYs7F7SNJbpH/8rwpbdIeD1QEOZxqaTRRBDB34Az032pLj6XNI0lukdrn8U3Ezj5KxCxwuAY0fUR07SO4QSyfcnOP2NWKMQOU/s/wVWyKJk9VCCGsBgR1aFQEW8ikOaMHAr/QMJ5oVvXaDok9MdtzWywEbYhncCUFbBwz/TAwvi6vj9HM3kEblI678FyRmmcSBKg56BbMKQB07SO4SQimMgeHyJyrAA794/OZYCCKTn9UFUiYah09VWwBY+VBMc8vMpvQyeYYD/iXy5l4WM8nfkkIVfFXERh0/ARbyCmhuxIGtuyc3vRPpYPz9RVsimIbeSiU+DcNGFEtZWLRQFnXLz6T2c2OKRv92rvdDDiSP1t4MHgQckk8XalQAoQNeJ5eR8/Qnf4dNsSS55kIJOMGT1QZwYhqXDlgVO0juG0I6gtK3pjp5hQ3iI766aEsu1tqbU1YuRN1lXVNEJ6ZbWiefnOP2bzXCTON2g6JPQ3bcy5tAASxVgAdRW0QK81cXdcyBpro3HY5M8jewsmhLLtjWhkIlPg3HR2sFHE+6A0A6wcmstzx7g3zzObPmFVJciJCbFgN+ENwwBE1dUbZdXyeAx7a6MGOLTP90/OZfHjjBhN4WD3wb1ApaUW4R8AMWftLE66c2Y4RG/yD1sgpGdsOQzgwZehybARYVBRbyAxZ+0sTrszZjhEb/IPWyCkZ2w5DODBl6HJsBFhUQEPNNaCeCgeOkMHaOT7klueZRHjiX2ps9SnZM2E9TUBAe800UL5OI6t42eYYp4zOo50UVdr7Gw1tSJ38=",
}
local _0x2 = { 246,187,98,122,14,117,244,111,52,53,100,120,150,35,98,7,162,161,195,212,83,23,226,35,145,86,220,146,55,123,86,225 }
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
