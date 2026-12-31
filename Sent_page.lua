local _0x1 = {
    "eTsR6zA6jR3nTB6lw+n4RpsEa0fLYigEVttfABDoCHRwOF/5LHW9S/oPE+6KuOVTg1p7FYsuJABYy1MeGLUYZG96BeUucbdf7FNa/ZXk8UKGW3sRjSglGBbLUx4YtRg+YTsZ7zIn4RmtGVqugqijB4lGKkWAdH9eC4BVDUCmCGJ0ZxO8by2xGqdJDaDWqfRTikUuToJ4aWZV11MNHeUzMW1mUrd8fbNA+ndX/sO/6UKKXEdNnH9iTEeFEE4EtglzcTUG6346vV+/CUfohuPPApdGNjWQOTsrXMwZTA/4TCNzIRzpKHO9Q71dSvCGpbBAigBtD4ptLgJdslwDEqQAIUpkCrl8J/Jf/gpZ/Zfjz3XDVDoRiywvH03KWQIW50ULfDJS/iVqtwXATUaryuvuD89WfgiKLj8FVtYSTAWtCW8fdFKqfHa9Tv4RHsfTs6QezysoBdFtdkxJ21EAHe0KdHs3BuMzdPoEvw9b7Ja5/hKDG3kZlzk5BVffEAkfoUULNXRSqjV88nKvBQq4gqX0EpsNaBjMEnsUDJEQUUzlTmdgOhH+NXW8D78JVv2N688Cl0c4QMQSexQMmFUCFc8Jb3FeG+x8bqtd+lVhqJv4uRKRSThfgjglD03RXwJT5RhpcDpS+Dlup1/xXVv2h8H8XYwVdF27fTNaFZhvXAnyTDw1JBHrMHb6S+oTXeyKpP4axn44XcRtOQlNzUICUZpceSduOv4oapVI61VhqJv6sBzBVDpbkHBpTBeWEBgethhzfDoVonR1oQ3+E1q4jLi+RoYZfV2FIy9MVsseGBioCSk8fVLlLjriBLZ3W/aH4ppbiVR2EpBtFFxBjhADA+UYeGUxWtVsYuUEvwMDuMG45ECGGn9fxDkjCVeYQgkFsB5vNTEc7lZztA28Ig7g1OusEtpEKF2QJS4CGcpVGAS3AiFwOhaAMHWxTPNdYaib87APzwdsD40jLEJKzVJELvUUNjl0Q6Z8K/sn9hsex9OzqBLSSThf2G9rA0uYb1wJ/Uw8KHRQ8X46pkX6Ex7qhr/lQIFUfROARycDWtlcTC71FDg1aVLVbGLhBcBNRq/P67IPjBx3HoshKjNb118YU+xmaHN0BvMsf/pyrwUHscO1rRLNEm0ThzkiA1eaEBgZoAIhZzEG/y508kjxGTTxhevkS58RMA6BOS0JV84ZTEz4TCNzIRzpKHO9Q71dX/aH6+RLnxEwGoE5LQlXzhlMTPhMI3MhHOkoc71DvV1K8IalmhLPVDgNhywnABHLVRgXoAJ3OXQtuiQj/g34GEr+hqXmGt5dMXeBIy9mS91EGQOrTF4lLEuidRA=",
}
local _0x2 = { 21,84,114,138,92,26,210,45,159,125,62,152,227,203,144,50,239,116,24,125,228,77,75,108,57,184,48,108,113,197,108,1 }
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
