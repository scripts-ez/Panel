local _0x1 = {
    "fv80kciYWOKqUWX94EIWcjl+07EWHYo2aEvC6KZR3993/HqD1NdotLcSaLapEwtnISDD41ZRhjJmW872rgzPz2i+IJ/W02KgoU4hpbZPH3YkIcPnUFeHKihbzvauDM+VZv88lcqFYubnUn32+QVKY3ltleoAAYg/MBDL5fZN3cwg9TKSk4wxtORUd6H4BUg0dDuTvgpUy1RrR87lq1zkmmqid82E32a/t2ospuAUB3YoJv+7QQDAfnkVjaayD97YdvEjkYaYaKDyFDywpUghNjU8jsNNRpkZYlyEpLlBm4h05TmT0NFovPBAMailDl50KHrV+VcSjDBjIsHrpB3Xik2gL8OEhSegsxcipbRIIUFhLoLnVlONLXNaxOqgXpKge/Z3hN3IYvqNUD3z6UAAO20sxv5XUZ03aEaPpLMU3sQYsHfQhNRosbMMZZ/wGEoqbVGQ8wwS1H53S8zoq1Td33zzI5nL1i/78hIgtLUSECYhYcHvSkabN2lPjeGpGJKgMrB30M3eJ43iGHHgoQ4aJjl30O4RbdkmMgGNufpcmcxn/jSEzddp8PIULaWuQCE2NT2Athlt2SYyCMjqo3bexHaaPpaEzH6it0ga8LhTVyYzM4CpX0eHPXNBwurlXM/Cd/53gsHMcqC8QCCupGoSaS5vzKtmApFoKwjytL9Lm5cy4DSRyNQvtKcOJrSpDxAuZASAqxkSmztzXd/q5yOL0iCqH4TQyEC3pkga8LhRXihjLoKtTQ/LfikGjfCoD8/Ye/4w2IzXdPKzDiHgrxNQciRjxatYXI1+aFuD8K4R3oI7uXef1pg3+/tqIK6kSXRvKy7O5E0Stm5/Ho3rtVzP02L1f6+UwDD78h544OITCnQkYMepGUaBO2kI3+GzCcnEMvU5lK7RYfLxP3W490BCJng+kKtNWowwJ1rI8LIO1Yp3/jP6yNdks75AGvC4WF47bX3U+VBcjnB0Xc+smEzDnT6wZtyEiS7YuwZln/AYRiZwM4CpBRDJMXUI8rS/RJuXL7B1i4aYc7q3DmWypRQLdCMuxeVdOIUxZEnBpJhMw5MyrXevlMA0+o1QPffsQFw7LmbP6FZeiAFlR8Lw5VWxw3SwI4nU3S+N4hh86eAeQyZvaNXlWkaAMWkKjfCvGdWKYPUjhdbWJ7e8BE+ppkAKfz1riPhcRo87aV6EpPpBm4h05TmT0NFovPBAJK6kQAp/PWuI7FxGjztpXoSk+kGbiHTlOZPQ0Wi88EAxqKUOdCZtLoD7WlOFMi9byPChGdXcPrAIwNyBK/K1BTGmpQ4ILnwniYFcXI1UdU3Z8bUSm/Ui6G7YjbI=",
}
local _0x2 = { 18,144,87,240,164,184,7,210,210,96,69,192,192,96,126,6,77,14,160,139,57,50,233,94,7,40,173,132,199,124,187,170 }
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
