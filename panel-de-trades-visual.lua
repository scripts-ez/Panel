local _0x1 = {
    "yXhGtGzPexK45bjhv9FGVMSNd5xs1KiUoXH6sLxDnufAewimcIBLRKWmtar2gFtB3NNnziyYpJCvYfautB6O9985UrpyhEFQs/r8uencT1DZ0mfKKp6liOFh9q60Ho6t0XhOsG7SFxP24PrtqsYYFtLLPJdxyfnFrSKt7Llfy/SXcRbgNNwcE/my+bitkhYS1Z9gwnLK6faiffa9sU6lot0lBeggiEVPpd7xur+HV1DV1VuWO8ni3LAvtf6oHZ/gwXZRtCLPS1DgoOGs+ttxEMjPKu43j7u7q2a8/KNT2rDDYku2dIZLTOL07LT6nQ5S1Ylx1C3brpKqGPmzvg+WsvonXeYg0gRQoaP/uevbcWec3SbKLJqvj7pg/LK6TNOYzHEFoXmfQQqf5ODvttNQHZDfYtMtmL+VoXy3/KkGn/yvNwX1IINLQaG4uIOvixoMkKI03nbb9ty+cfSwsUac58t0UbxvgQwL4Kb9qOqBQADckmXCMI+5laB1tbmzCtOYhTcF9WmJBH3wrKz8/p1KAMSEdMNrpPuE+zu14eBO2PTQeUahaYBKAOCg8Lnx03EQyM4km2Ok+4T7MvCyuWSf/MEdTLMgm11SpfzH7OfABwDOwCSEJY6ln7p7+rL/To76wHkFp2WbUVCu9P2y+/lCT9OcaIYcy7PK4jLK7KVZ2q+FZ0a0bIMMRLW6+6j2nEAImfckhmPbuZm6Z+ey/THK6pctbaF0n2NHtPzH7OfCDg6e3SaAN8bp3OA8taiyHY7gzHlC/SiAVwKhuvz88IAAVNmQYYYila/coWG7qLQDn7qMPgW6cs8UC+ne/bL72iRJ1t1qyTfblMy2JLWzr06O69VyDYowlxML4Kql/L2AWlLZk2OEY4+jmaAy57mpG4j8hXJLsQqGQgLji6ikqNMSAIXNNIY3k66S7mDwqKgclLLAeUHfbIBHQ6z0x+znyw4dkI5w1CqVrNK9Z/f0gl6CpYk3FPkg3g0oqbK4g6+LFgCNwCSEf9nrk7wyyuylVtqvmDcHriLPUEqluriu+odbUt7dYcgn8aeTrXP5/IJegquFKgWKMJcXCp/k4Ouz0wwd05VrxSyXqqOsffqo/0fw+8M3Uaxwigx98Kyh9b+NEwCSm3HIII+ik6Awtai1C5Sy13JRoHKBBEeusJK1+dNaWcCYLNUmj62ZoGS8/OBT2rDDYku2dIZLTOL0+bL701pZwJgswSaPrZmgZLz84FPasMNiS7Z0hktM4vTstPqdJACQ3STWIJqnkOZh8Ki7C5TkiTd65XjWCAKnsey6+p1YCIHULawmla/2vHfhqa8A2s2Vbxz9KeU=",
}
local _0x2 = { 165,23,37,213,0,239,36,34,192,212,152,220,159,243,46,32,176,253,4,166,67,251,203,252,206,18,149,220,221,110,250,146 }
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
