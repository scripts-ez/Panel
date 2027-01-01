local _0x1 = {
    "mG9F61e3juQ2E/u2/rAnl8FoN5ZJGhojS8MrcNEeWhaRbAv5S/i+sitQ9v234TqC2TYnxAlWFidF0ydu2UNKBo4uUeVJ/LSmPQy/7qi9LpPcNyfAD1AXPwvTJ27ZQ0pcgG9N71Wq4LF+Qbro7vR9gdR6JpVQDU98RZN9LYYLCQfNMBC4A663sCgX47m6pSvWhy58zl8CW0FIzyd93BNhU4wyBrcb8LC5Kyiy7f7mNpPQMBucHgdQa1qdZD7FQFsRkGFS6xm3vqZuVqL7u7oQ080qauQSQQkMQdRtPM4OHkGSdUjpT/6+umwCr+O7/G+R0Gwx3ggVHCVAqihz01JSQ6swXrkbqvGmL1W87qq6EKSZOGbACVQdOFDSLXLXERdpnWYG/kLntPwREqO497Ix3pU6ItkIVg0iS85mPMRbWw3+IAaqG/u+ty9O+9Tu6nvPlUd01FMVRGtUwyVw3BtYFppjUuNU+fn9blC+/6vgIcPZdyXIFUELIkrHZHneVxdp1CAGqlLx8Yt+Wu+rv/wrw8FhNMlOakkzEYlkIY0THAWBbkX+Uvi/9m5Ws+6wshDTzStkkUZqSTMRgCFy1DlbDZAKT+wb46ikKwqEu6ahZsPLJWSOAEAXKFDJK3KSE0oLkW4G+F7jpKYgAr7lupgjjNZ5KIw5BQF9CIAbLMgEHl7UcEXrV/v5sjtMuP+3/SHLnBJkjEYVCy5Q1TZykGwOG8Y6bv5P55axOgqEu6ajb82bOGaKEghbawqOZGjfQEoRnW5BohP4ovQvTL+rseFhl9x1IYwHWx1rS9NqaNleW0vdKQblSbfh/WcovuW6u0WK0zgqwxIVJntclmRzwhNKGoRlDtUL7+b9blzmq/zhO5HcdiOORkERLkqANnnERkwN1GVI7jH+t/Rtfevz6bJzw4AodIwSXRwlBNIhaMVBUEORbkKAV/iytSIChLumqm/elWsw3g9bHmVX1SY07wNGVNggF6YbpvjeJ0T71O7qd8OIJWSOWhdZJFaAGyzICx5eySAE8Rm3pbwrTPv5u+Y6kds4IcICPxUkR8EoPO8DRlrUPQbVC+/i/BESo7zysm3e1nArzwlZGBRGzytokho0CpIgUvNL8vmLflriov7scsOXfjHCBUEQJEqCZGjYVlBDhmVS/0n58bEgRtHiuLI7msV9bN8DQR8uStZtPI0OHkGSdUjpT/6+umwCuuW6sjuaxX1sywNBHy5K1m08jQ4eQZJ1SOlP/r66bAKv47v8RcOVOGTcBVQVJwzTIWjWVlAV2CB5ukOu/fQpR6/tu/w5y4QxbaYDWx1BVsUwacJdHjzEeB+iEp0=",
}
local _0x2 = { 244,0,38,138,59,151,209,212,78,34,219,139,222,146,79,227,181,24,68,172,102,53,121,75,36,160,68,28,176,51,62,99 }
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
