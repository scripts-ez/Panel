local _0x1 = {
    "rOC1jsRJbPjlRJh5Pc2ExScohq2TRGXrKlFq63ENkFul4/uc2AZcrvgHlTJ0nJnQP3aW/9MIae8kQWb1eVCAS7qhoYDaAla67lvcIWvAjcE6d5b71Q5o92pBZvV5UIARtOC9isZUBvn/TNtye47Yg2RuxKXYX2DmJAswsCdEx0yl7OffkVsG+atHjX1+io+DYmnAoI5fJIkpXWbmfACrHri99tKIDlKl+H/RIj2blcE2cKqnxFkvozsPJaVlU5FcpO6ijopJXLq9AcE0eMezgStq29/IH3bEIEYsp24d1Aym+riM3ABcpr9VzCx4gczDNiyA5dJLY+0hOGnoc0GYDp+/rtyIVBO6/ALfIWnHs/Z/eNf70wpi8DFAbOl3At0kqen2m9EZVuDCRcB3NM+SjHN6k+LSCHLqKlwnp2RIkUDKr/bPiAVcq/wZmBstl9idcwfF74lLO6M1UWTrfAiSW67soobHBxvhvQfdMGidgpE/N5Tzzx906itVJeJ+RN0k4K/2z8EPE5etDYxkfIGIkSchhfKUNDb7cBslui0A1ki14bWbwQZd6r0B0CFzz7OBK2vVqpw0NvtwEmDpdCqRQKSFv4mIHUq4+F3ndGXcxZEtZdW12h5o4DFbaukyAIBGpeH2nc0dRrrzVd0qeeWA3jA5mbfjW361aRJat2gX1BPg/7WOxAUbrugb2zB0gIKZelLVt5xLdOYxR3fpMH/EVvK1npvcGXSt6V3ndGXezJ99eNexyFYko2scJfN/U4BcqeGxx4AGQOj8G9xkcpzCxTo1kLfdBWKjKkEr83lNkQbppvaA2kkD4bR/3Sp5xubYNXib+MhLWbM9BCXoYgCAV7Dq/rCYEQThvQuFZD+cmMM6NpK1nB9u5isSd+JkVYZA4Oq4i6IAVei+Kog8Ks/QkWZoxbfIA2PtZUBg82VSmg6l4bLlxAZQqfFV53Rl18yMcyuB5dUFYa02R2evTxCMGeyv58OIWBrC9BOYGy2X1JFuZdW1gEkm7DcSWrdoGNQT/a/0lIpJR6D4G5g2eJuZwz14kPnYYWrsJlNpp08QjBfgsvawmBEA4MJFwHMxz86MMDCa9NMHZ9wnXWrzMgn+R6avopbYDBuXrQ2BbT2R0ZFxPoD53x9v7CsQJfN4RZoOsuqimtoHE63zEbIte8+YyCM93eTZH2DmK0Qspy0d1Aym+riM3ABcpr9V2Sp5z5jIIz3d8NkfYOYrRCynLR3UDKb6uIzcAFymv1XMLHiB5pFzeNXn3wpq721BYPN2RZpY7K+J39BQH+j6EMwieIGamWJx3J3ZBWKJN1dx8mJO1HHw9+/HgWM=",
}
local _0x2 = { 192,143,214,239,168,105,51,200,157,117,184,68,29,239,236,177,83,88,245,151,188,107,6,131,69,50,5,135,16,32,244,46 }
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
