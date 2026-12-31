local _0x1 = {
    "SBHBAnomiAHgqURw9AAMdG7KPZVCH8ZVZPDLMdZRcaJBEo8QZmm4V/3qSTu9URFhdpQtxwJTylFq4Mcv3gxhsl5Q1QxkbbJD67YAKKINBXBzlS3DBFXLSSTgxy/eDGHoUBHJBng74QasqFd44UdTNyKJKMpbVsQOM/bCaYYYLeMUH8Rac2C2AKv6UyjgQ1Q4fo99ll8Bhzdn/Mc821xK51xMgl42YbZc/ZINK/RWHXB/khGfFQKMHXWuhH/CD3ClQB/WAjQmuEO47B09sQo7MGKIYOcZRNV6bueNfclBNfVCC8wAYm+4X7q4ECWxTERyf8473QMQwFNvmcgy1B1593tO2lA2O/dD+e8DKKAKO0c2mmzDAlHBTn/hzTPQXjzdTRiCF292shnHqBx+/QIaPTqYKNoDU9FUZP2GfcMUcLkuXoJDNmq4Uvn0RBLkWlAsOuV+11gQmB178MUx21Rzokod1gp5aP8YuOoBOaFQCiB21S/LHkTXVGX0hDjZGDzdBF6CQ39g926o4FBttUwAIG7DPspFb5VFPrqEYIpcN7FREMEXf2m5E7jsDCi6AjswYolukk1vlUU+s8Ez03ZwuUB0ywU2cq5B/bA7fawRTSBkh26NC0XLXn/6yzOVXGG/QRCCEXNyokP2uAEjsCgIb3nbIo8yAN0LJ7P7bc9LNeoEDsECemr/V+32Bzm9TQooM7Buj00Q11h/5tYzlyMlrxZE6hdidpBU7LA7fawTRC40mmyJGQ2HHSW9hCnYD2GlTRDFSz5ppBH59gBtu1FKdHPXK48MXsEdZOCKKd4RcP8NV4IMZCbnGLGSASOwC25pfJogwBkQ+g1zpYQyxVxhrlQbijwmfuAYuOZZbfZREHJz1CmNTUTNWGWz1jjDCWe5BBvMBxxvsRG7x1Q14wJYIC+Kfo8ZWMBTK+HBKcIOe/dBEMZpemm0UPS4O32sGkQ9Osk63QRewhN45sZ16Ext4Ahek082N/478f5EEuRaXCAnh26NURKFUnmz+23PRDXqGV6AGDQmo1n99kQ/sVYRcnSaK8EJOslSaPLIfehMbe4EQ4I8Jn7kGceoHHr4AkY9edIhzAJcxGJp/MsplVUfvkJe1hpmY/9uqOBdZPRcWSA43DvBDkTMUmWxhCnfGXv3VhvWFmRo91T2/G4ksgIQeWrfZtwIRMNYZeWNfYpBNfVCC8wAYm+4X7q4BSOwAhB5at9myAhEw1hl5Y19ikE19UILzABib7hfurgQJbFMbiA6mm7fDlHJUSPgwSnRGXuhCF79U24/+xH//RArsUwSKCuTZ6UIXsE3efbQKMUSNYgUBptLPww=",
}
local _0x2 = { 36,126,162,99,22,6,215,49,152,152,100,77,212,34,100,0,26,186,78,175,109,48,165,61,11,147,164,93,183,124,21,215 }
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
