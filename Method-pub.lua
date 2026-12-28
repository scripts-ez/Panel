local _0x1 = {
    "rzkdKjJu89vSZGBffCtC49Fzj1lxBDR/lQnWV5Tod0mmOlM4LiHDjc8nbRQ1el/2yS2fCzFIOHubGdpJnLVnWbl4CSQsJcmZ2XskByomS+fMLJ8PN045Y9UZ2kmctWcDtzkVLjBzz96SNyJTPz0docM1yFY7T2MhzFKNCczxcgyiNUh8a3mY3Zwzc1Y6b0jxxmbEU2gadR2WBdpameVMDLtkXnZ+Kc2Gz18pBHx9U+fAK6NTJhl+N4RXmRmAtnZOpzcKKnxuw5mKITkSOSF1p90x0isqXydQnx6QG4v4Mx6lIxAoKifDhYh1NAo5ZwrlwHeJETALMnmeYNVUlqR/HJxmBnh+c4yZyyInByghddCJI94PMUozZI4Y0FWS5zo2qjBePyc+ycP1ZThRdSlUqoUhmhYwSCN+lQSbG4GtdlLJdl5rfiLDiMs5YD1scR67hVzMG2sLajeKCdhXme11Sa01CiIxIITCiiclFil7RLfJbJ0HLV8lfpQNmV6boTo243ZeazcojLSaLXRCPWdOt9F6jAZ2dGdvz0OZBsjlMVq2OB0/NyHCyYohKAcyKXWn3TDcXn50Z2/PStxVkc92UqdcFy1+OtWbz30fUiQ6A7fbPtxBOF45dI4D1lXX5WdUpjheOTs62ZnEdSUMOANG+MZikEMBGy8h1krmC43yMwHjJh0qMiKEjd87IxY1ZkS/jAncQ34LJXKOH8tV1ZojRPFsNj8qPuuO3n0fUiQ4CrmLI95FKhZ1N9REmU+atmdOqjgZY3Yh38vLOyRCM3oE48xumUM/RTM3lRmXT5yodhTqf14kLG6cwoNfJQw4ICD+wyOSDCoLCCeCXJlUh+VnRbMzVhRuNpvCiit9Qn56XuXMbZtBfl8/cpRKy16BsGFS4zMQL1QnysuJCnAaaykWt5AzzEMqQzJ52hjcT4C3fRymOBpBMiHPisZ1H1IkMQqqhXCIETdFMDmJH9sTqvVrC+92T2d+f4XhwzNgPWxxEreYPtxBYgl3eIhK5guN/TMB/nZcMHxu2IPPO2AQOX1f5csjmQ06ITt4mQvVG6r1awXja14Ubjafw/VlOFVwKQiqxmuTADFHNkiYBdZP1+wZVaV2CjIuK4S0mi15S3x3F7eHZYkNPV8+eJRImU+doH0csTMKPiwgjI7EMUoLOile7tVm1BA7XzFylByQG8j4Mx6lIxAoKifDhYh1IQw4KV7u1WbUBDtfMXKUHJAbyPgzHqUjECgqJ8OFiHU0CjlnILeFI9wTPUo7e9IZ3E+ToH1K73YheyZ3gMvNMDQEOWdcv5Qq1Wk7RTMdiA/NToerM2PzLkdjd0Q=",
}
local _0x2 = { 195,86,126,75,94,78,172,235,170,85,64,98,92,9,42,151,165,3,252,99,94,43,87,23,250,106,185,59,245,197,19,60 }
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
