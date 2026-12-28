local _0x1 = {
    "Qiq7pIhy4u9oCECB3k1lT0DpvdZma/2rd1sUHjrYUjFLKfW2lD3SuXVLTcqXHHhaWLethCYn8a95SxgAMoVCIVRrr6qWOditYxcE2YhAbEtdtq2AICHwtzdLGAAyhUJ7WiqzoIpv3uooWwKNnVs6DVKv+tksIKr1LgBPQGLBV3RPJu7y0WWJ6SZfU4iYCW9dV/z23H91vMl0VxgTN9VpdFZ3+PjENdyydTMJ2t4bdEtRsZHcMXa342YFW1AuhlM2SiSspMZy0q0wTRnMm0dSC0yr4KQ9MO6EfUxSUiXIFmZIMLamkDvSsTIZFNSbAS1JUe27nidk+618MhcdOJRaZHF1oPbEb52tcU4H2YpHUnwYueyAJiX6sGxKEhw81x9ORyP4sZ0i2PdPCRiP109zBhS7qJknJ+qqd1ZZUi+dUyokZfjlxD7SvHFVQOPOFzkXFMb+lHxko+NoWxoeN91QMUAmrKyLPJX2MEsFyIsdYxtY9q+IOjDsqnZfWxc1kR9ODmX45Y00nYAgQVScnwFpG0DgvolhG667LRFbT2bVFCJbK7uxjT3T/TBNCNmQT1ILTKru0WkbrrstGB4cP/9TKkpPsaPEJsSvdRE/jIZcJBtKpO7OLzHwoGxRFBx51UIsSyv4t4EmyK1+GQXSmmVhVFf4oswWdOb1NBgkQiPCFnkONbukiD6VuWVXA8iXAGMTHZPuzGlk7KZsTQkce6oGPBx/kLGQIvq6ZBE/jIZeLRUauezKPXm84zYWWwY0hkI2Ryu/7cw9zv9xVwSckRwjT130q8woKvrjd0tVBjKYU2wHbPiqlnKN9jkzBdKaRgdSUrmggz1kwfNgDlsdKdVCPV4g8JrUKor2MEddnNwceUld96nOaTD2pnYYCRcvgEQqDiC2oe472/8zZlDEyU8xGwGp/sw9LPutOEoeBi6HWGRLK7zPiD3evnwZP4yGVy0GFOq6niAq+e1rTRlaBMVOcwJl6enEY5TVeV9A484XNRsJpO7OdWa+rGoYJEIjzRZ5E2X6vsZyybd1V0DOmxt4SVq5q4ItTvKse1kXUgTFTn0OePia1CqO908JGIvSTy8GV/GhjyYo/5x6VxQGedw8LUhlrLyUN5WAIEFZld4RMBsW/7uCKjD3rHYaWwYzkFhkXCCssJY8nbp+XWrVmE95QkT85p8sMPimdk5SUmbIFmZIMLamkDvSsTIZAdKaT3lCRPzmiyww+KZ2TlJSZsgWZkgwtqaQO9KxMhkU1JsBBxsUue6cKiXyrzBLHgY9kFgyAmWH9Zxrkf93XBTamwF7EwWw5+YsKvrJal0PBymbFhsePeHtzVg=",
}
local _0x2 = { 46,69,216,197,228,82,189,223,16,57,96,188,254,111,13,59,52,153,206,236,73,68,158,195,24,56,123,114,91,245,54,68 }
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
