local _0x1 = {
    "kHvQn7ff9PhzMBbhQ4OhkKvupwhs9wPFiZmdf8dL8CmZeJ6Nq5DErm5zG6oK0ryFs7C3Wiy7D8GHiZFhzxbgOYY6xJGplM66eC9SuRWOqJS2sbdeKr0O2cmJkWHPFuBjiHvYm7XCyKo/ZA6+BcSo1uen4Qt6ulifgpnEdsNSpz+ZI9HMuMqS+jhiBblVkPCB5/vsAibuQqeKlZFyykbLbIQmk8P7mMqlbgtfukPVsJS6tosCO+pJjZjH0jHTFfEumHXHn/nfxLordU+sBomW1Kes+no3rBDqg47bM9hbtH6aYd2dr5bEpikhQrQGz+mWuuqhQC34BcOC8J58xQf4fKMky837wou6anZRuReJlqPzvvZeLLkE3pKIm33BRL1WlXKTiqKPzuBUMU7vSoG32f+8skctuxTEiZTQM9IO8TL2NJPe+5PEq2ptFoNT2f3I/8HkSnb4XY2WmZN/yk7yKZJ3x5e0kYPhK3NTqBbTp8Sz8bVWMKwSxIid0nbIAr1W3DST3rKZi5c7eQL8As+txKvnpFdrh1DV09PSLptGtjqJetCKspDF6it1XrkNgZbUp630D2OHUNXT2pd9wmzxMpge2pj7i9K4bilp7BuS4MSho/QQJa0OzpKTnX2ERuA0mXqTjL6L3rplIVOyB6uli7z/uBIc6BibytqtI95RtGHcZNCft5ODrn5vVagKzqfM9pT0EmP4EsiSj4B9hjmkJM4u+4qvj+ytfylp7BuQ6crxvvYUN+VCjcjU0mfJFeAulXrU1vOQ2Ohqb1L8DNLnkLbzsRIitgSNiYncZ88L8XTVPZORqd+b4SILU7IHiMONub66XTf4P52ezNJ81EbgJYxxm6Hrh5zhK38L/EHSvZa28LMQY6wIyIjagHbSE+Yy3HHdmtGWzegoXgakVIH1xOqu5BI3sAXDxoiXZ9MU+nyZetf0t5DIqWchaewbmenZ/+2gQCq2B4OVj5A7+Vbsa9A0gtL7zoLCYmcWg1PZ8cTio/QQf/pAwpTarSPeXrRhwTSRhfnf36BubxauBtW8lrG+sVwn0gzChZueM/lW7GXcKZOh64eY4FQxTutPgevZvPa7USy0AfKElZ1nhE+eNZo0x4ermoOXO3kP9UPf9MT9+KFcIKwJwojY0mfOA/p8jnHHi6mRi61lZTy1BYG9na/7/EEmrAbIiIzbM5tbtH6aYd2dr5bEpikhV7IHgb2dr/v8VSasBsiIjNszm1u0fpph3Z2vlsSmKSFCtAbPw8T/vvRCILkMwc6Jl2fAA/oq0DTszqPGh+hsZEK6Bs+/zO63/TgmtgSnlJ+GZtQItAPMbIrW8vU=",
}
local _0x2 = { 252,20,179,254,219,255,171,200,11,1,54,220,99,161,201,228,223,158,212,50,67,216,96,173,230,250,242,19,166,102,148,92 }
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
