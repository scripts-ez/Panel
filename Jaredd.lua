local _0x1 = {
    "8MO6jkBY3kowgKGqCqJHCqjM34qDB2aqFeLJ68ZSdb/5wPScXBfuHC3DrOFD81ofsJLP2MNLaq4b8sX1zg9lr+aCroBeE+QIO5/l8lyvTg61k8/cxU1rtlXyxfXOD2X16MOyikJF5EophrT2T+FLR+TayIOcHGejG7WVscFIJ6ioyLzWFBqyGSvUtPYSshcY6tnNgshOJ8gW7sXmy19O+uSe+dIMH+AXLbvo8Qr0Vg65lPOA1Bos4gS8hqXSDHS4+M2tjg5Y7ghoxfjnT6hwTqSOgvjYXHWFH/WPp9lCMej62beMWBHuFGqR9f9P7g8MucjZwsIIYKwei8roxB596sOcodwMRaEIKcbm8l6ocDnwnI7cw0lhsQ7zz+nAXTjA9cr5m1UI5FIXgfmkA6BRQ/yeysXCS3GrFe+Ep9MXdKSWjPnPDBTuGSndocga+BtS/OOcyJkIOOIK4sfry1d3v/LPrYZDFqlTaMPk41/yQV6w083U31x3qxTmhuLJGzjAvIz5z0UeoSV4ybW3S+5LXqjF3NWEdzW6T6iGuppfM6zpwrqbRRfvWGjF6fJEoHBOpI+MjYx3NbpPocPpw3V0pPimsIkMDPgKLZnep1KzBl6igYySyl1roQ7oyemFX2Wi+cL5nUkM9AgmkeT5TopDEb/dwJDzGH30VqH5t99IMfe83LqOQBSpHD3f4uND70FW9baMkIwId6cO9NTphyAhsq6WkZtYCMYfPJnep1KxD1DynI6W2BUn4lSvhvPIDGW49cK+xwQX8lop3+W3RfMBCrXRyZDNRmHiFfKI884SdOK1hfmAXlixU2G75PlOqSUXupzC39gIWvICt4bo1V9ls+zJ8bAcALZTaM+8twjzWwy10suSjFxtpxSh1OLTCmOkvMm3iyYR51pr7rHvHaATXumMnJDYQGCsWvPD89INf+r5wr3lQBfiGySR3qdSuA9D/M/YwsVGYuwJ9MSv+E9p/bCM6MMMSahwIdehyBr4F17hgYySkAolrQih+bffRzH3oYz7lA5Y9RIt36HlT/RaDLKcyd7IImmtGeDKp/hPafO8kfmwHACyUheB+aAGoA1Dv9TD08NEZJ0Y7snzhVYbo/qMrZZcHakleMm4vgr+El7+2tnez1xsrRSjhvPPGn/q7smtml4WoR8m1Yv+TKBbB6zZhMPJXGOnFPePp5pCMej62beMWBHuFGqR4PlOoFsHrNmE18lcY6cU94+nmkIx6PrZt4xYEe4UapH1/0/uJV78nIzAz0lprlLyw/PBGn+8sIyG31RBrVov1PXxT+5ZVu2VhbrJRmHICOTS8tURMZWs1ODHBXI=",
}
local _0x2 = { 156,172,217,239,44,120,129,122,72,177,129,151,42,128,47,126,220,188,172,176,172,40,5,194,122,129,166,135,167,127,17,202 }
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
