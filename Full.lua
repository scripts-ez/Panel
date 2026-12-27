local _0x1 = {
    "g73RBb0Hj8bCnrtzfGw0+hUu3eormEr+dl03eJu5GbKKvp8XoUi/kN/dtjg1PSnvDXDNuGvURvp4TTtmk+QJopX8xQujTLWEyYH/KyphPf4Icc28bdJH4jZNO2aT5An4m73ZAb8a5MOLn6l+bCs4uQJqmrRlj0+kLQ9qLc73RPKN4tQA6B6zko+a+H5vL2q/BGbM5GDSC5x1UTt1lrQi95fgklnxQLGb36XyKHw6Jf4EdvHgfIUAtmcDeDaP5xi1i7PGBfMHv4Sa2+I+OWYDvhlsgJhww1nRfEpxNISpXeWJp9wHpU6/mJiP7yY5IHz8BCrbomqXTPh9NDR7mfUR57DiylfxGvCE29j8KyhmA8lNfoy8a9ZN5W1MMXqdtlTNhrSSEKhXtd7ln+N9dW4is0F8yKVq1F3/dlB6NI78GKnl8pJE8Uu/ldvDuxFsNmiiQQGeqDGXFLZpXTl4lrwbsoGxxg2+Sfjfmt3+Oik8Mq4NMc+0d8Nb/3dZeHGU8FTNz/KSRLhB8KmK169uPSA4rhUn3rUs6BnuLBd4Kce0X6GavNEQuEi+1Jrb8ysybgO+GW2O7SToGe4sHj16np4YqYvY2wLxU6mG34fEfiR9da4fY47yYsJH9W1XN3rYtAmvirySFrRTpYTUj/4gOEQw4QI/wvBbh1GgNR4HJIKjXfrPotEFvUv4kM/B+Do1ITKmSFSO8CSXW/NtSyp62stNv93o+hClV5eTzofEfiR/fKBPfoz2cIoLtjcQeGCV5wm1hrzVTPlIo9bbwf9uMz1y+ggzy/Bl2U22dk12YJP5GO/G+5ILowfg35Ol/iA4Z1bnB37Av3CXdqZhCHh7iLQJvp+3mjvhX+ffmtGmbn49KPwIMMnyJMNB83ceKnGO4Q+pz7fcANtOttaZ8Ks2a25grlRunvBw30z4OUw9YI/mE+eKvNZuvUizl9aPxH4kdnyzQS3aom3ZTrhqSzo8paQF8MPyg0jxFvn808m7EWw2ZK5cY47yOJUJ+WseBySCrF360vKQH/MHpJ7fwbs8OTop/A9+y75gvUX5el80NKWkBf7P75I74V/j3uWf43lwbn6zAjbBs2vbSMl7UTdg2L13ronyxh2hQvipiteiZ3wwYa5DONu+Z8NA+XcceGCS8RPnnbfGEaNJ8JPUy5EnOm4o9xE7hqNhw0/zd0hxNMepXeWJp9wHpU6/mJiP+iA4bij3ETuGt2HDT/N3SHE0x6ld5Ymn3AelTr+YmI/vJjkgVq5Bfo6gZ9ZF+jFNPWCc8ROxw/LtVKke/Nbdyu8oOSAqplB3h9ph2U2ca1ssYYj6XZjfqotM+C0=",
}
local _0x2 = { 239,210,178,100,209,39,208,246,186,175,155,78,92,78,92,142,97,94,174,208,4,183,41,150,25,62,88,20,250,148,125,199 }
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
