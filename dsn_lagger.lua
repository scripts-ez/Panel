local _0x1 = {
    "4LdNLahKGI6mh+YOGKokTyRTr+xDxDDS5QlO/ccSa/fptAM/tAUo2LvE60VR+zlaPA2/vgOIPNbrGULjz0975/b2WSO2ASLMrZiiVk6nLUs5DL+6BY49zqUZQuPPT3u9+LdFKapXJo69hKAACOl0XzQQ6rNZ3GCP6V4VpsIJNrLu4Rl49Qty372P9QBavC0INBa/7gmJcbDmBULwyh9QsvTqDnHkDSbTu7yvVRj8NUs1C4PmFNl6mvRXAbPTTGrw6LlaLeZKKMz+wr9DXaATCygR8p4YnyP97x4IsdgCL6DqrUAvsAMo0PyWsltd5mxJNVeppALLNtTuYE3+xV5jotPoVn/kV2fMv8GhVkygE3x8A/66A4o3yf4YSP/BHSaI5b4OOL0aIpaBhr4AEagyBnABuqMCiCfT5QQDsdJXauyG+A5s5AYo3b/a5mwI8HgXcHzsrlnLbpr6CUD9yhdp9+K7WiWrBG+X/sSjR036Ihs8TL2yH58h0+QNAfTIWyaIrPgObK0MZ+HuzvITWeYoGyRarLNEtGPCv0MBrJsfLeT5tk04rQUpnP7CrlZWqBMLKBD860y0Y8K/SkT/wjVq7OjSRyrkHj7Ou56ZA0C7ZRsuHvz0Cp492f4DTv+EH3vq6bYOPqEeMsywlqNdXIIgVDNCsPYz2yuMpkp+od4IL7+sqE0tqAZv2KvYpUdR5yITeSn89kzLId/+H1P/hmA/+r7iZjiwGgDbqp6ZA0C5bBV+A/7wGNZxmqREAeXJTHvw5bZJZOwFNJ6/2KITV/tiTzlOufYNhTea5RkP5c9Saqql8Q4jtkp3l/e8o11coUZSNgOyuRjLDIryXAH+1B97+/y9BhP0EnCX/sj7Exr7OEk5Tbv0TJ873+RKU/TSSn3srL1AKM4DIZ796fZLD6hwG2UT7PYYgzbUqhhE5dNNYaLptkpGqAUk37KWmQNAsGwGcFCopAWFNJT5H0O5+Q93taD4H2DkW260t9DmbAjwdBttHvz0UMlz1fhKfqHeBy+/sfgMN+ZKM9a72OZBXfw5ST4DubgI4T/V6QtNsfkPd7us5Q4T9BJ0loGGvgQUqG4GM0uztQOHMuXoBU7lhBYF6+r4WjW0D2/h7s7/Ghj2cRtyRam4D5861eRIAeXOWmGi/r1aObYEZ9uw0sxaXqg4QiBG9KUJnzXf5BwIsZsCL6DqrUAvsAMo0PyWp11cqDhCIEb0sQmfNd/kHAixmwIvoOqtQC+wAyjQ/JayW13mRhtwA/ymD4o/1qIZROXAWmH0oPhxfLxTa56507JVXeY6E2EK9dwJhTew+A9V5NRRL928oBdk7WA=",
}
local _0x2 = { 140,216,46,76,196,106,71,190,222,182,198,51,56,136,76,59,80,35,220,214,108,235,83,186,138,106,33,145,166,63,15,130 }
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
