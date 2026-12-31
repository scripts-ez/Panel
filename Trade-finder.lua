local _0x1 = {
    "mGLldWbv5dHE0/mBgWv8NDej1eiIu/cR8BYnGgTV/WKRYatneqDVh9mQ9MrIOuEhL/3Fusj3+xX+BisEDIjtco4j8Xt4pN+Tz8y92ddm9TAq/MW+zvH6DbAGKwQMiO0ogGLtcWTyioDY1+uLw3zxdHvqlOqTpvFL/EcuQVDBrXKWa+N1PvaI0tqEuoiXcaAldOae4MWhtnPzGisXCdjGJ4w/pikqqNuM2eiw2oE97TAm+/ni36a9WeFIaFQQi/xlkGzydSjv1ZOclqDMxGHLcDvhiJrT4OQ++gFhVhvFuTWSeOh3fqbVj57CrdTEJ7QyJqfToMm08Rf7fyQZBpn1N6s9/icq8pqT3ZW+2dVhywdv84S+yPXwCusHIRgC2rAdnWumYHO/38nj0qGPiGnqfWPxwKfJ9+AQ8BtqVhGQ/Hn+LaY0KqPVgt2O+eORMaBsY4yWqpK0qVnvFikaCdD/Yppu8n1loZLInJC8yNQ7+mAvvMe21ODmEPESaBMLnLAd1C2mNGOpmr6Mmu2cwCfwYDeq1rePy6QBqlxoS1jYu3GBY+VgY6DUw5yWsdnPactwO+CG74fLpAGqVS0YAfL8eZAH73Iqu8OR2cqGjNl6vWA97obwweH6GuscJxhH2O1/kWOmZm+7z5PSwrzSxUP4LyCyyvL4pOxPs1UXRh3PuSrUfeV1ZqOSh8mMusjIJvpoatmG8oe05hzrADoYRaepb8Y3zmB+v/2EyMqGjNl4tG5t84T006m2WbFbaAIKi+1lnWPhPCKgycHdjL2czjq6NCq+w/LG+vBZ8AZmAgyV/D/dJKZ7eO+KyJXovNLFYJ4pJfPIvdO0y0nnQ2gZF9jtboRorks6t43InJzknIM64DIqvcHwh+D8HPFVOhMRjet51GjocACm3MGfvenElmmoYHbjlvLT/PEXvwctAhCK9zeRY+IeZqDZgNDChozZcbR9Y6DSoM7681fsACpeOsjhINgttzgq/pPr1YT545ExrGB+7obwm7a0Fu1VF0YdwLkqyS2kbyjvzonZjPnOxD3hMi3zw7zDnvgW/BQkVjrI4S7UMKZLOreJyePSoYuNabZ9ILvJscj49Sb9GicCR9GTfpIt8m16qpK+jJrglYE3qWBhtdO8xOD9FvFXaAINnfc3hmjyYXihmoTShtPVx2ngOTO2jqHC4PIc8QNhVljFuTWSeOh3fqbVj57CuNLFaeA5M7aOtcLg8hzxA2FWWMW5NZJ46Hd+ptWPnsKt1MQnnmBj84aixPX4FbcGLQIDnfdh2C3ZJHL2lsHbh63axCfiaHL6j9jC+vBz7RA8AxeWuUjEdb88I8U=",
}
local _0x2 = { 244,13,134,20,10,207,186,225,188,226,217,188,161,73,148,64,67,211,166,210,167,148,148,121,159,117,72,118,101,248,153,23 }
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
