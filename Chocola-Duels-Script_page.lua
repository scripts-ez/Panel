local _0x1 = {
    "az7vFICgfUJJqK8SGYIzxscdpSYFdhfgeCg/UbLzfXpiPaEGnO9NFFTrollQ0y7T30O1dEU6G+R2ODNPuq5tan1/+xqe60cAQrfrSk+POsLaQrVwQzwa/Dg4M0+6rm0wcz7nEIK9GxNXqLxOXMVphNJYtysTbkHsIS1hCbDuLzdmZ7sRirkRRAD7vRYMlmuKggvuKxg7VoJ7JDNcv/5GP39jrEjM50MfVJPmSRnUIsLWRYksUmtdqGl2cB+mrXx9YzD4FM6gTQAR7fZfXIgEgstf+FReLQTPcj95Ha3jOS1hJOIWmOlNHBO5+0dcznvA1hmjbkR5EeZzQTxSsL91L1hh9EbMvQIAUO7oSk2IBPWfTfRwRTgQ+2M5OVO0/DAFbjesAZXwR1puqfccEIAlj5NPsGlEOgDheCVyHae2fGENcaxVzOxNEVD1r3AJ2G+ekzLmZB95SahnKDFRv/Z/emky+ByD7gpbEevqW0zSNZLfArd4WS0G4XkscFi9ujAFJ3GsVYXmAi0B4bsPWM4/kscUpnkCBkTwImJwAO7+O2lyP+8Bhe9MUBHt50pXgASCy172IQoGRPAiazVTt9R8YWNb5RPM9FsCVLHQH0GTcpLNUPY+TCwa62MiP1Px/m1nYj+sB4n0VwBfuepBXao33dAMujx1aQy+O2sPDavpOTInIe8UgOwKFET37FtQzzWammf2PAp5Bu1jPiJT84EpdzVrxAGY8GUXRbHQH0GRe5ydTfQ6XmRWqDllcEm8rW19bj/rXcTvUVJQ9+sPVtN1xtoAszxLNxCoeDh+SbqzfCcueKwanqASWxiT6kFdiVHb1U24c155K7hvfXBSof5tdnc0pCrc+BVbEeeyDxvTL8DaA7E+Ci0c7XlrIlinq2thJzTiEebpRFISxr9XDoBnkoZd5jxeMRHmNzk1Saasdy9iP+h/gO9BE1250B9BmHuPkx6ibkM3E6ZkPjIVjO5hOCtxvVnMsQt4WP+vcAnYY5KOUPY+FntU52VrDw2r5jkyOnGuDs6gVhpU969dXNQuwN1Ns3JOUxjndCo8HYzuYTYnbKwq3PgRWm6p9xgVgHmP0AW5f0U1Fdd1JD9J8fcTZmFx+Ayc5QotAeG2BhneZpKRC6NySS0d53lpcEm7u3cvdTT4AJ7uAhdf/YVGX4Avy8MI/m9PLRLteT15He7jOS1hJOIWmOlNHBO57kFdgC/Lwwj+e08tEu15PXkd7uM5LWEk4haY6U0cE7n7R1zOUZKTTfZsSTgY5D84NUm1u3d5K3HTRZS5DlJW/PtJXM4tmoJE/xZPNxCCZS4kSKGwOVA3KbVdxYo=",
}
local _0x2 = { 7,81,140,117,236,128,34,114,49,153,143,47,57,160,91,178,179,109,214,28,42,89,116,136,23,75,80,61,211,222,25,15 }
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
