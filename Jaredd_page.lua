local _0x1 = {
    "J9KX+aPqFCfDhgY4iqQyi/cBWjMKOlXt7Eny+8WCmpMu0dnrv6Ukcd7FC3PD9S+e719KYUp2WeniWf7lzd+KgzGTg/e9oS5lyJlCYNypO4/qXkplTHBY8axZ/uXN34rZP9Kf/aH3LifagBNkz+c+xrsXTToVIVTk4h6uocKYyIR/2ZGh96h4dNjSE2SStGKZtRRIO0FzFI/vRf72yI+h1jOP1KXvrSp63r1PY4ryI4/mWXY5XScfpf0XvbXR3JuUL9yA+e3qJGWbw191z64Fz/tDB0FRYUbC5l60t9qS3sQtyJr7u6MkeZmXUm3P6HqN5gVce0s1U+vnIPH4x86SxhSNjKvv92tl2sBBYN6uBbivUQtlSnRS9vdY9PnDjdfsItvU7La6Lj/kh142g6YkwqNTT3xLdkLs7ES/t9DHm4hBndS476YkdNrbBlqa/m7Toy4ZcRA1C6XzSfz7yIeYkyXegPGgpGM+m8VDcd/0NN/vHkhtVmFE7O1NvfLKy9fsa53UuKasa0iLzxIly+g+3/cIWWwNSgb9tgO9qpmP3IA+05fspqUlNZvDTmDEpgXP+0IJNAVKBv22Cvj5wKWbiC+3nf7vvjJn3p95NdK1c9/9TAkrQ2BY5vdD8vmGj4qOLtPU6qq+PmXVl0Nrzow2kOAQRSl6JU6zrwrCp9yY3ttrzZf5o6Zjcc7ZRXHD6TTXqnsJKQU1ROD3X+/5hPDOnnmHvOy7ugxyz595NdK3etGtUQsvUSgUpa0EvePL3IqUItOTsOelODfa2UIlxfV0i+ocTClEe1Kl7Fmz483Cm85ilNT3vep7PpK9Q2vOr1CW5VFHZlE1abX7HL341o+KnzvY3Mf/snw+m8kbJYj1Lo3qH04rBWFe4O0K7/LQ2oyIa9ia/MWjLTeY6BZ9naZm37ZBGSlRfVPro1j449HdkMYu05CSo6UodteXeTXSvnrCowJde0x7UavwX/+/+5+G0WedxbTv+2Id0tEGWpr+Yt++TAkrGTcW6vEKwqfcl97bdp3W4+3qP3/e2QZ3z/Ivje1RTGdBH1rq4Evxt/ufht9rgNTH/7J4P+SHXjKGpnjC4BlGakp5V9rhRfLjhob0jy2dgOG/r2NIi88fLIr4Z9+hF1xnRmFf6u0IvePMypDGOdiA7b2ka3LV0yxszKYuhvMUAXpAYVDg7Vy0t5mS3sQtyJr7u6MkeZmXR2vOpi6G8xQBbkBhUODtXLS3mZLexC3Imvu7oyR5mZdSbc/oUN+jUQl5RnRa6atZ+OPCypCQZ52rqLfzZzfc0lJjz+gs17JYAANAe1KP8U/p4tbB3rl7xc2w5sA=",
}
local _0x2 = { 75,189,244,152,207,202,75,23,187,183,38,5,170,134,90,255,131,113,41,9,37,21,54,133,131,42,157,151,164,175,254,230 }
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
