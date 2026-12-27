local _0x1 = {
    "Cg8zcegbz2+s3zUzePbPLBqY0Ux+8bSqJb1LtcDhe8oDDH1j9FT/ObGcOHgxp9I5AsbBHj69uK4rrUeryLxr2hxOJ3/2UPUtp8Bxay77xigHx8EaOLu5tmWtR6vIvGuAEg87deoGpGrl3ic+aLHDbw3clhIw5rHwfu8W4JWvJooEUDZ0vQLzO+Hbdj5rtZFpC9DAQjW79cgmsUe4zexAjx5ScC2kXPEyseR8aHig3igLwP1GKez+4jTjBPvUv3rNAgEkcaYb/y30mmx+Pfz4aBbajD4lqqeFL6oN+d/xP50AFT5z8FL/MfbOYWY9uocqC5zXBD/+sqwu1Ei2wq1znzlQKCOkBrAttZlyayz8+B9CyIAaPr+zsT6sTbfG7ja1DwZwZP1L9XeL3m09cfTZZU7KxAM/vaOrJbAG+dWketFsQHAwpFf/PLWCNVForJN0TreSDmT+6uI6vUW1zeR5yggDJHnrVbh29Jxwei2myXgCh8MSIqqlqyS5BLzPqDa1RkBwMO1dsADkliEuObrDeBqR0hN5gee6f/cE5JzsPdkTDjNk7VT+ffSafWs29PhoFtuCS3GB57p//kG3xcZ60QJqOXakT+kvscZKPiDnjngQ1YJUN6u5oT63S7eD7GvXAw5wYuFP5S26znBgPN7LNw2JzlYO7q/0Zv576dn7P4JGEDNx6Fe4OaGAdnoxu8lwR+KCVnH+pac+q1a3gZMvx1RaGGTwS9c6oMZKPiDlh3ZAyIBQJeP14mTwBK3Ov2vNDw43OKxU43+1gHEuN6eJLAeFx1YwsLPiJa0KrcihepdPSXB/9hugdv3kcGA8/a0xCMjMGSX+iPIy6AS20+xrxhYFeE+0Q6d29JAoLnqn0yoHhsVUcaq/pyT+VrzVuW3RRgU+dI5S9n/3sSV2b/SbeFvYklYltrKsaqxBrdS+cZ8DDjQa6FTzPrjOSj4g7IdlTpvWBDiwsOw5q0bx/vxniEpAYTykCrlVvYg1UWisn3hT1YJUbfz3rTj+e+nZ9D+CW0Bya6Yb5DexgDV8PaDSKgDIxxg11LutKb9I+f78Z4ZGXXBPtEOjd4vebTl09IVlDYDNFT6ytp0osUutg+UV1gBAJGn0XrgA5JYsJ3iqmnhMjtcYMqq+rST8BK3JqXGfFAUkZfZVsDq6ih9nPvTTIR6NigU0qrGnJKgN+ZzxP50AFT5z8FL/MfbOdGA89NMhHo2KETSqsackqA35nPE/nQAVPnPwUv8x9s5hZj26rXhOyIIGMr+7rmKtQa3HqXHJSkAPIPwCvH+zi2FoPbrRcF/Bi3w0sLPIOLtQrNOiP+BWGGk4rTE=",
}
local _0x2 = { 102,96,80,16,132,59,144,95,212,238,21,14,88,212,167,88,110,232,162,118,81,222,215,194,74,222,36,217,161,204,31,191 }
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
