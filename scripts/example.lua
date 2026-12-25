-- Ejemplo de script personalizado para Chocola Duel Spoofer Visual.
-- El panel ya agregó CHOCOLA_DUEL_CONFIG (API_URL, TOKEN, CLIENT_ID) arriba.
-- Si marcaste "Añadir logger", el logger ya está corriendo antes de este código.

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local config = CHOCOLA_DUEL_CONFIG

print("Script personalizado cargado para " .. LocalPlayer.Name .. " | cliente " .. tostring(config and config.CLIENT_ID or ""))

-- Tu lógica personalizada aquí.
