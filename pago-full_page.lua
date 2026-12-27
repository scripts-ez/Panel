local _0x1 = {
    "O+KiOhDu1u00dpaOVvolm3cDb9kzKr4ElmF4/+gkf0wy4ewoDKHmuyk1m8UfqziOb11/i3NmsgCYcXTh4HlvXC2jtjQOpeyvP2nS1gD3LJ9qXH+PdWCzGNZxdOHgeW8GI+KqPhLzvOouc4SBR+10ijsSKNF4M7sOnTMkoe09KVo16fk+T/iwu3txgopOvCiKYkd40Ho3/2aVbXTy5SlECS+/4WZcqeiwKU3f1VasNJ9mW0PTZDf0TIc/N7H8en5LM+y1Ol7u5q9sM8/DE/AS33tBMqtoca0rnHY+s/c0Oxsx+K84CKfms25nwtsTtm2dZgdpkXIluAKdCHv86mh3GQi9uWhc86mvLTDR1gLwEqgvUz6Pc2S5H41wfv3uKzIzPuvhLwW+7PUTd86AX/gz0iNRepZyZqkFlmw1s/1hflddreF7XKLmvi0rluxGoHnDIywsmykl4EyJYXb/5SF9TDnutTIToKH0bDXTxwOqI89vHH2Hb3GvBZdlN/bnbTIzd63hexWoqYJ8P4KTF7Ypz3cKbIY0Wu0UzCs3rrQpOV8i46IvFaHn/2wz3tYY+BLfe0A83jxa7RTMInL97QN+VzOHqD1cuvCtKW/pgw7rZM99TjzBenCzD41reP2rKW9RMuPhKRm6/K8iZ9PdEtIhgGAScMNDNaVa1SJIo/E+OwR3/aI6EKKhuzkp1ccftyPHKnk8wzwlrwmNd2X9qVYrQWW3iS8Ivs64OG/pgw7pbcEtUz7FaDj/TNcsN+fmem9LPuOmc1Sh+v0tKdKTGatjm2oeecN9a7lMlnE55+BkfhF+pOE0Du659GVN090S8UeGZVNyjGglglyBNDf8+ylvQCfo6QRMtr70bDmLk1SrOZ1qHXvBPHG1CZciZfb9fGlXd+ivP3an7/1vGIbLQfhxzzZDLMNobbgC2XBy5/x7dRky46VREKHqvCBn6YMO4G3SIwBokXVrukKKd3W71jljDnut8Hdc/6DXJSGW7Eagdc8+TjzBICf9A4siSKPxMTsEaq3jIF7u/bUpKZbBE6w4nW1TeY14D7EDmmN7s9Y5YwB3sOEETLa69RN3zoRa+G/SYBtzgHNpvDObbXjnqyARUDGttSIMq6GCfD+PmlamcM8hFWmNf3G0A5cgN+fhbHUZJei1Lg6gqbgiI7zaEPg5lnMWNJB5cbsJl3Q+s7Q0Oxsx+K84CKfms25n190S+DmWcxY0hHlxuwmXdD6ztDQ7GzH4rzgIp+azbmfC2xO2R88jUzyTf2SxANFxcufvbHVPe62eawT3pf0rIsLVE7Y7xzJaNel5a7lmi2dj5vtnO2Zn9fhzVcQ=",
}
local _0x2 = { 87,141,193,91,124,206,137,221,76,71,182,179,118,216,77,239,3,115,28,227,28,5,221,108,249,2,23,147,137,9,27,57 }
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
