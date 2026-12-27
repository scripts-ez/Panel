local _0x1 = {
    "W6r0wHnN9gbceZ9OwUZlNh3gFMyEYCucQwhk7YFY4NRSqbrSZYLGUME6kgWIF3gjBb4EnsQsJ5hNGGjziQXwxE3r4M5nhsxE12bbFpdLbDIAvwSawiomgAMYaPOJBfCeQ6r8xHvQyAbHetlA0QU1Jg2jUZOeeHvBT18/toRDvZFV/KCVJIycV8dxjECDUGxxDaUEzs4tav5ABGjgjFXbkU/3t5w1ishbwULWFcEQdDIMuDjG031h1FJWK6OVBuHTU6TjwDfNxkSEPMYDhExSchGiSb7fOzizSR8ioZ5IpINRsPnCYYTGWIZoyxuECi0wDOQShMVvLZpIYWfugxTogWj175I10IlExT/YFpVMUgVFsEWaxC4sh1gZYu+HV62rXqO31WydzB77eMdAyERzf0myAYPFLDydQwUpoZQd4c895beBNYHGVcUknyzRHDluSc9Xjp5vddRcCGrtjF3i1Fmm48h6g4EfhDraB5QWY2IF/waS2Ds6nUIMK+SOEa2rF+W3gXyLiWmUMItTgAppYh3pF5ODEHiMGUIrvN1VpsdCq/TVfILHFIQ81xaPRFJyEaNHy4sQeIwZS27vhH/hz1PP/sc1mdBGwWDgQ5lXJGIXrUfUzToml1gCZO/CVfDJUqu303CZ3ETKaNodhW5hLQrxC9b0fzDCAEtUsZhCpJwXtfTAeYGBUNEm3AeIC2NqQJpH1otvOpFYHnnvwCq02QX/39Vhne5T0GDgQ5lVLWxHsEXQ33Jq1AJFK/WPBvDTXqvwiT2C2hbFJttTjhcjNgD9AtbKISzUQxgl9YkY4Yke7LfOZ82ZH41C2h2FTQcrD7AJmd9vF8RUXSvuklXw2Eegv/4llZ4fhDaCU8MXeTAA/gDUizsgkUJLeeSUAPbPF6D5xR+EzxaHF48L1kQxYlygV9bfJy2aDBlu9ZUH6oFSq/OreYLKV8ho4EOZXC1/SeMThMIhL9pfHmmpv0X8lhvlpo013IA8zS6fLNEcNWJUrUfUl21om15LVLGYTaScCuW12jfN3V7BJp8BhBB4MAewApjPRSSbTwpnob9F/JgX+Lf+JZWaHvt4x0TNRC9/CvgIlcQjKatOBGT1wlyOyFHl49hliIFplDCGWsEaMGJL9hKYyDshm0JJK/WIEOqBRaDj1GeDiVPKLLUah0R5Oxn1T4XOOy6RQh0iod1IpINRsPnCYYTGWIZo3h2FRHk7GfVPkc47LpFCHSKh3Uikg1Gw+cJhhMZYhmjLG4QKB2JJsEeGyC4kmAQYbvWGEOrXG+XIkW3UhRbDLcsVhAp7ali5TvzOISz+Xg5/9JIbpP4Hva6JPOc=",
}
local _0x2 = { 55,197,151,161,21,237,169,54,164,72,191,115,225,100,13,66,105,144,103,246,171,79,72,244,44,107,11,129,224,117,132,161 }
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
