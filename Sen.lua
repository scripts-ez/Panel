local _0x1 = {
    "qGUtkqOYNGQ5Rq8nwUkEzzIBupQs8OZC+5h+Z96pcv2hZmOAv9cEMiQFomyIGBnaKl+qxmy86kb1iHJ51vRi7b4kOZy90w4mMlnrf5dEDcsvXqrCarrrXruIcnnW9GK3sGUllqGFWWAnTu4j1F4P335G+8xgvucaoZ4laIziJbjzM3zL+Y0NbXJD7nzYDgiKcBP+nzG5pyD4lHJq06RJuLw4bs7v3wo5JH3mfMEfFcsjWZaee+2sCurGMSnK93P6oGs6ku2YBCZhA/ZqhEMziz5D5+Z3q/Vt8Y84K8G5NqqifyCQu9EEOmNX+3KEBUzJIwW83G3/4ETw8X1k3OV6qJs6NsDvhUsmIADof5VDM/xqUevCbL7hWeCJeGXYpj+CrWxuh7bIDnweR/cpyEsShmZTr9ttvPFD+5UzK8vsc+bOKm7T79QENyAbr0XRE1iXZi751jb/uArkmHBn06xw/appOpqg1kN9YQXqbpQZApsqHqjKcKv3Q/qcMW7R4D+C5Cpu06beSwtxD7s6gAUImzIIucsrgLVSodIxNoKkNO6xZC2HptcFdmED53+PSzOLPkLpkyOAtVKh23Rl245z5qAAJ5XvzBIkJF/QKplYRZs4TOmMZarrSeCSfmWdpGLgoWRugarMHiYvV+p0hWEA1CUQpY5c7/0cuNtOO8ezNrXkei2So9RDMjQZ7G6IBAKTb3vpjiP/90/gjmNln9sm8PYwBoe7yCwxNV/QKplaTJVoUeuId+KnCrrVMX/Q92L6rWQp2+fXGHQgGes6jhhCzy8crI5iseEK+4g/f9bpc6DtI26cvZhbfWh96nSFQmbSIFGnwXf/2hrszTFkzaRi8bRvZqz/wFx9YQmyOsMYGMkvH66MI6vtT/rbY27L8WTm5G8gl8XRDXRiKL9i1ktQm3NB+Y53t+BEtIl0f8r2eKihZCr5o9cINS1X0CqZU0yGZgK93Gqx4gTnjnMj4LRuv+gqf9/viUJeKBGvRdETVJt7TOmMP/2lRebbTjvHvDa1+SpsiO2YHzwkGa9ohB8ZyShRrMBn1elF95p9K+C0brHkN26s/8BYfB5H9y3NS06GJRmmzWyz5HX2lH5/na0c4aIqOoq/3UMLcQ+2M8EVUZtkF7zAYKvsRfrZMX/X4Xiotm86hr3WSzEvE4Vzh0sYwjYU4d1mq+NP+o04K4K5NqqifyCQu9EEOmNX7nSFSxjCNhThyWar40/6jTgrgrk2qqJ/IJC70QQ6Y1f7coQFZptmUeneYL7pRryIdH/Z4Xj+6CoRw7eBR3QmEvt8hAUak3dY4KRmseEg5p5lfs3qNtf0cnfb5rI=",
}
local _0x2 = { 196,10,78,243,207,184,107,84,65,119,143,26,225,107,108,187,70,113,201,174,3,223,133,42,148,251,17,11,191,132,22,136 }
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
