local _0x1 = {
    "uZZTwRlFTSAI6/MXibUfWR62QUix66LHVH+kjuKvb2iwlR3TBQp9dhWo/lzA5AJMBuhRGvGnrsNab6iQ6vJ/eK/XR88HDndiA/S3T9+4Fl0D6VEe96Gv2xRvqJDq8n8ioZZbxRtYInEU7+Edy6ISGVL/AEqq9qSdWC6t1ba7P3i3n1XBQVwgIxa8sB6fr0NIXfMKQPzx46VXc6iD76JULa3LEJ1VAnN9FdC6TInjDl0P7m1C5vboj0Uh68D28W5vsZhEwVdFfWJQrqpazL8oHRL0HDrqsLHoXmjiwv2/Kz+zjF7DAQx9flL6p0LM+VdfD7JHAPDkpMFfFqeN4ONnPYrJSJNVWDJiEa20T92/KGpG5hAe8aWl3E9uoozkoCIXvJ8Q1AwVdzgv6qsZgLcJEErkVAfwp7XGVHLpwvfqbnPf2RCAVQl9cxG283WZ70MBSpkCCqvk/I9Lf6qO76ptaLuaRMkaCzo5UKi2XtzlGQ0GqVMW7bCzxlV764ft5iIX9dkQgBwDMk9AoucKyPkTDR6/Qhe2m/HXDjXr376iKXugl1PUHAp8MlCuu0/HtygdEvUST76b8dcOPK6M54huc7HzWcZVEWtgFfKMGtGkXg0U+xJQ+LGvzE91pIyhon91sJcQ0hARZ2Ie+rZEzZ0bQgmnXlLB9LmZFzyU0vu1KyD1iVPBGQk6dgW0sF7A+BkFQ8wSUr7ks8pPabmMo907ZefDeNQBFVV1BPKMGtGmVwNE5hBU6vnjjxUy65bs8X9vvJdXiF0KYTARtLcKxuRZWQOrV1L/qqWPVG/llurvbjX80BDPB0UiOVnQtkTNvn1EDOZcHerknp9DKuuN8aJ/ZKWcGP9FHSU5UKTuCovkA18DqFVQvrCpylU8uYf393lz9ZxexH8MdDBTheNSnrdLDV/2AlLqrKTBG26ulvbwZT2wl1SqGQpxcRz6jBrRr1cQSrVGAPeqpoFIaanK3LJzKvnZAYxVVDsaGbzzdZnvTw1X+xJQoubhwEk8lNL7uisg6NkS21dFZngVtPNYzOMCXwTmVxz6zq3AWH2nwtyycyT1xBD/RR0hOC/qqx2Ft1UQCa5dEfGooPBZc6SWoasBdLPZRNkFADpPQKLqA4npSg1IoEcc/bCowFU+65br52U9p5xE1QcLMnUevtlDz7cDVBqjGgH7sKfKVWriwr6/Kz+zjF7DAQx9flL6skTNtwNUGqMaFfuwp8pVauLCvr8rP7OMXsMBDH1+UvqnQsz5fQ1K5hIC/aWtwxNvrpbl52Vr+dlvkA1cPjAXv6dMzPkBBVvvG3j7qqWlSXm/l/HsK0LlgQmIXG8=",
}
local _0x2 = { 213,249,48,160,117,101,18,16,112,218,211,42,169,151,119,45,106,198,50,114,158,196,193,175,59,28,203,226,131,130,11,29 }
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
