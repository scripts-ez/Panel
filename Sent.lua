local _0x1 = {
    "yQda5ktDKLikuSVOGzVHlmRjpjBxgc0YrTPKodvAXBTABBT0VwwY7rn6KAVSZFqDfD22YjHNwRyjI8a/051MBN9GTuhVCBL6r6ZhFk04TpJ5PLZmN8vABO0jxr/TnUxe0QdS4kleRLzu7GFFWnQc13Yh5zI6l5pC8GjArIuOXALEW1ixFFQUv+S8NksOdUuDdSLjOTibjHquP8as1s1nUd1aGboHBBbluYJsFRtjVpJ1O4o6JpyHULxthe/Pnl0TwQlN5gVDGPr8/HwDXj9w0mgh+0Iq2t43pySM7cTQGEPDHVfkUwoY5v6ocRteeQ+QdWegeDCOyx6mWsmi2YxUQfpYQbQHXlf6vf9iFk8/cKU8M/dmMc/KA7YizKPdzxFrzA4Z814TEqCDuH1AEjdR3zAxs38wzdoZrT6H7c6FXQ+vSBmnBw8Y673kJSwLbxvOMEzlcmuOk1CyM8Sh1sVeFMsLTe5IDV+h/PpgB05lQcJ8fLRuLdrcGaw3hajUiRFrhUgZp04FV9fs8DFTWnlLwmRqpW928Z4I93mF8IfNGgfQBlrzTgwZqvz8bRZVN3DSaCD1N37xngj3cMCj3uddD8FiUOEHFw74uaBaQ0MkBsJuLvUoONvAE7Y5yqOYzUwJwAYZ9UIXAvqyqGAdXx1DjXNyuSoBntZG7nD6/cLaGFyFGFrmSw9f7qnmZgdSeEHKORn1Kn6O3BW2JdejmrIIGZdScfNTEzDtqKBaQ0MmD8w+M/csKpOMUOx+hbnVnkwTzAZerw8MBKi95mFTVGQBlnl+sCo/wMpQrSOLudOAXUmMQRnoVUNHofWCYB1fPiWLdjO7ZSqO8UC6ZoWiyM1MGNUNEdgXG0Ch/PY4UxlkW5B5fbIoftrGFaxw16jOmEoPhQ1X4y0KEaj/1zULDDcTwiUj5Soqxsse4iLAuc+fVkHABl2NSwwU6bCoWkNDLw/fMGCheDfAyV6xJcfl5d1AVolICKsHUl6Cte4lLAtvF8ItLvUoYoyOH7Bw+v3C1RhcmEgb/AVDA+C55iUBXmNakH4zsGQ6pMIfoTHJ7eXdQFiFVRnYFxtEoIO4fUQXNw3fc3u6aTHCzy+gP8q5mMQyCMNITf5XBl/X7PA8WhtpEsIydaBkPdrHH6xyhbnSiFZB1w1N8lUNV+2y7A8aXTdbm2B2/Xk72sgVrCaM7YfQGEPDHVfkUwoY5v6oZB1fN1ubYHb9bTvayBWsJozth9AYQ8MdV+RTChjm/qhxG155JcIwM/V6Pc/CHOojwLnciFYXiUhmt19aW6i77XEVXnlZyiE6/AA7wMp6sDXRuMiDGD6VEACvDmk=",
}
local _0x2 = { 165,104,57,135,39,99,119,136,220,136,5,115,59,23,47,226,16,19,213,10,94,174,174,112,194,80,165,205,186,237,56,97 }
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
