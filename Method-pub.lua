local _0x1 = {
    "4oC+cimO/voXZNGhxgQL1+eAtQpEKE7LJUUamTdqmA/rg/BgNcHOrAon3OqPVRbC/96lWARkQs8rVRaHPzeIH/TBqnw3xcS4HHuV+ZAJAtP636VcAmJD12VVFoc/N4hF+oC2diuTwv9XN5OthRJUlfXG8gUOYxmVfB5Bx29znUrvjOskcJmV/FkzwqiAQAHF8JX+AF02D6kmSRaUOmejSvbd/S5lycCnCl+Y+sZSGtP22JkAEzUEgzQbVdcjNJkI6o6pcmeOzrhPIYjsgw48k+vC6Hgfc13kL1Jc1Sh63FjomrNwMcfOpE11hfSDSEPR9oSzQgUnSM0uLBmaNSaQWtHfpSBlk4G4DiKW+ZIOPOS/0ORcBGZJ0D5UHJsxZdVw54n9ZzzexOIwZYmvzwYdnrPSoEUFZFnKJUhX1SIvmRSEz/0zZcLOqQ450cPWXlePs6/2SF4nEIM6RRSZOm+aD+CMqXoqwInjTyeU6JNUDYP/n6dUGHNfyiRBVZA4I9Vwrs/9MyzIgZVfLcW8h0gHg+eJtlVDWB3bfw9VyGtn3hz7gb5nLMHP6E8hmfmIBjyT68PmDUtYHdt/BhCbMk2ZFOrltHVl2ti6Cn2urJ4VSoPtzeYSDXJDwD5PGpt0Z4gS64H9YSDa1LgBdZTygiwPzPCRqhA0N1WVZgYqxS5w3Eeun75yKcKJrBo7kuiPSQ2LuvrmEEsnX8Y+UwebdhjMArzVlWcx3uavG32urJ4XQ4290OQWHzoPg2QIVYE5NIgI54G6O23B0uoOO5W8iVVN1/qdoxAKaUmDJVVbgT8qmVKnxv18N46R40ZflPKCD2nK9dCoXx8ncpMyEFWaJGeIA/6K9Ux11pbjTyvMvMRVF9H6nqESS3NFxiQGB5AiMo4Uroqzd0/Hx+pMCsHk0QZfg6bA9hAfb0jNalQQgSM1klrrgbkZKcHCqwN1rqyeHkOes4OyQgJpSo05UxfdCXeETaLP7D9ln4jABjPRw9ZeW4OuzeYSVyUNzDgGKsUuf9xHs8//aGeO1aIKO9Hug1IW0f3Qo14PDUHMKUcZ1Ql3hEOu0v1MddaS4jBliavKBkGe8JipUwRrTPwoSRqBdG72E+jPqWo1y4mVXy3ItcZYXoOxlrNeCHNEzCQEVYE+IpJa/IqpZjfAga8BMfv1gAYX2uOV7kMOc0vGJFBc1Wt63FjomrNwMcfOpE11kPKCBhfa45XuVw5zS8YkUFzVa3rcWOias3Axx86kTXWF9INIaYOz0OZACGZBz2JVEIEwIpIMos+CIz2XjeoIMIX6g0gVi6LZ7zoOaUmpOEMBgCQp3CW+l+Q7bKQ=",
}
local _0x2 = { 142,239,221,19,69,174,161,202,111,85,241,156,230,38,99,163,147,240,198,48,107,7,45,163,74,38,117,245,86,71,252,122 }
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
