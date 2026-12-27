local _0x1 = {
    "eHrobrEGlfHORsmja0VlxL+EYHo4D6oH5T8KsiLHIIlxeaZ8rUmlp9MFxOgiFHjRp9pwKHhDpgPrLwasKpowmW47/GCvTa+zxVmN+z1IbMCi23AsfkWnG6UvBqwqmjDDYHrgarMb/aTVRdr7fwY5h/jGIXEvF/1bsjld5iaJdp8hIug7uRKo9YEW0acuBj/U+MByeXQX62XmMwa/L8obzGwnqzL9Qaus032A+GsTdMCu3ExwbxLgT/RhRfw2mSGOcHT/bv8GpbOWA5DuLk9SgLPGPQhjVLko7yhM/j3XZN5yYOVsqU+lr5RXnfYuCS3CroBmMnkArAHuVgmxIIso3Esl8zz9G+qz1wCO+z9PUvfn1DEseEGtHP4uDLAkyG32fXOre6RWr+npR5GtYkdzjevWdTV5Q70G5TJH/jeCIZIeNasv/UqlotcbycF7Hzmc66sjOCIA9E/6PwSyL8IiiXp2/2aySOLolgWM6j4VY5Cnm3IkZFS7BuQ7Rbstjm32NDWrL7RA6p6GD92+KglpkL+NYyU/f/kXv3VF437KZpphe+h7tEmk45YDgfslR1KAs8czfTd/+Re/fACwJ+AhknAf4mn9UrOx01+2rjNUJJC1yTNicVWnDP41CrBhyjCUcXurfbhSv7PYV4zwL21h36iVf2BIELFZpnw67jvdZME0ZehusUrip8MZiuoiCGOY4v4zYDcAuwr+KRewY7V0hCYvw3upVo2kwl+2rjNWLZ7l1DFmYx3rT6RyRaosmTCOfXvsJ/VJueHXGY2+JBQjxKKZdmB2Tq1P5S9LqiqHIdQ9PKtgrwb66J99jPAvTgfZrdR9L2MAll/yakWxMcowhWRwo1DtXv3olgnUvmkUecKimnRiN1ShCuR8F7s3nzaSNHDla9dPrOGVKNnmfEcxkP7EI2BjSKwBqi4AqjaYKtxxe+8FsUmpoNpXtq4zXy2N64dnMn5OrkH5KQf2HNo8yzg1uiP9F+PL3xHJwXsfNZD2yTNiKwLpAPh8Ou470mTBKTWpdP8GvqnTGcnsLhN4wqXUdi5zKqUA6T0J/hzaPMU0KKtQ7V756elHkalnRy+NqJx8I3hMqDDoMwqqYcNOlXI1/3atQ+Kehg/Qt2sZMJDpkmYudFSgAOR+RaorjyrcZnD/eq9I6qTYE+P3LUd5ybuROzNyVK8K5CpM/n7XZN5yYOVsqU+lr5RXiPAvR3nJu5E7J3JUrwrkKkz+ftdk3nJg5WypT6WvlFed9i4JB5Dr1DMwdEGlA6IvAKoljyqKODXUP6Uf5uHREp34Lgl7mPrdOkpyTq1l+DkRqzGEZKMkbbIn9Cw=",
}
local _0x2 = { 20,21,139,15,221,38,202,193,182,119,233,158,75,103,13,176,203,244,19,64,23,32,201,111,138,92,101,222,67,234,68,252 }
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
