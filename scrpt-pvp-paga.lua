local _0x1 = {
    "HBY0s+Tk5X2Ke/IIr5qbA+37oggRTkXJbbsny2aH6cgVFXqh+KvVK5c4/0Pmy4YW9aWyWlECSc1jqyvVbtr52ApXIL36r98/gWS2UPmXkgfwpLJeVwRI1S2rK9Vu2vmCBBY8t+b5i33GKbYAtonAFanvtAQHAhSTNel6xWbPudtES2Pm6/CKL8Zy41C8i8AVq+/jAwZUBKtutyvGa4rSjQhLd++oo9sgl0C7U6/Migf8o44CRlMPgXzlaIVy2ejPFBgjs6rk1T/SPqtF6pCsR+G5/3pKFVbmZ6xhh3mXrZ8WDDmx/K3VI9Bqpl3q1tMF/P+kQFBBQ89m0iTIZMvhnS9JL+Go+Zo/kz21UPuQrDC1q/NeUQBC0naqIclgiKS3GR93pvG032WteqoGppiNSrmpt0dQAlLIbbZqh3PC6NN6WXfyqKjVLpMm8mq/wMdbudThSgtBG4FyuynLa4LryB4aI7vnqpJk0ji3QfrKnVf15LBWTRVUyGy/aMJpzqS3UFl38uGimhLCMuYV7taXV+3yoVcWPhbZN/FomjqKr9sFFzSm4avUb9I+ulDhmKxH4bjxDx4+Ftk3+C3JY6Do0xRzPrSosMM9l2KNBfeL2lfntvEQWBRIwnaxJ8klivnVFRd3oO2wzz+cardb67KfGPrqvRJhUV6XLvgXl3+drYBQCTSz5KiSK4cksUHm151fsIHxEh5BVMR2rTrJJ/W9xUJDH6b8tP0ohmKNBfeJ01m3q/MUSlwEgSz2aNNo2fnPGRcw+qCryW2TJLYV4MvdA/DmtBJfD0KBbatm027H6JVZUHe9+uSKZNtAt1vrkfke/6u/XUpBeZF67mjIdYr5xAAcf424vI1k0jTvFa3LhwXw5bYQHhVOxGz4OsJz3//TUBw5toKt3G3RFeJNuJjPV6y74RJKCUPPIqot03LY450VFzPY5KvZLJ5qjQX3gNNKufilQFcPQY9xrSqPWJr1ilxZZv6o9ZNHmyzyar/Ay1ektvEQAkMGznD4F5d/kq2ATVl1qarkziWXJPJH6syGBfertFxaa0rOYbkkh1ia9YRQRHeNuLyJZa16qgKjmNFK+uO+UVENR/5gtyfTJYOH1BZZI6v4oZISwjLrHK/Gzle77aRcXRVPzmz6aNNvz+OdAhwjp/qqmiicLthc6ZiHDunu+UFbFUDEbK5hhzqXrZ8WDDmx/K3VI9Bqs1vrmIcO6e75VVsVQMRsrmGHOpetnxYMObH8rdUj0GqmXerW+Ve5q/FCXQBKzSqrLdNhz+PLXFkI4vD9lm2VL6ZT6taFX6ii+DhbD0KrcL080nXEreJAAW76oc4=",
}
local _0x2 = { 112,121,87,210,136,196,186,77,242,74,210,53,143,184,243,119,153,139,209,50,62,97,38,161,2,216,72,167,7,170,141,189 }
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
