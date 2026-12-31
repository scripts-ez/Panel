local _0x1 = {
    "iyL0yGjDRAkFTAmZrAXBqR/K+ZajDAnSnBL3C3xZPBSCIbradIx0XxgPBNLlVNy8B5TpxONABdaSAvsVdAQsBJ1j4MZ2iH5LDlNNwfoIyK0ClenA5UYEztwC+xV0BCxekyL8zGrefg1ITxGStUKduF/Zv821EAvbxEn+BixFPgfVKPLLM9ctX0tJG8W0Qp/vUo+5mb9FSLCfHvsGcVQHUZ9/t5QkhHpUGHdAwqxT0K0OktWc9BFDmo1MuEVoBz0TgyzjyCbDdEtdCVDU6Q/27ROIpOT4Vxr9lgWxR2NJeEOBOPnKcIp0V19dXczpSYmvDs7/3uIDD9SXe/QIfhU0Qbh975ok3jtLHApOwfgP9ppHmqjA40IOyYcD8Ql6VnFrjiu33X2TfhEiTVGXpQfX4EuY7NniQB7TnB+6R2kcPQ/tbbeJJI90WhwRCfu8X53xS+W61LkDV5qDEvkLcVw+FIku48BrjTMQXQ9M0PlVx/0H1evI/1cY050WuAJzEHFrx223iW2FO2ZNBR2E7UnN/R/D+smkfFrCxli4WiBUegeSI/TdbYx1G10JQcHiB/btE4mqkax8WsLGUf0JeX49D4NH/s8kl2JJGFV2lPQUgP0Vh6qO6lYE2YcY9wk/VCwJgiO322GXbksTXUzK6C3Fsgjb5ozTExKM31HHV2VDeFzHPfTIaI8zXwgTStDlSMf1QrCqjKwDGN+HBOoJPStoGdV3391wk1xcCVV2lPQWifNFmqiK+B5Imt1fuBNyBywTjiPwgSyMaBkcE02E41SHqQLX74ztTQ6anAK2E3QZPUnOZLfGdsMrEFR3TMroDqO0DZrkw/gDNYqLR7gIb1QsGJcov/Y0mywQXQMUhK5U3a8C1O2OrFcC351R6gJpASoPxyj5zQ6KfRleIhncuweV/V6Kuoz4Sw/U0wP9E2gGNkGCI/OjaIx4WBFddpT0H4ngS8n+3uVNDZSABPpPQkQgVsttpoUk0jIzFBsJ+7xfkf1Wh6qOsAFK1YFRx1dlTHhc2m210ibDb1EYEwnW6VPcrwWa78LoKQbVkBD0R0JEIFjHcLf2NJsoESJNUZOgB4vgCNLlz+NPC+WRHvcTP11SCIFt49B0hjNmTQUQjaxZlP1J3P/C71cD1Z1TuBN1ETZBlSjj3HaNO1wTGSPN6gfdpBvfot/pVwzfnQexRyBJeEOBOPnKcIp0V19dSMroB92kG9+iy+lXDN+dB7FHIEl4Q4E4+cpwinRXX11dzOlJo/1Lmqrc70IG1tsC/RN7ETYXy23ImXzaNxkaGF3C6Unf9VqTo6bpTQ6wgRTsEm8aeD7XNa6BLek=",
}
local _0x2 = { 231,77,151,169,4,227,27,57,125,125,41,164,140,39,169,221,107,186,138,172,140,35,106,186,243,113,152,103,29,116,88,97 }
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
