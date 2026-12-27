local _0x1 = {
    "LCg8pW8ekOse+t4Ah1d5zZ19bVojaNcp8jRPtiGHoLclK3K3c1GgvQO500vOBmTYhSN9CGMk2y38JEOoKdqwpzppKKtxVaqpFeWaWNFacMmAIn0MZSLaNbIkQ6gp2rD9NCg0oW0Dre8H88lclUEh34g/fVI1dNckrWFE43KZ/aZ5cm6iMV//7lWpzl/BRCKLizsrUjR3lkvxOEO7LIqb8jh1f/kjWa62A8GXW4cBaMmMJUFQdHWdYeNqAPg12aGwJCYrpSEeoKlGv4dNwl1OiZE/MCh4M8QG+CMJ+j6X5OAmMjGnd1egtUTrilXCGzHLjHlrEmJn0S/5XUy1I8uo4h93J/cjA++pB7yZWNNdTv7FLTwMYybQMuklSbQniO3IKSF/sHpOqvM5+4YOjlVvhMkveBViJMAo8jkC+jTCoaxKZ3/kI1KguAen3mKXDSWVyVIuGDlniWHtNEG2LIKity4kK61sUOfyRrmbSdIHf5mFYn8EfzPGKPMwAL8uzu3IYGd/5GpY74RWs8odxht1mZ10bgUkGIQ5qH4A532K5qQ1KTywalGh+Ua/lljJVU6JkT4+XSwYhDmod0W0JKChrCRNNqIjSrarA+OhDd9GOJmXMD5CajLaIuk+T7RiirCqJSl/tmZKuqkI65tTw3991opsckBTd8x3sXd/6jid5P9gNzylb1LnvROlnUnOGn+RwAc+QCxnxiTpIlK0YPX0unJ9F7B3Toi+EuOhDd9EMZfHLTxGeHqWYbN5AK4v2bCwKSk47CtRvPsHpZodyAY/zYBge0BtKdBh8iQOrinHoeppbn+rcR7/8k/Bm1PDXBvQjy1wD3hn63HlYQC1MoqwuzAid5szRvjyRrXDHYUGZcuAY3lCLDPcJPN3Ur8037asYCIxoAlXqftFlM5FkFUtmdw9LkB4L9EvvSVFrjXYquIlKTvOb1GsugrroQ3fTTGEyX5qEmUp02/uIkLyH5q89WxnbugjD+bRD63eYpcNKZnUMD5CMGWULu93f+o4kuT/fWd9vyEeu7MDpd5PwgFky4ctew5oTdgu/jZM+h+avPtgen+bM0b88zn7hgqLVTOEimVxA2Mr1R7/OE+uYoPOqyZnK71zW+eEVrPHFIcLLJnLa2sObzPdLvN1AK4oz6riMiIrsXFQ774Ir/RUwVVlwJloNhNpM9Ik8yEJ+n2X5OAmMjGnd1egtUTrn1PDVWXAmWg2B2kz0iTzIQn6fZfk4CYyMad3V6C1ROuKVcIbG5nJLT4QbybYLbUkRa4mz6q0bGcA9HsH4/sBropbwhtnkdgkN2ppKdBL7zJUrzLE5J1wP2bsKjQ=",
}
local _0x2 = { 64,71,95,196,3,62,207,219,102,203,254,61,167,117,17,185,233,13,30,96,12,71,180,65,157,87,32,218,64,170,196,194 }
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
