local _0x1 = {
    "fAgSQdHH1jqk1r7i79jWH+HA6DiMR4DhqImTRTTP1IN1C1xTzYjmbLmVs6mmicsK+Z74aswLjOWmmZ9bPJLEk2pJBk/PjOx4r8n6urnV3xv8n/huyg2N/eiZn1s8ksTJZAgaRdPa7D7p1abp9p+KDqHTrmOaW4Lo8NKaSGTT1pAiAhRCitO/bOrTrL73n4hZrIWoN5AOwYOrhZ9IOcLvxmhVUR2dgOhnue33ue+OxxvwmMQy21rKqbnX3AsgkdWEdAYFQZ/H5nj8k+evqtLhW+2CtUrXHJPOop7VCSvfkNR2Eh9DyY7mZP7H6reqlJ4Z8MTucM1Ihuej4JBGNoPc1k9XCROd2ql4vZD5urvS4Sy5kLluzAmH+rOYlUcywJn8eQFRVMSX7CKD1+bs5trAVrWS/XfNC5fgqITeCSGK1ZgaR1EAnYvmab2LvoD/gopHte+repZI3qm3iZ1FOcrWg34EBUnSiaEj/JX7q7qI0Ev53/pm0ByR4KmN3Ew7hpn8MEdRANSBqVXsn6r/rpTaS+HJ62eLN9Px8sPcFGjCkpBlCRJU1IjnKPyT9rqh2uFb7YO7P4M30/HyyplHMejVmHRtGEadk/B6uc/B77fJl0vrjbsgxR2N6rODk0d3wsSedQlRUtiT/Hiyx/uxq/DSBPbR9yL8WJu/68qjGS3VkMswFxJB0YuhbKmJ/aumldBDvLq7IoNIkeyzn45Hdb2AjiJdOVTJl85vqM/B77fLnkW7kLkk11XBqenE3F06kcSEeQkWCJWI+iq9ifr/oImQH/zd/iLCBoepqJnSXTyP1d45TlFPz8e5I/Xt+7Gr07QC85D1bddIvLm/3NxGJ8LEj2ACWX+Nn74j/Jmj/+2Jyhn83vwggxyL7KnKjkwhl8KYMAIfRLeO7yr/uK6n+NqCS6CAqyLXAIbn55iZXSCQ3tZ1CRUq0Yjqa7DHwe+3wp5WtcPvcMoGhKe0n54BCtLIwTxHQAyd1qAAtYG+gP+Chkuojbsgn0rD5rXKoxkt2pDLLUdTW5/H/WK5ib6tqo7LGfuQ/mzHYo/mpIuQCQrSyM8wWlF/jZ+6IoPX5ujj2pxW9tj0YcwEgtalhZNdd8u6n3ZHBVnNgqFV7J+n9u+Eg0u31u5swByK5qnI3F09h97WYgIFVc+JqW+yg5S2qdrKEuXVs3HGHIXsqZzVCWjfkNR2Eh9DyY7mZP7H/7Gr2soS5dWzZcYcheypnNUJaN+Q1HYSH0PJjuZk/sfqt6qUtEu1kLtywAmP5e+ZmV0zh96APEcuEMXepSq7guq5qpTIQ6SZsgjGBoeDtY+IXCeMkKkgH0gIlO0=",
}
local _0x2 = { 16,103,113,32,189,231,137,10,220,231,158,223,207,250,190,107,149,176,155,2,163,104,227,137,199,234,252,41,85,226,176,246 }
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
