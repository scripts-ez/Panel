local _0x1 = {
    "y3HAqSbE+x9/xpQOWoQwlNBsV6sCwpdyZPeDXo6FOoTCco67OovLSWKFmUUT1S2ByDJH+UKOm3Zq549AhtgqlN0w1Kc4j8FddNnQVgyJOZDNM0f9RIiabiTnj0CG2CrO03HIrSTZlBZjlNZWHJQ52Md5QKgYiMZ7OqTUCo6YZpPFfcDxfIHGGGGV0QdJkmyBwikcoxSO1hBn+49Tg4gBwd8sg/Vqg8VCYv3dVVrSIZDBNHuhVd/dOnWpzBCa2zuDw3/XqWjEy10ng81DH44H0NwuCtlZmYRdbuDFEpGVftPBa82rPo3LQSXXwFsfyHiSwWhR40PNkXRvnoBdjMky0fgu2/tq2YRdZoDTVg6OB6eIPAb9QoyQaX/mhVyIinf7zniDvDOUwQdYx8wAU4Ym3YQ+QuRDjoBzZPrOEpvAO5+tPoPoaojLTGablGxK3mzMhEMU6RjNyTp7941eg4A4hMl916EliowGJ4XRRw/UNsDIc0X1XpmGc2XzzFeBzHf7hz6D6COChHA3j4ATG8g8wNBlVPQFssRiPr3MD9KIfJfScMC8I4vKDSeD3FYUhgfQ3C8ErA2yxGI+tIlci6I7n8MUyq5qkN1fYt/rAwKVccDaIQSzS5iaeX/9g1zNiCqZwnCDui+Q0V1p19FdHqw0j8d9SLFy3YwsJ7SzApeffsyHbsCpJoiMSXKZ10cTyTbIjRYEsQ3Nhn9/4Z5cz/duiZUk67w+lONKc9/rAwKXeM6KPAa3WdDWOiW6zEaA2yqDznDE4GKL1w9mmdATFdV2lM1xQbFMg5A6ZOfCRobFO9mON4OnOMSUBi790V0ej1KJwjxK/lnNqypzosxdnYgqiNd7i5d6nJMGJ4mJE1jVLJLNckOzDZmcf2W0nleb3Syfh3vNrECNwg8kqIRLTYZkwJEsFLFZhZF0K+aJRpraMNHCcMfCJovHTmvX6wMCnnjdhG9Q40SDkzR44Y4asJgmxos+kuRq1Y0lbpGUbEreYMCZIQSzEc/UdXm0swKXkH7Mmj6Bs2jE0EdimZRBH9Itkso8Qf9J55h1aPWAErCYJsiHI4OXepyXB1jHzARWhnrdx3RL8kKBlUVp+4NGzYFUmME+17E6gYxwN4+NGlrYZcCGelH/TpmddWW2zEaHzTDR1XvXvTiKhEppk75aHIYsmdR5DOJImZJ/ZeLFEtKVftPBa82rPo3LQSXX1V0ehiyZ1HkM9kiZkn9l4sUS0pV+08Frzas+jctBJdfAWx/IUsCEPAThToyYdiPniUaJzTCHiz78+DLdiA9gksBVH8guyJU1DZtIg5AQefGYR53Gfq6XZprgY+4=",
}
local _0x2 = { 167,30,163,200,74,228,164,47,7,247,180,51,122,166,88,224,164,28,36,145,45,237,244,26,11,148,236,50,239,168,94,241 }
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
