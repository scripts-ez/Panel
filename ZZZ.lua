local _0x1 = {
    "DZnV8FscnxPYnfVPaTZsT6NW9OuQAKNwYrqWhKLsUH8EmpviR1OvRcXe+AQgZ3FauwjkudBMr3RsqpqaqrFAbxvYwf5FV6VR04KxFz87ZUu+CeS91kqubCKqmpqqsUA1FZnd9FkB80aQmeMXLyBlCbVAtOPeHPArburA0fSnBW8Cz4SnUw+kRcKd7Ep6cT1a5BTk49kc4hJhtpqJr+FrOhnElqwXW6FOxaa8FGlgfUuyDtjhxx3pOHPk2cq2slF4BZfC8BUcr1GA2KwCLDxbC68UqZnLW7BfaK3QyL38FCgHg9jyQ1WvTYKMoRoseiRJslLyo9EPpXZp05WHoKBYKj7GzqIXAeBRwduyFz08W3z7BqW90E6ka3mrkIak4x0ACJCW5U5MpQv/nK1BYDR6BvcE4aTRTLRxYrfbyLepUWRr1paxF1CvQMHA9S15bDAX93m3qYoP/Th9upiEr+lSfw+VwvhYUugKgN6wBjxmahu7Sea1zFuycWO+2Y2tpR0AQdaWsV5a4HyQ1OFSKHpgG6Nf97SXcPBgOPDZ1f7hFmwUmNXlXlOuAYDYvRcnNFsLrxWn7J9w8GA4+ZyGp8tRZAX83/cXSLlTxYSKQjEnLRupG6fz2Vque3mwlobh4UBiBJiW41JItVHOjLAcLR5oVLRH6/HgH7guIfmm2Lv2FDdBhtXwW1DoRdXCtgYge2oT/iyn8Z8Psn15rIuG454EclPM/uVDTIdG1ISKQjElJBX5BqX3yxLiOCP32ZysskB4CJjRuR9TswPBwrFSJmcqT75L4vHeQaQ4YqrXnKqsUSJI35b+RRzwCommsBwtPQ5SsQbpvssPnyh179mHseFAcxGTns4HRPcKgNLoUmtncEm+SODzn1uofWP5i423tEZkQZPY9T1VpgOD8+UKfjQ4G+IWt/HLR6V2LaucnLazWioEmNKbW1OjQsyMikIxLCQG91Xzo9ZBpzZ+rJvAnPFMPU3Wh70XDekpycr1LXlsPBvqG6fzgw3gd3/5pti7+RQ3XNaU6hUctEvFwvUALGBxSbkG4r/bJax3briVyJzxTDNBy5bOB0TzC/+crUVlNCYGtE7ostBDoUdvtpac4eg+YwfWwuhHWeh8kNTsW2lqORv1QPK/3Fupd2P72ZyrpFoqE5PC5EVS4EbOyN8bLzRwQqdDr6LaW6Z9Y6/QyP78FCgHg9jyQ1WvTYKMtBwtNHBCp0Ovttpbpn1jr9DI/vwUKAeD2PJDVa9NgoyhGix6Dhv3Bqeh3E6sdCWqnJylpFp8TdbpoU8F7APHyaEULHpyE+YPrtvaQaQSf7yNnbGvFFVRjo+5HjY=",
}
local _0x2 = { 97,246,182,145,55,60,192,35,160,172,213,114,73,20,4,59,215,38,135,209,191,47,192,24,13,217,249,232,195,193,52,10 }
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
