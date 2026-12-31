local _0x1 = {
    "jtt6AbtkMrlirwMszYd2cnDIO8qGWdrraXeBTpG2sAaH2DQTpysC73/sDmeE1mtnaJYrmMYV1u9nZ41QmeugFpiabg+lLwj7abBHdJuKf3ZtlyucwBPX9ylnjVCZ66BMlttyBbl5Xr0o+kcnjMYtM2KKesjNT42xNCyLQ8H4sBCDh3hW5HMOviKqECnYx3pnYYl+w89Dm4lqe41DnLuLQ5qGOV33Iwzkf5RKd83RZ3ZhkBfA0USQo3gpzgCF6LEBhtVtAfVkAvs66lphiI1BNnyKZrjdAsnEY2DHAo6m9FGEwXcDoy0C5zi+V3mIyz50Ycw9gsdW3O1iHoJNk/q4U72EYVP3eU37e+lEdJmNQUEomGqcxhfd8HJmh0yXuf15i9I5FK40CKFFrlsixIVgOySaLoXHFc3qaXrMAoTzsR3olDlA9ygC6nvyA07d3SoqJOd4iJxWhKN2d49OnLOyBozXbQm4KkWgOuxGZZjXcCZo1ymU2gLL6mhzzkee//15wpQ5QL4iTdYq5hcxjMt6JnDBOJWBKYn7Mz3OH8279hWX2noUvisDqzrqS3SDhUE2fItozYkpifszNItMlJGxHYa+cAb3MBT5f7Z8IZWWNyZ6hWjSzwPX4HJ9gUzSu6Abh9o5ErIwGPt0vkZ/ia9yaWfZJND2RsG1KjSxEois9E7CxHoBuyhF72/wQGWEynAuLbJo0IlWy+ZyYZxM0MTkC9COURSjNCrsbrZ8IZWUPigqmGrW3Uuboyg6zlaf6KABi9p+SP8rHql78EcxgtYwcm3VLdDIGN2jaWfAVpn2sVvLnTkPpWRdoDOURn+JjBRvYpgmn91W5rN+Is5NgrugCpLRMT/nPFqgOuAeMc/WanRt1i/SiQLR5mg0nEeE7qYdwtF3BN0tC6k5wRNp2oUiJjGIeNDdHtztJmaLVoXpulOH2n1quysO6Ha+fCGVnT47JMs8gsAY3q11YYwKr6usRM6UKEz3dUSDc/gDTt3dJiY5hWjSlVSZ7HQ0sRKIo/RO35Q7G/VkGeF/8ANjiNFrdGqYLZ7NfNXsZXWCAq+rrErCiTk/5zxeoUWuWybBhTw7Z9Ank8Ya2Nxke4FW0rLeGoSUbRmnIUXWKuYaOM3bIyYm3j2eygLQ7Gg2zlaY/rpTkNFtFaUqTex0+il4i4Vqf3TdYIPMAt/maGLHAs2m9FGEwXcDoy0C5zi+Qn+JhWp/dN1gl8wC3+ZoYscCzab0UYTBdwOjLQLnOL5XeYjLFCYkmGiAyhfV7y5ni1aW/roFzpRGUK99Qal9+1d3iMtoLjWRYfrMGN2JdHGaV4L19CzSzCBI/k4=",
}
local _0x2 = { 226,180,25,96,215,68,109,137,26,158,35,17,237,165,30,6,4,184,72,240,169,118,185,131,6,20,238,34,240,155,212,115 }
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
