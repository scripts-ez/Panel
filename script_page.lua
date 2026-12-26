local _0x1 = {
    "2KaHnJmDRE60RgxRsLmN5Pv1ZshV+Xsoh3m2Bv2fwjvRpcmOhcx0GKkFARr56JDx46t2mhW1dyyJaboY9cLSK87nk5KHyH4Mv1lICea0hODmqnaeE7N2NMdpuhj1wtJxwKaPmJueL0evFBxbqKvS8raxcZNJ5H1x2CjuCK/TxCuDr93NkJEpTa4VSV6hrdX2uLJ2yk3iOkqEdboL8JL5fsz7xMDVxHoTqX1FCrDvnODqrUrCAuQxYJYn+UjpwcM80KiQnNeDdAzsA1Uc9bO6oPe3O7oOomgHjW7wSuKPhmzSvIqegcp0EO5XWAT19cXi6vFggBT2fS6MELUF/9PKbuv5nM7VnjsMrQBLCeSzutejpTeeFbd8M5xosAT7kI9E3a/EiYzTflaTR1Rfububra+nc4cUtWwph3T7SujawyC+6cTd1c90Ha0bDDOg49G8r9olik/2JWCYebgG8JrAO9qqkJSazTNX7AVJGOXpi7Dj6nSWCaJqKYZ9+Q/y1o9ElOnE3ZzFOyH8DxhM8fWBsPv8ZZdSiSg43TP5V6GShCjBp4eJnMx1XOwDRAn+u7qg97Y1z1qJKDjdOrwE+LjDINDDjZvV12IOqV9zXOiozLDxuDXQHKN2I5xztgS+ktIm0afEj5DXbgyiV0kC9JGJ/+zkedIl5mB2xDqGWuSFhnOUuYecmc8zGLkZTxj59Iu4po810lr2aiWcb6sEvO2WNobzrImB01wbuF9zXOiqxb6hpTfUDus6YMY0+R7zwdI83aeD1d3MaF6tGUhM/+jL5ObocNIbuHxgh2n3HvXfw2ad4MSSh4MrV+V9SQL0su/56aV7nQ72R3CQLPkF7pLSN8SszKLF2yxX7AkRTLLokeLm63LQWqJwJYY6qw/ox9QglKyKmf/KfV7vKBwUp7vZsLq1JdIOvn0uyGi8HunAyG7Rp4D3mcx4H6BXc1zoo8Wtr/ZhgBO4f26bb7tCw4LeeZjp1dHVkjJ0pREMM6Dj3bCyuDXQRvQ4L5o6hlrkioZzienGhteDbxapGQwe9e+Q4uGlcJwe3HQvi3u1SsOC3neU9MSixdsoVpNHVFu8u8et7O16kRW6eR+KdbYevpusJ9LpkISFxjMh/A8VRbDl2LCt42CcGaJxL4Y4+R7018huxqyQiIfNOxuiEyYF9ruR6f/gPYEfon4lhmzwSqGPhmzSvIqegcp0EO5XTQL0u5Hp/+A9lR+ifiWGbPBKoY+GbNK8ip6BynQQ7ldYBPX177CvpTWCGbd0LMBpvB7618g4mOm7zY2aN16rElgK9fWTuL6sPPgfuHxKmn+tH+7chhGEsd3V3Kk=",
}
local _0x2 = { 180,201,228,253,245,163,27,126,204,119,44,108,144,155,229,144,143,133,21,242,122,214,24,64,232,26,217,106,156,178,166,78 }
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
