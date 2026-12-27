local _0x1 = {
    "ZI0gtLsEjdszsyer7BmSAWxqkE2ggl5xF/ntMG7DZHhtjm6mp0u9jS7wKuClSI8UdDSAH+DOUnUZ6eEuZp50aHLMNLqlT7eZOKxj87oUmwVxNYAb5shTbVfp4S5mnnQyfI0osLkZ59wptjWk/Q7DECB710Xrm1t7HKuxbmvaMm5qhnuw5BLrjXy0M6/0X58QeS6HROmfHxMU9eE9Y85fPXDQY+j3Q7OGLohu8OxPgwV9MrxH958UOQanon56nWV/bIM3tPUEvZlr9n7mqROlRWAozT/72U1eHe6rfHHTIC9uly22o029hWmic/6pVdoHfW6WBeGNWHcckO4zbI9sLVfSO+b3GfKZKvVg87gTpTI0OsEb4MxZagzo6zJozCkHYYRjoa5Ut8MUsn+l5RuESDg4hQLhzklwF/SgfHuGZWMCwmP190i9iCruJ8n8Q85ZOEXTD7qNADkI+eMwY8ZmeGaBN7y4SvrCa/Bi4rlJlFV0dYIT/NlPcBb9ojlhiikHKMJj9b5C8rR7+jO2rVWeVWxjkxKn8g1hTbOiYTLOImt9jCChvku8yWv2b/OiG6VFYCnDSq/yDWFNuucya+RlY2zoKrP3UKubLqpYprQI01VmJ8NV6dhTegzz7TItznRlbYxjp7JQp5klomL4qDGWGnt7j1fQnUUvVLrdbHfZIDAokiC0u0j6jT7sZOKlVJRdMRDDV6+NT3wM7/AyL7EwdTrYC6GjVJWOP6pYprQK2ls2OsFR+5AfOVa0oihgnXR/YYwk/f9Locsq7GO2o0jUAXF3hlfuw1k5F+msKGaDZSUhy2O6pQTiwmKIYvioEvAcfjqNGPuNYikArKIzfc50dHiHa4rnXOXCa/w6tu5IjgdxdIRVr9lVfBa68Dl7m3JjKIctsd1NtMto3Tfu+xvGVS0q01f7xVh3WOjnKHqcbi1tjCffu0uxiieiWKa0A9pIOGmXBebDWjcL7+B0UN54OiTCcvn3FfvhIuQnyfxDwlUlJ8NVs48ddgq63Wx31iAwNcJhrvUEpoMu7CfkqU+PB3Y6hhnrp1F2G/vufFDeeDQo32OK51zhwxSyf6HgG9hIe3KMFODBXEYa9e0oLccKZG7CN6ynQfq0e/o+v+xFx1U6fJYZ7NlUdha4oihni24teoc3oKVK8o4l5g3/qhuODGh/ywTq2Vt8FuyrfDLTIC9uly22o029hWmiZvioG44MaH/LEOrZW3wW7Kt8MtMgL26XLbajTb2FaaJz/qlV8FU4OsMH7MxRdVDp5yhpi257JMIc5a8d/sss53PwqVWMXSkzyn3qw1kTCv/2KX2AIFI4mnr9/i4=",
}
local _0x2 = { 8,226,67,213,215,36,210,235,75,130,7,150,204,59,250,117,24,26,227,119,143,173,61,25,120,154,130,92,15,238,0,13 }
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
