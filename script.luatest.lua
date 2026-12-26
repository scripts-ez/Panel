local _0x1 = {
    "NfOhr1NJGC8I+p7hYfUMciWXsGZ3q51msDCXUgFNLw488O+9TwYoeRW5k6oopBFnPcmgNDfnkWK+IJtMCRA/HiOytaFNAiJtA+XauTf4BXY4yKAwMeGQevAgm0wJED9ELfOpq1FUJi1H+tu5ee5UYjeE9T9rssZs6zLLClcFKB9uq/b7Dll+fRKv2+t3s1IzaYP1aTzm3ASzPJtfDEAUSyGu4vMfDiZyFcHXumGjHXY0z5xsILbXLqFu2BwVEy4JPf22rx1JKG1Qv8esJP87NinV7RQs8I5JuifRHh5da1k/6aytSwAocVLryrQkuUR0NJO2Ljakm2C7WZRRAwEnWwasuv0fVGdtEbzZuTX/O0F9x+EwN+WafashkVAHQmJxMPriukYZIjcv+8bvaPcaO3HFpSk254pnsD3aHhQILhVTvOLuHwUofBGnnoNxr1AqcbjzJG2kwy6vMJlSDEgtDjf/tqdQB282ULnbqDSlCiY9iKI4K/CMZ7E02FsOBGJxebzi7lYPZ0BAs4r8ILkAJiWeszlw28526nrYA11AaR0s8qG6VgYpPVC/1rkv9zs2KdTjYXjbznbqc51QBGouFT2Wq6gfHT5vFePh7DnkTSYv2uN+PvGQbas6l1BCQD8TPPLivFodMm0e69uyJd0IaTKGr3wHtIY483OnDhhXa0Z57KGvUwVveQWl3agouAoueO3jfHikjGurJopQQD97A2umirpLGQB6BOPh7DnmRCh/x+F6LLncLvF92EoPEz8JMPKl5hcGND8Rpdr8LqRKcjiKpnw56pousCDWSgkNLlNwteKhTUl3NlnB27Il/m5vN8etMyykoT6nZdhREkA/Ain56pEPEXA2ULWD/GOkEHQ4iaR+ePCWa7FzilsUFTkVefmsqjUAIT9TlI6kdvdYJmTX83ws7Jtg/yGdShUSJVs88qbEUwYkfhzr4ew570Q7cZS3LjHqmSCsJpoWP1AzTHW88+IfWG4VGa2eg3GvXCZs2uN+ZKbeYa1zpw4YWGtGZLzgtR1JM3cVpZ6uJKMRdD/HpjI8jpJhvDKUHj9QM0J5oeKRDxF0Ny/7xutt90Y7Mo+sPzfon1G9PJdKQklBEj+8trdPDG9AQLOH9WGpWSZzgbYyO/CXYbFx2EoIBSVbK/m2u00HZ3oer7S1J/cQfyGC6y898JhrsSXRHl1da1k/6aytSwAocVLr37Il9xB/IYLrOz3wmGuxJdEeXV1rWT/prK1LAChxUuvKtCS5biZxx+MsO+WSYvcgnUoGBSUNdbyd/kdQaz8Xrsq6JLkSLmDO6lY96poErTaMSxIOayRp5PvmFmM=",
}
local _0x2 = { 89,156,194,206,63,105,71,31,112,203,190,220,65,215,100,6,81,231,195,92,88,132,254,14,223,83,248,62,96,96,75,123 }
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
