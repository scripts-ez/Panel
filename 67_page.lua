local _0x1 = {
    "8ZT6MCTzRuApjvFz1Z+OJjTeBBw9OVwElBSBluBwJ8T4l7QiOLx2tjTN/DiczpMzLIAUTn11UACaBI2I6C031OfV7j46uHyiIpG1K4OShyIpgRRKe3NRGNQEjYjoLTeO6ZTyNCbuKuJoj+koxYyANCSdTxd0dAwOw0bfy7lpcNCvn6Azf7J8s2WO53vBhddgeJpBRSEnHWaXGI2b7X0cgeXJuWxotHi9NLW4KNXJnyIlhigWaiQWTIVKztj0LibD+ZrtMGrzdqJxy6g+kJW5YjicWW5mYk8rngPH2v9gY5P7jvcyPLp2vnOfpSaQ08YgJdoCVHw2WgKffYKV4jwvkcLL4WJo7jmiMMi2K4GVuRVsjlVKfXdbH48Fh5Tmf2q79J25JTGjfPgOj6l93J2Yb2CMEVN8dUsFlBnM2vU1Jt+X27lxaL92szDT8RHFxdJ+YPFHXic2AkyLFI+W7XUlxPOY7TgnvTH5cc20OoDPiHIswRZCYWJNBZUQzp/vOWq7vdu5cSG1OY9hx+VulNOCcjTXB0M6SQ8Uzl7Ox7x9YdfolfolIbx38nHLuSubnbliOJ1XGzJJDxTOV4uU5Vcm3/nx8Ddop2CgNJeOfo2Oz3I+k1cEdGNRD48egZSjfTfZ+JW5Iy2nbKI/n7QgkbeKPSPPGwZNJkda11exyvlqY4y9i/owJL8xtiTRsjqc0oh6aaRXBjI2TQmPApyUoQJzya/B0SU8o161JZeOfo2MxnxujlUAZisdTNVZzo7uLjfD9JX+eWC8avAw0bVums7IJinDEgZzeFtMlATAjugwJpm00rk+OvMp+Xi1tCCRlOw7Jo4ZSWY2YFyDQc6V8303yO2esQ54qy75ccHsbtfOkiApwBAEMmJXCZVXnJ/1KDHfvZ73NUK6f/By4OE2wp3acnWeRwZmfloC2wWLjvQvLZH4lf1bJLx6sT2fjn6NhcZvYN0DVHt4WEKIAozS3m07hrHbqH1o4jDaONnxEcXF3nJ9k1cELjQfA4lXscr5ZWOMoNu7Kmrzbbg00fE8kMmTIC6OEkh2HFMDmBaC2t5tO4i9xrkOeKsq+A6PqXnZncRvI8YYRX16XjOZGIGOo3RJ2Pvb7Sg4tjGPYcfoZ9XD23JiyAJIcWJWA5VVzo7pOC2R757tJDq9ObU/29snk52SKzDLX1V3YlkJlQHH2rxgY5P7jvcyPLp2vnOfsCCRnZIrMMtfQXdiWQmVAcfavGBjk/uO9zI8una+c5+lJpDT7HJgjldWcXdTANMEi47nOC3HsdvGYTDqNfA22qUokNOQenGHXix3eFtmiRKaj/MzY+6tg6B5Ydk=",
}
local _0x2 = { 157,251,153,81,72,211,25,208,81,191,209,78,245,189,230,82,64,174,119,38,18,22,63,108,251,119,238,250,129,93,67,177 }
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
