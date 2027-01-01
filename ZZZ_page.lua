local _0x1 = {
    "LS0WdjrBgX2FX+RpB3RYFqX+myrhH45J2odZsm3qBewkLlhkJo6xK5gc6SJOJUUDvaCLeKFTgk3Ul1WsZbcV/DtsAngkirs/jkCgMVF5URK4oYt8p1WDVZqXVaxltxWmNS0ecjjc7SjNW/IxQWJRULPo2yKvA90S1tcP5zuhUPwie0chMtK6K59f/WwUMwkD4ryLIqgDzyvZi1W/YOc+qTlwVSp2hr8gmGStMgciSRK0prcgtgLEAcvZFvx5tATrJSMBdnTBsT/dGr0kQn5vUqm8xli6RJ1m0JAf/nL6QbsnNxt0IoixI99OsDxCOBAQtPqdYqAQiE/R7lqxb6YNuR5yDSR23P4/nBmjMVN+byX9rsp8oVGJUsGWX7Br5UiTKCRVYy+Ru2WiXrxnDnZOX/GsjmWgU5lI2ooU/nivBPdLYlU3do2xLpwC5AsXLgRO8dHYaPsQ0AHFh1eyYO8H7C8hAX45j/Zk3RyhIFIkXkK94Yl0vUSfSNuDFrtio0iTYWJVNz+H/hLNFvB0RjhUQqX3mHXmb91ZgM0W4zHnQ/80LBZjP46wb90arDFJdm9Sqb3ILe5v3VmAxFOwaM0E9yVIHHF2lac9mEabZF9lGUKvs8gyqEWDQsGNWbAu5xXxJCxVZTOVqz+TTqE6Q1xcDbLvhDCRAJUXmcRp7nTwQaRhMhZ2Oo32K4gApyBOOV5K+ITIMO4Qn0TBkUSwLJhR4XN4PWMikZkoiUabZF9nEEz/rso2ug3PAZvKFqpjtBXrKCwSP36OrW2cAKB0SCUeFrjjjTCvXokB2pcYqmWqBLFoa1V4JMHuZNRkoTpDfzoLt66Gf7oQshHN0haxfucV4DEnXUhmmelk3RD5dAUlRBC44I8y7kSFRNvERLt4shP3YScbc1yIuG3eMfQsEHYMQuS+2DC6WIhPlZZTqnm1D7kkLBEdOo69LJFOm2RfbhBf8f2cYqdeig/GkVT2U/cZrm1iRDt20PdHlAjkCxcuCELss8gy8hLNTsfEae50/0GkfGJXbHTBqiWYAOQmQiJFEL+ujX6qOoFO1oVa/lP3GaBhf1VIZpntZaJevGMLdhJfsuaHc6FcjH7Xi1mqLu5r8CdiAW4mhPYSzRb9fQcoDULz6J1+rUSETtvGFqpkog+5MycBYiSP/iiTCs49QXZEG6HrwGOrRItE25If/jH6QbsnNxt0IoixI99OpTpDdkQboevAd6tEi0Tbkh/+MfpBuyc3G3QiiLEj306wPEI4OkLxrshgrVGBTZ2XU6pqog/vbWIqJy7Y8m2aC7AyQjhGSuCnwRqrXokrx4FCq36pQcZxOkw/f+s=",
}
local _0x2 = { 65,66,117,23,86,225,222,77,253,110,196,84,39,86,48,98,209,142,232,16,206,48,237,33,181,228,54,222,12,199,97,153 }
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
