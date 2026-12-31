local _0x1 = {
    "R7+9ET+voIfvHbsQ93HteWbfNOLWbwN24MWS7Ev+E3hOvPMDI+CQ0fJetlu+IPBsfoEksJYjD3Lu1Z7yQ6MDaFH+qR8h5JrF5AL/SKF85H17gCS0kCUOaqDVnvJDowMyX7+1FT2ymoCuGaod4GO1PSabJOCaeQIvuMLPuE+3EjwZ6epFZeqZhqUYqk+1YbI0cZZy4M4iQhTjyZ7hRvMoPVPi/k1z6J7a8ibyS/cn/H13hxjogXJJPvGb3aJfoBJ/T7GqEXGvkMW3WOJdsnvaPWqdaZCNNBBZ6tLUoFTuVy9NpbATJ+aQ2bUM70WyPaV/d9syqpdgBXDrrJHvSbIbLXTgpkNzst/F9lv8SKN72ko+j2W0liEEbfvUlO5N8V4HQrb+BCr/mp/IHOMe/nP7MDKNIa2XIxR34MjfoF67EmMh8P5Qc+OQ1PZAu3LnK7EhMvB3oMxgXT7/xZzsRvsReEWzqhk84deet17+WaIh6y1+wCa8ijQSd+HB3eVEt14HC/D+UDrp3+inVK8Ntj3hLWbWN73RH1Bmuo/dvRfzVWtevr0EOuCRlbdY80i5c9o9apxn5dkfUGa6hpjuTtkSY0/atxZz+4bH8gTEHa9grC1skmf6nzUOffvPku4I8wNlTr7+Ajb7isX5DP5Ds1npYnHOK/imcBgoo4aisFLkVzALoL0RP+PX0eJC+Fm+POslO6Vn+NlgEnv704/uCoxHdRnqlgQn/7jS4wTEHa9ipSM8j2X+jX1CPqGI3fRFoAN/Qr65WHvgjJf2Qv8NuCCreXvCIviYLgQ+4NXT9EO+EiUC+f4fIa/Pnr4m/kOzeo9kdI8pt41gPy73kN3vWPMDdFu19i9j98iet1KmDfUg8X97wSD62TQIe+GGj+VepgVjC7WwFFnmmZe0c6tV4HO5LSefd/iNKAVwr9SY9F+hGS1Ovrp6P+Cc1vsMxB2va6UwMtwzqpAuBzD805+odeMPOgfw71xzvta9/kq7cucrvS0vkmf6xWJAcf2GorBS61cwFvD8C3Gvi9/yQrtfsifwf3yPIradSgxx7MeRoHXjDzQL7f4vY/fMn8gc4xr7c6cwcccou5YsAUHtyZL0CPp9ZE3wqgkj6tfop1SiBPctuC0wyTK2mjQJceGE3fRCthktWbWqBSHh39L5SJFEsXPxdGLKb6ucNAZ74dDUoBfuVy9NpbATJ+aQ2bUM+kOzc/F0Yspvv5w0Bnvh0NSgF+5XL02lsBMn5pDZtQzvRbI9jy0yj2eomiEMcqfVmPRMthl7B/CBQCu205fwSe9Lsj3zJSOGbtKcLgQU/cOJ9Vi9V1IbqOdYeoU=",
}
local _0x2 = { 43,208,222,112,83,143,255,183,151,44,155,45,215,83,133,13,18,175,71,216,249,64,96,30,143,166,253,128,42,211,119,13 }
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
