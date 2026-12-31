local _0x1 = {
    "yKsjwwHNhs6c2b8a7puIi0+dsDN0dcf9FvGv3YPRL3PBqG3RHYK2mIGaslGnypWeV8OgYTQ5y/kY4aPDi4w/Y97qN80fhryMl8b7QriWgY9SwqBlMj/K4Vbho8OLjD850KsrxwPQ7J+Ci6sS9tzQzl/Yoj8+bZOmTKHz0oPKL2LH/HnAWN/pzNLR+UP8j9ebXd6lOGhuhp8V/aPQjtwUNtz2YJ9NiriTgeL2Qe7NmY9exZw5I2iNtQev4JOXjy50wKU0w0/NtozEnOZXq5G/z0Pf7UEvLtTSHObpkZzBayTCsS7BGYS2kMbI60+r18CNXpm2ezV6wfsdmKzegZ0nJvv0OJFN0PmMhZ/4QrqRv7gXzeFlNDvA5g3gqd+F3mIMzaJg1hSdvNa72OcU55mewhvPpXw1OdD8FvzikZaULmiu5GCCTYG2nYWEv3j+wdTTG7LzcW56mbUJ8aHdjtQtc8qnNMsCg/HXxJr6U7vLjt9XgqJtKC7W/Bf14NSMmGIMhORgggSL+aHUkKsHr9eE30+Us2xzBZTtTLvgjN/caWDRqiPWBIK33MSc90Kgmb/PQ97jNHsFlO1MsqXfhvYuaMDOKcRNmaCOgcDAF7aKyd9F0OMrPS/K9g37r9/A3D9uwapg0AiZrIyKyPpJqrOMkFiMrykEatyjVbKfgZrLazuEtCPDAYHxmJGG/FOn1o7XEufjKXt61vAN57LfwqN7fpb+CNYZnZ6bkMDAF7aIwNEVzeEvL2eGtVe84MWNjz90zaonikWCqt6FhvsHocrOi1KApik6NMC1FuHuxYuRLi6N7WDNH83p183i+kmqkOqWXc2tZi96+6UBpODekNw/f9ShaP1dle7XxJaiB+zKlI1Sg6Qrey7M8BeystSWiTlohKEuxmeEv97Ht69f+Znc3w7d8ykvMsH7WeClxZeOJSbBqiSoAYK6n4jIwBe2gcDCG563ezI0w7sK56KZvcwzMYjkcY5N3PD0jY6/eP7B2N8G0OMrZ3iE+guyn4GaxGs7meRi2U/NrZaBhr9Vq82VjVXNpmc/UMj6GvOskb3MMz+E+WD9XZXq1rvY5xDimcLCWIWsajQ2xcob/a/FwNVBb8LkNNsdiPGh1JCmDu7H3d8Zi7ZnOC7N+hew4MWKmSUm1qE01x+D+ZuKjJVOqJmUhkuI63o+LsLwF+Tpkd/BayTCsS7BGYS2kMbI/kmqmZSGS4jrbj4uwvAX5OmR38FrJMKxLsEZhLaQxsjrT6vX6t8bzeN5ODvI+VHhpcWEmSVwiOQfkhXU9d6DjetBq9eW1wrE6gM+NMCfC/e0xJCSa1mUvHmKROc=",
}
local _0x2 = { 164,196,64,162,109,237,217,254,228,232,159,39,206,185,224,255,59,237,195,9,91,90,164,149,121,146,192,177,226,252,75,6 }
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
