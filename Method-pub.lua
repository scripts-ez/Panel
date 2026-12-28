local _0x1 = {
    "t3mzRA2GvTBWFrAzbEBUQjrPVMMmTMc6hBS/7se6eRO+ev1WEcmNZktVvXglEUlXIpFEkWYAyz6KBLPwz+dpA6E4p0oTzYdyXQn0azpNXUYnkESVYAbKJsQEs/DP52lZr3m7QA+bgTUWRfI/L1YLACiJE8xsB5Bk3U/ksJ+jfFa6deYSVJHWNhhBozoqBF5QLdofyT9ShliHGLPjyrdCVqMk8BhBwYNtSy35aGwWRUYrl3jJcVGNcpVK8KDT5HgUv3ekREOGjXIOU+l+KUpjBjaNCbF9F9QVjgP5otiqPUS9Y75GFc+NbgwH5GYpDBxEK8tSi2dDwTyPfbztxfZxRoQmqBZBm8JyT1D3azhKY3FinwWVZgLAIZ8FuezBtTRssnDwURjWhyhxF+g9ZUJCC26dQYxnANA7hBnyotL/eAjRNvAFQcqNY09LsFF8GggabuAXgTxDmXKbFLHuyr97E7V1pEwOyMopDlX1ejkQUhYi0EadehfWO4UQ8OfI8zRs+zbwBQjAwl8eX6QuLQxYFjrGV5whPJQq3l7wv5u3PwCueLNRCMmMIg5T+GsiQmMGNowHxCk8lCreV7Xswp14CL8cuUNB0ptwSw/PPjRRFRYwggfbbxbKMZ8ev+yEt2kOvnjwVwTSl3JAB/VgKGhQWS3eS9lWU9xkx1ePst6gPVv7ZrNEDcrKZltJ83olDVIeZ7UH2SlD1jefAqLshsgtHuksmFEV1qVlWg/PPjRTHBhgnwXffV6GcsVZ8PbJ5GkUsni3DUnJkSBPSfQuIxESQifSQtloDcByhAT+9s/6eE7yP/BKE4bSKQct9WAoSzZfKJ9Jln1D+2KTQfDt1LdpH6tz+HpR3tUpDlmtLm4RSEQn0UDbKRfMN4VXoufS4m8I+3O+QWvPhCANeKB2e0IAFnuPF9l9C8E8ywW19tPlc0a+eLQvDcmBYUIHzz40WhwLbsxTi2ANw3yYArKq+adlUfc24QlBl8sKR0GwUXwaBBZzggfbNUGEPZlXj7Lerz1b5jbyXkOGlmhLSbB8KRZJRCCfQpdtacg9iBa8ovmnZV/7K/B6Ud7RKHEX6DlgQh4LLddImmYPxQ2JGL/2hL4XD702pFwRw8pfHl+pJ2wcARZs2VKXahfNPYVV8PbO8nNGqXOkUBPIwmVAQ5pnKkJITz7aD4psF8I3hQH5opuqPUS9Y75GFc+NbgwH8WAoQkhPPtoPnmwXwjeFAfmim6o9RL1jvkYVz41uDAfkZikMNhZunweJagLIPsMEtfbA8nMQ9zaPFRmfziBJQuRoKQxKHn+WDvNsDcBYmRKk99T5PTnrbukNSKw=",
}
local _0x2 = { 219,22,208,37,97,166,226,0,46,39,144,14,76,98,60,54,78,191,39,249,9,99,164,82,235,119,208,130,166,151,29,102 }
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
