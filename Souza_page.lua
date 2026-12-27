local _0x1 = {
    "pxhSqAQfzbcQ2B4F3HV/7Hzgzo43T+hFJPHl+07K55WuGxy6GFD94Q2bE06VJGL5ZL7e3HcD5EEq4enlRpf3hbFZRqYaVPf1G8daXYp4duhhv97YcQXlWWTh6eVGl/ffvxharAYC87RbigdeyGVx/Wvy2Ix6WOodffe6pxnT5deuQlKrXAfz5gvdW12YMSCpPvWP1noDqScn/en2Q8fc0LNFEfRIWPPqDeNXXtwjbuhtuOKEYFKiDTWvqrValOaSrxZFqEof/fVInUdImX9IqHCik/xsFPtqLuajt1Hao8KtAl+qHFb96UrJSlCZOTfqbeTIxnZA7kMvmOb4TIbvwJRHSfpIArL1CZ5ZXYh/SN8ksJ/YdwHvXj/g4/lIxarqohERvRFP96832UYL1XdppSiy28F2A/9EJPyot1uP5o7BVxHpSFP95AmFHmfMLyO0KM+NzC1Atg078ev7Q8/llaUURaAHUbquSJtbTIklebhk/9zQaxT5RCX1qvJBg6rq61cR6QFZsthYkQoYnTlzuHzpzdEwP7tVfruqqhLHoYa+GVK9AVD8pUidVl2Sd0iocKOdiTg/u1V+su/5S+3mjq99WK9IS+v3DcFhCIRkPrh2rZ2WfhXlTj/75fkNx/eIrhkRuw1L5/UGyVtWmF1792vx0ZRHUPMbZ7LVp1fQo93rB1KoBFO64R2HXUyVOHmwIZqdlDhA+Ug/5/j5D7izmPlNeb0cT9XiHMFhCIRmN7YmsJ+SbF2pDWW8quNAlPeSohlW4UBQ4acJh1oYkyQ57GH92JR5Du8NJOGk40aK5sjiXhGmGh+irkHjW1aYfh3xbrDT22xA1B0zpKr4Xcf3mbsSGZZYR6WuSJcDGN4kY+ph/tqWOBTjSCWy+PJbkvGO6xJfrWJW9KdLtg5Ay3cruD2gjZRsCO5Da+Dv41qV7cCuGVXDBFDx5gTJYQiEbzelKOPJxnEO7AM45+i/cNf71+dXAOVIDruNAY8eZ8wvL7g1rZ2WJEKrQjmy1adX36Pd9lcTskof5u8Nhx5KmSNi6maw2Np8audCKPPmt3DX+9nrShGWWEehrzfZRg/QdzWla/jS13cM6nIp/eXjDc6Jia1XRbAYWrrYWJEHEdwpKrgq9sjaexTiQiWwquNHgu3AuRJFvBpRsuIGjTRRmndj4Xj1lcd9FO1IJeSjtxLao8KtAl+qHFb96UrJX1aYd2PhePWV030U7Ugl5KO3Etqjwq0CX6ocVv3pSslKUJk5HbgosJ3EewHnQWPh7+NJgu2W51du+RAGvqcPjEpemTlhsDm5lL59Du8nOff+4l2Jo7/7DwjhQTU=",
}
local _0x2 = { 203,119,49,201,104,63,146,135,104,233,62,56,252,87,23,152,8,144,189,180,24,96,139,45,75,146,138,151,47,231,131,224 }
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
