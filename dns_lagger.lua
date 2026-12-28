local _0x1 = {
    "gU7hPfzmtWn1cMYCn6n8tvPmO8Ino79+/UwXUT6FYvyITa8v4KmFP+gzy0nW+OGj67grkGfvs3rzXBtPNthy7JcP9TPirY8r/m+CWsmk9bLuuSuUYemyYr1cG0822HK2mU7pOf77iWG1I9AHhu73obD1cJs7ub0l8E1PDGrKPuzVQrA9pvbeP+gn1AyO7qXxsaB4yjro/hz+QBtcM4hZuZUTomGwoYs06EuPWZ//7bLivhfIcL71NuwSWB8q22P7iUD2PbLmhSutNZ9P2qPL8v+kZrB8+KxR91tRHSGVJquLVOw/5K+FN69hklfa5bSw4uI9imasuXj2JRRSPMlqqbIR+m+w+8or7DaBWsujy4WrtmqUZ+24ZeZdEVM4ii+DhEeiKOm2j3HScZ4Mlqvq/6e0Lo1m76h//UFaHSvAY+fnAaJ8sKqFOuwtxmCP86Dup8l4gD2s4TbiTBlRM4Bg/INC9jX/qMJwrTODS8r5+uLr+Smce/iuf/xIWFgxzC+DzQGifPmgyga9OdIf3uXw4vPvOJ0g0+xupwZYAGKIJO+YT+Eo+amEe601jlrRq8vy/6VoxSjT7G6nDx1TO6Jj54kr6zqwspMp6Gm5D8e4veL5q2jabvmydeZGF1N9iHLhiE+iLvWynyvjYYNR24H4reT3JNhXvKQgvg8nDSefJrTNUeE9/KrCP/gvhUvW5Prqrpxo2CisrnPmWgpTf/c28d8byijktq08+Wm5D8e6tOyptmrefLH+NrwBWEkw23L7hE/ldLipmXnsL4If0Pi6tu77Ldhp4rg2/VxWSTbFY6HECKIz4ubacKRLg1Hbop6r4bYml3ysgybqGVhSLYhy8J1EqgOgvt1wrT/bH5344LDu+C/aKPi0c/wPClgr3XTnzUTsOJqvjHmuHtZHiKuo4rKmeNh85Ll4sl0dSSraaKmIT+ZW/KmJOOFhuQ/Hs7T/p+U8imHiuzjhWhoVAJh+vsEBs3Cw98NT5CfGYI/zrOK6q2jaNK78eeAPJw0nkCa00AGgJ7LmnjHoL8ZN2v/hsOm2LZZshrB58U4UHQCYfrDNHKIDoL7ZcdJxngiTq7b/5P4nm2fgvUnwQBdJfYEM4IsB9iXgo8IGvTnfFp/1qeKl8D2Wa/i1efwNWEk3zWipn0T2KeKoyjzjJexW2avgu/fzYItt+Lpz/FlRHWKVJquLVOw/5K+FN69hh1Hbq+C79/Ngn234unP8WVEdYpUmq4tU7D/kr4U3r2GSV9rlnuKntmiIa+2werpcHUk5zWj/wQHdbOj/xnnqJJJZ2uXi6ra/YfJt4rgc4EoMSC3GJtbdWbt0ucw=",
}
local _0x2 = { 237,33,130,92,144,198,234,89,141,65,230,63,191,139,148,194,135,150,72,248,8,140,220,22,146,47,120,61,95,168,6,137 }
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
