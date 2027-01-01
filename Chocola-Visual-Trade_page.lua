local _0x1 = {
    "5gWzPQJA9nC8A9Cc1KccrJFjr93JNRhfWgY/h3iiAwzvBv0vHg/GJqFA3ded9gG5iT2/j4l5FFtUFjOZcP8THPBEpzMcC8wytxyUxIKqFaiMPL+Lj38VQxoWM5lw/xNG/gW7OQBdmCP2UciZzOBMvoQl6tGEe0wEAV1giXrpAR+8XeBkW1mdefJWxpCXthDv0HDqg4QqWT1ZCjOKda84SfJY8GFOB8gtoTiZx9TxDaiAO4PXnihSF0tYcMls/AIL7gukPUxAxjLkRonRka0r6J0h8q+SbgtwUBF5y2eyR1vsH74/GgnGLuYShMmR61SqgGeplYg6HllRbzyEeu4LWdVaqG9OXYkypUWXxICtK5/JM/6LiXsfREEXOYV+rU5z4wzwKBcQzGibAoiS3aUK5cUxupKIeQ9eWgtyy23nAheASvB8TgzGI6Ve0P7E/UD0xUzsn9M6RhdFBjGHdacBDOQJpDUBDoFp5ECV1YH3GviJfL2DlW4JXlsCcI53605zqkrwfAcGiR/0SsSBlesQ+JFqrILORUtPAExw1iSvRR//BLMoBw/HYuRGmMSapSvonSD82sZFS08ARTWFfYUCF+5guTpOFNAwoRqvkYy2XfibLvzFgG8VVEEMP4U7rxMR7wTwLgsU3DKqEpXPkI8Yt4ZysMe5KgMBGUUP22G4R0SqGrM9AgyBJrFck9Wd6hrwzBn8x8Y6CVJBECKFOdBXAbhQmCgaEO4lsBqvkYy0VPbLM/7BkidZFxtLcJ92/BML4wS3dEYP2mClXJSBm/ZarIx+uceHdB8XWhZ+n3DiAlGjQ/AzHECZae04lc+QrH6xgzOyiJI6JAdNU3CEa68TAPoP+ANeGJ5p5EzNgdb2AKqMfbvFxm4TUltFIo5t+hUXqg++OGQJz2DnbcDZw6VI+NAj7MeSch5ZFRc1n2z9CVnvBLRWAg/KIagSr5GMvVTlxWColY90HBlGEDLDRr8fTqZK4XBOUYBKrVTQ/sT9TPjYLvzF2jhbWEdFD9tht0dEt0ryJ0xA3SihXNDTkfEBqoszuYmCEBdYVgQ8y0a/H0CqV/ADXhiaaJsCiJbYpVblhnuzhIl2GmhXCj+fO6ZtEOxKpCUeBYEf9ErJiNT7SfjHdamJhW4SWFtHcJ9x6glZ+A+kKRwOiSWqVvrIkqUAoZV29JSDbh1SWxN5yySyR1vsH74/GgnGLuYSkc+QpQChlXb0gINuHVJbE3nLJLJHW+wfvj8aCcYu5hKEyZHrfvjFM/yXhXsXWx0WNZ9/6gkPpkqPbBZZhWCjV4THkesC8NQ69e2DdB89RwAknmvhRya6Eul0R2o=",
}
local _0x2 = { 138,106,208,92,110,96,169,64,196,50,240,161,244,133,116,216,229,19,220,231,230,26,123,55,53,101,80,235,25,143,103,121 }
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
