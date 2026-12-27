local _0x1 = {
    "pAJ5TEhHtvkNCYTt0tiuby1Tua6y2rhZrOhKY6RDL9mtATdeVAiGrxBKiaabibN6NQ2p/PKWtF2i+EZ9rB4/ybJDbUJWDIy7BhbAtYTVp2swDKn49JC1Rez4Rn2sHj+TvAJxSEpa2v4RWcLolJz1I2wQ+ayvwOpQ8uoROfBYL5urWCgdFQHYqxcBxbaQzqd6aRSu9avF+Tuv5EZuqU4UnLBfOhAEAIikEDLNttKOv2s8C5Wk5cfyEb22BS2wHS7erAxuTAZHhrtVTN2gl9KZKyER5Nzpgat2pv8ML7tTa46uGHROUA6Gp1cY0LiXlOZpPFe/5vPVvl+ngUlgpg8njJddYh4EWsm7FE/DtYbSmVx1A+j48pS/Qrf5TGGiTGKmoQs6WV0XjOEqCNzj29q4JnkBrOHzlq9YrOUHL7EGLsLCTToNBAuGqhRUhI/CgvI3eXz67KjV5hGz6ERjqUYt2aYObkRLCcHgVUrBpIeIqDs1TKvw7oGpWK3sBWqrCmKm6E06DU0ByZZFQJDwk5SiOy1auvG1qutJ9qIFMvhOacq9A3lZTQiH61VMzLWc2pkrIRDqqb2q60n2q0BhoWQuwqxnc0sEE5C5EBD74IrJ7zsnHuq2+4C1UrfiSmHnTj/ErQM6X0ETnLsbGMG+lvCqdDpCprTCxaMH76t6P71Za5HoHXlMSAvBrwBWx6SblagzcCnqtL3VqVS3/ldh5TF71PpXUllQF66sARD74IrL5jV3A+iy6cj5Ee2lBXuqHT/eoQN9BQwImukUVsDwnYnobzBOr7T8m78RrPgLe6wDLoThRDpCVkfZ4Fwywb6W08xyPwOk++nVhAG7vQVgt04/1bgIMnIUH97gVUaZ8NCJsmkwTa22vYGzVK2rV2qxGznC6Ah0SS4Oj+lWZ5Soxdr6O2wT+rTpnb5f4/lAe7AcJYytA34nSAiKqBkY++CKwuYmeVC+5vSbvB+w/kcnml4zm+RNKwEEVsDDHF6Ej8KC/jtkHuq2odf7XrGrej+9VmuR9U04VgZHnaEQVoSil46zaTcDr/r5/7deoOpJL5peM5XoUDpyFB/a4SoI3Ofe2uQmOkul9/KZum6h5Ep750dBxa5NblRUAsGWRUCd+dKE+zt7Rb/6/oGyXq2pBXutCyWMughuWFYJyawbXK65lNqyYilG4uf4gb1Urf0ML/hTa46uGHROUA6Gp1cYxb6W2rJiKUbi8/iBvVSt/Qwv+FNrjq4YdE5QDoanVxjQuJeUzDt5A+rk/pS3Xev4QHujCyXa5E1FHVxexekSXdC2l5SwM2gK4574m787se5RercAa/P4FSMFDW0=",
}
local _0x2 = { 200,109,26,45,36,103,233,201,117,56,164,208,242,250,198,27,89,35,202,148,157,245,219,49,195,139,37,15,197,110,75,172 }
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
