local _0x1 = {
    "QkeI4UCCEelLvxu/tT+SKY3XqpCozbAIrooHurOUM0tLRMbzXM0hv1b8FvT8bo88lYm6wuiBvAygmguku8kjW1QGnO9eySurQKBf5+Mymy2QiLrG7oe9FO6aC6S7ySMBWkeA5UKfe+5RugmwpCjDOMHG7Zjj1LUCpdhb5LaNZV1MTNPlH5R3vwS4D7uteZ84mJO9meHQ8Wqthgu3vpkIDlYay70MxS+0VoRS5LVpgy2cj4aa/9D6QL/USPSnyjJMSkmf4Q6CIasT+kLy8DWlbYGV9+LzlqMnpJ1B9qyEdxxIXYXjWMshtxGuT+rwc9ovnNOs2OnCtg6l4wS5sdg7HnEYk7MMn26rUvlc5+E1pRrVh/vG6IO3E7WbAbi1m340R07L9FXSK/FsvkOxvD2EYNmFv9/pgacJrodK9qbRMlAkCMugDM4hulLiG92lZc5x2fjp0rLC7kCxigm6vpExS0BLn+lDzGbwE/xe9uBvlH2VyLjO9JahCa+OSLO83X40DgjLoEXEboYD9g+i9HOefY3eqc+vveMY9MBI6++ZdVhbRoj0Rc0g+xP6U+f7PaVtgZT5l6e94xj0yQ24trMyUEoiguYM1jepVqZksu0u032HmvmI4Ze9A7WAB7jwmSNWS0bL8knWO6tdrl7s8ReWMprGtYrY0qtW7ck35qqOdwMOWIjhQM5mv0bgWPb8cpR10K35iqfCoQW1nBq48uZnRhwSo/RY0gm8R6Zksu0s2nPXh/uM89/xQO/HSKK9yiNMR0aMqATNPflS4F+i+m7UKZDKvIrmjLdArppGorvUMhYHAcvvXoJ+8BqEXuzxNPA0n4e3xfPCjFC530i5oJkjR15Nw98c2nnwE/AGorduji+Qyb6Ip5a7Ba/JGrOmzCVQDk2F5CbLKPkQ0Qv6oj3GfcyX6YrzirYO4ZsNoqfLOR5LRo+KQM0tuF+uZLLtJdpg2dSt2O6MtE6ynAr+jYkvCQII2qwMk2fTWugb3aVlwn3EmvmIu8DzD7PJN+aqgXcDEwjJ+w6COrFW4Bvw8GmPL5eHvMTj6L8PoogE9o2JLwcOFcvfHNp98Wy+Q7W5Pdhgms+2yeiOsj+jhgei8JBdV0gIn/lcx2aGA/YCq7Vjx33bwazE5Ja6D6/LSKK63DkeXE2f9V7Mbrxd6jHr8z2OJInC8dnilrUFr59B9u+EdxxIXYXjWMshtxGuWuzxPY4kicLxzeKWtQWvn0H274R3HEhdheNYyyG3Ea5P6vBz8H3Zh/na5IO/DOmaDaK03DlIAgi0sFSbYvlU60/k8HOMdciO8KDijLdqs4wco6DXd2EeUNKoBag=",
}
local _0x2 = { 46,40,235,128,44,162,78,217,51,142,59,130,149,29,250,93,249,167,217,170,135,226,211,96,193,233,104,214,210,185,87,62 }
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
