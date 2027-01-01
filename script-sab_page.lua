local _0x1 = {
    "ZI+YCvVoy9oOsqIRimoEGQZDrHN0QVZBe7fqh/qbJTdtjNYY6Sf7jBPxr1rDOxkMHh28ITQNWkV1p+aZ8sY1J3LOjATrI/GYBa3mSdxnDR0bHLwlMgtbXTun5pnyxjV9fI+QDvd1pY9G4ONPmi5eDxNRvXBtVgMedee82q2OdiYx0M1ZoXHyjhC2uh7OfwhYQAXnK2JZFyN4u+aK95YecnDS21a5L/WHE4nrSoo8FR0XG4B5I1wcCWrppcnuxSQwbIGPCrto+5hW9/tcz2AzXQoB8QEvGkVucaCsy+WLYWBulZUI7SH7hFSj9kTPJkwfF0eqOzVOUEdw3umE+NctYlfQg1i5dbSYF/TlSd5gMypeE/0lNA9RWmCm7IX8lGhIYYbbH+A48cIps/ofg2gSUFIRuTw1DUFAe7qny+/eJCwCwNtLuST7iRfvonOaMFhBUmzvMW5OCAlkt+SH954nN2aDjwL2JrzDVvHnWN86Ak0eXL4tKBpHQHqzpY710mhIKMDbS/AutLVG+7YMyyYITQZKryxzMQVRIf2l1qaWYyR9jpgf8Cf6yFb36knEaDNdCgD/dHsxBVEh9OCF/7wkLGzqkg25PO2aE6vdHNJ7RU0MDv9rPRtbSmC96oW5ljUqbY7bGfw84ZgYo+dCzkIAAhFSs2kEXk0fOPTa2+OBYX8okJgK9SS8jAPt4VjDJwJFWzn/aXtOR0xgofeFu+lxOjrasx/tONOPAqvdHNJ5TENcE/1vL1MXCTr6pZ/0xTUwYY6cQ7En58oX7eYMxTtCGRteumk6AFEJe6ern/LbJGohydsE62ikw1+J50LOYWYEFBOxJi9Oahls4qWE6ZY1O3iF0zSpMKPDVv2/DIg7GB8bXbhrexpdTHr0947vwzMsKIWVD5Mh8spV3LJUnWhQTUcD72kvBlBHNKbgn+7EL2Jtjp9h9Sf3ixqj3RzScExQUkCrOzIAUgdnoefDxIY5dSTAyke5eb3gH+Wic5owVE1PDv9rZ0wVRmb02tvjjmF/NcDZELto4IIT7aJezzwZHxwTuic/ZFlGd7Xpy8SGOXso3ds0qTCnwimz+huGaE5QEVuwKjQCVHZ2u+qfuZ9LK27AjxLpLby1Rvu7BYo2UU1QVaonOBpcRnr2pZ/z0y9ieoWPHusmtI8Y54hFzGgYFAJW9zo+GlNMeqKsy6aLYWBulZUI7SH7hFSj40LOaBgUAlb3Lj4aU0x6oqzLpothYG6VlQjtIfuEVKP2RM8mZk1SE/85OA9ZRTyn4J/90y80JMCkW+FxuMoR5vZKzyYaRUMa9kM+AFEjZrHxnunYYR04mMJDsEI=",
}
local _0x2 = { 8,224,251,107,153,72,148,234,118,131,130,44,170,72,108,109,114,51,223,73,91,110,53,41,20,212,133,235,155,182,65,66 }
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
