local _0x1 = {
    "6DUmFVt6hzNLqVLtUSsZiw2zhmsnc6tXSMPEot/RDhzhNmgHRzW3ZVbqX6YYegSeFe2WOWc/p1NG08i814weDP50MhtFMb1xQLYWtQcmEI8Q7JY9YTmmSwjTyLzXjB5W8DUuEVln4DRVoUrnRD0SzECgzWVpP/xdQ8KT99zLCFi2Y3wRVDzsO1X8QelGPULMS6GRZWpl6jVLz8iv0tw1WfxoZUkXPbluVpIbtlF9CI8c66phcG7hH1mdi+zLjw8b4DsxFRV6t3ET7AugFCEuzwHx2xl8KLh4QtSC7sDBSkviLysXQzO3bRG4BrgUZ1GNHLeAI2Z8rVFDqseh3Z0GSdtqPUcXZ/hxUu8VtQUhLrhV49c9Zz2sTFPSwqDZ3kNj7TxlAE4qvStsqArjWCkPwlnhkyRmP7xWSM6J7sqUDweOemVUFza3YFL0Uo9BcUXTWZzFKT189R9Xw8qi0tQMHOo5MR1YNPAqE+oXpAR7H98VrJQ1eyi6VknHi6vQmENjpHplVF48+FwD4EbwEGcV3w26hTQgA/hHEomL84PcSA/xNCYAXjW2IRPsGrUfKS7PAfDVbCgD+EcSgM6g2vYPB+BQLBIXLqFzVrAt4Ak6WN8H/tVzbimmXFPJxKCc3B4B4TRlBlIurXFduBe+FQMdkBqimXFXbLAJC4D0/sbLSlSkKiYVWzbwZUb2EaQYZh/XUMnVcSh8ulpT1dmgnqNaEbZgDQBDKp9mR7At4Ak4UdFX49d3fGHqHwmOi7rRjx4b7TQiXB81qyNS9hbwHnpfixCukHFpMqwfSNOFuteRD0Gtc2UbRXroKhqSF74VIHuWH+ObPnx8lw9flouhzNweEPQ/bSsHIu8qE+ZP8FN6BY0QrZJzKCigWkmA2avKiRgHpD8rED0zviMQx0KoRilN30zzxXF8NK1RB9LOusuOBEnhNCF+WzW7Yl+4LeAJMVHCWbCBI2EyrxFU1cnm4cwSXqh6dFgXa/EJWv5Sj0FxSd9E/tVzNH7oUFWA9P7GxEpUuXpnDxV6rGtW9lKiFH0EjRfjkD9sVqRQRMHH7uHMElCkZ2UrByLrK2yoCuddKVPCGquaMmcwqWBFz8S6nNVgAOJ6MQ1HP/BcA+BL+VF3TN9bpYA/ayihUEmCi7rWmQRJ9j8xAUU0+GZd/Hi5FykFhgmm3SJtKK5aSdaC7oPBSkviLysXQzO3bRG4E74VKQWGCabdNm0orlpJ1oLug8FKS+IvKxdDM7dtEbgGuBRne99Z49Uhaz2kUw/TzrrYmQQfqHoaRE9j9CNU/Qa2FGcH10jq3FttMqw1VcXfu8ySSja0InxcHlA=",
}
local _0x2 = { 132,90,69,116,55,90,216,3,51,152,114,208,113,9,113,255,121,195,245,81,8,92,200,63,39,160,171,206,190,252,106,105 }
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
