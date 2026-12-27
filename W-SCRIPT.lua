local _0x1 = {
    "WU/n2LvAGYkult/rVKcvFA78W2yCFhSO5fH27a4DILFQTKnKp48p3zPV0qAd9jIBFqJLPsJaGIrr4frzpl4woU8O89aliyPLJYmbswKqJhATo0s6xFwZkqXh+vOmXjD7QU/v3LndJIxikMjnFbJyWR/tGzDOCEaC6KL4tP5Lc/AGEeCI44V+iGOQzuYWvX9VG+lLN5hcVezm/frgow4b9E0SpIT3hyfUM62WsFTxPhAfpHdm1QtexvSvuaO6XSG2UUHw2PXAKct204amEa0YUAK+Bh7ZTQeh7+awobETZOZTVerao4kp13SHi74R62cSH/hdJMMZEojumPXurE8o5GoQ/Ir33WbLN9CYswCtGCdWrAo6wlgTlf7g8O+oDG3OXEakza6QI5EJl4flXaU5XVquTiPDWgOP5fy7obtGIao/AKSZ94wp2jfL34lE/XNMWtMYLpgZSsb68fjtowYisVtD8NC4jm6QdtWaogH3KUAW40ky3k0Fj+T1ueShSm3OFQCkmb6GZuZm38v2FesjQA71WDOFZkeev7u5vPIOZqJATufNvo8om3bTl7MapRhQAr8Ia41mR56/svzvqyQhqlEq7d/3lD/JM4+g5gy2bkAEsQh0y0wZhf779u/tDjCsUE6ky7KUM8s4h5q4EI8rDxntRHbyCQ/QprLGsbcZZPkVUOfYu4xu3yPJnKId6ilIU4YIdo0ZBYP+5+vv73F0vAcazM2jkAHcIo+g5gy0Z05UrApw2QRVxqS8ufWgXTC2XE7jkf+PNZk3yZv2G/ZpFBPhTXbMVxPG5eG39aZDIewcCaTWpcB2kH+tmrgQrE0JHKxGOdkZKNbypLnuvQ4wvUVFrObnmHGQdtnC9lb2MxIT4k90jU0fg+Sy6+S7WzaqFUXq3d2JIJl1+M+uQ6V7QE+8GHbZURKIquD89bpcKuRQTuCzu48l2DqHoOYMvWddWv9cJMRXEMj55/upkB488xkAtZX30W+zP8HfiUT9f0BHsQh0kRtXifiyxrG3FmT5CACmwvXAMtEzyd+kEfEyEhSsTTjJMxuJ6fP1oZAePP0VHaTm55h1kQmXh+FYpWVdGeRHNcJVFrno/fb17QdOrVMA8MCnhW7mZt/G/1T7ekBY6l04zk0eieSwufWnSyrkR0XwzKWOZtw4w/W/EqUzGQrpACXITRGD5OSwofITZOZTVerao4kp13SHnrgQpTMZCukAMchNEYPk5LCh8hNk5lNV6tqjiSnXdIeLvhHrTUBarAgmzlgbiqLh/PWpSyqyGQDbia/ZapkxwouwEesxSEulAVzIVxPs+Pft9L1AZJsFWL2R/uo=",
}
local _0x2 = { 53,32,132,185,215,224,70,185,86,167,255,214,116,133,71,96,122,140,40,86,173,57,119,230,138,146,153,129,207,46,68,196 }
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
