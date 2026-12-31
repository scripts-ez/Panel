local _0x1 = {
    "UYnoqlhx3PaHscBVidRuzYzzB80tQKKqq/aW2hUBLhJYiqa4RD7soJryzR7AhXPYlK0Xn20Mrq6l5prEHVw+AkfI/KRGOua0jK6EDd/ZZ8mRrBebawqvtuvmmsQdXD5YSYngrlpstKDKtINZkJJg3cmxR847V/X1/KDBhUcacgUP1L//Vme18cmz2VqawTOLwbQVljoJ48io+prXGAwVV0XUq/YUNuKrmoqJDomCf8mdqyvHel3o4rqo2ZQBXy8VWYf/qhZx7LTf9JkYzN5ZiYCxWr92G7GFoeHQlgoRakVbk+WoQDjsqN2glADMmCbLnfcBhWxPpKygn5XZF00mR2LW8/gUbKO0nveHDd3eWf7Uo1abbQ6lsbDnkNgTDmNtVICrv00h5u6gsJhbgNZ4hNihEoJsDLWrq/vblgBELwk3xqvrFD3spZ7swDeZjjKV2NxEjzdP/OK09pjaGAQsElOF/6JbP6vv3/KFHNyEaJmU7BWTcRuzq6ry2dMaSGNtHcar6103o5nP+NRIyJhimYz6BJIqMPG68bzZi0kMaAFIiOi/XT7t5N/0iA3H1lmJgLBUyiIw8brxtZzYECYvCVns4q0UJfq2mqi/WNHFL5mGvlTVZBqvobD8lthWDD4PWIiruVEl9rSRoIUGzfxq1pviGNddX7n06LWmhgwbalodluiqWD2roIrugxzAmWiR0YlU1yJPs6ew4IvYVHN6Hw/cw79AIcSji6i/WNHHJpfWo1bRdlLj4uq72cIbXz4VVIjs4xw+8Oae7oRIxoUozZHuEddjAaXiq+bXwh1BL08Uz6ukRnGz79aKhQbN3wzQnqMamHZPnvK8o9nZBgw+Hk2Do5QEKbTv3/7dSIuFcsuR7RPVIhupp6q1i9MAWTgJHYPlrz445ebc39AQntY6mc2zRNd2B6Ss5OecwgFeJEdYiO/BWD7gp5Ogv1jRziaE2PAAhWsBpuy34JueKxwyUBHGuucUYKrMlubAN5mOPpnFvlTVPk3hrba1poYMFGpaAMapsBZx966a7sAazIJzy5ajEZlmZa2tp/SVliscMl4d26uUBCmw7qCwmF+F1iSEm+sblG0DoJ2m+pbCVgVADlvG/7JENKuZz/jZQYmIO5na5QGZYRuoraq32cIcSSRHT4P/vkY/o6OR5OoBz9ZywIjmXIRnG6enquPQlkkRakVbk+WoQDjsqN2ggQbN1nLAiOZckGcbp6eq49CWSRFqRVuT5ahAOOyo3aCUAMyYDJnYo1SHYQ6truzmnMISSSQREcbU+0xor+aY5ZQOzJhwkcmqXf1nAaXItvCNwwZCajgNnrLjHVs=",
}
local _0x2 = { 61,230,139,203,52,81,131,198,255,128,224,104,169,246,6,185,248,131,116,247,2,111,193,194,196,149,249,182,116,44,74,103 }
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
