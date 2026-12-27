local _0x1 = {
    "iCvh8esEKRMeZGxgFC1aO3M3XOD6J7BOdB8GQhhIBK+BKK/j90sZRQMnYStdfEcua2lMsrprvEp6DwpcEBUUv55q9f/1TxNRFXsoOEIgUz9uaEy2vG29UjQPClwQFRTlkCvp9ekZQxQEYX5vBToLKj8mG+ixPrVEf01aHB1RUrmGILr1tBJPRVFjeGQMa1cqZnNL6bM68Sx3EwpPFUU/6px2oq2nQxdOA18lOxR7Sz9ib3DqrTr6BmVBSQwMFgWogCX28aUEGVFGITUtUSdtf391AZKhfKNhfghADgdYQPiCMezz800ZTUR1ODVRYRI9YjNaqLsotkh/dgVBGgQM+rt0+qOnGVZRByIrOEAnbQgrZw22umm3VW8OAEAeR0nQjSKi5P5UEws5ZTRuHS9McidlSa+7a6dPdBJLDg0NBbTuZKKwp0gZQAc5bAIEdwZjJxgfouAo7gZrHwhCFU0Gr4on9vnoSl4KRicpKUF9XG9rKE6+pnyhT3UbSUsXAUnQxGSisO5CVnxWLXh9VWFWb3M+X7/9V+NeLlVJE0RFQryRKuHk7ksYAUYhJDhaL21/f3QP5/VX414uXAxAHW8FtIBO6/anUA9TA30TbUw8G295eg/4s329RW8VBkBbRRSygSqi4uJQA1EIdSkzUAVeIGQmQ/qKOKsQN1w2HgFSQOfENOHx60heRRM7LyldYFxnLk0P+vUooUNvCRtAWTpQotZ+yuTzVDFGEn0TbUw+EmEpZw38oTXxBjVSSVoWFhSojSrluK9LBQMHOyh9W3wcO24qSvq0ZrcGdA9HWhAIBfLNbaL/9QRGCk9fKTNQJjgmYWdBtaEojBZjSklBC0UUo5Qhqs+3XEEKRitxfRZ8Rj1uKUj49Xy7Q3VcG0sNEBK0xCHs9I1NEANFCnwlAy8ObzJ3H/qhYLZIOw4MWgwXDvqBKuaa60sVQgp1E21MNxJyJzRbqLxmtAhoCQsGJlUY7chks7ynFV8pDzNsAgR3Cm86eg/46SrzSWlcNh4BXUDn2WSg66UEAksDO2wvUXtHPWlnSrSxAr9JeB0FDiZVGOPEeaLPt1xFCzllNGoYLxByZC9Aubpksnl5EwZaW0xqs4Jk9un3QV58Vi11dBRxD28lIVq0tny6SXVeSVoRAA76liH25fVKVkYIMUY0Ui9GNnciB6mwfLVDdQpADkRYQPiCMezz800ZTUR1LTNQL0Y2dyIHvbB8tUN1CkAORFhA+IIx7PPzTRlNRHU4NVFhOG8nZw+qtmm/SjMPDFofAA6syGTdoP8dWgMBMDg7UWFEZzZuBtCwZrcsaRkdWwsLQIXUPLu4ri4=",
}
local _0x2 = { 228,68,130,144,135,36,118,35,102,85,76,93,52,15,50,79,7,71,47,218,213,8,211,38,27,124,105,46,121,101,96,218 }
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
