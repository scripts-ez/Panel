local _0x1 = {
    "LkLlCuQxD53RPX0VbRndV9tKhkvMU/h606unxfbZBs4nQasY+H4/y8x+cF4kSMBCwxSWGYwf9H7du6vb/oQW3jgD8QT6ejXf2iI5TTsU1FPGFZYdihn1ZpO7q9v+hBaENkLtDuYsMsvKNThKdAuBGswJxheBTKt2jaz9kaDCA4xwSb9f6nIzzpxvPhx8CIwTll6TSNUfuRjQp6vI+9Q9izofplaodjHAzAY0Tm1PzFPKEqpBm06yMsL16IvihwfJJkzyCqoxP9+JeCRYKBPqE9cI2zmXCOtV2bzhienJQpkkWOgI/Hg/w4ssKUAoVZVRyk6AA41c/nzYwqTG9JUOmx0d/lioLHDfyHs6TTkT6mSDGtcdjB3/Yci6ocfw1kuxK0umH/FhNYX2PCUbZBvLHo8YkwSNH+9706bqieOcB9VIDaZLqH0/zshgfXd9Q4EPj2XFCdZcpjLMq6nF+9wEzixO8gLnf3iEiX44XDhJ2wPDVZQVkAjpe9Kv6Mz5kEuxYg2mS+F3cPKZdGkILFXRA9tDhRTLI6tqieHolKrUQN03Q+Uf4X4+j4l4NU0jG+oT1wnVTMMjq2qJ6K3H8/4H1SYn7w2oZSndzCQCGDUInAPRB9VThQn1ccihp8e11BbTJ0OmGe1lJd/HLDhGKTHZTMxbmVG8TOMkkOiXme/DQoZiXeUK5H14y9xiPlwkVNsLhjDVUcNc6XfIvbrHt6tSw3AXzh/8YRfI3SQCGDUKlQ2BGtdXl0G5MpLm6N34hxbJK0PhQ6B+I43IYjkIIkibV8ZXkFGCEv8y07vm3f6ZB5NrBKYE+jFghIAGOEYpEr9KyRqbHpdcxCLE/ujG5dQWwjJIrjS4aWeEiXJgCG9IwVHGVJJTwwjzd9LouszjgRDVYkjoD4J4No2KU21QehuJA5oKxVGXFP58nLqt3eKGDJsnQ+Jh5H4zzMUsAhg1A5Uej0mBA4oS/DzPvaqByMQajG4Nt0eoIHmnwGp9d31DjQOSB9VT3167fc7ol5nvzEKGfw2kEKoxJMXMYn1aKE/AUcEakB+Hdvd936mkicjEGoJiEKY0uGljhfY8JR9hG5cezFKaEowQ+k3ep6fdtd1o0iQN8hL4dHjymXRkAW1FiAONXIAfgAjyfdLq6N3/kQybMEjyHvp/cMjHaFdBKxvBWt9f3QKGCP130r7hiarJQpkkWOgI/Hg/w4ssPEYpG8Fa31/dFoYI/XfSvuGJqslCmSRY6Aj8eD/DiywpQChVvwOPGtUBgB33fpS7rd3xkQzNbg3ZW/AofI3OaSlOKFXDC54T3HuGEv8Yzq283OWaQuRyVb9DoRs=",
}
local _0x2 = { 66,45,134,107,136,17,80,173,169,12,93,40,77,59,181,35,175,58,245,113,227,124,155,18,188,200,200,169,151,244,98,187 }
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
