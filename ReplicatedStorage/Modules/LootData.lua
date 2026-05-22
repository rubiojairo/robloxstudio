local LootData = {}

LootData.Items = {
	Battery = {
		Name = "Batería",
		Desc = "Recarga 15 de energía al usarla.",
		Category = "Consumable",
		Rarity = "Common",
		Value = 25,
		Weight = 1,
		Effect = { Type = "Energy", Amount = 15 },
		Icon = "rbxassetid://0",
		Model = "rbxassetid://0",
	},
	Fuse = {
		Name = "Fusible",
		Desc = "Repara el sistema eléctrico en caso de apagón.",
		Category = "Tool",
		Rarity = "Common",
		Value = 30,
		Weight = 2,
		Effect = { Type = "Repair", Target = "Electrical" },
		Icon = "rbxassetid://0",
		Model = "rbxassetid://0",
	},
	HardDrive = {
		Name = "Disco Duro",
		Desc = "Contiene datos de la instalación. Vale créditos.",
		Category = "Valuable",
		Rarity = "Uncommon",
		Value = 100,
		Weight = 3,
		Effect = { Type = "Value" },
		Icon = "rbxassetid://0",
		Model = "rbxassetid://0",
	},
	Keycard = {
		Name = "Tarjeta de Acceso",
		Desc = "Abre puertas bloqueadas. Un solo uso.",
		Category = "Tool",
		Rarity = "Uncommon",
		Value = 50,
		Weight = 1,
		Effect = { Type = "Unlock", Target = "Door" },
		Icon = "rbxassetid://0",
		Model = "rbxassetid://0",
	},
	Flashlight = {
		Name = "Linterna",
		Desc = "Ilumina la oscuridad. Se queda sin batería.",
		Category = "Tool",
		Rarity = "Common",
		Value = 15,
		Weight = 2,
		Effect = { Type = "Light", Duration = 60, Battery = 100 },
		Icon = "rbxassetid://0",
		Model = "rbxassetid://0",
	},
	MedicalKit = {
		Name = "Botiquín",
		Desc = "Te cura si un Brainrot te daña (pero no te mata).",
		Category = "Consumable",
		Rarity = "Uncommon",
		Value = 75,
		Weight = 2,
		Effect = { Type = "Heal", Amount = 100 },
		Icon = "rbxassetid://0",
		Model = "rbxassetid://0",
	},
	SigmaFigure = {
		Name = "Figura Sigma",
		Desc = "Figura de colección del Sigma. RARÍSIMA.",
		Category = "Valuable",
		Rarity = "Rare",
		Value = 500,
		Weight = 1,
		Effect = { Type = "Value", Collectible = true },
		Icon = "rbxassetid://0",
		Model = "rbxassetid://0",
	},
	GoldenDisc = {
		Name = "Disco Dorado",
		Desc = "Contiene el lore secreto de los Brainrots. MUY valioso.",
		Category = "Valuable",
		Rarity = "Legendary",
		Value = 2000,
		Weight = 2,
		Effect = { Type = "Value", Lore = true },
		Icon = "rbxassetid://0",
		Model = "rbxassetid://0",
	},
	EMP = {
		Name = "EMP",
		Desc = "Desactiva todos los Brainrots cercanos por 10 segundos.",
		Category = "Tool",
		Rarity = "Rare",
		Value = 300,
		Weight = 3,
		Effect = { Type = "Stun", Radius = 30, Duration = 10 },
		Icon = "rbxassetid://0",
		Model = "rbxassetid://0",
	},
	Radio = {
		Name = "Radio",
		Desc = "Comunicación con otros jugadores aunque estén lejos.",
		Category = "Tool",
		Rarity = "Common",
		Value = 20,
		Weight = 1,
		Effect = { Type = "Communication" },
		Icon = "rbxassetid://0",
		Model = "rbxassetid://0",
	},
	ScrapMetal = {
		Name = "Chatarra",
		Desc = "Metal reciclable. Poco valor pero siempre aparece.",
		Category = "Valuable",
		Rarity = "Common",
		Value = 5,
		Weight = 4,
		Effect = { Type = "Value" },
		Icon = "rbxassetid://0",
		Model = "rbxassetid://0",
	},
	BrainrotSample = {
		Name = "Muestra Brainrot",
		Desc = "Contenedor con ADN de Brainrot. PELIGROSO pero valioso.",
		Category = "Valuable",
		Rarity = "Epic",
		Value = 1000,
		Weight = 2,
		Effect = { Type = "Value", Danger = true },
		Icon = "rbxassetid://0",
		Model = "rbxassetid://0",
	},
	NightVision = {
		Name = "Visor Nocturno",
		Desc = "Ve en la oscuridad total. No necesita batería.",
		Category = "Tool",
		Rarity = "Rare",
		Value = 400,
		Weight = 2,
		Effect = { Type = "NightVision" },
		Icon = "rbxassetid://0",
		Model = "rbxassetid://0",
	},
}

LootData.RarityWeights = {
	Common = 50,
	Uncommon = 30,
	Rare = 15,
	Epic = 4,
	Legendary = 1,
}

LootData.SpawnZones = {
	Office = { "Common", "Common", "Uncommon" },
	Hallway = { "Common" },
	Storage = { "Common", "Uncommon", "Rare" },
	ServerRoom = { "Uncommon", "Rare" },
	Laboratory = { "Rare", "Epic", "Legendary" },
	Basement = { "Common", "Uncommon" },
	Containment = { "Epic", "Legendary" },
	GeneratorRoom = { "Common" },
	SecurityRoom = { "Common", "Uncommon" },
	VentAccess = { "Common" },
}

LootData.InventorySlots = 4

function LootData.GetItem(name)
	return LootData.Items[name]
end

function LootData.RollItem(zoneName, night)
	local zoneLoot = LootData.SpawnZones[zoneName]
	if not zoneLoot then zoneLoot = { "Common" } end

	local qualityPool = zoneLoot[math.random(1, #zoneLoot)]
	local qualityMult = 1 + (night * 0.05)

	local pool = {}
	for name, data in pairs(LootData.Items) do
		pool[name] = data
	end

	local candidates = {}
	for name, data in pairs(pool) do
		local weight = LootData.RarityWeights[data.Rarity] or 1
		local adjustedWeight = weight
		if data.Rarity == "Common" then adjustedWeight = weight * (1 / qualityMult)
		elseif data.Rarity == "Uncommon" then adjustedWeight = weight * qualityMult
		elseif data.Rarity == "Rare" then adjustedWeight = weight * qualityMult ^ 2
		elseif data.Rarity == "Epic" then adjustedWeight = weight * qualityMult ^ 3
		elseif data.Rarity == "Legendary" then adjustedWeight = weight * qualityMult ^ 4 end
		for i = 1, math.max(1, math.floor(adjustedWeight)) do
			table.insert(candidates, name)
		end
	end

	if #candidates == 0 then return "ScrapMetal" end
	return candidates[math.random(1, #candidates)]
end

function LootData.CalculateTotalValue(items)
	local total = 0
	for _, itemName in ipairs(items) do
		local item = LootData.GetItem(itemName)
		if item then total += item.Value end
	end
	return total
end

return LootData
