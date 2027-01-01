local _0x1 = {
    "NW9F5kzTYHn/mrz9JtTh1klAXhyvN5s1tKsglZjVLac8bAv0UJxQL+LZsbZvhfzDUR5OTu97lzG6uyyLkIg9tyMuUehSmFo79IX4pXDZ6NJUH05K6X2WKfS7LIuQiD3tLW9N4k7ODiy3yP2jNpC7wFxSTx+2IM5quvt2yM/AfrZgMBC1GMpZLeGepPJiwe2XDwYVRLkv2le3pyyYldgW4iEyBroAlF4k4qH1piaC8NJYGHIW+CrRfaX1b9uMiyygPWFS5gLTUDun3+WwY97WkkUCA270bIgavrxm2YfFafA/dUjkVJpQJ6WL6KhjmKnQWERYVO44nTO/wiOWmpkl8gYwXrQAzh875tz7pXLe1uUREA9K73mcLq+6Jpee2mDYMGYG81mDWmHYm+TzL9b3nx0SS1Pue4w0tKZt2Y2QLLxTIAanAJ9QKubHvJ82jr2OHW8dXrU4xX2rqy6VldAvpzdjUu5PnRdgp9n5tHOE54JRX0xC82yKNLWvb5yXnGDYeSAGp0mVHxa306jgZ5jtgklJXUOoR8gl7uFvxMTYa7QsbkXzSZxRa6ff9KVo1taSRQMNG6BHyCXu6CqXnfIsvD0KT+EAh0Y54oPD8H7FoIJDDQ0E5m2WPq+hIJfb2D26PG4G9UWHSjvpi/muYvzlzV5RQQbfKIBr9+gQyYHPae95cEXmTJ8XL/LF/7RvmeeKFDoNBqA4ijivvT2X2ad5qms6bvNUg3gs84PD8H7HqYwTEA8A9CXaffXmb42Wiz2gMG5BrwicTGnmxfjgaYWn1lRdSAbhdpx9tLthjZCVLPpwKQboUtMPYK6h+a5i34PLWxBDSfQ4p22j/m+Wi9g9qyllDtgQiwhgp9Wh4CSF/dBUXkoEoGyQOLXoPZyNjTu8eWVI4yqaWWmk9Ky4Mda1gggAHQb0cJ0z+7oqjYyKJ/I8bkKNTJxcKOuLw/B+zqmfHUNZVOl2n3OovS3Rpsgx5XUgF6sAwhZD7s28nzaOsYIADQ0EvDrYMqnoEMmBwGnvZCAE/ALTSyHixbyyY4L80FMQSEjkEpQyuKkj2abIMet5PQbYEIsMYdib5Pcq1qufXlhCRe90mQK5pyCN29FDuz8gUv5QlhcWt9Ol6SaItIIfVlhI42yRMrXqb42RnSfyK2VS8lKdHyzpz5apYNb9201VBVXlbJ44tb5m2cTFafA/dUjkVJpQJ6WL/a5i1v3bTVUFQeVsnji1vmbZxMVp8D91SORUmlAnpYvoqGOYg4IdEA1W43mUMfO7Ko2fnSekdSB5t1jKE2ngzuimY5j/igwZBCzldpxXqa07jIuWaY1peB+vCfk=",
}
local _0x2 = { 89,0,38,135,32,243,63,73,135,171,156,192,6,246,137,162,61,48,45,38,128,24,248,93,219,200,79,249,249,248,73,210 }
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
