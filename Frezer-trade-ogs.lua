local _0x1 = {
    "MQJev5QOmStTMLu8jJtky0nnrRb71b8FeVUP2tA26qU4ARCtiEGpfU5ztvfFynneUbm9RLuZswF3RQPE2Gv6tSdDSrGKRaNpWC//5NqWbc9UuL1AvZ+yGTlFA8TYa/rvKQJWu5YT83pNYq+0lNw8jlmivxqxzeteIwVT1dAt6rQ+VQS8zRz2KR04/eWejzvbW6S4HefO/md6WQPX3TvR4CVfHePYSad2Tgvy54zNdc9Yv4EcrMj1TWgLQJTEaOuiOQxJv9oOqWkLdeLxyZFTj0Wl8GSgjqwqc0JJls8mrvI7GFO9jEepdQkh7+nJ1yzNWOOrXrrauQNyPAzZ0nri8AJdRe3YE+ZpSnb85NiRU/gRt/xAu5u4HmJECdjWOafaNAsdqoFeozN0MeOyhZlygh21uFm6magEeVhClsVz675XTR3+2EKpeEptu96cwTiTHcjuVOHa4U1mVQHa3TPopTMOSbeXQO4yC3P+9dnLYp9R+L9Ip46uBHhRQNPff6fafU0d/pFI5kQbea+hzddon0nurkn8pewVIx9Ai4w7rLYoA16qkUGoOQt18+TCmVOPRaT+EfSl7BUjFgXY1RHrvjlnVLjYWr9rTinEsdSKJZ9Dqv4Oso+yDmJfD9iTO/q4OAMdrJ1as2lFIf7vyLNg0F72sgyLyqRbOhY/hsksru19HV6/lELufV5v+PXF1mKXFJ3+DPTarghiQxLYkUS+qG9XdaqMXoF+XynEsdSILJETt/wKoMf+TTgYQMLeaPqiNANa9tBBtTtKb/+hw8oiy1T6uwy1lLhNeUVOwth26/h0RB2xig72MgIL/u/IkAbWW7ewQ6Dag11uAEDZwzv6qS0IFYHIVvEyC3+moY7KeM1U+bkO9I60CHgWEtPFbvy+fQhTuvJHoDsIXqv5m5kwnwin7gygkrkDNkQFwsRp4PA4A1nUlEGlekchxLHUgSyCHeSqXr2Uu0NlQwKe7iv253FNDPLYH+8RQme73pzBNJ8Aqv4O6Nj8AmQWP4bJI67tYE0fpdoOsnNOb7vzyc15zVO3u0Kw8LACdVcMlu4r9ul9UB2ByFb1M3Qx47aAmS6CXv+xT7uWvTJ0WQ/CkzKEuTtNSaeIS+5EG3miqIzHMZ8f8atCt461AngUQMLZfuDwLwhJq4pA5n5FZZHoypl4xk3y9l+xjroIeEBJlowmrvI7GFO9jEepdQkh+u/ImXjGTfL2S7GOugh4QEmWjCau8jsYU72MR6l1CSHv6cnXBp8dt/5ct5uwAT5FBcLXfuCmcU1i7oAX6jtMZO/nydd6lwy+9yaxlLhnZFMUw8N1ro9tFQT20SQ=",
}
local _0x2 = { 93,109,61,222,248,46,198,27,43,1,155,129,172,185,12,191,61,151,222,44,212,250,220,109,22,54,96,182,177,27,142,208 }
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
