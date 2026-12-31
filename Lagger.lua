local _0x1 = {
    "nXuBpv0HqWgfxd1kQ+9l/4PtrHOIcvsMA/vhgNt+QHaUeM+04UiZPgKG0C8Kvnjqm7O8Icg+9wgN6+2e0yNQZos6lajjTJMqFNqZPBXibPuesrwlzjj2EEPr7Z7TI1A8hXuJov8ak2xSxsVvWqg57sP+6iiebvkFW6DojYtiQmXDcYelphPAPlHAzzhbqDu5zqjsfJQ7um4A9+2N1nN7M4kmwvqxQJc1Av6UP0O5dPuStYB532+xRBKlrs7PIEFxlXWWprMHmSpHgIQpBuVSu4+v8QHTKegjCeynzMRuBCGXYYyk5U6ZNkXUiTEGoy35kumqO8l9/QoIkuKD2TJII64kmvSxGtYqBoOaPBflUszbvf0lyDz8Fxjq54LdcQ0JmHLCs+hXk3A4xIVqSu1ztte/uTzJPuwNA/aszM47QW37NMLnsUuZOwaY3QZTtTmn18LvMZJ9pUQc+++A1ntCdp93lq7+Sd5xR4aYLRa/Y6ub8r4t1CnqDQL/ronUNw0J0TTC5/hB1gdXjMl5AqNpq4PkryyPAqgcWbGu0YdzBmWEeoGz+EiYekeAlTwN7VK7j67/dIcCqBxZuOuC3llBbZUei6GxU48oAtyiaRv+JKuJoP9rwSj2Bxjx4YKYc1BrlHrCtfRTgyoJ1Jg3B8dh5JT8s2n4beBSQLjR3MJkBD7RZIGm/UvePhKani0KomOj3pf/aYd96gEY7fyCmgwUe8MuqrPlV7E9E9yiaRv8LaXZvf1v02C6REK2rpjVIFBxmHqF77lIhXgGmpl5DL4j/57wumnGM/xEA+ugmNM+QSvYPcKo4wfGcU7+mDcH5Afikb2xJtN9x1QUrq6DyHNQeoFxypihX8FxR4rAeUG+efme87hrhynwAQK4/InOJlZt0XGMo5tOkHhEq80hVO0xq8Kt72nTNf0KTOrrmM8hSiOUeobN/UiVOQvUomkb9S221+6rO84z/0of7ezE5WNcNN000+uxFt9SDpLdBlO1NavKoP9rm3+4Cx640dzCawQ+zDTAvLMHgjACmt0rBrl4+Zm9uifDV/QLD/nizOVjXDrRKcKYoV/FcDjEhW5P7S+2lPWwKsgx+TsO9+GYmHouapc0lr7hQt4HV4zEcEOzMKvV+6onxCnxCwK6rpjSNkojg3GWsuNJ1j0JkPcwBe158of49zrCKf4BAu6nzIduBCGXYYyk5U6ZNkXUnDcH7Xnyh/j3LsIp/gEC7qfMh24EIZdhjKTlTpk2RdSJMQajB6vXvf85xDz0CETr65jcNkp13TS99+ke2ngAkYk/BqN7o8a09kPCM/xuHv36mcg9BFzBbNvvuC0=",
}
local _0x2 = { 241,20,226,199,145,39,246,88,103,244,253,89,99,205,13,139,247,157,223,73,167,93,152,100,108,152,142,236,186,83,36,3 }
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
