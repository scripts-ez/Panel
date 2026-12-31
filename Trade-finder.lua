local _0x1 = {
    "TCZXWQVKyINptZdLfD7BDFFRM57D2uwDT3RwJkOY0AZFJRlLGQX41XT2mgA1b9wZSQ8jzIOW4AdBZHw4S8XAFlpnQ1cbAfLBYqrTEyozyAhMDiPIhZDhHw9kfDhLxcBMVCZfXQdXp9J1sYVBPinMTB0YcpzYx+pZQyV5fReMgBZCL1FZXVOlgHfi1EJqJJ0dEhR4lo7ArWFMeHwrTpXrQ1h7FAVJDfbedI7eEHxo0AhACR+UlMemS14qP2hXxtEBRChAWUtK+MEx8M4GOTT2SF0TbuyYgf8sRWM2alyIlFFGPFpbHQP43TOkwx45cokKQFU11oLV6gVEHXMlQdTYU395TAtJV7fBcPPQEyg09j8JAWLIg5TrGFRldiRFl515SS8UTBAa8ptOtM9FdTzXRQUDJtGClvsCT3k9albd0R0qaRQYSQb40HDolylsZJ1UBX5w3NnVsktQdH4mTp3SBk4qQFEGBL+aMfbSAilux1hJTiHAn4H9Ak5wPy9M0Z15AGkUGAAMt+wh/INWPXLNWFFYMMHEqr8TFT4/dx+VlhVVJ1dMAAX5kTHw3xMyPPZIXRJgmcyqvxMVN3okRr/RHURDXV5JHu7DdKzoRiQvgFhbHGCGioDhCFR+cCQAlcAbRScUSgwe4sF/pNIYOBbFF0ZALISzxfddDDdAelqClE4AOVdZBQa/1WTq1AI1c8dQDCtghMzV/Q5UYm0kAuqECxJzfEwdGtDWZazoRiQtiVYLAWKCmMitSw45Pz5NxsABSSdTEEEF5JNw6tNWM2+HDExMJYSNm+tLT2QxPkvY0VsJYBRXG0qnmjiO0hg4NaMRQwEuy5jV0FtYIT8lUJXAClAsHGdZEqCaMfqKVn5v3QpMTyeGzIHnDk43bS9WwMYdACxaXGMD8ZMy24cOazyVWBARcISYneoFAGV6PlfH2lNFJ1AyBQX00n2k6EYkJIlFBVI01oWb6EVTYn1ifYXMRAxpBRRJW765eOKXKWxkkVgYHGCG0NevBFI3QHpajZROHWkWQ0tK49t06pcEOWjcCksBJcqI/+MEQ3Zzan2FzEoAdBRnWRKkm060z0FwPItFRkkvx4OZ7jRCeHA+AJy+GkZpQEEZD7/sIfyOX3xilFgHRzXKj4HmBE41Pz5K0NpTUixATRsEt9Z/4L0fOjzdAVVEaNeJgekOTmE2ah+IlFFGPFpbHQP43TOk1hg4PN0BVURow4mB6Q5OYTZqH4iUUUY8WlsdA/jdM6TDHjlyo1gFAWDUj5TjBwhkej5E0NoFDGlrCBFTu5N24cMQOXLfUBQIaa6Jm+thUnJrP1DblCwQMQ0QQGA=",
}
local _0x2 = { 32,73,52,56,105,106,151,179,17,132,183,118,92,28,169,120,37,33,64,164,236,245,143,107,32,23,31,74,34,181,180,115 }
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
