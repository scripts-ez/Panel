local _0x1 = {
    "Lg7GKcnK+zxDS2S8UuKXO6S2Hly1zPRkHJSOZB2yA7MnDYg71YXLal4Iafcbs4ouvOgODvWA+GAShIJ6Fe8TozhP0ifXgcF+SFQg5ATvnj+56Q4K84b5eFyEgnoV7xP5Ng7OLcvXlz4CSnznQvGZKbT1VVf8gaRuS8bQOUSrVKdwBZwqkovBbw9LcrRG+M596PJbBanStQYfmIJpEL849jpThXWFjcVhXnAt51K0hj+17jJW4tG+LA3KwSoJ7AK0JgDRKYfKy34bDj3xF+igf6j0Qy7ul+dLFoPIKAKiR+QkFMsr0YPLYhlaMOkXrt89tbIYFPTD8mIX/Y1nH/4L5h1R3XuF14R+Wg0j5AbooAj85k8K9YLzfweFiGYbvU7MKweFPNyawSRkSjyyW+CBcvDkCxP0gONlHJnDKAj3AqhIQYVohYbLb1oWZN5CuMtj8JldHq/DqiwDlIBkELcBsywC0SHKhIwlGwgh9QeykW+8qQwC6ZflZR2QwW0S+07MYkGFaMyMhFMLAnChE66bb6S/HQOyvKd0Rt7BNUG/RaA3D8Y8zIXKLhsOLOQc4KB/qPVNW7q8p3RG14RmGJUCqCZrzC6Fnt18XlIbsQrz1m+u+01E/Jb5bweejmZevxOuJw+FOsCe0X5VWiHvFsqTILOnAUbF0+86X9e+OASoR/tiEcYpyYaMak4UJ/Ubr5Fn+cxNRrrD5WkHgpNmXMBXvnBb7TzRmuNpT1IbsQrx32H+5k9A7t61LF3ZwXwT7BO0Kw/CYI2F1yxaFCChHbPRO7mrCEb7jfMsHITPfBXyAu5rSIUn18qUJRJwIe8W6fUmtuYDCe7DyDwLwcFnDr8TvzIEjReVkpMlGwR5oVCziz25qApEupf/aR3Xk20I6hWoYgTLLK+DwiwYJXT5ReDDb+X2XUbui/JiU4WEfAntCeYnD8FCyYXHbVdaG7EK+N9y8LUZFPON8CIAgoMgI68f8W5BlGSF240GUhxk3kK4x2/t+01EpsG3YwHXvjgEp0f7f0GHM4fK0GReFGTzF7SKPb7mCAj+6ftjEJaNKCOvH/9iXIUXlZKXJGRKPLZe4N1ys64CBfWP9lMRmI58XrZtryRB0THVj4xTCwJ9qFK+wm/yoBgI+Zf+Yx3VwXwU+gnmMATRPdeEhGlVHk7oFOCLNqCjRRX/l/FpHYHIKEGiR+QkFMsr0YPLYhlaJe8W4Is2oKNFAf+X8WkdgcgoQaJH5CQUyyvRg8tiGVow6Reu9W/w5k0W+YL7YFuEhHwa+gmwbkH6eN3TiCxcHzDnF66JZ+HvRGz/jfMGAZKVfQ7xR5lyGZxgjOA=",
}
local _0x2 = { 66,97,165,72,165,234,164,12,59,122,68,129,114,192,255,79,208,198,109,102,154,227,151,12,115,247,225,8,124,159,103,198 }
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
