local _0x1 = {
    "bnimtn9vGfLwnOGXFMw3KervdeCzB8/vK9zD0eZMBWNne+ikYyAppO3f7NxdnSo88rFlsvNLw+slzM/P7hEVc3g5srhhJCOw+4Olz0LBPi33sGW29U3C82vMz8/uERUpdniusn1ycKbtmaTIUNxna6+qP7ytHsm1fdvO3rMCVXAzIvy0Jix39bCZ9cwDi25tp6c/6P4fjo0o0M/c60E+Jnol5eozKCev7aeozBSaJi37t1nq5BqFpzqCjJ/yEgRkZnaxtjFvKbCo2bjaUcYAbeatKJLoXNzAIcuFnflcQTRkYqu0ZyYprKqNtcJRgH8v++tzqPIIyekgtcDS5AANNl0nveQzcmaw6dqmz0DGABqyvyS280nI9DDNxdPgQ0gca3Hlo2o/I+rXnbmZHc4hYL69YK/yS9juK9GOnfMJBHgIN+X3MyMpoenB4fUElmtxvsA2oqkIkac03M3R60kHY2x0sb58IW7rqN+k3kGcMX3y8Ge+71ze7irYjNjpBUgcIjfl93opZp241fWKVYA7fermdr+0d5z/cZaMgLpBQ3B3eaajeiAo4KjZqc9azgBt5qwm57x3nP9xn8nT42sEeGYdrLEzOz+y7YWemkzddn3goib4+l3C5DDWw9OlQRV+Z3nlpXY7M7DmjaTEUOQzMv3+avrDGNSxaJ/zjf9WQSsiZ6a2fyNupP3Dot5dgTF1t5Um+rwI3uIwyt7Tpz5RbjAtjaNnPwGn/IWemkzff3OwvyT86BWOp2qRjMnoEhVka3mi/zsgNeLpw6WKW51xKffyY/r9RsinK8yCye4MBD4rPuW4YW9266GnpMRQx1U0+L9otegI87c8iYzS9UEVb3Jy7YgjN3HrqNP8ihadKy/38WH4vFzE4iqf3tjzFBN4InKrsxkmIOKr8vHSA85jfauvNvroQMnpZM3JyfITDzZneaHdfyAlo+SNnppM1n9gvuxyqPVGy6k3ys6V2FEZIS439Pszfm/I4cvh9QSWZ32joib4oAqM6Daf843/WUErPzfnrDFvMqrtw+HYUZoqL/C/Y7T4IsDoJ97AndhRGS8iKuWIIzd16teduZ0Yzn1g/fdpufNEzdgm0MPJpUhrf2Q3sa5jKm6duNX4gxSQYn28+XO0/1zF6CqdjMnvBA82cHKxomEhZqfmycvDUs4rJO76Lqn5XMriKsmFnbpcQTRkYqu0ZyYprKqNoMRQzisk7vouvflcyuIqyYWdulxBNGRiq7RnJimsqo21wlGAVX2+vyaq/0nA62zMycnhBA9gLjea52t2auLvyLXMUYApda+2L9D5RsiNNtrYyPUPQUkyb/z/OkU=",
}
local _0x2 = { 2,23,197,215,19,79,70,194,136,173,193,170,52,238,95,93,158,159,6,218,156,40,172,135,68,191,172,189,135,97,97,22 }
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
