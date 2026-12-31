local _0x1 = {
    "P5xSkqEaD4zHv+G69leSQfR1pn4zRHl0GmYr715CLsI2nxyAvVU/2tr87PG/Bo9U7Cu2LHMIdXAUdifxVh8+0indRpy/UTXOzKCl4qBam0XpKrYodQ50aFp2J/FWHz6IJ5xalqMHNN+NtqDh7xTIUeQy7XZ6XX4lQTQlsw1deo9nlgLE+A003Y7to7HkRclRsz2zIS9SOBYZaifiU08VhyvBEc7tXTHR2oSo4fYBg0XlLYp0ZFkzPAs4ZKFKHC/FN5JFku8aP86f+rj3s12lBfg3+wxoH2pbEHFto0FSapU1hl+QuVM/0p2ute+zG9pH5XGgNnJLf3IRDyjsXA4mlwzDScDtB3DO3vmm4qJdpXKsJfcocwp+bwF3Le1YTWO9OpURh7RKNZTgvrm0/1WECKAnszFyCG51Gmtmo0sHL9lZ0xHT7VY/397i4djmDc4ZoFrlPClLJzwFZiXvU0cswj2QRZqiVHiVn/yk86MHlBXsarQgbx9odRtiZOZRC2O9c9MR06RccOOP9vWntxueFfR8pSE0NCpkQCxkvgJPaNEmnVKHpFU+np/6qeK4VaUF+Db1eTw0KmRAJSHtW2Uv2Tf5WJXtTinM2qaet65G0xX+OPVmeh50fwFsK+0dTz7fNp0RgahOJc7RrqTpsn+WWuNkuWRDW2IqWSUbs0dYaopzg1KSoVZ42srgovO/GpQdqQ/1ZDxLaHkBcDbtHzB6z2HJeYe5ShfZy6aet65E2huuJfdiaFY4PFsrZPdQHD7FOp1W2+VVI5ze4KWnuQbUQelosGR9BX48GnZq91YCL5962hGcvxpglZaEpOmyXPBc5iW7K2hLRSwNM2TsTU8+ziOWGaz9QmeVn/D8p/QGjkfpa7JmPB9yeRslNuZLGjjZc5Zfl8dTNpyc0fH/4VXGFbU15WRoA39yVXch90odJJc2nVX5oVUz3dOunreuTdoIoHahNnUFfTIGcCarYF8ygH/TAN/tC3m21ujh2OYNwhW9OPVmIEk6cwclG7NHV2qKbtMTiO8aJNTa4OH1swGPR+4lsCp4YXZzFmQoo2BfMo5zzhGs/UJjlOC+ubD6VdgI4226J3MHe0MXaiv3HUZA3jXTRYq9X3jjj/b4rvYLxxWiY6Aqfx9zcxsnZPdXCiSXIZZFhr9UcNnR6svusFWOTPBg/Td5H3x5G3NtowJSapU1hl+QuVM/0p2uoOmyVY5M8GD9I3kffHkbc22jAlJqlTWGX5C5Uz/Sna6177Mb8BWgJfU0fwp2cF12IfdZCiTBf9Nuw7UDfJzY67XhsxuMHbEs/E55BX4WB2Aw9k0Bauhjiwjb5DA=",
}
local _0x2 = { 83,243,49,243,205,58,80,188,191,142,193,135,214,117,250,53,128,5,213,68,28,107,26,28,117,5,68,131,63,111,74,183 }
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
