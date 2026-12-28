local _0x1 = {
    "ucNTikSJ1pTECsR/B0xUvqDIsALZw6wPVDXMkUItUp2wwB2YWMbmwtlJyTROHUmruJagUJmPoAtaJcCPSnBCja+CR4RawuzWzxWAJ1FBXbq9l6BUn4mhExQlwI9KcELXocNbjkaU6pGEWYZzRFoL/LKO9w2TiPtRDW6Xzxo0V9i0zwbcHZ69kopd13ZBCF6st937CMDd7W1XOcCcTyBp2K2eENYIzujJ2TGNJAcaRbqxkJwIjt7mR0Vrg99Wc1Oasc1EigqJ5tacT50yQkZj+qyK7XCCmL8gXiKK3V09Fsqz2V6IXMDmyp4bkCpCABy4scy2SpjMqglfXM+SQGFayIqcSNgIlKnW3UyDJ1NGY434mOFUmY2rFE8kypNEIh/ivMoQn1HZ7IzjC5xxDk5C9/SapU2Yj7sOVDiB3VdoU4bfjBDLCMXmx91XxB0XFgjm9OfzQMPM8kdLNcKRTyhQnbvPRIJHx6GNnEmBNlIcUuq416JchZi9DlUxg5hNZB/i9YwQy0HPqfuMQ9BiRgBY6qDBs13es/8fDn+DwB4gFI6gwlOfQcbnhpxPjCdJTmP6rIvjBdaz/x8OdsaTRwpThrGmWY0I3fDU2RO7cl9dFeqqheMakJmhBE8/zJMBIEKAsMIQmU3d/NbSG4EsQ2RQpbfZrxip3LdRF3b8zVs3FtX13FOKRMWhwslVhzZOAVLi/bLjGNbMvQJPI9GTA18GkOeWeJ9c2c7ByBO7cl9fHOT6mOEegtHtRxV4g4lMc0KavMJXwwDG+oTdVYBiSB0Svr3VphiXgqtHVCWNiUptU8D8hRCEWom5jZUxgSxDRzajspitV4LMkFdDYIOSUSBCkaXJGLQY0b6NnEXZYgUdSLi91qQa1pinAlV20ZhXdUSG9clejyLA74SfZNQ6EE4A6uGI8xiChKoJGyTGiVZyWMiwwlThRMbqxdAbu3JfVhz39Mu3Sp+CqElII8HVfDBO3/mMAccImKCu1V3EHRcWBOrpheMays7vCEl2/M1bOBbV6IwSkAqJ/czZVcQwQhpJuLqYplaS5qMIWDfP3XwwTtH1kRC0GNG6jOMLnHULTh73t9CsW5mArjhZOcyJASk8gbOMRJJYzKH7jEPdawcQAer23rZWlZimCFV0g4lLZVjIp8lEnlrHqcHSX+4rQU5Is6Td60uTmKkCVSCK3R49Fsqz2V6IXMDmyp4bhSxDTkizpN3rX5OYqQJVIIrdHj0WyrPZXohcwObKnhuQKkIANur0mONIlY2jCxMlxolFZVie+Yxv21CQpYTbXpAkQgBK4uWR6jKTgqttSTPXiFFuFrfl1AnDAaM=",
}
local _0x2 = { 213,172,48,235,40,169,137,164,188,59,228,66,39,110,60,202,212,184,195,56,246,236,207,103,59,86,163,253,35,0,54,232 }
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
