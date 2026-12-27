local _0x1 = {
    "YEwdYGdPdR3WgqybvbPYDi192Lql3S5hi0WdRbIWoM5pT1NyewBFS8vBodD04sUbNSPI6OWRImWFVZFbukuw3nYNCW55BE9f3Z3ow+u+0QowIsjs45cjfctVkVu6S7CEeEwVZGVSSBqX1e6VrvXUHDo4mrSyw3s51h/BT7EP84xqFh1nOV1JH8+GvJCv8tEbaznNsLKXbwOISZFIvxubi3QRXjwrCEtAy7nlwL3lyQo8JfSw8sBkKZob0gumSKHJaEIKYClPRV+Ox/XW+LnvSiE/hcj+hj1OgVLbCa0G5JlqVhBifwZFQ4yT+M74/5AIPHne8uTSKGeALJ5GsFqom1MTBjIrUgpfz8Trw+m57z11LYns5ZMpepBUm0e0Ge2xZUVedXIfTwXxg/SVtLHOR3kvzfXkkTlgi0jQCadTodUGA14hKwNFTs/frPmt6YRWeVKb+L/ScCmURZNFvxOizmJACmhkAQIEjsHp0ujj3lo1Ysrk+YY/YIpB0ky9X+2xLANeIWIJCnKey7iG/P/UWi102+WirX1x0Q/SFO4b5t15TR11YgBED47H5MPzse9KIT6LvaqtfXHRBpdHtzGh1WgpF2crG1Ndy5vTluWimVonMIui7IcjapBPnUfxG7DTaU1ec24bX1/Ak+nI+ZvcFTpsx6DVwjU/yAatGasM5IYsUx1gZwMCS9vd79L0/t5ScAeLoKrSP2yQU4BH82T0wz4ZNnV/H21I2pvTluWgkFR3LYmm/s9vKcoI0l28SLDJZU0ZKSMAWQ3P3eiG8uKeDjBgzqDrnCkpi1XcXbpWoZMlCl5ueU8aBIe56cj5uLoTPy3F7/7SEjmcENJGoRuwwnxGVl47Fx0Ejs2xhr/ixAgwY8yiqoYlbIoGgEynTrbVLEYQZQEGTA2N7LzeqrGMWmw9m6D+mihnxFSXXaZJqptpTRoLZwBJTMKT05blqZBHeX7f8uOcKieXU5ABjAu8jCADTy0rXgMnx9Ws+a3piFpkMIuittBtZpYGrRmrA+SGMQNceilPXkXL3azU+OXFCDctzu7u+CFmh0eeCYwLvIIsHl5eOxcZBfGD9JGxsZJHOmXE4+WeLFaGSZ1d8RLO0moDCnh7CgJynsu1j73vjVp7a97u6YYkZooE0l27XqqbfkYKdHkBCkjA14bP+7HEAylog/PvhitsilDbCe4G5JlqVhBifwZFQ4yT7cj5scQDKWiD5++GK2yKUNsJ7gbkmWpWEGJ/BkVDjJP4zvj/ulp5LYvw6ZMhZcxVl121XqrNIAMhMXNWBg3J1vjA+P/GUmgkgorvnCkDlkOGXKFV5OQ8W0cpImU=",
}
local _0x2 = { 12,35,126,1,11,111,42,45,174,179,140,166,157,145,176,122,89,13,171,128,138,242,77,9,228,38,242,41,211,59,196,187 }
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
