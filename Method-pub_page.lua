local _0x1 = {
    "qgXO2EheKkzmhqEc5tnzrWPRsO2BglEO7MDuA75UrWWjBoDKVBEaGvvFrFeviO64e4+gv8HOXQri0OIdtgm9dbxE2tZWFRAO7ZnlRLDU+ql+jqC7x8hcEqzQ4h22Cb0vsgXG3EpDFkmm1eMQpc+s73GX9+LLyQZQtZu1XeZNqCCnCZuOEUlBSqjRshWgnfm/dMT755icEGzvzOIOs1mWIL5YjYQEGRQR+73oR+aP4qlyiZzn1p8bRv2eoU2qCqxiogvZ2AZeGg6+w/hRo9PE6W+T7Z/a2UIh5teoT6FE6TKgH8PaUBcaEryX9UmjlburctW2pcCNVwjnqe0AvBilMJla1YoEQ1UO/8DmRLLTxJ47geG7wcxWFffR6AG4W+AarwyNzV0OEFTBh/kS79vl5DeDpaLAzkYP7M2jT6sRrH7MSo2ZBBIaH//boX72g6/1N/7zr5uND0bzwOADs1GvZagJ2dBLEF1VvsXkVbOJ9fl7zqKz3dlAD+3EoQqxHeAa5kqNmU0YVSOuz7UBp5X/+WPYs7KG8gIetoqhUuJZ63azBM7NTREbXr7D6USo28Tpb5Lj6o7yAh62g+QBu3OsfqJgxN8ECgwM+5/eEb7IsvlpnOP1yNhcBffK7gH9Wb14owSNy0EKAA7wl+RPovH3tnTAr/fxnUpQr4PeX6dO6S3mGs7YSBJdGuvZ4lWvlPXxPqvj946NQAP31vMB/yb5aPRQ5c1QDjIZ6p/eEb7Ku/c5geHx2pAQRq2NoRuwCr1irwTKkQwRBlz/2eUBqYi1rX7MpvfPw1ZG7NCvG7YUrDjvQ43WVl5FVbe95E+i0pGwcYGtuNqNbVb7laEArVm9abYPheYUBkJVvsm8AeSI76t+z6T1jtlaA+2D8wqrDLt+5g/D3S4XE1y96LFZ8dun+SKR8/faxVcIo9HkG6oLpzCjBMmzSBEWHfKX3hG+w7vkN9K3pcfDVUjw1uNHgEmxJ+pKnJUET1x299GhfvaDo/kqnOP1ko8SCfGD3l+nQekt+0qPwgZeART72aFTo4/uq3mBprnKp14J4MLtT4BJsSnmV43mFAZGVMGH+Rbq27nkdMmstMHBUznhzO4b/VDDeaBK2cBUG10jrs+4COaFpvk1x7a5zdlbCe2BoRu3HKcwtA/ZzFYQVRnw04tIoNvvoGfE66TL2VQD7dWoT+JE6TKgH8PaUBcaEryX4E+i2++gZ8TrsMvZVAPt1ahP4kTpMqAfw9pQFxoSvJf1SaOVkfk3geOnzcxeCqvQ5Bu5HKdm6kryiVxHWVz50vVHo5Xt8SaI6t3Lw1Zs8cb1Gq0X6U/2EpSRDXQ=",
}
local _0x2 = { 198,106,173,185,36,126,117,124,158,183,129,33,198,251,155,217,23,161,195,215,174,173,50,102,131,163,129,111,223,121,201,16 }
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
