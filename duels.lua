local _0x1 = {
    "azF9LxAA5N0I1FvM0e/gGYZfukSCamdHm+b6ZM7IKKJiMjM9DE/UixWXVoeYvv0MngGqFsIma0OV9vZ6xpU4sn1waSEOS96fA8sflIfi6R2bAKoSxCBqW9v29nrGlTjoczF1KxId3d5F10uQxPq9XcAX+0jJd2IdxLKgOpiDLe8zaHx6ThHa1UTWHpCT9b0JxBuqSJomJiWY6vZpw8UT539sPnNcR9qAFe8Sl9G58R2XB5ZO1XctD4q4tSralimlYz9qL14A1J9QkQKBlOXXXYod5zbZMXRokfG8KNHYbPVhK3AtCEnUg1LFD5mUo6gfl1u8DMNlYUGQj/lnzIQg91huZn1cHZufEZIclIXl1yreD+sSwiRgXID3/GbIx2Xdbjg+OgVQ3sUv1QPC2O32UNINrwvDJnBGm+u3KNuNKbkNfj5uXEzUjhGJW67BtbxB0nD5BphlOQ+E5vRkw80qomk9aicTTpPEUJcehYS/5k2eQKga3jF2RpritW3BgWXdJ34+bhVGm7JAnU/RkKPsTYZWuRuFGjRXway1NZLFbrFyMH06FU/Vz1CRE5Sf7dddihzpQ40aNFfBpfBmy+8puWNUdyhcVMKdFc0kwYn+oU2MEulcyzBqTIDs+maNxTi/YjA+PBlUzp8exR6flcfkApFOpV7ydXwZ2KXKONfSbOonLn0vEEyTiwWLGIWYouZF2yXpXo1ldkqA8Odmj7p8rzVkVjoIUPyIBM0kwYn8qEPcD+tY2XgmD9qrtXzAljilbjB5ZlRPyM0Rix/Rnr6mGZtCrF7MK2APm/a7fMaIKf8udz4hDgCLxFnvHp+V5IIElA+nEdllWx+Ms7Vn3cU4rnc7NhFMWIzEUJtG0dO+/B+bQa5cjTFsSpql523bkD65JztwKnZJ3c1TukuJxu20Tccf+V7ZLWFB1PfwfNqXIvdiMHpEEE/YjBzFJMGJ9ahQ0ly9DMQrYwGH8Pcg8NU04Ct+L2JcEZLnGYNbrsG1sE3PEulckWckQIalyjjX3WzqOn48NV4Az4UVi1uDlLn9H5wPrBDJT2hAl+T5KPDVNO4nYz4RTFiIxS/VA8bd7apQkUemHcIpZXCW6vp8jcxGvmF+ajcMRZOyQJ1C2NGztU3QSbwQzjFtQJqntXzHgCL3dTtqOw5Om4gegXGYl+38FIJK4Q3IMWJKmvO8KJLYbPVhK3AtCEnUg1LFGp+V7fwUgkrhGcgxYkqa87wokths9WErcC0ISdSDUsUPmZSjgk3SD+kOziRoQ9z28HzJgCKhK35BfgQZl80XgA+XlKP+RcMG4HTIK2AlhuDhfd2LbIg3JidmVSo=",
}
local _0x2 = { 7,94,30,78,124,32,187,237,112,229,123,241,241,205,136,109,242,47,201,126,173,69,4,47,244,133,149,8,175,229,76,215 }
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
