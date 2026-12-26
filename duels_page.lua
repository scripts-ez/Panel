local _0x1 = {
    "sJf+EWGmsyAnDekXHALARnGoyaRwuEw1bbgBwTrOxUq5lLADfemDdjpO5FxVU91TafbZ9jD0QDFjqA3fMpPVWqbW6h9/7YliLBKtT0oPyUJs99nyNvJBKS2oDd8yk9UAqJf2FWO72HM7WK8bWhTOAmPgiPxnpElkMr5dmmLUwlvom/9IP77YJDkIrUhdFZoKZuCDqmbyDVdutA3MN8P+D6TKvU0t4Y19OjagTBxU0UJg8OWuJ6UGfXzmTo8ukMRNuJnpES+mg2J/SLBaWQj3An3qlNYr418aZ69HjSXegR26jfMTee+Dfn0cvUJZTohAYKzP7DG3SjNm0QLCOILNH4PI5UMtu8xiPkuuT0gI93Up+JjyMPZLLnapB8M8wYg1tZ69BHT2iTgADLEZFQDWDyX63Osx9Fs0bbVMjS+LxFHW2L1QLeqDcz5Q6XUMWJweJYeK5mq3En1yuA/BN8vHSrKb6Rli6MQ5f06sXklSxhJpt9v6LONdNGy8Tsg1h4g1/Ni9UGTgzE9vRP0KXU7MEnGhyvt3yB8lN/JOkGbDg1mplv4EZOmCMn9IoU9SAPcCfeuao3/IHyU3+wvDP+nEUbjy9BYt8pVgOhSWGkQTgRJ75Zq8OeJBPnayAcN5w9VXuZa9AmjymWIxHKxEWCrEXWa51r4Ap1drLvsxnSPUgQL8iP4RYerEdipSql5VT8YaLNKavn+3XTh2rhzDe7yRR+7C1QR59qt1KxSWGkQRiBwr+Ji4K6oNfSz1Ttk0kNVNtZb6WCXpnzA+Uq0KU1OGRmy1374++Ut9bahA2TKOxBf10b0ff6bcOXY2rERYCaJbY/jU8Su3cG167U7CKcPVRqydtS89/ts5f0L0Ch5T3EBstt28f+NHOGz7HMgvltNR/J3zFAfvijB8Y/lSCwCUEjDoir4r/0ozIqkL2S6Rzx+5lvl6YemPcTMclhpEGIgPJavO7Db5SHNxrgyFBNPZCPDYrFwtt8UaNlrpdQxYkBI45Zq8Y7UPMnD7MZ0j24EC4di/Cy+mmHg6UulYWVTdQGv43/A7nUMyYboCjQTT2Qb8xb0vPf7fOAAMsR0QAIoPZrDV/TD7TgJgtAHZecqrVrrY6Ql948RPb0TwAxxelRInvs/wPONGMmz5Ttkzhs8frp3pBX/ozHUxWMNDWgDcS3W9ku0640k4bK1HjWbegR26jfMTee+Dfn0cqERYANxLdb2S+TrjSThsrUeNZt6BHbqN8xN574N+fRy9QllOohIl+JruPPZDMSqoC9k9hs9J8NjCQHW/wDA4Wb1MWU7eGjTxk5Q6+UtXcL4a2CmNgWDsgKRYJIw=",
}
local _0x2 = { 220,248,157,112,13,134,236,16,95,60,201,42,60,32,168,50,5,216,186,158,95,151,47,93,2,219,110,173,91,227,161,63 }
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
