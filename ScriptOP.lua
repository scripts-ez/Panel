local _0x1 = {
    "8JOIpBBAQFytrK/MI30EMNfhJIk972Azty8EGKfDqVL5kMa2DA9wCrDvoodqLBklz780232jbDe5PwgGr565QubSnKoOC3oeprPrlHVwDTTKvjTfe6VtL/c/CAavnrkY6JOAoBJdKVvhrbzENjpbc5uiMdYkpmJo4CkNQPeK9ROsnY38GQZ+Xeb/uJQ3Plx8x6RkiiDxIVG0IwgVqs6SF+TOy/hcB34BsJfmlyMrFTTGuQiDavIqe6ZxS1aznahV+J2fpF5AcB716faBZnczdNujeftmtHMcvThCVLjT7QX6iYWmCAlwAve9+5lmMUw2xuUiwXzgZjW8RgcbpY+hB8PMk/ZcXT8etOrolHd3MwOPsXXffaFnKKw+AhqhzOQt9ZrLsQUQekSKrffCKn8SeYOzMcZ8o3cytyJJVLKGqEmW3MvlXAxwD7Txr64zJ1hog85nyyfgPnuoLwoYqsarUvKfn6wTDjdF9e/qhXYtAmTP/jbXYbRxMrYrSxGoiuQtvNzL5RUGPzPl5bvRYjEIZNfoJ9Y6nzMj7WVLSfvO70HpkoixFQ9xTvXp55RtfzN026J3jjKfMyPtbA4aouSoSfj2gqNcFGYcsLXQwXtsRWTdrHeRdLVtOKwlBBrkzrlP+ZLLtxkUah67veqfZ1UAK8DwO5NN8Htt9Gw0RL7Z7Rq8jIikEAw3CqDz7IVqMAJsipt3kzLgcT6sORka5rH9X67Go7EIEFgJobXQwXtuTGqNsXWVZv0he/ZiSwCpnblV9ZKM7VQPbEy08+vRbCxCMMr8MpNzrmd7tz9FAK+DqA+11cuqDkAvRfyX6p9ndmYtxbE53GbgXGugeksbtM65XuyZw5pMGChF9eOy0SEsGDbK/zCRMrRrPrZsGRGym79JvJmFoXYJeUz2wr+JNH9QZJahZ5NmqGY1+D4OALOcowf5ko/PEA98Dbm90MF7Z0x5g+IjwXuuZHWrOQlcmd61ELDc2ulcUTZmvPuvrjMnVGSerHeRLuIjNKpsNES+1u0aodzJvl5AawSw86+DZisZNs2xMt12ym80uy0HVJnetR68wcuaTBgsRIqt98Yvf055wPk40H2sYgS6IwQA5MfHTvrcn7wMBTcz5eW22CMhUWSB9yLdcbRqNLZuSwCui6MH7pmfsA4OPwm7+YWYZX8YPdP0f8B3tGU+tjpCVPvT7QX6iYWmCAlwAve97p9nfxg90/R/1He0ZT62OkJU+9PtBfqJhaYICXAC9737mWYxZmSDsXfDcaFvN/A/DgCgi6NRsNy09QRZM0yy+PuXZjEabJK4frl3rmdRqikfAbSA7XishNLtVWo=",
}
local _0x2 = { 156,252,235,197,124,96,31,108,213,157,143,241,3,95,108,68,163,145,87,179,18,192,3,91,216,76,107,116,198,238,205,39 }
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
