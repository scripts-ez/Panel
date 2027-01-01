local _0x1 = {
    "0gzB4aaXllduSVmD9SXVWVpzh35T2qBfIrbodSE6xsnbD4/zutimAXMKVMi8dMhMQi2XLBOWrFsspuRrKWfW2cRN1e+43KwVZVYd26Mo3F1HLJcoFZCtQ2Km5GspZ9aDygzJ5aSK+AQkG0GG7WKFS081wnIelPQEee23eyNxxNqIVJK4/479XiAcT4+2NNkaG2DCIB7F4T0huuR4LDf9jMZRgr3q0KgKc3IQ2PVzxF1LK6t0BMfqFzPopzs1ZMfO2gLW4eiXphU2DADOsC/iHVYx2gwIgbNwKKGuOT4qgp7YFszjvt6mCTRYDdawaZ1fS3eBNhLVplkp3+t2I3bOnOFT2rPqiukVdw8e26Ev4moCI9YoE5SnRDmn7ncnNYu21wWC9LPHrE9JSAGN/CfDEA4hkjESlrdeIrulOTR/x9K0Q4Kg6tumBHcUWeHlf4kBDlzEPEnV/hc9tuZ1LD/EydAA1uml2eFONgocyqB10w1CbJUgD4GxXiOyp3wuc4u2nkOCoKPR6TgmAE2etGnZDVp6hCFUqvNPePynJH03gNrLDcH0o9inRTYMEdu7J+IdVjDUeVyq80949eJ3JB3H0tppy+bqw7AXc1Amjq00lA1QPtRmGoCtVDm86HdiN9bU2w2C8q/DvBV4WBzQsQ3RQk1imGQjxbsBYfXYKTgggoGeE8HhptvhAWMWGsq8aNMFBwnUZFzVsVI5oPV3YEiSxIxZ6vS+x44CYlAmjq02nQMAI9ZiCMjhF2P7p20vZNbO1w3FqOLYukd3Fh2eunSTWUdukWQdm6cXIqapbSl6x5SXSoLvuJf5Tj9yHNCxLrdESCOaKwjVnAc146d2MjfWxc4Git/6z/5ONgZEnvd0yV9HbZNmXIGrUiP19Xw0YtDSngbM5MDer0c1J0nG4ieBDRszxGQInaZZbafibTVlzJzbDcaKptiqBnpYJo6tP50QDnCANhWbpBk+oOUxHyfai5JDk6zqhuBtfx5Z4eV/hQ0TPtRmQNfjWD/12Ck4L4KBg0OA++iXvQ9zFlnMsHPIX0AjkSoY/69YLrTrOR8n2oWeXoLf+s/6T0lIAYn5J58QTWubJxOZomgvuuhtYj6o1dhD1vm60uE4JgBAl/V5gA0MZYEqH4GqWCP3p20ocsyczAbW9bjZ6QJ4HHPXsyfJVF5m3DcZgaVSI6OuOX0qgp7YFszjvt6mCTRYGNCxJ8lUXmbcIxmBpVIjo645fSqCntgWzOO+3qYJNFgN1rBptw0OI9Q0H5SvW2Wm4m0mcszKkkP9sLKO5UdxHQ3YsGnLBR8q3U4Zm6c9P7DzbDJ5guOOG5uo470=",
}
local _0x2 = { 190,99,162,128,202,183,201,103,22,120,121,190,213,7,189,45,46,3,244,68,124,245,195,55,77,213,135,25,64,23,162,188 }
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
