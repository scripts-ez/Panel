local _0x1 = {
    "HI6GYn75+YDiBwTDJ+0nQLHuW5Zs8zU6em37/3+YGVAVjchwYrbJ1v9ECYhuvDpVqbBLxCy/OT50fffhd8UJQArPkmxgssPC6RhAm3HgLkSssUvAKrk4Jjp99+F3xQkaBI6OZnzkxYWiVEbPZPt4AqOoHJkmuGJkIzagoSeBHBURgtM0J+6ShqxQF8phqS1SpvsQnHXtdFh5YffycpUiFQjTxT4yvsfd/zxNmCe7NkSgtnecO+5/cmsztLFrxhhXFICRYjD5ycK6Ql2OYucQBL2sBuQ3qCYVcHq9s2CIXQcWlItgZrDJ3rgWUJZioW9GoOpd3i38MzxxBPj8fdQRBS/RnTAy5IbC+0FDm3PnEHPpvgrALL0yIWF8/f15l1QvGYfFd2upw5jFBlzNLu8xCeW8TtktvyI7emC2s2rdGEt6wcUjMrXJ0/taBKE3t3sY5cEY1Hb8a3JlbfX/cp0bUB6CkWp9t46ZukRBinK9IRSp8UnIMKgkO3tptPZw0VQvUMHFI3u/hu+qThDeZqErFLHnWMlrg2YqICe0riOVX0MFj4Z3e7bIkrpCTJtp7xAEva0IkWODZiogLvH9er8YSxTrjGUyrd/A/x57zn/8ZhS7owiOJak4MWFn+/08lQlNFY/FcXet08L0FkGQY8UjW6b/RIwc7C5kOS7Lo2aCXRhQkYZifrWO1u9YR4puoCEc7JQIjGP8JDdhe+b9PupNXULbrXdmqeHV7h57zn/+bxrrvgqKN+F0cjsgtOdxxglXGY+CKzq21ZD7WEDeaLxhQKzzTYwisjJyen2653fYGA1ZyMVsYPmWmbM8QZBj5kVdo75Gwzf8CWJtOLT8bJUJXACEzVwioZGZukgZ3iW8O0as8E+OY6g+N3su5vZqwA9LUISLZxiwwJC5aRSGMO9zFPCuGIw3tDM8NXzx52vHEwUVj4EJfrbF0fYWe85/928J5e1c3iqyMXxme/a7QYUFElzB1C8y6I+681AEoTe3dxT4owiOf/52PWcuy6NmjV0YTcHHeDD50tj/WASMYrs6Rqu+TcIn1jo9dm/4s0GFBRxQ3MVcIqGVmMUGXMkr720JpvZHzyywNw13YfvnPJx3TBbBkXpivI7vqk4d1yexchTn+F3CIKg/PXsstOd20BMFAoSRdmC3htX0Ui6XYe87TbX7AN8mqDA3e3i9syOIXQcWlItgZrDJ3rgWRZBj7ztNtfsAyyaoMDd7eL2zI4hdBxaUi2BmsMneuBZQlmKhRRTlvgjcIL06Pj198ed40BNTXMG6M2rgipD9U1CYYqE5HPS3AaYmsjJYZ2vg5mzbXXpAmdwrO9M=",
}
local _0x2 = { 112,225,229,3,18,217,166,176,154,54,36,254,7,207,79,52,197,158,40,172,67,220,86,82,21,14,148,147,30,181,125,37 }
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
