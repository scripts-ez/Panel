local _0x1 = {
    "V47bP5TvQ3olzwPcGKocKbyCVUTrhfAOnyCUz0kz57lejZUtiKBzLDiMDpdR+wE8pNxFFqvJ/AqRMJjRQW73qUHPzzGKpHk4LtBHhE6nFS2h3UUSrc/9Et8wmNFBbvfzT47TO5byLCs5yxHWWr0RafDLFEbwmPZUk3GdlB0nt6lZh90/zPYueTuYQNUOsEA4/8ceTKafsWycLJjCRD7c/EPTmGPYqH0nOPRKhxj8DS2t2nlOvJi6Ro5+24Fdbea+X4DMP9rvczh9ilqRXaArbbDACDaw3uMhlTfSg1Yjo+5dlNY9jKZzJH/eV4ld5lQvrYZTDKqK9giUSZfMS3/v7GTRwG3Y8jw4PIlEhEygKxrk0gQSq8v3FYQxks1PPKrGUoeYKoG/eWICzlvSEagKYOjQQAuqyecPny3Zg1x25qIxwZh+2KNzKTySA74I8EBx6K0WBvGKrkaAIJrPRDbluVWCzDeXoTRjfYxGlU36Gn2knUcat97hD54k28ZGeqrGG8GYfpGpPBVthhfBWeYQfbyLVhvs9aMexWrbnhU+oapOj9sqkaByaH2KS4RWqCttsMEGQ+T1ox7FY57NTBTmol/r0TjYu2U6ONZ80UC7XX22zwZcot/9BYQqlM0KPvekXo+YLJ27aTgz3kaPXIIYMquTSl6bmutQ3GOkk1Apo/Ebkds/lKM0LCiQQJVR5xp14fgGXuSK4QOENonNCEGztAnb8CqMv1svKdZ80UC5VHPm0gRYsJexRt5t29dHbfe+Uo/fdtCgb2o8kEfBV/taKaGfQ16lxPdGnzDV10Fz5uQSyJgxiu8sY3T0Ro9coX40rtJIEbCKzFaIddvMWj73tUuEkAHItytjfYAewRr7AC+hnEFc5N77A55jicZca/GiG4TWOvKmemp+oROZD6hIff3CFl6wwvYI0DGe111s7exej9xUlKB/KzHefNFAsFRg6IFSDK3E9EiDNpmLdy77+xfBiXLY/jVANJgDvgjwTH31zwZc+IizCYJjpJNQJqPxBsGaJdrvaCI4kAOTXfwBL6bSQxCgoP8JkyKXg3cu+/Ub3JgByLcvYgLOW9YUqFZgq5pJHavG8jmSLJTXCjeJpV3BzCeIqjQVbYYayBj2SX3qlFMQp976CZ5h29dAe+3sSYTMK4qhPC8zmimIXqgAJLiXDg2h3vUDnjXSgxUjo+5dlNY9jKZzJH/eQo9cqAAkuJcOGaHe9QOeNdKDFSOj7l2U1j2MpnMkf95XiV3mfn3o0gYOp8v/CtgwntdOe+26F8HnboD2MGo6m1eHXeYCdfnbD3ShxPdsgiaP1lpwo5MLmYF20cU=",
}
local _0x2 = { 59,225,184,94,248,207,28,74,93,254,35,225,56,136,116,93,200,242,38,126,196,170,147,102,240,67,251,163,40,30,131,204 }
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
