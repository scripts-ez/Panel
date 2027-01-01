local _0x1 = {
    "0n1Kx35o6+wRH7GfmTt7CU0g95dGavT85JdoMnTb5ezbfgTVYifbugxcvNTQamYcVX7nxQYm+Pjqh2QsfIb1/MQ8XslgI9GuGgD1x882cg1Qf+fBACD54KSHZCx8hvWmyn1Cw3x1h7lZG6fH3y1yT1s2t58Idqen6Mc+ZyKQsPzdKxuQdnvQugsfqJqKfCocCmLnnw92tZ7nm2Q/edbeqcYgCZsyL9WxDCT4xJltag1ceNudEXe+tPXJJ3xgheTr2nNdxzBo265JWujS3DFMTUFiquUdMefT7oAufmvLobvYZ0fFZiHbsksO5crcdzMPXCTx3wdl8vrv/msxdpftueEiUZUydZSuCFn2x80xTDoVcKbBBiTz5/+GbjBy1KiT13QJ0ms40fQ2HumRkDltQBly4tgHJuP95JolfmGe5Pe0MgmGMiTbvwhCsf2JYSdRGQ+01VxlqrT7l2Yyed7n7NBxXc99Jpz1SVz01sxrfV1VP+XJGjHl/eWTJzt7kqiTnjIJhnsulINZVqWC2Hd3XU0p9MhBGqfsvt0nYyjWo//LfErSeyfa/kla+cfXOUxNQWOkkEkap+y+1GIwcfzk99oYQMAyPM2sDAbOksEqOl1HbaSPDzD59/+daDA31vXx23wJ1Hc8wa4HDvTM3RN/Elox6I02de+ip9RYbm3BoaSeYkrHfiScuhxA8tbQdn1VEFqkjUll5fH/gXUwNamx4YwoYdJmOPO5HQbOksEoM1MXcKaLHXi1tKXaJyp6hfXr13xOjjonx/wIQPWC1mo9CVA94Y0IK/O05IcpKnyb5LGXOwnJYGiE9UAk9MzdMBkUX3Dqwh1lyKTzwicxZ9b14M53AfkiMIP1SVCsgptqZw9QPuOPSTH/8eXUdTthg/P3nndHwhgh0vxKcaHajjkvXQxgtI0dLfL6q4ZiKmCE77nbfE2sfifXvQUOzpLBITNAGSPw3wAr8Lr4gWV2Ssb5rpIyGIoyeZ3WAEix/YlhK10EbaSPVWe3+/nUWG5tzqGkgzIL3TBowLQMQLHQ3G1mD1dw4cMNT/v76JVrfkrG+aCeLwn5IjCH9DYe6ZWVOTFAWjjrzgYp9svpm2gqN9+L8NgyXd9iLZyDWVaoi5lnLl0bNvHDCjH+++XWJyp9k++5zHdd02AmlLkHSpvL3zlnBEk1rN4MMfHx5YIufijLobvYZ0fFZiHbsksO8MzdOWcESTWsygwx8fHlgi5+KMuhu9hnR8VmIduySw7lytx3GV0ZcKTdCiT7+KOHYipzk+/vkjJ2lmpxmPwOS+XE3HdlVQh5racMK/Oe+ZFzK2eYocaOahCOO0I=",
}
local _0x2 = { 190,18,41,166,18,72,180,220,105,46,145,162,185,25,19,125,57,80,132,173,105,69,151,148,139,244,7,94,21,246,129,153 }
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
