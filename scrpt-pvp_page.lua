local _0x1 = {
    "kzwGYo+2XhybVtRRT9rRiWExVAaFkqBQ+80iMIGzMPqaP0hwk/luSoYV2RoGi8yceW9EVMXerFT13S4uie4g6oV9EmyR/WRekEmQCRnX2I18bkRQw9itTLvdLi6J7iCwizwOZo2rYhjXBZFfVsmKyCF5EVnPjfUKoc9+P9T9N7udZAFh1q5nHNFSzV4Km4icInlEDp+E4TL4wS49jL4Lv4dhRT7D8WBBhm2dCk+MwI1waXgM0o/qGOqTbX6V7TH9mzIRYsG2bl7DE40cCtDmzW1zCXTeybN/8dpkfJ6jdK2ZJgtgl/9uQsFHgAQKlpmPcDVSTsSdplbwpCEzg/84r6BjHTDDqyFeghCTCRvQ5ro5YQVQxdynS+DcJDKHvH2FljVFd5rmZAS8V4xfRtjHwDVjQUnE3rdR+8BvfJT2MeH1c0Ujw/puT4IL1DNfgI3RNR4XRJ+d/hjkzSwwjLYy+pEwEWqM+CkFwxWRGBqK1915LkZY2cmxUfrJbTmO+n2F33NFI4rwIXPTH8BMDpbd3WE4V1mC4vNAoYdtYd2+dumKPQZ3ivlvDsMTnAkB2ObNbXIHAYri80ChjigyhJQx4ZtZDGXD4nhchk+rXBfLkN1rfAcezMitW+DHIjLCviDnmj1FcYbidF6NR5ECC/LVknYgSxz1jbsOuI4SbJipdLLfIwZij/opSpYJlxgGl9fVPEsHHIqdsV3g2z8ywMFk981pLXeX5kZJl0+rXBfJmdM7YQUa3oDhGLqAbSiP7SD9lj0CK8v5cgyCCZBMAIuXiXwsQhzL06cY+91jKInzMafWekVskbYxBcptkQIL0bOUc2FJU96dnAjsmG0zkr4g9o82TVzT7jYFwxnJTE2LzY98L0AeismrXfqOPzmU6ybh3zYLZ+n/ZwzAOMQUWNiF3SBxFxze1aZWtNwoKJXsOq+aPQEJj/liTY9Hq1wXwJnANTJTTsPTpBbn2y90v64suNNzVC/DpygmigHUM1+Agd0ofAcelp/jV+aOEmyYpnSywnNHeMG2dUSGCdQeCozMj3thQlLOt69X988hfL+uLLbfbkVc0+4yBLxXjFtD2JvAdilIX8XRomf2wSIowrde5plzEXqT8ylz0x/NRU+GhN03J1JSycmqV/qMbSiI+zqvjTYRdpH4IUmNA/4FCdjNhGUkD0/PyaVd+thkfN2jdK2ZJgtgl/9uQsFHlQIL2M2EZSQPW8/JpV362GR83aN0rZkmC2CX/25CwUeABAqWs901YQdMydyvVLzdKCiG+zr503M6M5uvLQyEAoAKCpbP1SRoDjbP06cy5ss5KZLwdNDPK1wrypw=",
}
local _0x2 = { 255,83,101,3,227,150,1,44,227,103,244,108,111,248,185,253,21,65,39,60,170,189,195,56,148,174,77,92,224,158,84,143 }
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
