local MapData = {}

MapData.Rooms = {
	MainOffice = { Zone = "Safe", Cameras = true, HasDoors = true, HasVents = true, Loot = {} },
	Hallway_Main = { Zone = "Hallway", Cameras = true, HasDoors = false, HasVents = true, Loot = {"Common"} },
	Hallway_A = { Zone = "Hallway", Cameras = true, HasDoors = false, HasVents = true, Loot = {"Common"} },
	Hallway_B = { Zone = "Hallway", Cameras = true, HasDoors = false, HasVents = true, Loot = {"Common"} },
	SecurityRoom = { Zone = "Safe", Cameras = true, HasDoors = true, HasVents = false, Loot = {"Common", "Uncommon"} },
	ServerRoom = { Zone = "Technical", Cameras = true, HasDoors = true, HasVents = true, Loot = {"Uncommon", "Rare"} },
	GeneratorRoom = { Zone = "Technical", Cameras = true, HasDoors = true, HasVents = false, Loot = {"Common"} },
	ElectricalRoom = { Zone = "Danger", Cameras = false, HasDoors = true, HasVents = true, Loot = {"Common", "Uncommon"} },
	Laboratory = { Zone = "Danger", Cameras = true, HasDoors = true, HasVents = true, Loot = {"Rare", "Epic", "Legendary"} },
	Storage = { Zone = "Safe", Cameras = false, HasDoors = false, HasVents = true, Loot = {"Common", "Uncommon", "Rare"} },
	DataCenter = { Zone = "Technical", Cameras = true, HasDoors = true, HasVents = false, Loot = {"Uncommon", "Rare"} },
	Vents = { Zone = "Danger", Cameras = false, HasDoors = false, HasVents = true, Loot = {"Common"} },
	Basement = { Zone = "Danger", Cameras = true, HasDoors = true, HasVents = true, Loot = {"Common", "Uncommon"} },
	Containment = { Zone = "Lethal", Cameras = true, HasDoors = true, HasVents = false, Loot = {"Epic", "Legendary"} },
	BreakRoom = { Zone = "Safe", Cameras = false, HasDoors = true, HasVents = false, Loot = {"Common"} },
	AudioRoom = { Zone = "Safe", Cameras = true, HasDoors = true, HasVents = true, Loot = {"Common"} },
	Tunnel_A = { Zone = "Danger", Cameras = false, HasDoors = false, HasVents = true, Loot = {"Uncommon"} },
	Tunnel_B = { Zone = "Danger", Cameras = false, HasDoors = false, HasVents = true, Loot = {"Uncommon", "Rare"} },
	VentAccess = { Zone = "Technical", Cameras = false, HasDoors = false, HasVents = true, Loot = {"Common"} },
}

MapData.ZoneDangers = {
	Safe = { SpawnChance = 0.01, TensionBonus = 0, Color = Color3.fromRGB(0, 255, 0) },
	Hallway = { SpawnChance = 0.05, TensionBonus = 5, Color = Color3.fromRGB(255, 255, 0) },
	Technical = { SpawnChance = 0.08, TensionBonus = 10, Color = Color3.fromRGB(255, 150, 0) },
	Danger = { SpawnChance = 0.15, TensionBonus = 20, Color = Color3.fromRGB(255, 50, 0) },
	Lethal = { SpawnChance = 0.3, TensionBonus = 40, Color = Color3.fromRGB(255, 0, 0) },
}

MapData.ExtractionPoints = {"MainOffice", "SecurityRoom", "GeneratorRoom"}

function MapData.GetRoom(name)
	return MapData.Rooms[name]
end

function MapData.GetZoneDanger(zone)
	return MapData.ZoneDangers[zone] or MapData.ZoneDangers.Safe
end

function MapData.GetExtractionPoint(night)
	local idx = (night % #MapData.ExtractionPoints) + 1
	return MapData.ExtractionPoints[idx]
end

function MapData.IsValidRoom(name)
	return MapData.Rooms[name] ~= nil
end

function MapData.GetAllRoomNames()
	local list = {}
	for name in pairs(MapData.Rooms) do
		table.insert(list, name)
	end
	return list
end

function MapData.GetLootZones()
	local zones = {}
	for name, data in pairs(MapData.Rooms) do
		if #data.Loot > 0 then
			table.insert(zones, { Name = name, Loot = data.Loot })
		end
	end
	return zones
end

return MapData
