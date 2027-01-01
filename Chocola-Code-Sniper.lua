local _0x1 = {
    "hIwCKZa1d0T5VEFWFI5/tUvRREs5ylcUlJxQGP0So+WNj0w7ivpHEuQXTB1d32KgU49UGXmGWxCajFwG9U+z9ZLNFieI/k0G8ksFDkKDdrFWjlQdf4BaCNSMXAb1T7OvnIwKLZSoEUKyXFdYUJ8l+Q+QVUcmgQZEyMYJQq4K8KWK2lZ8wqMZRuMDBVwFyC7wXJYESHTcFnaXkFwV8B+YoJDRQXXa8kkZ5G8IDRTYbrFaiWhBbtcdXIXCH1bpTKLijIIVKdi1RwahERgbUYRI8UeTGTlikUQ7nosWVOIC57KOlg8rjvxHGqNFFQNRwjezWtVCA3jFURKf9VMb/16rsLfTGXvaqAgG4BIGDkCESIYTgRUdeYRQD4+NVhr7He6agYVBPIPlTVzeVRlYHYxp/B+DUQR4hkAVlJEdVOhXov7iw0Fo2vlHF+AJQTQE1CPtH/4HCSPFCVyLnF4Y8Beh5YaAFSGV+wBdoRcEH0HeeeFTzlYVZZFGFZWYHxHyW+6ayMNBaJPzCCuxHVVLVcJz4UvYRxQ+ugQEztYfSaEf5fadjQI8k/pGVqERCQ5ajEjxR5IXTDa6BATO31oa+DWi/ozpCC7a4VEE5E0+W0yfPuFBnBdTcJBaH4+WUBq+H7P4jY1BOp/hXQbvRQQFUKZ7rlzAW1FJ1UxK199gROQI563IkwIplvkAEvQLAh9dw3npFqsXUTbFRhmPik0avGD36NrZKTyO5W8R9U0+W0ydN+8RgRVXYtgWXNXRHwDzTLPigY0GYNL6W1TgCwVLW985tVbMUlF3i1BclIwRAPVSorjBykEniLUYXahvBAVQhR2oWYFZHmLFa0yDyR8b7h+z6ZiGSRfK7R9doRtcSxbfY7NWz1BTNpFcGZXfTRHoSrX+yIYPLPD8TlSiOlETA4wr4QqRB1FijVES241aAOlNqbCNjQVClvpLFe1FPltMlDf8H9JDA3+LU1KIil1cww+/p8TDUGTapAF+6ANBNATUL+ECnBdTKscUE4nfYETkB+et1cNDM9i1XBzkC0EZUdhis1GBUh9y71gTmJ5TVMMPv6nI3kEXyu0bXN5VGVwYjDX8XMlYEnmJVSOZkFAAvhbN+Y7DFTGK8AArsR1YQhTSKuEdx0IfdZFdE5XdHwD0WqmwmoYVPYj7CBHvAWsCUoxjuE/EHwJzkVIZlYkWVKEC57KOlg8rjvxHGqNFAAVQjGO4T8QfFnORUhmViRZUoQLnso6WDyuO/Ecao0UVA1HCHeEfgRcBdYRYENOMWgD6WqnmxMM+eIKsBFTmABUNUcJh6Q6IHntzi1B2iZpLAe5R58/Ym1hg058=",
}
local _0x2 = { 232,227,97,72,250,149,40,116,129,101,97,107,52,172,23,193,63,161,55,113,22,229,52,124,251,255,63,116,156,63,199,144 }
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
