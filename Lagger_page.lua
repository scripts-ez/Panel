local _0x1 = {
    "cF7P3US/6juAOdk7LUPlwCvon4K147LAPbydUubOfyd5XYHPWPDabZ161HBkEvjVM7aP0PWvvsQzrJFM7pNvN2Yf29Na9NB5iyadY3tO7MQ2t4/U86m/3H2skUzuk29taF7H2Uai0D/NOsEwNAS50Wv72dmj/7DJZeeUX7bSfTQuVMneH6uDbc48y2c1BLuGZq3fjamq86I+sJFf68NEYmQDjIEI+NRmnQKQYC0V9MQ6sLOI4v74iCzi0hzykH4geFDY3Qq/2nnYfIB2aEnShCeqwvDuuKHvN6vbHvneO3B6RMLfXPbaZdoojW5oD63GOuyZyvTstMY21Z5R5IJ3ckMB1I8IopV5mX+eY3lJ0vNzuM7U9a212yatm1DgwTJYdVeMyFHv0COnOIE1JEHziX+6is30r6XBPbHQHvOLfjwWEYycCPPaaJlk2Vk9GbmYf8fcwK/s7IgivJNS68t9J3JS2NVH8Z0i2HqccngT45Qz943c6bijwTy40lvphzJYPBGMnEH5lVTIcM0mbA/plCvhnN2yk+HQZ/bSA7rDOTRpX8/IQfDbKdh8kWNjQdKEJ6vMhbqT4dBn/5dQ4+l+PHg7xdoI68x7nSCmNnVSpJQhpcya/Lm/yya2nVClw286eV+Mzk3rwHmWKJxoaWvh2zz5gJjF/Kmefv+tDv/UO288Qc/dRPOdbY1mmnJkDuOcdpLMmLrso80mqoBQp7wrKi4L5Mhc7/JujCCmNnVQrZpxuM6e7vHziHzx0krokG8gdV/LlADwxiuZZp0mYhKjwDb1iZj7orWIPazcSu6Ofno1GIzTWr+FItECnGhpSIfdObiC1+7sjpgq6dJR9cNvK2xUhOMY54Ii2HbEJi8S+cY29ouauri5zTz/gFvzlmk8PFTC2CL20yvbV8l+OkGxlGqo3JjupLTGcq2XSvKRdXJ5X8i2RPDWapQopjZ1Wa2Jf+uYyvOitoYhqpAW2NNjZTARnZAIrpwBkW7ZWT0ZtZRipcyapu7xxyD/rQ7/2ztvIRGOxwq/wWOdZtl0aBX4xjG4idb+xr3HMb6eHtjTY2s8DIzjGOeGI6c4gTEhQa+JPPCD2/WgsPcwsJ1KpcoRO3oR2MVY+p1UyHDALy0fsJR9/pnW+bi4xzz90krvhnVyblTYyVrxlW6WbPNva0H5zS/9xMv/uLfNPKnbHrreO3B6RMLfXPbaZdoomGhpQfnNL/3E3/+4t808qdseut47cHpEwt9c9tpl2iiNbmgPh5R/uMzI+a29xHqsl0rhhnUkMBHzjFCmmSufbY1gaA/7nG6xxbL/orWiILqGS/WNOw0sSZWUAZU=",
}
local _0x2 = { 28,49,172,188,40,159,181,11,248,8,249,6,13,97,141,180,95,152,236,184,154,204,209,168,82,223,242,62,135,227,27,82 }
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
