local NightData = {}

NightData.NightConfig = {
	PrepTime = 30,
	BaseDuration = 300,
	DurationPerPlayer = 60,
	MinDuration = 180,
	MaxDuration = 600,
	TasksPerPlayer = 3,
	TasksScalePerNight = 0.5,
	LootSpawnsBase = 8,
	LootSpawnsPerNight = 2,
	ExtractionTime = 15,
}

function NightData.GenerateNight(nightNumber, playerCount)
	playerCount = math.max(1, playerCount or 1)
	local difficulty = math.min(nightNumber, 100)

	return {
		Night = nightNumber,
		Name = GetNightName(nightNumber),
		Duration = math.clamp(NightData.NightConfig.BaseDuration + (playerCount * NightData.NightConfig.DurationPerPlayer), NightData.NightConfig.MinDuration, NightData.NightConfig.MaxDuration),
		PrepTime = NightData.NightConfig.PrepTime,
		TasksPerPlayer = math.floor(NightData.NightConfig.TasksPerPlayer + (difficulty * NightData.NightConfig.TasksScalePerNight)),
		TaskCount = math.floor((NightData.NightConfig.TasksPerPlayer + (difficulty * 0.5)) * playerCount),
		LootSpawns = NightData.NightConfig.LootSpawnsBase + (difficulty * NightData.NightConfig.LootSpawnsPerNight),
		ExtractionTime = NightData.NightConfig.ExtractionTime,
		Difficulty = difficulty,
		ActiveBrainrots = GetActiveForNight(difficulty),
		AggressionMult = 1.0 + (difficulty * 0.03),
		SpeedMult = 1.0 + (difficulty * 0.05),
		EnergyDrain = 1.0 + (difficulty * 0.08),
		EventFreq = 0.3 + (difficulty * 0.02),
	}
end

function GetNightName(night)
	local prefixes = {
		"Turno", "Ronda", "Jornada", "Shift",
		"Incidente", "Contención", "Fase", "Ciclo",
		"Oleada", "Experimento", "Protocolo", "Evento",
		"Anomalía", "Crisis", "Purga", "Apagón",
		"Corrupción", "Infección", "Caos", "Final",
	}
	local suffixes = {
		"Sigma", "Skibidi", "Brainrot", "Goon",
		"NPC", "Mogger", "Rizz", "Ohio",
		"Live", "Sus", "Beta", "Cringe",
	}
	local nightStr = tostring(night)
	local pIdx = ((night - 1) % #prefixes) + 1
	local sIdx = ((night - 1) % #suffixes) + 1
	return prefixes[pIdx] .. " " .. nightStr .. ": " .. suffixes[sIdx]
end

function GetActiveForNight(difficulty)
	local active = {}
	local allBrainrots = {"Sigma", "Skibidi", "ItalianBrainrot", "NpcLive", "BrainrotQueen", "Gooner"}
	for i, name in ipairs(allBrainrots) do
		if difficulty >= i then
			table.insert(active, name)
		end
	end
	if #active == 0 then table.insert(active, "Sigma") end
	return active
end

function NightData.GetExtractionReward(night, tasksDone, lootValue)
	local base = 100 + night * 50
	local taskBonus = tasksDone * 25
	local lootMult = 1.0 + (lootValue * 0.01)
	local total = math.floor((base + taskBonus) * lootMult)
	return {
		Credits = total,
		Exp = math.floor(total / 10),
		LootSold = lootValue,
	}
end

return NightData
