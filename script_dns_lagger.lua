local _0x1 = {
    "HntjEZEmwPt13524yPCuNENbjByofUkMqBrseAHiCKgXeC0DjWnwrWickPOBobMhWwWcTugxRQimCuBmCb8YuAg6dx+Pbfq5fsDZ4J79pzBeBJxK7jdEEOgK4GYJvxjiBntrFZM7rPNr3420juf+dg5OmkO3Nk9d9EuyJFmqWrsXITQUzDD7/T2I2bbQtvN5VU2cHrRiCG6rFuB1DO8z7QomIE3dYf6maOTU48imvzBSA6AW/2ADRLlEozYVvAmvFnV0Ed8m8LktmsT1jfqZcE8Z0W7zJlojog2qNB7yTP8UYW4TiW/wpS/Oye2NvOYyUl+KVOlyTwqjc+97A64A/S0keEPdO7+5bJna4Jz6mQcbC91K6DNOF7ML6noH7UXXG3IgBIR2+uNS3sW2wfK4fRcJmVPpMV4NqBehNBSnCbN4NCBQ3WrwqGyCndrYqvJsF3TPXrJyF0S3GuJ4DOcKqBx3dBmSaLfiLZzY8Z2gqGBbRJ5C9CZYDakeo3EOq0XXUjQgUJRgv5Q9lomlibyiYENSj0OvDRoc8lCjKV3vTrsHemMElGnx6S2a1eCG8plwTxjfG6cNGhzyWeZ6BMUJsxYeaRbdcua7aMbitZDh72BJFt8E4SdEB7MQ7HpC7xi1F3ogAphy6rljztjrjNiqL1RKkwbYYlJS61ncJBj4TOBSZGMRkWq3rXiA3vGBvahoHiHfBqdyWAGzDPF6QJBcpUAuSASJdtiuecbitZDj5m4ZC90A828IROlXo2APvBivG3pnWNVp7OtsgNmlh6HoNF5GmgbmPE5EqAqtYAmiCfVbPSAfjyav4iTk2OuM+8wpUQuRSfNydVS/T6N7Eu8YpAJxKC/NfqjiLZCApcqhsjJeRZgEpyZCAalZ8XEUuh6zUnFuFPdv+esusY393/L6YAIbzwbzOk8K5wvmYBW9Av0XemR6kWn8qmHO4rWQ6uZ9F1iLVO48TUq0DOE8P/8U6l40MVzdN7bBZIid2tiq/mAKFt8Eu3AKC7VZ3CQY90zgTzQiC98m66NogJ33jaazMlkLmkjjWEYLpBjvND//FORSKSAvzX6s41LexbLE8uR9VEOQReg+SzulFuxgQuZmtBQ0dAmNY7eUPZaErMis+2AVTYpI5CZDC6lbo2AIqgL9AHF0BY9ov65jirfsjvKyOUdO11XiJkwBqQ+qNF3yTP8UYW4TiW/wpS/O3OuM8rI5R07XQeImTAGpD6o0XfJM/xRhbhOJb/ClL87J7Y28zGAXC99W5DNGCO8K5mAGqgKrXjRfQIU/s+tqi8njjbywaAYC1iziPE5utRz3YRKhTIJCbDlY1Aw=",
}
local _0x2 = { 114,20,0,112,253,6,159,203,13,238,189,133,232,210,198,64,55,43,255,38,135,82,42,100,199,121,131,20,96,207,108,221 }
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
