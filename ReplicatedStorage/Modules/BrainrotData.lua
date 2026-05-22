local BrainrotData = {}

BrainrotData.Brainrots = {
	Sigma = {
		DisplayName = "Sigma",
		ModelName = "Sigma_Brainrot",
		BaseDifficulty = 1,
		AggressionScale = 0.15,
		SpeedBase = 12,
		SpeedScale = 1.2,
		StartRoom = "DeepStorage",
		Behavior = "Stalker",
		Description = "Lento y silencioso. PERO si lo miras directo, carga contra ti.",
		JumpscareDuration = 1.4,
		SpecialMechanic = {
			Name = "REGLA_SIGMA",
			Desc = "No lo mires a los ojos. Si lo ves en cámara, aparta la mirada. Si te mira, CORRE.",
			StareTimeLimit = 3,
			StareCooldown = 10,
		},
		Audio = {
			Movement = "rbxassetid://0",
			Detection = "rbxassetid://0",
			Jumpscare = "rbxassetid://0",
			Ambient = "rbxassetid://0",
		},
		Colors = { Color3.fromRGB(30, 30, 40), Color3.fromRGB(0, 0, 0) },
	},
	Skibidi = {
		DisplayName = "Skibidi",
		ModelName = "Skibidi_Brainrot",
		BaseDifficulty = 2,
		AggressionScale = 0.2,
		SpeedBase = 18,
		SpeedScale = 1.5,
		StartRoom = "Vents",
		Behavior = "SoundHunter",
		Description = "Vive en la ventilación. Atraído por el ruido. Si hablas por micrófono, viene.",
		JumpscareDuration = 1.8,
		SpecialMechanic = {
			Name = "CAZADOR_SONICO",
			Desc = "Cada sonido que hagas lo atrae. Los micrófonos de los jugadores generan ruido. Hablar = muerte.",
			NoiseThreshold = 60,
			DecayRate = 0.5,
		},
		Audio = {
			Movement = "rbxassetid://0",
			Screech = "rbxassetid://0",
			Jumpscare = "rbxassetid://0",
			VentRattle = "rbxassetid://0",
		},
		Colors = { Color3.fromRGB(200, 50, 200), Color3.fromRGB(50, 0, 50) },
	},
	ItalianBrainrot = {
		DisplayName = "Italian Brainrot",
		ModelName = "Italian_Brainrot",
		BaseDifficulty = 3,
		AggressionScale = 0.25,
		SpeedBase = 14,
		SpeedScale = 1.3,
		StartRoom = "AudioRoom",
		Behavior = "Mimic",
		Description = "Imita voces de otros jugadores. Te llama por tu nombre de usuario. Te pide ayuda. Te imita.",
		JumpscareDuration = 2.0,
		SpecialMechanic = {
			Name = "IMITADOR",
			Desc = "Escucha el chat de voz y reproduce frases. Te dice cosas que tus amigos dijeron. No confíes.",
			MimicCooldown = 8,
			PhrasePool = {"Ayuda...", "Abre la puerta...", "Estoy aquí...", "No es real..."},
		},
		Audio = {
			Movement = "rbxassetid://0",
			Mimic = "rbxassetid://0",
			Jumpscare = "rbxassetid://0",
			Laugh = "rbxassetid://0",
		},
		Colors = { Color3.fromRGB(0, 200, 100), Color3.fromRGB(0, 50, 25) },
	},
	NpcLive = {
		DisplayName = "NPC Live",
		ModelName = "NpcLive_Brainrot",
		BaseDifficulty = 4,
		AggressionScale = 0.3,
		SpeedBase = 0,
		SpeedScale = 0,
		StartRoom = "Any",
		Behavior = "TaskHaunter",
		Description = "Aparece CUANDO haces tareas. Al principio parece inofensivo. Te mira. No parpadea.",
		JumpscareDuration = 1.2,
		SpecialMechanic = {
			Name = "ESPECTADOR",
			Desc = "Mientras haces minijuegos, aparece detrás. Cada tarea completa = más cerca. Si terminas 3 tareas seguidas mirándolo...",
			AppearChanceBase = 0.1,
			AppearChanceScale = 0.08,
			MaxStares = 3,
		},
		Audio = {
			Appear = "rbxassetid://0",
			Breathing = "rbxassetid://0",
			Jumpscare = "rbxassetid://0",
			Static = "rbxassetid://0",
		},
		Colors = { Color3.fromRGB(100, 100, 100), Color3.fromRGB(255, 255, 255) },
	},
	BrainrotQueen = {
		DisplayName = "Brainrot Queen",
		ModelName = "BQ_Brainrot",
		BaseDifficulty = 5,
		AggressionScale = 0.35,
		SpeedBase = 22,
		SpeedScale = 1.8,
		StartRoom = "Laboratory",
		Behavior = "Coordinator",
		Description = "LA JEFA. Coordina a los otros Brainrots. Si está activa, todos son más agresivos. Aparece en noches avanzadas.",
		JumpscareDuration = 2.5,
		SpecialMechanic = {
			Name = "DOMINIO",
			Desc = "Potencia a todos los Brainrots en el mapa. Mientras vive, los demás son 2x más rápidos. Mata a la reina para debilitarlos.",
			BuffRadius = 100,
			BuffMultiplier = 2.0,
		},
		Audio = {
			Movement = "rbxassetid://0",
			Roar = "rbxassetid://0",
			Jumpscare = "rbxassetid://0",
			Heartbeat = "rbxassetid://0",
		},
		Colors = { Color3.fromRGB(200, 0, 200), Color3.fromRGB(100, 0, 100) },
	},
	Gooner = {
		DisplayName = "Gooner",
		ModelName = "Gooner_Brainrot",
		BaseDifficulty = 2,
		AggressionScale = 0.1,
		SpeedBase = 8,
		SpeedScale = 0.8,
		StartRoom = "BreakRoom",
		Behavior = "Distracted",
		Description = "No es agresivo... pero te sigue. Siempre te sigue. No importa dónde vayas. Siempre está ahí.",
		JumpscareDuration = 1.0,
		SpecialMechanic = {
			Name = "PERSECUCION_PASIVA",
			Desc = "No ataca directamente, pero SIEMPRE SABE DÓNDE ESTÁS. Si estás solo en una sala con él... empieza a acercarse.",
			FollowDistance = 15,
			ComfortZone = 4,
		},
		Audio = {
			Movement = "rbxassetid://0",
			Breathing = "rbxassetid://0",
			Jumpscare = "rbxassetid://0",
			Whisper = "rbxassetid://0",
		},
		Colors = { Color3.fromRGB(80, 80, 80), Color3.fromRGB(20, 20, 20) },
	},
}

