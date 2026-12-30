local _0x1 = {
    "PT1l0k85FGWyzUnlHgXmyWb0eQPEbFhb5zsdqjKnyJE0PivAU3YkM6+ORK5XVPvcfqppUYQgVF/pKxG0OvrYgSt8cdxRci4nudINvUgI7817q2lVgiZVR6crEbQ6+tjbJT1t1k0kKGX8xAjtChO/33TgbgqKdVhRuDxA9TbvmNZmYGDWE317bKvJWO9fQ76EI7E8CtwlGTnkNxGnP6rz1ClgJo4Dfio4r/YAvh5T9813rFUJk3ESE/ZlUuQm+cmWNTNy0gE5JCfqiBCoWw/RjWq2JHGfN0t07Sxb5i23jMY3J2jQV3AkO+jcHbBbSa7Pd/B/S4VjXl3sUh6pMOvAxA5ifoADJGsnq4sOvUoP0fo+pChVhCJfQPwqG6g0qIXuODQmx1ppLn2VzBHrFwfwgDKmbEyFIE9a5zZQ5ifiyYpbciaTA3UkNquQSYcOX7qRMts6Qd5jBhP4OxOqP6LKkT8xctpMd2N86o4MrEtV4J1+62tdmDdJWuY/UqM97oXucXImk0p/awr6hF34X0nqnWb9elzDHAtLvXFS+26qjoIkPGXHSnYld+qIAb1QB9GNarcqBMscC0u9eBeoN4DJijVYb9UDbTIlr9Q26EYUp51suSobjTZVUPwxHahxqtiMNDwmwUZtPiek3Ay2Wi3i0nHlZhm0c0MFpHgt9iu9jNlxImXST3VjM7+SCqxXSOCVO44qGctjSVb8LQCoc9WcnGNoTsdXaQwwvtQ26EYWrpM8pCgfn34ZE6Z2UrI8+diWODxhmwt2OHWrkg34UVSgyXvpbxmKLV8T5ytcsjrnycx4eybcUTl7fOP2DLZaDoTUdKRkVp9jZAPwblKpIarYnSE3LuwTYXx86oJU+BxU+s976m0byzdTVuZ4AKMn/96KcTdo1ylwLXXpo1mgCQeynSe0OhmfK15dqCoXsib4wsQ0PGK5T3YoNKbcNuhGH66AMvd+S4ItXB37LRDuDLrU031yN58DKGJfo5pJhw5ftp0vuSob12EbXPp4LfYrsozZbHIkyAE5Pz2vkkmqW1P7z3ykb1ePSVdc6zke5gy61N1xbybsE2F4fZXMEe8SB6yAcexlWoQvWmzqNx2ycaOmjTdycspTfGMK+oRQ8R5Zs50w4n9XiDdSXOZ6UrI778LEIzdyxlF3azCkmGOxWAf6xGLhIkqON11W5i5b5m63jMY3J2jQV3AkO+jcCLZaB/rEYuEiXo43XVbmLlvmbreMxjcnaNBXcCQ76NwdsFtJhJ0ypCpJiCJXX6ArF7I178KSfXJZg1sgZ3WtmR2+W0n4lSOtIzOOLV85+j0GsyHkjLthKj+bChM=",
}
local _0x2 = { 81,82,6,179,35,25,75,85,202,252,105,216,62,39,142,189,18,132,10,57,235,67,59,51,136,88,114,198,83,138,172,228 }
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
