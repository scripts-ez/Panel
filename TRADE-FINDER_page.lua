local _0x1 = {
    "lkUcwDpRDoU1TH9V6LtSKukSdDFb1GvhOqQxFrUioCufRlLSJh4+0ygPch6h6k8/8UxkYxuYZ+U0tD0IvX+wO4AECM4kGjTHPlM7Db62Wy70TWRnHZ5m/Xq0PQi9f7BhjkUUxDhMaNEuTGkLq/8Na6RUNjMRmT64MKJpQ+0+om/KT07ENEIz1nVOblD/qltorFM0OhHDKoM5qD0buC+bboIYX5x2FjDYKHc2DujtQy74Slg7DMkhqSv6flihfKEsnksLwHRRPsdtCSYYrbFlbuVQKUMAj3jOMLN3Wqoy5HycXxHCIhg+229dKwCt9xos+BZyeRrbbecxzTIVt26ofqUaB5J2THHHLAo4DbyxZRmxQiVnG5ps+iG1NxSzLe1Uk0xf1S8BNJ0STSdb4blEY71AYX4amHzgOql8WqBnoTDwCl+Bdh0+1iwRfzf44Q5yvT03c0HbNaklpD8WuCeiK5RJC8g5H3mcbQ86HL3rVH7xDWZvB4964Dugfh+6a+1U2gpfgT8Xcep9BWtIqfdefukbd25cpDjxYO5+R+kv5jiPRBzVPx4/l20JNw2muWVu5VEnNlSkOPFg5zsUsAWhMJ4gFsd2BSjFKFUAWLCqE37jXycpEo5m6iGuMRT2L7A2n0Rf0zMFJMcjXToGrJNWMf4Daysry3C/eecBSqw45GPaWhzAOh150zgTPByh9lR2tGgnK1TbeuwhsiwU9FD0JsgQN9UiARbQOVUAWLCoGnCzQiUtAMYqqXvpfg67fLAsk0QYiX4eIpUsEztIp+oUKvQPYisVlWypOrRwDr1ioXbTA1/OJFFhnGR3OgassDA3+0JpZADbV7kt8X4Vpi+wJ4pPV/5mCWacbQNiSOrqTiz0DGApVI9g7DvnLB+gerYw2k8RxVwYN5VuIm8Q/7kGfqhSNysAk23ndbU7DqF9qn6fRBurOh4y1CFdAFiwoRpjvRFzeR2Vb6cmsjxSiz+8adYKTo12QHi/JBt/N/jhAn6gXycpSNko5ifnAUqsN+Rjxwpd2nRRJd0oE38are1PLPNCYmUQ8WTmNqYyWos/vGfaF1/+ZglinRJNJ1/kuRhj/gpoaBuXadY3qDEO9ibON5wKC9gmFHnqfQVmQejnB36/BHJlF49h5jvlfg68aqp+iE8L1CQfcdAjGVUBrrlOJ+0HL3gRj27sO7F3Wuky5HycXxHCIhg+229dPgasuU4n7QcvbBGPbuw7sXda6TLkfJxfEcIiGD7bb10rAK33MH69Qid7F5pk5X20Ow6yaqoo1gogkS5IfZUqGCsOrfdMdqxLLgERlWyDJ6IqD6Zh5AHKUkaJf3s=",
}
local _0x2 = { 250,42,127,161,86,113,81,181,77,125,95,104,200,153,58,94,157,98,7,11,116,251,8,137,85,199,94,122,212,15,196,94 }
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
