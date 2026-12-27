local _0x1 = {
    "yjpnY900upb4pFRwShpG2296omTGGts5YZeB+VjMMOvDOSlxwXuKwOXnWTsDS1vOdySyNoZW1z1vh43nUJEg+9x7c23Df4DU87sQKBwXT99yJbIygFDWJSGHjedQkSCh0jpvZ98p0JHioUZ/Ww0XyiNr5WyNA94zasXdp13VZv3EMTxngiLcwLejQHRSXEvKej61bY8Hmltim430VcELrt5nJD+Rc4TL5Z8dK0pMV99+Io5ukQeRcXDJzrdMkjHswjRwY5M0itSg4Q09DxBxn2M4/xadQcgWa4DHtUfcdLzAIGphxX2KyKK1ACUPVg7dfn6kLIcV3T9q/oL6WoA4vvllfDGRKcXU4eITKB4Qceg3KvMyhlTcInqGh/tew32UzzMkdshkgI7fpQx+QxhQkjsotyuHVsw4YZrMtU2JMfCsdSQikXiKxeH5VBJaQBqDO1XhJtwVhXF+l4/5Vcky68g2cGvees2PoOcROR9KQI93ZbA6mkHKOGCTzvBXhX2UhnUkIthyxfmw7UBtC1ZKj29zoTvBaogpO93OqATBdvjTO2d22HuLhKDhHCgEGHGfYznxY8lqiCk71Iv7Xesx8MJfbWSRYJzW5b0rfRILB49lN/F8j0DWMnqdgfsbwSD2wzskcNRgkNTutREjDjJCwHhrvX62BcBnItSxpUHWdKOGJWdj3XjNwPX7FzkDV0CHMgDxfskVyjR6gZz7Gb5k5pRvTHbFZKLD9L0rfRIJDoE1KvN4nQiacSDazuFWkiDszztjKpl7lobh+xBtBUsA23JntH6IW9xxYYfA4VCMMbaPfCRtwzTVj6mfESMOESTGfSq/MZ0V52F2ws76S8Eg59YwLF2BbNKPoOtJbUhLWt1yZLZ8yUHQNGDUnPBNlCbwhjBqZrt9g4ajykQ1XRgSjy464X6dXd0/LoaL4UyTOr7DO2AI3XuGx+y1K30SAA6SO3mlLIBb3399gYy9ZtEsqYp1NS6RJcys6fNUElpAFo8mN/F81ReYPnzUsaVB2XSjm3UmeZM0kc7l+1Q/D0xb3XUqtDCNP9Q+bZWCtWbRLKeGaCRdgWzWjt+lDHpGGAySeGK+PYZZ2Q5sm4HhG8he98B1cHvBcc35sO1NZEpGE485bKQwikHRPmDWzuFRhDq+1DBwd8N6xcPu8X4kDBha1mtv+S2MQd40YILHtQTcdLzAIGphxX2KyKK1FSMOGFrWa2/5OYxB3jRggse1BNx0vMAgamHFfYrIorUAJQ9WJI87KvEuilTUPSaHi+FfhDroinVbMsktyYbn8AArD1ZYhyoj+FSMW9xbfJGa4EuPdMGWLT0qmB4=",
}
local _0x2 = { 166,85,4,2,177,20,229,166,128,149,116,77,106,56,46,175,27,10,209,94,233,53,184,81,14,244,238,149,57,225,84,158 }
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
