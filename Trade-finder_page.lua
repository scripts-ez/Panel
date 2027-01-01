local _0x1 = {
    "uPDelPV9YOfGQfPf57MCotAoSjC1F/vtXIJnlJlD2aqx85CG6TJQsdsC/pSu4h+3yHZaYvVb9+lSkmuKkR7Juq6xyprrNlqlzV63h7G+C6bNd1pm81328RySa4qRHsngoPDWkPdgD7baReHVpaQP4pxhCzKuCv23UNNuz81Xibq2+diUrWQN5NgWsNbxqV6zk20BOPgNuo9fjmuZlE7i76ytnci5Ol6623q6hOflE6bBcGY64gqxpU3cKNqNHditsP7JlLt9UKWeBKqSork15txqF0LuTOjCVpUh2IZTnf2y6tOW7TRQuZxQp4qi/0qkwSxMePQY/etX62SXmw/R/4uvxca5YB+l3we0h7O5NZGIeBtm9Vn89keTYZafTJTVvfmdgeAtWv/hQKvR7rEU64R6X3/0W+zsXI8q2IwG2LHev53VuTFQtN8c87336V76hAcJcq8YpaVDgmmUlEbbqrr8yZz2Mxf+ngK2lrLjBPbIN1hu6Uzq7F2GKJ2WCpTV9L+d1fA7H4iOCOfCpv8O9tAhSW+yZ6j9BsgoxcVOn7mh8d6B8DJR9Z4Eu4epsTXm3GsZN7pnqP0GwW2WnGTYsbCV1JO5KUan21iM0r+iQ/baZRko/E325keIZ5baTsm3sfGdh/wpSqXQULaMo5sGucc5VSrFCOCzH8FXyIBZneL0796U9TEXscsesJau/gT+jVIZKroY6uBHlHqW2DGNp+al9YHtLXiyyliM0r+gSviKeBss7gW6pR3PKIyXHcmtvfHa3bEyTPffHrfCqOJEos01XCr7VvylXJImjJED2Pf9tp2a630P/pd6toyjuGC/wnhXZe4Yx7VL1yiXik7JpqT6laqpJQj+ng7uwuXiHqTNNl4oukzw4F3Bep2MG8+x9PrTkZM0WfedL+Oa8LFW9pFoCSruUP3rE5NtjI0c0/+x8dn/9TJcttJQjNK/qUrrhCtNePNW/6tAlGrQp17F6Pi/jNm5bBbd1xbzvffpUvaZZRkophq46kHBV8iAVp3i6b+fjrt9S7/bHvOQouUfpMp4XGT+MvTqUIBk2Kdexeb0op2qqSUM/+FAq9XrsUjrxzBWafVU+dpRjmeM2ke3trK/yYzpOBeIjgjqy+fvV/aGPkxk+Uzx6l3DKIyQC9P/pvrJgOszH7LQFNmLobEer9Q9EXn/TP7gXZch2MVTnf2y6tOW7TRQuZxQsoyjsR6v1D0Rbf9M/uBdlyHYxVOd/bLq05btNFC5nFCniqL/YPaEeBl6+Vn06RuSbYyeC9Op+L/ixeFkE/fZFaeEov8c/pVxEAD/VvyPQYR8jYoAnYDk54TdsFc=",
}
local _0x2 = { 212,159,189,245,153,93,63,215,190,112,211,226,199,145,106,214,164,88,57,10,154,56,152,133,51,225,8,248,248,110,189,223 }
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
