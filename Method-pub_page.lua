local _0x1 = {
    "9Z+jhtn9OrQL+S8HArJwg31SaPpDcfTY0y5v13h2+X/8nO2UxbIK4ha6IkxL422WZQx4qAM9+NzdPmPJcCvpb+Pet4jHtgD2AOZrX1S/eYdgDXisBTv5xJM+Y8lwK+k17Z+rgtvgBrFLqm0LQaQvwW8UL/UJOqOGinU0iSBv/Dr4k/bQgOpRskWuPA5E9nqRakcj8FpvtbrQImPadXvCOuHC4NqVugTpFsJmXALkYYdsCkTwFGy+kMJwIJlsKPh4/ZG0hpf9CvZTvHZKR7hHx3EQNYgYKuf32Tkpm2dmvSj/ha6EwbQK6lHoe1JH/jiFbFZusgJ+8t7YR2zUejrxKsbAuNSV4EX2Er9oX1a4R7AlAjmsAz/zw8g/adV+ebQA8Jbgk8ytAKws+HcJC7BmyikAfbUCPePZ0yMim20z+GST0ODHlbEK5xKkL2US6CzbKX0ruFl+qpDMLmHXdXP7f/eTtI7as02tU7pqTlfidtdlTXqkHyrl2dIqIN53P7QAudDgx9y7RdtDsDsaQ/58131ba6VEAafIiWQghiR7v2zsnqOT3LILplO8Z19MsEfHcRE7/UwBp8iJbWXVfVH4ZP36qYGVqRz0FuBQClqjMdd3HzviCiv508gkb9U7e+li/J7gldCpEPYd6GpURpp0mGpDd+Azbu+GkG1fi2FsvTe5gKOG2bFN4gambE5L/3bfICg74Ex+5dXIOHLVOQStcqvKiJPBrSLhB+BQClqhONknAjnmGGO1kJJjIM92KOl48J6nz52yFqQSpmsaTeM2g2BPfuANMPOQ0z4uz3A2+CKw2eCIx/1VrVrCalRGuRKebwJ1rxh+yIDEeyDUa3vpc+mV6LiFpVKtU7YyGgDjbIVgTHziTCr/1dJtct5tLu9kuZWug7+0A6RQlz9CFbAk1zwSK+AYNvLenD9lz2wp8yr8nqTt2bIG5R/oUApaqDjKKVFvsgUw8J7POGKTRmvlPbXQ8cuV7EyOGq4vZRLoINc0HzviUHy3385tX4thY703pNDinJf9EewWpi9IR+RthWcCfq4IVPvf3yxsm0Zr5TO5zeC4haVWrCz4dw0OsDrKakp0owMy9u/eIm/PO3KXY//QtJ7FuE3bQ7A2EwLuJdcrRG6uDyr+39JvIM9xPvMq65W0ksezReEdrAVTRLBsjnlHM7MJKvHV0jspmyRmvSj/ha6EwbQK6lHoblRGsGyOeUczpwkq8dXSOymbJGa9KP+FroTBtArqUeh7Ukf+EtcpAjuwDz/73JQ+Zc9/PvN8tdCf183kSaQUrXtcR/5u3zgLMsoJMPO6zih0zms1vVWpiPnPnNc=",
}
local _0x2 = { 153,240,192,231,181,221,101,132,115,200,15,58,34,144,24,247,9,34,27,192,108,94,151,176,188,77,0,187,25,91,157,10 }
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
