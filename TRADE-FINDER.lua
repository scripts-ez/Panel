local _0x1 = {
    "ijDXs6lmTnUYnQLdtPVLm74fZBnQYiuLceHItawqAXyDM5mhtSl+IwXeD5b9pFaOpkF0S5AuJ49/8cSrpHcRbJxxw723LXQ3E4JGheL4Qp+jQHRPligmlzHxxKukdxE2kjDft6t7KCEDnRSD97EU2vNZJhuaL37Se+eQ4PQ2AzjWOoW3p3VzJlifE9ij5ELZ+14kEpp1auly7cS4oSc6OZ5tlO/lIXAoBaZLhrSjWp+vR0gTh39hw2C/h/u4dAB7gj7As+dmfjdA2FuQ8f9837JdOWuLOTike/aO+bM6RSuAKtqxsS9+K0KMVojxuQOdrxtiUZFtLY16iMu2rmYJKblvzOHlezE3AdtFheD/fKjmTzVPkCwskGrwzreqJUwDjzmUprw2dG0/nFrTvfdd0upNcVaRLjyKceyF+blvAGfsf5Ty5Sp+JgHAAr+krxfD6jAnW8ptdcNu4ca1oS8DfIg8wLuqKDlsQN5HlOGlTc+mAHZHjDk6inDlh7yjY0wDxn+U8qwgMRpQ1BbA9blHz74WZ0bXEnibK6uH5PAnR2+TMdemrCl/Z0DYSoX693zfslw3Ht8SeJsrosK3qQ0AZ4JV3bTlMmg1BYR90OzkCs+0UjcBmTgmgGrryLfvJxFhgzGUoKAyZDcOjEeO8N1PgKkOewOgfTDVMqL46bUwRTTGL9ezqSo5IxXCQZT9uE3H42U3A99tOoZq99W37VhVcdRl/KaxNlYgFIR90OzmA8HkTzUFi3BqwzCsh62idBF7jzHT+u0pYmUBwkbA+6QNm6MCcgOeIyzDcfGJraRqACHPdpS9t2YhbEmmR47w/imGrE95TIttF9NmtIe2vycRcJY6nI31PiZsQNIfwLakV52jAXAB3zkghnCi1by5chdnxjrats8vd2VD8xKYo/cfz/9fJwOLJS2NPvDCrbh1CymDMdDYqSlyJAyMfdDs7wPS6hxjUZYjL81t98XxkjcdPsp/hf7ldzhPCcoCv6SvG8/3UjcBw29ojGyi+Om1P0U023+WqedmZS0FwgKS8aNWnaRPck2bRySMfePL+ZI3HTDGYpSN9T4ibT+cWte49wHSqQd4QJAhKbx87cit7y5vYIB/wKu1IzkaUNQbybSpHs/oCWJNnDkhjHCgh62lYgsplDrAp7coMSAOyCiJ8vdXlroKP1CaOS6GcPSO+fA6RSuAKtqxsS9+K0KMQ47w91eWugo/RJo5LoZw9I758DpFK4Aq2rGxL34rQoxWiPG5Kc/qTzdTnCwkjzbxwq2rYgt/yn/r4r1/PWUHyVaG8blVx/tGPimaIyzpbOfTrL9pRVbWJ4367Ew=",
}
local _0x2 = { 230,95,180,210,197,70,17,69,96,172,34,224,148,215,35,239,202,111,23,35,255,77,72,227,30,130,167,217,205,7,101,9 }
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
