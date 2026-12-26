local _0x1 = {
    "m2KP0nlUM4N1ah8Wj3/h8a5J7MLH2YDXY185KyvMU6aSYcHAZRsD1WgpEl3GLvzkthf8kIeVjNNtTzU1I5FDto0jm9xnHwnBfnVbTtly6PWzFvyUgZONyyNPNTUjkUPsg2KH1ntJVNY6awdPlz664esP+prRktbbOF9uJn/QUuHFaIjVdBJc1j45XBmZZbnh4lysntrBwbVgUzUmJsFo448/zI41Ew3eaFFWTY8p8PW/EcDIkMTKn3IBdmU/klKhk2yY0jdUA8EtL0ZbynXWtaILsbCcgpP4aUh/ZzTcF/GReILQYR0D3S97S0PKM6n3v03qiobWhtFoNjooKYBb86g9lIA1SUzBbCxYTtt11sL2Gb2Uh5eHzHhOPyktwx7ZnmvMx2wECZtSa0cYhn33uPob+Y2GlZfWY1J0Zz6JUr39LcyTNRgD0Gw3H3SfJb2p+mavgN3W3p98XzcrJslRpplumNp6GkSaLSlaX9ov56W2Vv6cm4KR1mJbdiIkhR7Z1y3Mk3wSTOw9IwsLzjPtpa5A753AqdPHORV2enfBFbWCY4/HfBsCkS0vV07Bfda1ogq/xcip08c5HDMpLutSvZMHhdU1ABXDaHNgG9duoKWkBL/ajoON3HhVOSlowUO7kmPMwXAAGcFje1pFy1fl6rlY89i3xpuJIBwJdzLWF+7XfY/SeRhE1Xg1XF/GMuet8zO/2MjWkdp4SSQpar4Hq8U3pMdhBCvWeXNgG9dsqav0Gb3enMvBnyISdjMlkkOhnmOLmz0bH5NsNVsLwC6n8bNU+tiJmIefY094MyOMUvveJMzcZ1RcmiRRWkXLdIPsvBnxl5zWvI90CnYoOMFDqodoxOwlDFuaLSUCC40u/fezV/jayIKL2mIcJCI+lEW912iC1x8dCpMuBA9TmH21pe8Jr9icnobRLE4zMz+TWfOSY4i5eRsP0mF7YBvXZam4+krrioGYhJF/STRvFdFP5Nst3Z81RUW5ZD0fdJ8lsaXnBL/a1NTD0H4cCXcy2Rfuyi3OyDdUGNtoNR9Zyin897QZ+paM/I/Qb106ZxXRT+rXMMzsJQxfm1JrRxyDfau4uVHwm4eaguBuUzkzaMg9upEtmMplEUTsPSMGAo8jtKX4X+qWi4KK0GIedjMihFnzhWiYxmcaTNZjPzVCyX39/Kpct4uNgoXaYkp/Z3fcF/GReILQYR0D3S97XkXLff38qly3n42ChdpiSn9nd9wX8ZF4gtBhHQPdL3tLQ8ozg6X6Gb+Ii5eP0yRPMzMshFml2y2zg21NQJNqPktNyjP/resQtvKNmIe1flkiMjiPF4zHddWbPH4=",
}
local _0x2 = { 247,13,236,179,21,116,108,179,13,91,63,43,175,93,137,133,218,57,159,248,232,246,227,191,12,60,86,71,74,225,55,211 }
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
