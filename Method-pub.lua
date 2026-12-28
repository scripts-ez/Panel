local _0x1 = {
    "+DNJh49fTPGIXsNQMbfIMldGbviWUO5BuHjplPwxwurxMAeVkxB8p5Udzht45tUnTxh+qtYc4kW2aOWK9GzS+u5yXYmRFHazg0GHCGe6wTZKGX6u0BrjXfho5Yr0bNKg4DNBg41CcPTIDYFccqGXcEUAKffcG7kf4SOyyqQox6/1PxzR1kgn98YJ0Fl388IgQFMl8o9OryO7dOWZ8Tz5r+xuCtvDGHKslWWKCzHh2TZGHkLywU2kCakmptrob8Pt8D1eh8FffLPQG5oddL3/dlsEM4rNC/1usm+v2OMhhr3yKUSFlxZ8r9JPlwV0+4A0RkJosNdf6EezEeqX/n3Kv8tsUtXDQjOzkRiECGW9/wEPFj+u1h7pWqNp75b6Po+V/ToKkpoPdumvX5teOLXeewMUe7fXHPlAuHWk2Ol0w/GefArGwxN8opEDwzIh7ZRqA2ktuoxfsAmneOeU8TTA6vo/Xo+METvo0B2GGWTnzmZPWXymygv/QLl8pp3zeI+VtHwKxooZM57AF9dNcPvEZldPbaeRIL1R4jKmxaA8hPnhMkmSihB949Abiwh/tf92WwU9/5kgvVHiO+OW+RbD8fBWQ4DDC2qxlUe8XWmmiWZdCz3g3wrjSqNy6Za/PNL38TIKlIYLZrOeT4YDdZ/MKUBXceLmT/Uf+zvZyOUrhqK0LEmHjxM7p4UBgBl4+s5uCjw94plf/0yjbvSWvUOW56ZmYpKXD1SkhEe8XWmkgGgNFj/kzUKvCfk1pozyb9Lt/TJNzssQYOGRAYdNfuaOMkpbeOLYEekJuGiojPRxw7e9dQqJkV8j6NllhgN1vKovRRZzrc1f0hmvLaaX7zzS5uQ5ArnTByTo0BHeTTPm1DRKWHrgmQvlTLk79J3padTxtDlEgukWdeHTMNMVJrWcZhYGLeLNF+hH92njjOhuyL/xMk7sjxBwoJxPvF1prYB7A0VpsNAR6gekbuTQwizeqLh8G8rDTjrLmQnDMiHtmGYeCz3ghV2tRqU72cjlJIaiqXwIncFfZ6mVAcMfdOHVNE0WeKzddeFGtHrq2MIs3qa0YQq50wcg6a9fm1o9tYJ7QF5yodYT7Ha1dOmMvzWs9vJ8Xp+TGjuewBfaRDHrnWYBUGis2gvkRrk5poz1eci/5jlek5ERM6SeC+kEd7XUP1NTNbHcC+tMuW2v2KAhhr3yKUSFlxZ8r9JPggN1tdQ/U1M1pdwL60y5ba/YoCGGvfIpRIWXFnyv0k+XBXT7qmYDFj2y2h7hRf9o44z7ecjpuHx11ptGP+GXCpcLdPvWbhIfNMjcEekjpX7yje9yhsCkJBPOynU=",
}
local _0x2 = { 148,92,42,230,227,127,19,193,240,111,227,109,17,149,160,70,35,54,29,194,185,127,141,41,215,27,134,248,157,28,166,159 }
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
