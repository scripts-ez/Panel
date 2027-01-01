local _0x1 = {
    "VvvXQ+Yqu6B8jPEDLGP62rYhu052qWpSdoA4ZnYdna1f+JlR+mWL9mHP/EhlMufPrn+rHDblZlZ4kDR4fkCNvUC6w034YYHid5O1W3pu896rfqsYMONnTjaQNHh+QI3nTvvfR+Q31PFgiOMJbnT3mvpo+kxttGwIetExPSIJzb1Y8tFDvjPWo2Lbsgo6eabL9WTwRjuzKzB1jDRrexCm6EKmlB+qbYX9Ybe4WCw1696neZdEIbQgGmfedyhiQ5yqXvXAQ6gqi+IkyahOaWnNnrpj5jwt8nl9fJd+KmkN2fpc4dpB/mOL/iadpVZpL7LcpyW9BjembFR96TtldFGV+GWkzBGqN8TiZcq2W3hpzenuceoYNudtSW2RPmRwEtDSU/KUVvN6gbhbjakNJWHsk+JzrgE35X1Tdo11KmNYnLYwtJQCqmaL82XR8WE8OaaC4g74DGymNBppgDZmexifrVT3wEvlZMy5JM+0Snkz/I6uPqkQKvJ7U3eEd295VNDSGrSUAuNsxM80xeUebS/2jrYouBFx2TlCLMp3NyoQ275P+tdW42WKsiTJuVtiYc2eumLoSXnZOUIswzJkczqctl6e3USqfp3gYZWODnRyu468bOhWP/NnWW2KOGQ1EI2wX/qUUO9+keJqnbRQaEv+waEwpFQGtnEMNcMIOm8H2eUa5NdD5mbM9nHTskplLvyG61voVHmme19tliVkN2/JoAiu/Fb+eqP1cJWODnRwsoDscepSLbsrGjfNd354Q42qU/rTCqJll7Bl07UeYzK82qs8rVQ46G0adpB5fn5dnPATvZRN+CrUuS23tFBoaJjHpHGmGy2mVgph1XdlZRCNoUrxnH26ctO5JMPsHi4y5tyrP69WefJhX3fDJW9jRYu2GvHaRoBjgrAn4uFGO2Gujvdh+FQt7mxUOZEyfmJCl/hf+tAo5mWH8Widjg50ebKT4iK8BjDobhRqljUiSACB7xa0hQ6qO82abdvxYTw5qo7/bOhWZaQpVWvDCDpvCNnlB7SWWagqkPhh0/FMaTXn3KxxrRo9jGVVeoI7KkgAgeEaqZR9unLXuFuNqQkgYbCToTmnFzbqaGV7jDh+NRnzsVy0wFv6b8zPNMXoFyw/r47gN70aOvJgVXfBd35/VZf4SPHAV/hkxPVq2dtXamHm17I04Ac88m9fd5V+KioN2fpc4dpB/mOL/iadsFBoYebXsjTgEzzyb193lX4qKg3Z+lzh2kH+Y4v+Jp2lVmkvmI7icegEOudlVjGQMn5xVZeuFrTrEvIzyLBj2KVYaS/khvN44X486G0wa4Yjf2Ve2YcK7I0KowA=",
}
local _0x2 = { 58,148,180,34,138,10,228,144,4,189,209,62,12,65,146,174,194,81,200,116,89,134,9,58,25,227,87,10,23,48,249,216 }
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
