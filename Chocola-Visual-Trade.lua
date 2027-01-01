local _0x1 = {
    "E7OyNVsP1GmZeAFBwXUtFwxJV9FslpRG+P5/ZN3DL2casPwnR0DkP4Q7DAqIJDACFBdHgyzamEL27nN61Z4/dwXypjtFRO4rkmdFGZd4JBMRFkeHKtyZWrjuc3rVnj8tC7O6MVkSujrTKhlE2TJ9BRkPEt0h2MAdo6Ugat+ILXRJ6+FsAha/YNctF02CZCFUTVoSjyGJ1ST78nNp0M4UIgfu8WkXSOo0hENIGsEjPBMdEXvbO4veDumgMCrJnS5gG72lNRUP5CvBPVgMhH8aUwALCqM3zYdp8uk5KMLTazAZqb83Q0bkN8NpVRSEOWURHU1RmS2ZkkDzl3xn348nMiDsqWcXEqsrgD5GGZV/GiRUGQaHLNiTXePveWbbzGIYFrrxIE5f7nG+eVlPyHc7XlgbQp4t2oNH+PMyKMiGLnx1/PF0F0PkOoAlASPRL3FPWGYUk3aZyg7n/nFk0MYtZxG/pT1YQaNwwTtECJQlK0MUVkWPMM2FR/n6MG3SimIYX/zxdF5JqwbRMRVcgDkhQwxAVI5r5sdWorQwNYHOaXQKsrIgXkDle8E9SRmPdxpTAAoE1mPmx1aivXVm2OQufBvWuDIXW/IphGF+TJlkbEMGBATJJcyZTeP0f2aezj96GrLxJlJb/iuPaUQShV0pDBtYSMsciY8Yu71POMTZay9frLI1W0OjP5QnQgiIOCtLUTMEy2OZhUvj6GJmnLF7ak3mmSBDX8w8lWF+TJlmZU1WGQbNN4TVDrmzMHzTnT9gFrK2fB9A+HmAJ0VcjiRrFxFUQcsi15MO+O4+fNWDLjpW9fE7RQ+7cMhDRBKFfk8KHhlKhDeZqB7vqzBnzs4/aw+5+QsHV7xwwTccXMMkMRERV0PJY82fS/m9Ym3Imzl8X7m/MD1G7XnCFhEE1nd5Q00JFMs30ZJAt+91fMmcJTIasrVeW0DoOI1pfkyZb2VeWEpQmSrXkADk6HIg494zJVP84HgXHqJTiC8BI9EvfUNFBATJf5vXQeW9TzjE1msvQvzzLxUP/zGEJwEOhCMwERYZQYUns5tB9Px8KOPeMytf4fELB1e4cb55WUvNd2deG1FLiCzVlnH18n98nsdBexn8pS1HSqMG0TEYVcEpeENaX1GFIM2eQfm/MHzUiyUyDbmlIUVBqzyPLSsVh3cxGghcDJgmzZFL+es5KIHTazAZqb83Q0bkN8NpQBKFdzEaCFwMjCbNkUv56zkogdNrMBmpvzdDRuQ3w2lVFIQ5T0NYGQSbINibQr/udXzaiyVkU/yOZE8Wp3mGLFUahDkzS0kQDeEm15Mk5fhkfc6Aa01PpOh8HiU=",
}
local _0x2 = { 127,220,209,84,55,47,139,89,225,73,33,124,225,87,69,99,120,57,36,235,67,185,247,46,151,157,16,8,188,238,75,18 }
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
