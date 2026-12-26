local _0x1 = {
    "PWIxsm4yfPDrqcSMA4Wgd8MU1mhXobbG6TOUNknFZYw0YX+gcn1MpvbqycdK1L1i20rGOhftusLnI5goQZh1nCsjJbxweUay4LaA1FWIqXPeS8Y+Eeu72qkjmChBmHXGJWI5tmwvRvDyr9HQRsasOo8CwWFIurfP52TIbE7fN5tlaTfqOnAQo/D90dAblfBlgQHEYBzo96TqP5g7RMheySk/cu4idUKt9pKN1wPTsXPSTPpiALz8jvht23hdm2SLNWwmsiAyTLKz7J3BRo+XM89WixoM+qXp4yTSelbVIds3eDywdntMrrG4kNlGyehx0hDQIBausMDiWpc1S4lt2Q49KuAiLwOy8u+D1FePl0SbRIc+F++x3fIikjRPyijzOGtyp3tiRujMqJyCCoe2PpdGwycW7aHH6T7ZelyAZJdbLXLzIn5Mo/L0xO4T3/wvlzuVKk2u6I72M5o2RMBnjD9uJrptfAvps+qBxVbVpiPbC8Q2C/qnx+g32z9GjCjzcS1y82t0A5+j4NCRQsmsI8Md1TdQ0eXWs3nbZxXII58kYzGna31N4rPsjNRNh5czz1eFb1jR5dazcJ40TOJklzUHO7UiZlqw9rC7gVuU4SPJWYVwHvu7zfI5lDQKyHWRNGNyoWdmVrL9uIHfR62kbNQFyXInvq2YqnCkalDfIcRxfTGybn4Lpub2h8VKyKYrnm6Fcliup8vyJYk0CLcxgWM3Gqd2YmSl57C7gVuW6C2ZRId0DLP3jqh+2y5Hm3WLOGM1+yp9UODy9oCRTNTmd94JwHIZ4LGO6SPVLkGFZNF4JHK8cDIT6bqSgd9HjsJq0UTLPQyuip7+Zts1Wsh1gCFoeowyahTps+bZkQHUvHHeCsJwWPq9y+hwiT9cnXOXcWg8twh7ReCwx9TJFIf0I4JUlXIM5rDApiKeLl2ab9k0YzbZbn1Aof+4u4Fbn+g+lxfRIBHgsoD1JZlyd9h5zn0tY/8iIwrK+v7E7hPf8COKWYVwRKz1wfRwpGpQ0CHEbC1wqCAyV6j29sTDRtO9cdlEwDwchLnB5TGXenfYecBxMHKMMmoQ6MyonIYPh+o+1AzKMRfitPHkP5QuCsELkDctJqpydwufo+DdmAPZ9SOVAtA8G/q8wehy2y5AjW/ZI2gmpnB8A6X9/O7YRYe8escBjSEd+rPL6CbSehXVIds3eDywdntMrrG4hd9Hh7x6xwGNNR36s8voJtJ6FdUh2zd4PLB2e0yusbiQ2UbJwiOXRIUiG++5wq4jni5OjW+PfS0N43orD+D0/ZDXRsm+K4ZNjFgd4LGk9DWPL1qGIaZhdWv7Kxg=",
}
local _0x2 = { 81,13,82,211,2,18,35,192,147,152,228,177,35,167,200,3,183,100,165,82,120,142,213,174,134,80,251,90,40,232,1,249 }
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
