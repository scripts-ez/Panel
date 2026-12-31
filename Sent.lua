local _0x1 = {
    "ESavn+s/R28VOxpU4oSLha7xg3Kvu1b2x6KVzNmsQ/wYJeGN93B3OQh4Fx+r1ZaQtq+TIO/3WvLJspnS0fFT7Adnu5H1dH0tHiReDLSJgoGzrpMk6fFb6oeymdLR8VO2CSanm+kiK2tfbl5fo8XQxLyzwnDkrQGsmvmfwYniQ+oceq3ItCh7aFU+CVH3xIeQv7DGe+ahF5TErpnB1KF4uQV77MOneHkyCABTD+LSmoG/qa94+KYcvtb82oLN8kL7GSi4n6U/dy1NfkMZp468waKz3gD04EXZzbXTgMa8B6sbPKKd83Z3MU8qTgGnyMODv/WFOu60UPDMy5bP2+BLqSJ5tM2nIjgtDH1dDLaOvLb2odIk7/VR7dyzk87fow6DFC/siv5vfXcyOkJa64adzPqjlj3u90H3x6/YgMzpQud3aezep3N3PAxmGjby3tfd+t7AMLW0CL7YopvM1KlB/BMquJfocTB2TXhfHbfUjdG27pEs8+BH98am2sXW5Q6DXWns3u55OABdcg5Jo8iH0a74gC2oywXmnejanYWhBe8IJ6+K7nB2fU1+UgyshrzBorLQdaDLBead4Z/O3ItC5xlDpZina2EvCCJlWbqVytGkvNBq5uFb/dyolc6aoVPhGCfsjOJrbS0DKl8HpqyPnrngnGjfpE2ohOGlkMC2B7RdOa+f63MwORhkWR2ryY3Z84vQaKC0R/vctIjOmN4X8U9zhIrzb186GSJlWbqXw9/0odJu9KkXvobv2tTX8lP7FCer1q9wa38MZF5JrdXNhbPslWjh+lG+x7LU1NHsQqFUYOyR9T8odkQAXwemj+mYvKGeJ/S0aq7Q99rPyqFT8A0s5KG3Zy92TXQHSeDVl4Oz75dqoOBd+8bhiMXM9FXnXSyimo12fn9OVQoR9Ybf0e+xwGj0/FDwiLOf1M3zSakYJ6j063B7PgEqZVm6nsPM+vKEOun6UrDbtJiI57FfvlFp/dKnLjFVBGwaNvLe29HnvNBqvLYV8drhpZDAuQe0QGnuhaU/bDcIZBobp9KWg7ShlSbknlnxy6CWgOexX7BddOyht2crdzI6Ql7uhsHMuemfK+/4VMHKrpXUmqgt4BtpuIf3ejAAXXIDQOLY3tH454Um4+Bc8cbj2tTQ5EmpDyy4i/VxODoDbjAApIaXiKrk2Dvl4FP7xrfTgIW8B6sbPKKd83Z3MU8qWwemhpeIquTYL+XgU/vGt9OAhbwHqxs8op3zdncxTypOAafI6dH6odA44/VZ8oCyn9Te5En/UWmTzv8mNH8Kb04Pp8iV2euo2ULl+lGU2qSO1crvB9ZNMfXWrhU=",
}
local _0x2 = { 125,73,204,254,135,31,24,95,109,10,58,105,194,166,227,241,218,129,240,72,128,148,53,158,168,193,250,160,184,129,39,137 }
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
