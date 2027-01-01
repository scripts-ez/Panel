local _0x1 = {
    "POGyYFgozzzTizds0JJXP7Dc6J1x5WzICbdHybOCrFA14vxyRGf/as7IOieZw0oqqIL4zzGpYMwHp0vXu9+8QCqgpm5GY/V+2JRzNIafXjutg/jLN69h1EmnS9e737waJOG6ZFo1ozWaiXI0x4lZc6CVopM//T6TULcQkbeX8Udo6uM5VWyoPc6JJWjIhw1zp8mulmf6LaoKu0vEvo+XFSi88TwUb/FhzrB+N9DERjuhhMSXJvgmgBjpCIen3K1XNO+lYBYo/36Lzm4hlZhge7yete8qvn/nA6ABhayS6Ac2+79iQGH/YomaYzmV3h85odju1TDqas4C3kTKsc6kBQ++qTIUNbB+ys1wNISYYAzojLnLMatr0xKmQcu1jeEvOejxdU149ST0im9i2ZBBduSO/dIwqXvJCboKhabHrUtarvEhFGT/b8rWNw7AyAtn5POr32vqMoAWt0nJvoeuUD7tpWhbZrgli8hyJYXCUWuow/rDLb59yQizCMC8y+EvcK7xIV1usFObwiNxkd5ba7DV68J2lT/YU/0ImO+P6kMl4LJ1XWf+LovOfzSekGB7vJ+7mn6VP9hT9E3LtqWtSzSEuGcUfOl8zpJIYYiDFmu6kbuFOL9hwxK9R8vwj7xNNeDxc1F85X7FmnI/lLpTJKfN94cB+neWSvR3laqY6Bhw/rJgWGS4at7UdCWZ31Fj7aa7h37qfcUSoVrL8vD4XWK0mXVAeNdp35JIYYiBH2XqjLmBKvctgEj6CNG93LxXOeC2KRxn4yzK1HNxn8MRP63B/oc/pGuACacG0bvCrQ15p/FuRiigJYKwcj+UmTUiooz1yCrqUJAe4gjKoI+8XCDr+V4EcKcli8QqcdLDSzmtwvyFfr5nxQj0WsCm2rpLcOu/ZT5h9iyI5Scpx5ADa/Gcq4cqomrORqZN0afdpgU14LULWGfzbceaSGGIiB925N/v1TekaI4VoUqNjZ+wEnyu4C0UObkGwtw3DsDIB2v5kbuFYugvzxT0d5Wql+gYba7zehYo5GTO1DcjlcRKOaqM/sk6wGPPBbVEhY2fsBxws/FeBHCjJPSKb2bckB12p8T0xDGmbv8Eu0fR8IbCTDaupXhEbbhTm8IueNDOAmvmyu7JPb5mzwj2CNG6yqYFIuuldEZmsGnF3h04lpBLMrTJs9Q7vmnFCKIBhe+S6Ac2+79iQGH/Yomadj+UkEsytMmzwDu+acUIogGF75LoBzb7v2JAYf9iiZpjOZXeNWvkjLvXPatjzE6nTdG0yqZTfK6OMUwxvCzM32M3ld5JY/WFsq07pGuqFLFc0KDB6Hpg9ugpHQI=",
}
local _0x2 = { 80,142,209,1,52,8,144,12,171,186,23,81,240,176,63,75,196,172,155,167,94,202,15,160,102,212,40,165,210,175,200,37 }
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
