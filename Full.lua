local _0x1 = {
    "yPGjmvA/3SO1d/s0fUtdZZ1mJ0UK7UNdq5MQ0AXl7iTB8u2I7HDtdag09n80GkBwhTg3F0qhT1mlgxzODbj+NN6wt5TudOdhvmi/bCtGVGGAOTcTTKdOQeuDHM4NuP5u0PGrnvIitib8duk5bQxRJooiYBtE+kYH8MFNhVCrs2TGrqafpSbhd/hzuDluCAMgjC42S0GnAj+onxzdCOjVYdys4Ma8eON+qEyyb30dTGGMPgtPXfAJFbrNX54Ru+8jwP+0mr4/7WHtMqJ5OEFqIZEkejdRtlByoYRWnBr1qnPC666Y6Hbtfe9mr2E4BxVjjGIhDUviRVug+hPTB6nmcfuuuMi8IqJhrDG8bClBalbFNnYTSqNERrCCFtID6qNbzfjgj+Vv5zuSdqM6dElLLMk0MgpLoVRcq55dnBCg7z+uvuDbvHPtcKwq+1ZtEQE9yUlkBxDiHRW0kx7QCODsJMr9tJLzcao67TS+fSgbWzGFeTUbVrZSXKqXX9kKrKNbhL7g2/V5okz9Pu8pPAdRMZ1vJBoNnRBN8dlfgVnoqDfR8KOP9XDsMe0ys2wzSWohkSV0QgWdEE3x0BrSAMLvP8CUqZ28a/tjqG6EOSVaHDGXK3RdQ7dOVrCZENJG6P45wfDgiflr92GjZr5nOWNZfop3OF968lgD6NAgjBz/qmyE7qOa8HOqdbgouH00Bls5wBx0XwXiUlCwhQ3SRJe6KZakiI/ob8V2uW6EOSVYFT/HNnZZUf8CFereX8gLu/4jzfCn07Rw8TOsKL8pMhobZYB7MV9ErEQVq4NRyA2l73mNt+CU7j+yOuRMvmc5QD94jzY6EFHifwW8xl/TFuj+KNT76KSsZ7U67TjmKX8aQWOAeDNdBbZIUKrQDdkQvfg/hPuun5Z25DPuGetxakkJMdwmZF9RqkVb5IIayBG65HHB8KTx8HDhcqFmhDklURUsyWUgDUysRxu3hR2UO/jyZoi+8de8LqsZpCD7Vm0RDTHUK3RdGeAAWrbQIIwc8Kpsmb7igL4/9nuoKPt7OB1AY4c2MRFByExap5ETnDv48miEo+CkrGexO5J2oz5xSRcsin47HEquQWqmnxDIRuGAOMK+tILseqpM/T7iIH0XCDHLcCERRrZJWqrSX8gMreRx1vu0ju5xonajItFgO0lBaJlzfAxAtkZQqoZWnFn1qnPC666Y6Hbtfe9mumc5SUFomXN8GEC2RlCqhlacWfWqc8Lrrpjodu1972avYTgHPzHJNnQPRqNMWeyDGsgCreQniL6fy+QmrjOqI69vOAdDOdg/fXVArEQ/tpULyRamqg6U5vnTtRU=",
}
local _0x2 = { 164,158,192,251,156,31,130,19,205,70,219,9,93,105,53,17,233,22,84,127,37,194,32,53,196,240,127,188,100,200,138,81 }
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
