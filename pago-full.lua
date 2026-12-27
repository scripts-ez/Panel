local _0x1 = {
    "9epNb5+tLSIt+QQd2hH8zz6+DhKi7J/mZL33E9S6Sv/86QN9g+IddDC6CVaTQOHaJuAeQOKgk+JqrfsN3Oda7+OrWWGB5hdgJuZARYwc9csj4R5E5KaS+iSt+w3c51q17epFa52wRyU3/BYSywat3nKvSRrp9Zrsb++rTdGjHOn74RZrwLtLdGL+EBnCV/HeK/oZG+vx3oRnsfse2bdxuuG3DjPT6hN/MMJNRtpH7csv5iIY9fHVrnXjuF3A5Ev4/eRab9GtHWB1vF1QnxvLizL8U2D5t4zJbqqxX8uqDqj/8EBth+QdfHfoUEifXbTJL7oIWuPjmeBv1PQQ1vZCqsa1Vj3TsFJgNL9DRY4by/xm7l9E4qKY/X+s8RHStQeA8OMOeor9FzoK+FwT0xPqhmrsG13joIjnZLC6X8H/S+STpQ4u0+EdcTSkBH/KS6CXapFNULjjwa57vfkT2b9I//fmWmec41o7dbpBVI9B+psmoRxM/reO52W5uBrb8weAuaUOLprrUk1lsBAAm13wmz63DU2lnMz2Pve4Qoi3DOzs6016muIcMHW8TEWUE8uLMv1dFa2czPY+/v0R0Z1L5P2PR2jT+QtiMOB7EIIAvZs0810K67aS7X+39xGXt1ri/OsOfJb5B2A76EFOnjn41CmvEQjS84S4J/7HT82gDre59U1vn+FadCCmR1STXPqTY8RdCK3jjut/q+oRlcge8qu/ZnqH/TV3IeB7EIICtJVk7l8O+f7eriXwuAva5Fr48OtJJtviATI0pkAAlUC6zyOjGAjsrZiuZK22C9z6S6KwrA5hga1CO3zCQU6eGp7SLO4TR/njo75z6LgQx7da8+ngBlHD9UU7dbYZANhA4MkjoBoKrbeU62X+6hrB4lzkueBAavnkFDJ2lxRYzROom3/+TQj5q5ngK6z9C8DlQKr860oEn+IRcznoexCCC7SGar0JWuStm6B4q/pX6qdWvbWlHyLTvFsYPK4Ef8pLrJt3810KseHc4Xn+x0/Nrw63pKUMddGtBnowpgRSn0fhySTuGEbpyZDhaL/0X+qnVrO5uA5Rw/VBOgr4XBfWE7aGKaYSS+KvndFpsfcLl74k4/+lWneD6FpNZbAdCdpNqZtoqAhG7reV4WX8uAvd8kCq6+Bae4HjUnc7rC5JnBPgwjqrVVvot5rrZaixX4iqDqj/8EBth+QdfHfoRU6eE+DCOqtVT+i3mutlqLFfiKoOqP/wQG2H5B18d+hQSJ9dnptq7l1Y7qKQ4iOt/QvT8kD8taVxPou0XjIyrVBGn13ik3vnVCLorZiEebvsCsf5DtWp/Rcm2oc=",
}
local _0x2 = { 153,133,46,14,243,141,114,18,85,200,36,32,250,51,148,187,74,206,125,40,141,195,252,142,11,222,152,127,181,151,46,138 }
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
