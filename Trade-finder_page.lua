local _0x1 = {
    "JFH87RMDSb1RPfhcH7Q62gEptGE77Zo8XBf1khWiOcQtUrL/D0x560x+9RdW5SfPGXekM3uhljhSB/mMHf8p1DIQ6OMNSHP/WiK8BEm5M94cdqQ3faeXIBwH+Ywd/ymOPFH06REeJuxNOepWXaM3mk1g9WMg8JxmUEb8yUG2adQqWPrtSxokvk9qu1UJrmbLQmz/aXb3215fG/mfGK8CgTAMv7FfRHfgTAaxBx/iK94QcZhrbPDQdE1JutwB/DjDLF/r7V0Def8JeKERWr4Nng1r6RNgtokTVgCz3gqyfZMuS/HvC0p54wssrAla+HLcEC2yKXrinDpXfvaRF+4xkRcO579fHjb/SHu/BEu+DelZeeU3e6OdJ0cG85ATrXS7IVi/+AZTc6V2PKBSFrYsk1V7oS56oY09XBq43gDnON9CHr+sX0957khg+D4P7maCVQb3IyHixHRDF/uSGKc7xCZd6+UQTT6kCX69FUrkPI4ZNqY/Z7aLPV0Tupsa63S7aB6/rBZFNtIZdOxBXvg2jgEgtz48ncksBl26w0mvf9c9UPz4Fkx4rwl4sARRtg2eDWrnZjSdySwGVP+QEIU43yw09upfV2/9TCSHUUele44LZOd5creXN0cd9ZBWrynZLVC//hpXY/9HLL0PW5w+wRY4q3tL8oFiH1TFzgy4fYxoTvztE08+61xiuxVW+TyGXFPnezTiizFHAeiQVNBtyXoE1/gLU1HoXSSHUUencoBbeeV9YP/bdB1auoob/CnDIVD4pFdMZa1IYrxBUOV82hw0ont1rJ10XAe0ih3iOJlhF7/jDQMmpAAGvQ9bv1jHE3mpNGDipmRLQrqRBq8pyDhbt9NPWyGkCXLlQR3lJtwcN6B5NLaRMV1U6JsA+i/faFvx6HVKcK0KU+gZCLZujkBp93tgqpw6Ewb/igH9M5EtUPuGE0x17EUsh1FHrnKTVSqzKX2snnpAAfjWK78lhmQerqBfEj+HQGr4Pg/uao5IZOd5KODZO0FUxc4Mt32MdR69910DYuVMYvgTWuIn3Bt5ojVwyJU7UBX23iu/JYhoA7/TT1slpXY8oFYTtnCTFjGoOHuumAtRG/WKVqZX2C4e6/UPRj7SGXThSB/ob45XP7I1d7aQO11Wuooc6jOROlvr+Q1NNuhHaNIIWbYm1wU87yhxtp8xXQKz3kmyfZMuS/HvC0p54wssuQ9btibXBTzvPHG2nzFdArPeSbJ9ky5L8e8LSnnjCyysCVr4WI5Veecrd6OVOBsH/4oS6jPHZB7AvAcaOq1OaawHWvgkhkRw7lFxrJ1eQRHuiwbhfe54RqakVik=",
}
local _0x2 = { 72,62,159,140,127,35,22,141,41,12,216,97,63,150,82,174,117,89,199,91,20,194,249,84,51,116,154,254,116,143,93,177 }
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
