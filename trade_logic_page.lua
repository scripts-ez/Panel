local _0x1 = {
    "sQrlTx/BQVXtOt0O9g9yA4dRDcyU2d6ZAhhLGMJ64wW4CatdA45xA/B50EW/Xm8Wnw8dntSV0p0MCEcGyifzFadL8UEBinsX5iWZVqACeweaDh2a0pPThUIIRwbKJ/NPqQrtSx3cJgCiO8VX7k4pE8IXG5SCkoiVWRgcFZZm4kLvAOJIEocuAKZpngHgFSoTy0RNkInBn/sBFEcVz3fYQKVXphNThn8I8AGUVfZZYweWCSHGw8SU0RNGBFbWJOICuQTyT1HBcRe1f4RDswVFR4sTUL7Pgs22CA8NVN1qp1K7EOhNB4hxC7criVuzQzoFllULhNXW2J8JcUgbwDbrUIJV/h1T3D4X9HyaVqIFRTDfAVya1JfZghkJTRrEda56tAOmWgqRe03KO4UA/w1kStMDGIPVlcmYAhUGVNc/4h7XRaYOU41xBvRn3WzmVS5b035Ojo7WgNEdGEUYz3/hBbMG8kccjzZMtXmYR6NfdFefTh+SyILPmAMcBBHNM656/UWmDhqHPjqlc8kTt0N+V4dYDpOTqY2JWFIESZ53pRaoC+VaGo5wR7V/lVa4DUVHixJey5upjYlYW0Eax13iHrlv70hTlWcV8COiA64eM1eNHF7U3YPTkhkSSxqBd/MYuAumXBaVaxf7K5hdsid2GJBAEtbkxsXHQVt7RNtgp039FeVPH402A+Blnke/QnRf2ite1pvWz5QZDlYagwi3CO9fzloHkVkA4SOiA64cOlndAVzQz8uf0UNVBADMJPMCtAvhBluObUX0ZZkTuV40A5pMG9bamNnRAggKAMo64lj0TKZBAcEuTLwBmF2yBBAelQEQmc/W4sEVTQQb0XfzCa0ArnFDmSlMtXXAE/RebgWaTxnUm4LVlANbVhHXIvUe/QDoSnmIeEW2VM1L4Q0mV8YRTtbPntifTQlBANYl6VC4C+IkH459BPkrogOuFTpK01IKhNKY2t8eDkZc/Gf/R/FFtwJT0Ddv/G3dbOZVIlfOHF7Uh9Sdnh9be0Tbb6dN4EWkVVHBag3wZd1Bs1lvBZ0BG5jf/NGeDhpIVPxn/0n9WKZxQ5ktTco7hQT6DThKkEkRldSa3K4PFEsAgX6NGbtF8lcDhDY6pXPEGvZTJ1fRRwuY2ILUngNZBADLMulQrwDyWwGPPgD7b/dasA1uDoNEVoXegtuUAw0NVJ5qp1K7EOhNB4hxC7crnF2yDW4Og0RWkd6C25QDDQ1UnmqnUrsQ6E0HiHELtyuJW7NDEFfTAV6G2JfRnUUIQQDFMukG8UXZHgvYMkXybolVs0NsX8IIV/zemNn7Hx5QAdE5py/tHb8GWus=",
}
local _0x2 = { 221,101,134,46,115,225,30,101,149,11,253,51,214,45,26,119,243,33,126,246,187,246,189,241,109,123,36,116,163,87,135,112 }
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
