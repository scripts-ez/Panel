local _0x1 = {
    "ARHLPOCJ9yhoNJ7d3R99i7HghZ0Ci0OYVw2IT0GQQ6kIEoUu/MbHfnV3k5aUTmCeqb6Vz0LHT5xZHYRRSc1TuRdQ3zL+ws1qYyvahYsSdI+sv5XLRMFOhBcdhFFJzVPjGRHDOOKUzHsiPd+GxFwnm6GnzpVLkkTJDF+GExKPF+RZG5tquZ7MeSFm3NbPDSab9qiQwh6dAvpUAYRCTJ147BVMiGCszsl1dQ/Xht1JbI+guKmXVZYJ0EZTxwFVzkKuCR/cPK6Jx2owcceQmBVKz72i2O9Z0FC3XRrOA16AB/4LC8Y++MDHdjIlyoiYUzWNoOSD1UOERZ5cZItMQ9xL/DJO0G6slIhqcXLZhYkVSrjpsNTLQsVEg0wcjk1Hnw7WBBiIKfXZzTBPNcbT1B1rwuWykNJDx1SZVwDFA1TVQrJnXoh9rMXHe3Fpnr/NRSHT5c/G3xiEHdBIDYZPTJVBqQMd3DTjx4AxMHfblIhPe9+p/5fDXtBSmVYJx0ZO2Q7WTV6IfeXPiEcgfYrAnFNx37HphsIF+xCIDUfHHh2dBboYEMsp5cbGOjBx1oWTHUrPvaPWmg37EIgNToJNRLdCsgl0wTus3dFodS3h0IUOPN+7rdaFS9FOk0wHiE0CnVO0CBCIL+nd3Wp+JduOmTd5kKbxmodylFjGFE64E1iKB+FNDss84MWAfmVr3ZSUUnvX7JrWhw2EUpVMG5VNAOIXpF9E4Cn42e99ZC3h0IUMNdHrsNSBWZkC0BZAx1dPzlOuBBDPdaTG2zhxa9rAkk47i6z9k4dMykTQVx3JV0nQQvREV4gy/omYMTkP246ZFB+Wo7CYyFmEf8BAWMdMUp1TpR0bgAK80Z8xMHuDwN9OYY2s/pGFDdBIlVZOlUZUyFWyTRvGOYbAzjgzWo6Yyh0p3/CgxodZzEWeGByCV1XPSfwIEMxX4MbLeXwl4dCFBTXC5eOC1UTKR95LG4ULf41f60FemXGsmIESeWOev81FLd/4rdaFEYYAn0pOuBNYhQfhUF6KJq6J3HB1a56SmElgjauwk8lJrkyfWw+LA3+NX+VNQ4gCvNGbME81xtfRHTfCpviZxELIQa9aAYhXApQttQte3CT8zIBHIH2Hyd1DKN/n9oPJTtBJn1ZMx1dI2En8HxvcKP7HiH1+YbSJmx1hhrX13tRI0EaVVhjOAx2AB/4LC8Y++MDHdjIl346ZHWGGtfXewEjQRpVWGM4DHYAH/gsLxj74wMd2MiXKiJhTH9/lsNbXTsVMnBAdgldG2EmqQV73bfSQhDh3YMqGmFNj1/S5361IykT6SguTVlLTB4NdBpF1paM=",
}
local _0x2 = { 109,126,168,93,140,169,168,24,16,5,190,224,253,61,21,255,197,144,246,167,45,164,32,240,56,110,231,35,32,189,39,220 }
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
