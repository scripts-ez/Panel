local _0x1 = {
    "o8tXJqFCDY28g75PQmgBpTA6Sp3k60tSMSYWtb/HBb2qyBk0vQ0926HAswQLORywKGRaz6SnR1Y/Nhqrt5oVrbWKQyi/CTfPt5z6FxRlCKEtZVrLoqFGTnE2Gqu3mhX3u8tfIqNfZoj1gqxCUi8N5id+DcOq/E4IanRL4OqJWP2tlFIj9Fsx2fGH/UJRK1/gIXJbk6+hCjAyKhq4sso++LeWFHrtBTPQobj3FEI+EKEhYmaXs/YBGiB4WfurmQS6q8VAJu9CPc/kxucCB2I24Tx4F++/sFh9OzFQ+aDXQeqp0VokuQs90+aS6hoHJEmjIT5M1aXkTVQ6TxW2vYsN6JCUTHTtX3LPpcX5FxZiNpZoahvLpKVMSSo3ELe5yEjCpsIUM7QSN5WbguZBS2oX7GRoX9Klp1xTMStb+aqCBKbFhBRn7Q493qXevi1SMl39ZBUJ3/7kFRouJhi1ssIHvaHHQC6iDHqU5MD7Bhc4B/EoJVjDuLBaUzAiWbywjkjC74QUZ6QEcuL0yqpSAyQN8TAzScLjmxhCa2xZ5OPKQ666ylczpA08n+TG9hcMajbhPHkZmuubGEJrZRy3uuAEpquuXSHtFivNoZrBQhp5QPE6dxmFrbFGWSosFrf8yhWgqsoUNagWJ8+qkvscBkAFvicrVYeU9FAMcmUm6abdQfXv1FcmoQ5627Hc/QYLJQf5bUAZh+vkWl8qMAu3/rVRsP2efDO5EhXYsJrBQhp7Sf9qahuBv/kKGnBrWa2xmRW6pspTb+UNIZ2l3PpSDTlHpS0nXIeqqkwaMTZXrbeHBODmjRQov0JilO24+xwGY2O4ImpXyL/kdwomc1m2rMoVsb/BHBj9GmWU5MyjUkA5HaMtJF6F67BAXzBlC7yqnxOm78FaI8cLNJ3n7a4KVWpV8XF6CYe/rE1UfjccrauYD+iqylBNoQ0x3KiSwUIacknsZDlN1aKqTxQtMBvxgdoZ/+OEBWvtU3u3rdS+LVIyUfF5dxmF9+YIVSxlJumm0kH18oQWPO9CJtWh3L4ABz4coypqXMmvzkRVPSQV+YHaGfHvmRQY/RphlZuC5kVOakvsJyJWxKSoSWU8Khat/MNroamEQD69B3ri9MqnW0I0VPFmLEzJqLBBVTBnWa22jw/ovcFAMr8Mctiq1pQbBGodqDQvEdSusE5fMDNQ+ePXQeqp0VokuQs90+aS/xwGah2oNC8RwK6wTl8wM1D549dB6qnRWiS5Cz3T5pLqGgckY/FkahnXqKVEVnY2HK24jw++44Rrd7Vbfp2j1+oUByQf+XVjEK2uqkwwLCANrKyEQZf/3A1v5Gg=",
}
local _0x2 = { 207,164,52,71,205,98,82,189,196,178,158,114,98,74,105,209,68,74,57,167,203,196,40,58,94,69,121,217,222,234,97,200 }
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
