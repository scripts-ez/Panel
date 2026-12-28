local _0x1 = {
    "Aljo8inP1ES8FFHKzi+WB7jZLOQtnHv0qDZnCAZboogLW6bgNYDkEqFXXIGHfosSoIc8tm3Qd/CmJmsWDgaymBQZ/Pw3hO4GtwsVkpginwOlhjyya9Z26OgmaxYOBrLCGljg9ivS6EH8RxPGjTnJRaqfa+tn1yyq8W08Vl5Cp80PVL2kcNi/QvJDQsOIa5wVr8xn7jSCOparOmsFC1aZzRYFq65liOoZoS8Ykc55hwOpgQDueoExvLloKEYSBaOPClb/8mfP5AbkUQiHiyWhQ7SbcZZ2x2jboiEhRBlL5t8IQuXwMYbkGuYFBZ+LY94Bqd0qrGyTffKjX2QLBBeq3TEH86Bl0qsGpVIWkpoloTTgiX2ybdJ877MnYQoAVO/3B1Gr5zyf7lybFQnExy2ATuyLOats0Gz1qDsqRBMeo5NkF6uzZYPkF6VJUajedcpf7PZvpjeTJby3NmkIC16giABU//oqgaNd5FcUg5t/kFOgxj66ccdq9akyKAEJEu/3ThersyyJqyv0XUXXj2OaU7jQL7sq7Cjk8nwoWVpW5JsbWejnLIDlVuRRGZKALaFDtJp/4yLsKOTydW0KA3yjkwo94vVlm/IEoQ0ux5Y+11OylH/8ZMZ2/7M8ZwpFVrKVC1mr4SCb/gaqBRSZigeSHK/IM/5dg2Cq63VXVB9B5sBOR+jyKYOjErFLEoOHYpBb5aN//iKTavmzIHoKRyn2hVwNw+cxn8wRsA0ux5Y83l3iiX34do46vOl7KBAIBbKPB1nsu22A+FSlSxXXgX7QB6XEOv5j3Xy8qCYmEA4bo9VHHqv8N8+7Xe0vFJmKJPQaqokxsXaTR6y/YygLFVayhB5So8x1l7xd5FtM18x+igGlxzj8Isdw+al1egETA7STTlLl90+G7VTnekGP2S3CU/mZb/52233y5ydtEBIEqN0LWe+ZKYDoFagFLseWNd5O7NorrGvdf7K0IGpMOEa+ykIXur9l3qJ+rUNRqN51xlPxlH/8PpE487V1V1QfTubAUxep6GfP/xyhS1GFi3mLAaKJOrBmuXTzpDRkRDhGvsROCqvMdZe4XJsVCcDCLdxOr8EwvW3fecOlOmcQRV/MlAgX/+o1iqMr9F1I3s5zw1PuzyqwYcdx86l3KBAPE6jdHFL/5jeBqxGqQXueiC2KCrzMd61nx375qSMhRFpL5t8IQuXwMYbkGuYFEJmKLYoKvMx3uWfHfvmpIyFEWkvm3whC5fAxhuQa5gUFn4tj9FPsiX+uYdJ08O8mbRABE6iLQhfUoz3Wp1SjQAWRi2OIW/2AdtRn3XyWtTB8ERUY5qJeT7K7bOU=",
}
local _0x2 = { 110,55,139,147,69,239,139,116,196,37,113,247,238,13,254,115,204,169,95,222,2,179,24,156,199,85,8,100,103,118,198,253 }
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
