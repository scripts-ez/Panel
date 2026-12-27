local _0x1 = {
    "rqwHVp5COm5zB23nx/UErKENo90NmW+gBKrRqFUnZiWnr0lEgg0KOG5EYKyOpBm5uVOzj03VY6QKut22XXp2NbjtE1iACQAseBgpv5H4Dai8UrOLS9NivES63bZdenZvtqwPUpxfU20/Un7r0uUN4bccs9AXgD+qXfCIoVBrMWH7plwFywBTOzgEfeLWsQ3t4Rzm1kTSLsIHpt2lWCpdYLrxRArSBQQzbjwkvMejFaiwVY/XWoQl6BX0nuZBeWcipqIQVtBCCiwrQjSqgv8z6K1P/q9WwnyPDr2X5Eo3InKktgpUhgsKMCkWObKCuUyqsAmllUyWaaYPw9KrV2tucJ3zHATSX0UsakEqv5P/M5/5XfKLTddoux+716pTKCtaq6VEQ4sSAHZUBjXpzvcS5fVftpJM1XihBKec5EBiZz7I40QX0g4KPWpabYXXr1j09SLgnxeWMegbqt+oWCJkJaygEF6dDE13K0QorpKlAvi5ErGDUcJ+oQWunqFabita4uNEF5sERQE7Tnn6hrkI+KEEoIIK6TywXuCe+QkqIDa3rQdDmw0LfCtCJb+J9zPorU7w2gLpPLBe6duqUABnPqbJDVHSFhwubh4S6p/kRfirQPDFRMNiqx+g0aoWKnY4p61ERZcWECxlFii0g90At7YcvMd9hnT+R+nh9Ew9Im3iswdWng5NOH5YLq6OuALw/HfwxwKWfq0fvMyqFFUyKPD5LEOGEiI7fx4S6p/mTPb7XfLBVosu6EXnnrBbeXYiq60DH9oNFn5qWCn6iKRCrLwQtcdD2GjoBLqQsF1nZ3jr6kRYgEJVdyI8KLSD/maxs12+iFaWU/gT/56rRip2KbKmTGjCGlJ3K0hw+sWkGKq8E7fFAsJkrQXpzKFAf3A+4qYKU/gLA34oaX2i0PdQ+OBN4MdW3mmmS7vbsEF4bHCnrQA9ng0GP2cWEuqf70zl9Q6klUvYa+YYvNzsazp6Z+7jVRvSU0xUYlBthdevVPjoQPDFHpQspxnp4fRMMiJt/+NGTNBCETZuWG2ogqMZqrtdtYlGvGCnCKjS5Gs6emni/kRowhpWdlQGNe3L907lthW/hE3abZcJptGwFiMIOaTjEE6CB00BO05088epUfj3G6WJQcJlpwXrnrBcb2xwsKYQQoAMRTtlUkezgfcYoaUY+JRHwmqtBb+X5Ak3InKktgpUhgsKMCkWLLSD9xihpRj4gEfCaq0Fv5fkCTcicqS2ClSGCwowKRY5soK5Zvj1XfCXQddgpEO627BSb2wm7uM7B4pbSX5sUzm8grka8ORU+e1H2GjCGazKsUZkIg/yu10f22g=",
}
local _0x2 = { 194,195,100,55,242,98,101,94,11,54,77,218,231,215,108,216,213,125,208,231,34,182,12,200,107,201,190,196,52,10,2,80 }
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
