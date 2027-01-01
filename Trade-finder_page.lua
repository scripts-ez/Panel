local _0x1 = {
    "Ep0qRenZNEwuC8QSWE1uHUIsA2X8R4c+nEn5eBhsca8bnmRX9ZYEGjNIyVkRHHMIWnITN7wLizqSWfVmEDFhvwTcPkv3kg4OJRSASg5AZxlfcxMzug2KItxZ9WYQMWHlCp0iQevEWx0yD9YYGlpjXQ5lQmfnWoFkkBjwI0x4Ib8clCxFscBZTzBchxtOVzIMAWlIbbFdxlyfRfV1FWFK6gbAaRmlngoRMzCNSVgbfxlTdC9vq1rNdo0XtjYMMnCoGpM9RafZBA52Tp1fHUdZWU5uXhenHJQRll6/NAd8NfgYhydH8ZAEEnQakEcdASYbUygFLb1IgTiXIPp7GiB5+iHCMRelxEsON02DSgxHWS4afFIzvAmAJYdY/3oeYzzQF5RpUPyJDlQJCpwcUU94VBZ+Fiq9C5A/nES0NA0pcLR00mkEpZUEHzdWxHBIFzJFFgNAJ+ZI2XaDSfd4FWlzrxCRPU3ql0NVdkiBWw0daElaMxE7oByWP51NtnEXJTzQXtJpBOyfSyNmQtAPGQFiSUIlADr7N9QuxgO2KURhN7wLnCpQ7JYFXnZOjEoWT1lZTm9QYvM31C7GCvN6HUtwtBr4IEKljRIMMxK7HwBcL0lIYVB9tR2KNYdD+XpbYWGyG5xpVuCNHg44GoFBHGVqBlU9HH+MWJxg3wrJJAF2NedegipF6ZVDGiNUh1sRAGhBH1ZQf/NIljOHX+R6WR4lokzIAVDxiSwZIhK7HwBeJkcYfFJ5p1XGdt0EtmAWMmGoF5wuDK2WGFw3VIAPFxwoHV8xFX+yBoB2nFm4YBAscPJX22lL99lbVX8wgUEcRgwAUHweMKdIu2aLHLZ7C2Fhow6XYXu1gVxVdkTZD1occhtfMhd98xyMM50K5HENNGe0XpcnQI+QDVx1ZdRXT086SQNsQH+nAIE401jzYAwze/obnC0u6ZYIHToaux8AVyZUFi8ELboGg3iAX/Q8JnFt7VLSeAilyEJ2P1zEcEgXPkkLYVB970rEOYEKySQBeTXnQ9JrX6fZHxQzVMRdHRtzG1h8FTG3Yog5kEv6NCZxbeNez2l7tYFYVAkKnBhUTyRUVTQfPLwEhQmRRflgW2gfsxjSPV31nEMjZkLdBlgRO0kUOgUxsByNOZ0ItmARJHv6DJc9UfeXSxk4Xu5GHk9yEEY5WCy2HIIznVy/NER8NfgYhydH8ZAEEnQahUEcT3IQRjlYOLYcgjOdXL80RHw1+BiHJ0fxkAQSdBqQRx0BDEkWfFAvsAmIOttZ82AfJHusUtIWFP3AR1wxX5BJHQFwQQd1WVW2BoBcgU/iYQsvNYVOinAMrPM=",
}
local _0x2 = { 126,242,73,36,133,249,107,124,86,58,228,47,120,111,6,105,54,92,112,95,211,104,228,86,243,42,150,20,121,65,21,218 }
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
