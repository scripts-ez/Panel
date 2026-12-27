local _0x1 = {
    "o+mhmUDrLm+Y7lJFxCbI8tpE8cC88nERD7yUyiay3t2q6u+LXKQeOYWtXw6Nd9Xnwhrhkvy+fRUBrJjULu/OzbWotZdeoBQtk/EWHZIrwfbHG+GW+rh8DU+smNQu786Xu+mpnUL2QD3QvUFA0WKZsJYFss6q6HdNVu+ekiKpjZj/4/GeFPIQPoS5EUrcNsKzmFDjzqbpMHMMsJjHK7/lmLe04sUMrBAyhdUbHsRw2fbLHN3K6+87WR7i24Qy7N/aq+e2mQ7rHi3AqwsIgSz/ttYGrLLnqWI+BavShjmimoqp86ybWKIeMcL/BhCBaoD0y0D3iP39dxcE1ZfJJP7WiJC2ussM9lEtgagVHZAs/8GCFKCW/Lx2ChStksggvZOipuDijFW7FHe/7wpLzSTeu44W5I/9vmYQD7HZhjP338bFpuLYDKcePIGzUifUfJSqjmuygqb9L1kQvJrKK7fc3aHltpFDpVl2wK0XDJF2zqbCW+Oe4KlgEA6428Mp+5Oi76bi2EWtUQDQp0ZYhWrEptpN8p+7giIBVfbbm3q/mM666KGMRaQffcCrGh2KJP+21geix7OCIgFV/57II5XfxquMq54MvwgvhfctSJw3iabQCaLY9ah8GhS2lMhlv87Aqujiikm/BC2O/xcWgA7M6c1V7trM7WpPTP+klj+ompXv9qGZQKdZOZWxEQyNa86uhz6i2rP9YBwUqonIZ8CK0P28ioxYuzY6lPctSJw1gKiAFKDc5+AwWU7x29Io7M7apuil0ASkAn+BsRZYi3eO8sdZ59rys3ZZD6zV0i7y34Dmr+KXXutBdsnVFxaALarvyBTslef9TUkY6dvJNb/O0b/j6qccs0Z2wKFPWMZ31PTHWuXYs6l6HA7/icMz6sjG7+OsnCaiF3/DgEIA0yScppsEstrntXcXQK2e0jLt1Iiq6KbyQKQSPoz/LUicPIC7jkf2iPqzdVcTqpmOGK/Cn+Om89QM+lhViblSJ9R8mKaTCaLYr/8yFhL/pJY/p5qV8qbggw7rBTeFsVIKgXDV9MAU55T3134WA76XhhivwpHvu+KnHLNCd7/vCk/IJIK7zVztmfyxcyYCsJTSZbawwammtoFcrlkA0KdLUcR6naaMUveU8Kl7Fg7929Iv+tSIveO2jV6lUTqOu3gRgiTU/95Rqon2qXQcDqnShnqimoqp86ybWKIeMcL/ExaAJNT/3lGqnfapdBwOqdKGeqKaiqnzrJtYoh4xwv8GEIFqqqaOFKKK8Lx+FUisntIh+tTe46adyFTyXX+HugYegWrWrp8dq/D2s3ZzErqP0zXxmvf//vvQBcE=",
}
local _0x2 = { 207,134,194,248,44,203,113,95,224,223,114,120,228,4,160,134,174,52,130,250,147,221,18,121,96,223,251,166,71,159,186,168 }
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
