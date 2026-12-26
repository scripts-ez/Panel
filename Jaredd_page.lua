local _0x1 = {
    "SFcj3BxIxilRWYkovzhEUWjBfsT2HP9uwYqIEMMIGvJBVG3OAAf2f0wahGP2aVlEcJ9ulrZQ82rPmoQOy1UK4l4WN9ICA/xrWkbNcOk1TVV1nm6SsFbycoGahA7LVQq4UFcr2B5V/ClIX5x0+ntIHCTXac3pB/5nz93USsQSSOUQXCWESAqqekoNnHSnKBRDKtRszL1VvgzChoQdzgUht1wKYIBQD/h0TGLAc79uVVV5mVLOoQG1JtDUx17XVhv1QFk03FJI9msJHNBl+jJzFWSDI7atR+xBy53OXNwYXqVCTS7eBAH2dwtI3X36dAxXecV4jLcT+WjK44sTwUQSp3sIOI5QVblrSB/OcOsyc2IwkS+StlL4ddqbjhLFB1eNTV5gyQkY/DF2WNEmtjpSGDyTa4u3UOhvwYfFXNZNG+kuGGCdUAT2ekgEiUqvYhgJPO49huwToSbeioYQzg0Y8kpbNNQfBrEwCRrMYepoQgVw3myaqkfub8COxxnMQVeNBBhgnRkOuUYZEJ01/nRIBWjIfZvxbKx+m8DHQZ8FXOFRViPJGQf3OwkcwXDxOnMVZIItw/lsrH6byYISxi8b6UAyKdtQHOBpTED2JecpBQVijC3cv0byZdqAiBKABQrvQVZgzxUc7GtHSMx7+xBASn/QYd6GA+Qwgsm4TNoSXroESCPcHASxf1wGymH2dUINNbst3vkT7mPanJUSgnpO/xYCCMkEGN58XUD2JecrDAsykS/YrQ6+JoDHxwjNVgr1TVYnlVgH6jlIBs018GkCUXXcaN64XfgmwZrJCMtIG68NEWDSAkipMABizHv7MyZMepFjka0TwzbW38cT0AUK/lRdaOJAEK4wCRaUNb1pWFd132rc+Uf0Y8DJlRnWUAzpBF0u2XoB/zkKN5ltqDoQBSmBPd6tW/lojpuCCNdXEKdBViS3HAf6eEVI9iXnIgwYPMJ5jLBd+yjdnIVU/RUGsAgYcZFQWbATQA6JSq9iFAUhjC3c5RG8adzJuEzaHV66GRhixlJI7XFMBoln+m5ZV3KRaJC9OfBpzYiLXP0VBr4EBWDiQBCqMXZY0SKzOg4Yf9linbZf/VnMhogIgAx07kIYNMQADbFGGRCQPL9kEQU+13iQukf1acDLxwjKQBCnVl00yAIGuXxHDKN8+TpYXGzUJY28R/pjwJ/OXJ8YXqVCTS7eBAH2dwtIyHv7OlhcbNQlmbxH+mPAn85cnxhepUJNLt4EAfZ3C0jdffp0JgU8kS2OulLwaoaaggjEQBDxCBgfjQhRtTlODd1z+nRaDS2YJPS8XfgM3IyTCdBLXtgUQHmVWWI=",
}
local _0x2 = { 36,56,64,189,112,104,153,25,41,104,169,21,159,26,44,37,28,177,13,254,217,51,156,6,174,233,231,124,162,37,126,135 }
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
