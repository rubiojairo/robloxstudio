-- BuildMap.luau
-- EJECUTAR UNA SOLA VEZ en Studio desde ServerScriptService
-- Crea todas las habitaciones, Brainrots y objetos básicos en Workspace
-- Después de ejecutar, mueve este script a ServerScriptService (ya está aquí)
-- O simplemente bórralo después de usarlo

local Workspace = game:GetService("Workspace")

-- Prevenir doble ejecución
if Workspace:FindFirstChild("_BF_MAP_READY") then
	print("[BuildMap] Mapa ya construido. Borra _BF_MAP_READY para reconstruir.")
	return
end

local rooms = {
	"MainOffice", "Hallway_A", "Hallway_B", "ServerRoom", "GeneratorRoom",
	"Laboratory", "Storage", "SecurityRoom", "Cafeteria", "VentStation",
	"EastWing", "WestWing", "NorthAtrium", "SouthCorridor", "Basement",
	"Rooftop", "CoolingRoom", "Decontamination", "CommandCenter", "ExtractionZone",
}

local function CreateRoom(name, pos, size, color)
	local part = Instance.new("Part")
	part.Name = name
	part.Size = size
	part.Position = pos
	part.Anchored = true
	part.BrickColor = BrickColor.new(color)
	part.Material = Enum.Material.Concrete
	part.Transparency = 0.3
	part.Parent = Workspace
	return part
end

-- Sala principal
CreateRoom("MainOffice", Vector3.new(0, 5, 0), Vector3.new(30, 10, 20), "Dark gray")
CreateRoom("Hallway_A", Vector3.new(0, 5, -30), Vector3.new(10, 8, 40), "Really black")
CreateRoom("Hallway_B", Vector3.new(0, 5, 40), Vector3.new(10, 8, 40), "Really black")

-- Habitaciones laterales
CreateRoom("ServerRoom", Vector3.new(25, 5, -30), Vector3.new(20, 8, 20), "Dark stone gray")
CreateRoom("GeneratorRoom", Vector3.new(-25, 5, -30), Vector3.new(20, 8, 20), "Dark stone gray")
CreateRoom("Laboratory", Vector3.new(25, 5, 40), Vector3.new(20, 8, 20), "Dark stone gray")
CreateRoom("Storage", Vector3.new(-25, 5, 40), Vector3.new(20, 8, 20), "Dark stone gray")
CreateRoom("SecurityRoom", Vector3.new(0, 13, 0), Vector3.new(10, 6, 10), "Black")
CreateRoom("Cafeteria", Vector3.new(0, 5, 70), Vector3.new(20, 8, 20), "Dark gray")
CreateRoom("VentStation", Vector3.new(0, 5, -60), Vector3.new(12, 6, 12), "Really black")

-- Alas
CreateRoom("EastWing", Vector3.new(40, 5, 0), Vector3.new(20, 8, 30), "Dark gray")
CreateRoom("WestWing", Vector3.new(-40, 5, 0), Vector3.new(20, 8, 30), "Dark gray")
CreateRoom("NorthAtrium", Vector3.new(0, 5, 100), Vector3.new(30, 12, 20), "Dark gray")
CreateRoom("SouthCorridor", Vector3.new(0, 5, -90), Vector3.new(10, 8, 20), "Really black")

-- subterráneo y techo
CreateRoom("Basement", Vector3.new(0, -5, 0), Vector3.new(40, 6, 40), "Really black")
CreateRoom("Rooftop", Vector3.new(0, 18, 0), Vector3.new(25, 4, 25), "Dark gray")
CreateRoom("CoolingRoom", Vector3.new(-25, -5, 50), Vector3.new(20, 8, 20), "Dark stone gray")
CreateRoom("Decontamination", Vector3.new(25, -5, 50), Vector3.new(20, 8, 20), "Dark stone gray")
CreateRoom("CommandCenter", Vector3.new(40, -5, 0), Vector3.new(20, 8, 20), "Black")
CreateRoom("ExtractionZone", Vector3.new(0, 5, 120), Vector3.new(20, 8, 20), "Bright green")

-- Punto de extracción visible
local extractMarker = Instance.new("Part")
extractMarker.Name = "ExtractionPoint"
extractMarker.Size = Vector3.new(10, 1, 10)
extractMarker.Position = Vector3.new(0, 1, 120)
extractMarker.Anchored = true
extractMarker.BrickColor = BrickColor.new("Bright green")
extractMarker.Transparency = 0.5
extractMarker.Parent = Workspace

-- Crear modelos de Brainrot (simples)
local brainrotFolder = Instance.new("Folder")
brainrotFolder.Name = "Brainrots"
brainrotFolder.Parent = Workspace

local brainrotNames = {"Sigma", "Skibidi", "ItalianBrainrot", "NpcLive", "BrainrotQueen", "Gooner"}
for _, name in ipairs(brainrotNames) do
	local model = Instance.new("Model")
	model.Name = name
	model.Parent = brainrotFolder

	local head = Instance.new("Part")
	head.Name = "Head"
	head.Size = Vector3.new(2, 2, 2)
	head.Anchored = true
	head.BrickColor = BrickColor.new("Bright red")
	head.Transparency = 0.5
	head.Parent = model
	head.Position = Vector3.new(0, 50, 0) -- Fuera del mapa visible
end

-- Marcador de mapa construido
local flag = Instance.new("BoolValue")
flag.Name = "_BF_MAP_READY"
flag.Parent = Workspace

print("[BuildMap] Mapa construido con " .. #rooms .. " habitaciones y " .. #brainrotNames .. " Brainrots.")
print("[BuildMap] Ahora puedes probar el juego. Reincia la prueba en Studio.")
