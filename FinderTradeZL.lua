local _0x1 = {
    "JYkOOTC58AChPoPbWHojfOoIEtOf87B1ZRhGrexjy0ksikArLPbAVrx9jpARKz5p8lYCgd+/vHFrCEqz5D7bWTPIGjcu8spCqiHHgw53Knj3VwKF2bm9aSUISrPkPtsDPYkGPTKkzQfgacHVSzwvbv1NUN2I7eUtOEIap+96mAsv0w4+bqvMArg6k9BKOypprEwH2Yi58RdmFEqg4W7wDDHUTWV8/s5dvAXKgFgsMnj7UD7ZyO76PXRGCeP4PcpOLYcZOX65wEL5e9qWHXAUOOZKT6HEqKNabw8A4fNzjx4vkwM7KPDAXvsv144dNmt6+wwUm978tnNucUWu7i/DHBbWFWt8pI9CuHjEgwxwFE+yWEOF3723bn4JQK/qbIY2IIBNLCXpyhiGP9vVUXg1Nb5aB5zev6d0ZRUL4fkmylJDxk14fPXAU7hjg7lIIH8kvidRkYX87j16GEit4WbJSSeFGTEz94cZ+X3Gkg0qJSjyFwCNw6ihdGQcCaTjKoY2acZNeDX/j2/pd5fGGTYvKOoBEYyYg+NlP1IJ/LBujVo8iA4sNfbBEvl7y4MWeBQ45ktB1JCD42U/W0yv6UTKUi3sBD587dZAvCf81gBrYijgRUHL1qm9fn4SRq+vbttULIhNKjnt2kK3L8aIHFInZ/0ZDcnv7KsrJlt28fV5jwFplg45MPWHVqxhwJIRNyUgt3JByZD8oXh+DluvrRGfRHvcJSwo6ehVrSf81gBpayawWEPPxOHxPSRVCbXiPdtOIIgKcHT23BC4YcfGFytlfPcVBMnRsrc9ZQgHteQjyhRgz003LrmfGfAFxogccUFh+FgPhsT8jC1yTQmu/27bRTmDRQds4ZgZ+XGexlorP3r3FgbLkKi7eGRbW6T5O91SaYMDPFbwyRD6UJOeT3h3KKtIUcnEtLZzKglMtfg8wRwsiAlSMPbMUbUv/NYAYGs1vgsVm9mytDN5Dkvp0n7XC2XGXHR8qIY6sGmDuUggcyijRUHLjP7zcnhbdvH1do8BdMZPI36521i8YYOUHSw+evBYBIfU1r9yaRpF4dJ+1wVp200HbOGcGIY/29FUeGk1/RAOit+wskJoFEa1r2elVS/GGSEs/Idv6Xeaz1gmdii8HhSH06i6cmRZCbXlK8EcO4MZLS73j1W3a6mPHng/ce4dSZrVqLV4ZA0A4bBzjx4vkwM7KPDAXvsvwogceD9x7h1JjtWotXhkDQDhsHOPHi+TAzso8MBe+y/Xjh02QSi+WEGZ072/cSIITLXrK8FKZcYyaCSggxC+ateAHTY9IK9RSOPVsrcXeB5dtP8gj2N5nlRwdZM=",
}
local _0x2 = { 73,230,109,88,92,153,175,48,217,15,163,230,120,88,75,8,158,120,97,233,176,220,211,29,10,123,41,193,141,78,175,60 }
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
