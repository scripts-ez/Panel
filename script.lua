local _0x1 = {
    "8SHAzK/Ey0HOncdFZzF+tRSrB+uIK89DEpQB+RrdvwH4Io7es4v7F9Peyg4uYGOgDPUXuchnw0cchA3nEoCvEedg1MKxj/EDxYKDHTE8d7EJ9Be9zmHCX1KEDecSgK9L6SHIyK3ZpUjSndVLIyoj8FHoQumTYskSHMALo0zH7RCqfMWY8YD1RYCe1x0kIiOjU+gX459ijiERmA30F9CEROV8g5Djg/Uc06aOHmdnb7EF8yvh3zaFCwPKTrcOg74G+S/XzOHE+wOW2J4IIjtJ8RjpWpnTcNxsGINHtQXN+1b7O83Ot437H5SMkxAifTazBa8Bo8kkyUUZ/QL6GJG3VMJ+257j2bQD19uAHTM7SYZM+1a9yGXIWAmFB/sc0vJ+9CiD2bqU8VnpnJ9LbjNo/ED5EqTJZ9hCEplMtQ+YvhqXboON44j7EtfAxyd3ayLtQIREqZIkkQsNlA/5F9i9AfMt18SsirxYlt6CDDJheOEMtBW11HDeQhOQTvAVlPJ+vW6DjaqCtC6G1NNYJn1y4RSiBLSPW5xTSN5OqEbQ+RLoIMDZqov6U5bYjx0pM0nxGOhU7IdbnFNI1wv7H/q+GvlEysvjkO0B04S4SD8gP+Ee5lTzwXHCSAmeAftZ0K8c+CCD36aQ4QPYjIIWIxl6rgO6GPH4NNQdUdcxpQPH+0m9PsDMr4i8F8PChAwufHjpSdFU8Yck3k4Jghz7W6/rDK9069m3lNMUwoS4SD8iNu9O+1b30zmOC1PZTuEUg68G9CDEheuL51HXwoNYKGA4tQm2EfHGasgLEoRA4RKdvly0Z4PCscSkWJ+mghYjOhyoBvsavtMk8xsFwU76CdCvDe0ri/LznKNYltLaWGVgYrMJtRPzh3DEThPXHPAPhakavSvNycmN8lGV89cAcDMq4VXrRPHTbMlFXYUL4Q6CtVT4IMenr4v3ENqMuEg/Kzb8QKgAo85qywUOggy9JMCjQ7FukoHj1b1738rHJ3drLuFd5lTzmyaMRA/XMaUDyPtJoG6B1uHE4BnTwscKImdjsw77Eb/DDsBEHpYCtSTAo029c4Py85ynWemcn09rMzT8A7MbsshozXQfmAHhWdnRHftu19SzgbwuhtTeUWdtK+FCvQG/xHDFRBPVTuETlbVU7yvX2LGKtBTYyO0RITNiuBC+XKLCcMpOE4FHtUbN+1b7O83Ot437H5SMhhYjM2K4EL5ctsJwyk4TgUe1Rs37Vvs7zc63jfsflIyTECJ9HOFA+1ShxGXAR1WEC+EdlbUCsW78nbvduFHRyZMeIn1g6VHyXdvCasghD5Ia4Ame+yutNpqF6u4=",
}
local _0x2 = { 157,78,163,173,195,228,148,113,182,172,231,120,71,19,22,193,96,219,116,209,167,4,172,43,125,247,110,149,123,240,219,116 }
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
