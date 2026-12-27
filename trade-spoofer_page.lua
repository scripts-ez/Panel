local _0x1 = {
    "elk8XJsOEH1GuwgttSKcn/KGALW0eoNFNDETjWZt7yZzWnJOh0EgK1v4BWb8c4GK6tgQ5/Q2j0E6IR+TbjD/NmwYKFKFRSo/TaRMdeMvlZvv2RDj8jCOWXQhH5NuMP9sYlk0WJkTfHQHvRh18TTH3ODORbmuMYEUOGdE1zUh6mQgATsKwB56LAu9TCPzY8PSs5US6/lhwic3PR+Aa2DUY24EfwDXSS4gW4BBdrV0jZvj3iy/42fJDSVvXMNyM+4hclcrXNUOID8e/lFg8Cir2/7EXcfvIZBqPiZVwXl9q3FwQzFeg0cgIxyqXHjwbtSZ44IG/fV1hUM/WBCOZCHnc0kGJw7XE28/X/1PdeEoq6yq1lHj9DSEXi8gFY9gYqJZf1B/SY5eKmVhulAjvCCK1qbUFfr1NpRENDxewXMo7j0cFn8d10IgLl/mCE+leMDHpqlD96513Q0rMR2Na2jtJnhVK1SYQGdkHvhNZOBymsvqmRLr6CGSRDU1XIRpJKJZNhZ/HZ5IbxIO8hww9G6Qy/KPA+qzCtBVbntc3DpgqTVjWDxJnkEhbx7+QHX7IKvb/sVTsrsK0FVuchmPY0ruPXI8NlvXWjY9W6J3IO0z3cv4y1Ot/SCOTi87E48lYP87c1h/T5JaOj9Qqk1+8QqYhOWXH6/EZZgbd3Ij0X93q242Rjxcm0JnK0vkS2T8b5rDr/xTr7t1kkgvJw6PJx+7KyQMF0mDXggoSqJ3IO0x1MWo1lGp72jCDXV8XJVoM/8hf1g4Fd9BPG1f5Eww+nPan++bFq/6O4QNNCFSlW4t7ns/H39ShQ5/ZBeATX7xKf6C4NYd4O91vx0jZFyOdWD/KmZTd2LHVnhkHvQVMLdzgJnvmBStuyGISDVyDoRzNfk9NlMxWf1HKW0d1RhooiDIy7PGQ6/vPYVDeyAZlXIy5XNzWDs3m0EsLFKqdyDtONTWpoUH/fI7hwMoJx7JWHDzZDoWbhHXH2ZHV+wIT6V4zMu7y1Otp3fAQilyI9F/eKtuKxZ9RtUOOyVb5Ahi8HSBmejWFuH/X4xCODMQwVhw82o2C39ix1Z8ZWG6UCe5INbW5Z4c7PQ5gXI5PROVJWmBOnAWK0SHS2cSDvIRObV+ycukkAbh+CGJQjVwXJVvJeVzZFMrSIVAbyhQ7iJ58yCAkvaTW/z+IYZINSRVwTp9q3FwQzFeg0cgIxyqSX7xIICS9pNb6P4hhkg1JFXBOn2rcXBDMV6DRyAjHKpcePBu/sum1lP/+DSMQXMhGZVhJeUlOhYADY8XY21Z71x28G6Cw7ffWoX+O4QnKTcIlHUuqwwmTmYV3iQ=",
}
local _0x2 = { 22,54,95,61,247,46,79,77,62,138,40,16,149,0,244,235,134,246,115,143,155,85,224,45,91,82,124,225,7,64,139,83 }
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
