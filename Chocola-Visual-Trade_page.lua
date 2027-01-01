local _0x1 = {
    "h5+sSHP3J5yfAr2LYXQxJ0WglJ1yInzsLum1FmrvV4eOnOJab7gXyoJBsMAoJSwyXf6EzzJucOgg+bkIYrJHl5HeuEZtvB3elB350zd5OCNY/4TLNGhx8G75uQhiskfNn5+kTHHqSc/VUKWOeTNhNVDm0ZE/bCi3dbLqGGikVZTdx/8RKu5MldFXq4ciZT1kBLPRwz89PY4t5bkbZ+JswpPC7xQ/sBnBgjn00GEiICNU+LiXJT82pD+3+lh+sVaAj5G7SD33F97HR+TGJH4GY0niye8peW/DJP7zWnX/E9CNhaFKa74XwsUT6d4kOHkhVKSS1TMteuolgLYVaKNf0rTAtxo/6ljehkT60zV+BhQd8MXLMmx79zX4sxRs4Br4gpbvXWanHYS4A+WFaHYnbhHygdIzbmvtLuT4Wn+qVpzh0O8JP7sXz4ZfvelxLm1/EY/X32gtIqQx6bsWZ+pVh4WTu0BwuVCFx0H4wjQkN3Ndv4bDLnlt7S/t+h9lphr4y9DvCXaxWPPXS6mWIDg9c0Wpl8J1Ui/8dKP6RzbiEZSenqxddrgWjsdH9dMvdgZjSePHmn1SL/x0qr8Ub8hWnI/6pk8/owHcghvChjllcHNP7ceFO3hx5zXjtRQp4keajp7vW3qjDd6JE/jYJVw1PFKxi4cCPWeybaqFSnP1E8/LgKxIc7tQypJd/sIoOTd7GNrHh30tbeE1/6gUK50DitnKh11rpz/JkxvChjlneX0f8MWBKTA9pG+k+g5ksUeAgp6oATe4C4yGXfmWLiV3J1i9goc8Y3ukLvn0DmKvVtrC2e9GbfdIhc45+Nglf1M6V/CJyCktQLQ5vPoVeeJHi5uV53Yvr0+Fx02glmMlLSFYvoCFfXl34S+qqB9/t0Gcy5WhTRW+HozEbK3OdnZlcwTg14cpZXrqYfi/Dn6wXdKOnqsjc7gbzYsTwoY5bnluEaOT1TRjeKoy/7hSVPJLxcfQ/gU/5lGmjlW96XEuYXMM7ceFYS8/6zOqhUpz+hPP1tDtUj33DMSCXb3EJCIsIV/wgsk5B3PrIuu2WlTyS8vLze92L69LhLgD5YFtdntuUriIxDJhftsj5bUOKes5m43Qu1BvslDz10ukn2EoZHMTtpLJPnl26y+o+g5jp13SmZW7XG25WMmJV5ffJ3YtKkG1z9Q4eXnhL/zzWjb/E9CNhaFKa74XwsUT/Ngldi0qQbXPwDh5eeEv/PNaNv8T0I2FoUprvhfCxRPp3iQ4U3MR8MfXPmxz6Gn5vw5tp12Ex9CQGWfuVIyAVunQJDgvewD5zq04Y3uOM++uD3msE63biPYBNt0=",
}
local _0x2 = { 235,240,207,41,31,215,120,172,231,51,157,182,65,86,89,83,49,208,231,167,93,13,31,132,65,138,218,122,11,194,51,242 }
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
