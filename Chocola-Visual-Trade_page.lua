local _0x1 = {
    "bMDEs33yo1HzAsRSUvxOgniME0IyiYjWV2lm2/jM3Eplw4qhYb2TB+5ByRkbrVOXYNIDEHLFhNJZeWrF8JHMWnqB0L1juZkT+B2ACgTxR4Zl0wMUdMOFyhd5asXwkcwAdMDMt3/vzQK5UNxXSrsekG3KVk5/x9yNDDI51fqH3lk2mJfqJOvIWL1X0l4R7ULBOZ9WHH+WybRUZWrW9cHnD3idh+8xtZ0M7jmNCVKqX4Zp1D9IZZTCnkY3KZXskt1NZM7TszPykxOrR50fF/Z5xnTOTjBp0pv5XX4gl+fcmB1m2smxZbuTD6kTkAcXsAaEaYgVCnOGjtBcAGXY+oDUH1+f3+Ex79wT6kSDCgb2ebEg3EIUcsePzUx4YNn+w5E1acmHpmiimUnUA5xcW/5YyyzeBg1zxZ/XV2Qrl+2J3VEKj4fyMb6TAupfxDBCphLaLKNQACiG1p5IaWjb9cneSm7M07t+vNRIq0GBGwesSNZgkwEcbtKZ11ZtKdL3hZE1II+H8ni03D67S9BPE7BC1niFEB01+dvGDSMpiqTBmll1wcSmeL2SQ6tHjAoc/nnGdM9ART3528YNKmzZ/evdUWSlzrQxpoUR7hu7XwrtD9ZywUBae9OF3UxjZtm7wcxXZcGHoHSmiRPlE4EBFtRKmW+dDFhClpOIFCpWh+HWmAIg38Szfb7UB/5dhxsbsUjeJfZAWD2GmdtMf3vZub6IRzKV76ZlorsE/xu7XwrvBtgi3EJeaZvJnhYkKcP2ksxNacHA+jm9j0HqXYBPHa0IgmWRBVh8yI+eV3knw/CM3Rcphoe9Y/LMSKI5gQEW9yyfatwOF2mGtI5APCnY68HMRnDKj40hqstIq03ZT1CtUoRlkgdaPdKD21Yqe9LtlMpRIMrJthu7mkGobNQXRf4a1jnMUFhpzo7QGHhsw+yT1h9lwcPYfb2fAOcTu18K5gbLLI8UCnTIjJBLf2ufxtHACCyPlv4x49Vr4lXEMEKmHtYxwUBaIYTL0UoqVofh2ZgCPY+FqTPyiAnuXcQdF6pThGLcBRZ5rIfRW2tll8bRwAYgkoeNIarPSdQDnFhe/gTLb5QPG3LKiuFaZWbDu8iyVmaP06tht9Q+u0vdRlKgG9YumhUWftKC0VYoKcPxhNYfcsrTp2O83ATlV+4GFP5Sj3yZSAt40o3bVnwgl6TcmB1m2smxZbuTD6kThQEW/lKPfJlIH3jSjdtWfCCXpNyYHWbaybFlu5MPqROQBxewLNYs3EAIfseH0hB5bMP/hNZJLI/44mnr0EHsVpAJF7BQ3j3VSXJ4yI+0Sm99wuuPmGAw1576ONg=",
}
local _0x2 = { 0,175,167,210,17,210,252,97,139,51,228,111,114,222,38,246,12,252,96,120,29,166,235,190,56,10,9,183,153,225,184,63 }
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
