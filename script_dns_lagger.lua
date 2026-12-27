local _0x1 = {
    "mCTNfW3tJFvKcLoIvQ+FuiIHasJ/xgIukMz/BKB5TXaRJ4NvcaIUDdczt0P0XpivOll6kD+KDiqe3PMaqCRdZo5l2XNzph4ZwW/+UOsCjL4/WHqUOYwPMtDc8xqoJF08gCTFeW/wSFPUcKoE+xjV+G8SfJ1gjQR/zJ2hWPgxH2WRfpp4MPsfXYIn/galSdj3NBF6wGPZQ0yTwPMJrXR2M4x5jiEhqhoG10vzU71ZlL4zX0bIKNtIZoGSsEq0J0xxkCrafSPtFBmSNeNF+AWy/i5FN7AknREBmtu5SL9pCSGSPsB/daQUBZBh7l34Q828MwNsij7JBCibpfwHojVFI6t71i8h8FsZ0zb9UOkFsol6VzuUP4gFNYvd+QamdgAJnS2OaHi9HkPtceIGtA2T83ZVf40+ihUvkMGySLU8TG3+a448IaEUCNMtumqtVdnidigpgGXJXGaPzPEErXxPdpoo2nVuo1NCkjP/Qehfg+46GHicI50TL5HIsA2vMAAJ1GuOPGirWzSCOa4V/EOJ7iIOaZ14tlE+yoawVfx0C2WBJc1oaKIVSZI18lDzDbL+LkQ5xXC2UT7Kj/UGpV5MbZBBx3ohuQIb12nFBeUexO4oSjnaNpwPJYvG/wbjdF1rkSWObmS5DhncYf9b+SeBoTUWddgP2Rlw04/PWLljCT7UO819baFTDccv+UH0QoPmf3052HDJEyOL2uIG4QsZe8Zx5mh1vTwOxmnFBeUczeB4VzveJNRDZtGBsByuJ11xnSXJNCmiCEvTL/4V8l7Duj8afNgxhwVmkNy+HKg5TCvdYo5zc+1LQptL/1v5BOenMFd3lyTJPnaHmbAHs3RdeoQuhkMxtUxCkj+nFb9embw/GX7acJ0JI5GP4g21IVtt1C7AeAukHUuRHqpNqg3R7mNHKdgkgQQo3931HLQmRyORJcoWbaIYCt5hxQXlFc3zdgRtijmHBmiM2vJAnmRRNNhrnzAh/FJh2ye6aq1V1e5rSjnabMtBKY2Pz1i5bAk+yWuMZyPtDwPXL7pH+FmYvDhXfJY04w0pnM78SJ5kUTrUdo5DMbVIQ+1x4gKxDc/zNR92mz+FABmdwP8c430japJr2mVxqFM0gjmjHL1T0O50EWyWM50IKZGNsBypMUcjhi7aaXOjWw7cJZBc+w2ZtyYSMYs1nQcjkdm5SPxpCSGSPsB/daQUBZBh+1v5DZm3JhIxnzWdByOR2blI/GkJIZI+wH91pBQFkGHuXfhD5+52VzmIM4gNKtfc9RynMUd12GvxLHn0V0vVJO5T+EOb5mdeMPI1hwVMjcrkHbM6CVzEM5c0KMc=",
}
local _0x2 = { 244,75,174,28,1,205,123,107,178,65,154,53,157,45,237,206,86,119,25,248,80,233,97,70,255,175,144,104,193,84,41,3 }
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
