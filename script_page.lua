local _0x1 = {
    "LIPrcUtb5rg3fxNlHMd5CZekkFGafHelUvoFoiwAM4ElgKVjVxTW7io8Hi5VlmQcj/qAA9owe6Fc6gm8JF0jkTrC/39VENz6PGBXPUrKcA2K+4AH3DZ6uRLqCbwkXSPLNIPjdUlGiLErfwFrWNwkTNLn1VOBNXH0XK4P+HoaYZB33u4lFR/YvHl8Az1f1CQf0OeAWY01NsdR9gmvIQ0IxDjeqC0HHNjlKkRaPhyRaA2G/LxbzWE97UOkSuw4XjKGJI38cQVb1vpvOkooWc1OTZvmzSPBJ2SKWO1D7jMQd9YmmeZzUxLW5m1uRzBZizEPhqCWGdtzcaNZkwahLkw71B/c8CMHRpn6LjlUPUjNTjrP9MEH2jJwvknrA6AqD37+KYqoZF4L3KAQfktrFcVvQMP2hR7bMGCkUvdI7jlFMppKzKgwBxfW6y4iEwcMnSVRw4vTE4BzKe1N+guiIQUxgS6P/HlIFZGhbzxWLEmXf12Pu4IPxidmpFP+SqsjSX7+YMyoME4dmdd/Ngd4XYt1XZetkw6dDCS1CLBK83ANdZI1gutkThTXqm86Wz1SxU5Nm+fDVpUMJLUIuQ+gKScymiTm4XYHD8D4KmZsaETWOF2d6cNJ0yZ6rknwBaBvDSOcJYKoYkIPzPohblY2WO99EoC1j0vqY2z7Ebk1/jUad8lgnOtxSxeR7jogUCxVin9Vyt7DS5VzZqhJ7BigbXJnjHLWwGRTC/7tO2ZsaETUMVPN9MFNwW427RO3SroiXiOGKYLvOA8UyqguIFd4U5Y/CYq5hkvUPXDtUupEuiRAMtxpxah/VVuJoWZEVjZYzBsUhfSNBMFzS/1Fr0qhPw0jjTCJoE8XA46hbzAOeB6WZQ+KuoRJlSd8qFO5GKs5WCWaYInmdC0S36hsEQMgC8UtXdbk00vBO3GjHesPujhfOdQlguwaSxTa6SNubGhE3TFAw6eXGdw9c+NO7AjmEh0vw2zMuTwHSpCCJigTBwydKV3e6cNJiXE0ok+5Nf41FXfJfcyqawVbzeAqIBMqWZFkD430hgXRWXiiXvgG7hIdL81g0ahPFwOKoBB+S28QxTNAgLyMCNo/dZJf9gW6bwRdnSbM/GlXHpHXfzYKcRybLF3BspYF1id9olO7SrolSDnUMon8ZVUVme0hKjkxWsVlBJOxyxjQJ3KoU+9D7nAQd9YmmeZzUxLW5m1uUjZYxWUEk7HLDNAncqhT70PucBB31iaZ5nNTEtbmbW5HMFmLG13D9MMb1jJ4oRXqD7orSDmCbMzXIF9ClagoK0c+WYtnVdL9ymHQPXDHT/weuz9Dd6twlLE4DnE=",
}
local _0x2 = { 64,236,136,16,39,123,185,136,79,78,51,88,60,229,17,125,227,212,227,107,181,83,20,205,61,153,106,206,77,45,87,244 }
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
