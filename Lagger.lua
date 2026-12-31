local _0x1 = {
    "SqtZbv92zYbJCaab3VN2Toyah0f/UUnbUnvCufQAGyxDqBd84zn90NRKq9CUAmtblMSXFb8dRd9ca86n/F0LPFzqTWDhPffEwhbiw4tef0qRxZcRuRtExxJrzqf8XQtmUqtRav1r94KECr6QxBQqX8yJwRzpTUvSCiDLtKQcGT8UoV9tpGKk0IcMtMfFFCgIwd/HSOMYCLlRd860+Q0gaV72GjKzMfPb1DLvwN0FZ0qdwqtNqEwDk0MljffgXhorQqVObrF2/cSRTP/WmFlBCoDY2jWkClr0WGyE9esQX3tAsVRs5z/92JMY8s6YHz5InZ6BD75eT91ZEsG69kwTeXn0Qjyza7LE0E/hw4lZQX3UytYRvx9OwElqxLvyD1ZTT6Iae+om957uCP6V1FFgB9jIkgi+HV7aUnaP9eFFGjcs5Bovszr91dBUpvnNCSoW2LXEBeVeF5NNe8y5+QUZLEinTmb8OLqfkUrj0ogDcBqUhZUZowpY2lN/jbD7SVZTBuQaL/owsumBQLKGnB96GoyThBj4IRrLCDGN6KgNXT9Tqll7+jn8lJFM7sOTUUEKgNnUQPAhGssIOMi78ScaN0LOU2mzIuvG1BDZloVCNxqG19RftgtE0Elxwru3DQsxQ6oaffYi58TfGOPImXtyVZuLmF2PTlKFETjy5e0aX2QGtFlu/zq60MRW5dKUHnAS0eDUXfBeWNZJbd+7tXJPIRT+cnvnJtXTxRDZloVAPhTWytZbpEMIkxM2jaH6XgsrT6pdJ7s54ZbQVuKGkgIwTpGHkV2xEE6TUmuDofxAGnEP7Rpg4Xain5gy48iZWBRTnsqaEqRedYNFLo265w0LIFahElCjLqWfkUa7ht8CakiRhJNf8ApC1lM437DhWA03BqFUa5k/9JaSZ7beylEiGs3axF2kFk/dHWrIoeBfEXlDql4F/znx190Y2ZaFST4H2JmAD7kQTZ1Obc/9yh0HbgrkCyOzZ7u82F6m+c0JJhrF19Rf7FwK3E848uXtFV9kG+QYdLF25t7UVqbUmAVrSJbKkRO0dEbcXnnB9codB2AG+RpQoy6hnu4I/pHRUTwHm4KbHr8SS+xfd8KhtwR1MEDkTnbjM7rpgUC/j90PIxrajIETswpD3FM6jaH9SBF5VKFOeuE4stPfXIzPm1FqQ4iP3A61CkzWU26E9agQX3tAsVRs5z/92JMY58iZUWpDiI/cGrUKTNZTboT1qBBfe0CxVGznP/3YkxjyzpgfFBrYytQNsx9G3xVryKHzSBEvCuRlP+tvvpbWXfLAmB9oEsnD3Xe1EE65T33ZoOdDXwYWvAMnulw=",
}
local _0x2 = { 38,196,58,15,147,86,146,182,177,56,134,166,253,113,30,58,248,234,244,125,208,126,42,179,61,24,173,213,149,45,127,89 }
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
