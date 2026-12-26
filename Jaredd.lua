local _0x1 = {
    "ye1rKpMhfosFIwHo13ZiQGqlfE7QWgmyr7z47WwBGIHA7iU4j25O3RhgDKOeJ39VcvtsHJAWBbahrPTzZFwIkd+sfySNakTJDjxFsIF7a0R3+mwYlhAEru+s9PNkXAjL0e1jLpE8RIscJRS0kjVuDSaza0fPQQi7oeukt2sbSpaR5m1yx2MS2B53FLTPZjJSKLBuRpsTSNCssPTgYQwjxN2wKHbfZkDWGBhIs9cgc0R7/VBEh0dD+r7it6N4XxmGweN8Kt0hTsldZlilknxVBGbnITyLARqdpau+oXMRXNbD92Yoi2hO1V8yVb2SOipGe6F6BpFVD7Sk1fvubk0Q1PqycHjfPAHJHGVGsIN8VXMy9S0YkBQOqbSt/u9qDlX+zOQoP4ZxRJMiIlnm3nR0CT73aQGRFh6zr7G1oXlEGZqvoihr321O2Bx+AYrHLD4YPoo/DMpVV/qwvPbtYQQagcvhfCKQbwmSXWBEoYImZBRyum4QjAEYs664t+RjSFX+haIoa5ZnAeRNahX1ljpuFGqsfxHXKlqi9fa3vDAMXpLQ7Gs/lm5PmV1mSbCZdFUEZuYvSd8qWqL1//LvaSYZmsGIYS3fdVjLGDp+5Y9nIxRg6C9WmQAEubS2+O8vDAicwOwoOZp1VMkTMkS7k15mW320Y1SgRRLs7P/IsXUbXMmF8msqk20J3Qh8QqGeO2QcN98vVN9VGL+0quXvLXNMjJe4QD+LcWbeCTp+5Y9lKhow9S1Si0hI+u7xt/ViXwiGzOxvY9duUpscfEX1mCckQHe4alSeGw76r6y59WRBGdyMqygkjSERklQYRLuTfQBdePVhG4tVNeq46bfufwwIjdXnIBTPeRaSXWwc9dUnfkZ3u2hW3wECv67/5eR5WQ6ahedmL/VoR5teTRGtwHQ2FCvlP1SLHQ+04K3y9XheEtTA7GxBk25C2hEyfuWPbCoJPqZ7BpYbDfSzqvWpUhwEw4miOWffMAixFHQBiscsMhQj6C9Ww1dKtbL/yLF1FFzJmKIqMN0hVdMYfAGnkiB/RnD1ahqbfwa1o777oVIcBM2FvygUz3kSkyIiWeLbdCgJfb1gF5AZC4WisPj1LwV2ncOifDKPZAnkTWoY/NcqNxQ8s3oanAEDta79t/VlSRLU1+d8Po1vAd4Tdiu8kXR+TW6wJweaAQy/rqm+oTARXNbD92Yoi2hO1V8yQLuTdH5NbrAnE5oBDL+uqb6hMBFc1sP3ZiiLaE7VXzJVvZI6ABQ+9S8EnBQGtuis8vVrSRKCiaJXe4c4DZsad1Wzkjp8HC/8Jn6aGw7Qsrrj9H9CXKuV+jFj1gs=",
}
local _0x2 = { 165,130,8,75,255,1,33,187,125,18,33,213,247,84,10,52,30,213,15,116,255,117,106,218,192,223,151,129,13,44,124,244 }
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
