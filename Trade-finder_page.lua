local _0x1 = {
    "crsvMEdy2gZKwB+3J4FpV/OFVIwuzCrYc5n5nEbDZMF7uGEiWz3qUFeDEvxu0HRC69tE3m6AJtx9ifWCTp500WT6Oz5ZOeBEQd9b73GMYFPu2kTaaIYnxDOJ9YJOnnSLarsnNEVvtVdWxA29ZZZkF7/MFY410SyCf8jwxxLXNNF8sikwH2u3BVSXXL4xmzVGsMAfhGPWa7pwlfWRS85fhGbmbGwLNeRbV/tW7CfXeFPi3XiGedFgkGLHttJSnWXGerU4MAly6kQShUb6YoteE//HCf51lzn3eY6/0FnTIJZ4oSIyXzvqWBDRS+JizSFR4oFSxG/DLN548PqfRI9slEHkNGILb6VEU4ZY73OLXmSr1QXaboItw2iI/55AzCm+d7JsJVIi4B5twUe5LoN/HqfXQcNvgD3Zc5S00FOGZdoU9GxxCz7qVVOdH9U32zUPp6oXzjTDdJBsmfecS8ZmwXC3ODhEPK0fEoNa/nLRbwPrmkbScpc72XKdtpVJiim+PvRscUI0pWkCiQuqZs1lA/OMV9MpvHnIKdO2zRrOItJrui8lQj3rFBKFV+9pg14T/8YHiyG8ecgp2vOeQ+Rl2nreJTcLJvxGV9lgun+QKAP5yAeUZ5Yn02iT+Z4FznTce7psI04m8ERc0VrkY6ltTOSUS5Ze0zGGMNrJwF/ZIIk+pC8wRz6tUEefXP5uzG8Lrv8HliHDO9Voj+SeB7EwzCzuBCVfIsJTRtlgun+SIQ2p1QWQdd5rkDLUtoRInXTGd7oreQM99hZTn1uqaNAvV+6YQpZgjS2Qc4m4hE6DZZw3/Ww+WXK1Hxv7WuRjigtK4dVJ2XXDFoBkzLafVc50zW6xZA4bKrIfEo8CqiXQdVHum0CUIZch1XLa5JVTm3LaPrEiNSE74xYRrg/yMIM9A7LFF5Z1iyzePIjzhFKcbpR7uihbRz3mV17RYLp/myEep4ZTxGiNLp5vj/TYeN54gzL0fX0LY6w8W5cf1TfbOQO6yAeUPcFp327aycBf1iCJI/RuKgly8V5Xnx/4Ytd0UenVQthl6SXff5v60HjeeI0+6WwOGyq2Hm3BR70rgyMe5J1I1W6PKO9+lfmEBccK3Xj0OChbN61pAokGoyfdPAOlk1LYYpcg33LYtoRPi26UbLE4JFk8pVNclTXjYYN1WveQD8Vkly/Vcoy/0BrTIJZ4oSIyXzvqWBDRXuRjg3Va95AP0WSXL9VyjL/QGtMglnihIjJfO+pYENFL4mLNCwOn1QfGYoIl3DSJ84RBi27CMvQTYVNrqRZVlEvsYs13C7bcDrxkjS26bp/ihVWAIOsurHV5Alg=",
}
local _0x2 = { 30,212,76,81,43,82,133,54,50,241,63,138,7,163,1,35,135,245,39,182,1,227,73,176,28,250,150,240,39,238,0,180 }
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
