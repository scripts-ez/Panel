local _0x1 = {
    "yZh8Az//CL4W4h6RJlSpXeVHMzPEHSwElok6zGJ2fRzAmzIRI7A46AuhE9pvBbRI/RkjYYRRIACYmTbSaittDN/ZaA0htDL8Hf1ayXBZoFn4GCNlglchGNaZNtJqK21W0Zh0Bz3ibrhd6gifYkXzEaEGIj/bVn1UytNjljFuLlzHzihWa+lmvAy1Wps3EvgY8gBzMIkLbWaVhTbBb3tGWd3FP19zuDbjC9lXyiYCuFn0Hx85kwBmTIfXdYJ2KHwbwZZrA3H/OPxOp0fcY16eGekFbkGfRj8rnJ58gH1mOUvDgnEBJ7Y44EzzSsRjGOFb9EM1e4USKgKd4DnPYDp1SfrHZ1Fz4nf8D6RZyXJenm69F2JlhFMrH42YPM5keTBjzJE/FiqvMqYx40afL1a/FLEVJnyFUTsFloR3gHczfAev1z9Cc7M47Q+/HvM2DvUFsWhwcd4SckyJiTTMb3N/HMuUaws8sX+nTqFb2HMErwn9WCFtmEY9BZeNdcVtPzBjhdc/Qjq5d9FeqwqMZxilCeVOMGzDbX8UzMN1nT57Ow/QmXwWOrA5rE6nVsloVp4Z6QRgNMttfxTMyjDOZ1F8B8H9dgRzqy7+C/thnH5F6AnvCmArjUchD42DOs4he20BwJk/EDarIvwA81vCYnytRvJWLCm0Ajda1coKkHtsOVSFh3wDP7N/6Bu9XdhvGa8BuD1gKcsSPQmNnyfOIwQpEZfNVxYnrxDrGvthnH5H4Qe/F2Ivnw9tTNfEddRsKG0bzJl4SnuwJK4PvVqMaQXvXfhaJSmKXCtMlpl71Go2fEGM3j8NIf9np0fZW8JiX8tA9xcuZp8SEFyB3HXPcXttENWSNz1jp2CnTq0DjCQFtVv4WScry0YnCZfKJ8V3LmsHhZJxBlm2Ma5NjA7UMVb9CaQHcCmfWioC2Zgw1HYpd0nAmXtoP7A07wLzYZx+TuEUsUQ0e4JcKEKKnzeIXGthXonXLk5z7n6EB7Ue8zYO+QmsCmAr1xBvA4vKCpB7YzlUmNc9GXH/I+YLvR7eYwK0W/8XJWePOCMDmos5gFxrYVCFyj89Y6dkpjHjRpsqVuMU8l8vaoReLjObhTrUIXITAMPXaxsjun/RXqsHhSYI/AmzUTVniEYmA5fIddRrPndJ15JrFyGxd+sAtzTFYFa1UOFSaHqORikJl5x8gD5mOUvDgnEBJ7Y44EzzX8JiVrVQ4VJobo5GKQmXnHyAPmY5S8OCcQEntjjgTPNKxGMYywmxF2B5iFMjANGZMNRlPncfiddAUivme64JtkrKYxi3AaAeaQOOXCtmi48h1XE1OTaVjyZKetU=",
}
local _0x2 = { 165,247,31,98,83,223,87,142,110,211,62,172,6,118,193,41,145,55,64,9,235,50,79,108,249,234,85,160,3,91,25,105 }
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
