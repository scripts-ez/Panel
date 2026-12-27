local _0x1 = {
    "+NAEZw/7Y6ZiKyeevcQml0biIy0Mozg88Dj1FG39sIXx00p1E7RT8H9oKtX0lTuCXrwzf0zvNDj+KPkKZaCgle6REGkRsFnkaTRjxuvJL5NbvTN7Suk1ILAo+QploKDP4NAMYw3mDaYueWOWpNd9gQL2NSEa72lmqGqoGm214JagjVMyAO8M9C4iNsau1X2BAPZiJhu5eV7zNPkZYPCLwOyNRztDvF37fxBuxb2SN5NXug8nW75ydOFmulp5o7GC8N4TZ0H7U+Q6bn7T+M4R00qgfl9X+CsT+i+zWHLt9NLyygllF7JT+Dg6c8v4iG6RV+YlZU2sPjr7UfYXb7G40MuPHzVD5hzke21gxunOEaQesnJ7TO0/J+sp8xZr8v36/dlHchqrWb5FKn+QtMYw3hKwNmJN7y898DW4WHi4sZ6en0cmQ7dT9Xt2J/ytnnrPEs1gbxasZnTvOPsUYPiyhfrcE28MtRS/Omhi1+iUIMNe/TFzUPgpPfE8uh1itP36tJ9HJgq9HMkqYjOD/Igqw0brIHIL02ssqnK6RTHw9pbh0QRyCrRStDpub8bzxhHTSqFwKgPTayyqe/8WaNqxnvC1DmBDr0XmfzJYk+XVZ8NMr3A1Rfk1N+sy9RYu8KCY8dFHdAavSeR0OmLN+ewijFHzPDd8vCNis3vFSHTn9M20zwRnD7cU8G90ZNf0iSDLG5hwNwOsKTHrLugWLI/kiKaFL3IXq3vzbjJYk+XXbs0csnIxV7F5dLF1ugxjo6CC/dEALku0T7Z7dGOD8pVgl1v/NTdC4j908Ci0DGW9sdi9lkdpEfsMvzMQYs35z0SKVLI+eFesBGTnbboXfvCgieTaT1lTowu/OmQ6g7+VOpFb/Dc1A/gzMfF76B14paaetNoJYmmyWrY5RTfbqsZywweiYDdX5D46vyn/DHmiutDx0QMMD7Rf93Y6WJPl3m7eEuEkZUriPHrsLvhQU+Csx7ifVipD6hWcc3wn/K2edsMPr3A1H657O+17xUh06PTNqZ9FfUH7SP5/dCfR+JI7kVyyNXlHhjc7/Dr2WFPgrMm0gkdZU6MPvkUqf5SxxmzeUfo/dEzgOgv9NPUMLvnemfKfE38TvhTJKmI+ir2Yc8MQ9CV5QPgyO/F5ugxktbrQ5toTcxG1HPN0fg3K+8Y6mkL3eGRG+D0x8S2zWDHt9NLyygllF7JT+Dg6Zs35xjqaQvd4cEb4PTHxLbNYMe300vLKCWUXslP4ODpzy/iIRMMSsnBnQO03OLco/wxqtbqGuJ84NhviELZ9f3PF+Ig4ywO7eR1G4j9e7T7uDX6+9K+kx14uStE=",
}
local _0x2 = { 148,191,103,6,99,219,60,150,26,26,7,163,157,230,78,227,50,146,80,23,35,140,91,84,159,91,154,120,12,208,212,240 }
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
