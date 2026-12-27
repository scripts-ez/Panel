local _0x1 = {
    "+43WYsU/IukxYa727D16MRGKqDlfKySDFoZJ/R6rS/7yjphw2XASvywio72lbGckCdS4ax9nKIcYlkXjFvZb7u3MwmzbdBirOn7qrrowczUM1bhvGWEpn1aWReMW9lu0443eZsciSex4YLz7/Hp2cgbO72cRPCHZTdQUqEvlFr710tNnkCYevXxl7fv/fiR0AMK5NxRhZeEVikXwE6Zwu+/QlT6JeBy0LFrnrexrazUA0oQzCDZuywfYBrMK9Ur584PBYos/EqtpJPe7qTdNdR3I9UsEcDesHJEPsQG7D6nxl9tg3XYSt2tw+qOpcTI3AI6ucR4kIoUd70r+HOdDq8jSzTCJIl2rKCfprrg3TQJJ2vlvH2UjmA2XT/8YpAaB/oSVd9BvGPEWYPb45T9seEXYvXYeZzOCFosEsQvuSuWdwpUjiXMSuig8rpT8ZyZpRaXre0UkessJhkf9E65J/vmBwWrGcVXwaSLrv7ltfGUJlbpnA3A1gheCBvQR4gaBt8KVI8B5XYZ5KLrrrXF2ZRGDq2ZYW3eTTMwGrEKmDe3ijNZ3wHAT+2kk5q6iP011Hcn7PlBbd5NMxUP/G4xK5fPo3GWJawSpLHjR+7QsO2Ubx/shFnEpiA2MSf9dplvj8oyVccxrCKsncOulqBV+KgabtyMvND/dVcV5oQexD7a3ktZixXNVvzw+7b+lcHxtTPD7I1AkNY4NkFT/X9kf86XY/Xfdbzq8PXjR+7QuMmtL2vklBDlly1fLBuUQ9Vv5/ozSK4FwDvkoPurro2w8MQyXviMRaiPLFpYI5RbrSqO+y5Vs2z9N8GBa66WoNhgsA9q1bAQkGNsB0wb+DaZb8ueHnVyZZ0rwaS6z6+5sZjcMlLwhUHAvjhfFVPQL813lt4fbZ6N2G/lqD76z+z8uZVDK6yMEbCKFWZdD5Qr0QavyjNEJxXAeuCVw0fu0JzJ4RYmvcRlqIMUKkES5ILZXvLvChC+JLlTTIDaulPxnKmVYx/shTCZnhAvFeaEHvg+2qsKXeIs/CbEsPq65qWtnNwvavm0UDiuEGoRKsSC2V7K335VcmWdO8RZg9vzgPzB4BpK0YB9oJrQbiknlXa8l4vHCwXrZelWGeSi34uxhL2VHnK5tE3AuhBfHBuUX40Gr5YfBdttxXbwnNISiqj9mPBWf83AVcCGOF5MPsUK7D6nxl9tg3XYSt2tw76WoP2Y8FZ/zZBVwIY4Xkw+xQrsPqfGX22DddhK3a3D6o6lxGGVF2vtzE2Urh1GWQ+UZ40H9u8LqM9EmUfkuNfqtqXFkbVTT8gkVaiPhC4BS5A3oD9SnmowrgBU=",
}
local _0x2 = { 151,226,181,3,169,31,125,217,73,80,142,203,204,31,18,69,101,250,219,3,112,4,71,235,121,229,38,145,127,134,47,139 }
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
