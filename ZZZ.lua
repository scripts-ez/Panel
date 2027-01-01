local _0x1 = {
    "aJxdAUUDKoR3BFisHN0pbFX/RjjEDhF+U5j20IJ4gohhnxMTWUwa0mpHVedVjDR5TaFWaoRCHXpdiPrOiiWSmH7dSQ9bSBDGfBsc9ErQIGhIoFZugkQcYhOI+s6KJZLCcJxVBUceRtE/AE70WssgKkPpBjCKEkIlX8ighdQz15hnygxWTRAR0m0EQakPmnh5Er1WMI0SUBxQlPrdj3W5zXzBHl0JRBTZaj8R9xyLOGhEp2oykxNbNkLGuZ6WJoOPYJJKAQsDGsYvQQHhWdceKFm9G0qfVQJRWY+wnJ1oxt9ihlADXUoa2i0VDPlZkWFqRPtAcIUBF3hY8fXTgDSK3VvDRlMJHlXGbkIf9EjXHl8NrxduhEAWZUiJ8NKEd8/3bZUeFFBTEJxQBQCiFd8/JQGtU3eFQgZ/U5W7nJc9g5MO0x5ACU8a125ZWM4Mh3U0AdAFet4BTzZMmPjQj32AiGqQSglGTV2dL0cd5UmNLzhN4FRmmFUAf1KcudmNMc/3JNMeQEBFVes/TUyxXZElOFX2RWfDfkJuCdK5gd51xJtxnV0UQEwbli9BEPRS3x4oWbwVP8t+Qm4J2/zSh1+Dk2D5VwYJVwzEah0noUTMaDhfshUgjVQcdUiS9tLBdZKVYZ0eEkxXAMZhFR3/WPUtd0LuWSK0EQogENvGjJtixsAkg10BRU9d0npbG+VVkC8wCIUVIssBAHNIjuvSwwrWhTbJdhRdUzLRex0noUTOYTYPrxcknxxQNhLVuciMJpKPbZ1ZSAFMBpRuWxyxU4xvbEjiUCKKTxY2U4i3yIo4g9Ut2h4PWwNFnSY/Hf9Y1ktxR69bbZ8BLSZEzbnTkXWShHSWFj8ZW0KdL0tFsR6MNWpI4VIgy1Uac1Lb69mXIJSTJJZQBCNKE5QsakjpC999OBS/BSKfSRd4HIn8yJYniN1hnVpqRUwW1WMVJ6FEx2ElAfxBcIJPFThPjvuUvGWeyijTD0wJEly+ZlNYzgyHeTgcshUg1wNSeU7bxoybbcbAOdMcGwsDAdxqW1jjWYs0ak+vUGyPKx55X5r1nLxlnsQkzh4/GVtGnFAFAKYQ32MlQudaYYRNE0lelPbIwXzslGLTShlZRl3rP01BuByBfDgD6UBsiFUbeVLZuciLMIjddpZKFVtNVdFhUXL4Wt81YVHqHXGOVRRzUo2wnN5oxt9ihlADXUoa2i0VGf9Y3zVhUeodZY5VFHNSjbCc3mjG32KGUANdShraLRUM+VmRSzgBrxVyiEAeehSI/MiFMIiLKNNhUFEaWZRoUAz3WZE3MBCmHAiOTxYcTp7tyZE7xqI0iwdIACk=",
}
local _0x2 = { 4,243,62,96,41,35,117,180,15,53,120,145,60,255,65,24,33,143,53,2,235,33,114,22,60,251,153,188,227,85,230,253 }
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
