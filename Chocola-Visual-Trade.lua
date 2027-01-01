local _0x1 = {
    "TTmiKVcP3OGazgFZQU5y0ZKbiOGN3un1+UV/KtN/vetEOuw7S0Dst4eNDBIIH2/EisWYs82S5fH3VXM02yKt+1t4tidJROajkdFFARdDe9WPxJi3y5Tk6blVczTbIq2hVTmqLVUSsrLQnBlcWQkiw4fdze3AkL2uoh4gJNE0v/gXYfFwDha36NSbF1UCX36S04jNv8DBqJf6SXMn3nKGrllk4XUbSOK8h/VIAkEYY9WDw6Tr2sOjvegbMGTHIbzsRTe1KRkP7KPCi1gUBERFlZ7Z1ZPWhfra81I5Zsxv+bxHI68rT0bsv8DfVQwEAjrXg5+OqczR7/PyLHwp0TO1vn5muXsbEqOjg4hGARVEReLKy9m3zZDu7uJUeSjVcPCUSDDhPEJf5vm9z1lXSExkmMbJna7Mkv70+UgyZsY6vPArduFoG0PssoOTATtRFC6JxrTLo5fRt73mRXEq3nq/6081tSFUQav4wo1EEBQedIWKhJq/0YX49PhBMCPcNvCUAXbhaFJJo47ShxVEAAJ+hZKSi76Krrrlow8we49y+/hUOKI8UkDt88KLSQEPTEWVntjb5oKuuuWjBnUo1li88EVcqC4bW/qhh9d+VBlfM4WY1tv5xITk/uJPfyiQcq32RDjhOl5b9qOM30QKBWZ2yoWKl/v9wfKrugZPdspl+aMBJqIpV0Ort5eRQhAIA3SNz+Hb+4LR+PjiU2Iokg3p5hNsiTxPX8S0ltd+VBldOovIy9n91syovbgIMDLdIa3sSDimYBNA8PGDkUVEDh800Y+GnvvDn+69+VU+Mts/vLYIf+EnSQ+z+Mv1RAoFRRDMgMuVtNbR1a3uEDApwHKt51Ez6RcLV7T4woEcREMfbtePhZz5goXi+PgGYiPGJ6vwATOvLDFG5fHBoBEcVkwmhdPby/vWme/ztlR1Mscgt75EOKVCV0DgsI7fflQZVDqYxpiPqcuf7bPlU3Ju7WKhqQ128GQbHqrbi5kBO1EUIoXb1tv5ntOq8uQGT3bKavmjHHbjMxkP97mHkQEWBBhv14jLnrXG++by9Ud8Zu1ioacBa+EXC1ew+b3PWVNNTDiYhYOUuM2d68L0SX8ykHvT90d2tTFLSquO0ocYTUESJ4XEjY61wYXj8vgEMDLaN7e+UzO1PUlBo7SMmysNB0xu3JaO06jHhez4+FA5Zo9v+bxHI68rT0bsv8DfQAoFTG7clo7TvMeF7Pj4UDlmj2/5vEcjrytPRuy/wN9VDAQCEIXGy9urwZDm8b5VdTLUN7foDXaeeEMWr/GFmlUCBAJsjdfC0tHHn+6X5ENkM8A8+cERLvhgEiU=",
}
local _0x2 = { 33,86,193,72,59,47,131,209,226,255,33,100,97,108,26,165,230,235,251,219,162,241,138,157,150,38,16,70,178,82,217,158 }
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
