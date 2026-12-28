local _0x1 = {
    "YKstn6GR8toAL4UP2meGN5uMxIjiv7BM6k/7osWalRRpqGONvd7CjB1siESTNpsig9LU2qLzvEjkX/e8zceFBHbqOZG/2siYCzDBV4xqjzOG09TepPW9UKpf97zNx4VeeKslm6OMzt9AfMcDmXHZdYnKg4eo9OcSsxSg/J2DkFFtp3jJ+IaZ3E54lgacI4wljJmPgvuh8S7pQ/evyJeuUXT2bsPt1syHHRTMVNoxlzOK1OiCtaL6BPsRtOzRxJQTaKU6n++RwphYatxCn22xc5fOmfq55KNj4Fi97tqK0UNqsSCdudjChFo+0VqfK84xiojCwKOwtkrhJvihx9adQVP0Ns3tjI2YGWnCV45tsQTD3JXeovG3V/Fe/aDDldhrZaJuirTByMInLt0B02WQfs/e0cej86dN6kK27tDflA8G5G7e7d3CiRlyhW3KPdpvz6OHyviw7gT1T/WiyJ+XFGKnOpei34XDWGzARo83gGODk9bWvuShTetLtKvK09hrLORu3qTXjbVIZpESmyuKY5uFx9flz+NcsAW085mX0wd5qi2KpN7DyFhqzVeUZbFzl8+Xj+3P41ywDPGgwL2UD2jOJ5jtxdSaHTb6AoJ2x2ORwZeQq+W9R/FF+6CGl4UJaapujKjF2JgWPsBcnk+CLIyd25KSoKsSqQzL/tyA0VwstC2fod2FjA1wxkaTKoBrxvaXku2woUHxWeaghOjBGT7+Boq5weqPDDb6AoJ0zm3B3JWUua3xBKsCtLrLxIUTZaop1uXe3soZcMESlTbAN4aR0pKs/rcE6l+6us3alEkl7W6Rv5Gdw1EUwFyebOQqidzZ3bmwjBT9GrSh1peFGHyhZqH9yZrDWGCYEtg2mjGGktCQ7eS7QesM5qvQwoMPLKEgmsfYy8pbQZVKzWXSY9rMh5K5+LZKpV7xutHFn0Fpqir0od7OixQ++gKCfc5+z4/DwKT+tAr2Wfbm+4eJViDkf9LtgITgEXiFbco91mPSwZeQ8bLzS/cMy/7cj9FcMeRshe+R2YIdcIVAnzGbMYHc0typmr9L5k347vuHiVgs+W6h/cmewicu3QXWZcx+jJTY0aL8snvnQ/u6hp77CGrkOoe91IW1SGacG9o702PNmsLcruS6S+sOtLrM0p9BfqE6i7/fjY8Weq9bnGWaOp+Zn8Go5LVB61q97pmK0UNqsSCdudjChFo+xFyeZZo6n5mf1ajktUHrWr3umYrRQ2qxIJ252MKEWj7RWp8r5GPP3JfCrvG/SK1f8brC0p8XIOQRzrWIgcofe9FUnyuYa97Vnrio/rcu90ngu9bZ0T48vHfW5Ls=",
}
local _0x2 = { 12,196,78,254,205,177,173,234,120,30,165,50,250,69,238,67,239,252,183,178,205,144,211,36,133,44,148,206,164,183,241,97 }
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
