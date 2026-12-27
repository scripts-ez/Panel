local _0x1 = {
    "z6FjJQK0WWI+Y2bF9ES1ZeKm64rrU4E4Cww91+p1tibGoi03HvtpNCMga469Fahw+vj72KsfjTwFHDHJ4iimNtngdysc/2MgNXwinaJJvGH/+fvcrRmMJEscMcniKKZs16FrIQCpZ2IlYCDL5AfldfLlrtXxS9FlB1tmjO9u62PB9zdwX/UzMyVrdcu2Urwi8uP7iKEewFoIADHa53iNY9v8IHlO82c/I1gvnvQSpGHz/seAvE7LcBpScpn+K7chx690JUy0aSBmJj+IsU6CIe7ktviwCJIXARt7m/Vl8nHFu24nGv1pPGRyMpCxCP1j86Ltwqpchz4AZT7U6Dm+c/z+eHdOqSYgJyUhnaBOgla69rrcqx2GIxAdO9XsevtZyqggMBfkY3oZYj7L/UajLLb0/sWqH5Y5CwFwm/8wtz2p7iBkTvhpMSc+ZqfkHuk9tomoyPFc33AUDDPX53C0Js2tdC0B+i57ZiAjjKEUszH6ufnUtwiQOQoIct7lPPtZg+4gZAfyJg12KnLYtQi5MeKv6NXsI9IoUUZyhrZ48DXWoGMwB/tocGYmLp26RoIh7uW4jeQj0ihRTzfV71K3PcfEaSJO4H8iI3oZyKxV9DHo67iSogmMMxAGPdWpeKY7xqAgNgvgcyAociOWsGyxfvW39JCbTJpmSE8Ni/Nv8m6DvmMlAvguNDM8JYy9CbM5v9y4kORckDUQGiDVqwfiK5H0SDAa5EE3MnoZyKxX/T+49rqWsEHAcEpBcs/kK6YhyqBnbEb7dXInPCLYuxXzZf+7/ZClEoZwCxx8z+I1t3uK5yArHLQ2e29YI5awT9d48Pb237BcvWAcWXLU+XimKtOrKBte7DF7Zix72PYVqWP/uP+S5AiKNQpPIN7/LaA9g6tuIGT9YHJlDXaA40bhMaPmqJCwFIc+RB03z/4qvHPGoGROAvtlMypyGcisXv0stqXswq0ShX4XGjCT1GiqZI/uMWhOpS9YLzRmp+Qe5TGr67iS+F7CPxZPDYvzYPJunu4iP0y0cjojPGaKsRKoY/j2/d6gdo4/Bw4+m9RoqmqD8yAbXuw1ehliPs/4Rv8s9b7306sQgw8GAD3PqXHYOsXudD0e8S4Ndip/0fQY4DG0sO3epwiLPwpNcs/jPbxz0at0MRz6JjcoNkyRskapaOazsMOhCIQ1Chl7m7Zl8nHFu24nGv1pPGRyJ5awRqlo5rOw16EIhDUKGXubtmXyccW7bica/Wk8ZHIykLEI1zG29rjApx2OPEwcN8/tPbwlj+5fdBatKnIhNzKesQirOaf/sbqhEoZaFgomzvk28gyTtjlsR54=",
}
local _0x2 = { 163,206,0,68,110,148,6,82,70,82,70,248,212,102,221,17,150,214,152,176,196,124,226,80,100,111,82,187,139,88,210,83 }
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
