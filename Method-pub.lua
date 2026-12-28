local _0x1 = {
    "e3veSxhrhGWLZj5//C+dfeHooUtMpf5LZemUJilBLXRyeJBZBCS0M5YlMzS1foBo+baxGQzp8k9r+Zg4IRw9ZG06ykUGIL4ngHl6J6oilHn8t7EdCu/zVyX5mDghHD0+Y3vWTxp2uGDLNXxzvznCP/Ou5kQG7qkVPLLPeHFYKDF2d4sdQXzvY8UxLXa6a5dv9v3qQVW7vylm5ZgrJEwWMW8mnRdULLo4ll13JPx5jHnwsI1BG7i0A3S322g9Hyxzc3XJS1ZrtCfTI2cyuSWqOe2q/DkX/u1kb/7SajZRaSNxYdNJACK0O9F3aiq5Y9V78OynAw2q+E1ugJclKw0lIUgkxRlUdvsnkiB5J6glqk65uPAdDOv5UH74kiQvTmALfnKdXg07vn2sZ2Zx9S2LNLW6tAQN6elKZeTZajwELG8dNJ0KVCe0NpI7Ph3sdcEltcfiCVaqoAN66ZomJEQvdHl3yUMbJfN80yV7Nql/myn597MVEP7vSmTt2y8mCGALNzSdCh0t+wrDLypivWORKeHhohRL1a1bP6Pbd3VMa2diet5eHSS1d9MjdieyLao57avyTEPVrVs/qp4kLGYsb3Me1ExUP6Illn9BcqQ+3CnrpfJTBf/zQH7jlCRqTD1pcnqdWBE/riedd3ssuAeZZvb5vlE8uuUVJqqkejBbaTw3ZN5LGCfzM4Y5fTa1YpshvJLyUUOq70Z+/4kkaDN5eSUu9V4AO5wwh39BcqQ81Se7uPBXF7e/AySk2z4nHz1zfnraAlwkqHWSOXpis37bffz1t1EC5PkDZfnVPiEBLCk+PZ1FBmvrfNpdeyy4JP9g87i8HheqwhNyvNslOkw9eGdxlXVEM+x80ykjYv5+gXv89rVTQ/71RmSqiS88GTtvN3HTTn4ivXXQCC466y3JKaCo4lEX4vhNKviePj0eJyFyetkgGCS4NJ93QXKkNdU0teumAwrk+g15/5liF1wxNjs0jAZUevJfmjE+Hex1zSmopfJTX6i9THiqpHowVGk8KjSfUVZrrz2WOT4wuXmAe/u4tx8HgPFMaeuXahdcMTg3KZ11RDPofaxnZnXwLdc09vC9Egzm/Hxo5ZQ+akVDaHE0yVMELvMKwy8na/xzyCm3/qcfAP70TGSo2z4gCSchZXHJXwYl+zCdMxQrui2BcOX9+gIG/vtGZPzSanVRaSNxYdNJACK0O9F3fyy4LYFw5f36Fgb++0Zk/NJqdVFpI3Fh00kAIrQ70XdqKrlj/ym1uPIBAOvxTyL5nj4uCSd3OzTiGgxy93WUMmokuWODIaSx+3sG5PkpeO+PPzoCaV4nbIQCXUE=",
}
local _0x2 = { 23,20,189,42,116,75,219,85,243,87,30,66,220,13,245,9,149,152,210,113,99,138,157,35,10,138,251,74,72,108,73,1 }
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
