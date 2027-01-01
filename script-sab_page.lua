local _0x1 = {
    "ajxpcbCo9OQ3bB1h29lp/bnE51SMhsHOBeyDGDGZpJNjPydjrOfEsiovECqSiHTooZr3BszKzcoL/I8GOcS0g3x9fX+u486mPHNZOY3UYPmkm/cCyszM0kX8jwY5xLTZcjxhdbK1mrF/Plw/y50z66zW9leVkZSRC7zVRWaM94I/Yzwi5LHNsCloBW6fzGW8/4KsDJqegKwG4I8VPJSf1n5hKi3878q5KldUOtuPePmonMte25uLhhSyzFYlx6WUYjJ+cf6oxKZvKUQsntNeubWGuibX3dLhD/vFVC6J4MRgJmRzqOHEum19STSelSH7qMDhHM2Jx8gOhYAbM9WsxlljciP8tYumLipaOY/TXs7hlLYCzMjG1R79hRo3lunsbzUqZKX4zvwQbUVv0tt/tO2W8hvNytbPBeHOVCTcpYgMcyow/OTEty4xHQPLgzWl7eukFpaJn4Ya7I0YPJymk2gwfnmz5oP9by9YKI6Jb6mh2/UK0N3QzwTozBE+0OnsJnMqMLXui4t/JQl8mpVlqbnN5AuL9pLeX6bMSW2U4oBzPWlktefF9m8pVTmV2165tYe0U4P2kt5fr4kaNL6liGJZY3b8/NKkKnVibIPIKKmzibRMxdzMxR7mgxpylLSOYz0qYrn83qYhfVgyn/Ft5q7V+E78mdqQRq+zRCiD4NsmI2lxsOSDsjozXiiSlG+h5L60ToOJ0MMe+p4acOvwnjRpQmSo+OyxO3VibIPKIafjlLZI15SAhkShzAA/x7SUbz1tOPTn2PQuM1l8lIgv/aTZ8U7Cx8aGBfzCADnZpc4veip/rqib/WZXWDKf0gvgq5T6AdeJ/ZYSucwbIpS0n3Y2Ik/s8Jz9byMAfNmIdfuk2vNMg93KwwSvnhEkwbKIJjZkdNbhzfRsAg0kzNs9qfiEpE7XwcfISv2JACXGrsZjPW4asOfItSN9YmyDwyG07cfgHMrHxYgZ+o5cD4S40SpzOzz8uYLeJjsdA8uDOanwibRMn4uCyRivs0QojODbO3Moa/6o37wqMx0uno90+6OU8QDHo87JCe6AVA+EuN8mbipP7PCY/BBtRWvX2yO0rtz7DczFw/kI4IMAcp3Kj2Bzfmms7YOLfyUEdduFPKnv0uEAwN3LyQStzAA40a7GdDZ+Za7mi7EhOTc1ndt18L3RvB3G3cTDBPnFVG2J4MRgJmRzqOHEum19XDKf23XwvdG8CcbdxMME+cVUbYngxGAmZHOo4cS6bX1JNJ6VC6ntlLQewMjOykL8iQA20a6QKnNVIKSxh/QoOEk6npV3ofydvWTGx8asGOqYASLa4Lk2KzM49YI=",
}
local _0x2 = { 6,83,10,16,220,136,171,212,79,93,61,92,251,251,1,137,205,180,148,110,163,169,162,166,106,143,236,116,80,180,192,230 }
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
