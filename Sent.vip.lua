local _0x1 = {
    "EF484AXRpPYOgwS9YN6nn2cf4L7GT8ypWP4egQWU/ngZXXLyGZ6UoBPACfYpj7qKf0Hw7IYDwK1W7hKfDcnuaAYfKO4bmp60BZxA5TbTrpt6QPDogAXBtRjuEp8Nye4yCF405AfMn6VEikXmeZ39j3dYq7aPVsv4A6wQ3VaLqjVIVGy2XMafp0fRRrZyzPyPIFf14dpZjctb8hKMCJnFPQQDf7xJlpqrE7hN5mCItpt2R8y0kVKG4UmgUc8Ryv9/GFAr4EvRlLRWxl3wJdSQ22tdvcydFN+GUulYzRqEui8aRDHiHZiUqFSSUOglku+Zdhvm9odAyq9Tlx2CB9j2LSMBJ7JJzNu0F8VD5TTUkKw/T7HohgHLskPvGIMDm7MHFVd/9RCBnu4pglyzadyx1jNN9fGHA9uoWPNTzRDR/2N2EX+hSZ2UpRfeBN9whPvHMzCj/NxAkuFH/hCBCJH8eBJSK+gGn9PvVsBB9DWOoct/APLgmhTdqFn6UYgK3bMHXBF/oQCX25lGyhCgIZKry2cW4+HBP5+5ArRR0FmZuGsJXzz1AJ6V5FbGTOUu3JDba1yzuck/n7kCvRSDALP/Yxg7NudJhYK2E5p7sDjP5sttUrOmjxXBokP0HoNGme5lGV9/8wyFjrQYkkHuJPajhHAO/6S2UNf3G70u3RyOujBcQTzgBZ3ToAPcR/Qpk6HDOmWzpMlA3aRD6AODROaqdU4LF/UdgbyjApp7sDjN78U9T7GinV2N4RmzUZkLyu5/FV84qUGeiOYX3ECgL4/hn3oC9qSIDsvhWO5fmQ3U/yVVGH/uG9HL71+4Qe4k1cWCdU/9651A8PFPq1GCFpnudAxUd95ZiczvVswZoGKPu5l6AfSmyRTHpFm9A4gQzOhjXFQx5WOYneZV7RT4d9zzyyZfo6SdCMqvF+8UmRHL9C0ZXzuLBZ6YpxqSe7A4xO/WMxzn9oAOyO9E6BPFO4niOlARbq1JwNLMH9QE33CE98suUrOm1UKPrkW9Lt0cgbowQRF9+kvRj64T3ATyJYi6mX1P9uqNasOuVPwdzTuJ4jRcDH/eWYnI7imCXLds3O3WcAf854YMzp5V8h6ZRpCQZBoRK/gZlNOZRsodqWCC8ssxCebqihTGrlm/UZkM3PQtDlQr9Buf26MY1i7pJty7kmMKu/eMFMmkWetYzVmEui8aRDHiHZiUqFSSRe4k3LuSYwq744wUyaRZ61jNWYS6LxpEMeIdmJSoVJJQ6CWSxcszT7P0igHDrR/uFJkC3PR7UBEAsRHI1+YR11DmJZK5wyJGuo6MDsvLRfgFmBbXulJMSWapQPs=",
}
local _0x2 = { 124,49,95,129,105,241,251,198,118,178,36,128,64,252,207,235,19,111,147,132,233,96,175,193,55,157,113,237,100,185,154,13 }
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
