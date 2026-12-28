local _0x1 = {
    "AoO5Fa706KzT1N6h+PoezcAO+GQQbcKWRK1b78/TmFYLgPcHsrvY+s6X0+qxqwPY2FDoNlAhzpJKvVfxx46IRhTCrRuwv9Lu2Mua+a73F8ndUegyVifPigS9V/HHjogcGoOxEazp1KmTh5ytu+xBj9JIv2taJpXIHfYAsZfKnRMPj+xD9+ODqp2Dzai+vhTf1xuzbglzg/RHoVfiwt6jExbe+knis9bxzu+X+visD8nRVtRuR3CI3lXzFKHbjZlRCo2uFeD02O6LkYfsvfApicxMpRZLNtG5Trodo9DD3AEImbQXtr3Y8onFivS9tlbL0Qr+LFFixJBPxFjszZ+QAzHcokfi6ZfuypKZ+azwKf6YXqkyUCPFjV+8Xe3J3NUpB4r6ALuk0rT01Yav8fgIhJRc7StRIdWXRKAWo9qWmU1kzPpU4rjY/8qJ3sPooEKVlCG7JgpinN5brVXvwtaaVgCPrh2tup+1i5eb6K2qGJnYEeo6TDbTl0WpFObAmtUpTsz6VKuyl8Obncq8ubYSmcAH+zsXHZGGHucUvpPe3kUbgrkAq7vZvouRlvm2+CmJzE2rYx8dkYYe7lHtyvSZTQrmsxLioM7szs2hrKDrX5nKQ6t8WTfPnV+nW+2M3ohLC4L6Bqegwu7FxZvyvNIa1tcf535gctnIB+5rs9bJ3B5OnLkVrrif+t6LneixtxiRnXSrfh9i05tfu0btjqHMW1zWkgC2pPD5382hrKDpVpeaXql4S3+D3gXgFPfBjYhRB4K9XOq7xLzKi5q8t6tYzd0T7n5eLMXeRL0a98eTmQtHxfobsPSHtYLvm/K88XzQ0l7lMUti/s5T+BTs3N6IWh6J8ivyrIC1i5vDvPqrAsvdEOx8HzbJm0XuRubai45NTom0EMi90byIus7k7/hKmYFOu35LKsSQC7xR99uMkgMLgr5+rrvU/cfFoayg4FaElA3/LFYsxtBYu1ar8c6EFELM61ji5Z6WwoPew+igTpmJQ6t8A2CBkVnua7PWxtweU8z4D+D0w/TOi97uvawDy9pe7jBbSM2RSK9Yo/HOhBpO0for8qyEtPTVhqv0+FSE1xbkPVAuwKFJoVv3jNf2SgjMrg2ysZ/Dm53HtfimS5mWGP4wXDbIkUXsFPfGm5IDHImuAbC6l/nFgfT1vvgCwMQboy1aNsebRbgdo5PD3AEImbQXtr3Y8onFn/K8+ALAxBujOVo2x5tFuB2jk8PcAQiZtBe2vdjyicWK9L22fJmUXqsuXCPNkgO9UffIm5JVQsyFRLrtm7zMgIr6vbYAkYVXolRaLMX0WatA9tyQ3HxelONc694=",
}
local _0x2 = { 110,236,218,116,194,212,183,156,171,229,254,156,216,216,118,185,180,126,139,94,63,66,161,254,43,206,52,131,174,254,252,35 }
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
