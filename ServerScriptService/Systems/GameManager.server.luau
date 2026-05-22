--[[
	BRAINROT FACILITY - GameManager.server.luau
	Colocar en: ServerScriptService > Systems
	Manager principal. Controla flujo del juego, jugadores, y rondas infinitas.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

-- Auto-crear folders si no existen (para que InitRemoteEvents no sea obligatorio)
local function EnsureFolder(name)
	local f = ReplicatedStorage:FindFirstChild(name)
	if not f then
		f = Instance.new("Folder")
		f.Name = name
		f.Parent = ReplicatedStorage
	end
	return f
end

local function EnsureEvents()
	local folder = EnsureFolder("BF_RemoteEvents")
	local funcFolder = EnsureFolder("BF_RemoteFunctions")
	local events = {"StartGame","EndGame","GameOver","ExtractionComplete","ReturnToLobby","PlayerReady","PlayerJoined","PlayerLeft","NightStart","NightEnd","NightUpdate","TimeRemaining","PrepPhase","PrepPhaseEnd","OpenCamera","CloseCamera","SwitchCamera","CameraFeed","CameraStatic","CameraGlitch","EnergyUpdate","EnergyLow","PowerOut","PowerRestore","DoorToggle","DoorState","DoorJam","DoorUnjam","VentState","VentNoise","VentBreach","VentRattle","TaskAssigned","TaskProgress","TaskComplete","TaskFailed","TaskListUpdate","CoopTaskSync","LootSpawn","LootPickup","LootDrop","InventoryUpdate","ItemUsed","OpenInventory","CloseInventory","ItemSelected","BrainrotMove","BrainrotState","BrainrotProximity","BrainrotAttack","BrainrotJumpscare","BrainrotDeath","BrainrotSpawned","BrainrotBuff","RandomEvent","EventWarning","EventEnd","ExtractionStart","ExtractionProgress","ExtractionCalled","PlaySound","StopSound","SetAudioLayer","PlayVoice","PlayTension","PlayBrainrotSound","PlayerHurt","PlayerHeal","PlayerStun","PlayerDeath","PlayerRespawn","PlayerNoise","PlayerRoomChanged","ShowHUD","ShowNotification","ShowSubtitle","ShowWarning","FlashScreen","TensionUpdate","CoopAction","CoopSync","PlayerTaskStarted","PlayerTaskCompleted","SaveData","LoadData","DataLoaded","CreditsUpdate","ShopItemBuy","ShopItemSell"}
	for _, name in ipairs(events) do
		if not folder:FindFirstChild(name) then
			local ev = Instance.new("RemoteEvent")
			ev.Name = name
			ev.Parent = folder
		end
	end
	local funcs = {"GetGameState","GetNightConfig","GetTasks","GetInventory","GetBrainrotStatus","GetPlayerData","GetShopItems","InteractObject","GetExtractionStatus"}
	for _, name in ipairs(funcs) do
		if not funcFolder:FindFirstChild(name) then
			local fn = Instance.new("RemoteFunction")
			fn.Name = name
			fn.Parent = funcFolder
		end
	end
end

EnsureEvents()

local Modules = ReplicatedStorage:FindFirstChild("Modules")

local BrainrotData = require(Modules:FindFirstChild("BrainrotData"))
local NightData = require(Modules:FindFirstChild("NightData"))
local TaskData = require(Modules:FindFirstChild("TaskData"))
local LootData = require(Modules:FindFirstChild("LootData"))
local EventData = require(Modules:FindFirstChild("EventData"))
local AudioData = require(Modules:FindFirstChild("AudioData"))
local CameraData = require(Modules:FindFirstChild("CameraData"))

local GameManager = {}

GameManager.State = {
	Phase = "Lobby", -- Lobby | Prep | Active | Extraction | GameOver
	Night = 0,
	TimeInPhase = 0,
	Duration = 0,
	PrepTime = 30,
	Players = {},
	Brainrots = {},
	Tasks = {},
	Loot = {},
	ExtractionPoint = "MainOffice",
	ExtractionProgress = 0,
	Energy = 100,
	Events = {},
	DiffBonus = 0,
}

local Phases = {
	LOBBY = "Lobby",
	PREP = "Prep",
	ACTIVE = "Active",
	EXTRACTION = "Extraction",
	GAMEOVER = "GameOver",
}

function GameManager:Start()
	print("[BF] ===== BRAINROT FACILITY INICIADO =====")
	print("[BF] Versión: 1.0.0 - Infinite Nights")
	print("[BF] Modo: Cooperativo 1-6 jugadores")

	self:SetupEvents()
	self:SetupFunctions()
	self:SetupPlayers()
	self:StartLoop()

	print("[BF] GameManager listo. Esperando jugadores...")
end

function GameManager:GetRF()
	local f = ReplicatedStorage:FindFirstChild("BF_RemoteFunctions")
	if not f then
		f = Instance.new("Folder")
		f.Name = "BF_RemoteFunctions"
		f.Parent = ReplicatedStorage
	end
	return f
end

function GameManager:GetRE()
	local f = ReplicatedStorage:FindFirstChild("BF_RemoteEvents")
	if not f then
		f = Instance.new("Folder")
		f.Name = "BF_RemoteEvents"
		f.Parent = ReplicatedStorage
	end
	return f
end

function GameManager:SetupEvents()
	local evFolder = self:GetRE()
	for _, ev in ipairs(evFolder:GetChildren()) do
		if not ev:IsA("RemoteEvent") then continue end

		if ev.Name == "StartGame" then
			ev.OnServerEvent:Connect(function(plr)
				self:HandleStartGame(plr)
			end)
		elseif ev.Name == "PlayerReady" then
			ev.OnServerEvent:Connect(function(plr)
				self:SetPlayerReady(plr)
			end)
		elseif ev.Name == "DoorToggle" then
			ev.OnServerEvent:Connect(function(plr, doorName)
				self:HandleDoorToggle(plr, doorName)
			end)
		elseif ev.Name == "SwitchCamera" then
			ev.OnServerEvent:Connect(function(plr, camName)
				self:HandleCameraSwitch(plr, camName)
			end)
		elseif ev.Name == "TaskProgress" then
			ev.OnServerEvent:Connect(function(plr, taskName, amount)
				self:HandleTaskProgress(plr, taskName, amount)
			end)
		elseif ev.Name == "LootPickup" then
			ev.OnServerEvent:Connect(function(plr, lootId)
				self:HandleLootPickup(plr, lootId)
			end)
		elseif ev.Name == "ItemUsed" then
			ev.OnServerEvent:Connect(function(plr, itemName)
				self:HandleItemUse(plr, itemName)
			end)
		elseif ev.Name == "ExtractionStart" then
			ev.OnServerEvent:Connect(function(plr)
				self:HandleExtraction(plr)
			end)
		elseif ev.Name == "PlayerNoise" then
			ev.OnServerEvent:Connect(function(plr, data)
				self:HandleNoise(plr, data)
			end)
		elseif ev.Name == "ReturnToLobby" then
			ev.OnServerEvent:Connect(function(plr)
				self:ReturnToLobby(plr)
			end)
		elseif ev.Name == "OpenInventory" then
			ev.OnServerEvent:Connect(function(plr)
				self:SendInventory(plr)
			end)
		elseif ev.Name == "SaveData" then
			ev.OnServerEvent:Connect(function(plr, data)
				self:SavePlayerData(plr, data)
			end)
		end
	end
end

function GameManager:SetupFunctions()
	local fnFolder = self:GetRF()
	for _, fn in ipairs(fnFolder:GetChildren()) do
		if not fn:IsA("RemoteFunction") then continue end

		if fn.Name == "GetGameState" then
			fn.OnServerInvoke = function(plr)
				return {
					Phase = self.State.Phase,
					Night = self.State.Night,
					TimeRemaining = math.max(0, self.State.Duration - self.State.TimeInPhase),
					PlayerCount = #self:GetActivePlayers(),
				}
			end
		elseif fn.Name == "GetNightConfig" then
			fn.OnServerInvoke = function(plr)
				return NightData.GenerateNight(self.State.Night, #self:GetActivePlayers())
			end
		elseif fn.Name == "GetInventory" then
			fn.OnServerInvoke = function(plr)
				return self:GetPlayerData(plr).Inventory or {}
			end
		elseif fn.Name == "GetTasks" then
			fn.OnServerInvoke = function(plr)
				local data = self:GetPlayerData(plr)
				return data and data.Tasks or {}
			end
		elseif fn.Name == "GetBrainrotStatus" then
			fn.OnServerInvoke = function(plr)
				return self:GetBrainrotStatus()
			end
		end
	end
end

function GameManager:SetupPlayers()
	Players.PlayerAdded:Connect(function(plr)
		self:PlayerJoined(plr)
	end)
	Players.PlayerRemoving:Connect(function(plr)
		self:PlayerLeft(plr)
	end)
end

function GameManager:PlayerJoined(plr)
	print("[BF] Jugador conectado:", plr.Name)

	local data = self:LoadPlayerData(plr)
	self.State.Players[plr.Name] = {
		Player = plr,
		Ready = false,
		Alive = true,
		CurrentRoom = "MainOffice",
		Inventory = {},
		Tasks = {},
		TasksCompleted = 0,
		NoiseLevel = 0,
		Tension = 0,
		Stats = data.Stats or { Nights = 0, Deaths = 0, TasksDone = 0, LootCollected = 0, Credits = 0 },
		Settings = data.Settings or { MusicVol = 0.8, SFXVol = 1.0, Subtitles = true },
		Unlocks = data.Unlocks or {},
	}

	self:Fire(plr, "ShowHUD", { Phase = self.State.Phase, Night = self.State.Night })
	self:Fire(plr, "DataLoaded", data)

	if self.State.Phase == Phases.LOBBY then
		self:FireAll("PlayerJoined", { Name = plr.Name, Count = #self:GetPlayers() })
	end
end

function GameManager:PlayerLeft(plr)
	print("[BF] Jugador desconectado:", plr.Name)
	self.State.Players[plr.Name] = nil
	self:FireAll("PlayerLeft", { Name = plr.Name, Count = #self:GetPlayers() })

	if self.State.Phase ~= Phases.LOBBY and #self:GetActivePlayers() == 0 then
		self:EndGame()
	end
end

function GameManager:SetPlayerReady(plr)
	local data = self.State.Players[plr.Name]
	if not data then return end
	data.Ready = not data.Ready

	self:FireAll("PlayerReady", { Name = plr.Name, Ready = data.Ready })

	if self:AllReady() and #self:GetPlayers() >= 1 then
		self:StartNight()
	end
end

function GameManager:AllReady()
	for _, data in pairs(self.State.Players) do
		if not data.Ready then return false end
	end
	return #self:GetPlayers() > 0
end

function GameManager:HandleStartGame(plr)
	if self.State.Phase ~= Phases.LOBBY then return end
	self:SetPlayerReady(plr)
end

function GameManager:StartNight()
	self.State.Night += 1
	self.State.Phase = Phases.PREP
	self.State.TimeInPhase = 0
	self.State.PrepTime = NightData.NightConfig.PrepTime
	self.State.ExtractionProgress = 0
	self.State.Energy = 100
	self.State.Events = {}

	local config = NightData.GenerateNight(self.State.Night, #self:GetActivePlayers())
	self.State.Duration = config.Duration
	self.State.ExtractionPoint = require(Modules:FindFirstChild("MapData")).GetExtractionPoint(self.State.Night)

	print(string.format("[BF] === NOCHE %d INICIADA ===", self.State.Night))
	print(string.format("[BF] Duración: %ds | Jugadores: %d | Brainrots: %d", config.Duration, #self:GetActivePlayers(), #config.ActiveBrainrots))

	self:ResetPlayers()
	self:SpawnBrainrots(config)
	self:GenerateTasks(config)
	self:SpawnLoot(config)

	for _, plrData in pairs(self.State.Players) do
		self:Fire(plrData.Player, "NightStart", {
			Night = self.State.Night,
			PrepTime = self.State.PrepTime,
			Duration = self.State.Duration,
			Name = NightData.GetNightName(self.State.Night),
			Tasks = plrData.Tasks,
			BrainrotCount = #config.ActiveBrainrots,
			ExtractionPoint = self.State.ExtractionPoint,
		})
		self:Fire(plrData.Player, "PlaySound", { Sound = "Alarm" })
	end

	task.delay(self.State.PrepTime, function()
		self:BeginActivePhase()
	end)
end

function GameManager:BeginActivePhase()
	self.State.Phase = Phases.ACTIVE
	self.State.TimeInPhase = 0

	self:FireAll("PrepPhaseEnd")
	self:FireAll("PlaySound", { Sound = "PowerOn" })

	print("[BF] Fase activa comenzada")

	local ai = self:GetSystem("BrainrotAI")
	if ai then
		ai:StartAll(self.State.Night, self.State.Players)
	end
end

function GameManager:ResetPlayers()
	for name, data in pairs(self.State.Players) do
		data.Alive = true
		data.CurrentRoom = "MainOffice"
		data.Tasks = {}
		data.TasksCompleted = 0
		data.NoiseLevel = 0
	end
end

function GameManager:SpawnBrainrots(config)
	self.State.Brainrots = {}
	local ai = self:GetSystem("BrainrotAI")
	if ai then
		ai:SpawnBrainrots(config.ActiveBrainrots, self.State.Night)
	end
end

function GameManager:GenerateTasks(config)
	local taskNames = TaskData.GenerateTasks(self.State.Night, #self:GetActivePlayers(), self.State.Night)
	local playerList = self:GetActivePlayers()

	for i, name in ipairs(taskNames) do
		local taskData = TaskData.GetTaskData(name)
		if not taskData then continue end

		local plr = playerList[(i % #playerList) + 1]
		local plrData = self.State.Players[plr.Name]
		if not plrData then continue end

		local task = {
			Id = i,
			Name = name,
			Data = taskData,
			AssignedTo = plr,
			Progress = 0,
			MaxProgress = taskData.Steps or 3,
			Completed = false,
			TimeLimit = taskData.TimeLimit,
			TimeRemaining = taskData.TimeLimit,
			Location = taskData.Locations[math.random(1, #taskData.Locations)],
		}

		table.insert(plrData.Tasks, task)
		table.insert(self.State.Tasks, task)

		self:Fire(plr, "TaskAssigned", {
			Id = task.Id, Name = task.Name, Data = taskData,
			Progress = 0, MaxProgress = task.MaxProgress,
			TimeLimit = task.TimeLimit, Location = task.Location,
			MinigameType = taskData.MinigameType,
		})
	end

	print(string.format("[BF] %d tareas generadas para %d jugadores", #self.State.Tasks, #playerList))
end

function GameManager:SpawnLoot(config)
	local mapData = require(Modules:FindFirstChild("MapData"))
	local lootZones = mapData.GetLootZones()
	self.State.Loot = {}

	for i = 1, config.LootSpawns do
		local zone = lootZones[math.random(1, #lootZones)]
		local itemName = require(Modules:FindFirstChild("LootData")).RollItem(zone.Name, self.State.Night)

		local loot = {
			Id = "loot_" .. i,
			Name = itemName,
			Position = zone.Name,
			Collected = false,
			ItemData = LootData.GetItem(itemName),
		}

		table.insert(self.State.Loot, loot)
		self:FireAll("LootSpawn", {
			Id = loot.Id, Name = loot.Name,
			Room = zone.Name, ItemData = loot.ItemData,
		})
	end

	print(string.format("[BF] %d objetos generados en el mapa", #self.State.Loot))
end

function GameManager:StartLoop()
	task.spawn(function()
		while true do
			task.wait(1)
			self:Tick()
		end
	end)
end

function GameManager:Tick()
	if self.State.Phase == Phases.PREP then
		self.State.TimeInPhase += 1
		local remaining = self.State.PrepTime - self.State.TimeInPhase
		self:FireAll("NightUpdate", { TimeRemaining = remaining, Phase = self.State.Phase })

	elseif self.State.Phase == Phases.ACTIVE then
		self.State.TimeInPhase += 1
		self:DrainEnergy()
		self:CheckEvents()
		self:CheckExtractionReady()
		self:CheckGameOver()
		self:FireAll("NightUpdate", {
			TimeRemaining = math.max(0, self.State.Duration - self.State.TimeInPhase),
			Phase = self.State.Phase,
			Energy = self.State.Energy,
		})

	elseif self.State.Phase == Phases.EXTRACTION then
		self.State.TimeInPhase += 1
		self.State.ExtractionProgress += 1
		self:FireAll("ExtractionProgress", {
			Progress = self.State.ExtractionProgress,
			Max = NightData.NightConfig.ExtractionTime,
		})

		if self.State.ExtractionProgress >= NightData.NightConfig.ExtractionTime then
			self:CompleteExtraction()
		end
	end
end

function GameManager:DrainEnergy()
	local drain = 1.0 + (self.State.Night * 0.08)
	self.State.Energy = math.max(0, self.State.Energy - drain)

	if self.State.Energy <= 0 then
		self:TriggerBlackout()
	end
end

function GameManager:TriggerBlackout()
	self.State.Energy = 0
	self:FireAll("PowerOut", { Duration = 15 })
	self:FireAll("PlaySound", { Sound = "PowerOut" })
	self:FireAll("ShowWarning", { Text = "APAGÓN TOTAL", Duration = 3 })

	task.delay(15, function()
		self.State.Energy = 50
		self:FireAll("PowerRestore")
		self:FireAll("PlaySound", { Sound = "PowerOn" })
	end)
end

function GameManager:CheckEvents()
	if math.random() < (0.3 + self.State.Night * 0.02) / 60 then
		local name, data = EventData.Roll(self.State.Night)
		if name and data then
			self:TriggerEvent(name, data)
		end
	end
end

function GameManager:TriggerEvent(name, data)
	print("[BF] Evento:", name)
	self:FireAll("RandomEvent", { Name = name, Data = data })

	if data.Type == "Electrical" then
		self.State.Energy = math.max(0, self.State.Energy - 20)
		self:FireAll("ShowWarning", { Text = "Sobrecarga eléctrica!", Duration = 2 })

	elseif data.Type == "Critical" and name == "Blackout" then
		self:TriggerBlackout()

	elseif data.Type == "Spawn" then
		local ai = self:GetSystem("BrainrotAI")
		if ai then
			local rooms = require(Modules:FindFirstChild("MapData")).GetAllRoomNames()
			local room = rooms[math.random(1, #rooms)]
			ai:SpawnAt(room)
		end

	elseif data.Type == "Map" then
		local mapData = require(Modules:FindFirstChild("MapData"))
		local pts = mapData.ExtractionPoints
		self.State.ExtractionPoint = pts[math.random(1, #pts)]
		self:FireAll("ShowNotification", {
			Text = "¡Punto de extracción cambió a " .. self.State.ExtractionPoint .. "!",
			Type = "Warning",
		})
	end

	task.delay(data.Duration or 3, function()
		self:FireAll("EventEnd", { Name = name })
	end)
end

function GameManager:CheckExtractionReady()
	if self.State.TimeInPhase >= self.State.Duration then
		self:BeginExtractionPhase()
	end
end

function GameManager:BeginExtractionPhase()
	self.State.Phase = Phases.EXTRACTION
	self.State.TimeInPhase = 0
	self.State.ExtractionProgress = 0

	-- Avisar 60s antes
	self:FireAll("ShowWarning", { Text = "¡EXTRACCIÓN DISPONIBLE! Dirígete al punto de extracción.", Duration = 5 })
	self:FireAll("PlaySound", { Sound = "Extraction" })
	self:FireAll("ExtractionCalled", {
		Point = self.State.ExtractionPoint,
		Time = NightData.NightConfig.ExtractionTime,
	})
end

function GameManager:HandleExtraction(plr)
	if self.State.Phase ~= Phases.EXTRACTION then return end
	local data = self.State.Players[plr.Name]
	if not data or not data.Alive then return end

	local mapData = require(Modules:FindFirstChild("MapData"))
	if data.CurrentRoom ~= self.State.ExtractionPoint then
		self:Fire(plr, "ShowNotification", {
			Text = "¡No estás en el punto de extracción! Ve a " .. self.State.ExtractionPoint,
			Type = "Warning",
		})
		return
	end

	self:Fire(plr, "ExtractionStart", { Time = NightData.NightConfig.ExtractionTime })
	self:Fire(plr, "PlaySound", { Sound = "Extraction" })
end

function GameManager:CompleteExtraction()
	self.State.Phase = Phases.GAMEOVER

	local totalTasks = 0
	local totalLoot = 0

	for _, data in pairs(self.State.Players) do
		if data.Alive then
			totalTasks += data.TasksCompleted
			local lootValue = 0
			for _, itemName in ipairs(data.Inventory) do
				local item = LootData.GetItem(itemName)
				if item then lootValue += item.Value end
			end
			totalLoot += lootValue
			data.Stats.Credits += lootValue
			data.Stats.Nights += 1
			data.Stats.TasksDone += data.TasksCompleted
			self:SavePlayerData(data.Player, data)
		end
	end

	local reward = NightData.GetExtractionReward(self.State.Night, totalTasks, totalLoot)
	local aliveCount = 0
	for _, d in pairs(self.State.Players) do
		if d.Alive then aliveCount += 1 end
	end

	self:FireAll("ExtractionComplete", {
		Night = self.State.Night,
		Alive = aliveCount,
		Total = #self:GetPlayers(),
		TasksDone = totalTasks,
		Credits = reward.Credits,
		Exp = reward.Exp,
	})

	print(string.format("[BF] EXTRACCIÓN COMPLETA - Noche %d - %d/%d vivos", self.State.Night, aliveCount, #self:GetPlayers()))
end

function GameManager:CheckGameOver()
	local alive = self:GetActivePlayers()
	if #alive == 0 then
		self:GameOver()
	end
end

function GameManager:GameOver()
	self.State.Phase = Phases.GAMEOVER

	self:FireAll("GameOver", { Night = self.State.Night })

	for _, data in pairs(self.State.Players) do
		data.Stats.Deaths += 1
		self:SavePlayerData(data.Player, data)
	end

	print("[BF] GAME OVER - Noche " .. self.State.Night)
end

function GameManager:HandleDoorToggle(plr, doorName)
	local data = self.State.Players[plr.Name]
	if not data then return end

	data.CurrentRoom = doorName
	self:FireAll("DoorState", { Door = doorName, Player = plr.Name })
end

function GameManager:HandleCameraSwitch(plr, camName)
	if not CameraData.IsValid(camName) then return end
	local cam = CameraData.Get(camName)
	self:Fire(plr, "CameraFeed", {
		Camera = camName,
		Name = cam.Name,
		Room = cam.Room,
		Static = cam.Static,
		NV = cam.NV,
	})
end

function GameManager:HandleTaskProgress(plr, taskName, amount)
	local data = self.State.Players[plr.Name]
	if not data then return end

	for _, task in ipairs(data.Tasks) do
		if task.Name == taskName and not task.Completed then
			task.Progress = math.min(task.MaxProgress, task.Progress + (amount or 1))
			self:Fire(plr, "TaskProgress", {
				Name = taskName, Progress = task.Progress, Max = task.MaxProgress,
			})

			if task.Progress >= task.MaxProgress then
				task.Completed = true
				data.TasksCompleted += 1
				self:FireAll("TaskComplete", { Name = taskName, Player = plr.Name })
				self:Fire(plr, "PlaySound", { Sound = "TaskComplete" })
			end
			break
		end
	end
end

function GameManager:HandleLootPickup(plr, lootId)
	for _, loot in ipairs(self.State.Loot) do
		if loot.Id == lootId and not loot.Collected then
			loot.Collected = true
			local data = self.State.Players[plr.Name]
			if data then
				table.insert(data.Inventory, loot.Name)
				data.Stats.LootCollected += 1
				self:Fire(plr, "LootPickup", { Name = loot.Name, ItemData = loot.ItemData })
				self:Fire(plr, "PlaySound", { Sound = "ItemPickup" })
				self:Fire(plr, "InventoryUpdate", data.Inventory)
			end
			break
		end
	end
end

function GameManager:HandleItemUse(plr, itemName)
	local data = self.State.Players[plr.Name]
	if not data then return end

	for i, name in ipairs(data.Inventory) do
		if name == itemName then
			local item = LootData.GetItem(name)
			if item and item.Effect then
				if item.Effect.Type == "Energy" then
					self.State.Energy = math.min(100, self.State.Energy + item.Effect.Amount)
					self:FireAll("EnergyUpdate", { Energy = self.State.Energy })
				elseif item.Effect.Type == "Heal" then
					data.Alive = true
					self:Fire(plr, "PlayerHeal", { Amount = item.Effect.Amount })
				elseif item.Effect.Type == "Stun" then
					local ai = self:GetSystem("BrainrotAI")
					if ai then ai:StunAll(item.Effect.Radius, item.Effect.Duration) end
				elseif item.Effect.Type == "NightVision" then
					self:Fire(plr, "ShowNotification", { Text = "Visión nocturna activada!", Type = "Success" })
				end
			end
			table.remove(data.Inventory, i)
			self:Fire(plr, "InventoryUpdate", data.Inventory)
			break
		end
	end
end

function GameManager:HandleNoise(plr, data)
	local pData = self.State.Players[plr.Name]
	if not pData then return end

	local intensity = data.Intensity or 0.1
	local noiseType = data.Type or "Movement"

	pData.NoiseLevel = math.min(100, pData.NoiseLevel + intensity)

	task.delay(2, function()
		if pData then
			pData.NoiseLevel = math.max(0, pData.NoiseLevel - 5)
		end
	end)

	if pData.NoiseLevel > 50 then
		self:Fire(plr, "ShowWarning", { Text = "¡DEMASIADO RUIDO!", Duration = 1 })
	end
end

function GameManager:SendInventory(plr)
	local data = self.State.Players[plr.Name]
	if not data then return end
	self:Fire(plr, "InventoryUpdate", data.Inventory)
end

function GameManager:GetPlayerData(plr)
	return self.State.Players[plr.Name]
end

function GameManager:GetActivePlayers()
	local alive = {}
	for _, data in pairs(self.State.Players) do
		if data.Alive then
			table.insert(alive, data.Player)
		end
	end
	return alive
end

function GameManager:GetPlayers()
	local list = {}
	for _, data in pairs(self.State.Players) do
		table.insert(list, data.Player)
	end
	return list
end

function GameManager:GetBrainrotStatus()
	local status = {}
	for name, data in pairs(self.State.Brainrots) do
		status[name] = {
			Room = data.CurrentRoom,
			State = data.State,
			Aggression = data.Aggression,
		}
	end
	return status
end

function GameManager:LoadPlayerData(plr)
	local success, data = pcall(function()
		local ds = game:GetService("DataStoreService"):GetDataStore("BF_PlayerData")
		local key = "BF_" .. plr.UserId
		return ds:GetAsync(key)
	end)
	if success and data then return data end
	return {}
end

function GameManager:SavePlayerData(plr, data)
	task.spawn(function()
		pcall(function()
			local ds = game:GetService("DataStoreService"):GetDataStore("BF_PlayerData")
			local key = "BF_" .. plr.UserId
			ds:SetAsync(key, { Stats = data.Stats, Settings = data.Settings, Unlocks = data.Unlocks })
		end)
	end)
end

function GameManager:EndGame()
	self.State.Phase = Phases.LOBBY
	self.State.Night = 0
	self.State.Brainrots = {}
	self.State.Tasks = {}
	self.State.Loot = {}

	self:FireAll("ReturnToLobby")
	print("[BF] Juego terminado. Volviendo al lobby...")
end

function GameManager:ReturnToLobby(plr)
	if self.State.Phase == Phases.GAMEOVER then
		self:EndGame()
	end
end

function GameManager:Fire(plr, name, data)
	local folder = self:GetRE()
	local ev = folder:FindFirstChild(name)
	if ev and plr then
		ev:FireClient(plr, data)
	end
end

function GameManager:FireAll(name, data)
	local folder = self:GetRE()
	local ev = folder:FindFirstChild(name)
	if ev then
		ev:FireAllClients(data)
	end
end

function GameManager:GetSystem(name)
	local module = script.Parent:FindFirstChild(name)
	if module then
		return require(module)
	end
	return nil
end

GameManager:Start()

return GameManager
