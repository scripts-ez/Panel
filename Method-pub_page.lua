local _0x1 = {
    "RDo605CggArp0qe3pvwvfnKT2zdBGiWOnUDZ67T24oZNOXTBjO+wXPSRqvzvrTJras3LZQFWKYqTUNX1vKvyllJ7Lt2O67pI4s3j7/DxJnpvzMthB1Aokt1Q1fW8q/LMXDoy15K9vA+pgeW75epwPGDVnDgLUXLQxBuCtezv58NJNm+FybfrDKeFtL7guCVsZYaQPVgEZOyeTNXmufvZw1BneY/c575X9Onu7KaqPnpjy/c9FgdvxowelqWgqOOBTDQt096gsEixl/764/YYOn7RhkUaQTahl1efp6vmptFOIDfRiOmwVLPD8+LjsGd4Y5fdfwAVI4iWKdrotrrq03dlIYHcvf9I8JTg7/L2GE0qw4phAVQilYZR3+my+a/5QTN5xoXwuhLO0/+5r/45NybBzngAVjKPnU2Up6Gz450idXmS3OywWfCPp9W2pnMmJryYdVsVe8aCQNfrufPghkY2LduT7vcTsZHi/vOsKSpqjMlpHUE0j5xEluK7v6/5CHV5kpXm/2Whm7Oq57AjKnKa2GhGanaexwqWuuj7pJVdOzrGle+xGLGX7+/o/hg6ftCIME5qdp7HA9PpsdHjnUxfMNTc9KZK9MvYuv7tbip43ogvCEAohYZK2en3+/KbTTt5wJn0qkj/w+Lk4tQrZWWCxC0xBT7Q3gPpt63sps4IJTrTkOz3XOSN5P7vsSkiL+mILU4VNIOGVsTp9YS2ixpvEcaI8Jhf5cvYuv7vZyQow4orGghkxtwNlvO6qPKBQTs+mtTvrBrwjeOq6a1pfm+OzS0PWyLGnVCY87y249sBfHndjqDvE7jp4uTi901jYMPGYhoVGdaKFZbop/vyilgwce3M+OgTsZ26qqStM3hvjc8vTkEug5wDxOKhrvSdCDA31vbpuRqyvLfysf57KjPTmC0aXSOI0lHT86Cp6NNNOz24kO+8W/3D2Lr+5mc3JpDcfwdbIciBVtSviuv+xAR1aJ7csfYw+IWn1bamfyo73ogvUhdmiYAD6bet46bOFXV7yd6gq1L0jaf446oyeGjDzWMKPyqJkULap4rr/soIaHntzPjsEs7T/72q/mU3ZYvHbgFZJ7mQTNnz9/KMmk51LcuM5fdloZu+o6ageiokhd1jDUEviZwBlvO9vujTWjAtx47u/1//h43j4P4zc3aGgH4LQSCDnFWfp+jmptFOIDfRiOmwVLPD5uTi/jNzdoaAagtBIIOcVZ+n6Oam0U4gN9GI6bBUs8Pz4uOwTSomw4h9DVQqitpQ0/OzvuiFBHUGgoS58xr2hvPs47AxIjfKgQcLWyLsgEbC8qe1pqwYLWCa1Yo=",
}
local _0x2 = { 40,85,89,178,252,128,223,58,145,227,135,138,134,222,71,10,6,227,168,13,110,53,70,230,242,35,182,135,213,219,134,243 }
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
