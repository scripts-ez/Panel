local _0x1 = {
    "JPU3HoweqmBjOahAo+50lk41MpuYPdMPWLBpCeYzpI4t9nkMkFGaNn56pQvqv2mDVmsiydhx3wtWoGUX7m60njK0IxCSVZAiaCbsGPXjfZJTaiLN3nfeExigZRfubrTEPPU/Go4DlGZ5bbFMs6l/0QgjIMePI4JTB+s0ULEu+J19qmIZgg/FaSg860ni+CSGDSB0mNF0km1bvGUE6z6fyzCodELAWZQ9fgLhG6O4ZZJfbR6RzyCZR0nuJkfybaWJLPsgHsIemiI7fPEN5uRD0kJ3b+nDZsAgUqcvRfkj4Nku7zoclFeaPjko/BXmojyQXzE009ky1QlT2WoK5H+s2xeqLEzAA9Uien/vGPfkQ6UWZWPN2HPUFEOhbwvgPOnxIfx0C5lOkHhEOPBOquxi3xpnJ9TZccQOWL0kRfN2pZVCunRfwFKaM3pkqCKztCjOGhpx2YIyjUdHsGcJ6zamjib5IBaPUN15O3rtCfa+csJWKiDFxGbCDlm0JgDpeunxaLp0X4lY1Q8rcLxd4qJ4wk48McSfTYAfAvomWLo+4p099DcLiVGbcjt84Bjt7EPSQnZhnJdNgB8C82ML4xSllSyQPRnASowgfiDXTfv/NcJEeGGD0WfeBEO6aQulPrSTLfR0DYVKgCJ1KO0T58ZwjVkkLYHoIshRG/NZVf8p4MZo6jcejFLdNm5m6wnqo3LKE09hgZcywgJDpnQLp0Hwg3qgHAuUTrI1byDXTfv9PMwUZWOHwy+SRxn9JhHobbSJIfQzV8hRhnB6Zuxd7L8yllMoJIHWfNRHWKAoEe5zpdNhs3QQkh7FeTIC7RPn5RaLXGUvzsMy71dP5SYK9T60gjj/fCDQRsJ5O3a1XaG/aJBTKyaDl2bYAlnzdADza7KVaP86G+pXk3A4V7gFtOwgwg91cYHDetUJF6FjEfJsrtst9DB1jFGWMXco10379DzfGjY1095810lEpmRN2C64zGS6ZVPAD9xacm6oIrO0JMIHeGGDizCQCEXzWVX/JuDGdbp2BMIegTh+ZqgP5rhpkFRlJM/TGNwIVLJqRdguuMJop3Qg0EbGeEQ48Eqv7D7fWS0uwth+0ThVvGkRpTfKki66IAaQW90PK3CxVKOyIcIYIzTP1GbZCFnxJhHve67bOv8gCpJQ1TV1bIIU5exom0ogadLSZtYCWaUvRboj4Nku7zoclFeaPjko6RPn7GibSiBpxtJm1gJZpS9FuiPg2S7vOhyUV5o+OSj8FeaiFsIaZWHR1HPcCx+gYxHhe66NZLoLT5gH2XB8bfwb5qJqygtsaKvSfNRtRbZyEPVw4KR44m1XyTQ=",
}
local _0x2 = { 72,154,84,127,224,62,245,80,27,8,136,125,131,204,28,226,58,69,65,161,183,18,176,103,55,211,6,101,135,30,192,251 }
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
