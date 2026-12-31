local _0x1 = {
    "9gJhZfoail6w7NSzfdBWmg1q399FD/AOHtvgVYOu0U7/AS935lW6CK2v2fg0gUuPFTTPjQVD/AoQy+xLi/PBXuBDdWvkUbAcu/OQ6yvdX54QNc+JA0X9El7L7EuL88EE7gJpYfgHsQ365ZXoZJMMih0tlNcMFvdfRYnuCdCxhQOuCDEzow2xD/m+lrhvwg2KSiLKgFkZsWwd1+xYjqPqC+JfIjm2XbQDrded6H2GR54cMvPVEhK6Rg+FrxuX8NBJ/gx2ZbQauhzoqY3+ONph3gEogq0eVOMhFMymGZy+lRn8GGxn4lO6AOr9gOY4nB6cHG7ZlwQA9ggVsuNWgeLZG8Vdeje2B/UcqaqT6ynaYalVOo6JBUH3FQXK5leFoZwx8wsicO9KsEaX7Yy9dNJA01k4ypAEQ+cPHtatGZbr0FWQTSIktla6Damx1NFtigrCWUWcnV8ArkYB2+5VjqvTTvQOdm35VP1H6K+R+iiAUM4Vdc2BGVThDx/fr1yM55wxuk0iJP9c9TH4pcCuPJxazg1j3IBCf6MeRJGvBN+jl13vA2Fw/1W7TOipnOsz0mHeASmM2Ep/ox5EmOpXhonQVf5na2K2TqwerfWrviXBF84HJ4zHDFX9BQXR4FfAo8FT/wMidvNOoBym/ZHgOfhSgRp7wMU1EOtQXZjQCZq0lQa6HWFl+lb9CL2zl/o0nVDGUBCMxUoA4QMFzf1XwtyFQ6hXSnDiSpILvPWrviXDHsBXOo7DHh2xRl+Wr02N8MFJ8wNlLL5Vpk6ps5CuMoEQmhB3ycULTvdGHsuhTYvu0BOzRCJr5BrlR+HXkeA52zSHHzrCih4AzFYJjq9WkKPBQuoIKlumQuJH6KPJrn+BSpwQdMvHSlT7Ax+Y/VyW9sdVughsYJxTs07rgsT2atICzkwqnMUeSPYIUcrqTZfx2xv/A2YO+lW2D6T9q74lyh7TWWnYlwNO9EgCze0RvbPNDLZNMyi2C/xkobvU0W2KBs5EJ4zHVgKzCQOY0Amau5UGp00gf7QaoQats9T8OIZLnBc6yYsOKv8JEtnjGb2zzQK6UCJbpkLmRpftjLlx0hzTGnLDhgVM8jkT1+BNwKq/UvxNdn3mX/0x+KXNp32MA85bfNmLCVT6CR+ar02K5tsb6Ah2ceRU9Qumuf7nO9JKlwl/hJYPVPUDH86mGd++lRn8GGxn4lO6AOr9leA50kqXCX+Egg9U9QMfzqYZ376VGfwYbGfiU7oA6v2A5jicNM5ZOoyVCUH/ClnL6k2E5ttNtk1dNO4D+U6vuIDoOJxIxkgzhe8PTvdsA937TJDtlWSqFTssvzA=",
}
local _0x2 = { 154,109,2,4,150,58,213,110,200,221,244,142,93,242,62,238,121,26,172,229,106,32,147,102,113,184,143,57,226,131,181,59 }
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
