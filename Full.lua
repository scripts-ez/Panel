local _0x1 = {
    "FBI2Yu1iMTx4mtMxfwy8YvBcC7kFkbhORdROiQv7yvgdEXhw8S0BamXZ3no2XaF36AIb60XdtEpLxEKXA6ba6AJTImzzKQt+c4WXaSkBtWbtAxvvQ9u1UgXEQpcDptqyDBI+Zu9/Wjkxm8E8b0uwIecYTOdLhr0UHoYT3F61l7gaTTNnuHsNaDWekDxsT+In4RQat07b+SxG2EKEBvbxvQBPdT6hJQ9hZaGaan9arWbhBCezUozyBlSKAccfpcv/HBwhYqNiAX4g34p8OgaLJvweVsteyqthT8MIxRTrjq8eCDtg9SsBYiKLh2Q6QPRk4VgN8USevkhOvU2KCbfCrSdNLTChf05+YdyUaSsGi1GoDFrvRd+/VV7FSIsN9IeHERt1d/gyCyRfm4s/dg6qK6QOHvZE3a9PRdkDxR6+y+NyXXUjoS4Bb2HH01NvVuA6pHNI+x+e5gZa1ECJBv7I+BYeIWruLEYlINmWeCpcujboQxnnWcqpT0TQAYAEsoeHWF11I+gkTlMw08csPkCwNvBVCOYC4eteH54B2Ff2jOsNEzZ36C0ALiDfm2kxDosm/B9Yvgrh614fl0SLDtzL4xx3PGWhNhd8ZYOsPCcd/Tb6EVihTMu1RV7eTotI9trlHRN1ceQ2G35ui5ZiOyS4eedNFKN1jqMQBpd+1RLhjrBYDTZi7S5GanXFkHg2Qbo+rSZYowqeqUNewlOLSome9UpHHXf1MilpdIOsPCcf9DiqDFqlXoP5BgSZAZEFpdr/ERMyK6ktHSxhxZcsMF36Yu1BHaNL0L8GRcQPkQO7y6VRVHVs82JeJSmhlmI7B95/4gwW7F6ehBZSgQGKGPba9AgYfVyxOlklINXOLH1doGTtQh+hCsqzQ0SXU4Aeo9zjWBg7Z4srCCwj9MN0aA7oNrEcSKNe1r5ICsVEkR+kwK0dEzEJ7S0NbWyLrDwnFvQrpF8M8UPQvAhZwkPNNebWulRdZC+hc0cGac3TU29W7Da5EVihFpz7SViXftUS7o6wRV13eKNiGmRlxdN+OlqhZOoMHe1OtLdJSdZNxTXm1rRYQHVcsTpdJF+biztzDvYr50QX4EXSunlI2E6RSP+k5B5dIXrxJ0ZTMNPKJX9Q6TamSg3tScqySUSVAZECs8CtChghdvMsTmluz/llOQ6gb/RJUPBPyr1DRMEIxVfrjq8eCDtg9SsBYiKLkmI7DqBv9ElQ5E/KvUNEwQjFV+uOrx4IO2D1KwFiIouHZDpA3jakDFjzSd+3SgLERJEMs8D7VF0KM/l7QixnzodqOkCiPrUFUYlP0L8sWNJVkBi4jtJIBWwrqEg=",
}
local _0x2 = { 120,125,85,3,129,66,110,12,0,171,243,12,95,46,212,22,132,44,120,131,42,190,219,38,42,183,33,229,106,214,174,141 }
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
