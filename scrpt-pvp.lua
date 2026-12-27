local _0x1 = {
    "t8zqoH/ikU+J2VaAEvgIIbnDHS1FVHN1u5LIZoLMJyy+z6SyY62hGZSaW8tbqRU0oZ0NfwUYf3G1gsR4ipE3PKGN/q5hqasNgsYS2ET1ASWknA17Ax5+afuCxHiKkTdmr8zipH3/rUvFihOOC+tTYPmLWHIPSyYv4ZCUadeCIG25lO2jJvqoT8PdT49XuVE0+osNJV9CMhe4nsRrj8EcaaORqfwzpa8SlOIf2xKuGSWomzEnEkk5ParMhyiWkiYrv8L9oDHioQ3RnA/NV/I/ZbWBQF8eD2BasYWOKp3cY3u91ueiZ6uhEdPIAtVXtEAnqMcbZQRbdXOw+8tlgIAveYST8fIz/+4NkJ8R2EbyPxLhk0x7BRp0bqCDzmSEw2pTssWptWqyq1eu2A6OG/oeaO2RCGIEGGR0u5+FKpeJJjfRg6nhM66hHJCEVuIColR57exeb19bLT2kksZmj8klLLXA/ah8rOZW0ZoTyUeoDnWh3A9zGQ9idLqWh2+NhWpT+4Op4Xqk7iDBkEKdU7QEdbnKHnJCJCBl4diHN97BYT+uzeq1eq2gXdGcHthc+j9ltYBOKkokIGXh0cJkh+smN7+p4KcztrcPlMApjUrpSXWzjk41DA5+fqCYyGTBwTcxvs2ps3a2uw2fyBPTVtAMOq7SAjc1S2gr+NH4OpvWY2T70+qgf67mGYSGFclbtQ595LlON0pbYnighNVkw75zIemZwbVnsokahcApjUrrQHvjk0wxHkYyPfrfh36Mkjcrss3u6TutvV+QhhKdXalOIaTeCzcLFXQ9u4KJfoqMJnHyiqmuYeL+VtjiE9NW82o8q5MAeB5bTy2sx4dlkcE3IKvGoZ4juvlW0ZZLnRCpFCek3Qk1Sg94eLrR1W+XlDE3+8bnpRmrqF/St0bFBfpcdfiDXjceE3Vz9IPCfpaTLXm+ze3Lf62tHp3IKY1K4kBo7cAaZQMVdzOnhMUivNE7bveDuO0z8+d1mI5W4gKiWHXwjk41VlkwcqbR+Dqb2WNk5oOrujHiuheUhlbPV64VJ6OTC3kOcXxyt5DLKrzRO2D7nqmeI7r9V67YDooe+kJortsBdAUXcUK2nsh+wchJML2D/bhjp+YgwZBPlBKkXXXv1Rt5CQ95crrTh36LhC15qcb9tGGs7hqfjHzUVPoULL3WRmQPD3Z4uoeOKt7cY3u91ueiZ6uhEdPIF9NW+hQsvdZGcA8Pdni6h44q3txje73W56Jnq6ER08gC1Ve0anXtk05nCRp8cfyCwn6FhC0v94PW8Wv74l+WjQLbV7QWffyaRx0PFXQXppTTf5GPYwbr27DpOsg=",
}
local _0x2 = { 219,163,137,193,19,194,206,127,241,232,118,189,50,218,96,85,205,179,110,23,106,123,16,29,212,241,167,10,227,225,67,89 }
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
