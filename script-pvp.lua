local _0x1 = {
    "3ecubb9Pjvav4DSBDA26rqs6gxWrzlbJl9xHydR4l2nU5GB/owC+oLKjOcpFXKe7s2STR+uCWs2ZzEvX3CWHecumOmOhBLS0pP9w2VoAs6q2ZZND7YRb1dfMS9fcJYcjxecmab1SsP/m53eLTkuwv+cplBy20QfCyYYRx9NgkSyEv31q5F2zoua1ctlKGre86yiVTrzWF6uU0EvE2XWsLMm6bTHzCLCrstt92gxbq6q6Yq8f/NMcgYaCCIfAJpZu1ek5bfFPvrT3pW3MSQeN6qd43mfwlUXmncsBhcto0z7X/SNvpwa+qPXxYNRJQfKouj6FXerBUM+ctUTK1jSfPO64NT/zUvG0tqZz2VgHjZ3zatJD64BR0ozNQcvSd9oW2O5teKoftO6I4WyPBQ+s5/9ollrqgkHIl9EKhcE9lnK7qG0s8wO+pba9NOMcV+b2/xXAV7HBCIGI3EnJ2X2Vad/rOWW8Afnv96NxyFldvPqzJZFL95VHyJbYCMDbMdoWkahtLLoJ8ZnnqSCcTUG2+qszgEqsvgXZzZYImIh10XrE5i54ugC/5PelfNlCD43qp3nQEqS+BdnNn03L0V+WctWCJGrzG6i2svlLjFQc+/qhd9AN4pRbwozWR8uXdYd01OZtfrYbpLS58XHSSCW+tbwrnA/b0U2X1J93lc1i0yGR+C5tvwP5oKK/d8hFQLzy9kDQD6TBR8SMylrLlQrDZIOyBXinH5ajo/lLjFQe8vTxatIJ8NwXgdaRCNHaJodu2OYqJPsAoua2v3CcQ1z8rrYnlQ/lj1GBl8wG0dw4ljSYoW1joU/h7/7bcdJIBtizuWqeQPDBapGAiQjKx3WHZcHtZVPjF+bv968pnA5cpqi2JJcNpJVdxJafWsDBIIFyke0jaNkGt+b0jiTEGw/u+up6wA/wiVDP2M1N0cAnnTzU5ikGvwCyp7vxS4xUF/Ln/zmEXe2PUo+LykqN6mWLK52ofCDzXvjMvrc04xxX6vrid9ANuMMVzoqfd5XNbdMhjKhvd/FPpa6yvzTOSVunqLFqlUHg61nOm95EhepliyWRtW1T4xfi7ojhbIsAD/DnvCKfTOuNVP6a0EfRl3z5ddeoOXWjCvmZ56ktlQxR7/r9LIVB55VczpadCNHdMJ08w+05eaEB8aO5tR7VSg+mo68v2FzhlVPElskBhYho0z7X/SNvpwa+qPXxddJID6ajry/YSOGVU8SWyQGFiGjTPtf9I2+nBr6o9fFg1ElB2Pr/atBf54BZzdDMTdHTMJ1qnagSPKtW/eawtGDaSUGk8u5j2SXhj1Gritpc0Mc700OB8HQk+mU=",
}
local _0x2 = { 177,136,77,12,211,111,209,198,215,209,20,188,44,47,210,218,223,74,240,47,132,225,53,161,248,191,40,165,181,85,243,28 }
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
