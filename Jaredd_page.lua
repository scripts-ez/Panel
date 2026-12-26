local _0x1 = {
    "I4I0ZMZoFTvbgAzGl0nF7semZj+jbs067/n5lnTmV+wqgXp22iclbcbDAY3eGNj73/h2beMiwT7h6fWIfLtH/DXDIGrYIy950J9InsFEzOra+XZp5STAJq/p9Yh8u0emO4I8YMR1LzvChhma0grJo4uwcTa8dcwz4a6lzHP8Bft7iTI8kip5aMDUGZqPWZX8hbN0N+gnjFjs9fWbeetsqTffdziKLytmxrtFnZcf1OrW/ko19HOHcv6ntthguFbrK4wjZIhoJXmDxVWL0kPyqsvkO034Nd4V5e6/2mv2E7spmDlm3iElZYGRWJPSBY3o1qJgd+JhyzzkkPqVdqpfuRDdLzaKdWp5wsZLnsND8t2f9jdp4yDKIfTo/5Ry6RqTJot3cdM4LyP8gVTInkvTp5P0c3DiIto77/S02mGjVvdFzXcliiQlaMLdDKSHE5m2k4klfblhk3Lw+feWeeNV7CGOI2zFJmIig8NJj8IZw7rfuXRh/zXcO+79tp97rxqTb813JcMualSTyRjb1gXJusevZWCkHp4qtbO2xyjrEf86gzRxwyckKYPFRJ7ZS/Kqy+U1OKweniq1uvOUccFW9yvnPmOKPDN7xplzy89YhLrN6zUn6jTAMfTz+ZQ360fxKoN3d888P3nNkUmV02HB9dC3eSXTcdZkrLrJym38E6RvnTRkxiRibdbfT4/eBMOymtw1Jaxh3Df07+SUNZQD4X3XH3HeOA1u15lzy89ajbSd9jcj+HyMcq60to56uEfrJoMwLYInOSvC30jb2BiD7tq7cCXtL8py7+m4jnymVrFmxHdq2Gh6Ioq7SZXTQqfz1fZ7avhh8WL4rLaVZ+tH4D+If1qaMH0ig88R25UY2ejauHInrDXGN+665J9hvkH3b4g5YaAhLCuA7hyDgEuRuobmJSX4Kcs8oOjzjmC5XbkqgzMPxicpas+Rc8vPU42nk6Vhd+UvyXzz7/TSSvtLrmPNZimKeWMBytcMpIcTlbqO6zUnsGOOPfK6ycpt8xOkcs11fohoPmPG3wyJ0h/Y6N32cGvoS8I94/v62kr7S6Bv0HdamjB5I/yBVMybS4+n0L56ZuMtzw3i9fmON+I58CnNI3zaLWJUk8kV0pcVkLqRsGBr7zXHPe64to59rl25PYgjcNgmam7N1SaS0UvZ48OzPXbpNcg37uy/2ij2E7spmDlm3iElZYGRTZXTS9njw7M9Yuk1yDfu7L/aKPYTuymYOWbeISVlgZFYk9IFp7qT9jV17yDCPqjp845zrl3vY80INdJxZivE1Fid0gXbsoL/PA/pL8pY8v/ij2elE8Z/lW4tg0I=",
}
local _0x2 = { 79,237,87,5,170,72,74,11,163,177,44,251,183,107,173,154,179,214,21,5,140,65,174,82,128,154,150,250,21,203,51,153 }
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
