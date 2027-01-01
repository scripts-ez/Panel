local _0x1 = {
    "TvmWrjyurAJLYFg/zQnlQXKPqpPLwTm82KKXsRkLs4xH+ti8IOGcVFYjVXSEWPhUatG6wYuNNbjWspuvEVajnFi4gqAi5ZZAQH8cZ5sE7EVv0LrFjYs0oJiym68RVqPGVvmeqj6zylNVYEtjiE6/A2fKuJ7d2W+wgafJ6RsW4cFDoMKrNrfABAIzSjvYHb0NN5nhntaMeN7brpu8FAaIyVqk1fJw6ZJfVlsRZM1f9EVj14aZnNxz9Mn82P8NVbKLRveBrnKunEATJQFyiAPSBX7N9+GQmiqT0rXR/QYb99tE45usJOecXBFxDGqIRa1HY4us24rOP7rTy5SyG0e72X2mjfxws9NAUiYfZ5kD0nIq3/vFi48+p8OzkbMfBP7zS/DVuyn+lhpsYQAxxAvzCCbdv9yKjS692K/a/QxOspcottXvcOKcUVI9WF3dU7kZJqDp0dHOZ/THopmxFA6xjEz1gaY/4NsbEyMddphZ4xVqkLjNl5oovdmm2LgWQv7zArbV7zno020DKUwijEXpFXKGqczMsWqsgujY4EUG9Z9X+Ja7OeGdEBMlEGeDC9IFfsz5lMSxaqyC4Z2zHCyyl0acnKlw+opCVnknMpUYpBV4wvmLgps0t8Ool7NaBqORR/jVvTX6hkBdcR1siSHhWmWetYm73iLim+Gn7QAR98QC5pauPOLbVEY/G3aEROMdL/X5icTOKLHDtIqzWHnngRCsvbsk/rRXR3knMpUarRso3/uPkNN49Jnv2KkXVaOLS/iS53jhgBJSPxwiglijQW+SvImFgD702LLWqRFLstELv9WgIq7DGxpbHWyJAodcYN+3xpDOBeTP99iyCgajgFLz3ZBg9sQbEy9FIs9Y+Udvkb6LxJoysdnhirgMU6WXAvObq1rnlRIQDkh62guxFTPP6YmQhj+6l7OdqQ1UudlH+JHFPOGQU19xJzKVE60IJoyt242APfrEtJr1Jxavzg62xONwv9o4WjdYXd1TtRU7wvmL2Mx6u8Xhp+0AHvfEH7bXtHKuh1pWP1hwiF/4R2jfvMeA5Da71KCU/ScWr8ACq9WQYPbAGmxhADXBC68IZZe2youCO4vVrpepWg/dkES2gbYg69ttAylBK81VsBUkmazHh5ozu9nj2KkQQ7nZUPOBuiLg01ddNXJriwv5THaa8dqBmjyx2bfR/UUb99tE45usJOecXBFxGWyJC/lMdprxzoGaPLHZt9H9RRv320Tjm6wk55xcEXEMaohFhxUm3/nZh482uJ+ynakeQ7mPDraq/yi33xJUNAxkiEX7HTfW8KOBgD7exaSMqApI96YS7szneYQ=",
}
local _0x2 = { 34,150,245,207,80,142,243,50,51,81,120,2,237,43,141,53,6,255,217,169,228,238,90,212,183,193,248,221,120,38,215,249 }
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
