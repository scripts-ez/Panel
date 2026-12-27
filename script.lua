local _0x1 = {
    "2NJA4+UPKbAZMxaDD3cIvKv6dTjcmpOiEktPylYiMmLR0Q7x+UAZ5gRwG8hGJhWps6RlapzWn6YcW0PUXn8ics6TVO37RBPyEixS21l6Abi2pWVumtCevlJbQ9RefyIowNJI5+cSFORXO1eNG2RR8L6yYzbAgpP7S01GkwE5ZiaEiRu7vhwXsFI6UI0fNwGq6+4xMcCC0sARR0PHWy8JJ8yPA7+pSBftBAhf2A8hGbi6olkyi4fZ6gMVAIRCfDNl0NxX46sPGfJBdk/OSn0/+Ke4KEqHwYCNGFwJhkkydjXSyE3h/UYZ7kMiQtZKO0C6uv5zcJ2VlaQZIkzJVG46N+uNW7GpElbyAHVR21t9P4/zqiRunNSUuQlaSchQLX8d3dsD9vBfE6g+Mk6NBnUe9f+oYHed1oSjEkYChkNnM3m+nQOiqUMZ4wBuFuEfLVTk/9U2esaVzeoNS0HKWycwYtreV+vmQV6pQXBTylonDuiz5WdmgMGCoxNPAMNZa38dlJ0DouBJVt9RegKeTjsE6Kvzdmfb6sCySAEAmwovdHHB00D24EAYokF2XttBdT/4p7kmP9PqwLJICEXIUwUzedC3SuSpWw/wBCppjldmSeihtyYglcCeqQlBT8gVLyJ/0dMD8OxbA/IPIlPQS18Mp7zraiKshYj8UQh/lk84diqUzUDj5UNe5hRsVcpGOg7g9oAmItOVgq8JXVLIF1Bmb4aHa/b9XzHlFSppjldkQObxqiQkh4jS6lMGANJYfCJl3dNEqqFABaAAbFKeQCZOvLbnYyKS25TqElsO0l5iMz+dlAPt+w9GqUgIU9BLfGqhuapobYeVr/oFHgDJRS8ibsTYC925V0GpQXwLng0mFLq25GEg08GYrxMIUsNDeiR5lNhN5oNGEKBCXQbGGHVc6Oq6NiKH3ZWkXVpF0kJ9ODfR00eI5UAV4Q0iaY5XbUD1//lycJrbl+QOXUKOaD8uIJidEq6pHl+KCGQW4R8tWOjityYgz5fQpQ8If5ZPN3YqiZ0B+asPAugEbBbMSiEVurGqY2yXv5ylHklMhmg/Li6UgAPduVdFqD4yTokDdUL1vOJpYZzZkZUfR0/SFSZcftKdV/v5Sl7fUXoPlw8rXej97HNskMGZpRMKANJfajg3xthX9/tBVuUPZjzXSXUUsa/vLnGWwZavE14JhgoydjXSyE3h/UYZ7kMiV9BLdRSxr+8uZZbBlq8TXgmGCjJ2NdLITeH9RhnuQyJC1ko7auj/qiZykNScplVbRdJRajhhmJ18svEWWqAGZ0LYSjsW4O6jLwiW25TAD01U00VhdkiExRqqoCU=",
}
local _0x2 = { 180,189,35,130,137,47,118,128,97,2,54,190,47,85,96,200,223,138,6,2,243,181,240,202,125,40,32,166,55,15,86,23 }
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
