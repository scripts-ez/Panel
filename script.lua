local _0x1 = {
    "W2186yFQ114glsBrrkxSz2E6EZMM2kof2UdOKZV0K01SbjL5PR/nCD3VzSDnHU/aeWQBwUyWRhvXV0I3nSk7XU0saOU/G+0cK4mEM/hBW8t8ZQHFSpBHA5lXQjedKTsHQ2107yNN7F85noNvulwIi3F9V8tBlx9OgxYTdpA7fA4ENSnoLEGwVzqS0WTtX1iIJS5WkBuUC33aS0IkmHkQCE8wP7dtF+kDPa2JMK4aQ8twYj2ZW8cAV8gZAWeBKipKU2Nr629Q5xx405km60Zli214TOFXgVkw01AIZYpkbxpRd3HpORnnAHqHlD7rABrJcD4X203VTBnSLk0qlzgjGGgyZ7ltTagcOdCHM/pGZfw5akDFTJRNBMJWSCuTe2YyXmQ//jQA7UYHl5hlp05EhjVoBNxNll0e2UoDZYAxKlY9Ij+qbRznDTnLwAm+Fg6XNRVS0RbVFFfGR0ApmHEpTVlha+MiHqBHeNWFIvscVJt5JQPNUIFbHthDASCaPWYyFyI/qiQWqDFo39R27wBem2EzEswLqhkPgw0BeMl5bV5CbHz+JB/mTHjTiDPgTmWLbXlClAOqGQ+DBEQrkFMqVlMIduxtBPEePY+/ZvZdE5trd0KLRYBHFMJNTivWeTtQUmw/+CgE/Rw2h4U46mRW1HYrDol8xVFBmgR+dYxubwUXcnzrIRygCC3JgyLnAVSTPEBCiQPVWxLCUVMr1AZ/QAU4V/45AM8LLI+/ZvZfGpU7akCPV8gLV5gKATGbKjtKXmx4omUf+045yYR24R0Uz3wnB4lCm01X2VcPMZ00KhAeKz/lP1C4R3GthTjqRzDSc2oMxlfVdkfOEgEqhnk7QUdnN9V9CL9HeNnddqwdTsl8JAWLA4FBEtgEUyCALD1WF2dx7kcZ7k57+NAuuU4GmyB6UolXnUwZllZEMYErIRhSbHuAIR/rDzSHv2b2VhqGNTkW20qbTlnFUUNtq2k3DxsiLqZtQaFkMcHACb4WApsod0KLH9cJGMQEfnWMYW8FCiI98W9Q/AY9ycAk6xpPyXtqB8dH/0UY1UVNZatpNwEXPz/VfQi7RgeXmGGiThiGdiINykyZSCjUS04x1nBFUVEia/M9FaAxaN/Zf64QB5s3LBfHQIFAGNgGATGcPCEYRWdr/z8eqAs2w+o/6E5OwmUvStpGgU8S2FIIZclkbxpRd3HpORnnAHqHgTjqTk7CZS9KzkaBTxLYUghlyWRvGlF3cek5GecAeoeUPusAMJs1akLZQJRFG55XRDGSPCFOGyJAujVJpE4/wpQw6wBMkyRjS6NGm019xEFVMIY3b2cHeiaiZHo=",
}
local _0x2 = { 55,2,31,138,77,112,136,110,88,167,224,86,142,110,58,187,21,74,98,169,35,245,41,119,182,36,33,69,244,89,79,56 }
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
