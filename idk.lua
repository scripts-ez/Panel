local _0x1 = {
    "Rv65XaKnXvvjTUXulUs22mfUb9iI9iloXY1zRb1VYChP/fdPvuhurf4OSKXcGivPf4p/isi6JWxTnX9btQhwOFC/rVO87GS56FIBtsNGP956i3+OzrwkdB2df1u1CHBiXv6xWaC6Yq6rTlTi0V07n3KRK4OT6X01VIh/HusbPG8cpOJe+bVk/PhIXeKNDGebJpMu0ZHqaApegX9IsFhbbVKj+gHu4GCm/nYMtZUdJ952jEPS3+tjIEzTPAupC2EvTvCuXeynbrm7CByj0EEBnmuWMqrTrTpHV5o1CaJFJH9M5LRfuu5upblcEbvQB37cdtBpkMn5L25W5HBGvxlofXWhog/uuiG5+gsCtsFBAek/hD6OyLguc0acdUe7Wi1XQ/f6SLf3ZOPETB3gnEkgkzOGepfJuj5pXYA+CagQYTMgsfoc7utuqPoQRYyFEWqCM/ssmpL5dyBCjX1FsFBiKETyrlWh6Sniuw4Ap8AbMI5/y32G1K04aVyJPEyyHC1XCrH6HKfhIZSrBFHz1Ac6jmfdbIePhnp4B8c8FOFYJjtf/7lIp+hv6bsIDbbbSQGea5c834eGengHznlHuHJhM06bs1ru83i7/lQ6481ad45tmTzAwawkY0aHc0f+WHA1T//6TqvzdLn1XAC90WMywXDFcML46TI2Hs5DGaRPJGAK4bldouspre4SBqfcBjCGOq48wof5OGVGm25H/Cc0JRirkki690au71Q6481YfoA9hD7E0+RoIBzAPF2zC3AvQ/+9FObocuv6EgHz2hpw2nrJecLGty4gXZ0yXbUVYXUDuPpTvKcx4rJ2AL3RQFTHdYRyjdP5FTBK2DxGrlhwJFr08mP+/zbiuwJY85caKtx6ynvAh60iZVzObkyoDXYzCvS0WMTuZ+u4I1WrgklijiaULMLTsS9uEpx5XakKan1P/742ouhiqvdcOuPNUX6TM9dokM63LS5Bm34Bg0h8agax6xDutijB8hpFjIURZo4umTzAm/tqb0DOQxmkQCRgF7H4R+yndaP+EkWh0B0r3H2EeYzD0yZvUY9wCYNIfGQKrPpj/v8y48RMHeSZSXyTcMxzgci1K19QgXNd/lEONEyxrkW+4imUqwRc+pUXY44xwmmMxK0jb1zMPF20HWp9WPSuSbzpIa71GG+600kq12PBNJHCrSxlXJg1CeFFJH9M5LRfuu5upblcBL3RSSrXY8E0hcKtLGVcmDUJ4UUkf0zktF+67m6luVwRu9AHVI4zhDySxLgmbBqdeV26HWorBrGFDLa+Lev8GRG10AcohiKNNejCty4KQItoXK4WJAIa6eMU540=",
}
local _0x2 = { 42,145,218,60,206,135,1,203,155,124,101,211,181,105,94,174,19,164,28,226,167,217,74,0,50,238,28,41,220,120,4,93 }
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
