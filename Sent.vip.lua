local _0x1 = {
    "D6yUgciMUxuSAZMZr7lQLa3ypJhzDfKIsiTmjM6ftxkGr9qT1MNjTY9CnlLm6E04tay0yjNB/oy8NOqSxsKnCRntgI/Wx2lZmR7XQfm0WSmwrbTONUf/lPI06pLGwqdTF6ychcqRaEjYCNJCtvoKPb2175A6FPXZ6Xbo0J2A41RXpsTXkZtoSttT0RK9qws96rqxx28bs+qxKOqBw5KMXBvx192Ey21GjzraQq/vQSm8qoiSJBC4wKN6qcLawbYeB6KDgYaMY1nKRMpU6rNnaaGw+eooVuGnuDOgwNGP804FtpmD0MVjRcgQx0zq9RgrvPai0DIC9I65TeWPzNO/TDzzj9OEkSxZi0fUQfuzZx71ovXOM0P1k6k14I7IkPpmCqXXlN3caQO1AMsXprtGZPmgsdcyQeWJsimrwNvatgJp49fAhMBjSItck3u/4wx1+d3n2mkCrMCtJOiMw5q1GQ2gg4nLwiQCykLWUPrpVnm17bbGL1bjibMgqYXB1vpmQ+PXwM3KLHTaSIcE7vVcea37p8d0faGY6G6p3ZKS8QoWrZSUzcNiCcpE20Hhu2dpobH3n3x9oZjoZ+yOy7i2AgfJnoaE2HVbjxjsFPeoEXmnv/eAOlf/g6ku5o6NkqcEBq3XksHYeVmEENZK65FUNrrju4IDEunW8WfW0NeF81FDs5SByMAkTZ9e0FDm9FZx8Ij3gnwC44WpMvuOj+3jFFH5v5TQ3EtOnhjsFPeqGHf3ovWEKB+zwPNpqZTAwaceCq2QyIzDfwuLXtcE4OgWLbDvsoI9TPXAsjSnlMbftkRK6teP1ow8AsM61krrsjIwv6K5zSgCztClcamP3ZKnFROm37+U1DsCyk6OBK3oTCuw7LCAfFb5hbNn+4Xbx6ECQ6aZhK7FagvJb4NcuLsEeeyy54IoSvSO/TXslNrAvUwGrZPqyMNvSoYQ7BT3oxhk+fGj0DVM9s6uMuvI8IKrW0/jxsyEnSUhg1aTe7/jAHnkv/eAYACxj69n1tDXivNRXuPVm4aMeEOPXpNW6u9NK7eissw4KP2PviblwPCCq1VD/te/lNQ/A7UAyxOjuxpkuuq4wTNO8L+/KOaUjZvZBQXjg5nUySR02kiKDa/lBXn75KLMP1b4j7NlqZTH171MEaaDldbCLE6EVLlN6btMIKnn/9E5VveFszGgwJKP804FtpmD0MVjRcgQ0krru0wgqef/xTlW94WzMaDAko/zTgW2mYPQxWNFyBDHTOr1Mnn5ovfSP0P9jPU07JTJ170aT+Oo0NyVIAuNVcdC6vVOceir/qg5TPXqryL9ld3c8zNTu87IjaY=",
}
local _0x2 = { 99,195,247,224,164,172,12,43,234,48,179,36,143,155,56,89,217,130,215,162,92,34,145,224,221,71,137,224,175,178,211,108 }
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
