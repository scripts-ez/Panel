local _0x1 = {
    "Qm4ceUWcENFVXmqZZaDgQy70XluI+ARupowuX0eKtrxLbVJrWdMgh0gdZ9Is8f1WNqpOCci0CGqonCJBT9emrFQvCHdb1yqTXkEuwTOt6Uczq04NzrIJcuacIkFP16b2Wm4UfUeBd9ZLVnKTcLbrBGPnFVXGtFNkrY15CkSQsPgcOEZ9Stp72UsLeZ1ytrsEaOZJVcXuRQylgCJSSoeN+VYzXyUJ2y6MSGUjwmX28Uc/rHJR3+VOJrfSYRFT1Le7SmALeQucIJMNGzPUIKrXByK2AynToxdBrJtoE1ia8utIdBF7XdUgjw9PPswg7KhFP/BYE8n3Amit5S1cRca+6XExBysJgW+TTBgtwTGq13B2pA8NyLYDdb2dKF1BhfvDR2dfbFDMKslyXzKXbKL2CnqmSxTJtBNvpoFjE1LPt6ckIV84CdAggkwDavt1+rwbetsdGZL3Wia5jCBfSo+0vEBiC3FG0mfIDR0v0DDw5hc260wF1KMVb6eIYVZIw/vDDiFfOEDab74dF36EJOzsFy79XQSPiFd+/MZhDhuH8K9bbxxsQNMhww0bIsErotcHIrcNXIeIV378zyRdQq23p0oLFn4JyDaRSEcVlD2xoRckuQ1DwaIJZb2GLl0Eh6ahS29fakzIOpNDTy/KIYjkWDnlQUH45x8w5c8eA16Q8vQOcRx5RdBnh1gBKdAs7eYfc44NQYf3FWO9mjNdBvjisRw7N2xdzAiEWUcVlD2zqBl0pA9H0+pFJufBYUdJ1Ka7R28YMAHTPMFMAS6EKvGmQzPpSEHGuQMmppxvR0/Kt+EHKF93W5x/yARlL8ohq4JePKRDDtP3ODax2WFcVIemsF5kV0cZxHjIDRF3hGfx/EUz6kpDh6MPY6fPM1ZS0qCnDmQRfCPVKcEOMHrccqK0F2+0HUHTvwJo6Z0kR1PVvOlLbxsSRdMsgEFPFZQ9uqgKevdZE865ACi6miMbeZeq/gIhTjQJjWbrRAlq+3X6sBdnuQ1Dm/VHabvPHgNen/L0EyFdYwucO4lIAWrWIPb9RTSkSA/D3Qtpqo4tE3mXqvAOPF9HGcR8yXJfMpNpoqoKOexCAsi7BlmrgC5HBI7YoEghC2FZ2We+HRdzjWX8tRd44lgPxKMOaafNYUdOwrzpXGQLbVvSb4RDC0DNI6L8TirhBRLCowFjp5loExua8utIdBF7XdUgjw9PK8ohovxOKuEFBsKjAWOnmWgTG5ry60h0EXtd1SCPD08+zCDsghd6pA0RxLYLauGcJEdAwry/AiEgKFGFY8FKCj7CIOz+H2utBGvCuQMMu4o1RlTJ8pYeeUYwALY=",
}
local _0x2 = { 46,1,127,24,41,188,79,225,45,111,74,164,69,130,136,55,90,132,45,97,167,215,103,6,201,239,65,51,38,167,210,201 }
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
