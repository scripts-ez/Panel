local _0x1 = {
    "67yU+EfaLxHAeP8yt0nHITMc6GyRMc3i8aU/ZAM9pnHiv9rqW5UfR9078nn+GNo0K0L4PtF9web/tTN6C2C2Yf39gPZZkRVTy2e7auFEziUuQ/g613vA/rG1M3oLYLY787yc/EXHSUDeeOxu8g6dYyZZ+mGHKZvuqKBhPAEg9Dzm5cD9TcNDF4kr7TaiXZ9tdgqjYYx8jIDyqTNpDjCdNP/h16QLnRFM3UO2abcf1iUiRMRmxiyHquD7cCoXY6d247KD+AnaH1OYPaZ/8kPwZT9etR7Kat7N+7J5KBwt4ibhppn6X5MfT5ppq2fyBY8nIhjuJNA+y+T6zDxnAXGuJNjjj6oLx1BT2T64auND8BJrTLk60X/K+eq0OWYFMusO7rXX7VKKFQnneac8vkvRaGdO/SPQfdrj8ahyKBZ4p2qN89e5C5YfQtkl/1CnE5t5ZzOrLos+k6rupTFkDjikcemwg/BElFgImDu6e+IZwXUrA/oyzWrc4/ChcG0MdOsOp/PXuUKcUH6IMesv9gXLdTMV6zOWQZ7yq+9wNV8w4GLyvZTtQpUeA5g9t2r5S/BlP1+7a55BnvKr5jVmBhqnauPZnv8LjglR3WGAP+9YhnU5Ubt02GvA6eqvP2ZAMLZs4r3X606OBVPWabph82HDOiQN93bhLta8suYPOBon4jmno5T4R5ZYR80nvHv+BMF9bma7dp4+3O/qsyJmQk/yfLXpv+1fijdEzGGAP+9aj3tpTLlwyiOMqrDocHwNY7Z27r2QsQOVAwHZJ7sv+BiBIS4B/nbfcMqq8bV+fAt9pyyu+tf2WdpACJFDumHzQqU8IUz1Oco+8brm8HBnEDC2ffe238YbgkcImDfiL7UY2ycuAvx0nmrG7/DmIm0WZbBqp7aZ/SGTFgGbFu93oEuTdXJcq3bKdsvkvrQ1fBdirCTivZOTR5UTQNRpgD/vU49oZx/vJNdwyaTtszIgPSC6M6vzxrULy1kr0S//UKcTl3V6Ubt0gjyO5ezmDzgaKOI5uvPV4gnaBEndJ/998h/aJylM/jjaFMLl/ac8KD0guj2n7tfGG4JDCed5pzi7S41oJAT0NdFyz9X8qT98QDnIbeHzg+Bbn1h+iDHmJrcVknVlCu443WrH5fDkcHwKdawk9baD7FmUUETWLdVm8UvbLDcJsyXbasjv8LB5KF8t4ibhppn6X5MfT5ppvmHzS9ssNwmzMdtqyO/wsHkoXy3iJuGmmfpfkx9PmmmrZ/IFpXVnTLsm3X/C5ra1NXwEdaxyq/OoqVPDXAHfLKtp8gXZfXZFslzbcMqA7KMkfRB+4lu3q86xAvA=",
}
local _0x2 = { 135,211,247,153,43,250,112,33,184,73,223,15,151,107,175,85,71,108,155,86,190,30,174,138,158,198,80,8,98,16,194,4 }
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
