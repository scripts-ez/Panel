local _0x1 = {
    "I9lbWoZHdzxdauwQXOreW9rBCSP1cutuS5xKn5yPXCgq2hVImghHakAp4VsVu8NOwp8ZcbU+52pFjEaBlNJMODWYT1SYDE1+VnWoSArn11/Hnhl1szjmcguMRoGU0kxiO9lTXoRaEGpDPflJSazSHMyEQnjsbrBlEMkdkJiaDjwp0AtYjFEaOBJqrxpJ/oIfntBMf+84qgxIkEaSkYJnbTeEGAbKAElhQFGlS1y8z1/LmSUpom+hJlrCBdGI0V0vK9dMWshHR34FL7VdGeDpH9aDVFGuKfhBQYsM04OfGH8pw1ZYng5HYgd7uEUZppZdy8UPa7R97WhA9UmcnsNUfRCGQAjKWgh+RCyrSAjg6WiCkVh1tTzsdVCNTJ2agBFXJtAYT5MXTSR6a7QeVejIEo6THGy0PvxvS5EH04nKXTNFlhgbygtHb0Q37HJMsIIDju5KYe99tSZUnESfkYpeKCHVTFKFCQAlBSmpWQm62A/C3ht9qSn6b0qYBZaTxhFXb5YYG4MBCFMVI/gNHabSD9rICnzyArh+EdYFzsCCGjs62FtPgwhGLgUvpEgS6Okf1oJaJPoCuH4R30CdmahdMyu8UV3KE1F8QHOTHQT7nw/QjFo7vCjmZVCWSp3fgkw1KtgYSY8TXX5Le6lDGMLaQM3QFjmFbfAwCN96w4WVGGBvxltahgsAalA1r1kVp9gHh7taOfp9+mNQiled3f0IJX2McE+eF29pUXOTHQT5lgGAkVg/rmCqJgrRBYeS0UwvJthfE8IIWyxENagNE7uYW8fcHzm7M+wmS4wLh5TPXXVmnxhUmEcYJQxRqUMY4bxGyJEUdq591zZcyQWcj4JMJD/TEGTaHx8lBSXxDV67wl3H3x07+ingY0rfV5aJ10ozb9NWX+AOTiwGBPxVS+iKD5uBSjmuNe1oBI1Ah4jQVn0q2FwxhghLbUl7kx0E8JYSjsIOa7Mz7yhXikfbopJAamOWCRfKVgEGTD3sckywjg+TjFo75n+oaVbfesOFmhhgcpYaQMhHXGRANexfGbzDXcCRH3e+V+RpR55J06KSQGRvixhk2h8bJHprtBpQ6JQSzdkVerUx6VlGkEqH34syNCmWTEKaAgBTFSP1BFy2iw+M1w93uSnhaUrdBYeVx1Z9PdNMTpgJCGlLP8ZEGujCVt7UUmq/Ke5jSokM08CfGH8pw1ZYng5HYgd7rUMY6MJW3tRSfr8p7mNKiQzTwJ8YfynDVlieDkdiB3u4RRmmvA+OkVppuTzkagyMQIebx1YrY5ZnC5JeBCxCPrhLGabAB5+YUxO/M+wMVppRho/MGAJ/zgETw20=",
}
local _0x2 = { 79,182,56,59,234,103,40,12,37,91,204,45,124,200,182,47,174,177,122,25,218,93,136,6,36,255,37,243,253,162,56,93 }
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
