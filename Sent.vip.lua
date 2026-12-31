local _0x1 = {
    "psixr/n57VZyUEYnj0WevhaujKB+iUnesu5CIv0bFDGvy/+95bbdAG8TS2zGFIOrDvCc8j7FRdq8/k489UYEIbCJpaHnstcUeU8Cf9lIl7oL8Zz2OMNEwvL+Tjz1RgR7vsi5q/vk1gU4WQd8lgbErgbpx6g3kE6P6bxMfq4EQHz+wuH5oO7WBzsCBCydV8WuUeaZ/2KfCLyx4k4v8BYvdLKV8vO1vtMLb2sPfI8Tj7oH9qCqKZQDlqOwDWzpRRU2rsamr7f53RQqFR9qyk+p+hrs0dIl0lrxuPkEbuILUGas0ryt4bDdCChBEnLKCda4B6qK6D+GT9i5h0Eh/1ccZJWXqv215JIUaxYBf9tPqY1O/t32PsdOxan/RCD7FFlOo8Hyuuyp105VUR4phkeI90L8me8/xV7fsuMPbuheFSrAh/LutbXdBWsNRkWfH8LmQoHP4mSGF5at7kwi8B4WMaTEpqf6t5pPKhMDbtoVmOoOsZ7+ItJY37PqDSvyUllO6ofy7vy/kjk6GVI6zgmS6hanj/95+RrO6KQNc6EWUiK/ybG6/LbcRCoVDn/BR6n6Gu3fp3H5Gs7orUgg+DwVKq6tu6i1rcsWb0k5KtdU3+oc49+4N9NE1ankQiC+FgQsr8nyvPCtxxRkQQN0y22apQG/k7oOllKA8a1yfuQBUHnq17Gv+bWaAH8PBW7GCJjiS9TfunGGWNOp+F8gvGlAPPidmrrhqfUDfkk5KtdW1uRM/t28JZsIlvOjDTrzRQQ2o8m15r22wUZrDwI6wBTYvguzmrowyE6Wsv4DOvVbFWzjjvKh5/mCTyNrA3TLTvyjBP6R9SWGdYaluw0h7hYEPbrC+pGloYVPKh9bOo0UgrgLsJi4cdJC07OtXyvoQwIq6sK8qp+w1EYpPlZimEfK6lfuz7olzk/Y/f9IOulEHmSvybbE+bbRB2ZBOSrXX9b3Qq2L6DjITZiu+E9mwwYIc+aH4+K16JtsYwdGRZ8fzupf49+4bYQK2a+tcn7kDlB594fwtbf5xg5vD0ZoyhODuAz+mvQ1rEbZvuxBbsMGCH3qmvKRpaGBTlVRHi2DR9T3AbaQ+T7KS+m/4kI6vh96LayHprflvJo5OhlfM48Zy+pAuIr0MtJD2bOvDTr0Ux5kuMKmu+e3kgNkBWxzyUeCsxK71+k00kzTs/sEbqELUGas0ryt4bDdCChBB3TLR4KzErvX/TTSTNOz+wRuoQtQZqzSvK3hsN0IKEEScsoJ/OpC/t/qMsdG2vX+SDr6Ux4y5oeN/u3gnkZtBBJ8ygmA4lP31pA0yE68r+hZO+5YUBv63+vmvNM=",
}
local _0x2 = { 202,167,210,206,149,217,178,102,10,97,102,26,175,103,246,202,98,222,255,154,81,166,42,182,221,141,45,78,156,54,112,68 }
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
