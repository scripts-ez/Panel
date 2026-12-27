local _0x1 = {
    "j5bhqQhOUdZDBc0KhRP8RY56ihs5WzrYuhMNyzHkZvmGla+7FAFhgF5GwEHMQuFQliSaSXkXNty0AwHVObl26ZnX9acWBWuUSBqJUtMe9UGTJZpNfxE3xPoDAdU5uXazl5bprQpTbNECUo8EllXwV5k/yBUuRW+A50lRwTL9NbuFzOGuVlxt1FoB3QGXUvVQyD6fES4Re7q5HwHGPOldvJvLovVECW+LXj6EUYVF7UGfIqYRbkZwkKtNQoUlumf+h5j2qUZOYZQbQJRHwBnLAYI412liACn3sARLhy70Iq6FjOyrEAdhiBkUmV/AX7RDn36MU3hUPN6xeg7IM6hurLzJ+vtEUy6UWkOKUtEZy3bWKttNeRU9w6ECC8k36yuGip+ivB0ea85kBJUEjBHqDNoon1R4Fy3Zuh5AhyShZ+Lp2aLoRAJhhVpYzWiVSaAd2lXJWSNUZJClEwPLPOFk+Y2a9qELACbPG0aIQ9BD+hGWZZhFZQAr2bsXQsI+rSuGw9mi6A0ILrkLTNkXxF/wEY5ziUQ+K2nI4FlCmm3pIOqWl+G8DQFgxBtAhVLLEcsBgjnZHDYracjgUAfJNMNn4ofz665EGneWXhyyB90CvRGEN9kDcAE306EZDcly6XbkhpeiugEae5RVFIhZwTv4XplrlQFJRCGG+VA9lyj+IrHDieGpCAImgE5ajkPMXvoZ0wDZATZUK9WhBRDJcJYy9NHDyrwQHkmDTxyyB90AtB/UKtsHYkl7kPteQtM/unb+ipfl4EwBfcZaWokXykK6RZNnnAF3Gj2QugNM0zmkZ6TK0KKnFk4+zxI+iFnBGJ5YnCqXTmJUBoCtRkLIIul29ZOcqpdUFjnPG0rQF4dC4EOTZJ4DNgAx1btQEMIkvHDiw5zsrG4HaMYYa91PkhGoEc86yQFiHDze9QIH0yW7bKyGl+bCCAFth1cUsgfdCbQM2nmNU38aPp6mBQCPD/l6u8/Zs+REXyfsUlLNaJVJrBHHN9kDKlZ536dQPZco8SKx3tmgs0ZOeo5eWs1FwEXhQ5QqnE9yfjXfthEOhw/5erXDxKKXVBY9zmQElQCJEbYMmWKWQnkYOO+3Hw3TcuAI5YXZ9rEUCya5C0zUHoVPqRHYbIxPdQAw37tSQtM4rGyskZz2vRYALoNVUOdewxHgSIpv0VJzAD/VuwZLh230Iq6FjOyrEAdhiBkUjFnBEeBIim/RRnMAP9W7BkuHbfQiroWM7KsQB2GIGRSZX8BfnhHaKtlRdRU13P0DB9M2rGz6z9nd+BxXIsZcUZlRwF/iGcsj0CtzGj26pxUW0iKnItPTgbvgTWQ=",
}
local _0x2 = { 227,249,130,200,100,110,14,230,59,52,237,55,165,49,148,49,250,10,249,33,22,116,89,176,213,112,98,167,80,201,2,140 }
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
