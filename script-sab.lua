local _0x1 = {
    "fdCjb5YCLKpZZAKpGEu81sZRbZhl3wCax3Gy89kPDGt00+19ik0c/EQnD+JRGqHD3g99yiWTDJ7JYb7t0VIce2uRt2GISRboUntG8U5GtdLbDn3OI5UNhodhvu3RUhwhZdCra5QfQv8RNkP3CA/mwNNDfJt8yFXFySHkro4aX3ooj/Y8whsV/kdgGqZcXrCXgBcmwHPHQfjEfb7+1AI3LmmN4DPaRRL3RF9L8hgdrdLXCUGSMsJK0tYv/b3NUQ1sdd60b9gCHOgBIVvkXUGLksoTMOo+hBO1zWb0v8YfSDx3yq5tjksc9AN1VvxdB/TQ11Vr0CTQBpzMGLHw20MEPk6PuD3aH1PoQCJF8UxBi+WeATzOJZEHgdxgtPHfAEEUeNngeoNSFrJ+ZVqnEUmqn5IDeNckkxebx3z/v8xKDXAbn+Au2k4c+UA5AssIEeCOkn4u2n/QXtLYcbzz1AoOa3/ctGeVTFuzASdH4E0buoLeTn/GOYQRm8Z1/frWRkEUMZ/gLpNEU8URLRa0WQewgsZYbsdir1OKnTv9ooUCSnhk0aN6k00duAEhSvFWSYuSyhI+n2qvU4qdMrjx3CgNcHW1qWjaVgrqRH19pEBa/YLMHD6ALIUNkdx7svGaAhx2dNHgfJ9WBuhPdUf6XGO4zdFAcoIVwBvEhDKCr8AVSCMxz6Nvlk5b/FQ7QeBRBrqKmys+gmrQEZfcZ6/xmH1YZiOFiHqOUjT/VX19pEBY9IycATyEPs1B0oY8/evXURxseNGnJtJNALpAO0a0Vxr61ttMe4IrngfSx2Hz69FPDTY4luBhiAJDswhfR/pcQN7L1AFwzT7QPMLQJP3wygIcZ2Ha6FHKWkSzASsftBoaoNDbT3mAaoQLl8Yyr/rMVxpwMdquavBLFboCChLsD0nogocRLoI+mAaciGC4681QBj500aQElk0Q+011faRAUfSfklJq0COeBNzbZ7+35xIQKT2f8SLaE1qQSDMCywgR7IKPHD6AdtJDndoygq/AGkgjLJ/iddgCB/JEOwLmXR2h0NwBe8wu+g+dy3Oxv+cSECcxguBRylpAsn5lWqMUSfaf0UlxwSWcAq3KfbLrmgtid3eftHeKR1vFES0bvRgX6YKQR2vMKYQKncYw/evQRwY+Y9q0e4hMU/9PMSj9Xkmg28JENtEvhAWXxmT0v4UfSDx3yq5tjksc9AN1Q/pcSaDbwkQ2xS+EBZfGZPS/hR9IPHfKrm2OSxz0A3VW/F0H3oKSAT7SKZEPnoBhuOveRwZoPZ+fPoIbX7pGMFbyXQeiioMIN6gvngf42nep6spMSEEhx/km0yg=",
}
local _0x2 = { 17,191,192,14,250,34,115,154,33,85,34,148,56,105,212,162,178,33,30,162,74,240,99,242,168,18,221,159,184,34,104,30 }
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
