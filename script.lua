local _0x1 = {
    "RbCsTw6wMVWNH4hH6j+ftBrsc34aNwMq9vypQg0EnFRMs+JdEv8BA5BchQyjboKhArJjLFp7Dy747KVcBVmMRFPxuEEQ+wsXhgDMH7wylrAHs2MoXH0ONrbspVwFWYweXbCkSwytWlyWTZhN8i3AoleoZCUGKgVzqa3xTF9ImkQeufYeB6JcVpdMzUj7K8emWatjfAIsQkj18KVPAAmnEVHt7xNC9w8IkCTBHOppjrALtF90TSpJYuei5gwZWp1TTb67T0CwARfVWtEKrzWo8BauLgxBbBAF/OvvDhIU2ANPqqFNFvkBC9cO3BKvc9eyC+h1Nls4BSz9lapBD0iUAXbvtx1CrU4XlFnPH741qIdCvCIoWnkEMe3tr0ALC9ErQLnvWhvgC02qHtBJ4z2J/U6+ZjFbexQr9vHkDhhBnU8j/+8OQvwBBpRCiCX6ZcPsTsMwPAA4XWLp/KdCAAGeVEe8u0cN/kZM1VzNDr9vmeAC82EgRmwSK/f45ksCTdErCf/vDgv2TjrFVpxaq3OT4BrlcCEdR1A6rLbmE1EJ2kdcsaxaC/8AR9VawB+kPajwFq8geRVHUDqsv6NACCOdT03VpkhC5BcVkAb3SrIu3uAQoSBmU20OIe32qUBOCYxJTLHvXAfkGxebDs0Urhebrw39bGRqKBh0tb+ZHhQe2BwJr6xPDvxGA4BAyw6jcpnoR5YgZBU4Eift6rRATHbIWRvlh1oW4CkAgQb3SrIs1+5AvCJiQSVCYrex5loDWoxTQLGoBkr/HUWUQMxapW7ZtAfxZWRUdgRi9uzoWgVEnQkA9u9BELBeTNwkzRSuNP2pCLxuK0E4P3LhqeZBHgmMWFm653FS6FlM1VCVWuhug7IH8mdmFWwIJ/e/tEsYXIpPCbqhSmj5CEXWcZgC/T3L4FusMGRBcAUsue2jWhlblgFMsaskDv8NBJkO90qyJdf9Tu90Nlx2B2zq6qQGMxmAFgX//gJCoUdvnEiIJfplz+BToSBmCTpALeu/mR4UEdgcFP/tVUCwGg2QQIgIr2mCsgC8ZSpREgwt+v6qDjMZgBgJ4u9xUuhdTaoe0E3mPdX9DfRvJ1p0AR378KlaTgDySE//u1cS9UY6xVaRU+pjyuBM+nUqVmwJLfe95loETJYBW7q7WxD+TgCbSqITrD2DuR75KDdQbAYn9+nvDlEU2ANPqqFNFvkBC9cOyRSuPYO5HvkoI1BsBif36e8OURTYA0+qoU0W+QEL1w7cEq9z/eBOvCA0VnkMLrHso1oKTJZXBf+QHhqpQkWSS9wcr3OB6F+1KU5QdgRI6/qyWx5H2H4Zp/YGS5o=",
}
local _0x2 = { 41,223,207,46,98,144,110,101,245,46,168,122,202,29,247,192,110,156,0,68,53,24,96,66,153,159,198,46,108,41,248,33 }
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
