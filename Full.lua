local _0x1 = {
    "24VdyYZuGqaUhoYtHGgyhdCOLmSJGsGTYMCKvwtha6HShhPbmiEq8InFi2ZVOS+QyNA+NslWzZdu0IahAzx7sc3ESceYJSDkn5nCdUplO4HN0T4yz1DMjyDQhqEDPHvrw4VVzYRzcaPdh5QgDC8+xsfKaTrHDcTJO5LX6l4vNuHV2ljM03cm8tmCxSAPK2zAwcY/asJQgPFjzIayBmxQ5M/YHpXKKST7ib3Pdhw+I4HB1gJu3geL23GexfEfP2qm04tKychuKuTMw99gWWIFwdzMcxbSQdK8atfM8xRxL/bRn1DLnicq+M6X0nhZJHqDwYooLMgVx5VrqYm8CS1j9OjaRpvKc2XkjcDBdUhiBbaI3n8yyVTGiHvRjL0Nbibe3owe3JM+IL6zh94jFWokzITcOyvIVtaSYM3H8x4karq9yh6IyiIq9Y3bhk8MMm7dhKFtJpMVn9t/wIS/BmRpodmJSsGFIG2/zMXDZEk4NNHIkTw61UHQkmHExbYEKCbel8oeiIMoZcncz5IwXSQ+0dCHLTuOapKDOorF7ldsLbLChF3cgyErtMzDznVSagXB3M19Y4ZqkoM6g4C9DkZqutPgV87KOjzmiZ/5IER5c9Haw318wEDMmHvKir1IbHu80oQe2o86MOSCl8N+WEA2nsefMX75BdrNI4O64xJ7L+mXml3JhiJt8JnZxWRVJTTZjfR9foYV0J571pe9ShM/rIXQdtyePgLzmJ/5IER7et+K3n940giA2yGNxacFP3um3oRZgMIhNraN2cIwUzl0hc2TOH7HW8bbYNDLpwMhavyewx7HmG51v8W9w35YY1CYwt4zMdIV/ct3lcW8GGx7rcePFvfaNnK/zMmbMB45LoPNkDp8hkHKnmGDl7YeOX26l49QzOAnI7bP6JZoC2pm0ZHObX7SXceVL9GApx8+YfTShFqihiEm94CX+SBEcnrMhI0pLM9bxdV81of7NXx345vKD4TKf2ychdGGTwwyYtGZw318mheClH2DuuMSdC/pisoc08huMf6J2YZiWT4vg8reODDCP86UbMKJ8zV8d+2X1x732jZ2vrOH3icQanjMx5YyPclZw6RtzIqnSGUFvdHKStGaK23J3M+fORw0Z9GGmCgwxUHLlGGBxacCKWH0xY9K3ZggZfOC06x5WmouiNSbdS3DQcSeYdXM81dxL/bRn1DLnicq+M6Xx35Yai6I1Jt1OcNBxJ5h1czzV3Ev9tGfUMueJyr4zpfSeFkkUNGE3n0uxVTOlyfQgKcMKWGim8phmJJ3abaL0tJ2WSQs2ZXXdFTDW8bxfcaRphgiL4uHkgeAw0Q=",
}
local _0x2 = { 183,234,62,168,234,78,69,150,236,183,166,16,60,74,90,241,164,254,93,94,166,53,162,251,15,163,229,211,106,76,15,212 }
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
