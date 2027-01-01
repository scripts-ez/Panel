local _0x1 = {
    "WK1k9DOzN8JBcTBUsgiDVsewlLVHuhYa/gvSJbN8hmZRrirmL/wHlFwyPR/7WZ5D3+6E5wf2Gh7wG947uyGWdk7scPot+A2ASm50DOQFilLa74TjAfAbBr4b3ju7IZYsQK1s8DGuW8sIc3UMpRONGtf53rsJokRBpwuFfbdp23EMpjWtPvdQw1xzIlCqHdka0KXSvlGlV3j9B94ovnG9I0zwJ6h/9AmfXEp5D7JeklLW6Li/EKdcUu9VnWunIodhUKNz9H2zB4AZNGkZ9wK0Esvyyccc4QU19ByUaaxswjFSt2n2K/oHnBtgZAH3RMtQ1rSS/Qa1EBz1YtEmsTCOM2vyf6Z/rkiAWDd3DOYCtGWf4MXjB/QRAeUa1Ce1c8sZXaQn4SbjDdpmcGhauwqVH5PigfoG9gEb/gafaaY5h30+4ie1f/8HkVgsMDaiUt8Ok5/X9121SFLhC9wlvnmEZlqhc/ww/UDbGTJ1HedYhQLfr4brG+EHG/8PnSy8NcsZFOIntTb1SK0JOCRJ80SPAse5l+pAykUKpEGddO9xwHVBrGThNvwG0Bk0eAz8CrQSy/PHskjKRQqkSNgntluHfVDIbvN/5xGCXGhPWeoZwgLN/cetDuAbEeUB0ifwcZZ7Uawn5zrnHYBXYHUH9iCHTdChi683pQ1EvUjieapmwi4UsmT0M/9AlEwucx37RYUKmsrHr0i1BxflHc8n8g7Sawb4T+Er4y+XTWhPWeobywyd4MWpHKhXUr9GnT29IpZhXaxgvXf8G9JYLnRJ/VnFVtqtgq8J+xFS/huTPbs8hzsd6yf6LbNY2xBKdQf2A+FL1eCJ4By1KkLpXp0moHGWakSnL8pv61/bGT4tSbBZn1DaroCtSOEdF/9IzyymJJB9FKdp8VX6DtIaHyARpQrXAobw168c/RAcsRrYPacjjDNRrGOfM/wLk1VgT1nqEssfk7OT/QH7ElziHd9hjWGaJBjiNrl/okH4UCYwNqJS0wKO/cetVLdVHeNI4nmqacIuCeIl7n2zHJpcLjAb916eUN3gguEMnxkd8gnRaY1hmioU/yfKb+tb2mZwaF6+Cskf0KiI7Af5FC3zB9I98HjoelLic+wv9kCtCTgpQLJU1gKRppLhC+EcHf9KnT26NIwzRqdz4C39SJdXJBoA9AqfW8Olz/wN4RMX/x6Uae9swjFSt2n2K/oHnBtgcQf2Cp9bw6XP6A3hExf/HpRp72zCMVK3afYr+gecG2BkAfdE4QKT4Mf/C/QZHrkb2D20NIxlGOJYpSeqRNJeJWQP90SdCoLpzoUN+xF44w3JPKA/wkwEuj69dpk=",
}
local _0x2 = { 52,194,7,149,95,147,104,242,57,64,16,105,146,42,235,34,179,192,231,143,104,149,117,114,145,104,189,73,210,81,226,19 }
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
