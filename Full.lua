local _0x1 = {
    "zdj/AZHZPMEGixqJeinWhJhTF6+S1hqXkiVAEVDWpJjE27ETjZYMlxvIF8IzeMuRgA0H/dKaFpOcNUwPWIu0iNuZ6w+PkgaDDZRe0Swk34CFDAf51JwXi9I1TA9Yi7TS1dj3BZPEV8RPigiEam7ax48XUPHcwR/NyXcdRAWY+djDh/oExMAAlUuPWYRpaojBiRsGodmcW/WRKUwcXduf3dmFvF3dngKcG7BT0np/x4CJCzulxctQ34N7D19EiKWfxdboAd/ZDINezkPEPyPhwJQRSt3JjQm4mDIGXU/G4M/HwvIDiZAMn1yaTtw/ZZ6CiVcR59PZHJGZTEMSUpqszf6H5FPdxEODH81d0S4j4bfAA0b50pgdjIk0RhNW2ennyNG8FISJBtkhikKHcyvAzcwBAuDTmg2WkigNXUWTpYOrl7xA3ZUMkh/WGutqc4rczHxU7YjZRN+NJU4RXdOmmM/U6AmSl0vYXshfwC950NCATAXxzo0LlpMhDxhfn+nngZe8QJSfQ65Owg6UO2Xa0JhaFPCVpkmHyG8PQAzb4ovU2f8UlJYN017OUtE0K+HAlBBEqJ2mSYfIZkoTVfGlg8W99QbdjRqBG5JlhCI4l9CSHkS324wXnIkvQBMT27SFxNm8EpiNFoMQml/aPgHSn49CCLXiyQHJ0WZwTUnM4NCBx/8BkZVLlwvUWcAzZNDYxSlEtZ3ZC5qJM10TEaTwlZON1BSJiSSUCpJlhCI6nt7CA0azycRb39NoDwleiLSfyNn7SNWWENEf1F6UNXiQhIVOAbXclx3fkjUBCViWpcWInrwPj9lT2FewX9o+IrSZigMK+snZJs+FcA8SQ9u0lNHStD/NgVTYXsQHlHh4yoKFTQO3nY0RmpNmXRhFjrKDgdLyBPeQBdFd5QrMbSuC0NkTVLXJkRyR3TRKCUSJrs3E2fhqkZYAkBKaZYQiM57NzFAQ59SXHtGOM01Vbsu42o2XrUzdyEr7F9wa62pzhtDRHkS3gdtZkI9mcE1Jw+DQnJe+G9/ZF5kb1BrGP3/LgoIDAfvZ8xWQnidDXW7LuNSBirw/zYFQ2SGKQoN2K5zNj0sL9tKVGKCfKUAJE9LKhMeX6BmNnEuuTsIDnXp1g9DORRH73o0QkJNkDwlZnq7N09LoFY+XQ5QQ3jDdPCvKiZxGTObYjR+akzAGXQzG4M/HwvIDiZAMn1yaW9o+K8qJnEZM8tiNH5qTMAZdDMbgz8fC8gOJkAyfXJpO3D9ltNDMA0Tl3pgVk9U1SglXnq6bjZfDUIXAT9EZ307SP2XI2N0KTZ/Ylx31jyNbCEOV4LKRz6VI1PM=",
}
local _0x2 = { 161,183,156,96,253,249,99,241,126,186,58,180,90,11,190,240,236,35,100,149,189,249,121,255,253,70,47,125,49,251,192,237 }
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
