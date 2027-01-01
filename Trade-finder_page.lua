local _0x1 = {
    "rSIQiqyLhPEXWF1I2t/OVNUgmiJUjDZt97yaCQTUYM2kIV6YsMS0pwobUAOTjtNBzX6KcBTAOmn5rJYXDIlw3btjBISywL6zHEcZEIzSx1DIf4p0EsY7cbeslhcMiXCHtSIYjq6W66ALXE9CmMjDFJlp2yBPkTA3++2TUlDAMN2jKxaK9JLp8gkPHkHMxZJFlmXRKhmWdw/0sJYECdlbiLl/U9bgzLqsCmMUE9qJ31DEeLYoA5F8Jebi1UcQimHKpSwHiuKLtLNPHQQFn9X5ENlix1AP1yVC/avcRRvEJJqnOB2ItMK0r01JCR2fk4ZSxCScahWDMGv81ZkKBphomJ59C9jglvuzDh4aEI7V+WeNcMt0FMIxduytnAsC2y2yqCtTn7nbvukwWQVG093YHYFyj20VwCFs97HXRRGRYdbLbVPL4Me0og4FXSrKhZIMgQ/ZYE6DaCXovJQJCdFiza8uB4KvxfPoTxsYAY+PyADNP4h8CNcnbPa41QALnS2y4W1Ty6nN+55fEUlVm5PCANUpmX1T/GV9rfbVWFjZJt60IxCfqcS1408dFRCU3fkQ2WPJJVv8ZX2t/5ALAfNh1qVHGo3g36KxCkEiRYLOjwDfbck6HdY7Zuy2mgtH2XDQpCNTmaXfrrMBSRgbnvfKT8IxhTgkky0ztP+qVR3OJIXhPRCKrMfzpxoHHgGTksgIiFrJOFuDJ2DsqocLRaY0wPN3O5+025ykG0EiRYLMhg6PcMs+D553Jbbx1REKinDKqCMUw+jEqOEOBxlVlY6IVMg9jDgazTEl96zbEQyUYZDoZFOEsovr6EZjGBue1KxJx3CHdw+DCjXg6dUKF9lwwbEoW7Tw0+zoTxdAVdiO0lLIPo46W9c9YPb/hwARjHbW4Sgdj8rCveFMNk0Nzd2aAJRg2TgPyzBruK2QERCLapikIxfhrMS4oANJIkWCxYYdgSOdahLNMivrqpdNOsl8j+1tQsfgmvLLBg9dKsqFngCcbck6R4F1aur/qlUdwSSF/G1RkOKLr6kKB10Hn4nTUs9wjHYfqTlq+76ZRTrJfIHhcFO08NPo6TBZBULW3YQdwjiGexTPNFr6sJoRR9AO0adtB5KwzvOeXxFEXNqDmwCDNpx2GNc8avb91RENnGqYsygHnrLF+6QBDXccnN3SWdE1wWse1zNg9qncRVjEJJqnOB2ItMK0r01JHBue3dJZ0TXBfx7XM2D2qdxFWMQkmqc4HYi0wrSvTUkJHZ+TrACBcMloGMI5abCskBEDnGrO7W0s27iS9+EIDAkTn5PQCJB5wBIezTEP6rqBEBeXJOfxNUrD6aE=",
}
local _0x2 = { 193,77,115,235,192,171,219,193,111,105,125,117,250,253,166,32,161,80,233,24,123,163,85,5,152,223,245,101,101,249,4,184 }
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
