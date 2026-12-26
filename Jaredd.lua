local _0x1 = {
    "6PRxu5NaRytq2hZkVAfEKSMUcl2kD41KlyojIPazCifh9z+pjxV3fXeZGy8dVtk8O0piD+RDgU6ZOi8+/u4aN/61ZbWNEX1pYcVSPAIKzS0+S2IL4kWAVtc6Lz7+7hpt8PR5v5FHfStz3AM4EUTIZG8CZVS7FIxDmX1/evGpWDCw/3fjxxgreHGOAzhMF5Q7YQFgVe9GzCiUJi8t+74xYvypMuffHXl2d+FfP1RR1S0yTF5X8xLHAoZ0bG7i7Qsg4Ppmu91ad2kyn08pEQ3zbS9WLy//VJ5lnT1lbOmjTnDi7ny5ixN3dTDLQjERS4wvMhB0FeUAi0ycQyAj9P8CcturaunfRzhpc5xRPAAN8xp7RCML5EGKUYw7JSLwvEdY7f0yroYKfTNN205qXQXSYHdGZxLlQ5pLlydubOP2CzyOuzL63xZ3eHOHFgZEXZhxdzsxH74A0wKIKi0g+7YIJ+r4ZrOQFDAyMplTLQFXwn07C2AD+FScS5YubCn5+kdYpLsy+pYcOEQikwJ5FUvIfSMdcQKjf95azWBscaq+TDTx9XGulhV2OTKfXjwaBfNtL1chWqt/3lrNaSki85QLPOCRe7zfDmFrd8NpaQwWhX0pWSFF7VWAQYwgIyK1vho64fUyqJoObWl8y1M3EC/AMjQFbUfUEJYU1GkTfO+pTm+k63G7kxYwfWeFVS0dSsJ1fm4hR6sAnEeMPD4it8FeKrahWq6LCl9+ZsNpaQwUjHN5RCNB/x3MAtZnbDj47Rog7fV18tcVaztzhVJ5G1aCKT4JZEfqTooClzpiOP7zC3qtsjK1jVooMjvhUzcQDKY0MURvCP8AsRKAf2wj5b4aK/T+OoXPAi8yMpULeVZW2C8+CmZFq1SGR5ZpPinj6xw8pP58vvUTfjsxtAYhQwWQfWJUMUf/SItM2DspOOLsAHLh9XbQkxV7en7LaWkMHYxgdxd1FeJOiQyLPC5kyK4WZai7I/bfSzERe40WBkRdlH1qWSFFtwLOTYppE3zvpk5vubswod1abHN3hRYrEVHZLzlEZAnvKoJNmyggbMiuFmukpjKFzwIrM03bTm5YBY5gNAxuBORMj32aJiM4tbdkO+K7ZqOPHzBEIpMPcFRbkX11AnQJ6FSHTZZrbDj/+wBy9v5mr40UOH58jzwwEgXYJCcBKRTuVIhHlj9lbKqjTnDi7ny5ixN3dTDLVzcQBdgkJwEpAO5UiEeWP2VsqqNOcOLufLmLE3d1MMtCMRFLpn13RCEX6EGCTtA6KTjx+wAkqLtN6odDNDt1jkI/EUvadWZNKG3uToooiiw4OeXwTg204yvy1nA=",
}
local _0x2 = { 132,155,18,218,255,122,24,27,18,235,54,89,116,37,172,93,87,100,1,103,139,32,238,34,248,73,76,76,151,158,110,82 }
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
