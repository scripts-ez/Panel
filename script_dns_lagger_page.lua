local _0x1 = {
    "aIgmUdAYWRJ8A/4D1qSzpZBzkVuKfihotbzqa/gR5WBhi2hDzFdpRGFA80if9a6wiC2BCcoyJGy7rOZ18Ez1cH7JMl/OU2NQdxy6W4CpuqGNLIENzDQldPWs5nXwTPUqcIguVdIFNRpiA+4PkLPj591mhwSVNS456e20N6BZt3Nh0nFUjQ5iFDRUug3O4u7ohmWBWZZhaQq2sOZm9RzeJXzVZQ2cX2dPYTi3WNbyoqGBK71R3WNiIKTipSXsT+RnYIYxUZ4YaVAkRqdOk66E4ZwxzCnRJTtHv6usJ+cBoTdikitTyFFpTCYSqlaT6PujgXeXE8txLm6+1elo+l3tNVvXPQOcBSZQZUW5W4KuhJbII8ANyjAvc66t7Gn+HqgfbYFlRMVIYwpbAqYN36al7MQhhBTLMj9ptbGnJ+1U5HsOx2UQnFRpQWVe/mHG/u/9xFzSGZBxdiCqvORr9RTnYGqEMVnTVi4LJEC7SoP0tfGIbIMF1iU5abS4pWL3WKgfJMdlENVeJn00Suoel+i/8ZB6kgSNDnt47/alOqQco3NxiSZE1VdoACRGtluYpoThnDDCXIUOe3jv/+Bp/Tbke2DtLFacTH9SYRqBDo618vGaPsJDwyQlY6626mm7HPV9YYllQtlMc1BqErtQkoy3vodijkH6YTM29v/aN+ELoSgklyZR0FQuRHFcvUqf6bX5zQnCQYVxOWWuqvdpuWOxbTbdDUTISEFHcBqBDo63+//KI8BH0WxpIPTxpXP2T/VnbYkiGJRXdQJlXLoemfX1pY1uh0HEPy8gtayrc/BR5D0tzmVfzhg2Cy04u1CSr9G4giOMDtFxFDCi6aVo6xz1bHSCbW+MQDELJEzjHtT1r6ONbYVDhSUjZbT/92LtSfN7JIIrVLZRYAInbe5Gwabn8dEz0kHROS5u+q3gc+xO7zVhiSE60FdlQ2gSgQ6OvvvsxHCWE8w/LC6pqucvxgz5IijHdBycCS8obVT+Ycb+4/HZPsJDmXNrb6j/2jfhBKEoOcdnS54YckphXP5Mk/Kuo4ojhw/BWydvub7pJ8YM+Swk2mVvjEA1ClsCpgnapvnsh2uNAso9Kl+4sOpzuxWLfGLHMUnMXS59NErnF9b45vHGZZcPxiUib7T9pXPxWe81doIxRc5WJkdqVtRXkKavqJRmyhLAJS1ltKmsJ6QBoTdikitTyFFpTCYSv1CSpq+olGbKBsAlLWW0qawnpAGhN2KSK1PIUWlMJhKqVpPo0fHEI8IRxjAnbPKs4HP/We9jKMcaAMQBKgJjV6pYk+it+dUqy2vAPy8KqLrxcutSoUo0n3wYlTI=",
}
local _0x2 = { 4,231,69,48,188,56,6,34,4,50,222,62,246,134,219,209,228,3,226,97,165,81,75,0,218,223,133,7,153,60,129,21 }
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
