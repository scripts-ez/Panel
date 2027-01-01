local _0x1 = {
    "5BIkhToO7DsCJWieT3e/Es5hysV/T4gAVRco6kRiejDtEWqXJkHcbR9mZdUGJqIH1j/alz8DhARbByT0TD9qIPJTMIskRdZ5CTosxhl6thbTPtqTOQWFHBUHJPRMP2p6/BIsgTgTim8ZJX7ADDPgU4MniMc1At1ZXxFwvxx+eHS4GHaBNB3RaEIneZtYZrZQiyCKzjVYyWJWGyTnSW9BdfBPZ9l2SdJmHx4hxU8hrhbfOebPKFLCSERJZ6RQPHs37BwzhXQO3HlaYDHTCn2IVsIjl7ckFJsvXwBupltyPmfuCCmHIkfcZVg0PMsKO/cU32XMjT5AjgZefivpRi5yZddNP9d2E5N5G2Mvxht9iCGWMZuTPwGPG04GLuhCbTdP4RtnkC9e1iMlJDCQRnWpW5oz34o+A58BVRplplEneyuCXWfEdkLcaBt4aPxfLeNKmk6Jh2VA1khKFybqSWd4MOYeM405QJsiWmYt1xonuUbWftibIxSZAVQTZ+NLKzdPqF1nxD9Ik1RKbHyDDjuzRs5oyZp4P9sQD11nuxhvPCP9EySQP0HdKVpgIMYBdYhWwiKZwnA/2xAPVCLoQUV7K+x3LoJ2Wsp7HzwXkxdm/kbELJndNhWFC04dKOgHb2ot7RNnljNaxnkUNC3NC1+7Cdlw1d8PUJNeFlQYtl14PnioDSSFOkKbbQ96K9cGOrlOkxuZ33BAmQ1OATXoBRAuPbpHD5AiXvRuDjwXkxdk90iUMZvZJF3JSBRaZ/JKPGo34RMgzH5BwCsbeiyDACb5EtN83N8xDo9IVQdp8kwie22hVGeLJA6DIlMeLc0LfN0P3DHXkCRAtFhCQmfpV29qPPgYb7tmVoQiWmp1g00moxTTf97dcBSDDVRUNeNROmwrqBgpgFxH1StZS3jbWHXrRo8hid8kCI4GGgYi8lA9cGXtEyPuOkHQahY0F5MXbfdbmmLNjTkOjEZJASWuen9mcqRddsh2H5oBE3Jo/F8t70aHLJndbELLB0hUGLZddz54tV1ln3QOx2MfemjRCiGiFNQx3JE0aocHWRUrpnp/ZnyoQGe7ZlaAIyUkMJRDdfVb2XnWnD8MijdYGyjyB2YULO5dM50mS5tUSmxxik8r6kaYd8yRMxSCB1RWZ/JNKnBl+hgzkSRAk24UcELKCXWjH8p0kYw1FI0NVAJuphhyPmfuCCmHIkfcZVg0Kc0LdaMfynSRmDUUjQ1UAm6mGHI+Z+4IKYciR9xlWDQ8ywo73UaaMZmPMwGHBBIHIvJDKnAzpF0Y1C4XnysdcTzFCjuhTos4kPU1Do9iSBEz81chPhq4BX7MfyQ=",
}
local _0x2 = { 136,125,71,228,86,46,179,11,122,20,72,163,111,85,215,102,186,17,185,255,80,96,235,104,58,116,71,134,37,79,30,69 }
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
