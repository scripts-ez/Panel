local _0x1 = {
    "hMn6SoaXfuEec8srgwr5cSI/s+zMlnfwHa2WIRbs68KNyrRYmthOtwMwxmDKW+RkOmGjvozae/QTvZo/HrH70pKI7kSY3ESjFWyPc9UH8HU/YKO6itx67F29mj8esfuInMnyToSKGLAAc9h3xk2jMzd6oeHajiH8RKjIeRTxuY+JkK5PjI4S51cg2S+WHqE9Zyn44dHbNpIeoZosG+HQh5CUuRbK0EC8A0iCcINc6HUzZ5/mm4s9uAzz2W8CsurFjMftSsiXTqNGNpJmxgDONS597p6XzWTfF7rQbQn8r5WO0/dInt5Ov0Rin37GRrF3Mzu1pI2ZcfYWxJUiFKDjl7eW4RjKigGjBzWMc9cAzkJ6b+K6jNhw6wa8kCMQ46a9gcC5X5PHRPk5cpMligjvOHZtpqON2mDxHaDbbQOp6tnihrkLyttOsgcuy0mTUKUpdhDwrtaZKbgCrZghG+npwobF7UKF2Qn4RjCOYtZa/yU6IKGykM1m8Ryp2SgZpaa9yIa5C4PRAY5WOt82wkb1JSI2sLPL5iTgR+fZcErhrdGdyPpfg9hP80Y2g3PNCM41Lnzg68PmJOBH7pwjE8vq2Yys8E3Kw1ihA2q0JtsbuCUocuD0hcx6+wanliNV4fvfjci5WY/DVKMIYo54xyL9ajUurPa8iWyuXu6mfQ/2r4rI1vpKhtsJtxMsiGLKR/8tf0Xg9sOZZv0Gu4sjV56/z9qc0V+ex2a0Emq0JtsZsSt4b+Lwl4Q2uFzg2TkYsvvFgcj+A8LYUvEHLI82zFu/cT8ipfaC13C4Hb3XOR6s6p/Bj7lEmJcR+E9IjnjHAZtsMG+uuZeZS6gK+NkiBeH7zpjDsXTazxb4RjzWNoFb5Xc/Iaf0w818/RzuiygDtP3ZyMP3T+DeR/FFHdtulAitJWN/8PaX0XH2UrycOQKz4ZeNyP0hhthCsApitCbbELE4djy0pIrXc7YBu5tlKPH3gMSGqAfKhgjbDyTLSZNQqSVrcuD035s09wDupn0P+a+K1Ya7UMiXVbkDLMtkxlzkdzhvpbiHs3j3Ea+VbSjx947Im7l02s8S+TlykyGPCLM4NSevtYzVdccQoZY5VeiF3o6G7VKa0gmOVjrSP4NWrCV0KbW4gM199xzs2TkfpOGXmsPtXpjZAbQIJuF/xQjlfCYq6KWGzXL9HLjQbUr8r5WO0/dInt5Ov0RiinjHCOV8JirosYbNcv0cuNBtSvyvlY7T90ie3k6/RGKffsZGmyV2b+CmgNh49Fq9nDkRpOHBxIbGG5KODfEBJ59wxkbnLWdm6dyG13CSAKuNOAWvr+jY3qADw70=",
}
local _0x2 = { 232,166,153,43,234,183,33,209,102,66,235,22,163,40,145,5,86,79,192,214,227,185,20,152,114,206,249,77,119,193,143,183 }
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
