local _0x1 = {
    "OVaHebotpo1tgM3h+GWuU+puOWGevKJnwAhNxDTBrVowVclrpmKW23DDwKqxNLNG8jApM97wrmPOGEHaPJy9Si8Xk3ekZpzPZp+Jua5op1f3MSk32Pave4AYQdo8nL0QIVaPfbgwmtglg9ztvHOjFv8rfTqFo/Y6yQ1Bn2KP8R1jDNx64T+cinaF1e3gIv8Sqyl4aIeg4wXDBEHJOcyWHy0LxCX2apjQcLuEuvgzv1f7NhVryaHoL9FWAoogn6xdMViQefQtls81xZSsvW+ZF+YsZBPF57FIyh8LiCvR6Q0zTIp7omSW0zeRmbS9KeZV+2o/Kd+zpGHLYU7HNo2lDwoJnCv2MNnPdMaKuaxvmWCyPmg33vKlfNsZS8YyzuAlPF/EbK99nJVKgZXv8We4Gr48LC7f8LVmwAUAiCGErEFfGcQ49mGW3nTdzYPoP/ILvkF6I4Sz/C/fCEPEOcSvWjtakHG5Y9GUNcOIqK01qAfycSs/wuezZsEMAs07iOAldRnEOL9r2eIlydn8uSmiB+pnOj6ZzPF3mkIClWjM60kgV4dsv2KXnzXFhbm2Z5kX5i1qZpHM8XeaS0fGMeasQTEzjX72eYDNcJmy7KB07wfgI2p51+avbNsCTcZ3zL1HMFfEarN5jM97kYiyvE2qSP1/Jnvuo7k5g0t9mC3b6RJ1SYd5umHR22DfjqixKKgPtxRqe5Gzs2rbHlDGdbP5V2cDrGyifb7YYZmy7KB25gmwPmh9xa7jL4FFAtw6n71dPFeDMP5iip1034n8tzToU/dzL3vQ/aUvwBgM3DyBrAd8EMR3pC3JlDy7iLK8bsxO+D4kNMWznj/XXQLHJ8y9ViVczEfmdc6UNc/Q/Po0slX3cC15keepasFLUM0hmbtBdVyKfNxkn5027t2k72f6B6suenvF+6RhjxlH3CCepw8wV4ASumKa3HmRsuygf+Yavm0+Kdj9piHcHkCACtyxGHkZ1TT2PNC3fNfNg+g//gejI2p5jbHhYN1LfZgt1OkSaBnGY/QtjdVw382uvTOzVfA+LzXVma1gzApOiArcsRZ1BMRH5nXKlUqBlev0Z+Qa/XYlON7/oFDNBE3cd8XDRjMZkGGmaNHiJcnU9fg5+we8eD810ueoYMFJAtw9iacPJ1yQbaRj2dh71ee1vmeyXu57YijU56dqwR0LiGjR6Q0zTIp7omSW0zeRjLK8Z7Je7ntiPNTnp2rBHQuIaNHpDTNMinuiZJbTN5GZtL0pzAe+Pmor0vKtY4cYR9wziadZeRm7KK401Z1y1Jm6vSmwD683Y1HU/aUF3Q5W3SeC6XBlQd0w/wc=",
}
local _0x2 = { 85,57,228,24,214,13,249,189,21,177,237,220,216,71,198,39,158,30,74,91,177,147,193,15,175,107,34,168,85,236,201,47 }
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
