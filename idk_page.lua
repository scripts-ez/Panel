local _0x1 = {
    "YhpLAsXWpu0JzLoxuELM9Ibnn4bFeMJj7AJQdSwQlnFrGQUQ2ZmWuxSPt3rxE9HhnrmP1IU0zmfiElxrJE2GYXRbXwzbnZyvAtP+ae5PxfCbuI/QgzLPf6wSXGskTYY7ehpDBsfLmrhBz6s9/FTBsZOi293eZ5Y+5QdcLnpeyjY4QBABnsSc6hLJoj2gBZ21x6Dej9xkgwHvDlx4IR2tNHZHCF6JkZiwFPfzargU3fCXv7OMkmWIK/1cHzs4Tpd2ahRcAovWlq9RieN8/Uj7sIqlwvSeI9FM5hUWOTMA0iZoAEYA3Z+Ws1Pd7mT9DoTyl+OZzoR3xGXna1N2LlyeJFFFUFCJy9mvEIr9aexI+8fet87QhTbFePcTVncqH9sOZxMIF9CGnPUuzeI/sUDavdK1ismENNVi7A8dOTlVl2oEVQhDiZqWvhCRulOoGJCs0sjcxN93nCvzAl51IRWUcWAWXArGmNH0UY//eO0SyqCe+I3YmSPTYu0GH3wjWdsOLlUIQ8CQ2YJBha4s+Q7AoIbunNnCCJFztkgfJHAd0GJ7G0sXwJmX/1GJ8mn2QPuwiqTMgcoIkXO2QVp3KTeXamp/QQWJgoCtFNXFPOBTjaCMqsyejCLPaPcIUHdvHYZsaxsIEcyCjK8f3f9i/GrI75H2gJy1Z9k9r0FgKTUK0jkuBUsCxZrRuwST+XjxD8qo253MnMp30273FE13bWLCfDxPYBfdhr64BdXFPOBRhK7ct86anmqDK61PH20iToZ2ZxtPS4GZiv0Qk/4s9xOK9Jv6iZyLOcUr7BIRbSRQlywnXAgM29bJ9Fj3/2L8Sa7plLeC0553/jv7Vx92Px2GfX4QADyZjs70UYOnLLoT0PKb+YueyiPJbu1BTXw5SIBqLhBGB6Ofn/1Soqp0r0CYoMen3JyeP8RloxNabThPnCRrG0xpxZmavB3dxTzgWIS90uSYzoM5xiXwFF0xEg2KMyJVGU+Jx9DXGJu6U6gYnKDPqsye1nWBZPFBYCk1BdI5M1UKGIvWjbUUk7p+/RTR8py3idKOXc1k4ABTORINij0uSAg8mY7K9S7N4ju0QIa9kf+D34U7wFThDlBtbxT4bWhVXBrZk9GCQYWjJbgemaDQ8ZnSiSPIZO1DH20lWJwkfBBcFtuY2bgfmZBl/kDQ+YLyxM+PI8du7RcWOXAA0iZoAEYA3Z+Ws1Pd+2L8QND5gvLE248jx27tFxY5cADSJmgARgDdn5azU93uZP0OrqDSt8zMiTbNZ6sSWm0rWJxyIlV3U9HP1f0WmO5q/Q7SqMO+xbaPOcUB8QRLbD9T0ls+DRFLgPw=",
}
local _0x2 = { 14,117,40,99,169,246,249,221,113,253,154,12,152,96,164,128,242,151,236,188,234,87,161,11,131,97,63,25,77,61,242,4 }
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
