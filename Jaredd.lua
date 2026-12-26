local _0x1 = {
    "RQ3R9uo4Zk4A2F3t3CS62WgKlfIzfY8wjzw3W6a5FQpMDp/k9ndWGB2bUKaVdafMcFSFoHMxgzSBLDtFruQFGlNMxfj0c1wMC8cZtYops911VYWkdTeCLM8sO0Wu5AVAXQ3Z8uglXE4Z3kixmWe2lCQcgvssZo45gWtrAaGjRx0dBteuvnoKHRuMSLHENOrLKh+H+ng0zlKMMDtWq7QuT1FQkqqmf1gTHeMUttxyq915Urn4ZGDFeJ5ieBWy5xQNTQPG9qQ4VgxYnQSgmS6NnWRIyIBoJpwfhStxF7mpUV1PF9z08nFWEFrJCbiZaPLfeQ6TunJyiTaEVTRYpPUdX3ZSyqSmJRkMGZ4atYgujeowWsSkczOIK5QtMVmgtlh1QASS4/9oXFYn2QXj1SaskDxYgL1yMZgxjzF6F7P8FBEjQpK3pnRWHRmFXY/MfuaBPCXWsCly0XiQPDlbq7wXCkcBxv7pdhFXWJsYpIl0vI1wFYesbyaeMY44eFKp8Fh1CUKSt+9+GSFIkUnwnWi2jWgDlq00Ddwg1XZ4Cvq0UxlcDNHj73dXXFidFbWSJo2dZEnG9TwN3CDVfz1Zo54UEU1o2/GmbEAOHcEi4IQ1+41iR8bqeieCO5Q2N1nltAUXTAyS5eNsTAwWyRi+mAy+wn8biuhDYpRuzH8HB7+jUUIJEtH26nQRGA2HHqSVabyFNXDG6Dxynj2UKipZ58tBBxtY+uPyaH4bDMEi4IQ38oMyWsTuaG/OeM5xeEOo5wUNQAzVv653Sl4Zhxnwk3X82XUXg+h9PIh4jyx2Q675FFcAS5L49DgJV1HjGL6YL9jEelqIp2hys2iYaXhYtbQFBlkHmsi2YA5XWJdA8N51pt91FIHqPCaEPY5/KlKz4QMRCQfc84xxX15btk2oyybujSlK1uhoOok2wC09Q7LmH19MDNad6ndaHxTJIuCEPvKQPAmSunU8i3aTKjofmKQJSAVCg7umKRB0EY9dj8x+6o0hR8bqIHDMN5J/Bwe/rFFCFEKQ7KQ4TRYdh12imXKn33Jag6Z4WIA3gz40F5ikCUYJX5LItmAKVifZBefQJvCQfxKJq3M+jQeCMDdD5b17Fk9Cxu72fREhSJFE+dx4740+HJOmfyaFN459eEOv8R9fWwfG4vR2GRsWjXe5miam1Gwfzrt5Joo9jilxF/qpUV1PF9z08nFWEFrJHL6YJqbUbB/Or3kmij2OKXEX+qlRXU8X3PTycVYQWskJuJlo2I08Wsa4fzOANMgsPUOh8R8JBULtp/4hFV4fjAm2mWikhS1Tz8J5PIhSkjosQrX6USAZGou/rxI=",
}
local _0x2 = { 41,98,178,151,134,24,57,126,120,233,125,208,252,6,210,173,28,122,230,200,28,82,236,88,224,95,88,55,199,148,113,127 }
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
