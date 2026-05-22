local TaskData = {}

TaskData.Tasks = {
	WirePuzzle = {
		Name = "Conectar cables",
		Desc = "Conecta los cables del mismo color antes de que salte el fusible.",
		Category = "Electrical",
		Difficulty = 1,
		TimeLimit = 20,
		EnergyCost = 3,
		MinPlayers = 1,
		Steps = 4,
		Icon = "rbxassetid://0",
		MinigameType = "Wires",
		Locations = {"ElectricalRoom", "Hallway_A", "ServerRoom"},
	},
	ServerReboot = {
		Name = "Reiniciar servidor",
		Desc = "El servidor se colgó. Presiona los botones en orden para reiniciarlo.",
		Category = "Technical",
		Difficulty = 2,
		TimeLimit = 25,
		EnergyCost = 5,
		MinPlayers = 1,
		Steps = 5,
		Icon = "rbxassetid://0",
		MinigameType = "Sequence",
		Locations = {"ServerRoom", "DataCenter"},
	},
	GeneratorStart = {
		Name = "Arrancar generador",
		Desc = "El generador auxiliar necesita arranque manual. Gira la llave y pulsa.",
		Category = "Electrical",
		Difficulty = 2,
		TimeLimit = 30,
		EnergyCost = 0,
		MinPlayers = 2,
		Steps = 3,
		Icon = "rbxassetid://0",
		MinigameType = "CoopHold",
		Locations = {"GeneratorRoom", "Basement"},
	},
	CameraCalibrate = {
		Name = "Calibrar cámaras",
		Desc = "Ajusta las frecuencias de las cámaras de seguridad.",
		Category = "Technical",
		Difficulty = 1,
		TimeLimit = 15,
		EnergyCost = 2,
		MinPlayers = 1,
		Steps = 3,
		Icon = "rbxassetid://0",
		MinigameType = "Frequency",
		Locations = {"SecurityRoom", "ControlRoom"},
	},
	VentRepair = {
		Name = "Reparar ventilación",
		Desc = "Un conducto está roto. Sella la fuga antes de que entre algo.",
		Category = "Maintenance",
		Difficulty = 3,
		TimeLimit = 18,
		EnergyCost = 4,
		MinPlayers = 1,
		Steps = 3,
		Icon = "rbxassetid://0",
		MinigameType = "Seal",
		Locations = {"VentAccess", "Tunnel_A"},
	},
	DataRecovery = {
		Name = "Recuperar datos",
		Desc = "Los archivos están corruptos. Encuentra los fragmentos correctos.",
		Category = "Data",
		Difficulty = 2,
		TimeLimit = 22,
		EnergyCost = 3,
		MinPlayers = 1,
		Steps = 4,
		Icon = "rbxassetid://0",
		MinigameType = "Match",
		Locations = {"DataCenter", "Laboratory", "ServerRoom"},
	},
	WaterPump = {
		Name = "Activar bomba",
		Desc = "El sótano se está inundando. Activa la bomba de agua. DOS personas necesarias.",
		Category = "Maintenance",
		Difficulty = 3,
		TimeLimit = 25,
		EnergyCost = 6,
		MinPlayers = 2,
		Steps = 2,
		Icon = "rbxassetid://0",
		MinigameType = "CoopLever",
		Locations = {"Basement", "Tunnel_B"},
	},
	Lockdown = {
		Name = "Bloqueo emergencia",
		Desc = "Cierra TODAS las compuertas de seguridad en la sala principal.",
		Category = "Security",
		Difficulty = 1,
		TimeLimit = 10,
		EnergyCost = 8,
		MinPlayers = 1,
		Steps = 1,
		Icon = "rbxassetid://0",
		MinigameType = "Hold",
		Locations = {"MainOffice"},
	},
	FuseReplacement = {
		Name = "Reemplazar fusible",
		Desc = "El fusible principal se quemó. Consigue uno nuevo del almacén e instálalo.",
		Category = "Electrical",
		Difficulty = 2,
		TimeLimit = 35,
		EnergyCost = 2,
		MinPlayers = 1,
		Steps = 4,
		Icon = "rbxassetid://0",
		MinigameType = "Fetch",
		Locations = {"Storage", "ElectricalRoom"},
	},
	TankPurge = {
		Name = "Purgar tanque",
		Desc = "El tanque de contención está presurizado. Libera la presión. TRES personas necesarias para seguridad.",
		Category = "Danger",
		Difficulty = 5,
		TimeLimit = 20,
		EnergyCost = 10,
		MinPlayers = 3,
		Steps = 5,
		Icon = "rbxassetid://0",
		MinigameType = "CoopSequence",
		Locations = {"Laboratory", "Containment"},
	},
}

function TaskData.GetTaskData(name)
	return TaskData.Tasks[name]
end

function TaskData.GetAllTaskNames()
	local list = {}
	for name in pairs(TaskData.Tasks) do
		table.insert(list, name)
	end
	return list
end

function TaskData.GenerateTasks(nightNumber, playerCount, difficulty)
	playerCount = math.max(1, playerCount or 1)
	local tasksPerPlayer = math.floor(3 + (difficulty * 0.5))
	local totalTasks = tasksPerPlayer * playerCount

	local available = {}
	for name, data in pairs(TaskData.Tasks) do
		if data.Difficulty <= difficulty + 1 then
			table.insert(available, name)
		end
	end

	if #available == 0 then
		for name in pairs(TaskData.Tasks) do
			table.insert(available, name)
		end
	end

	local selected = {}
	for i = 1, math.min(totalTasks, #available) do
		local idx = math.random(1, #available)
		table.insert(selected, available[idx])
		table.remove(available, idx)
		if #available == 0 then break end
	end

	return selected
end

function TaskData.GetMinigameConfig(minigameType)
	local configs = {
		Wires = { TimePerStep = 5, Visual = "Wires" },
		Sequence = { TimePerStep = 3, Visual = "Buttons" },
		CoopHold = { RequiredHold = 5, PlayersNeeded = 2, Visual = "ProgressBar" },
		Frequency = { TimePerStep = 6, Visual = "Dial" },
		Seal = { TimePerStep = 5, Visual = "Wheel" },
		Match = { TimePerStep = 4, Visual = "Cards" },
		CoopLever = { PlayersNeeded = 2, Visual = "Lever" },
		Hold = { HoldTime = 8, Visual = "HoldBar" },
		Fetch = { TimePerStep = 7, Visual = "Item" },
		CoopSequence = { PlayersNeeded = 3, Visual = "Sync" },
	}
	return configs[minigameType] or configs.Wires
end

return TaskData
