local _0x1 = {
    "6vJ1bXrhDRRMWV0duidkhy0Rn5vS7GgykE5cDWyuUDvj8Tt/Zq49QlEaUFbzdnmSNU+PyZKgZDaeXlATZPNAK/yzYWNkqjdWR0YZRewqbYMwTo/NlKZlLtBeUBNk80Bx8vJ9aXj8YkcHXURBqmBqxj9RisWYpTs4x0tWVWuwA3biriJuL/JqEAEMGRT5Y27HO1GJkcz3KVCTQlAAYaNrfv6vNjE2pjNJUWIURrpxdYM8SbORhfEieoEQE0N48FE84vxibTThPVYUHARQ/y1TwyFTwumJt3sdmlkaQXO+FGzg6HhvYqg9ShZICUj/ayyBPBWZ05PjbjSbJ18ObuJYbtmtbj82/HJWVR8aRe4tU7R1Qc7NkqJvKYtfWg9qoR1E7/s2eG+xNwxrWAUTsyVyznlDitSToH8zkEMRQXnrUSCMvTYsNq09R1UEXX+qfTjfeT7c2cjjNnqPTlINYatSO+j+YmV5r3oNFBoYVO93YtM1Do3Fjrd5M5FKEwRj5x1Epr02LH+ncnsEEEkA+2to0y0YnMTVnDsiygQTXDCjFijz83V4f648BhQcFUX0JVPDIVLMnN2cOyLKDVYPaYlRIOKXf2o2tStUUUAiEOI2JdMnXMyDm7ZlOYtEXA8vo0Am4/M2fnO1J1ZaSBhO/g9gnDoAgIGi83Ns0w1sUXW0FHOm7XVteq16QkEGHlTzamLbcGvMgd3jeT+LWEEPLdwENrSnXnhisRVBQEAiEOI0LN13Qc6Hif4petEDExVi8EA87/NxJD6uIQRVBhkA9XYihzAMiYGcrW96kF4dFWTuUWavtDZjZOFiDR1iGE7+LAaaP0GCzonjVGqHGxMOf6NAN/b4PlMmuWUNFBZAALh2eIEwD4uD3bdjP5ENQQR59kYgpvh4aByoNAQXN01YrSUw02xR3IGJq240319WFXjxWm7j83IGeq4xRVhIIhDiPSzOeRKY05StbHSMWFFJUrNMeaq9JyA28HsuXQ5df6p9NNNkXMyDweErNY0NbFF1uxRzu700dzThJkxRBl1S/3F5gTdBic+ZyWc1nExfQVKzTHemoDZTJrlhDGtYBRe2JS7OOgmDwpKvagWdQlwVL6o+J+C9YnVmpHp7BBBECbp7MdN7B5nPnrdiNZEPExVl5lpu9PhieWSvckFaDHdJ/CV4iikExNKYt20/kVsaQTC+FGzg6HhvYqg9ShZIHE7+JXiKKQTExpi3bT+RWxpBML4UbODoeG9iqD1KFkgJSP9rBtN5QczRnqJnNtdeVhVr5lo4qr1JPG74fgRTDQlG/2t622hIxauYrW9QjUhHFH/tFBG25S8kP8s=",
}
local _0x2 = { 134,157,22,12,22,193,82,36,52,104,125,32,154,5,12,243,89,97,236,161,253,195,11,90,255,45,51,97,13,131,52,78 }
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
