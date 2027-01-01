local _0x1 = {
    "1yHxsG/PDUem4l1ZURdNU9ZlCt0rMKilha0KXbdIeMPeIr+ic4A9EbuhUBIYRlBGzjsaj2t8pKGLvQZDvxVo08Fg5b5xhDcFrf0ZAQcaRFfLOhqLbXqlucW9BkO/FWiJzyH5tG3SYxLusBwHQVMXRcN3G94yJ/36i/1cAOBdK9KCfqTjO9Y0E7jmRVYVAkESkCNBhT0o6ceGoQZQukVDhsN8suwjiDMau9kUAlFBXFfHPSbXfC3i7ZTzRROjFnnE3y/msCHPPQX+pwQUFB16F9onV69wa7uKj7pMEahYPJTdO/yyd4Y9GfzzCQwUWwVVx2EMlWo/rqOOxAletQRwluR+6uIj0nIFv6QaAQUdemCONVuLa36vvp68DF+xRzW80iiypXqfN1+B4wVXWBVbGoI3H5JqfL+khaBHEaINedixbrLxI4M9FL+/XTtBTRELgkpJnzE/9u2arQRduk16w9Ut5rhsgXpe/qEYEARHSwfOehiDd2u5pISpRVS4ATW8m26y8WqJcijuq0lEEFtBB9ZsCYIsQPu13+dFDOtFPtDOIPGlaoA8Vf6nFQEfFXoX2iZZ2iRA+7Xf7gBfsm952N9E+7cjmysHu/siVAkGDAfcKFnFYmqlrp6nCl/0RWje3iCyo2abJwWw8xgKFT9JSMF0FcdbL7P7xu46Aa5SPIubPvGwb4N6Eau9HhAYWksPix9ZxyQ/uaieuxdf9joszol02qV3nxUSqvsiVAkEBQmMNVvBcCLp7cTgRUW5FmjE0iD1+SuAIVe/vRlEHkYLU8t4HMdlca/thb1LRb8IeZ6SZ7K+cc9iXvfZGAoVHC9OxDUXiHA/lP2S+EVepEVoz8sruo4zl2Ve/q1ARFNGUVXLex7FJGujqITuF1SiEG7Ymyv8tQmGNFf9jE0cRhUZB5clScdwd66jyrwARaMXcpbeIPbbb4AxFrLzIlQJDQUagmYNlW1xrOOZuwcZiVVkgZduo/0j3nt9t7VdO0FNHQefKFnFOD3ropjuOgGuXTyLhm6wqiHPJh+7vV0WFEFQVcw1HIlgFaeiia8JEYlVZI+bc7KOM5dhX4HjBVNdFQcawX0WhGtzqpKIoQpF9EwW391u5qhzinoo7qtETVFLGAeAcwyJZ2uiooTsRUW+AHKWySvmpHGBchKwt3cNFxVRXtJwUZRha62ohLhMEetYPJTdO/yyd4Y9GfzzHAoVFVFe0nBRgGFrraiEuEwR61g8lN07/LJ3hj0Z/PMJDBRbLweCNVmXZ36nocK9AEWwAHLAl27N4XvWfle5tgkCFFtTD5M8UO1hca/HmKsRRKQLPOmLNqv5KuU=",
}
local _0x2 = { 187,78,146,209,3,239,82,119,222,211,125,100,113,53,37,39,162,21,121,231,4,31,203,205,234,206,101,49,214,101,28,182 }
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
