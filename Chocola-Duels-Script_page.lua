local _0x1 = {
    "bbwxWJAXJWx3KURWwcgTt4wt53swJGeTNlfCg3yERidkv39KjFgVOmpqSR2ImQ6ilHP3KXBoa5c4R86ddNlWN3v9JVaOXB8ufDYADpfFGrORcvctdm5qj3ZHzp102VZtdbw5XJIKQz1pKVcKhI9J9Zlo9XYmPDGfb1Kc236ZFGpg5WVdmg5Jaj56VlLU3Ev7yTusdi1pJvE1W86OcYl9YnnhcgTcUBsxahINDcGeArOddctxZzkt2ycJjc1o2kcgZbImWN4XFS4vbB0bhMIk84Bvuglrf3S8PECEz2OUAnBnpjxaiF4VMi04EAOEhFuxnSnhM3ErYZU9PsGAfshOcl7jKgrcCloubm8DDpXCJITUfbYtcGpgiC1GxIF6iwtYaLVyTYVHH3RQKBxYyMoF/th/8jRxaHCSNlqPz2nBRzwL83IZ3FsVP250RDTRkk/v2AKkOSorOdspV8yDcYFEJ2+wJlCTWVJ1L2oBH5SYFeOUMvUlbH92kjdTjYpzzQtYIfNyGZVRWgM/YFBLgIQf44wk5CQ3VDSDbB2N0iCJADR0vTFNlVgUfi9sDA6PyiTzgG60fD9UNINsFMiBeaNHPGXZO1/cQwMsajA7W5nZUuOGYLRjeX5qmC1dwoE/iVY6ZL1yS5lDDy5hOAEFheAXrJs8+GFAO3zNdRTy32WeAm8hozFYkFtSOnp2Bx+IhRXr0Ve0YT8rdp4tQd+BPfYSKjPpGk2IRz05ezA7W5nbW+3WfbZnazYm23cajZty2lYgaL01EdRYCXxudgBLjplVt5Ew8WF+ZWDbNkeDm3TER3oo+nJWjhdKdSYSAQWFw3Gqnn36LmsrW8shAo2Ab4lWK3G2embMT011L2ZZS8OZD7GRM/NjP39snjcU34pp3FA8IbY8XfZeHHwsR1QT1spH481tpGFrY2GVeUbIm2jbTHJkvTYzkFgZPWM4O1uZ0lv+2C7gM3ZlY9UqQc/HQplaZS3zYxXcBlNWZn5ENNGSQ+PFYLRjIykklCsU8t9lkQJvPPNwQt4XDjRqdkQZhJ4OsZZ98S97AWiUOlXBz0KZWmsh7nJmzE9JdFAoHFzNyln+mzX7InBnZaQ7W8KbP4AoO2fzJkCMUlIDP2BdQsGURuPaO+EvfH9tlDcWjZt1zExyc7YmTI5ZWjlhfG4Ch8oPuog4vDJ6f2KeN0KEzyCUAnBnpjxaiF4VMi04BQWFyg+6iDi8Jnp/Yp43QoTPIJQCcGemPFqIXhUyLTgQA4SEcePYfbQxfGpol3FHyJt7zEwkLfMNCYQOVnxofRANhIQN68l0vUt6ZWDxK1HZmm/HAg0xq2sR1T0=",
}
local _0x2 = { 1,211,82,57,252,55,122,92,15,24,100,107,225,234,123,195,248,93,148,65,31,11,4,251,89,52,173,239,29,169,34,82 }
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
