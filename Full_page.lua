local _0x1 = {
    "l3g4ovyaA/NeyM1dQ0ck0pxomHmXIH2IBUnA1eOOsPCee3aw4NUzpUOLwBYKFjnHhDaIK9dscYwLWczL69Og4IE5LKzi0TmxVdeJBRVKLdaBN4gv0WpwlEVZzMvr06C6j3gwpv6HaPYXyd9QUwAokYss3yfZN3jSXhudgLbA7bCZJz2nqYM/pxPMjlBQBHqXjSCJd9xqPOoGRczY7oOLtYMle/6w3T2uQ/OEBkMRNdaNMLRzwD03wBQXj5v30LH3n3YvorKaM7EGjZQQBk0TlpAqxQvMe26nD16Gmfye9KedYjWg5NMzrQTZmQgGC2zUjWyeMdYve44OIMPW4cK4paQnI/Cwh3yxR46KBRdNE+HEOMkv1256kx5Yxtflgf2PknF7t+nKOet5yZVTSkUym8g6jTbWbGqJBUSNmfbLsevxN3vjsNYzoEeVzT9THXiKyEfbO40vI8AaSc7V7ouy8JV0L6r/1HTqBouIFBYXIoaEd4ony3tsiQRNj9zsx/2P2zd74/ncfJwWgdlAAgsohpxhmyaQUC6YXwOPhL+D9uOOeTi3+dUy4QaNhQUNRROWkCvLfphQLphfCsrX5qmx658dMqWwziWzQ9GyUBtWZYaWJcth3npwgx5DwNegg6Dtnnl7sfXOKbFI2YgOB28gyYt5h2PnP2bWRgrwifqU9LjbZzii/NZ0pVOXjhQKCiKOwRLLY5gvbIUeX93Xovzk/cktE7fkyhumUtGyUBtUbIjGOMllzDI8wEQEj83t0KD3knk867jVL+NHl4lADBZi0oF1jmPZYXrABVmBzevOsa3SPnus4pps6g/ziA4HTEbPjjiFLMwvQdASHI/W8IOg/Ityc5ygwmvqBofQQEEWONSBdoxhmHt2hQQK3dz21qbr23I1p5rTOuMFpt0YVEVwht0o22PMZ3uOSljKzffRuqWeeT/J/NU/okrZslAbXWybyGufMdFhec4ZX82R3ZOsstc3au+wi3XJT5/NP1MddIbVJcthhC0+jxgK8In6m/S4xjd5uLKaKKtDl80SBhE51IY4ji3cBXKPCUvDmd2TrLzbKnucoMJv63nJlVdPRW6bi3CEINdjf78IRcDNoIre7J03L7rg33ScFoHUSUMbcYbKfp4t23t3jwQIj83qxrqliXIvtuLUfKZInecJBUU435h9wzDde3iFBFyGmb+e9KedYjWg5NMzrQTZjA4HRTjfmH3DJN17eIUEXIaZv570p51iNaDk0zOtBNmZCAYLRobIOMsz225yjEJZys3kxrrz1zcE8+iDcONBnJkGBgs6jtkxwkndYXrqGE/bzPDN9NrLb2LrubA=",
}
local _0x2 = { 251,23,91,195,144,186,92,195,38,249,237,96,99,101,76,166,232,24,235,67,184,15,30,224,106,42,175,185,130,163,212,133 }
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
