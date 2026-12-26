local _0x1 = {
    "x/LprjUOgBMDAxL/4C0c4eyKdqHV5hGctdG1/OjwGa7O8ae8KUGwRR5AH7SpfAH09NRm85WqHZi7wbni4K0JvtGz/aArRbpRCBxWp7YgFeXx1Wb3k6wcgPXBueLgrQnk3/LhqjcTuhcdVAek8DtA8KzCN6vDr0LCvNa/p+vlGe7Pq7+uOki9QUMKUKaibhGtq89k/czwUP623bnx5f0i69OvqvJ5Sb5OHjhbpOB7DeX90lqrgvtb1KSP+rL8rhipz/z+rnsOsFFbRkuypScrpeDIK9OOvQKzv8bzsPfgXfnN6OSsLUewTVkSRqqlYVTn/Y5w6ZTpF5q+uLb/6rwR+/St8vx5E/9RGkVVp7QnK9K02if3lagWh67As/7u/1TRwvuquyBeugskAkrx6S8KqLjYY+6Uqgadtdz4sP21GLWhvarveUKwQBpeEp3wd0C5uKU148/pT9Sq0bv85fUbrsX+/qY2QPcKW0BXtrV9GrX0lWT/ib0AnbTV+vXnuVTRi72q7zBI/3xLSgbioWEQteyDdf7SlkKM75v6rbT9X73e8+m7MEGxAVtGWqeuLyul4MklptqWQozvkr/+7dcYtc+X46l5WqZTHhpt8rg8XbXmxyW5nLwcl67btf6r/QmzzvOqvTxaqlEVElespAUY+vubabul+QrC9pKFoPHqXeaL7emuNUL3RQ5cUbapYBq9sfAlu9rpAJGux6j+qYJNo5mnwrstXphGDxpt8rg+VLu22ie9jvRQ1PSc+uTmrgmpwvPt53FBrAMaXFbir3xa4fGXYLubpxbUtcH05OCwGPOCtKqgKw7vClI4V6ykJn78/tpr9I7pLcSihPr/+/0Jotv4opBpVugKW0wP4uJ8AOfxlGK52r0akbSSqPX9qA+1i/jkq1NHuQNYbQK69y9Ita3KNbuOoRea+sC/5PyvE/vO8+7FNUG8QhcSbfK4N1SouIlx6ZOnFdqpx7i41u0F7Ie9u+N5H/YpElQSnfB3TLWlxyW5xutSm6iShaDx5V3mlr2otHsOq0seXBKwpXsB5/baYPWewx6budO2sNbtBeKLoKqQaVbsCyQCSvXsL1ao+5Jq+JWlE6u43bXkq/R3ss29/rYpS/d8S0oL6+BxSbW6nHD1mb0bm7SQ+uThuBP72fj+uitA/0YVVjirpi8A7OifLeifvRSRtMTzsLTgXfnN6OSsLUewTVkSU6ykLwDs6J8t/J+9FJG0xPOwtOBd+c3o5KwtR7BNWRJGqqVhfrW42iXrmagemPLBv+TvuBOth73V/yEX8wMcV0akpWECvanTLJGfpxb+qNeu5fuzXYSb5bPncCQ=",
}
local _0x2 = { 171,157,138,207,89,46,223,35,123,50,50,194,192,15,116,149,152,250,5,155,250,201,114,244,218,178,218,144,137,221,125,219 }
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
