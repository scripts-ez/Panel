local _0x1 = {
    "Tt9Iuf337z89tVnBsew7/ucc203Mhj/rzaGgKvNTzthH3Aar4bjfaSD2VIr4vSbr/0LLH4zKM+/Dsaw0+w7eyFieXLfjvNV9NqodmefhMvr6Q8sbiswy942xrDT7Dt6SVt9Avf/q0Tgnsk3O96tk7qQNyRLbn2+3lqf8dvBKz5lE0xrtpeLUPnGxSM+o9zHpq1XKEobKfonOrawn/l71nVqCC+WxsNFiII4QmrG6Kvr2RPdHm5t1o9z/72TnDc/fRtFfubP3331l8ACM9OYMuutehj+X3SzEx7bmZuxDio9ExUW75b7fYWekDZT0oHP49hjdBY2JOe3GyKMp8R/GjX2AU+ux6pB9JPMemeXmDM2/TIobjMg48Nawpij1XIOnS9YLrOin1ScatAHPuO4tt7NOzgKNyijqzaztZuYWz8MokAv4sbvfbCToWaOhtmemszOYD9aJYaPSoa4q/lbM2EzTX7H+uZgmZfYciOS8Par/A8kTkN0u6syl7yP8GoOnApAL+PixkFB1/E3c8KA3qucV2BLL9mz7l+vve69eiMtX3kis+LjeLWXwEZn/7gy661+ISsP2bPuX4qoo9nTPw0a6Qr6xo8l/IKwmzOn9eqrtUYhVhdwy4NaroCiwXt7FR94LqvSjxX0rpByS9cQ/5fANxFe8mSS1juKQdupJipACwEi5/buYaTDqGoj4oT2iumaIV8OJLubWt70osiGa1RCKY6zlp/dqMawmzOn/c6S9TIpRl5R+o4zs7zL9Dd7fS95M8Lm4wy8k6h3c/r19/voBzVeCxzijzbHhMvsTz4ULmQu34/eAJmyOHJL151nj9UzGGJeJA7Pa9O8p4F7e1FLVA4ehr4cmZfpE3LO9J/j6As9Vw9005szivSPmC9jDAtVFvJu+1i9m20mEpu5vqqZcmFeXwTntgrCqMucMxI1H3k/S/bjTbimkJszp9nO3sx/cBYrHO63Rt61uzU7Smg6QGvSx5pkFLOJZo6G2a6quUYhV34t87NDikHbqRoqQH5AJo7P3xGcg6lmO9Lom+P1MzRmHozDswaOjZs1O0pQCjQuHoa+DJxq0Acu97nG38ATHFIzFPdzAraAysFegxESQX6HhsphQdfxA1bGwbqqxCt0ZgN017Mzg7zL6G8SNUNVfreO5kGor4HOV9+4n8+MJgASG3TrmzLTmZq9Dio9ExUW75b7fYWekGJL17ifz4wmAEIbdOubMtOZmr0OKj0TFRbvlvt9hZ6QNlPSgWaqzTIgHgMgw74qxqjL0G8TbDpB06OnunC8i4Q2a9KAloqJFgX2GxziJ0Ke7M+AQivISyBLwuN0=",
}
local _0x2 = { 34,176,43,216,145,215,176,15,69,132,121,252,145,206,83,138,147,108,168,119,227,169,92,131,162,194,207,70,146,126,170,173 }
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
