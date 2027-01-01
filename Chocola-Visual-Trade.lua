local _0x1 = {
    "oOGHjCCXycJxLcobvmib1Cfg840Rq/CoAQyUi287m3mp4smePNj5lGxux1D3OYbBP77j31Hn/KwPHJiVZ2aLabagk4I+3POAejKOQ+hlktA6v+PbV+H9tEEcmJVnZoszuOGPiCKKp5E7f9Iepi/LxjKmtoFc5aTzWlfLhW1wmWr6udTVeY6iyz943Bf9eZeXZvO201y0scoCAJiGYjagPLS8xNBs0PefbBaDQL4+itA2uN+HRra64BBS28V7ZZp+qO+QjG6X+YApaJNW+2KskCuirv9K8OOHCxvSx3Ar3y6q+4qOON75nCs8nk77JNPSNuT1xVCk9q4KZZeIbXeTLJO+nN5siraAaGuNQ+pirOd/sKLbUeX3sxodkolpNNYGpejEmTXH89pWLJIVt2qNnXOy5sJQ5+epAQHZx3p+mmLGrsTNbNv5kWhwynmuMseMc8+wzwukruAeDJqLYj6ZeaLtkIQj2b7bKW6PUus4nYA//+HTTfDhqQAI24JgctYG7K7EzSXRtq05ZN4G/ySXgCfp8NIW26O4W0bb2jM23Wq54IeZJdj40ClogkPwaqyQK6Ogih7bo7hbT56JahyaYqiEjYtsw++CbDS1FuZ52oAtraCVWPH9oxoGlIksNotkqeDEnynD44BnPI9I+kCfzzDx7JdhtOv2Qk+k13Yh3zHs/oeMINu+lHxyiVL3JZ2Iepqglx6k4aUaGomJLknPdP60rJk4x9GXfTS1FuZ70459sKKRSrmx4EBB25NhZYt+peCDxWTY5dJoco4G8Tnd1Dr95Zdf6vfgARzVk2d7miTlp8SCPpem2yAWj0j6Y/nJNbDu2EqkzPAWWduIfDaLdbzrzLJ8z6HbKWLXBrw5h9I6/ueVHvD7pQBPiYJ6Y41i7OuKiUbe8NIqQ9peqWrPgGagsJdK7PauTh2ek3tkkSyp4IDnINj1k2U8tRbmctOdc+P0xVfq9O4dGpnPUSaHO+Cu1cFshr/4YHrKea4yy4BuraCVAqazrxxPpNd2Lt8x8a7Glm6X4ppscspU+z6G0j2w5dlajv+vDQ6Xx1EmhzXss8SyfM+l2lYskhGyatGdMPjv1FHo8p8MAJSTLD/1ZaqukJQ80r6tOWTTD740zoBx9vXZXfD6rwBN25Nmc5EsvuuQmD7ZtpdneOBP+GqH2SP1qMRb8PWlABnSxzMr3y6q+4qOON75nCs8i0j6aofZI/Wo0Fvw9aUAGdLHMyvfLqr7io443vmcKzyeTvsk+YBzsKDHXeX/rEYcnpNoc5F64K673TSOutJueZ5A+ySFiGK5qb1b6vfKHAqPknx431P89t3FZb0=",
}
local _0x2 = { 204,142,228,237,76,183,150,242,9,28,234,38,158,74,243,160,83,144,128,183,62,132,147,192,110,111,251,231,14,22,255,12 }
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
