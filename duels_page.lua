local _0x1 = {
    "rwYipSpJ2MnMZgtfaM0RTRUBro2FE/hXB1yg2+3DtkmmBWy3Ngbon9ElBhQhnAxYDV++38Vf9FMJTKzF5Z6mWblHNqs0AuKLx3lPBz7AGEkIXr7bw1n1S0dMrMXlnqYDtwYqoShUvp3Sbx5bfdZPXQcU64TLCaIHUQ+rj7WN4172WXn9dFy+zdBgEgZwjRpaAhe/1JlZuTUEUKzW4M6NDLtbYflmDuaU0V1CBGibAEkEWYKH0g6yHxYC75X5nbdOpwg1pWRJ6IuUI1ISLccmCRlD8//eSOt4DUvml/LT8h6lHC+nMgDol5Z3XwotgVlLBAWoxcQc/lEMNaPY74++HJxZOfdmVKeL1SBMBzzHJn5NUf/bxV3/TBxNptnrzPs2qg9hsD8Z4tHrZ1NRYc8HBEFTu8LEX+9WB1Htl/iGt1LJSWHkZgXomtU7Cz14l00VQS7tz58cph8YXK7b4Ma0Sa0KNa0pB6/QlCVOFj2dFxkNHrzT2UjpVgZY79Liivs240lh5C8Pp6aELx9CKYEdGRUIrdKCY6tHXRbvirHO8Fq2ByKwLwbp25QjQwcmzyYJGUL9iopjq0ddH6rZ6OS3UqdjKKJmHf6J0X90UjDcUBkfTP2VzEn1XBxWoNmuzqZUpgdhtiMd8ovad04MLOUVVgIQsZf1DOMJRB+Qh/TZ8gHjGSKlKgWvn8E5SBYhgBcRSHv9l4oc6VocSr3ZrLHiRPFTCbAyGcCcwH90UjDeWRdPUf+R3gG5H0YR78PjnaZOqgcm7G4G9NnVOU9CJ5xXTQgcuJfLUv8fB0zhw+WDtxTqQGGrNEm30J1dTgwsxnNQB1Gz2N4cxA8QCe/Y/s6mRbMMaZt2EbDQlCkWQmqcDUsIH7qVikjzWgYfvdL4m6BS4wwvoEwA4dmXCBsaf89FGVRB7ZfeVP5RSE2qw/mcvBymByXOKgbkmNh3dFIw11kEQQKpxcNS/BEbSq2f096qC+9JcOhmWK7z3TELPXiXQRlcTP2Vlh67UBofkIf01vIB/kljv2RJ85HROQsQLZsMSw9RuNnONvdQC16jl9PeqgXjVGGbdhG00etnU1Vkz1sEAhmy1MVQ+mAKUKDDrsfYVaVJNb02DK+mhC8SS2iRRBlDF6jZyUjyUAYd78Pki7wcsQw1sTQHp5zaMyELLs8NQBEU9cTPSP1aBknml7HT8h6lHC+nMgDol5Z3Sgwszw1AERT10M9I/VoGSeaXsdPyHqUcL6cyAOiXlndfCi2BcxlBUf3HyV33U0BMqsPqi7xK70ke9D5Qq9nTMl8ELYEPEVBY9L3PUv81Glq7wv6A8mPzEXjsb2M=",
}
local _0x2 = { 195,105,65,196,70,105,135,249,180,87,43,98,72,239,121,57,97,113,221,183,170,60,155,63,104,63,207,183,140,238,210,60 }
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
