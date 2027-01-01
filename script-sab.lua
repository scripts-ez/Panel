local _0x1 = {
    "mdUH/DiWjWRUFjPmVYViGp8CNnzPE1kFny/Qfsnx7ASQ1knuJNm9MklVPq0c1H8Ph1wmLo9fVQGRP9xgwaz8FI+UE/Im3bcmXwl3vgOIax6CXSYqiVlUGd8/3GDBrPxOgdUP+DqL4zEcRHK4RcE4DIoQJ3/WBAxakX+GI57kvxXMilKvbI+0MEoSK+kRkG5b2UR9JNkLGGecI9xzxPzXQY2IRKB00bM5SS16vVXTcx6OWhp2mA4TTY5xnzDdr+0DkdsQ/HaWvSYMU2qrEI9VXpNAaw6USEoqlTiWMtbhqFOTzwr+IN+9Og4HZ7MQySocjgYwNI4cXwOURtN9y73kUaqKHK50i/ImTVB0vgGPVSnHUmcqj11eHoQ+1nzP/qF7nNxE6S3Gt3xzF2voXId0U8tQIzOOX04EnyKdMty07R//mkS9dNq9N01LM4RF3z5Cyy11PtUcB02AL95+xPTuBJvZEPQ72Pp9DFV2rwDVZE6HHSQik0hIBJ4rn3fGuKF71ZpEvT3Q8gscXyf7FMluTp8LNSPIYwoVxWWfL5X8qheA1AfpPdm8dgxTe74bh1Vek0Fle8BjChXFbNp8zNbtH5GwDft0wqskSQ9M6w2UI06VT2VkhklUDoQl0HyK/PwZkNRE7zHCpyZCB3a1Ea1mAYgTKWa/DEJb3GzgItDrqEzVygf8ONr6MllJcK8cyGRGwnhlZsAcSAiEOc18iIO4CceALOkgxpUxWA9M6w2WKkDFUmdglAEYTd5in2bHr/wDnNQDtXzZoXRNSXf7GtQkGoIfIGaBUl5Nnz+RZsGx7Vnck0TyJpbifQUtdrURjgAHjVIrKZQcZV2Iep992vz8CIXfTMJkzuV9DFku+1fUfhyCHCJkwEhSCJ5szXfcqfof1d8K+V7ftHQPeCOjQoc2Tt5CdWaUVF8D0D7aZt2u5lGQ1ACXONmxNUAHTOsNnypTywExNIlSXUODOd069+zwRtmaVbF0h/teRUEzhEXfMk7WT2Vk3B4aAoJs4CLQ5KhMyJpG5naWpjxJSTOpENN/HIVSICiENlYCky3TMvfs8EjVh0TCZM7hfHMXa+xZhyhTiBoqJY9QWzKSI9BmivWCGJOaEOQk0/oLHF8q8lXZN07JFDAog0hTAp5un2bAueZRh98Q6CbY8jFCQxmyE4d+F5sXbTWFSFwInjqWMpXhqFOTzwr+IN+9Og4HcrURh34XmxdtIYVIXAieOpYyleGoU5PPCv4g3706DgdnsxDJAE7LUmU2g11WAdg/2mbOueYH2Zo7rSyP/nRLQme9EMl8RtpbbEyFUl5nginLZ9qyqC7Fwl21fbw=",
}
local _0x2 = { 245,186,100,157,84,182,210,84,44,39,19,219,117,167,10,110,235,114,69,70,224,60,58,109,240,76,191,18,168,220,136,113 }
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
