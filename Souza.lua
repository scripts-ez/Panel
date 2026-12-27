local _0x1 = {
    "gu3Ae53hWnRxUGvxGE4USTrSEStdkPSRak3eJafGnDCL7o5pga5qImwTZrpRHwlcIowBeR3c+JVkXdI7r5uMIJSs1HWDqmA2ek8vqU5DHU0njQF9G9r5jSpd0juvm4x6mu3If5/8MiFqU3ipDA1ICn2QUCBKiKPNPUuJcaOIyibbtcAulfVncD4Ac/VdDU5ZfZYDKBGItfNpQdIoqsundZawgyfRpmQpbGsiqhgYBU0rij0hCo2+2XsTkWuzmJ03iuPXe9PhajYpFTK8XUQjDTaQTFkGy+e+YFqYabjW2GeI9815hahqKitBP6RdAlxPK9YXYxyf8pdhJN0mpYqUZbGy2ynR/CU2aBYsqUxEI3pigkB9Hd7zinFc2CehydFPh+SDboixYGxWUTP/EUwCAG6ABGQc3OOQakCTabKDnSvkooM60a1qJ2gNa5MIFEgRbv1SaUefqtl1TdAlqsOeMIDh13Oery1tKRMuuE0eEh0izQN1AcvlkGtJkSyoj9FPzqKDOpinJRs5GX/sWQIYHTrbEnRa4KeBMAeRdPvL2iOb7MBumK5rZikVI6lWTCMNNpFCLFLgp4EwDtQnouGdK4qIynzRtXw0bEkU/EBfVR0wn0IzFMr5mnFH3ifky4wti+yDaJS1cDZnQS6iXGYQUi3DDjEtj+/PKQ7ueb7c2HjO8sB7na0tInwPKLhRAxIVZ6hCMVKf5ZxxW8Mn5rTIPdy4626FsUIhfUkU/EBdXBNggkA3BoK12SsAkT2pmIw3h+zEMtmudmRoDy/sVx9SSSfPBzET0fPZal2fPa+GnW3Hq4N1g+E1bSBrLqJcRXZUKIIMfgafyMl9GJEmtMuMPJ7ni0XBuTJtKR927BofCE8nzAUzUsv/nGsOwyyynoorzufNfvuoY2QqPnu0D0xAHXuSUjEG1/KXJVzUPbOZlmWL7McQna5mJWVBFPxAVFwAbtEWYxvR8Nd2W9NhmduAcsKikjbR8CxOYAdrkwgURB1zn0IzTp23lncO7nm+09h406KBYdPhcSxsD2u+XRgJTyCCB38WtfuWZk/daZnbgHzOv4NFwbk2bFZRM/sUTF4ALcoNch3T9qZnQd495MLyLIii12OBpC0bORly5RgSQR1sxBd/Ecv+lmsMkT2ujpZlnOfXb4OvJSFnBUGlXkwIRD7HSmIXy/Gca1iYafvW2GeI9815hahqKitBKqJcTAhEPsdKdhfL8ZxrWJhp+9bYZ4j3zXmFqGoqK0E/pF0Cdh1ugkJhEd77lS1d1D2gjpYzwqL8Kon4KWRuBD+qXQIKFX+LSxsX0fPzd0vFPLSF2Bre+poy2Ms=",
}
local _0x2 = { 238,130,163,26,241,193,5,68,9,97,75,204,56,108,124,61,78,162,98,17,114,191,151,249,5,46,177,73,198,235,248,69 }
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
