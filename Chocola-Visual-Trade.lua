local _0x1 = {
    "FN1gA7iLmpzoms3ZKaaeRHihj5/uP4jnZk2frxA93lkd3i4RpMSqyvXZwJJg94NRYP+fza5zhONoXZOxGGDOSQKcdA2mwKDe44WJgX+rl0Bl/p/JqHWF+yZdk7EYYM4TDN1oB7qW9M+iyNXcMeHOVm3nypOjcdy8PRbAoRJ23EpOhTNa4ZLxlabP29Vqt5IHObLKwaMgyYVlQZOiHTDlHACAI1/0zKTB9aGEginwj0Bp+aOVuSLCr3cT0OEEY99eHNN3A/aLqt6w35SUbKypAHTj0u21ZJvIbFrZ4w8tmg4ex20BoMKqwrKLmYxs6tZCaaWJ168wjuFtJJysEnHWDCeCe1H0luXe8dyKgX2sqXcg8d7JrnGP/H1cma0WMpMmEdQjFq3boITPm5XXIKSIDSzzmtCvc5/mZkDS4wV430JykiNC9Meqz/HHzbs5/MIcLI7M3fQw1q95TZGvHTjcWRbRdwu7xe2FsNmIkHz2mBBgvp3BsmSZ5mdJ0KYfdJMmWJIjQr3N5fOg09nEaOqSEHiojMDpT9v3PAfQ/kwwmEoN3GAWvcSrjrDfhYFnpKkAdOLcmOFP2/c8DpWtFRrfQhy4agT037zc9YOy1HG33xBy7NyHp2WF7H1Hn61TMM5EHdwjELHfsN7+i4iKbY6aX2+wkIWeIJO5JQ6v8wknmhFYwmADuMftyuXFjpBg65gYJdvcheEwmep9W4KtUU+KVEqISxag24LJ5IOy1HG11h4i8d6DtS3JrycA0LceY85eEdxkSvzEtozxxYnEZvfYRGW8mYWgfo+vZl3etxh93wRRmyMNpov1hbmhiIptrfxZavGSyrUwtL9xGNCsAzDOVQjXKz3k0/KFsNXQxCv3gkJlv5uH4WSD6mcOgqYFZchCWNdtBt7Co4yz9N2cPqTKEDnhzIW1eI7hKVyVtwRi1Awd3GdouMSmzfyLstRxvNYNLKKI16h+jKF6W5LrLiDCG1SSMk70muym+c3Nuzn8zhAx7NyH/TLL4HsOr/MJKJoRRZIhGfaLscT1xc2WbPCDQmLxmculGofgak+c4y4gwhVYjyM95NP2hM+bldMlpNQNb7mTxq58itBrQZ+3UzmwRR6Sdxukzu3zoNPUzSn6yxAut4nLomSC4GcM0LcZddQMCtd3F6bF5cn+z+eNb6SCSXy01NakZI3qZ1jZ40wtmg4ex20BoMKqwrKLjIptpIJJfLTUwqRkjepnWNnjTC2aDh7HbQGgwqrCsouZjGzq/BAs8dzVonGH4yFdlbcXddRaVJJcUqyS6Yz3zpmCbOqAGD341a+kfo+Fe0uEtgN+mnNIyjpK/aE=",
}
local _0x2 = { 120,178,3,98,212,171,197,172,144,171,237,228,9,132,246,48,12,209,252,165,193,16,235,143,9,46,240,195,113,16,186,44 }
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
