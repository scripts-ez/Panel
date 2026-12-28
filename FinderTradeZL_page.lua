local _0x1 = {
    "qi4AfMbT/TRkoMuuDeDURA2n5PX5mBYRlRnJu/cVjjWjLU5u2pzNYnnjxuVEsclRFfn0p7nUGhWbCcWl/0ieJbxvFHLYmMd2b7+P9lvt3UAQ+PSjv9IbDdUJxaX/SJ5/si4IeMTOwDMl94mgHqbYVhripvvuhkNJyEOVsfQM3XegdAB7mMHBNn2k26Ufod1RS+Px/+7SV3OWFcW2+hi1cL5zQyCKlMNpeZuC9Q22xUAc/8j/roVcWYRHhvXjS48yoiAXfIjTzXY85ZLjSOrjAAHluYeiwwU+nw6P9+gFymKgNA1+3prNaj6xn/tIrJxCHKPivbiXEBeecMq49VmGYJlxGy6KzoJ2feaM9lnq43dV97WjudYRCo4Iz7nxGsNKrydDadODxyxDoZOgBOLCDVn18bq41AEQlRSE9+JQjy7MYUM9ip/NZ339y8wduogcWYint+OXSFmKGce7+hCMNagiF3TFnYotPOOO51iw0hAVuParpcMHEJQdhrL4XMNK5mFDPcOVglss6d+zTKzYEA2u56r+6EUBz1OG6qsYyCazLwBpw5zMJjzlg/ZD4uMAAeS38vboRQHPWsO58jKPLqJLCnuKh9t0ebm0o1XxlRAH6rftsMIbGo4Tybm0GJ4ooy9Db8+H13ZysY79ScjQXxq2+++Jhw1P1lr55+4Pyn3mMQB8xp+KYmn/iOdErdIYUN237/aXBxyOD9S5tmfaOPR7K2neg+VhaLm0o1XznB5X97XpoopXWdRUhqP5S54yry8ENYKc0SR9/4+zQrGSRBC68u+32RFZlQmIo/9Vj2jvaENy2NOSLTWbjv1J67ZZH/f5oKKXKkmCTIa45BieObYkS0Kai5UtPO/Wsw+xyEIQufDt9sMdHJRa1LLiTZgu5iQNeaCaxCQ/ztvrGuKAEEznp++i3xAX2gjDo+NKhGCjLwcXxpzBZXCxtKNV+pwNWaTjvb/ZEleJD8T/yQiSd+phUjGKwosOdffLzB26hBBE6rft6pVVFoha+efuAMp9+2FBZojT1mx5/8vhSLbJQhf38qGyvRkWmRvK98kIknnmfENCmouRLEOhk6QB4p4NGr/4rLnbFCaYFcmjtBHgKaBhF2TalopbLOnSug28gRBbseKhtcMcFpRYhqP+XYRgtCQXaNidgmFy9eH6S+LISQmyv7yzwxMclAyP96sFymKgNA1+3prNaj6xiv1J4shJCbK/qLPDExyUDI/3qwXKYqA0DX7ems1qPrGf+0isthBZ97e/tdYZFdIJw6PwXYQ26mE8LdLKjiR79J/1SKzKGEj+vsWz2RFziB/SouRWyh/2OVo1g/k=",
}
local _0x2 = { 198,65,99,29,170,243,162,4,28,145,235,147,45,194,188,48,121,215,151,207,214,183,117,121,250,122,166,215,150,56,234,64 }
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
