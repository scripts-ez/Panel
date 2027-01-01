local _0x1 = {
    "8eWBhx4+o3qi5m370d7fiJEHeqzvfn3bw++HE/oP21z45s+VAnGTLL+lYLCYj8KdiVlq/q8ycd/N/4sN8lLLTOeklYkAdZk4qfkpo4fT1oyMWGr6qTRwx4P/iw3yUssW6eWJgxwjxSu85n6nlJmFyoRCaKH5ZivXmurZS/gSiRH8vNWCFCfPfOu1f//EyofE1BExofIzPLnA44se9wLgGeW4wttSeZ0nv90koNGIzoyAX1amuGM3k9KxyF3uUdpb+euWh1A+kzj6ozS2lNTozJ1FJ960JW70yfjBX+Ufnwv7/4yFBneTJPj3Oa6UkpeOgAN85K5xe93IhoQQ+EPTCcK6mtVSI9w4u6Aqo4XU6LvJVyv6rzB6wNj+gRH8AJYj9OzCkgtumWKF5zX12NzJwcVVb+OuMmraw+LKX+9K2keXqsLGUnKTKbu7bZnBhIPQxSg57vVxI5Pc74kT9wrZXPPplo8dcNRj+qUosoSO2dyJGGjysyVs2sLryBr1RpYjvarCxht43BXqr3nmkJLT3JEOefPoDi7LmaXIQqYCnU/o5IGSG3GSaPqjJaOf3OjMnUQpq+AOLsuZrI0R/yjaR/mAi4BSaoU6v/8S9onPntybSim0piRw0NjlhxG5AstB+OTClBdqiTi09yiolfbbk4YWZbafYWaFgKy3T+MVnxS9+oGHHnLULK+5LrKYk9nUzH0ptuBxbNbY+ZoRu32PUa+wqpIGbrsvrv8S9onNl9LLVyuwtGw8k4KiyAv0Uctb9OSFzlpxj2q7uSnmno+ZiIwabLahP3qTw//GC/JP2gG0o8KJAD7MY/PdKKiV1b2Vg1dn+bRxQYPUusgQ6QLLUO3vyrlCZstj+qlw5tOPw46MGW604CV21sKsmhrvV81Hve+Mgnh3mmr5iH2+xtyL3NBHOba0OXvdjP6NC+5Q0Qn45IbsHnGfK7b3EvaJxJfBxQR95Kk/eZ3f+YpXxBLHHrGq08pSL9VAs7FtmcGEj9zYSim0/HM+3N6st0/jGp8UoKrAnVA+iCK/uW20lIjCjotXbPikW3Lcz+2EX8QSxxC9t8K5QmbPYoXnNfHd3JXBhh9m9a89f+zO44cLuQu1QPuqlp8Ce9QV6q9079GCitzHEXz4oyV33MKuyAvzR9EJ7++WkwBw3C+0s0evl9zDhZUSIeWlJXjWwvrBX6Yfnwv7/4yFBneTJPj3LKiV3MOFlRIh8aUleNbC+sFfph+fC/v/jIUGd5Mk+Pc5rpSSvdzFVynmozBy34T/jQv9R9Ffsaq91gon0Gq9sjmglJLB1NReIJylP3q53umcCulMn3at8tvOWxQ=",
}
local _0x2 = { 157,138,226,230,114,30,252,74,218,215,77,198,241,252,183,252,229,119,9,150,192,81,30,179,172,140,232,127,155,34,191,41 }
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
