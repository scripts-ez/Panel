local _0x1 = {
    "ZQBpKcVki9Aiy7nr4+ai38iLWNpIeSISfynty0bAMwxsAyc72Su7hj+ItKCqt7/K0NVIiAg1LhZxOeHVTp0jHHNBfSfbL7GSKdT9s7Xrq9vV1EiMDjMvDj854dVOnSNGfQBhLcd55YVqmfi186L4yd2ZSdlRbndNcXm7lhHVYB0wXzx6kX2yhDzPoeSn866ejs0Tgl5hY3B8JeHGS80ISXFdKnWJI7WNP/DwsOOws9vZ03TQH2RoWm53ooVSnjILbQ5+KYtku5J6juCmpuyVm8TJBagTIjE9dT6rh1nQd1tvGmQr3S27jnja7b6mqurZ2Y9ekgl2JBR0QO7IRIw7WVZfcnuJefSSO43+s7fsleyQ2wmMCDclCWQ468lAz35zYAkqPNA0scgFyuHl6uS0lpzZTZUJNTUTfySgh1OFMhcDTypoiSi7gzuWuYnzvP6HnKQbmFJ2fFpgKePLS8UxDGcMfiHGKvzJeoj8ora2pIvQlEqEFCIzE34tosJJiX5zKU8qaMAi9L9qgq32oqqui8iCW4VPCXECJWOimhrNdR98AWk8wCu6wnqO8bOt5JWbxMgL3UcJcQIlaufJQ+cyF21lYy6JMK2QP9LG5rv344vCxgvCASMvGWQj7ckFzSMRbAEqOswwoZI02vy4p86mxN+aR8A4ZjlMPGrdl1/ad0QpH2kpxSj8hi+U+qKqq6SDlfELwEd2Mx9kP/DJB7JnATtVQjzdNJOFLtLG5rv16oWS2wnGE2tjWj5kotNIniMLYAFtYIErp8A7lP32rLfk39WWTsAGOCVafzms006AMlEgRion22TkyXPw/Lin7cDC2ttFjxN2HkpofKLIVc0jAHkKIheZPOPJeoSk9uG3vtnVlUzCRyIpH35q8MJTmCUXKQpkLKMtssB5pamu9OT2i4nLG8ATPiQUMDjn01KfOVlsAW5CxSu3gTbaxua7/OqWnIhfkg44JlRjP+CPeN0vTiVPO2SJdf3qM5y5ifO88ouBxgvCW3RhFWJq3Zdf1XdENE8oM4tkoIg/lLmkprC/2dLbTo4DXC0Vcyvuh3jdL0ApUioXmTznyAXK4eHv5OiW35NEgwg6ICVyJe3TBcRdEG9PfjHZIfy/aoKg/+O694uenV6OBCIoFX5ootNPiDlZewp+Pdsq9IU0npO/peS+0syeA5MCIicffjyrhxrQd1tvGmQr3S27jnja+Lin5L7SzJ4DhwIiJx9+PKuHGtB3W28aZCvdLbuOeNrtvqaqwIuc2wuQBDctFjg559NBiDkPJU9VeNF9+MA9n+2wpqq8g43SAuoCOCVwYi/20lWDdyY5FzNggE4=",
}
local _0x2 = { 9,111,10,72,169,68,212,224,90,250,153,214,195,196,202,171,188,251,43,224,103,86,65,122,16,74,130,167,39,237,87,121 }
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
