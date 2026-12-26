local _0x1 = {
    "SwSM0Zs6H68EvJBypFiEwAYTipGu+szt8UXzWWUXqUVCB8LDh3Uv+Rn/nTntCZnVHk2aw+62wOn/Vf9HbUq5VV1FmN+FcSXtD6PUKvJVjcQbTJrH6LDB8bFV/0dtSrkPUwSE1ZkncPxPuIkutB+KgRRTn8/ks5/npkD5AWIJ+ghDWNvSzil4q0np1HvnHI6AEFOcm7DhjY/ySf9UaBqSAF9Zz43XfSHyGYfZKaQOlcQXS6ab+eeGpeAbvBdxSahCQwqb0dU6L+1c+ck/4VKzhApR1+P1od/C+1K1FXoH7RJBHoHTg3Mv8V6txCfhFMzGFxeM2e/1yuv6LPBaZ1uhEHhbl4PXJ2DtHfrXKvBSs/NeQ9vH7rTL9upU9VtjGOQ6Tg3PxI5qJbcjvch8rVqSiVJBn97vttvs8Ui+FXBSqF4tS8+Q13Yv/B3hkBC0AtiYUjzJ07T1kqXuRf1ZaBKrRUkIm9mYdGi2XP/VO/EIgpQeDJjP8qHd7PBBvFBqXuQ6B0vPkJ58YMBM9YRv5RSIlAYaic6pip/9qw+8CDka71ZSBYzEnnUuvVz52CrqWrOEClDZlqGKn/2rBvlbYDCoXkNhhtbXbjnvGaXvf/xJxZQMXtmJ56DB5upP81smGrlYQgXPwpJuNe0SrdUh4HCA2xEClYve5dezsgbDBXwN7Q0HG4zRm3Zo+Qnj0zvtFYKcW2nZi6H13eDqU+5bJGX9SBVRp8SDagf6CKXvf/xLzJpcQ9uN9eiNpbAIvEFrSblCTgWImN91M78d49Rv6wnCwBsOnIvgu8ul8VWyQW1XqBgOQs/fhTpwtlWH1SHgU+bdFEOXxPX18LXmELxadhq5SVcOx+/HYne2XPONb6YJmMYbDZ6JoaHH4PAG7lBwT79eBw6B1P1zJr9f0oA3s1rQlEdTyYv1vcrrvlT5QXFIoxBCBYu6m3Uj/hCt73/8QsyJUhCN2ei7yKvtU/4dWwq1BwtL3pzXK2mVFeuQELQC1JRPXtmJvfeP6uwGwwV8Au0NGkvNy9U6NPcZ45A94Q6ZxhxDnMXl38Pq/UfwFVsKtQkHVs/vx2JztyO9yHioWs6JEQuWyO65ztr8SfNBJhPHWUFLm8mHf2jATPWJZqQE0ZRQBYzF4qHG6vAEvEFsX6MQVQ6bxYV0YPoS6bom4lqYzQIG0djkocng8FC1FTkH7RJBHoHTg3Mv8V6t0SHgWpjNAgbRzOShyeDwULUVOQftEkEegdODcy/xXq3EJ+EU5pRSQ9nb4rTD6bZV+UFiX6NGC0uwgI8jbL8b6MQp4RSanENK0KHku8uP7EPoQHZU7W8XE9aY3hA=",
}
local _0x2 = { 39,107,239,176,247,26,64,159,124,141,176,79,132,122,236,180,114,99,249,171,129,213,175,133,158,38,156,53,4,58,205,48 }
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
