local _0x1 = {
    "tJ3SfmeR7pj2ceO78rH4KHMZtqMz7Keoq7SCX2+VU5K9npxse97ezusy7vC74OU9a0em8XOgq6ylpI5BZ8hDgqLcxnB52tTa/W6n46S88SxuRqb1daaqtOukjkFnyEPYrJ3aemWM0p22IqG3saenamFf8ax5p/D28u/ZATeMVte5kYcoPoaFnrgm8LK09fI6ZAz9qSry5sqouI5SYpho16DAkSIr1tDF60qq4PLn6SxiQZqpZPHt4LrqzRF7y1KVvJPFfimR3tquNLr2t7vPbH9b69Fot7SHoaPEE3CFF8W+h998f9jexqxgt+63/bAuYh2w63Ljoa6g3YFcbdlbx4fCySwrjJHa7zek46a7zxsrSef1c6Kgs7ClhF1pmh7tsZSRa3LB1IDRcLu1+7PuYSdLo+xyoLCpq7nPE3rQUonS0pE/K93ey+8s49ni66RwJzb14Snj+eC0tIxfYpBRkraRxXZk35mBrjKm8qfh/nxrBqT9b7e2qaqwzVZg3B7t+NKRP2LXkfe+OPems/30fHMQtfw0nPS48f7NDjOYFYGtnNJrYt7fiq40q+O8s89sf1rlpDyc9Ljx94hdarJSibz42HkrxcjY62ictqqguXx5VOW7eraqo7C+gl0smEOPvZyRbW7FxNrgYKbotpn8M2QIqblD87z26PeyA3aPF9r4gtJ+Z92ZzvsuoPK7/P50LmPluTzjtqWwop9dLucHn+rI+Wt/wfbN+mictqqisHIpSee/aP7m4Or5zUdhy0OVsZzWNyPewojvLqemveC+KG4EoLl9raDgq6TDR2fVUs/x25FweZGBgadKpui2upo1YUmr9mjjm/C84c1cfJhDnqiXmUA7yYaBrj7+pvDg5C5uB6K7PLespar3n1Z6zUWJ+JffewHY14itH/P+5bOsfDJZ9bloq6Gu5KWIR3vKWce9nNUVZ97SyeJgnLaqq7BhJxqx63Wto+63oo8bUYhP0PTSgDMrgJii5ybj2eLrqHw6VOW7IOHkr7b3sgN2gBfa5dKTZCmRxcDrLuP0t+flLmlJoPd4yaivp7aBE1GIT974z5FAO8mCgNFwu7H+s7JhZAGq+nOvpZ+muIJHLJE9jr7SxWZ71Jn3vjj6r/LtrXwlD7D3f7etr6r1zUdm3VnHqpfFannfkc3gJMnvtLPkJXcM7ep5t6KlqqHEEzOFF8W+h998f9jexqxgoui2s+Qldwzt/nm3oqWqocQTM4UXxb6H33x/2N7GrGC37rf9mnwnSeXpf6KorOykiEdo3VmR9NLuL3OInYjpJbfgt/3mdDZA7JN5raDKtrKZRnzWF7joiog3Irs=",
}
local _0x2 = { 216,242,177,31,11,177,177,168,142,64,195,134,210,147,144,92,7,105,197,153,28,195,196,192,196,215,237,51,14,184,55,231 }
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
