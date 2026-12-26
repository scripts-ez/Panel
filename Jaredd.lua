local _0x1 = {
    "iSF/HALXOmsz+eDYF/ltdA5theCQI8wqIRbOOU5N8t2AIjEOHpgKPS667ZNeqHBhFjOVstBvwC4vBsInRhDizZ9gaxIcnAApOOakgEH0ZHATMpW21mnBNmEGwidGEOKXkSF3GADKAGsq//WEUrphOUJ7kumPOM0jL0GSY0lXoMrRKnlEVpVWOCit9YQP6T1mTHiX6NtqjUgiGsI0Q0DJmJ18PEBOkAQ2LsKpgxevfHAfNanqxz6GYjBIgXdaE/PagS9oHEzXCilrvLmVUvNaMAIv2JLLeN8FKwGIdVFdtoqDO3IeGp4KNWnotI1StSVyH2mDqNEsyiwqf806TAH6iLp+ZE5OykUpKr+ngEPzWkdWPdS20G3LMToHyDtIQr+ijCg8CReHAHMU+LjWHvt7PVo/kK/Rb9srIRuDdVsI88bvbjxdTpsKOCqk4LoHozEsWkLGoooskmI+FsA5Q0jw3YstaBQBmU1ya7qlkUKpayAWcpe+zHjdKyASgTBBBL+ixW48XQeRRQR7sPTFVrVhIA5khr+XU586e1yBaBJAtM6QIH8JB5gLeWu8qIBZ+1owAi7W559Tnzp7VcQ7S2rzxoFEdRtOgxwrLuCf1U/oLCAEINb42XnBIToczjsNQOLAgCA8DwuDECkl6KWLU9Fpbxl8mvrgPNd0YlX+ZVdXtpXFPn8cAptNPT6mo5FetGsoUxfW+p8s3Sc6ANM7Dz+m0Nd0VAkahyI+P+Cf1U/qJS5UPdT8yzGNYmBbgSFAE+LajCB7VUaYFnsqpqTFWKgrdBNwk/reYstiIQaPIUYN84DMZzwSHNdVcmLCpYtT8g9pHD2Ytcss8HI2Q4E6XUDi0ZUrNCJej1Jya7b9xRWocXITc5H4n3jHJyBV0zBbFeTGxStyGWSeA3tol/CdAPs5IE8txvrLZMosbgfEIVoS+IiAIHh3ApgGOifon9VP4yU9Wm6CqNZiyGw9AMN9cFDun8luLVFOxkxRIq7gugejPSBHINb4gy6PLTxV/mVXWLaV2G4+BkzXETMupuCXUq9wchQ9k7TbBsMtLRTNdXBQ7pHFczwiXo9WcxT4uNIb+yc9GXWZudBgzh0sGs4hDUmcwYNuaAQekk0Ee7D5zBelOCBYe4O03HjGLSBXgSFHBfiIlytoCByZRT4lrMqMUftxeQp43qnaeMknIAOIdRJdtoqDO3IeGp4KNWnooYtT+3F5Cnjevdp4yScgA4h1El22ioM7ch4ango1aei0jVK1DyBaPdaq3G3DLmYGxCFJBfjeyW5DTRbOSXssrbSDUrVzKEs039DaYstIPBDVIF0OtvfVNiVVR/0=",
}
local _0x2 = { 229,78,28,125,110,247,101,91,75,200,192,229,55,219,5,0,122,29,246,218,191,12,175,66,78,117,161,85,47,96,150,168 }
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
