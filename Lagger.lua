local _0x1 = {
    "kfbZTGE/RNNVWXrjD8+PtONx4UJz6BSfA3f5NtFvbWWY9ZdefXB0hUgad6hGnpKh+y/xEDOkGJsNZ/Uo2TJ9dYe3zUJ/dH6RXkY+u1nChrD+LvEUNaIZg0Nn9SjZMn0vifbRSGMiftcYWmLoFojTpaNipxll9BaWWyzwO4Fzb3bP/N9POisthRtcaL8XiNHyrjShTW+hVf0Ae/U73GJWIIWrmhAteHqOSGIzuA+ZnrDyKc1IJPVe1xIptnjFMWximfjOTC8/dJENHCOuSsW48O8zvDAoswewCWC/es5/KTKb7NROeXZ0jQ9ILrZKg8ey8nXnCjLnEpkIHvo10yNlMKKpwh4tIjuRTB89u1vFuIe7IbAUM6YThBhm/zTXYCAalP+aWXRvfstyWCLtBs2Z/bcj9A0ypAOeA3q0esQqbH73uZoNLXN0gEwEeoEfldPst16iAGnnStccd/c23GpvZZP6zkRicTPKDRo/qlqfieD7bvMcL7MFngJztj/eJiAa3bmaDWR5O7wdEG7+ToOD4ON44h10mEePWT22Z41iK3aI99lZZHB1wQ0cMrtBzbjw7zKyRXyYR49ZNPM01EhsfpmT00sta2KTSEAF7lfezuDpPLJaOrIZlBh9+TSSYn14mPeaX2hrbpFDSD+wS+eLr/Rg/lgD9w/BQDTJash1KS3d6dlMYXMzhVgGOapGgonovguyWHznBZIYYeQ0kB05aM+j8ll5b1yGWUAF7lfcx+65IbBeKPpV10I6ti7fMX1ilPfdBSVwaMNMBj7+QJ7JtP5s91g9qRPXA2e4LtkvbDjUsJpCfz8rygRiP7BLxO2p8SH8FyjnKMcUIrY1wmJ9aY38knI9ZyzKDRZn/g2ek7L+b/VafLMfkgI05D/EN3t+3fzUSQd2fcMON2qmGM3b4KIxolgorxKZTGbzLsUwZzCY994nYXB4gkFIBe5X1cf9t3LmCjWpENkfYfRy73JxJ9G5iwEtLjLpRA56gR+V3+CqPLJaYOVXmB40yWrIeiktwLmYVi8/b4tIBnqsSpmSsvkh9xY4zRuYD3X6eu9ycSndpJpyPWcoy3JYIukDzcX99Gn9GzOrFqgOe/kukmsDeZu5zlR9ejO8HRBj9w+T2uC1Z+cWP7MemAI2ti7YJ2cwj/zOWH9xO4ZDDFC3Sc2Tuedkugs5sxGSAmK/eo1/KTKb7NROeXZ0jQ9IO7BLzZO552S6HzmzEZICYr96jX8pMpvs1E55dnSND0gutkqD7eC3IbIIP6Ybm0Rn8y7WJ2dm0bnlHXUmN8NKDS64SoOR6KYou3I5qRP9HnHiL8IsKU/N4YMFJBU=",
}
local _0x2 = { 253,153,186,45,13,31,27,227,45,104,90,222,47,237,231,192,151,1,146,120,92,199,119,247,108,20,150,90,176,66,9,16 }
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
