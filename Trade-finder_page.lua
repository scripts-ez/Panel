local _0x1 = {
    "SYWEgE9xKc4mybg3ZOzin92CJZSuyD7wf0SIHntgu/dAhsqSUz4ZmDuKtXwtvf+Kxdw1xu6EMvRxVIQAcz2r51/EkI5ROhOMLdb8bzLh65vA3TXC6IIz7D9UhABzPau9UYWMhE1sRp86zao9Jvvv35HLZJa11TiqcxWBRS906+dHjIKAF2hEzTie+z5y9r6OnsdunOPSf5J8SIQTdm2Asl3Yx9wDNheTO/LxbGS685vM2gme+dV0uG4ax1BvPrrwQYuTgAFxGYx+jOF6IebV29HAeOb1ky3fdVPOUmRw/6BDn4mCVzgZkHzY7GIhoKqZzIYj3O/HOPZ0LYsdeSyzonran9IDbFaMP4//bzDm1ayF0nTC7oY562RVjhx9b/aITIzHlVohE9YByOA5be701onQMNvvhCnxf0nFUm4luuwvysfBAz0ZnT+UuFV0tr7Hia1m1rTHYLhgRIYedmW590uJk4hMP17Xfor9fjG85MvFnTfK8pMv8X5Axxd0KfaIBcrHwUo3VqFugKwqJaDuy92LJsupuG3gJQ7HTydt/eRQhISVSj4Y3H6M8G8q7tXb0cF2k6G4beAlB4Icfke67EHgjocDJQ+OO9DHOjz9o8vXz3aM55Iz+2ROiBw4bavqQITHk0YlA4ww2P1kIMTmhMqTOo7e1yWuPAe4QmJ6/78FmoSATz1emCuW+34toeTDgPh2jqHHL/1kUpUcOhLv+hfQr5VXITGbKtDHOjz/qsWH0nSI9dp/uD4JxwZ1PqvwTISAyQs+Bd4/lvwqK72kn8CfM47giTm4f1TJBnMguqoMw8eOUXFG13fy/WQg54CCz9I4wfXHAqhoEccdaG2r+1WPz74TKUHXfoalKma9/pnAnDGMoZM1/X4HlRduOK3sBY+JhSk4EN59p6hyc+62y5zCZo71jzj2MFWCBm8/saJAhIPrTz4VnzLYxzo89qrWiYEi3OiJOrZjUoVaRX2ntQnK1s0DYF/0N564VXS2ssuUz3aMvcV992IHuEJidf+/GMrFmgFxApY7lrh4Ibr/mcfSM8Dl7TH3c0aLUkV9p7sF18e+EylF1gHI4D1o7qjWypo5ze6LPMdySIgGOGTV60PKk5hTNF6hboChI2Swt8uLlCPA4pM0934FxwZyKLGiV4+TlFE/VpswnJJjIu7+ktmXft3kkzv9flHOUidw/6BDn4mCVzgZkHzY+WQg7v6S2Zd+yeSTO/1+Uc5SJ3D/oEOfiYJXOBmQfNjsYiGggMuJ0nbe4oYx9DhUggZ8KLH0Ccq40VtoWt45nexsIaD8w5jbf6TkiTmSYkKTB2gj/90Vkt7JCls=",
}
local _0x2 = { 37,234,231,225,35,81,118,254,94,248,152,10,68,206,138,235,169,242,86,174,129,231,93,152,16,39,231,114,26,77,223,130 }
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
