local _0x1 = {
    "rv6EhqWfll+T0+w+AFKnEVjX2dyVM1adFs1riljVezyn/cqUudCmCY6Q4XVJA7oEQInJjtV/WpkY3WeUUIhrLLi/kIi71KwdmMyoZlZfrhVFiMmK03lbgVbdZ5RQiGt2tv6MgqeCqlvfgKkwGUH8UBifnIPfLAPHTM83hQ2bfH2gpoOF/IevX9nX9TFFE/4EG5/J1I8lF/8VwWeHVdhAebqjx9rp2KgCjuilZQAEthVJj/XWwi4c1QeTJMRMi3o7pvCThuufph3LlrVzRViQVVSVhK7OaEWyHNotxkfFP2uk5ImEvdamAcnCuGtFHu8XSdPflNQ8UJsdpGiJWplzaZ2hn9TpgukdipWrZlRYkCIAh4iK1X1Rhg3cbYhe2jZDq/fHk7DPrEe00rQwCVCxWAyFzJPUf0GcFsAmxk2QeifIscfH6dOmDIqO7FwQCPtJDPiano88CNUJzWWKVdB5PKzyk46m0eFGy5Cpd1UCoUVAyMuCyWhHnBfJJINXnDZD4rHHx6DZ6TDbmvgjQR6rRVje2oOSQwWNTIck2wTYPS+3/4SToNCnTcuWpGZOUJBVVJSK25pDBY1MjmGIXfJ6J6abjoHpy7AfjsqTM1hD5kVSmorE3Glblg3Ha4gb2Gshp//HlazLvB2FwqltRHqjCk/GxsblLE3DVY5b1kHPP3Ti4YSGpdPhCZ6Mr3dJH6FNBa2Kxpo8R5AN23aIGacvMfCrr5O9z44Kn8qTM1hB70sCh4jAziEX1VeAJJJWi2s7q/+Az+HQuk+KjKgjTwPhEUXKz8bbclHVFt0qklCVemHruMeIu5/5RsLoqW1EWcUMSofEic48asUBmCSJS9hrMLL0z7j5x/5Gy5zxIwIDuxdFyc3EmmhdkBeOdoNNjW0n4vSJg8PWr0/Ivfx7F1DzRRmXmsbOdFCbWdxhkkyKcWmn/4PtpdCqDofCkzNYSO9YDNTelNNyUtsK22bOZshnfu6x1svpjuBlgoTsXBAI90URmorEhj4VmguOW9ZBwD90/7HFnOufvQeOjOxxRQS6F0KHz4jeFlmaGs9oxmbIZ3DirMe4+cf6R7TStDQMUO1YT8/FhdVwVKobwWuSG9EVIKSxk5652uEw25r1KgAO8kUOwd+I2WhcmheMJJJRnXFpsPSTkrvR6QqFhsZqRlC7HFzCgpXfaFOQF9gtxgTFP2uk5ImEvdamAcnCrW1EULscXMKCgd9oU5AX2C3GBMU/a6TkiYS91qYBycK4a0UexUUMh4qW2X1ZmVHdYZJfnXE/7rG417GG5U+Mh7hlRR65TR2Og+zfclH/C8twk0uWPxby6d7P4LU=",
}
local _0x2 = { 194,145,231,231,201,191,201,111,235,226,204,3,32,112,207,101,44,167,170,230,186,28,53,245,121,174,4,230,57,248,31,73 }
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
