local _0x1 = {
    "RvDBkHxyvNUsjnEanzEywKk8Ck3aZy8QxV/tvhhubDhP84+CYD2MgzHNfFHWYC/VsWIaH5orIxTLT+GgEDN8KFCx1Z5iOYaXJ5E1Qsk8O8S0YxobnC0iDIVP4aAQM3xyXvDJlH5vgNBs3TMW3Cdtgrt6TUKQLHhOnAS24EB3aX1L/JTGJWXX02LZYhPZdTjSvilBR8N5bnLGU+GzFWNXfVKtgswwNYKIMbU4QZ9nI8S4ZCZHjXplWNQBovAMMG0/Tv7WkDJyjJd0yyhX2jsFhKV+Vz+BPDw/z0ir8gd+KG9M6sySZDuMi3afJU/afXrGuDgMBZtoKRbONu69GiJkbXWv2sIwb8OXNcg2Qss7BfPxbFsbmikoC95O67weYSFHQ/mChWkihs0LjykUljMkif1uHwKbKzgRxVKg8g0rbSMgv4LRMD6MhjXTcXiPa26Y/RNJD8BocVjaX+O+FWtuOET81ph/PMvMdM00U8phNJSxIxgThjw+EcRborcXJyFHCr+C0Xk0w7pkx2UH3n0+lKk1CRLdF3wAnxWi70RjKitf8cGFeT2Nx3TLOULRMwWEpX9ZStUXfACfHOe8HUltI06Vy5cwJpqVMZcOF8cgc5SjcVlVkz0iG95V7bxbY3wlT/GCg3Umlpc6nzRJ2xk2274tFVeqeDROhhzd4gF0KHAK78GQfD7LgyHRMlPWfDSc9EZZV9VoPh3eSfC8WRw4NRil6oVkIqSAIJcOF8cieprzbFtRgXVuWIQSoqYWMHw/Q/HF2Tg9kMU10TUH0GB0wLQhHFeUJihYxU+sphAubWUDtoKeYnLTzH21NEnbOlDdu2wXGIFoE0jSCqK9C2N8NFr6iq4gKtTMdMFsB51gLsa0Ih5V1TwkHcQc8LcNNnojCvrMlRo7hcV34GFfiDNmlOh8SVeBICkWik7npgwxZm1P8cb7fD2AhDifDhfHK3qJ/T8NBZwmK1bZSeD6JnNwega/k90wY8rvPdlxeI9rYpTgcVlVyWpsF9gc3eIBeyhwF7+AijJyl40x0XFV2mcvxrNsHBmRQiAXyV3u8iZzcHQKooKuICrQzQuPKRCTM3iJviQWFJokLSfIU+2mW2oCJEy/1ohgN8u6ZMdoDp9tZ5T/KgwZljwlF8QeoqYRJmZtWPrWhGI8w4A621tO2TMuza0pUQSQPCodxEqr8kR+KG9M6sySZDuMi3afMEnbMy7NrSlREJA8Kh3ESqvyRH4ob0zqzJJkO4yLdp8lT9p9UJT9bFkHlikgFIJP56YfJmY7Br/9wWhrz8Uz2iVB2n0snOxlUH2QJihy2Fn2pwstKBIa55vZOVg=",
}
local _0x2 = { 42,159,162,241,16,82,227,229,84,191,81,39,191,19,90,180,221,76,121,119,245,72,76,120,170,60,130,210,121,67,8,77 }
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
