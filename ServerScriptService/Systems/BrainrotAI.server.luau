--[[
	BRAINROT FACILITY - BrainrotAI.server.luau
	IA avanzada con 6 comportamientos únicos, pathfinding, y escalado infinito.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local RE = ReplicatedStorage:FindFirstChild("BF_RemoteEvents")
local Modules = ReplicatedStorage:FindFirstChild("Modules")

local BrainrotData = require(Modules:FindFirstChild("BrainrotData"))
local MapData = require(Modules:FindFirstChild("MapData"))

local function EnsureEvents()
	local folder = ReplicatedStorage:FindFirstChild("BF_RemoteEvents")
	if not folder then
		folder = Instance.new("Folder")
		folder.Name = "BF_RemoteEvents"
		folder.Parent = ReplicatedStorage
	end
	local events = {"BrainrotMove","BrainrotState","BrainrotProximity","BrainrotAttack","BrainrotJumpscare","BrainrotDeath","BrainrotSpawned","BrainrotBuff","PlaySound","PlayVoice","PlayTension","PlayBrainrotSound","PlayerDeath","ShowNotification","ShowWarning","FlashScreen","ShowSubtitle"}
	for _, name in ipairs(events) do
		if not folder:FindFirstChild(name) then
			local ev = Instance.new("RemoteEvent")
			ev.Name = name
			ev.Parent = folder
		end
	end
end
EnsureEvents()
RE = ReplicatedStorage:FindFirstChild("BF_RemoteEvents")

local function FireAll(name, data)
	local ev = RE and RE:FindFirstChild(name)
	if ev then ev:FireAllClients(data) end
end

local function FireClient(name, plr, data)
	local ev = RE and RE:FindFirstChild(name)
	if ev then ev:FireClient(plr, data) end
end

local BrainrotAI = {}

local activeBrainrots = {}
local aiRunning = false

-- COMPORTAMIENTOS
local Behaviors = {}

Behaviors.Stalker = function(brainrot, dt, players)
	-- Sigma: lento pero si lo miras, carga
	for _, plrData in pairs(players) do
		if not plrData.Alive then continue end
		local dist = brainrot:DistanceTo(plrData)

		if brainrot.IsBeingWatched then
			brainrot.Aggression += dt * 0.05
			brainrot.Speed = brainrot.BaseSpeed * (1 + brainrot.Aggression)
			if brainrot.Aggression > 0.8 and dist < 20 then
				brainrot:Charge(plrData)
			end
		else
			brainrot.Aggression = math.max(0.1, brainrot.Aggression - dt * 0.02)
			if dist < 5 then
				brainrot:Attack(plrData)
			end
		end
	end
	brainrot:AmbientSound("Sigma")
end

Behaviors.SoundHunter = function(brainrot, dt, players)
	-- Skibidi: sigue el ruido
	local loudest = nil
	local loudestLevel = 0

	for _, plrData in pairs(players) do
		if not plrData.Alive then continue end
		if plrData.NoiseLevel > loudestLevel then
			loudestLevel = plrData.NoiseLevel
			loudest = plrData
		end
	end

	if loudest and loudestLevel > 20 then
		brainrot:MoveToward(loudest.CurrentRoom, brainrot.Speed * 1.5)
		if loudestLevel > 60 then
			brainrot.Aggression += dt * 0.1
		end
	end

	if brainrot.Aggression > 0.7 then
		brainrot:PlaySound("Screech")
		if loudest then brainrot:Attack(loudest) end
	end

	brainrot.Aggression = math.max(0, brainrot.Aggression - dt * 0.01)
	brainrot:AmbientSound("Skibidi")
end

Behaviors.Mimic = function(brainrot, dt, players)
	-- Italian Brainrot: imita voces
	if math.random() < 0.02 then
		local target = players[math.random(1, #players)]
		if target and target.Alive then
			local phrases = {"Ayuda...", "Abre...", brainrot.MimicPool or "..."}
			local phrase = phrases[math.random(1, #phrases)]

			brainrot:PlayVoice(phrase, target.Player)

			if math.random() < 0.3 then
				brainrot:MoveToward(target.CurrentRoom, brainrot.Speed * 2)
				if brainrot:DistanceTo(target) < 5 then
					brainrot:Attack(target)
				end
			end
		end
	end
	brainrot:AmbientSound("Italian")
end

Behaviors.TaskHaunter = function(brainrot, dt, players)
	-- NPC Live: aparece durante tareas
	for _, plrData in pairs(players) do
		if not plrData.Alive then continue end
		local inTask = false
		for _, task in ipairs(plrData.Tasks or {}) do
			if not task.Completed then inTask = true break end
		end

		if inTask and math.random() < 0.05 then
			brainrot:AppearBehind(plrData)
			brainrot.IsVisible = true

			task.delay(3, function()
				brainrot.IsVisible = false
			end)
		end

		if brainrot.StareCount and brainrot.StareCount >= 3 then
			brainrot:Attack(plrData)
		end
	end
	brainrot:AmbientSound("NpcLive")
end

Behaviors.Coordinator = function(brainrot, dt, players)
	-- Brainrot Queen: buffea a todos
	brainrot.BuffActive = true

	for _, other in pairs(activeBrainrots) do
		if other ~= brainrot and other.Alive then
			other.Speed = other.BaseSpeed * 1.5
			other.Aggression = math.min(1, other.Aggression + dt * 0.02)
		end
	end

	for _, plrData in pairs(players) do
		if not plrData.Alive then continue end
		if brainrot:DistanceTo(plrData) < 15 then
			brainrot:Attack(plrData)
		end
	end
	brainrot:AmbientSound("Queen")
end

Behaviors.Distracted = function(brainrot, dt, players)
	-- Gooner: siempre sigue, rara vez ataca
	for _, plrData in pairs(players) do
		if not plrData.Alive then continue end
		local dist = brainrot:DistanceTo(plrData)

		if dist < 20 then
			brainrot:MoveToward(plrData.CurrentRoom, brainrot.Speed * 0.8)
		end

		if dist < 4 and math.random() < 0.01 then
			brainrot:Attack(plrData)
		end
	end
	brainrot:AmbientSound("Gooner")
end

-- CLASE BRAINROT
local Brainrot = {}
Brainrot.__index = Brainrot

function Brainrot.New(name, night)
	local data = BrainrotData.GetBrainrot(name)
	if not data then return nil end

	local self = setmetatable({}, Brainrot)
	self.Name = name
	self.Data = data
	self.BaseSpeed = BrainrotData.CalcSpeed(name, night)
	self.Speed = self.BaseSpeed
	self.Aggression = BrainrotData.CalcAggression(name, night)
	self.CurrentRoom = data.StartRoom
	self.State = "Roaming"
	self.Alive = true
	self.IsBeingWatched = false
	self.IsVisible = false
	self.BuffActive = false
	self.StareCount = 0
	self.MimicPool = {}
	self.MoveTimer = 0
	self.MoveInterval = self:CalcMoveInterval()
	self.AmbientTimer = 0
	self.HuntedPlayers = {}

	return self
end

function Brainrot:CalcMoveInterval()
	return math.max(2, 15 - (self.Aggression * 10))
end

function Brainrot:DistanceTo(plrData)
	if not plrData then return 999 end
	local rooms = MapData.GetAllRoomNames()
	local myIdx = nil
	local plrIdx = nil
	for i, r in ipairs(rooms) do
		if r == self.CurrentRoom then myIdx = i end
		if r == plrData.CurrentRoom then plrIdx = i end
	end
	if not myIdx or not plrIdx then return 999 end
	return math.abs(myIdx - plrIdx) * 5
end

function Brainrot:MoveToward(targetRoom, speed)
	local rooms = MapData.GetAllRoomNames()
	local myIdx = nil
	local targetIdx = nil
	for i, r in ipairs(rooms) do
		if r == self.CurrentRoom then myIdx = i end
		if r == targetRoom then targetIdx = i end
	end
	if not myIdx or not targetIdx then return end

	local dir = targetIdx > myIdx and 1 or -1
	local nextIdx = myIdx + dir
	if nextIdx < 1 then nextIdx = 1 end
	if nextIdx > #rooms then nextIdx = #rooms end

	local prevRoom = self.CurrentRoom
	self.CurrentRoom = rooms[nextIdx]

	FireAll("BrainrotMove", {
		Brainrot = self.Name,
		From = prevRoom,
		To = self.CurrentRoom,
	})

	if self.CurrentRoom == targetRoom then
		self.State = "Hunting"
	end
end

function Brainrot:Charge(plrData)
	self.State = "Charging"
	self.Speed = self.BaseSpeed * 3
	self:MoveToward(plrData.CurrentRoom, self.BaseSpeed * 3)

	if self:DistanceTo(plrData) < 3 then
		self:Attack(plrData)
	end

	task.delay(3, function()
		self.Speed = self.BaseSpeed
		self.State = "Roaming"
	end)
end

function Brainrot:AppearBehind(plrData)
	self.IsVisible = true
	self.CurrentRoom = plrData.CurrentRoom

	FireClient("BrainrotJumpscare", plrData.Player, {
		Brainrot = self.Name,
		Type = "Appear",
		Duration = 0.5,
	})
end

function Brainrot:Attack(plrData)
	if not self.Alive or not plrData or not plrData.Alive then return end

	plrData.Alive = false
	self.Alive = false

	FireClient("BrainrotAttack", plrData.Player, {
		Brainrot = self.Name,
		Room = self.CurrentRoom,
	})

	FireClient("BrainrotJumpscare", plrData.Player, {
		Brainrot = self.Name,
		Type = "Death",
		Duration = self.Data.JumpscareDuration,
		Sound = self.Data.Audio.Jumpscare,
	})

	task.delay(self.Data.JumpscareDuration + 0.5, function()
		FireClient("PlayerDeath", plrData.Player, {
			Brainrot = self.Name,
		})
	end)

	task.delay(2, function()
		FireAll("BrainrotDeath", {
			Brainrot = self.Name,
			Room = self.CurrentRoom,
		})
	end)
end

function Brainrot:PlaySound(soundKey)
	local audioData = require(Modules:FindFirstChild("AudioData"))
	local sfx = audioData.GetBrainrotAudio(self.Name, soundKey)
	if sfx then
		FireAll("PlayBrainrotSound", {
			Brainrot = self.Name,
			SoundKey = soundKey,
			SoundId = sfx.Id,
			Volume = sfx.Vol,
		})
	end
end

function Brainrot:PlayVoice(phrase, target)
	FireClient("PlayVoice", target, {
		Text = phrase,
		Brainrot = self.Name,
	})
end

function Brainrot:AmbientSound(name)
	self.AmbientTimer += 1
	if self.AmbientTimer > 10 + math.random() * 10 then
		self.AmbientTimer = 0
		local audioData = require(Modules:FindFirstChild("AudioData"))
		local sfx = audioData.GetBrainrotAudio(name, "Ambient")
		if sfx then
			FireAll("PlayBrainrotSound", {
				Brainrot = name,
				SoundKey = "Ambient",
				SoundId = sfx.Id,
				Volume = sfx.Vol,
			})
		end
	end
end

-- SISTEMA PRINCIPAL
function BrainrotAI:SpawnBrainrots(brainrotNames, night)
	for _, name in ipairs(brainrotNames) do
		if not activeBrainrots[name] then
			local b = Brainrot.New(name, night)
			if b then
				activeBrainrots[name] = b
				local spawnRoom = b.Data.StartRoom
				if spawnRoom == "Any" then
					local rooms = MapData.GetAllRoomNames()
					spawnRoom = rooms[math.random(1, #rooms)]
				end
				b.CurrentRoom = spawnRoom

			FireAll("BrainrotSpawned", {
				Brainrot = name,
				Room = b.CurrentRoom,
			})
				print("[BF] Brainrot spawn:", name, "en", b.CurrentRoom)
			end
		end
	end
end

function BrainrotAI:SpawnAt(roomName)
	local names = BrainrotData.GetAllBrainrots()
	local name = names[math.random(1, #names)]
	local night = 1
	local data = BrainrotData.GetBrainrot(name)
	if data then night = data.BaseDifficulty end

	local b = Brainrot.New(name, 1)
	if b then
		b.CurrentRoom = roomName
		activeBrainrots[name] = b
		FireAll("BrainrotSpawned", {
			Brainrot = name,
			Room = roomName,
		})
	end
end

function BrainrotAI:StartAll(night, players)
	if aiRunning then return end
	aiRunning = true

	task.spawn(function()
		while aiRunning do
			task.wait(1)
			local dt = 1

			for name, brainrot in pairs(activeBrainrots) do
				if not brainrot.Alive then
					activeBrainrots[name] = nil
					continue
				end

				brainrot.MoveTimer += dt

				local handler = Behaviors[brainrot.Data.Behavior]
				if handler then
					handler(brainrot, dt, players)
				end

				-- Movimiento periódico
				if brainrot.MoveTimer >= brainrot.MoveInterval then
					brainrot.MoveTimer = 0
					brainrot.MoveInterval = brainrot:CalcMoveInterval()

					-- Movimiento aleatorio si no está persiguiendo
					if brainrot.State ~= "Hunting" and brainrot.State ~= "Charging" then
						local rooms = MapData.GetAllRoomNames()
						local idx = math.random(1, #rooms)
						local prev = brainrot.CurrentRoom
						brainrot.CurrentRoom = rooms[idx]

						FireAll("BrainrotMove", {
							Brainrot = name,
							From = prev,
							To = brainrot.CurrentRoom,
						})
					end
				end

				-- Proximidad
				for _, plrData in pairs(players) do
					if not plrData.Alive then continue end
					local dist = brainrot:DistanceTo(plrData)
					if dist < 10 then
						FireClient("BrainrotProximity", plrData.Player, {
							Brainrot = name,
							Distance = dist,
							Room = brainrot.CurrentRoom,
						})
					end
				end
			end

			-- Queen buff
			local queen = activeBrainrots["BrainrotQueen"]
			if queen and queen.Alive then
				for _, other in pairs(activeBrainrots) do
					if other ~= queen and other.Alive then
						other.Speed = other.BaseSpeed * 1.5
					end
				end
			end
		end
	end)
end

function BrainrotAI:StunAll(radius, duration)
	for _, brainrot in pairs(activeBrainrots) do
		if brainrot.Alive then
			brainrot.State = "Stunned"
			brainrot.Speed = 0
			task.delay(duration, function()
				if brainrot.Alive then
					brainrot.State = "Roaming"
					brainrot.Speed = brainrot.BaseSpeed
				end
			end)
		end
	end
	FireAll("ShowNotification", {
		Text = "EMP activado! Brainrots aturdidos!",
		Type = "Success",
	})
end

function BrainrotAI:StopAll()
	aiRunning = false
	activeBrainrots = {}
end

function BrainrotAI:GetStatus()
	local status = {}
	for name, b in pairs(activeBrainrots) do
		status[name] = {
			Room = b.CurrentRoom,
			State = b.State,
			Aggression = b.Aggression,
			Alive = b.Alive,
		}
	end
	return status
end

return BrainrotAI
