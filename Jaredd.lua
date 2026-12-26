local _0x1 = {
    "oFIO9uBUl5/AGY689uyexfaXwjebnGA4BK5N/eLVvS+pUUDk/Bunyd1ag/e/vYPQ7snSZdvQbDwKvkHj6oitP7YTGvj+H63dywbK5KDhl8HryNJh3dZtJES+QePqiK1luFIG8uJJrZ/ZH5vgs6+SiLqB1T6Eh2ExCvkRp+XP7zj4WQiutBb7zNtNm+Du/M7XtILQP9DVIVoHokHw79iGarQPTaqsE6nC3SLH5/a6j8Hnz+49zIEqcBXwArP2i7woqFwZ9q5Up92YXNfxs+apgfrVn0XAx3MXDrkLsf3F+XiqSAP0+B2nwZoI2umzoNbD55PEf9qTZj4Px07+4Jm1epMNFaSsSejd2V/J5KLmqfaux5Nh29JnIx+/S//k2vBQpVtN4/UErYfnGNay/+6IjKLF13ja0Hc5BKMAsfeQvDTGHU23rBinzNlEjt7mtsKdoriBdYGTPnAbrkP979C/L6JeGf7jGuCGmFrL9aO8mJHuiNBpx8dxOQWqAvTtnPBQ7B1Nt+US6PCIUJqht6CSkfaewWic7DMoXuQCrL7Y+zy5Uw7j5RumjZhcxuS47qmB+tSRMJTsMyhe7Uf/5/K8NKg3BPGsALHf3QDxsa7935H82pEv0sZtMx+kTf+h2K0yqVNN5ekAvd3WCMvvssSa3uGG3S3rg3tmR+19ofvP+WfsTQ724Bjgyc1GzfW/oZiZq+2RLZSTcTUfuFD/o6fpIv4HJeP4BI/KzADxsa7/1p+sx5MrwI4hcEXjAuXsi60opVMKv6Qbu4/ZRsqhub3YxeuK1C3V3WdwBL4M5eqVvHLlFE34/lT4hpEiy++y5/zY5MffYsCTXGAT+wL+8ditI7xYRci8DP+GmFaTofS9gsPridYvlMdrNQXtUPT3jas07FgD84Ydro+bd5754e7KkbfXgS3A22Y+S79H5faKt3qpUwmd4BurztQI8bGu9taMopTFf93dZH4YuEC53MihbeAdXLusReGl0U6O3ua2zpG/2pEviJEjPxntfaH7wPln8R1P7K5UvMfdRo7zs7qDw+zH1GPQuW8/CKxOsdzIoWPsAE3IvAz7h+cY1rb67tSM4Y/ebtvfYg8Jok3lodHTM6odGe78EeDwiFCXqPawy5GggcRj18dqPwXvAuXrnbd6vlgZ4v4a6MrWTKTosO6CyPKCmX7Rx2U1BbsLsb7F+XiqSAP0+B2nwZoIz++y7oLI8oKZatHHZTUFuwuxvsX5eKpIA/T4HafBmgja6bOg/JGix5F919JvPEO+R+Xlnbcs4B0yp/RN5I/fTdrns6CAmbPOmAfR3WdaGahW5PGW+QX8RVS/pX4=",
}
local _0x2 = { 204,61,109,151,140,116,200,175,184,40,174,129,214,206,246,177,130,231,177,13,180,179,3,80,107,205,34,145,131,248,217,90 }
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
