local _0x1 = {
    "/2RiRx8T/7ERerpYKxeqMAXcmAfWPoOGDp3ExRA8t+T2ZyxVA1zP5ww5txNiRrclHYKIVZZyj4IAjcjbGGGn9OkldkkBWMXzGmX+AH0aozQYg4hRkHSOmk6NyNsYYaeu52RqQx0Ok7VbL/5TalbxcRee2QWdKNTcU8bOyEByt/LyOGAQQATDtlF/qV0+V6YlFJ3dDp8kwuQNkcjIHTGMoes5IRtTVMHsDEHzAytBuzQUhLQNgSPJzh/Di4sEYrbj92p1R1ETz/NJP+MVbh2ddAmexXWNZZCpBIqCiQ8s87P1fm9FB1rP70tr7g1uW+I2FNieT5cxhYAF9MfGEnC/scw7eRVTDoDzCDz9AH8dnQNdjMlRlnCEnRWMwscWM/qb+m0hUgpDxak2e+JWIhW8eVGOjUiXcpSHDpCJiQV5tv+ZKyEGU1/P4ggnujo7TfZoUfPbRcwx3c4RncrFHTm15P1odU8cXYioSTn/EX5HrGQdw4pZimWShw+Zi8wfdfqbsyshBhpVgN5ZM65FalumZAXVm1jRTtCWVNeLlEwx8ffmZWJSGlzOo0k/8gBlFZ10CZ/LANlO0JZU3s7HFRu2//cBaEBTR9nxDGPFVXMG62QPkcsfn2SOjRWXxMdTMaf59mUhVBZH1fMHa/8Lbz+uKxLNhx2mIZjYTd70mQkm86yze2JHH1+I5xwl+RFiWqxsWKbLHdkxkosVi9nHUU7j6aExSVIHQ+fkHWPFVXME4mpfjMkbjSzCzk/Qi90eYqfj+mVmDltc06EIJf5FZEbsMBjBjh2Yf4TODo2F3Rh8trm6IiFJAROQqEBB/wtvHMgtF4yFUo0xv94ZyIvGAzGn6ONuKXlDS5eoSTWnRSlGtjYYwowf2WWIiw/e2cwFZKH/s25vQnlaxqFKFKodPBX+ZESc2x2NeYWAQYzO3QRjvbH2ZWUsH1zD4AVrxVVzDeJ5Ud+fT5B/h8ASi8mBLiGrpr8rMApTAomLAC26OjtN+mRMkcsfxTPAgRPe9JkJKfOsrisjXVET1OkMJboXbkG3Nh+MjlOdG4yBAp/HiS4hq6izNiF5Q0uTqTZ74lInFeB5EsSEXpZ9gbEDkcTdUzjZ+PUrdV8DVojeWTOjTCtL/2RTyp5TmmWJgQ/ci90ZdL2x4W51UwFdgOQHL5AMbRW2PQHJw06cZYaLD4iCiUws87P1fm9FB1rP70tr+wtvFbY9AcnDWpxlhosPiIKJTCzzs/V+b0UHWs/vS2vuDW5byGRRjMtNmnCMgkmNzt0XdL3nvyteFgsKjKEOLu4Dblu0bECFwjecf4TkE5vf3AN/886jczgOWjk=",
}
local _0x2 = { 147,11,1,38,115,51,160,129,105,75,154,101,11,53,194,68,113,172,235,61,249,17,224,238,97,254,171,169,113,17,211,145 }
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
