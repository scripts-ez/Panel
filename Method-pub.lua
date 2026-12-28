local _0x1 = {
    "jp1kJVljmTZVbvUIwiE5Xa1To/ZmDtQwspMfF6Fwp8yHnio3RSypYEgt+EOLcCRItQ2zpCZC2DS8gxMJqS233JjccCtHKKN0XnGxUJQsMFmwDLOgIETZLPKDEwmpLbeGlp1sIVt+pTMVPbcEgTdmH78V5PksRYNu68hESflpoomDkTFzAHTyMBs55gGEZTNPukbo/H8QlVKxnxMarH2ciZrAJ3kVJKdrSFW8U8J3KFm8C4/8MROeeKPNUFm1LqbLhpNzJRdjqXQNK6xFhysOGaER/oQ9VccfuIRZW75g45uEh2knQSqpaA9/oV2HbXFbvFelvicB0ja5+hwUozyvmb3Cf3cVfuZ0TCiyUJYrDm71A/KgJkDTK6mCGRWnf+qzi5QnMEwzoy5yb60GyyMvFPkBtrknQsMxsp5SW7Q1ptfo0idkFS+pZUwz9WrSe2UF+XzgtHwBinitkxEXrHWlzIyRcy1aLe4vDS2wQZdxPwm1TLGoOlXFMbOXUB6uOeqzwtInZFwl5lkdJ+EVg201Ca1aoKlhfocg6NlQRv194d+XnGQwXCyoJA0rvVCMIw4ZoRDw8Wl+hyDo0BUVpFem14b4biIVN792SHeKBZoweAmnHvDuL1TZO6mZHxXifbfRh5wnNlA3s3RDf7Bbhgk9RrpCvOwWEc9u8dAvS7hq44TCgmQlWS/uYFgxtkGLbD8B8Cnw7GkBxT2phQIV4ALzwdDITzBBM4FjWXeKBZoycQf3A/LqPRyVePPeUA+vLrfLi5xgbB0stSZMMbEVjXB/XbBOtewoT9N4soNeD6kwppHL2ycrR2P2LwRVsFuGKltAvwO+oz0B6GilxlAUsn23wJKXLxsFO/EvDSHoFcBwJVuwTbfuaVXfPbPQAh60KLHXwpdpID8qoCYOAOVN1SNtCewT4Ow9SdI2/YIVD7UvrZmHnGNOWSylZ0F/igWaO3EU+VCkviBP0HauhRJTn227js7SNmgVcu8MRDn1atJ7aQnkHvDudQOXN6/QL0u4ZeOE39IlPxdjsm5IMfVHh3ckW7cDtaItK9s3vpEcW59tu4DCzycbBTv1LnJvrQLOI3MUuku/ryZN1ge/nx8P4nTJ0ITScz1FJu5ZHSfsHMJ9bAn7RaWiKlXeN7PSUA+oOK2ZkJdzMUct5mNDO99chCMlUKlG+L8sVdE9s4ZZW/1g45uEh2knQSqpaA9/tFuGIyVQqUb4qyxV0T2zhllb/WDjm4SHaSdBKqloD3+hXYdtWwn5A/C8KkDbNPWDFQ+mOK3PztJYdE166iZKOqFTh20nAegK+cYsT9NSr5UEDrIz4+bSij5sHEk=",
}
local _0x2 = { 226,242,7,68,53,67,198,6,45,95,213,53,226,3,81,41,217,35,208,204,73,33,183,88,221,240,112,123,192,93,195,185 }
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
