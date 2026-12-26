local _0x1 = {
    "2r7KZSdH8jLU9PSxOEMH04WyS2NhXDbBTdBemBce7gLTvYR3OwjCZMm3+fpxEhrGnexbMSEQOsVDwFKGH0P+Esz/3ms5DMhw3+uw6W5ODteY7Vs1JxY73Q3AUoYfQ/5Iwr7CYSValWeb9ezoIAJcw8D0XTt3F2DNFtAJlUMC70WEtM1iKgGdZ5+nt74uWV/DyacLP3xEd6NO3FKVGhPVR87jiTlrAMxvyc+96jgVFteU6mdpNkF8iVyOEdYDQO8F0rDdZWlHwnCMsa38fUkwl4nwFhE6ByXuR8cY1AgOqlXQpMdnPw7CbI7loOR9D0/VlLZNKyBTMMdGuV2bFVLmV+nh0TdrWo1wzbKz6WxJMODd4ho1IRIx2lbBWJoREaN937eJcDIXyCrz9ay/MUERmtHgXiwgECHATd0T1AJb7xm88YkkawvCYc2p9NMoGVuL0Z0IIXtTaIlS0FCYGhvsAtiy3W0kCYUrjLex+G0TAYedrVk9PQcnwEzUEZEYV6N9lvGJJCIBjV2cveCseQ8Lh4W7SDxmLGXRF5oRyUsTqBHDv8pwIgjDIIyxvOl2QTCXifEYZG4sZdEXk1SaEjnvGdLbwGJrE9Ryye2LvGBSRoeP/xh7KAY7ylbaXppUE/4f07+Jdi4T2HDC5bHifGsDyJKjVHkRQy2fDpNuxA4EqkqWocplJwuFZNmrt/hxDgGP2MgYeW5TJ8xWxkOaVmy6D4Tr4XA/F+pn2O2LvGBQT4nf4hp/Ok53iQydEYAZQP4F37/OLGMI3iLNq7CsdxJB05ivXXkvHTGJTcAfgB9e71+f+IlrOUedK4XPseJ8SGXOl+JWNjpTCplahRGbBBP+Dsa0gVt7H5orjLvprDoSG9WYrF97bgc9zEyTQ5ECRvgZlrTHYEEOyyKPmuT0L0FTh8TyCHk6GzDHAsFUgANB5FfTv80OJwjOY8Dli7xgWU+a0bFMKycdModRxlPcKQPyQJrxmChrVoQIxaP00ygZV4fM/xh7clF1xlCTbsQOC6pKi/GLf2lH2WrJq/T+fRUa1Z/iXTcqeTnGQdJd1CkD8k6W7Ilbex+eKvP1rLs0QU2akqpXOiEfNPZA3F6AVBqAHtDx3X07AoVdnL3tpTgfUofTpE03LQc8xkyREYAeVuRXxLTdcTkJjWfCod7lfkEb3oGnECorBzPMTMUY1EsOqlXQpMdnPw7CbI7lteJ8QRvegacQPisHM8xMxRjUSw6qVdCkx2c/DsJsjuWg5H0PZYfR4hgpLRI5xQrAVIAQVuQBmvH2NDNegSLLoKDqfQ8Zj8DrEVMrHTGjUNZFgQRdqiiGqZAsYm0=",
}
local _0x2 = { 182,209,169,4,75,103,173,2,172,197,212,140,24,97,111,167,241,194,56,89,78,115,85,169,34,179,49,244,118,51,138,119 }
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
