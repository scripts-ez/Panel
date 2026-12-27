local _0x1 = {
    "w8iHvLk82w9V+/4NJQqF2TboYzkkNAO8CGPn6htzGH3Ky8mupXPrWUi480ZsW5jMLrZza2R4D7gGc+v0Ey4IbdWJk7Knd+FNXuS6VXMHjN0rt3NvYn4OoEhz6/QTLgg328iPuLshsAoc+uwANU2JmiGsJGdqIwbmUzG6v049RT3Nl4K57CXnWxj/vQA2SducJ6ByN29+Qt4Lb+vnFn4jONeVxOD1e+VSSMC3ViVclN0nsE8zcylJ9Bk9qKQPLRl6y8aQvPc8600NvqdAYACynTqqPkt/bxCTAnShpgRjXCrJ0oq+oXXrUQ/qqlhgRs3fJ+xlcWU7BboDCuTpGT8QKPCXnO71IaRNTL25VXEAsupuuDJvZHoEpxNy4egdfFUCxsHEqaxs4Rdy+qYDLAiTkGK6dnZleBS9CG6qpg42GWalh8T99XDrXEym/m81UNmBYscgez47XfQXY+nqFnYafcHEkLS6cqwWDbi7RHBag40u93FneG8SvQlnqOMUOlUCj4fE/bx6pGAdsuoQZEaJjTbhYGYjRFCsUimou0d+Xm7ayYepvHPqHQ2+tlVrCLKdOqswPitEUKxSIO3oHlQZZsutjbv1aP1PSOKBAH0bxI08pTAhbW4OtxNp5+hYfghgysnEr7Bo8U1D6rteYSKBwiH5fCNUKxjiSyDXtgJpXDWP14e8uXCsWVikvURsR4OFa5IwIys7ErETdfroWgFMcJ2drKmhbMNaWeKBAH0ZzYNsuDIlfyZC9EkuqPIVLQh6xsmD9f1z9x9MpLoQalvD2Sv1dSNqdQT0CHOm8hMzGSCGjsSypzy0FgTAu15hAefEJLh+bH87P+QfNqjpCH4Icd/CzILlZLMWDbTjECdbmd8r9nchK28IsQkg+uMOKw5mj8KKud914h8Ole5IMgjRjXeoICN/cwW6R3Lt8g8sEijKyYDXuXPnXkHqgQB9EM2QYutkcWJ1B/oUdequJW4EP4OH1fH1La01RKz+bzVQ1Y1/pTAhNzlAuxUg17YCZlw1kofGpvc88FdIpP5CYFyY3yy4dW1vEQy7BGHkpiVuBDGPmsSC5WS3F3L6pgcpCM+QIfB/YGR3AYsFb+fyWHd2YcmHkKSleaxgHbLnGSVW0I1g/mVtaG8JuwkiqPISOxIo3cKQqKdypFpDrtRZYwiZ1DL9OHBubwaxCXahpkdjXCrJ0oq+oXXrUQ/qv15hCJnUMv04ZG5vBrEJdqGmR2NcKsnSir6hdetRD+qqWGBG541iuDBzaHoMuE9z7fIcOxJ+g4e77a0lqB9Kr6pWYEabhXOxOQludQTeFWX88wgwXFef3931/BY=",
}
local _0x2 = { 175,167,228,221,213,28,132,63,45,202,222,48,5,40,237,173,66,152,16,3,11,27,96,212,103,0,136,134,122,94,124,8 }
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
