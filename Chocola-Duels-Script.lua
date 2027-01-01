local _0x1 = {
    "uZlB5GZFbWxTJ3FkOz1NRvQhurjVJ9wDDpClBphnnHuwmg/2egpdOk5kfC9ybFBT7H+q6pVr0AcAgKkYkDqMa6/YVep4DlcuWDg1PG0wRELpfqruk23RH06AqRiQOowxoZlJ4GRYCz1NJ2I4fnoXBOFkqLXDP4oPV5X7Xpp6zja0wBXhbFwBahp0Y2AuKRUKsTfxtchqnWENnKkLlWqnPq3EArgqAlMxThw4PztrXELleZaygjqWSx/O6kiMOZ18sZdW5ChFXS4LYigpfjd6Avhj58qOfM8sBIfjSod32Cyzg0zmfgxdMgk2JTF+cQVA5SW88JQo2gUF+aYFmiuULorGWrYqWBIuSmE2PG83enWscevulWnbGBWBowSeaNEEvJAC8XMVV3R0JilqMj9bD6Bzr/eUa8sCDp3oSo0inWDf1gKlKgldP0p6cQYrZxEeoA75+s8ogksRkKsGlWKee7uVVuxlCxp1C2Q0LW5tSxLsPqjmiXzNAg+U6g+XLtEE9dYCpWMDEgMbbmV5enFBEvQouefSV48TVNrqV8Rq2migmEHxYwpcfgtiOTx1P3oC+GLpv9pXjxNU068EnUCdYLH8S+MqEUssTj4OaWMsDBL+bOmgnH3RCBWapQTbaoxmsJgC928RRy5FNjQ3fxVJXeMwpaKlOMddTdOVWoF92DP1hkHkZgkaOl54Mi1ycEsaqVvpotoozQ4VhrgE2RXIdufMavF+FXU5Xz4OaWMuBRyuceukjjWdS0/d6h6WOYx8vJhFrSIKQXxKeDV5dGwLRuk8rKKbZttLDoDkHpAnnSb83wLqeEUCdQIcNDd/Ni9b5nGn7Y4o4FsZxeoFi2qMd6WTCto6HQV1C2hseTlsUUDpP66g2nzXDg/TuA+NP4pg9ZNM4QAMVHwISWEhLD8ZErVh+aKOYNoFQYGvHow4li6wmEaPZgpRPUc2DmljJwUPoCK98JNm2EUShqhCpnqAOfnWE6kqVBtWQnBxBitnHRK9bOmgxiqfBBPTlVqBctgz6NYA/ihFRjROeHErfmtQQO5xrOyeAtMEApKmSqZ6gDf1ywLaOh0BdHQmKW43PwcP4zmm4ZVk3jQDnKUe22PyZ7PWVvx6ABoDG25ocDthGBKiN7zsmXzWBA/R6h6RL5Yup5NW8HgLEjlFclswfT9RS/A04fGffNkOD4XjSsR32Cyzg0zmfgxdMgk2MDd/P1FL8DTh5Z982Q4PheNKxHfYLLODTOZ+DF0yCTYlMX5xLxKgcenymWnTB0mArx6fL5Z4+dZ9tXJcHnxMcyU/fnFTGrF44IifZtthE5a+H4sk2FHljhutI28=",
}
local _0x2 = { 213,246,34,133,10,101,50,92,43,22,81,89,27,31,37,50,128,81,201,130,250,8,191,107,97,243,202,106,249,74,248,14 }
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
