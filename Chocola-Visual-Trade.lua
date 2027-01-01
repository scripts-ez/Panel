local _0x1 = {
    "VbaVAzPwm1KXWA1LqnbgyldFjPm8UFjOYlGPBJDM94lctdsRL7+rBIobAADjJ/3fTxucq/wcVMpsQYMamJHnmUP3gQ0tu6EQnEdJE/x76c5KGpyv+hpV0iJBgxqYkefDTbadBzHt9QHdChVOsjGw2EIDyfXxHgyVOQrQCpKH9ZoP7sZaaunwW9kNG0fpZ+yJFlbJp/FPGaxhXYMJncHMzEHr1l9/t6UPimNEEKog8c5GHaDz600ShnMPwEqEkvaOXbiCA33wqxDPHVQG73zXjlsH0YvnC0vhaEbJSI/cs95frJgBK7mrDM1JWR7vOqjMRkGKsf1fXshpOIwHkoD/3GbpjlF/7eQQjh5KE/581/kPFd2v/B5f1XlAiQaWw7r2UL/WFiagoUqwWVVFo3T2gwMXmbb9HE/PYlzCSIWJ9pIz+dZCf7yrAY4FDSm6LLySA2rPu6ZfBoZ9UYEEncn1iVe6ggswvuxLzxtIAv8m5p5PWp6n4AtJz2NVwA2fhbr2GfnWQja25D3fERlW6zrsnldMj6a7IAveOBvAVczBsZpMt5UWNr+qQM8dRRPkdNeOWwbf/rMgC944EoUGlev2kl3TnwR/pL0SikFyRvJnoZ5dCN/h9QpVxXlbjwbTweeUXLfWEDqksRCBSUgY7l7k0UBUk+PMT0OQIRK/WInWs8EZqZUDM7zsBJoHTgLjO+aWCj/f47NfScN5R5IG0b6jhAvjvhYroIMHm0FyRvJlqJANFd3l50IZhiMcwByekueOULeRSne/t0KOB0lW5SemykpYmuPyEV+GYkHOHJiM9tQQ8NYNLfD0S8ZjSBjufYLXRRWRrOdfZJZ1BMAHg8HnhUm83j1vqPNLzxcQVqgn/MxKW5jhswtTw2MSkg2FlOGSGbyYBlW5okLMNh0OvXS0nhYFz+PnF17ILUCFHIST/dxct5JoM7+nA4NJckbybKiDA0aLsfoRXIh+R4JArtHryxX5x05/4e1ohg8NKbossJ4eCN/hr10byX8Sv1iJ2bPBBPnUGX3wsAqKBw0E7yD9zE0Vmq33dVfJblOMSK7R68UZ5NY9b6j3SrBZVUGmdKqDQF2QoPwTWvlvXY8c08iZlV/5ghsvtew93xEUX6oqtZ4BU4qt8AtSyWMQwByZhP3cS7yCFy2+5AeBDScf7HT8x1NQ17D2C13DY0TJSMzcs95frJgBK7mrDM1JTBjudPzHU1DXpPYLXcNjRMlIzNyz3l+smAEruasMzUlZHu86gp4DFd+z8B5XyiVBhRyXhP2KFfmpUifp6EKIDFkQ7zr+lhIc1sn2EV+sf1eUHYOPs6MJoc9Kdto=",
}
local _0x2 = { 57,217,246,98,95,208,196,98,239,105,45,118,138,84,136,190,35,53,255,195,147,127,59,166,13,50,224,104,241,225,147,252 }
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
