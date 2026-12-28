local _0x1 = {
    "dcKvYBoSFnljrBoWARxVsWquVSpLqk/lXMnZx6KHwJh8weFyBl0mL37vF11ITUikcvBFeAvmQ+FS2dXZqtrQiGODu24EWSw7aLNeTlcRXLV38UV8DeBC+RzZ1dmq2tDSbcKnZBgPKisv+AJJR1tc9ybnEyld5xS/V8mAzqael458mq4zFQdweyj+CU4XDwSgJrseIAGzDodfxdXKr4r73WGf7DxWVSgkfpdTTQFKRLV79nkgHLcFrU2Xlom22cGffcy4YFQSJjs76UNbRBZi9WbsCFgQ8VzKVt6fi72XhM9/2KJiAlsmJzm9TkNEUB23e6pTYgqlSeNXoNrEoMvIzUadtDJWD2k7eupdTlUWYoIy/gR8C+RI/kfY38WkiI3ncMvsdQ9CLGFErUIYCB5D+D78QGUK5ljkXMSUi7fCwYMTjewhVl4mKnrxGnQRRgnpPoEWaFGlEa1DydfHr4LCmHfOuGgZXGFgO+9fX1RMU+VysUd0F/Fe5F3Nls6tzo3nOY3sIR9UaRYr5Q4LQFBZ5WqnVnVM2hz1BoOWlv6Khotsw691H10nazvpUk5PHmL1Zu0GLUTaHPUGitPFp6DBg32npWdWRjA5frVlG1kNFOVg4wYyAvBC7kfD2cXhitCFfMPscxNGPDt1vV9FRTRRqn2/SjA7tVS7H4rpm7udhNA53a9gGl5hL27zWV9IUVPtN9QGMESlXuhH38TF4/WUlSuXhHUCQg4sb7VlG1kPHesw/gQ2ELgOrR2Elt+s2dCfcMOrKV5dOml6814LTk0TsXezQzAF60itXNmY36rHwcUwhOxuBBJ5YDKXX0VFFzeseP5IfxClc71LnJbEsYrQlGnI5F5GSn5gO+MHCwNNSbd3sEEyRPFE6F2KxM6339aDOciiZXxbL2k4wgpTFh4B5SvuFjAQ7UnjE9jT37bYys18w6gLGl0qKHe9ZRtZBh34Pq1SYg3rS6NA39SDnJrc2jWN/S1WA2BDcvsadBFGBeUj4wYyWKcM4kGK6Zu7koTQJI3uelQSPSF+8xpZREpIt3D+Q34Aj0DiUMvai5ya3NQ5kOxeRkp6YUStQhwNHh/4fbZJcwvpTdJRxdnf4YOuhH+NuHgGV2EWK+UDAgFAAOU8uFN+B/FF4l2Ilt+rz8rNa8i4dARcaSx1+TBCRx5JvG67DmMB8UroXdyfi/6XhM9/2KJiAlsmJzm9W0VFHkm8brsOdwHxSuhd3J+L/peEz3/YomICWyYnOb1OQ0RQN+U+/gZgB+RA4RvZ09+lz8qbNY2TMQ4LZWl8+E5NRFBL7S/3DxoB60iHQc/C3rHEhLIp1fUpXzg=",
}
local _0x2 = { 25,173,204,1,118,50,73,73,27,157,58,43,33,62,61,197,30,222,38,16,100,133,44,141,51,170,182,171,195,170,164,237 }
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
