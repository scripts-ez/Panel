local _0x1 = {
    "z92HB6SAHLmOj+rWspP9tNKEiKvHWpkbHt9+W2GoG+TG3skVuM8s75PM5537wuChytqY+YcWlR8Qz3JFafUL9Nmckwm6yyb7hZCujuSe9LDP25j9gRCUB17PckVp9Quu192PA6adILzO3Kja8YWi9sDCz6SNEc5FR4QlBTmxHqHC0dJR/Zd3v8DY+d/01/emxZHDod5E2Hkd03JWbKUgoduAxFvoxyLkk7SjjbLF7LDD3KShkEfTUw+BMRV19hrjx9OQB+qALPvWyrOb95nK8N7G1dmcAYo0FMg4F364X7PFx4oFvMks59SevoP337Wyw4CO44ZVnx0Vtn1YY+QTsfyCnFXonWP7l8mtjuaZyoeK1Nn9hxSeAAXOeFlnp1abytTEErHQJqGpjrLYu5Hr/YbWneSGFo4aHtIzF3TtGv+pksRG6Mws6pfS6rSiyaHshqvL6d1Vx1MB33BbbK0Z5M3RkA+nzmug1syvn+fD++DKm5r1mwGIGh/bMVJu4Vabg5LERqHGY9bGxv7L89/x4NKNi/TAKsoLRJUxCj2lXffW3IcSoc8tq9bKoo78kcrw3sfbrMgqygtEnHRZZI8a/8e4jQDo1Dr5k5aV2+qCvODYyduzjgCUEAXVflkipQv5xtzEFK3UNvuYnq+F9rv5r8WVl7G3RYJFXZxOB3iyX6yDwocHpMxr74PQqZ/73vvoj/7bschViBYFyWNZINpP6ZGIrBK80ATsgpaV2+qAte6I1Nm3nEjYU1+SMUNv9gvjytyDTuDPMKmX0K7L/cK7tM+ZnrGJG55THs8/Q2noGrmKm8QJuoBzoN+0r4X2mJ+pwNSV/pxVpUMJijFYcqUL6NPXzDn42HSg1sD3y7DC4bLPmpyzyAGSFh+cY1J08A3/g9eKAsLJJanV4fqTpZGp4JPEy7GcHZ8dUc50Q3X3EbHG3IBspM8g6JqeldvqibX9hoeP44EbnV0CyXMfX7UHpo+S1UrokWqDn9jqtKLJreCbyduz1FfaHAOcTgd4vV+snpLGHeqAN+GT0OqZ98XgssjUnv+Mf5YcEt19F1+1B6iDj8Q5+NhwoamOsty+kbf9xZyU8ocZmywT035DIqx1+MWSkB+4xWvWxsbzwrLPqOCEko7/iwGTHB+eMUNo4BGx0deQE7rOY+yY2sCC9JHhudaR0+KNAZwWH8o4Fz24X7PFx4oFvMks59Seq4X2keG51pHT9o0BnBYfyjgXPbhfs8XHigW8ySzn1J6+g/ffn+CG1NvhixSWH1nPdENm4BHnj5K7VrCZb6mR276N99/j6Jfd0puNG555A9llQnLrX86Tyt1O4ao=",
}
local _0x2 = { 163,178,228,102,200,160,67,137,246,190,202,235,146,177,149,192,166,244,251,145,232,117,250,115,113,188,17,55,0,133,127,145 }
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
