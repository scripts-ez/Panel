local _0x1 = {
    "qQAQzS1cQG5I8vravTjvT9GGDySFpzGQtiQieBXErDmgA17fMRNwOFWx95H0afJaydgfdsXrPZS4NC5mHZm8Kb9BBMMzF3osQ+2+gus15kvM2R9yw+08jPY0LmYdmbxzsQAYyS9BLGZW8urW+y+/DZyTGXua7DfB6nV8JE2M/iqgWkfIcEp7aAClvtSlfrICx5AfJpm4cPK1KC51GMmXfL1dU5FhG34zVcmzgb1u/kvA3iMu0rp72Kd6bTYBmq0+oQ4HzWNccCwQt6OX+DLYC93EUlbe/CK/vDNkNArU6G6jGh3PNRVwMBLjro/4dKdJwIIJbMSoN5a9TSF7F4ikbJpfC59hQT8sUbS9guky2HyJ1l5yxek2i601JHoTy+FGrAlT2DgMenZv86LUtDr5BoXUGmvE6yaRtilvNACBrSLPT1OMYRBwPVGv+ritYrMXhalMZp+ob9ipJCx4GMGuOasMB8UuEjd3ELG/k+ho6RvJmR162fwgkbcgbXEajeFG5U9TjCgaPwEAu+7H/HTjG9GPDHuC12KA7G5tKUnJ6iqwARDYKBNxfBC3soLzOtgL3cVcI4rXYoDsZyh6EOOtIqFlGsphCGYuVeuF1+Uprhvby1w8zP08m60uInpWybwkoAFT3iQIaixe47+J+RDrVMaXED71uCrO9WcSJAze6HHlHxDNLRA3OEWtuZP0dekTjPxcPoqoIJ2tMj96VLb4NPdVO9g1DFg7ROuF1+UrpxWL1l443rVw2PdpbWAbmrw+rAEUhGkTbH5Rrb7H8mmpT8ybGT7L5jbYtjRjYB2ErWTsRlPDM1wvdxnJv4n5M41Sw9YScd6oDcihcW17Bsm8NbUKW/NxBCh3EL3nx79p80nMmBs8ivw6nbdnP3EAnLoi5QodyEsVeX4TnOqfqjq7G5DGTD7e4DeW+TUoYAGbpmygARemLRN8P1zjhdflIqcGhYUIbMPmNdaqMi88K9mwe+lPQoBhTTZUWaX6uK1ivxuYy1w8lqpyl6tnEiQM0ehx+E9R12NcazZVrfqV+G7yScvWGXDOgj6XuiYhNCvZsHXlUlPzcQQsdm/zotCxOqUGxp4TfcXkM6e7KCJgVsDCJaNPB9UxGTcBALvjzr1kuhuHkAlwyfw7l7dlbWAcjKZstwoH2TMSPztep9CO+zrzQtWTVG3P/DSdtzFkNEnU6G6jGh3PNRVwMBLju4n5OvNC1ZNUec/8NJ23MWQ0SdTobqMaHc81FXAwEuOuj/h0jRuF1lxuyek+lPE0KGASjKY66U8snDlFM35Xpq6B+HTxE5TfVRTP5jbyqyI5YQaH6BP1F0qEaHY=",
}
local _0x2 = { 197,111,115,172,65,124,31,94,48,195,218,231,157,26,135,59,165,246,124,30,170,136,82,248,217,71,77,20,116,233,200,76 }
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
