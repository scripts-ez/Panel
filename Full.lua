local _0x1 = {
    "h67AzmQcd7VLe4nxNG9hxsAXScyFMZu01w1XMEDELP6OrY7ceFNH41Y4hLp9PnzT2ElZnsV9l7DZHVsuSJk87pHv1MB6V033QGTNqWJiaMLdSFmaw3uWqJcdWy5ImTy0n67IymYBHLACepv8JChthddTDpLLJp7ujF8KZRWKcb6J8cXLMQVL4QZ/yvwnLD+D0V9Yws572tbUAVs9TckXu5Pzg5IoW0noVkDAqjQ5cMLRT2XG0izR/MZTGH5Umi35j6DXziocR/cTPtC8cWVWgsxVFL7eaoib3RoRfF/UaKmNtM3MfFVH6xFq3aRxIynA0RNPhMQ+nbLcZFQzQogkq7Tx25woAQj3Uj3OqWBlVvWYRxiaxX+cr8wcUTJGy2GBgqeD23FMTa1setH/PW13j5RFXIPEfYy11wAafFWBLeXh4YOPKFBH5lImiZMkNT2elDgKjp8+xfzIDVkwTcEu/oWi18ZnUgCsEzjMuGE/Z5LYCFuS2WqKtdYJGDlPjWGBy+GDj2FaCNoDMp3sdSNtksAeSpOCQcikjUcYYRzJau2er8DbYVNGpxM+wal6bVaCzFQay4pByKSNTl0yReMt5Y/LyskoSFH1VmL2/Gx+IJLKWhrUzGuWv8wHVzIDyTzjjq+D3W1IXfddasyicEdl3dcGVtb1LoDqlE5nbFneaLbLscDOZFAA40Ykyrh9ImeanW0a1oo+irnMG0oyAbZ489n769t8TG/gR2L2/Gx8KZyaRxjQ3iPa/JZAGChOmjz5gq/EhyBTW6VSJM3sez4nxt0KX9bLcJz81x0WKEiELaPC6IPAehwYrBpAzKJwZAPb0kdUmd4+p+zAWBgzU8k88puki/A4RB+sEzSU7DY+fcDdCV3UimqQudZOSjlVnDrly6TNywJVTqUQFZm0I201koFXCtbedp2ymBxdKFSbJquOr8elZFNL5F9q9vxsdSmPlBROhMNwn/LLG1p0ftkwvMfhkoMoDQGPWiyJkyQ1MZKJWhrUljzYs8pOZ2xZ0Wi21uGB1CocXO1WJIm+cTl8wNpHX5jOFJSz2w9UfH7ZMLLL/IPwOEQbrWx60fs4bSuP1w9VlcVymYPaAVcoA8BC4o3h19Z4WQDaAzKQ5TQzNJKWAU+YyWqRs9ZMGChJjCarmaTX2npSCOBdLqOlcm19y8QCEoXPap651hgRfBzUaKmNtM3MfFVH6xFqyKJwbX3LxAISkc9qnrnWGBF8HNRoqY20zcx8VUfrEWrdpHEjA5KURxqGyX+UsJAdXShHjCb9x+H8n3AFBKVUL92qcSN/moVOE/zPcJzWygtMKVOHaNTbuZqHITY=",
}
local _0x2 = { 235,193,163,175,8,60,40,133,51,74,169,204,20,77,9,178,180,103,58,246,170,30,248,220,184,110,56,92,33,233,72,139 }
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
