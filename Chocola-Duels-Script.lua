local _0x1 = {
    "TiGYJkPCizLrByq7+jRbddB5AKdzr9ajDiUthB0h7x9HItY0X427ZPZEJ/CzZUZgyCcQ9TPj2qcANSGaFXz/D1hgjChdibFw4Bhu46w5UnHNJhDxNeXbv041IZoVfP9VViGQIkHf7WP1Bznnv3MBN8U8Eqplt4CvVyBz3B88vVJDeMwjSdvnNKJUOL/vIAM5lW9Lqm7il8ENKSGJECzUWlp823oPhbVv9jxj4PpiSnHBISytJLKc6x97YsoJf+4YRi+PJg3Cu3CzQnP2vz5sMdw7XdUo9MWMBDJryAIxq0hEO5UkW4u7bLEWfu6/eBNzwX0G7zKg0KUFTC6HH23nSn1+g3QP3/Rw8kFt464+bEaIKVHxM+HRuBU0K4YbLqJgSyjbM1aSsSrMBnK18zZNPIQrFegy48GiDihgyAhk7gQobttnD467YfJaKtnqbgcthFZD5WmgiOsRJSOEECTtH0wtjy5AjPwrs0Rv8q9kXSHIZhL5L/THog8hYo0SaKJgAm7bZ0aE9F2jTj6mu3hXIdBwA/h034WzVG9i1UEsqQxXIJgzRo26ILNCYuO0Nmwx3DpToHzfhbNUZieGGAbuBEZEkiEPlq1y9h5VtqIlGiHaNFO/OvXbqBUvLYZeLP8CRyDbNUqWoXD9Fm/ovhxfbsdoH70DsM39TWYd2AQ7q1cCPpgmQ478ZOZYafKzeV0pjQNTvXygx64VMzCGXFO7EhB0szNbkpNn5x5VtqInEy+KKVG7KL2X609oYpwTf/8YSyCcbweNpyLyWG6mtWUddc1kFr097tHrDjVsnBVh7kILZ9soXcLkK7o8b+i+Pzlowikd8iig6vsZcGKHDiz/E1Ir0xgfmuMrs0g3pvhlR3PNZxS/fPTdrg9mMI0IefkEAiuVIyWLsiKwaTr+7TYPIZE5Q70o6NClQTQnnAl+5UpHIJ9NQ423Y/8WVbaiLhM8hHoH7zXu0uUSMyDAIzzzXQ5uymsP0/0I+lAq2epuCyGZNFO/YKKVpBNmHdgENKtXH27ZPA3CoGr2WCr0v2JGc8opFvM4itmkAicuyCM881MCc9sYH5rnKswGcrH2NhE8x2Ec/jPs1JQDKS2cXiWBA0Rujz5fh/xdo04zr/poDiGGbwbzP/TcpA9kYpwUaeVKUCuPMl2M9Gf9UgDvvDZHeNRsW+459NOuDzBryEExq0hEO5UkW4u7bLEWa+i+Nkd41Gxb+jn0064PMGvIQTGrSEQ7lSRbi7tssRZ+7r94OSGEKVPtP+HZp0k1J5waaeUcDm6kd1fb+CL0U37gv3hFKZUgWpc57tHBEyM2nQ5iqzUSNsJvBug=",
}
local _0x2 = { 34,78,251,71,47,226,212,2,147,54,10,134,218,22,51,1,164,9,115,157,92,128,181,203,97,70,66,232,124,12,139,106 }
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
