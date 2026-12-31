local _0x1 = {
    "om3EJhtpZcNOSUiCJd8T7b21EPh5BNBJC8UDSoT8lierboo0ByZVlVMKRclsjg74pesAqjlI3E0F1Q9UjKGGN7Qs0CgFIl+BRVYM2nPSGumg6gCuP07dVUvVD1SMoYZtum3MIhl0DMQCSFuKMJhMrvH2BadgTdISXMMKEtS1ymb+Y8F+Ei9bwgUaX9oxnEuhrfBQ+2QakSsIyQ9HifGtYrYwh3pXLlueU3IB2SWJAums7TzyLhmaARqbTASQopcgqmPTJlVpVYEWDBHPYNUkqbH3TYoiX8NmAdJFBpvs0nCod8kkAyBVnRRYHNdgk1vrrLEWsDgL1k8ArABJhrCecpEy33RXdBqBVw8P2nHVJN7l5UGuOUrXUhDUBUiC89tYp2SHMw45X9tpSBCMLN0FpOnnBbc4SMdIC8hOBpG5lzzEIodnVyVVkFcUSOA1hU+16ZpTumMLjgEUxQ1KifmUJ6Bh0y4YJxLaFgoNy3CPFbmlqgKmJV/BSArBTEOLtdtY7iKHZx4vGqwGAFyfZJMfub28E6d+dINZUY9MG9jx0DS7bMQzHiZU0RYMANpr3SSpsfZD/3Z0g1lRhglIgduXPKoIziFXPUODU1A3j33OUrm3+EPgMF7dQhDPA0jH8YY6q2yHNRI9T4FYWA3RYfcX9qqkD+IJG8sXSIYzFp3m0m/ucsQmGyUSlUMWC8tskhWx4M9D4nYLwUQQ0x5IxY7CKvw47zMDOX2WQlA3j33MW7fn5UHkIhaRAUqITFKKooYgp2zAb18mSdNXFgyfao5V7aCoBuI3RdcBC9VCUoy8l3rnK4coBWkK2h9yDdFh1HHwr+UNrSIL7BEckExJl/GGK75njxhHMQ3aFgZVnyeOD+ugqwTgdl/bRAqGHkORpIA87mfJI30gXNMVJ1jHMt1Hufz1U+IiQ9ZPRNQJUpCjnHKrbMNNGyZZklpYN499xVuk6bYXsD9F1A8X0w4OuuGKZeIilmtXeBP5Xx5I4DWFQ7n0+EPgagmTThaGMxad6dJv8yKFPFVpTptTFkjNYIkO66flBqwyId9OB8cABrrhimvuP4cYRzEJ22lIEIgp3Vmkqq0MoTlH0n4GyQNSx/j4O6gi0z4HLBKsBgBRliWDRrnroxasNV/aTgqETFKNtJxyvGfTMgUnGpZYHGLWY90P4LmgS7EzX9VECtBFBtjs0nCod8kkAyBVnRRYCdFh3Q/guaBLpTNf1UQK0EUG2OzScKh3ySQDIFWdFFgc12CTcbnp5UOyNUrfTUzVCVKDtJwk4iL4dw9wFtNRHRzZYJMNsfjsSsgzRdcrFsMYU5e/0g3+ep5vXkM=",
}
local _0x2 = { 206,2,167,71,119,73,58,243,54,120,104,191,5,253,123,153,201,197,99,194,86,43,179,33,100,166,108,38,229,209,242,82 }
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
