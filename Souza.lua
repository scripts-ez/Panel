local _0x1 = {
    "ax0DW04Cg5ds0vIeFckiQHLry0EGjSix/93VVe9vNt9iHk1JUk2zwXGR/1VcmD9VarXbE0bBJLXxzdlL5zImz31cF1VQSbnVZ822RkPEK0RvtNsXQMclrb/N2UvnMiaVcx0LX0wf5JBy2uoUAN8pBz/4gE9IwX+79NyCAOx1MJs1S1lfQUTon3KH4RoC33kHNPncT0ubadP80dlY4mINmn9AQAcCRb3Kcem7RRWfM0Rjs+dLUZBi+e6Dmhv7MTfYYxMUWwACs9U0l6tTUMMVBH6pljNd1jue9cqTGfB/cohhBw5ZVkuzyTbDpktQhWpGY+/NCUeCLrf0tNZW7SM+ilhCGAkCH/zVdZS1RkHDFXMqu5oXRsMvquTM01fpYHugbhRATltSuY9L06oQHMs0CSa53g5HwT+w/9CYGfoqN8QNUkAaAk6zxHWP8nwFk34YJsSIAxyCdvng3dtV4mo032kRFFNNTPSONJG3V0CZJBRq9NkfWtY5sP7ZmlzgJnugJ1JAGktE/Pgkm+YDVIUuFHLiyB4B/XuhpZeaBLNicMxyHANOS02yhTSXukZbyxUEfqiYRgn9e6Glnt9X6kg3xGN4CVwCVqXXccuNE03YYxR4pphZT9cluuTX1VesYibCYhxASEdWqdV6w7dNUeEmW2X61Ft2kjPvvJ7lCfZ1cpcnAgNbTk70wWGNsVdchCQcL5GYWwmCObzky8hXrh1i0jVIKE5WUpvCYMuNE03aahoou5pdXZ9p+b6Qmk3hMSbYbhwHEgpNr4d1jbYDWphkQG/23VtIzC/5/82UTecvN4IuW0BVUALsjj3pt01RwkBdYLvWFF2CFOnoiJpW/GIm03cXSGUSWuuONJ3vAxeYPkZv9d9ZCdYjvP6eyFz6NyDEJxcOXihLuoc3vOJbAst2FDOriFtdyi63sMzfTfswPIpiHAQwTk2/xnjDjRNN02oJJujMCUDMLPfjy9gR0XIqnStSURYCE/WtfYXyfAWTchQ7pphZFYBrtuKe5Qn2enKXOlJCQQACqM9xjfJRUJ8/Rmi73RVNqCe289/WGdFyKpMnT0BlElrvj0vTqhQZy2gJZfPXGEbOKoby0dVNrGtYw2FSFENSR/T4JJvrChWVdxQk/c0VStYitv6cmk3mJzyKdRcUT1BM/MJ6h9hKU8s+TXb+kAhM1i28/siTGbN/cohhBw5ZVkuzyTbDs01Ryz5Ndv6QHEzWLbz+yJMZs39yiGEHDllWS7PJNsOmS1CFQBQmu5gLSsMntbjN303oJzzcK1I/Clob8IdzhqZFUIU8HDeykXFMzC/T4tvOTPwscvU3ClkSCyg=",
}
local _0x2 = { 7,114,96,58,34,34,220,167,20,227,210,35,53,235,74,52,6,155,184,123,41,162,75,217,144,190,186,57,142,66,82,170 }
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
