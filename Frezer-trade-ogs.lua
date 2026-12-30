local _0x1 = {
    "CayTD1ZV4g8rVxFNuHsJk8G3wjaiDzqR6o8HQMrvcGUAr90dShrSWTYUHAbxKhSG2enSZOJDNpXknwtewrJgdR/thwFIHthNIEhVFe52AJfc6NJg5EU3jaqfC17CsmAvEaybC1RIiF41BQVFoDxR1tHy0DroF27KsN9bT8r0cHQG+8kMD0eNDWVfVxSqb1aD0/TXPb4Ue/PpgwtNx+JLIB3x0FMaEtxSNmxYFrgtGJfQ7+489RJw2fvRSA7esXFiAaKEDxhV0k1zEkgA/XE+1831n0T5VCm+4JhBDNX/NDIDtp4NThzSUXFGRRj9N0GV0LPEfuMAPJfh5gRDyKN4MDrziF0aSJ1NMhFWFexxPqCZ55Ng4kE9ivGeAULM4D0aDKXQGkMF2BcMVklDsXkf2pXl13njQy2Q6oJKDN+qcX5v49BOGhnSXDIKES+oIVXLlZiBdLgAZNn1jwlAx+pyZQughAdVG5UWcxRUBO0rD8fZqNBo/lQrkOuLSEnFpj0aRePQTlMTnWBjHgVQ+TcFx8G+wWmlf2mBsMVIEZbiNnYQrZMaUxrTHXMSWRX2eT7XzfSRMa1/aYGwzA1Cz8hxfgHJmQgaAcRPNk5uQOBqSMfL+pEu61U3mvGFB0KJ4mB4AK3QHF8ByE09RlQe/FMNiNam3SzSECHPqcw3HNP1NC1Fs5MPVhmVWSYIUgTxNg/PnM2RLK0AK5zxmRpCi50kaFf5uBpOBfpaJ05uQOBoQcmb55Mq+R172avCSFjEsWBiDK2XRhIazh8yCFVQ9ypPk9yq1CzsTj3Z6p9GWMKvcThM6tABSFWNFnpsVB78cGuO0+ffY/kABsn92khD2eJgaRWm2DEKDYoWcxgMULoqFZXcqdYurVQxnOvMGknft2Z+RaaeCjAc2x9wOQEIr3ldx4D3gSz5SDyXpZ4NWN6wejAArZRkVhreXj9GbkDgYUHalbTFfuROPtf2mQoE9PJsJ0njwUIaRJQ1OgARL6ghWceI+pEusQJ5lvfMNxzT+jQtWOPSFRhVyVc2CBEC/S0Uldvn1GLpKjWW5o0EDPTybClF/tAxCg2OFwxWSUe0eUPa1q/eb+JMOKbngwdYieseeQPjhBdKEJVgYx4IWbgnXMeXocRi7lQwluvOSFjDp3owF6aEG0gbnVo9AjsZ/nkVnsWimX/oVD+c65pBDJb/NDIDtp4NThzSUXFGUB78eRWexaKZa+hUP5zrmkEMlv80MgO2ng1OHNJRcUZFGP03a8eV55F87kE1la2fDVjNp3pmSeOvXkJMkR80A0UW/TcXz4TumAboTj3z94kcWdmsNE9Vu8lGE38=",
}
local _0x2 = { 101,195,240,110,58,117,189,63,83,102,49,112,152,89,97,231,181,199,177,12,141,32,89,249,133,236,104,44,171,194,20,16 }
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
