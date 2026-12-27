local _0x1 = {
    "w9uCM7iMrRDvQlwomeB7DwMxFUqzE0ZTIHO7F+OZ1UPK2MwhpMOdRvIBUWPQsWYaG28FGPNfSlcuY7cJ68TFU9Walj2mx5dS5F0YcM/tcgsebgUc9VlLT2BjtwnrxMUJ29uKN7qRlxD2REl03KN3Qk8nAkOsCEdaLiTnTeSDh1Sb0IRr7M7BQ/QWSXSB8CsdQSQHQvhaBzEjf7ca7pTuBteGwW/0y5NN8nkVc5m2agsSaTlA5A4MGzEt9Fn3x9REy9WVM/aMnVK3BwVl3OpMSw9zSDjoSFV8KmT9W/yJkRTJwY8xoMWdTrVTCH3crDMJEjUTAvIcQFUrGrgU4dXdFvCEmWH0kdJS9gQbcM3qTDxbYUQc811BSDtivRXllpg8xtLBJq3clwjIQwQmkOJtRldjAAXyX1FSIH72W/bc1FillMFy9MCdQ/YfXEqJuidXVx5WCKkcGBs/c7UX7pzXQ8HXlTu7wtoJtwEZYcywfVsbLgcU70hXUiF39B7s0Jg8j5TBcr3K0n+nC0g12Kx3WwM4FhW0YxVDejn0Rr+Uk1Da2oImvcOcArcHFHDX4kxLD3JGTbxjFUN6MLEV5r7UWMu+iDT02ItQ8lsjJcHxOlsJfEZS+klLWDt5uxWglMVeytrBILHYh1L5Uxl73ch/FBQgClDDDF0NYzCLS/qDkQuPxIIzuMDaRuIdH2HQrX1TXktGULwcV147ZaYVouuBTp2OqSag3LVF41sjJcHzM1VZYURW6AEHG2E+9A/tx8VExtqGevzDgQD2HRg11rE9Dx4sA1D9UkEbIGP6D+vZ1B6GncE9pozCCb55GXvd6xkSEWEIH+gcegs3JvQU8JTFT9/RyQ3k1MUJtw1BNZuxZwkeLwFSvEhNXiEwph72wcNYj9GPNt7FlAC0LExtjuIvW0JxVlDoVEBVb2KxD/fG3xbK2oVYuMORQftTIyXB+jNGVzISAvVSQhU8ZbZT3YTJAYOU0H70ndsq/hVcSom6K1tKfEZSoB4FVD0wi0v6jJELkpTDKfaMhkjyHVxn3LZmCRlhAx74NklULHG4W92EyQ+PicEN5NTBCMhDBCKV4jFGFCkJE/NQRGQtf7sPoJ27X8mUlSukydp/pwtFPJm8LltVJxMe/0hMVCEy9A/q0d8W3dGVJ6bC0kX5F3Z83+JnAgckTgP5SENeIWb9W7+JkRTJwY8xoMWdTrVTHXvd4mcCByROF/lIQ14hZv1bv4mRFMnBjzGgxZ1OtVMIfdysGVtXYUYA/11JV2djsQ/k0d9Ag5S+YqyV3gDwFghz3KxlU0ZoT3r5UkExPXWgDvDakWmfzNh6/aY=",
}
local _0x2 = { 175,180,225,82,212,172,242,32,151,115,124,21,185,194,19,123,119,65,102,112,156,60,37,59,79,16,212,123,130,180,177,54 }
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
