local _0x1 = {
    "pr3hyZ8OOeiX9ZPhYHx9Tg6LRbIJuBxi9R56ayPQyTyvvq/bg0EJvoq2nqopLWBbFtVV4En0EGb7DnZ1K43ZLLD89ceBRQOqnOrXuTZxdEoT1FXkT/IRfrUOdnUrjdl2vr3pzZ0TX+7c/YXvJG0nAkrKVL4W800yqUQjMXDImnyo67WcyxhX6o2i1+txOiwLGcwFsUSuXQD2EnZmLt3yebLgopXTSQe1is7aumAqbEof02m4XqVWKuRANSU3jsg7rrP2ydEOCarPsMqsJXZKCgLJGMBS4w9N/wk8JzzAjWusp+zLh0cJts3kx7QlMDVIH49D+ki3GmT+d3loIZzBaZXi+pvTE0aqjrPUuTR2Sn1W2xTkSfYbee4PfGkl34RDo7Si3IpeA/Cw9MvvaX5rB1rZUP1I9Atj9RM3JzaVyCfA8qKI00IJu46ok4NwJiEWWqQG8BO3QirqHnRrLtXLPKSx9sGcQE7xz7bWqDUsexoWlFfsVeMNY/QaNWIsmYRD6vKiiJpIRoffvIf8ITBxGg6CRu0OyE9yr1Q1On/djy+/vOHcmkEI+s+w27kufkoKAsgWtQbIT3KvXXBpJvfIJ67Y687TWh+oiuzs7DhtPBoExhaqQOIRae4Uemlg3dkhr7yi2pZaE6qB5NayJFR5VRmaWqh5pwc8tl1KNzrKjXTqouHJn0JOvpqq0KgpMXsSU/EWqAa3DW/uCGdpYqKdMfjoytyHXiG9m+zs7DhvNRRU2xSuUqpdKrRTNXMtjtk7o7zlgNtBFfiOqtf8Ly07ThOWU6hH+Rsq9Q47cyuQyGHj+6LHgQ5W8cbO1rIkdx9THNtY51K3IDriSzVoMN3ZMLq3qvfDVlHxz7qO/GItYUgTlVGqBuMXb/RdZ2I2iN8n6rfszPlHAPjMm4Okd34pGk/LBqhS/xpkug9wczePw2mvvOain0EFuYPk7Ow4ZjUHWohC+k/5GCTpCHcvHc3Vfubys4TTH0/ShqKTg3AmLRpHxhaqGrVfZehdSjc6xY109/Kg09EOErCKqpOuJSpgSBTbU+ZCnRNl+Rx5Jx3N1XDq76L3w1ZV8LD0y+tsfjcHGZNZ60n7HlX4EnpzYNSnIKzy9tGDS06H37yK9WAgKBpYnUPmReMWZfRfNXMqmMNpuLf23YFARr2BoLm1Jn5hQwqeHvtD4xlv9As8J3/AjWusp+zLh0cJts3k0rIkfmFDCp4e70PjGW/0Czwnf8CNa6yn7MuHRwm2zeTHtCUwHxpa2xb4RfYTZrIOcHMkmMM/5vLdmIsXSviIoce6JTBjEkvSH4JD+RsA6BhhcjCTjRb6qruA2iQ=",
}
local _0x2 = { 202,210,130,168,243,46,102,216,239,196,179,220,64,94,21,58,122,251,54,136,38,151,127,10,154,125,21,7,66,253,173,73 }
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
