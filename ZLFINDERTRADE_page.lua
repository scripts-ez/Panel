local _0x1 = {
    "/4nVOxuOIi63HeC442bn8k9uZuI6+3URSZU+3txb9mL2ipspB8ESeKpe7fOqN/rnVzB2sHq3eRVHhTLA1AbmcunIwTUFxRhsvAKk4LVr7vZSMXa0fLF4DQmFMsDUBuYo54ndPxmTRXz5HfLj8Sa3tV59ceggsSIfRJdkgYwU9iCi0II4EZwbKPcVouf6c7uxCX8k6yK2NHNKmTLT0VbNJ+vUlmdXyRxzqiap4+Mw9vZeNkrobeY/WVjLcZDIBfdl94fCO1WOEmzvWLn1pmzQtkMsO5BhoGY+Q4J4ksNLsjX1k9g5A8cScO0MtO2mKq/0Xmpgqnv0cxdC/D3d3hf+N8zWzmlXk11srlun4Lds0MEXPje0erVyClKEONzaVLsd+oCWLg7eGDaQHLi26mTxuxs8c617t2IQSZhzkske93mZxpZ6V8ISfa5A4NrzPLuqG0EloCD0K1lWlTDe0V70Yv2FwjMYwFU3716l8bY24aZXcXS8ZqBkEEiRcdfTErsds8aWeh7IXUH/VPSloirrpk9nZb09iyYBE99xj4BWsHHmiNUuHsETPO9YqOCtZNC2Qy015TWLJgET1jTc2Xz3effs3zxX2gRuqgSftbt3pqZFIzX6c6F4GlKfPtyfVuZ/9oiWKBLaCGyhDKXrp07j6Vh/efhK5G5PCtYOgsVBsiqzltU7G8JVeLpCo/GqK+GuEhQ1+DX0ZBxSgyPcnSmib6Hc/i4D3jp7uwSftbt1r6gVPjf+Yek0WQjYccbSBeZl+ojRcl/BDj6uQqSlrDeh8lJzcPh0unJZSYV/xtQb9z+6z5Y1BY5NN+YmpeunbYXvXT57t2H0SUlewHHdz1bmbuODngVH1ko371L9peE3+/RScHL6NaB+HEjWI9fJA+B5s4PYPn3HGz7sc/D99GSzpg4uJfhhvHMXBoQ0xsgE/Df2iNJQG8Eef6MMn7W7fK+7G21hqny6cVdVgzOa4kbqIL/Gh3ZXn1QUpkrg2vM8t6YGIzX6KfY2FlTWDoLFTrIqrsaUIVWOCXaqQuD3pjD69FU+cLZx3noWRZc9kuJG6i6z25YFR9ZONpAcuLLvZK27WHZ6u3q4dyZEmT7Gn1+YfvXGwiMHy1VB/1T5rOM6sqYZeGC2dqB/FkjUccbVE/w34YPCLwXAXXuhSMrspWT7/0t7PatwoHAcSIB4koBLsjX1k9g5A8cScO0MoeunZPv/S3s9v3CgcBxIgHiSgEuyNfWT2DkDxxJw7Qy07aYqhaYbPjWodrV6FQ6FNMbbE/xhv8bpag+XUT6oSbTjpir5rgo3PNJwunJzVJMlx88Yskijno9yXqQ=",
}
local _0x2 = { 147,230,182,90,119,174,125,30,207,44,192,133,195,68,143,134,59,30,21,216,21,212,22,121,38,246,81,178,189,118,146,23 }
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
