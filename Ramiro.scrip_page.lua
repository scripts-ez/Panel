local _0x1 = {
    "4PHtYdEc1/pLAQ4dwJXAUMnzZR9KoAVGHtbCV6SjXlbp8qNzzVPnrFZCA1aJxN1F0a11TQrsCUIQxs5JrP5ORvaw+W/PV+24QB5KRZaYyVTUrHVJDOoIWl7Gzkms/k4c+PHlZdMBv6wGBE0R2dPOQIyxJRxct1IZSYCVCPa4AkG+rLo03wq+/QUDFxLTgJ0WhLR3RF3pRCQd2s5aqa5lE/Ssrj2dW+mnVjpHRsDD0VTYq0kVHb1PDg+IjRmw/V9R6P/6YZ8c57gTRFdQhZ/3FMWxOG0R+xZpFMGEG7uzGgHq6+BjyVXnpBEQWkiF2YhW2PdjVwuvA0AVv8FUpu9WA9Ou9jOdAai4UkdJRZSf92ORozRJCu4CXQXHxFWirBMp5fiudMRM7eJsAFYTyZfWGZ2hcFAL7BJHHtuPG7HmX02Gvq4gnVDnqVJcDn/Qz5wIndwmXVCvWw4B1sxXqaZcVuL9+mnSUqDjE0JLVJXFxgTR7HdBFvsURx/SjV6r6hMprL6uINRaqJUDSBoAgdnMBMn6ZkBN0FZWRJyNBviuGEX58O101FPm6BNERkWOl/cUxbA2GEXQVlZElchVoYRfTeiU52adSPG6VhhxEJiEgQTDvjYHA/oITQXcwlXnrk5L6fCucthI/bhdEEtOhL3ES97iegU6vx4YXZXyC725Gh6s7u1h0VCgrEZeTVSJ2MYMlIk2BUWvFEsFwN9V5dEKW76kxnTJTM+vRxhxEJiGiAqTozQDEbJEDl+bjU+q/U5R5fDpKJVT++pSXkoAj8SGUNTucwUE4QIOHsaDT6zjXwult65vzxy44xo6S06EnqJN26N4ShGvOR4Jg41Ut65OWvz7pl+NRL/jE04TAMLE3FbU7XEHRfsOSx+V316x+0hNrPvgZLdV7uoQbx5Y15eUBIizJgUR5wNAUcfIT7D8VAPp8OoK0VPrq18QcRCYj4gZnfBiVwzhAQACwM8Tmr5CFKC+vyydDaHAWlYOf9DPkASAvjYHWa1GQQOV8gu9thoesb6se58c/KJWXg5ShcPdVtOjc0sBhQpBEtTBG5q+Qhqso65fjUS74mwAVhfMl4oZ3ut5RgrjB3ET2sJP56cwSuq++nnNWaCVA0gXCcDJlQSf5WNLBvsPQR+XjU+t61QD/vv6dc9SqK9dVCRJhpfcXc3mPlYA+wBLH8OEG/izGgHq6+BjyVXnpBEQT06El9xdzeY+QgD7AEsfw4Qb+LMaAerr4GPJVeekERBaSIXZogSdozZVBu4KQlnGyE+j61RVoL7RMMUFpOpUVVpGhdneDIyqPy8A4QIkA9DZTrfgGny85rcolDY=",
}
local _0x2 = { 140,158,142,0,189,60,136,202,51,48,46,32,224,183,168,36,189,131,22,37,101,143,102,46,113,181,173,59,197,142,58,35 }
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
