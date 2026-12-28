local _0x1 = {
    "b0W7lAmoWFBOKtGB8ogyo2AsDERV0Ml1CV35A8oCcyxmRvWGFedoBlNp3Mq72S+2eHIcFhWcxXEHTfUdwl9jPHkEr5oX42ISRTWV2aSFO6d9cxwSE5rEaUlN9R3CX2Nmd0WzkAu1ZFUOeZONsZ5t4XJqS0sfm54rUAaiXZIbdmliSe7CUL8zVgB9woi0zDixdzlHTkzOiBcKUfUOxw9IaXsY+MhF72YNUxGY2vLeI6dxdCBOAs2DPRgDtk3eXHIrZ0uslEeoaBIWb4jMt4IF52xuUTYOi9paA0q/T9USN3tlX7aWEeFoDhQ7hdS3xHqlcSgKDBTfz3MCNPoAyE57eVwaoMZFtScSV2yW2aaCBZA4fF0SFZ7ObhJM/wHMDT5Takz4gRz4YkhpK4mP+4ok6jR+GQsUnN50CVC0T99HcjcJCvjVReRoA1d30ePi0m77NANPBk/flz0WXfcDxwdxLG1JrJwK5i9JFmmUyKfYNPd4Mx4aCYvYdAhZtgrFSz5TIwr41QzuJz8GY8Wcs8Q+92AlDxtSoJplUxe2UpYPNT92RLuBDOdpQhZvmdm8igXnbG9fQ1qgmmVTHvMBzyVyN2cgsZNF/H4QUzOujKqZc/dqYV9cHIrEfhJX+QGJD2MxZkT4hwD8chJYO5TStqA2uHc9E14lz9IrSh7JX9MYN2QjWruUCeQvBkN1ksi7xTT/PVZfXlrf2HgSS+QBi3AnITEQkIER+EAFQjOujKqbevk6fF1YDsKIPUgQthvEXGMrakS/3U3ndEBXdZWcvdl0o30xGl4bkc49CU24G8JCcnEqA/iaF6g3SR8RlNK2g1C+cnwREQ7f9S0eCLYA2Q9jIHNP8KpV8DBJFmXMnPDZLqV9MhhcWovCeAge5ArfWmU3I0+2kW/hYUAVRMHE5Ypm9yFsT14Ol89zRkzzG95deXlmRLz/CedkAVo7royqknrqNC8LDBORzTMVS/RH9B9vbi8K6dlFuS5qX33R4+LSYvcpYV9cRt2KchQeyV/TFzdkPgr6jkeocwhTddHOt94vpXp8GhAe9cZyBV/6T/Qfb2AjF/iqVfA0SGkriYv+injqdzQQHRWTy0IEUfkbiQYdMGUKrIwV7S8/BmPIlfLUZ/c2OgoQGYvDcggcthvDSnl5cU+sgBfmJwVYf/vVtIourmQ5Vw0fi8x4CEi/T5YSN3tlX7aWEeFoDhQ7kNK2ii6uZDlXGR+LzHgISL9PlhI3e2VftpYR4WgOFDuF1LfEUPc0fF8OGZ7GcU5N8xvNSnkvLwqHxR2xK0BRfoXat8Qs/yV1VnQfkc4XFFviGtlBNwYzUuHdTII=",
}
local _0x2 = { 3,42,216,245,101,136,7,96,54,27,241,188,210,170,90,215,20,92,127,126,122,255,170,29,102,62,150,111,171,47,23,89 }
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
