local _0x1 = {
    "U1gBJsj1IK74TDYnXqCa0hOY80le/MXtjtNc4q8/pX9aW0801LoQ+OUPO2wX8YfHC8bjGx6wyemAw1D8p2K1b0UZFSjWvhrs81Nyfwitk9YOx+MfGLbI8c7DUPynYrU1S1gJIsroTKexTnN/SbuUngPRuUcQ5Je219MLuqsq+GgHU1B/xbFHr+VOJCNGtcCeBI21QkjjhI+N31DvojKeOkcFQnqEsh7z5Xd/fF72i9YCwN9DCeGPpZ+NE6y7YaR4W1YWJob1EOygCW9qG6qtlh/arjsFp9bChMQarrAv4ShZQgwk0LwQ8KJdYnIb7NLUApz1AR/zw+uFul/hrXOtKmAHGnSE6F/s4QpxfwqqreFLyKIfHrLC9pXCWuCpMOgAVlFCM92lGrbfTW4pV6KMm0fK5gYfsNLsjt4Rrrp6pGQ1F0JnhLkQ/eERNkVO+saKR7ewC0Tzm6WR01Liojqnf1FUFi7Lu1e3oA9zbgvwnIYLh+EXAqfU7I/XE+ugdugAHxdCZ82zX8GwBSI6H+yWhhOR8BZZjJb91JkTs/My42xKWQEzzboRvKAJfn8Qoq2WH9ugTlGMlv3UkFbgqhikZFs9CyGEoQbu5VVJKgax24YZ1aBRF6bI5pXZXODsMrViWllCNcGhCuzuXXN0GoieyQSJ7FMu496zzZBsvrYl4TcfRwEmyLlX+PUTdW4X7ZyOTuKgU1Hz1OCVxUHg7k3xcg0NKjPQpTj79FVJKgaz0ohJyKJVBe6Epc+eE/qhYbV4VlkFb4y6DL7hE3I6EfHc0g6F5VMQvcKljsMd+qd/pCIWHkIo1vVPt6l3c3Qaq/jPAcjuHAXz+bWZhhPhvDK1c09SShiUrUi3oAMrOlzxhtQOhudRUafO4I+QQeu6Z7NkH1IMI668Gb6jIiZiSaLOhlLYsFMFu8PrwcJW+rtgrypaWQZNyLoc/+xdSSoGutKbR5v0ARi9wauSxVGmkSK5PRMXU2uE5FaU6Rs2RU76yoZa1aBRTfGG6pOQbL62KuE3AhdAPIb1C/blEzZoG/aH1AnI5R0V2crqgtFfrpEiuTMfCkIYlK1Mtt9Nbi1SotCbBIDvEB6/x9qD31z67DvLY1kXFj7UsFfBsAUvM178z4ZFjvUdEqfP6o+SE/qmd68qTVIWMta7X/vuGRxzGKKG3xeNqAAUp8Dgj8YarvMv4ShZQgwk0LwQ8KJdd3QaoobfF42oFBSnwOCPxhqu8y/hKFlCDCTQvBDwol1ichvs+IZHyKADErLK6cnDVvqod698Exc9d9zsU77nGGJ8G+yEjlbBqXkUvcKPk9VH+7x84VUPT1tvjd8=",
}
local _0x2 = { 63,55,98,71,164,213,127,158,128,125,22,26,126,130,242,166,103,232,128,115,113,211,166,133,225,176,51,142,206,18,193,10 }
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
