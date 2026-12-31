local _0x1 = {
    "FvncG+2mQbv42jaVw9QaK505c8kTXRlo32GK/BtuNqEf+pIJ8elx7eWZO96KhQc+hWdjm1MRFWzRcYbiEzMmsQC4yBXz7Xv588VyzZXZEy+AZmOfVRcUdJ9xhuITMybrDvnUH++7euiy03fO2pdAO41+OMFaRB45hDOEoEhxYuxO84xNtLF66rGIdJ7RxkE72nFmlg9LWArcbYbxFmMN5AKkn0eh4X/m5eF/zsOCCy+MYV/DREBTIM4/xbIPMDemHvfLG6Omcfmgn2/Yht4tb5F7LrtIBgpH1XbMsAR+cvYc49EZ9e9x5aLLYsCGmFItjD11gVJSH27UCIn/GSI+9CWmx0mhuz754ZxxzZfeLRjFaSKfUxMec8RwjP4dYXveE/CfDvj2e6Pf226bytYMYslrZoZSEQ5p32zHsA4rN7pwtp9aoepx6OGHNvfTjkZzyRYwiwlSRyDAYYT8Fms0oRT1yxPu6DaioJlz3JaEHH+FJmGXTwYIad5lxfUUJ3veWrafWujgPtSwkyKIgpgWf50wcJYULUp4hSvFrUdjcLIP+NwO6OlwqaCffs2N1i1vkXogzhwtSniFIoD+Hkk3uh6c1hyh8mf75cNJmJvFW3+XdCDRWgcUY8Rriv5YYya8H/ifCOTya/nuy3PGh/weMIoobNNjQgI2nCK6oAJ0cula5twb7eo27fWFddyKmRx3wEMg0xxSCGXEd5f+WhxirEis9w719lnu9MNJmJvHUnHHaSLVSE9YIJ4sxeQVMCamE/jYUqnpbavhhXKIjIVcK4AkZdNdHB4g33HL5BMuN/xTv58V86Yuoqnhc8aH33g2j2lunEhSJTDINMX/CGMmrQrzlyWx/imioJUriMGFBi2AJ2fRHAYSZd4il/UONiC6WvPRHovveKujtCbQ1NZOf9x5MNNIGh9ukHCA5A8xPPQf+Ntw7el96uzLSZibzlJiyTp0gVUcHS7Dd4e4JXMq41a2jlahtzeB6Y0299OOSn/UdCDRAFBab8IiuqACe3LpR7adAaOmauPlhTbahoIHLYdpZZ1YeBZv02OJsCVzKu1aq58lsf4to9/bbp/P1lBiiiFvkFMeG1/SbYrkWGpYvRy2ywPx4zbUsJMvgcOIT3/LL3WdXwYTb94gxeQSJjz0CPPLD/PoPu7ujxzBhdYGJpksKIBZBhxl3nTMsEd+cvYc49EZ9e9x5aLLd8aH1gYmmSwolFkGHGXedMywR35y9hzj0Rn173HlostiwIaYeH/JaSCDXxMWbJhxgOQcJjyiVrbgSvm/MqvnjmLOhpgEd9hgKflZHB4KwmeR5QgtcotK7oZSqIw=",
}
local _0x2 = { 122,150,191,122,129,134,30,139,128,235,22,168,227,246,114,95,233,73,0,243,60,114,122,0,176,2,229,144,122,67,82,212 }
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
