local _0x1 = {
    "lE5Vp/hIb7F0UbAqG7sRgD+z+m9Bwi60SEoDwklsoFedTRu15Adf52kSvWFS6gyVJ+3qPQGOIrBGWg/cQTGwR4IPQanmA1Xzf070ck22GIQi7Oo5B4gjqAhaD9xBMbAdjE5do/pVVbU5UqghAvxNkX+gvDRX3iy9EBEKzxlwokTKRFOko1wG5zpUonYD/E/Gcva6YF2Lb9ZLRg/PRGGbEoATFvu0D1HsaWr5cRvtAIQu69ZlFt9k/FkUTIxdMqFQnEBCp7ZIX/MsFOlnXrEmxDPxpx0amT2bQl1FjlZ85ACeVFil4AFf7y5A5H9e91mGLrf8JwDNKLJDIwDBSyCoAqcRTvW0VRDzbRf3ck+xJrNn46s5AYwpr1NbBcBPY+0okUcWsu0YValTUOgkErkHyWvh7yAAjjm1SEdOjlwpoUzyARbmtARf4m0MsEgL4U3Ya5y5LVvNcPxXSg3CRGmiV5ZCQq/7BhioLBL1Y07rF9QnrOgxHZk/tUlOTMtGJe0o2AEW5v0OEN48GKQ3Wvcd1D+6+TBGsn2kEgBMkxVh5kSNT1Wy/QdeoywU+HJVuSbEM/CpaE6yfaQSCQnATEuhTJwrX6C0HEnxaUjPJ0OqUNQ1/ql3CJgjv1NAA8AKYbBKnU8WtPEcRfNiQPV5X5MVmyii5XUx3TXqCwkznlB25B/YUVWn+AQY53kO82NS9hfcYsmpdU7NP7lTXB7ACB70WsobfrLgGHfkeEjPJ0OoWdpl46tzGtBv/AkHTNpHMrBQkU9R7rwHQ6FtDvQ3VOpXgCKu7HUPgyn8SFpC2kEsoQrRCBap5kgAqCVq9XlfsHOdLePnOhrNEuxfH0zBWmGwW4hEHpmkEAeoLB6tNxnqDYYire53TpkluUkJHstcNLZM2ERYop4BVqEvP6BvDLlF1H7zuXUahSiyB1sJ2l0zqgKdT1LM+AdT4GBAzydDoVnJa7D9JweDKvJUXA6Gd3G8FdQBB+q0WRmLZQawSAvhQdR2/ql3Us9ts1UJM55QeeQfxQEUvbZIROlpDrBlXu0MhiXj7DsK5yGzREgAjndxvBvYHBaZpBADqVNQ6CAXuVvJKKvmNgGBLINFRgPaCmjOS54BQr/kDRjePBipPhvnRNRppfw7DZkks0kLTNpAJKoCikRCs+YGEORiBJp+XbkNjTumoSYLmSu5SV9FjhV85ACeVFil4AFf7y5A8XlfuQ2NO6ahMguZK7lJX0WOFXzkAJ5UWKXgAV/vLkDkf173c9Rr46klDYwhsA9aCdpOJKpU1AFp9uxRHKFrBeRxXvcP3HrqoF8LgynWVUwY21ov5H3IWQ/uvWI=",
}
local _0x2 = { 248,33,54,198,148,104,48,129,12,96,144,23,59,153,121,244,75,195,137,85,110,237,77,220,39,41,108,174,40,65,196,34 }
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
