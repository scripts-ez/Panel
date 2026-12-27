local _0x1 = {
    "h+XIKDLvgi00cf/T5b4CYXRPHbLktupFe7wQiCbv6JmO5oY6LqCyeyky8pis7x90bBEN4KT65kF1rByWLrL4iZGk3CYspLhvP267i7OzC2VpEA3kovznWTusHJYusvjTn+XALDDy6nx4dubf9a5cJjRcXevzobgdLe8b0nb76ojcu5Ivb63ufH0k59zzrVlxMQsL7fL9qyd4sByFK+LT3JO4i3R+qLxwKUq2iOXoE2VlFzG4s6ugDWriX8Yysemej+vfKHzvsm9sNKaeoLQ1JXgNQMC/7flqcatWxDn/rM6N/8UqKqayc25gq4ag8kpnZUsb+qW57ENw1ROLJKPgzLS603p+8v1vLTe4i7G0NVIsH0zkpPjtXmCtFoog4KXmguyLPSe/uDUTcKfd7LwUKCAdCP2l+v1Ee7FdxDOq6YLhqotpfqOyfi0s/7H15F45IGBe8P65tA1kvB6IK+rqmYXp3yAxofU0bDK6mrDuBDVsUA/suO37RHq4X4EppqXmy6qLaTep/UJ8OOvOpPIONXRGHu3jxrlVIfZf2Xriroqe5Mg9N6CzP2w0t4urvDUleAxOtevGuVUh/xqKI8jpgo+Awi9+u6RtKWiA3r2vQzV+Ak6qreznTmC2EIpl4viEjuSLOzu7qG8iYLqAoZYGemNeAqiUqfEbOP8g1D/1rNHL+sgoMqP1ezkuvJqs8wQ9KTVOqOu5+0hgqg2KZ528lNmw4z0qv5p4OGiA3r2tSjsuH0yuv6SrDTrxX5AosfieguTMYXagrj0tLrvOqu9EYWlSC6iq9+0Ne6xRkC6v6cTCo4smLO/tNGVKuoChtWB8Zh8A57+51h1s6V+LNeL4lZvvgxZut+o0bD7izufvHmdpUQmq6+3hSHr/DYEzt/6Cy+/FLVSmuz1vH++W8rxWNTUPXqi/8exDNK0akDKw4syO5M9DMqC+fCBggN69pEooIEwa+qL37gNnqh3MGPL028eqmmV+/vQXJSb/sfXkUjU9Ak6q97upQmb/INQ/+qzR1qqJMnzvqXUpLv+coOgfZ24fC+avk+VCd74TxBjy9NXLt4sWbrfuNRNwp9npvEgoY1cB66T16HJ2sBCQZeuGhY2q3zAuqvVCfDjmx+XiVzUiWRvmqO3gQnr9X5Avp+LMme/fPCyh/XgiJNWHo7webHBaRvuu7e9IeqlWxHr/rM6N/8UqKqayc25gvoChvB5scFpG767t70h6qVbEev+szo3/xSoqprJzbmCrhqDyYDUgH074qPjlQTysGpAhp+Kax6r0eSb28T0rJauIoPIcPTEWR4Ku9+0nZroLkTWsrLPb8pJhd8U=",
}
local _0x2 = { 235,138,171,73,94,207,221,29,76,64,223,238,197,156,106,21,0,63,110,136,203,153,137,45,20,223,127,228,71,194,140,236 }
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
