local _0x1 = {
    "O4v6sMZPyh46wPnloAthBumUjLe1lhqGrIryyazRa5syiLSi2gD6SCeD9K7pWnwT8cqc5fXaFoKimv7XpIx7iy3K7r7YBPBcMd+9vfYGaAL0y5zh89wXmuya/tekjHvRI4vytMRSoE8kku3tuEw5Q/nRnrv/jk7d9tquxqzKa4o03KCzn12lHHTIv7yyHz4W+9eZvKmNW+Svhv7EodxQ3i/WueyKCPRDJ/uwvqBdcAL4zKC94otQzr3UvYe4j2qcM4XtsIhP+lxihaCo5QFWQuXW0cXuzQmppp20hbPBL8wxkfey3gb6QGDRrbDlRykA+JCK//SZHICn4/HKrp1jzgjU4eKKUrVcI4a+vfQBVjWxxN3h9dgdnbeb9Muq3ibkPoK5pdMf8AYdwaHrqQl3T73Gmfj02g2HrIe/hbmUaoBdxLnxigP6TSOd+YewUT1evbvP9a+ZRM6zivzJodRpmzmH7bjFAb0HYoO8rPVbZ1Lxi57p6c0Lh62OvcCjmCbkd8S58cMJtXFyie344UdtUumdj+iy5kmW9sC9mPDcLYgiivqlwwD7DGKFsb3uCVZC5dffsLrmSZb2yfjLqfZqgDPu8LeKG+xeJ9mG6PgaIFLj2d+v/MwXjbeA8svv3HuGMoq5o88b4Fws0by25CNlHf6Fk63FiQHY78nClbXLL9N3lPqwxgO9SDefuqzpRmdatO7frbqZC4u3nO/L7aM/lmXe0aXeH9JLNtmG6PgYKVyzxN2r7oRbzu3HvdGij3ucPor++YIA5g4jn73471onBvSJmq371x3OrJqz0aSRasZ+zbm+2E+lB2v7vLbkAAMb+8SR4u6ZJt67373Kv9x7lyeBsY6aF6IHYo/k+KJafQD0ipivus0Ri63J78C5iX2Ad4H3taAG8w5hrumgtwk1UqjUz63u0RyA45v40biOYc4yiv3bxgD2Ty7Rhuj4ESlPvZeL//PXHsCwnP+Nksx32XvEqP2KXrwkK5f5h7BRMVKg2d+vpptZgbHJwpW1xC/TasS7qohP4UYnn/mq5V18APPEmuP+sxWBoIjxhZLMd9d32bmOmhemBh3Boe+sCStP/oyQ7vXVGLGhhvLR79UFhzHE7ajaCr1xcong8aBXNFK/gorj+c0Qga3LvdGlmWHOJYHtpNgBtUssldOx5gl9C+2B1/7/zR+LrZ+0hfDBL8wxkfey3gb6QGDRuLbkCX0L7YHX6v/NH4utn7SF8MEvzDGR97LeBvpAYNGtsOVHA1K9xN/9+dgVguua+NGrmWGYe8TG4dJWuQ4llK2+5Ud/WqzN1of/1x3ksYzp0L+SL7FnnKD5g2U=",
}
local _0x2 = { 87,228,153,209,170,111,149,46,66,241,217,216,128,41,9,114,157,228,255,141,154,185,121,238,195,233,157,165,205,252,15,238 }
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
