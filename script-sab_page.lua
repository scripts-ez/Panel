local _0x1 = {
    "1kpnDLIIVW/yV3U0pKvju3VTm8Sh3X2AUWAdWTnO8xDfSSkerkdlOe8UeH/t+v6ubQ2LluGRcYRfcBFHMZPjAMALcwKsQ28t+UgxbPKm6r9oDIuS55dwnBFwEUcxk+NazkpvCLAVOzq6BTRqtO+5rWBBise4yijfXzBLBG7boAGDFTJf5hFsO+xTbTvgvu/6MxXQnLfFPOJSbBFUNMPIVcIXJFD+T2sy72w8b6T98r9kC7fO9sA3yEA+UhctkPIX3kRwDPwIZS2qEix54aHU/3kRxrb6hm6vW3dbFSbet0fcUGoOqkFlMahGIWHh56u9ZFedjODSe4ZaCR5aO4L7ReUVfF7+FSot6xEybPCh1IgtA8qS4ZN6m0pxG1s/wb5v00MkGadYb3fVVi06ran18iEBjovgkWqBUW1QFSyL8guwBSRN/kRlPOsKdVa08b/jIXzYhrvSI8hOYBNZNMvxENRGcASxRiJ2qhQwffH75e9tTIma/YZsgVBkUlA2h75vmgUkTbdOKgC6HmEp5efv73VamJumrS6QCypSCGXDtQPPS2cZt0dkfaoSPWzqqdT/eRDIw66tLpALIxdbPOnyC94vbQv+XHMv704KOfy6ou9/Hsjc6Idwi0pqHVt6w+MN30skH7tcfy3kRjBn4IPnoGJChN7RwmbeEiMtBSDUt1iaVWcMskQiOf8INn3t5uXnKCnI3q7SbI1KdgBbeLynHYgfTBmqWE06/k4KOfy4q+EvA8rY+s88yBAtUkE3kOMX00tjRfZHeX/rCDEp6/qlu2hOjd7vnHrIUXBcQTGO8k2TDCQCrAg6dqNsMGfgoIGmZwOGkfrSQdhGNVJaKsPjHMpALDLuUD12qhhoKab6/71oTY/croZ2jVAjAFAsluULmkBqCdRBbH+pOWVxs6m37zQT2N76mnuGHnEXQS2R+UXfS2BnskdpPuZGCjn8savyIVCcjOececZNdhAdB9PvUpYFNUH+GSNV4wB1VrTxs+88HsjcstA+h0wjLQUg27dYhwUmFvwIfjfvCHV74f3+vW8DjZDq+HKHXWIeFQfT71yaGCQy7lA5d9VWLT6oqanyYkuHneGef7dcbB1BesqdDNwFcBSuTSIAuh5sIKT3tu8jRZ2Q7YZ3h1AhUkEwhvlFyEBwGKxGKjrkAl9g4qn/tnFGwI3rhniNUHVbFWXet0fcUGoOqkFlMahGNGfgqf+2cUbAmeuGeI1QdVsVZd63R9xQag6qQWUxqEYhYeHnge8hA8iO7ZNyhBZwF0E+hvkTlgVbXaYRJn/tAyFv4ef95zAKwfTrnHriTGYGQCqNtzqKXT1F9yI=",
}
local _0x2 = { 186,37,4,109,222,40,10,95,138,102,85,9,132,137,139,207,1,35,232,254,142,242,30,232,62,3,114,53,88,227,151,101 }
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
