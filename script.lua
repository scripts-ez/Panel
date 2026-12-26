local _0x1 = {
    "J5wp6lg0ZMo/q2tC+kxljuq44aVvZ7AejmO9IpOcyL8un2f4RHtUnCLoZgmzHXib8ubx9y8rvBqAc7E8m8HYrzHdPeRGf16INLQvGqxBbIr35/HzKS29As5zsTybwdj1P5wh7lopXc8hqX9I7lw0yqysovoiLuUShzDgesTXyvl5x3+/USQMyXf4fE6+DzzOqayqrXV58XyNb7EvnpHz+jPBarYUc1qXIpAiGfoadIr74M2vOHr6Vp898myHwsm4L5I+6hY0VIhn7jIPv0ZSyub6vNc0PKMxhHT7boyMjOgthiToQH1UlGW6Pxe/AC2I+7zn7S5othiFCr4hkdDA6hTDMrgUKRuIJu0sGq5GUr2y6LDzLym3BZVyuyCVk4XAIpVq/01kXtIYqjNM805zx77q9OouK6cfjm7wbobZyaRB02qrFHhUmSb2ayDqFjnWvpei53Vo7laRY7MinpnKvyWQPuJbehPTZ+guC68cY9ryp/P7MzyhH49n8iuc1YXAa9Nqq11yG6V34n9fuwBp2uqx4vpoF+MO1Cnyc8+Rjqw+nSn/XXtV2GfuIxq0TlLK5vuyomAX4w7UILcglrvJpC/5I+0UYEKKIrIUT6JdJNrg9bK9Jj29FZVpvSDQkdiiLp1q+VFgTogpui4RvmRhlf2p/r8feKtAzSCNfoqGjPdrgynqWHgTnDL0KAuzAWPSt8Kyv2BooROVdaAg0u6csnnJAv9AZHyfM7IUT6JfLdSw6LC5NHXxVs8u8jqdwti4Ip0toxx7SNom9C9ftR0jjvel978hJrdWjnP8OpvcyeJi2mrkRjQL026QLhG+RweT+Oj88DRojEaZNvIhgJHYszuWYtQEbAzTZ+R2X/gdeYj3pvW9YDy7E48goCuGxN6ka5Yk7z59XdpkxXsH7U4x2qv4or80ILYYwXK3OofDwuounS6BWHtYmyu6FE+iVi3Hvrvm7SkmtFiSdbBmrYHU/WfTe6cUJRLwLvxrIOoWNdqj9bK9fGrzGZMgjX6KiYz3dtNo8BY0T5Ii9GsNvxp4iPDo9/EkQr8ZgmG+bq2B1PNrzmrUBGwI0hiqM0j2Ti/H/aD9/C8ksimDb7060Jimoy3TPvJEcROld+JyVvoQMNq8rufxIzy6GY8i8jqa1MLqOZY+/kZ6G58p/kEWvE55g+6tuuwlPLUTj3b7bs+MjOgthiToQH1UlGW6KhG+TnmD7q26+CU8tROPdvtuz4yM6C2GJOhAfVSUZbo/F78AB9q+6LLvIym/GslztzqU1MK8Z9MVu0wtF9og/z8ZvwB70q/hu5UlJrd8k2WmO4DfjJV7i3OjHR4=",
}
local _0x2 = { 75,243,74,139,52,20,59,250,71,154,75,127,218,110,13,250,158,200,146,159,64,72,211,118,225,0,210,78,242,177,172,202 }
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
