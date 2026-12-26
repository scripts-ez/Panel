local _0x1 = {
    "0RM1daogdMWhJ4r7o246GKeebpwM5Ja2MKbLaW2dbizYEHtntm9Ek7xkh7DqPycNv8B+zkyomrI+tsd3ZcB+PMdSIXu0a06HqjjOo/VjMxy6wX7KSq6bqnC2x3dlwH5myRM9cag9G5bqI5Onsyk0WbXee8JGrcW8Z6PBMWqDPWHZT2J2/zMTwexyzvLgKjBYsd54lhL/19QzqsdkYJBVacVOdinmZ0qYvBzDoKM4Kxy2xkKWW/nc/iH4hCd5w28r2R0ideQgRIf5YtO25mQNXKvcM+5Xv4WZOrGNJXKNKnvbCTh3smlEm/s23q7mInIetppo1E3rkLA7z8hqb9FmeeJMLifmPQuHuGHNo/dkDSv/zj/KTKqRrSu3zWtrkiNT1Bp2YL9wTt2GJtL1qmwsUfPMe9NNqIG3MKuGJXjYbze3XHY05mxElrh6ipmzNGZA87Et3hbryP4vpsVpYJhsLNMfIn2pbgPc+WTPsvY+PEy/gXzCUL+HtzGihGBi1CNTnVx2NK9mC6rpbp7m4iI2TKeXbcMLlMWmauyEODGQKD/IEjVgr29F1/liwqPtbA1cq909mwOUxaZq5cFraLpvN9l2P3LmdFKFvD719vt/e0yt0z2ERb6bvSusy2sukH4x2BJ2ZqN0Xoe3Ns+o50Y+A7CPcYZ8+43oc+X7NXSHKmSdDDV1qmwDk6x4ybLqIzxE+uQ9hgPrh7srsNZrLO86IY9GHmCycGyQrT719vt9ckL9zj+AV/bX/nHrhHFjw34r1BIxPO5vWNW4eM7m7D98GLqDeIZCpZH+MLaKcWXdb3GUVXZ7tCAb3PAcz6jnZVgFtc5zyVfrqu4n84RqfpB+IM0Zfkv2eBzc+WiX5qE/Jh66gHqEA7+duzHl1mB4xXg3nRk4cMxpTdX6SZq+tGxuTObeLYZXo5Cwf7fBcXnCZHnYEjIeqm9IlLU29fb7dHJR851p1EqlkvAssMYtU4BybpFcZzjmMQL/sHCKmbM0akzu0z2EH+nVsS3l+zV0iCpkgFx0b+QgX528eIq05jgnHr3OeMhHwZmxPKTIJVOAcmCdQXZL9ngY3YYm0vGvbHBRsIZyxUynlIE9qstxLpkAMNtcIm22ZQOq6W6T76Myb0zxiGjIQL+csTHnhHFk1WR5zxkiYbRuC5C3cqCv5WwmFaOLNdVGv5O7MbONJTGNKnvbCTh3smlEm/s2y6jnbCYVo4s1wUa/k7sxs40lMY0qe9sJOHeyaUSb+zberuYiWEzzzj3WQKqZsne2wXFq1WQvkVwJJL45B9W+c96g5iIkROLHNKxGpZHULaDQcH7eKgaNBG887wo=",
}
local _0x2 = { 189,124,86,20,198,0,43,245,217,22,170,198,131,76,82,108,211,238,29,166,35,203,245,222,95,197,164,5,12,176,10,89 }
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