BrainrotData.DifficultyCurve = {
	BaseAggression = 0.1,
	AggressionPerNight = 0.03,
	BaseSpeedMultiplier = 1.0,
	SpeedPerNight = 0.05,
	BaseSpawnRate = 60,
	SpawnRatePerNight = -3,
	MinSpawnRate = 10,
	BaseTaskDifficulty = 1,
	TaskDifficultyPerNight = 0.5,
	BaseEnergyDrain = 1.0,
	EnergyDrainPerNight = 0.1,
	LootQualityBase = 1,
	LootQualityPerNight = 0.2,
	EventFrequencyBase = 0.3,
	EventFrequencyPerNight = 0.02,
}

function BrainrotData.GetBrainrot(name)
	return BrainrotData.Brainrots[name]
end

function BrainrotData.GetAllBrainrots()
	local list = {}
	for name in pairs(BrainrotData.Brainrots) do
		table.insert(list, name)
	end
	return list
end

function BrainrotData.GetActiveBrainrots(night)
	local active = {}
	for name, data in pairs(BrainrotData.Brainrots) do
		if night >= data.BaseDifficulty then
			table.insert(active, name)
		end
	end
	return active
end

function BrainrotData.CalcAggression(name, night)
	local data = BrainrotData.Brainrots[name]
	if not data then return 0.1 end
	local curve = BrainrotData.DifficultyCurve
	return math.min(1, curve.BaseAggression + data.AggressionScale + (night * curve.AggressionPerNight))
end

function BrainrotData.CalcSpeed(name, night)
	local data = BrainrotData.Brainrots[name]
	if not data then return 12 end
	local curve = BrainrotData.DifficultyCurve
	local mult = curve.BaseSpeedMultiplier + (night * curve.SpeedPerNight)
	return data.SpeedBase * math.min(3, mult)
end

function BrainrotData.CalcSpawnRate(night)
	local curve = BrainrotData.DifficultyCurve
	return math.max(curve.MinSpawnRate, curve.BaseSpawnRate + (night * curve.SpawnRatePerNight))
end

function BrainrotData.CalcTaskDifficulty(night)
	local curve = BrainrotData.DifficultyCurve
	return math.floor(curve.BaseTaskDifficulty + (night * curve.TaskDifficultyPerNight))
end

function BrainrotData.GetDifficulty(night)
	return {
		Aggression = 0.1 + night * 0.03,
		SpeedMult = 1.0 + night * 0.05,
		SpawnRate = math.max(10, 60 - night * 3),
		TaskDifficulty = 1 + night * 0.5,
		EnergyDrain = 1.0 + night * 0.1,
		LootQuality = 1 + night * 0.2,
		EventFreq = 0.3 + night * 0.02,
		BrainrotCount = math.min(6, 1 + math.floor(night / 3)),
	}
end

return BrainrotData
