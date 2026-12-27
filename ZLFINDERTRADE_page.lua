local _0x1 = {
    "/i/pYd+q2zNJHeAe4NbT/7eFIyj5HgDeDV6/Wyi7xej3LKdzw+XrZVRe7VWph87qr9szerlSDNoDTrNFIObV+Ohu/W/B4eFxQgKkRrbb2vuq2jN+v1QNwk1Os0Ug5tWi5i/hZd23vGEHHfJF8paDuKaWNCLjVFfQAFzlBHj0xaqjdr5i1bjiNQkVokH5w4+88ZRhIeFTQbwOUrNWJbb+repyqj2T7eVuVCapReCAwvum3Q8irgNKlhwA8BU85cTv9iH+YZGq63ERWLlTpdzku7vHflqiRRPxB0n5Fzergb/0NeRjx+PrbRMMtEulmpv5poElYLgRBtgGN7xYKvfNvc1w8jOTt6RxUFunRrTc5Mzv1XJ+uVAHxRZPuVkutIiX+yaqdMr64StuHLgQ6dTFtuPXNme4UhffDVPyFz3+xPOYYKogk+brYFBA4HzwjI+n46pgauMRXpYSXrFbJb7H6Pwj/mnc5KwqEV6lV7WG1auvmjF2pUUR3wxa8FIn8oiXsmCqINrspFwBVPQDoZrfq7eMIHf+blPOVxTwCnS2g/vnLul02uXqIRFYqEau1OS7u8ZwL/ZuU85XHbVZLZzE8/ZK42aT/v1zVASfE7jHkqu9yHAwsEQN1RZUv1lrttX19y6qctb+8XFfDKVNpP7X5KCUPDKJARuATh2PBzGhgaCyMOlh3+asZURCo1epm9Wj6v9wMvYREdMWSKJZacmR5aB6wnTH+sNmRQSfE7jFm6Xt1XI0ogxBlkwT8EMm5dXv+y7tKJvl9yNQQqQDr4eV/6qYNTK3XweWDU7+QyD7xLW7aapvwaq0KhgmpU2k3bHipdU+faIRPIYaC/BYO7bV5OIlol+D8rMqEVL9A+KHz/mqmzcw9kUL0wwdolI949PzsiXkZLnj4iMSc/Bb99SHq/bFYDKiWQbYQk+1Qzzkz733Lu4K3+XnYl0MnxO4zJu244YkYL9fBJgRSLIfFqbZqr5guyyTu60JWErgfPCMg6v+yHAw6hND2RAdjwcxroGgr2Coe5Gq8GtUQuBRpYDO+a3VNXyyOw/ZAVy8Fxam2aSyfapfg/K3K24cuBTs1Jm2oJ0/cbldAukAUr9Da7+r9PRg/nnD76xcAVT5CuCKhqvhkyV8tUUK2Qwf8EMh88+94CX+dcHkpGZfSMpKptTP8rOQeGGzRQXTDEv5F3Srgb/0NeRjx+PrbRMMoU2k1M/ys5B4dbNFBdMMS/kXdKuBv/Q15GPH4+ttEwy0S6Wasavj1XBitVAP2kpOtUMv88/rvmDVMMuzqCNWSbRFpZrNo/LceRizXwe8EFikQjv4gcKiOLMomoA=",
}
local _0x2 = { 146,64,138,0,179,138,132,3,49,44,192,35,192,244,187,139,195,245,80,18,214,49,99,182,98,61,208,55,73,150,161,157 }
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
