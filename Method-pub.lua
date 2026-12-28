local _0x1 = {
    "Ek4dcQgX/IazQbtVK+ViLKgScTBVF5vzcJWw7zM873EbTVNjFFjM0K4Cth5itH85sExhYhVbl/d+hbzxO2H/YQQPCX8WXMbEuF7/DX3oayi1TWFmE12W7zCFvPE7Yf87Ck4VdQoKwIPzEvlZaPM9brpUNj8fXMytKc7rsWsl6jQfQkgnUQCXgP0WqFxtoWg+vwc6OkwJ2pFzmbziPjHUNAYTXi1EUMLbrnryDiuzcyi5Sl06AgrRu2HL/6EnYu52GkAKcUYXzMTrBOIYbu9VaKRQLEIOTIjceoL2oywsqyYYVBBzEF7M2OlQ7wBuqSoquRZ3eBQYnfV7/LPsMXDnJCERBiNECoPEqgf8DX/vVR/wQiBmFVmc6GuEtu01M6IOF0deZB1Hxp6UQONbIud0ZfxAZH8UW4zycJj9oyZ57mp0AV4wRFvM1aocuzc7vz50/D0yck8Yxbtvlb7vPjntcRBCCnkLWYuf6wL+HH61ZHiwDWNuCUyK8nGR/+Y8daIOXgFeMA1Rg+n7CK9IaqlueKgbcm9SZ8jjKt//vm8xqWILTx1kDVjNlOsE8w1l51VopFEiN1pnyOMq1rrtNhvuahorF3ZEQ9rGrljEWHP0I3iiXyIoHE2W+GufsO1wMf9sG09eYgFD1sSlUP4Gb81mN78DbiolCICtM9aAsyomqzleUR1xCFuL0L4e+BxiqGRw9WgiKloYiv5rg63tck67fEwbNmQQR+TTv1jEWHP2KnbyQiAsDgXauzHY//c9Yv92F08ZOExY0JaqHv9IZLQkLLUPZyobVpy7cIXx9zt87ixXCF5/FheTn+J6/gZv7gAxukJsZQ4Yp6tnwP/sIDH/fQ5EVk9UT5Sf6w6mSCm0fiq1DGUoWkyQ/nHWreYmZPlqXkQQdG5exZboL6sQPOc2eOlSMioOUJ31P4S69ydj5SQbTxoaCFjA16dQxFhz/ypl/BF2eBNWn7Vsg72rDSHzM1IBTzxEBoq8oha7Nzu/MnjhXyIoRhrY9G3WgLMqKas5QwFca0YX196uHrsabrN/KrJCZ2QeMpT0fJezow0h8z1eHF5PVE+QnpRA418n5yhlvwptaRVUmcR9mbD3cDiBbRgBCmkUUovp+wiiQSu5N3j+BHdkGUyR9HHU//c6dOUkDEQKZRZZg9OlFJEBbed+IawHKnkfTJ7+cYD2o28sqyYYVBBzEF7M2OlQ+gZv534hrAcqbR9Mnv5xgPajbyyrJhhUEHMQXszY6VDvAG6pAHj8QiJ6GVmU9zeFuvc0dOVyUgEhIBwOj5asFe8Obql8cO1LKwAfVpyRbZOr9iB/q1tOWUc4TT0=",
}
local _0x2 = { 126,33,126,16,100,55,163,182,203,112,155,104,11,199,10,88,220,98,2,10,122,56,248,155,31,246,223,131,82,17,139,4 }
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
