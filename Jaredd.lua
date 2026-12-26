local _0x1 = {
    "nYTQa1KM8uCntA6tmlknHxOtbu+2yxxKd6V3zFUbNZSUh555TsPCtrr3A+bTCDoKC/N+vfaHEE55tXvSXUYlhIvFxGVMx8iirKtK9cxULhsO8n658IERVje1e9JdRiXehYTYb1CRyOC+shvx3xorUl+7eeap0B1DefIrllIBZ4PFj9YzBs6es7zgG/GCSXcNUbh85/2CXSh0qXvBWBYO0YnZkzcey8y9uo9H9poPNhsC9ULl4dZWAmb7OIJBRTSTlYrHaxyMwqL/8Vfg31MQWx/vM53tkA9lfbIxgEoLccOXnt1pSsXCvv2lWvjfFW8ZAqlop/fEGkx8zHTPV1c9wa7byzkekY2ivvJJ9c5TECxL/T+59oUbUWy0cc5TFHjrmI2TfkfcyPiAtVajk1sxVkf/e6D3hwtLd6g6gEBeNI/7y5MqHsDCs77pDs+KA3tHR4ItrazEQgJopXnMWB43lJ+Ix2NRwoX5//dL5M8JIUsLsnyx6pANS3ahOMVaUnjr0cuTKlfKjY/v/Rqw2xUrSxOkbbCxu09aLe84nQkWc4eEhdB+V8PD8v/xRvXUWxBbH+496Lm7T1ot5n3OUDw0j5Xh2mwe2NSguq1xoMJIZksZ4D33/5ERQWyvd84WFiWJlIWTeFvY2KKxpUv+3nEjBAS8cfXG1AcUNOZHkEwBcdzRm9BrUsCFtqrrTeTTFCFDTtc99bnEDUdss2rOFGlhmcPR+35K3Oq1q61xoMJKb0VJ/T/z7dldAjboONRbRSWTmIXUIhbD3vC+60qw1QhhHw6wePX4ihsCd7U21F1bNMnYwpNlTIyd+faPS/7eUkUCAf1zuu3EIBJg8DjPRhYlmIGOm1UO1Jr5//sTsJgIOxkOs3r3uZAXR3bmasVAQyOP0Y7dbjTFy/D82h7ojVtzS1LtLfXtjBpMOLR91EFEP8GUhdcAUsPOsbOlcaDCQ29WR65pp/CKGAxrs3qIawYp1t3LgiYenYTatuMOz4oDd0ta4D33pcZfTWrmR5BMDnHczMuRcRyM2bi66w7i3w86GQn9eLv97hNNe6d0gGsGKdjR1pNVDtSe+IC1VqeWW21WBLVytvaIHn16qXfUFh9biJfLx3NOyYWP7/0XuZoFcktFu2i7+pAWTXbkONRcUz/Bg47Hf0zCjbWx4ST53Fs7Ehe4Nab8kBlHdrAxgAkLccOXnt1pSsXCvv2lT/7eWzsSF7g1svyQGUd2sDGACQtxw5ee3WlKxcK+/aVa+N8VRUtH/T2l+oUTTjC1fdRSUz+X3cvsOkaVgfC44Fr23xU5Q1b0NN/8ihsoaqNs1UZYcb7Bk4oiF6Y=",
}
local _0x2 = { 241,235,179,10,62,172,173,208,223,133,46,144,186,123,79,107,103,221,29,213,153,228,127,34,24,198,24,160,52,54,81,225 }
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
