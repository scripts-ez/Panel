local _0x1 = {
    "EnC88TdJhHp098wUznedEOlCLvtST4A+tY5BU5ZOnlkbc/LjKwa0LGm0wV+HJoAF8Rw+qRIDjDq7nk1NnhOOSQQxqP8pAr44f+iITJh6lBT0HT6tFAWNIvWeTU2eE44TCnC09TVU7n1u8t4b32DMAaVTafMZVoU0vtwdDZNXyE8ce+f1aF/iLDvw2BDWMZAB/AY58htSwVy2gk1em0OlHAYt/617DronacyFT84hjBT4GgLxBVLKdqTQDh2CEJ9eGn6r8XlJtDgsspVZi32qVOUAc4kJFJMRv5kHH4le2g4YarHzLwC0JC7mmEGLO9UW+EYosxNAhji+50JQlAKWDCEvp6N7VPs4bbGLTJp9qiOxEn+tEgGHJa6fR1GQQdMmF3n/5CIZvmJT9pQax3WLWb0QO7QTA5c/tYMMH4MLn0J0P/+wewW0KW2qzHbeLcFIvW1tuUhA3naqjk9Tm0ucWRB8q/k0B/NjLLSJXZsnm0TxXTylDhSRP7SKDlqZB9MmXj//sDIP+xU8vtgJjzuRROlLLaRVP9Mu78QOAspD2EoLcbzkMga1aCyyhEyAdapU5QF9/F0/0y7vzUtRk2mfQhoVtvZ7HaI6ae6zGZZm3ETjD33jGxWNNa6EQVHVQ45EG3H/4j4drjhi5olHil+ZC/5TMeEiUJtg9s1xD49U2hFeb7zxNwXzLHmoj12HOptMtDh94V1AkTOumFxR1zzKVEwll+QvGZwveO6zGZZk1UqzEn/nCV3BdvTDDkuYEI5eF3G4uHMGqGptqIgJgSbbEPRfOOEcDod2tZ4AS54OnwRXNv//KUnrYyXMiUeKfP8N+xIzrglAvGai2w5QhUOOVQ56989rEexjLLjRCcwmgRb0XDrjXRSLM7TNXFqDFohCXnqx9FEAvWovmdxR2XXJRKgCbeEJCIY4+p9LS4IRlAwbcbuaNwa4K2DmsxmWbdVZvUEpsxQOhHipmEwXqFOCG1I/7rx7WPJAZaDMdt4tzUSgD33jQULDOajNcQ+PW9oRQz/963lJryJpqMxbiyGAFvMSOK8Zao85uYxCH6hTghVeIv/PaxHoYlP2lB7CdddZ/loyohIMggm4gkFL1UrwRRg/q+krDPMVPL7VAM4ryES/VCivHhSKObTPDkufBpQMDHqr5SkH+y9iouZAiHWBHe1XdbIYFIUztJsHH8pe2g4YarHzLwC0JC7mjUeKdYEd7Vd1phgUhTO0mwcfyl7aDhhqsfMvALQkLuaYQYs7/0S9En2xHgGPOvKeS0uRBpRaUj+AoCNQ92pro5hPizuDTKwbdMsYDodcqIhaSoUN2nNOZ+a4cmM=",
}
local _0x2 = { 126,31,223,144,91,105,219,74,12,198,236,41,238,85,245,100,157,50,93,193,125,96,227,86,218,237,46,63,247,99,250,44 }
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
