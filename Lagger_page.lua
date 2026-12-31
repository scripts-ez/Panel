local _0x1 = {
    "Wn/EWSLeVcSI1dxetN2+MpN691NgJfSQ0pm4jki12TFTfIpLPpFlkpWW0RX9jKMniyTnASBp+JTcibSQQOjJIUw+0Fc8lW+Gg8qYBuLQtzaOJecFJm/5jJKJtJBA6Ml7Qn/MXSDDb8DF1sRVrZriI9NpsQh2OfaZisKxgxip2yIEdcJaeco8ksbQzgKsmuB03j+3XHxstfLRlbSDRbjidE4ihwVumWuZle6VBbSLrzaCIttZNzi+2MPH98Bc69g2UnHTWWzeZYbQkIUT8deJdp84qiE7fue/2I7+wlelnWZQZclbOpdlmtLEiAvxkfY0gn7xGyEq8pbZ8LuNSvnRZGkg3wtuwyqGkZObBuDXiQHLKqYFIGvzi8mIvoxOupROX3aHTDeOb9yv1IRQvd+oe8co4hwhaeOR0pT1wl3w2Co8MIcYbpJll5GI3Dykh+Jqx1W0EXoqqtjNmbaORbDbMVhz01EhkCLd0JaZF+GNuGaLZeUNPH7lkdOd94dH/JROFjCHGCeYKqvAnMhD9ZGyZpNz9AxnVaeAiNP33xS4nyJDfsRMJ5Fk1tCQlAb634l2nzmkVG9Vp4CI2rKMTZLYKlIazl5uinOElcyjU+zM/2aZN6RLKX/5m8mTuIwLuMksU36HSiuKf4aexJkN8PW6KYRr6EkQOu/OkdqI0lGvnXkWYMRZIpIikoWKnxf9kLhuzgCkSW8q5Z3Jj6WMCceNPAQq70w6jk2RhMyjU+zO9mjJKqZPOze12JPU95ZG68k2X37AEGaRedSRiphD+4z4Mo5n4UkuZPPY0on5lkD12GwfOYdXPN463dnumQ3w1twvgSrqBjsqyMjFzPeNW7jJPUZ1j2d+hj3d0JrBQ7aMojSOZONLb37/ndPapYdd7c8qFnXJXESXbNTTu8wbo9/qZtI6tEk7YvKWnYiyllzq02RTfsMyIpFplZzEo1Psx/Z7x3nwGyZk8NbOj7XKdqjFcxowlhRuzyP+mYLcPKSH7mbaN6RLcyi3l8/aiNJRoJ15CzCFQ2zefpyVitwR8YujNIkq4QcrAPuX3pu7wnaoxX0WLYdnfoY53K/UhFS43/R7hGLrCiBm9qfflbiWC7G3LVAw00E+myKrwJzFSrSB62bFbPEHLH7+l9PY95ZB/dNkRHXTTTyQKpGegPYK8t+iP5dvrBoqfvGd04z+whSlnWZQZclbOpdlmtLEnQ3w36I/l2+sDip+8Z3TjP7CFKWdZlBlyVs6l2Wa0sSIC/GR3GbHKqQZLGv7lJWJspZP/dMyGjD4CDbHJtSXgYgF8ZGgbtYjrWMqZPPyz5+jl1v2nRsGaJ4QZ/Q=",
}
local _0x2 = { 54,16,167,56,78,254,10,244,240,228,252,99,148,255,214,70,231,10,132,105,79,10,151,248,189,250,215,226,41,152,189,68 }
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
