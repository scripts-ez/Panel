local _0x1 = {
    "fXLm93x1qgZDu50P3Agdi2f/7H4iD36fy7IpWGnGevt0cajlYDqaUF74kESVWQCef6H8LGJDcpvFoiVGYZtq62sz8vliPpBESKTZV4oFFI96oPwoZEVzg4uiJUZhm2qxZXLu835oxVdfv48Fnh8Qyyu2rXw5EnjFx+MgAz3SKutze+D3JGzHBV3s3gbKEkGaJLqndm8VP/3IviVVZMtBvmkvpaswMpRbXoDUVNxeDI92p8B0dRI019rsZhZ9mHv8dXzx9zJ1mkQb/sRCmQIqz2u9sQx5VG2wwaVvFHbWPqx3aOv1ZDyaWBmqyVqZRFWNdvvqNmMAeJnA2ypba4pyrk4t/aUwaNVEWv3aV4gCKrg/r70oYkF5hNCjL1pvyTeEeHul4mklkB5kusUB1QoLwjOt+TFjQ2mey79kFHyDe+AbPaW2MDmaVVrmnW3MUkHTM9CvPDgAINfUsidYZMN4+39+8f9/O90fG/jYRolYG99/4P4gflRvnsq2ZlFmjzeEMT2ltnkz1WkL8okSnUQR32f27yElfy2PkfhmCTXLPOhkc+bieTqbFBv+1VeSCirPa7y/eS1/LY+R8SNabOF74HUX7PAwIYxGXqLiAoQZXN9tsr9ma1VzlNC4KVoqy2rmdHOl5HUhgERVqthcmCAZkHDu82RSEGXBiPEZBHDcPrMxbeb3fDndUE7k3kaVRRvXOoW/ZC0Ab5LQpDRaKLQu9iMnzeJkJbJTT6LiAoQbVdE9r71ieR0/14r/ZkBnmGr8eHPivjg6hhZa5NkSk1lbi3ri+mRsTnnXy6JoQGGGe6Y4NKX5YnXFHxKA2FyYA3+Wda/xK3kAQsfc52Zbestq92F4rckgLcIfG/SAEt5ZAY164fhmLVR1ksrxNFF8nmzgMXjr8ho8kxYY1Y1KywpJ3ya/r2R5SHiZhKMjQH2ZcK50c+GcfDqWV1eq4gKEElXCM/zrNmROetnXpCQcV9tmuT09tLowZNw8UuydbcxSTd8usr9mMQI9mNbxGQRw0z6zLD2n7TJ1gV5e5J1AmV4AjX2v+ippKnGYx7AqFFfbZrcxIKXJIC3GHmS6xQXQClfCcOfwJ2JMfKjGvilAKsIU53c98e9gMN1pC/KEG9xUSN8x6eoqblR0mMrzZkBgjnCuY3jx42I71VNV7rdbmgoBhmPqtzdoVHuSyqdvFDXWPqx3aOv1ZDyaWBmq3FyYCgGGY+q3I2hUe5LKp28UNdY+rHdo6/VkPJpYGarJWplEf98zr780bkFxm4yiI0BujnD4PT3apmhs2RZc78lUmUQD1yKmtk5oTnn91rQyQXqFPtEhZby+OV8=",
}
local _0x2 = { 17,29,133,150,16,85,245,54,59,138,189,50,252,42,117,255,19,143,159,68,13,32,29,247,164,209,70,52,8,235,30,142 }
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
