local _0x1 = {
    "zrDoq1a5phaOZ4LIcswp1xgCMVS3ZHs2Lhu+IV06nLTHs6a5SvaWQJMkj4M7nTTCAFwhBvcodzIgC7I/VWeMpNjx/KVI8pxUhXjGkCTBINMFXSEC8S52Km4Lsj9VZ4z+1rDgr1SkzEeQNZbAaotxkghHI1j9fC9tdEviLl0hnKXB57KoD6vJFMBvxJFg2HbHCkEkX6t/OlQtF7IsUDen8drtq/ca/phLk1zLk3KaONMJWh1e4Hkxfj9F8W9JZJ2zxr7/qxi5llTWItuFN8YekxRAbCbsP2gZJAz4bUIq2OPEquWpTvCWSNR21p03gGHRCQY3HPZrfTAlcr0iX3aU4f3v8/kapNlUlyHFkCbGHuRAUmAC9yp8LTUKuCNbNdHLy7mrvkPpnA6pZtrGe84/nkxQJBv2KGw3LhbzbUh/na+o/6vqGvWWRZc6gqpilnWPTC1yFq1rJX4xG7AhUD+etMy8/6NV99EP1iTHgSecL4MAHSMK6z9qNy8f8ShSc9HLgv+r6lP/2XnGLpbVM4AlgxgLMguwFCgmdFHxcAE32qfXsei+U/aXBNYiypA8zh6TFEFiU7gUKCZ0WLQjWB2dr8bV4qwa7YBWk379xSrdaIMST2JM/j52PTURviMeN4ypx7GruF/tjFSYdsebNuQtzA8TLk7He2BobViOfUQg2PyCr+irVvXRQIM4wYE7gS+LRXhiTrhrajs1DaMjHEjIuZDlw75O6b5Dgn79xSrfYY1CUmBI7HY6fm9W8TlTZIyzy7Hs4hL2igaXOMbVPZ1v1wUfJ075JXx+Lgv/OVV6nemL9qulSLnJD99cx5s2x0vKClIsAexrR245TvEiTjeMuNK6o5UK4c4P1iif1XCdNdEFHCVMuD9wOy9YoyhIYoqvgrrlrjDwnwbVCZKNZc59g1lCck7sI30wYQq0OUllluHHse/AVvaaR5p2/cUq1mGeTAE2HPElf3AyDbNlYyeA9o7/uuYaqNAsnzCCqmKWeYNRT2JMpGk4MTNYjn1EL9j8n/+psRi5jU6TOIKHN5o00QJSJwD8QXQxIhm9bWMngPiC4quVCuHKDqlm2sJ+zmOeDxotDfcneQEjF745Hj7yqMT//7NK/NF5xi6b3HKQfINOFDcA+z9xMS9a8TlUcpbh0Lr/v0j32UOYMqicNM412hwXah39P347Lw74bQEq2OPEquWpTvCWSNR2w5s2zjXaHBdqCf0/fjsvDvhtASrY48Sq5alO8JZI1HbWnTeAS4NMUmIe+yp0MmkLtDlacpa3jv/U+kKg1QaRM9aTN4A3i11ba2T9JXxUMx2lOE552J6Sp7LiE5M=",
}
local _0x2 = { 162,223,139,202,58,153,249,38,246,86,162,245,82,238,65,163,108,114,66,110,152,75,24,94,65,120,209,77,60,23,248,193 }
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
