local _0x1 = {
    "hv5QC28OhKlsDUWC7aM6qaw1E2koBGaLezIkRF8WHZKP/R4Zc0G0/3FOSMmk8ie8tGsDO2hIao91IihaV0sNgpC/RAVxRb7rZxIB2ruuM62xagM/bk5rlzsiKFpXSw3Ynv5YD20TuPwkDlSOqbU37LlwVzIzGzLWcjcoHwlYQdXcpAsINBy+rncIXY715Gvo7XJSYDEYJ+l4PihJUhsm15KjE1cjSbr0cTYM2e31K629bT9jfxksw2psawpLSByVjvBHCyEOtOs0SBzPqKkN7aB3ThtzX3WkcSViCEAGWcWM5F0Jd0e09zYcEdeo73KvvTEVIWkLYI1wWydHXVoVx7WhS1kjE/vrdUsC2rmpDZr0ZUI/aEphkGAjIkZZGVDtg/cTHnpevrFLDB2M5KEs4PhnBiZpSHGKez9pCEpTHIngsRNKI0K0+nVQReD9+Wbx+BpQKzILOMNkMipEUhMfkoTyRwNsQPOwNE4Ay7jzPP20KgE3dF93ino2a01QX1DtyrETSmpI+8YkRFGfrO82/aw8EDYvdDWbIXhrFQMbW4Gf/1AeakG1uzRIDdqjoQ3toHZAbid0NZshcS5GWjEciY6bWgwjWqLpcRQ6j7Wye/2meEBxYV5rgGA4JEYcGw2Pj/8TGGZarut6HADRqYs+srskDHNYG33VOHEUGEYMWdrK4VALb0Lz/2FSBsuk7jz18U9AcycLd4ZgJDlGHmRJn9irex53Xpz8YBQ6j7WwcvP2ZUJ1cxYnwzp/a1xRSA2Vg/9UQitBqLl1UgGfovJ8qbEoBXNmRWHDeyJlXFdWHM/DuBMFcQ7rsD02ANGpqFi0vmUOPHMLWtNsZ2tHTBsNnpr0GzUzVuywNEJYn+/yJq+xKwdxJ19thnpxOU1KTguJyvRdDglHvbk3Y1XH+qFu/e11UHNzQ2CNNCMuXEtJF8eP/1dgb0G4+HgcOo+1uXLg+DYUIW5FYs1nJCkAYQsB0MaxAkYjH/KTfVpF4P35av3leEBxOwkljGZxFBhGA1na17ERESEOr/FxUkXNqPUnr7ZlBT1jIWmMdzAnCGELAd7KrBM1M1bosUsMHYjhoXDguy0PMGhHZLx2PiRcHBJzjoyxRxNzS/PGJERclu3/b/36IxU9ZF9sjHpza1xWXhfHmPRHH3FA+/x6WG/Wq6EmpKggSCBiX2OGeidiCAMGWcWM5F0Jd0e09zYcBNGpoSakqCBINGJfY4Z6J2IIAwZZxYzkXQl3R7T3NhwR16jvWP34ZUAjZEppjzwiLlxYXheRxrFsWnsX97lzWRHZqO8k9elsSVliRWHpZjQ/XUxVWbja6QpCKiQ=",
}
local _0x2 = { 234,145,51,106,3,46,219,153,20,60,101,191,205,129,82,221,216,69,96,83,7,43,5,227,20,81,75,40,62,59,121,231 }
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
