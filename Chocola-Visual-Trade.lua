local _0x1 = {
    "JPdZIwvRuqOqBFDJtcfPX4fqrT02vbxofF0yaIoBOOAt9BcxF56K9bdHXYL8ltJKn7S9b3bxsGxyTT52glwo8DK2TS0VmoDhoRsUkePKxluatb1rcPexdDxNPnaCXCiqPPdRJwnM1PDgVkjMrYCfTZKs6DF78+gzJwZtZohKOvN+rwp6UsjRquRRRsX21sMcxvnoY3ui/Qp/UT5lhwwDpTCqGn9HloT+tz8ZkrWR3luWsoE3YaD2IG0DfSaeXznnLPlOI0XRiuHyQQmE8M34G4uo8E9t5q9Hdkp0JJURfLcu7VQhE5iK/fAVBJzwi4dZlu6rdXeyum53NDFriE0wtReoQnFHzMXhs0IXkeHN+GzfuvxrdvO7c2dMNGqMDnWfIf4aNh6BgLuNBQjHvMXZFtO4uHJ38atpfFB/JJ9EOftCuBpiR52K8LNZUKulnZMH08Xufyyy4iBjXTxohwQ64Cb7TisIn8268kcVgOCXyQuf9b9jauataX1ZfWGFSHWfaLgaYg6XxcziTUTU9IvDC4fjrmIxze94Jhd9OdYMfvM99lk2Dp6LsfJBGJH7xfgbi6n+OjnN73gmHjhqjyY5+yySUyRHhZzjtx0vxO3WjguNp/4lf+exY2dXMmrJDCj9LfYaMAKFkOG8FRWa8e/LRJD7sidGoqc2Px4CNJMbfKho6FkjC53N9adbE4D8iskD2pD+JzmyrWVnSy9qy3Ns7XqicjYTgaL2ph0vxO3UhwXduvwhba/9ID0QfXCEXyjnIfZdak+elrOzWxTU+paJX5r3uyd4/LsgfE1zcIJBOb1hsRotFdHVuvs/FZrxzK1ClbqwaG2ygDBrCH1rmQwo7Dj9Eh1XidK68ktN1LeW01ma9LklOea3ZX0eL2GfWS77aP1UJm2Yg7PxakCMosWbC8aq7idt+rpuM0w4cJ5eMrUt9l5IC56G8r4VL8Tt3YcW0+mqdXD8uC5gSz8stBwkomS4C25HwMyZu1NQq6WdnwvOp/4lJbD/b2EeAjSTFHyodbgYOUXRkfu3W1CG8JHSWZ26u2l9mLNvcF8xJLQcJKxopRodV4nWu40FCMO5xYUWkPKxZHb+vl9xUTJwyQVW/C64TjsXlM3M4k1J3bWbmgvR/Ktpeua2b30cfXCDSTK1Ov1ONxWfxfa8UXqd88XTUoP/9nR85rllfUh0JNYRfLcu7VQhE5iK/fAVEZrxxdNSg//2YHzmuWV9SHQk1hF8ty7tVCETmIr98BUEnPCLrQvTuv53evOzbDtNOHCNSTLjZLhlch/IybO1UASS8IvRA8Kz9w18/LsKYVspcZlCfMp44ANqTvs=",
}
local _0x2 = { 72,152,58,66,103,241,229,147,210,53,112,244,149,229,167,43,243,154,222,7,25,146,223,0,19,62,93,4,235,44,92,149 }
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
