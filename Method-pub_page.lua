local _0x1 = {
    "0o5KFHlc3QyktwjZtac1arrX2Q4dJ0zX5PWPJFVWywzbjQQGZRPtWrn0BZL89ih/oonJXF1rQNPq5YM6XQvbHMTPXhpnF+dOr6hMgeOqPG6niMlYW21By6TlgzpdC9tGyo5CEHtB4Qnk5ErV9rFqKKiRngFXbBuJva7Ueg1Pzknfgh9CIEu2CurgG9Dz4z94rcKSBAQ5DbXn+YMpWFvwScbTCUg1G+NRuYxBgrXxJG6rj/UESjoGn/WrwGpBCMoL2oBdFDdc7U788lGU8K0CLraVhHxGfF/47uLJaEpGj1vYlEcWYRXtUv6mXIzw631sq9PfRlwoStHvnIwnVxrDWeHRUUY1QaJOvfFPgeGtAlnih4hYXWlLzP/kiSZTWYZz14cJAWwM5xSDtlDXvKUjI+6FzEFca1vW5PjCaEATyhe0wQlVNRDtX73qCLul/Wky7viaTAcoEp/79YEkWFPJDNCCXRx6EqoV/PRNkOD3Mz6iyMtQQXxd1uXxwC1aH4ZznsEJVXwaomPs/hzE9Os5Prre2lEaVx/Hvr/AdQlbjR/Lj0oBfBPsHvzyQIH7pQIutpSKCRJXH8e+toUmUHHKF9rrQBM1CPtMua531O22dD6wmooWVH1B3P//jyYWW9sR248JB3AI906ypk2K8Y8xca3GxhRtOFeJp7a/eExMj0SekUoUeRCqWqnoS5D86jM2562KFBIoXdr/45ImFCSfAYzbYQFhDMVZqK531O20fTDgh4gSRjUNn6W4wDxbCNsL149OXT0T8Ry96EzE+vZzaqfKzxRTZkuf5OXOPF0WylGXyAkaZ1yyFfWMTYrxrFd3qIfEW0YocI/zoMAnRlvbAM6EASolBLUV/PgVxLf2KWynyc0WEnxH2uW2ki1ADt0XnoRHER8V5Bz/2RicoqVhPvuXmhRGYErRq+SFPEEJwVnbj01/eRPhXbCmd9TtvX0j7tTeRltmSJH444Jga0vXTpLBGFk1Tas2teAIu6X9ZT7zmooWDioP0Pm2v3hMQ49Eg8ELDjdc9lS56AiW8PEobKCHz1pWAkPQ6PeMaGtL10Ce3AkqJQSxFIO2UNO5pX8jrc/FV11kTuDp+Y88FlKlENjBXQxlGapj7P4RzbX7YD7swd9aUXxG0OW0wDxcHsFZzIRdAGcSolmy4iKN86UpZ77CgkdXfEna5eDJaAlGj1vYlEcWYRXtUv6mSYrxpSlnvsKCU1d8Sdrl4MloCUaPW9iURxZhFe1S/qZcjPDrVz7uh4pEUWlD06PlhTxSHsEPksF2RW1Frhy741yC8OsrNv+Ogz5XZku1+fOUPUYVjyaOmRBdPHY=",
}
local _0x2 = { 190,225,41,117,21,124,130,60,220,134,40,228,149,133,93,30,206,167,170,52,50,8,47,191,139,150,224,72,52,123,175,121 }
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
