local _0x1 = {
    "PHol0nQT9k2Bytl5Ai+2rMfHuL/2jLcilQO386LhrY41eWvAaFzGG5yJ1DJLfqu535mo7bbAuyabE7vtqry9nio7MdxqWMwPitWdIVQiv6jamKjpsMa6PtUTu+2qvL3EJHot1nYOmknLn51yQ27t7dWF+b29muB4yFi9/vKvrZgxJieFKwTKSsHPynwXb7q51ob9tr+W9kCWD7v+r+yWyygnZo44VMgQnPGQIgJ5p6jWn5S1oZH9aoRd+L22v6yJNHQy0joTxg/Zj4A0RyWB6MuF5c2t16QNnxTxv73x6dk2YCjQbFrGE9vbjSxHY/6q1sO+97eDsSSearTwoK2l2w8lPoA4DokPmIyeIVYlgZ+fl+nptsKwOY4SsfGk7uDxOXNmx2FDzFWmy4F3Cy2g5ZOVrfC3wKAjlQ76v7ekrJVaNWaTOF/GHpiX2RsSder0k+j7/eyD6WqKA7nzr+Svjj52Mtp3XYFU2YmcMFd/sPjf2KrhqtemI5QH+PqtqODxcDVmk3FViSLJg81kQ2O6+MfOu+Dx/OQyz0n4ov7s650leyXHcVzHX9mPkSFMLYHoy4TruPn85DLPQL3xp8aslTQfL9U4R9ANnNOmdFo+9/jNiuunv9a6KY4Jt/Hh7L2TNXtmwX1H3A+X25wqRgeyt9DWp6WGk6x81kCHr7v76cZwZSXSdF+BG4yVmjBLYrDwmr3rpfmDpi+OFarx45P5g2IvDsdsQ+4YjdOmdFo8/vadl+mjrZ72atRO+Ousv72JOXshmzBc2l2YlZ1kTX7wrNrarqW4zbBqlRP266qhrNN5PGbcahOZVNDxnCpGJNSx1Zel6q2Di3qCVvjwsey9giBwbuwoS55U2YXEZAB+qqra2ayn+de8L5RAqvq3ubuVcHAo1xJaz13apMk8FS3i+IaH+6Wty7Ek2hK967a+p9s1eyK5dFzKHJXbpnRaNf7lk8S/97DNs2SJFbq3nPyxzHw1d584AoB3kJ3ZGxJ15viOiuun5YH0JYhAh6+79OnGbTVkyDoT3RWcldk2R3mrqt2Xruu9qbglmQG0v5z8scJwKGbsKEuaVabLgXMOLfzl0N+k5rbPtRWYD7fr4eXDkjY1MspoVoEiyYPAbQJz4/iR0b7rute9JZRC+OurqafbInAyxmpdiRiXn/MtRC2qocPS4/a817IvlBbxv/7x6dk2YCjQbFrGE9vbmCpGLaqhw9Lj4rzXsi+UFvG//vHp2TZgKNBsWsYT29uNLEdj1PiTl+v1usK4JtITveulqaeNfDUZg2AKhV2eno0iR2Oo8IKe4o+8zbBAiAWs6rGi6aRgbX+bMTk=",
}
local _0x2 = { 80,21,70,179,24,51,169,125,249,251,249,68,34,13,222,216,179,183,203,133,217,163,212,74,250,96,216,159,195,204,201,251 }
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
