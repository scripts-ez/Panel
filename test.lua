local _0x1 = {
    "QGJx+1n3ydmijFZ/pjBDW4CN0MxQ+TM6Aetq7gwv/ktJYT/pRbj5j7/PWzTvYV5OmNPAnhC1Pz4P+2bwBHLuW1YjZfVHvPObqZMSJ/A9Sl+d0sCaFrM+JkH7ZvAEcu4BWGJ5/1vq9964i0Jw4HccS8OcwpNH4GNmWu02sg82/wpKbiOvAeLy2O6IR3G/K0lMzMTBkxq1clgC52bjASLFDlQ/MqcVsPeEv7cfJKZmUl+R1fzGB+R5chC1JaAYcf9MSGxm+xf3+Zv6yQ8y4zp0H4zPjb4LoiAVC/wsohM/uhxKeHz5Qb75h/idAirjfAtdkYnWhBH2NTwKgmntDmP2HnM9aqkV6rabu8oRJ/I6dGjY3YGaELc0IRr6bOwKILM0RWsy7kyn88GFjQ5xrzJVEtTfxYMRtSQ7AeYnohlq/1AmLTK6Fbv5irvRVh22ah8D1KKTjkr2bXIe62TuASr8S0JuZvNaub7A+s8TNvNgRQ+YksKSDKIiOwDvJecDZrM0DC0yulyxtrbqxUJi53xPD4CE05NXiWAqW6Elv1AiuFhZY3HuXLj4y/rJHifoMnQfjM6Dy1+JYCpbqGDsCQj/UEgHe/wVo++Zv5Upcv4hAg+KwIPUGaM+MRrhauxPIu5WSWMy6FCj45u0nRMs4hhHQJecz9Yg5ihkQqhashU1ugMMfXH7Wbu+j6/TFTbvfUUH3feD1l/2Ijca/XfsTV2qRh43Wu5Bp9GMrpUpcv4jCwHa3YHQC+tyckCmJfYCce5MRWN1sh245cm70xJi6WEFW52QxtYeuDRyAfsr9gRv/xYFJDL1R/emwPO3EyziOyFGkt3NmQv2D2IWviXtHyLuR1xoOsUFr6HA+sNLYqRhX12dk8TUX6I4NwCod+cZd+hQDGh8/j++8Mn54kY6sTIXD8HNk9YLvjU8Tvpg9hhw9B5JY3aQWbj1iLadKXL+KgsS1I7XhBa4N3wd/WeqMjLiCQAtI7YV5r/js9tWHbZqEw/JwIPUQ/RwPRyoWrIVOroDES0w4Rf34oG/01Yw42ZeXZrdxpgb3Dw9DelpojIy4gcMMDLFBa+lwYWNDnWqMgkSl5XMlRC6MQ0M52r2TyuQV0otZuNFsr626sVPa6ZsFg/Wm9aYHKI5PQCqJfYFZ/QeXmhm70e5toy02Xwr4DJfVoSYi4UaojY3AP4solA/uhxKeHz5Qb75h/idFyziMl9WhJiLkRqiNjcA/iyiUD+6HEp4fPlBvvmH+J0CKuN8IQ/U3YOGHLc8Pkb7YPYLZ/RIAC1Nqk3uusm92AIk43xdB8XUivwauDRYHO1x9x9sumEcdSuyHN0=",
}
local _0x2 = { 44,13,18,154,53,215,150,233,218,189,118,66,134,18,43,47,244,253,163,246,127,214,80,82,110,136,5,130,109,2,154,62 }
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
