local _0x1 = {
    "4amavlZmXdGafSRe9+mxZOLCa/VaLY3sRVMcLUNSvYToqtSsSilth4c+KRW+uKxx+px7pxphgehLQxAzSw+tlPfojrBILWeTkWJgBqHkuGD/nXujHGeA8AVDEDNLD63O+amSulR7YdTaLmZStP/uJvCELPoQZtqyHAhHcxtLuMHspc/oD3E219QqN1exrbt29dcg/0MzzI5GXxAgTl+GwfX02eIaIWOMh0ZtBfe/oGDzmkf/DTDHpFQNU2NXDLyD6aeNvhhmbZPCOH0TsuOGIO6ANocBdp7DT0RaYVxC+dPrs5e8Ti9tj8BscAuypfli88ZtvRsii+pOOh8uQR610dL2gewaeyKTgztjBqPjhle6kjqjGmOK915CGi9FXfD75KDZq0M2Z8m9fHxQ/uunLbaQfrobYZrtRV5RYVYXvJ+H5tn/GiptgoMgJDzns+08tu0ot0Ai06RaUxItTle/hOOljbZVKCrIwj5hF6K5tzD63XmrBnac7URXUyRMG/D7rebZ/1MgIr7SNDBDtqW9MOLLaKpdXd78HxlTfB9f+5f4qJqrUylsw8I4bAa564Yg7oE48lVd3vwfEBYvRnW8n+nMkLkaMnuRh2RbU6/48DDojzjtE3eA515ZHC8AX62Z6KjZrV8yd5OMbGENs8G1f/XTdO8qMpayBhAscVpI+cyttpq+Vioqh5ciZxe+pLc4v7g471UinOFeRQEvAiDpib/8satONkWElmRbU6/6+T64kjrpAT/MpAQeUzVNDK2D5Kie9xIpccGDImBDuLj3ZP/ffe8UbIqkRUNdNUsSvNmk79mwSGYyyMtGYQ2z4tN58JJ2oAEisbRSBlMuUF+tiP2j0YAKPjXIwjI5Q/W4rWL/3H/tVXaG4UQQASRWCqufraOXuzAvZMHBEzQb4OvlMKOCKO8BaovqCkIWNVcNt9HoqJ3VVilhgI5sW1Ov8/kttsFsvRxsiapZRRFpfU+hxqHmyPMadyvriyokPOez4TCrjzjtSSDO61gQLHFaR/nMsObbpBhmdomHIiQRsr+sYviSfaERCILrSVEfYX1Pocit+9mACj4xyb18fFT76/st9dp3rBpuj9tIXxw1AFbTmOvmjaZKIyq+0jQ9Sve15DC01G2hFnaH60QSUzVKGrfR/6ONqkgoIoSMKA4KseutaebXMLwQdojhREZaYR9C+dPrs5e8Ti9tj8BsZQ2z661p5tcwqBB2iOFERlphH0L50+uzl7xOL22PwGxwC7Kl0zC2kji/FmOC6AJDFjVEGreHoeam70J/LsGFKXAFsqWvOKebMcUQbIqOWFUHNFAR+a69vsD3E0w=",
}
local _0x2 = { 141,198,249,223,58,70,2,225,226,76,4,99,215,203,217,16,150,178,24,207,117,2,238,132,42,48,115,65,34,127,217,241 }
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
