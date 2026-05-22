--[[
	BRAINROT FACILITY - MainController.client.luau
	Colocar en: StarterPlayer > StarterPlayerScripts
	Controlador principal del cliente. Enruta todos los eventos.
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Modules = ReplicatedStorage:FindFirstChild("Modules")

-- Esperar a que los eventos existan (el servidor los crea al arrancar)
local RE = ReplicatedStorage:WaitForChild("BF_RemoteEvents", 30)
local RF = ReplicatedStorage:WaitForChild("BF_RemoteFunctions", 30)

local MainController = {
	State = {
		Phase = "Lobby",
		Night = 0,
		InGame = false,
		Paused = false,
		Alive = true,
		CurrentRoom = "MainOffice",
		Inventory = {},
		Tasks = {},
		Tension = 0,
	},
	Modules = {},
}

function MainController:Start()
	print("[BF Client] Iniciando controlador...")
	self:LoadModules()
	self:SetupEvents()
	self:SetupInput()
	self:RunLoop()

	_G.BF = self
	print("[BF Client] Listo.")
end

function MainController:LoadModules()
	local names = {"BrainrotData", "NightData", "TaskData", "LootData", "EventData", "AudioData", "CameraData", "MapData"}
	for _, n in ipairs(names) do
		local m = Modules:FindFirstChild(n)
		if m then self.Modules[n] = require(m) end
	end
end

function MainController:SetupEvents()
	for _, ev in ipairs(RE:GetChildren()) do
		if not ev:IsA("RemoteEvent") then continue end
		local name = ev.Name

		ev.OnClientEvent:Connect(function(data)
			self:Handle(name, data)
		end)
	end
end

function MainController:Handle(name, data)
	if name == "NightStart" then
		self.State.InGame = true
		self.State.Night = data.Night
		self.State.Phase = "Prep"
		self:HideLobby()
		self:ShowHUD(data)
		self:ShowNotification({ Text = "PREPARACIÓN: " .. data.PrepTime .. "s", Type = "Info" })

	elseif name == "PrepPhaseEnd" then
		self.State.Phase = "Active"
		self:ShowNotification({ Text = "¡FASE ACTIVA! Completa las tareas y sobrevive.", Type = "Warning" })

	elseif name == "NightUpdate" then
		self:UpdateHUD(data)

	elseif name == "ExtractionCalled" then
		self:ShowWarning({ Text = "¡EXTRACCIÓN DISPONIBLE en " .. data.Point .. "!", Duration = 5 })

	elseif name == "ExtractionStart" then
		self:ShowNotification({ Text = "Extrayendo... no te muevas!", Type = "Warning" })

	elseif name == "ExtractionProgress" then
		if data.Progress >= data.Max then
			self:ShowNotification({ Text = "¡Extracción completa!", Type = "Success" })
		end

	elseif name == "ExtractionComplete" then
		self.State.InGame = false
		self.State.Phase = "Lobby"
		self:ShowNotification({ Text = "Noche " .. data.Night .. " superada! +$" .. data.Credits, Type = "Success" })

	elseif name == "GameOver" then
		self.State.InGame = false
		self.State.Alive = false
		self:ShowGameOver(data)

	elseif name == "TaskAssigned" then
		table.insert(self.State.Tasks, data)
		self:ShowNotification({ Text = "Nueva tarea: " .. data.Name, Type = "Info" })

	elseif name == "TaskProgress" then
		for _, t in ipairs(self.State.Tasks) do
			if t.Name == data.Name then t.Progress = data.Progress break end
		end

	elseif name == "TaskComplete" then
		self:ShowNotification({ Text = "Tarea completada: " .. data.Name, Type = "Success" })

	elseif name == "TaskFailed" then
		self:ShowNotification({ Text = "Tarea fallida: " .. data.Name, Type = "Danger" })

	elseif name == "LootSpawn" then
		-- Actualizar mapa visual

	elseif name == "LootPickup" then
		self:ShowNotification({ Text = "Recogiste: " .. data.Name, Type = "Success" })

	elseif name == "InventoryUpdate" then
		self.State.Inventory = data

	elseif name == "BrainrotMove" then
		self:UpdateBrainrotUI(data)

	elseif name == "BrainrotProximity" then
		self:UpdateTension(5 + (10 - data.Distance) * 2)

	elseif name == "BrainrotAttack" then
		self:ShowWarning({ Text = "¡" .. data.Brainrot .. " te atacó!", Duration = 2 })

	elseif name == "BrainrotJumpscare" then
		self:TriggerJumpscare(data)

	elseif name == "PlayerDeath" then
		self:ShowGameOver({ Night = self.State.Night, Brainrot = data.Brainrot })

	elseif name == "PowerOut" then
		self:ShowPowerOutage(data)

	elseif name == "PowerRestore" then
		self:HidePowerOutage()

	elseif name == "PlaySound" then
		self:PlaySound(data)

	elseif name == "PlayVoice" then
		self:ShowSubtitle({ Text = data.Text, Duration = 3 })

	elseif name == "PlayBrainrotSound" then
		self:PlayBrainrotSound(data)

	elseif name == "ShowNotification" then
		self:ShowNotification(data)

	elseif name == "ShowWarning" then
		self:ShowWarning(data)

	elseif name == "RandomEvent" then
		self:ShowNotification({ Text = data.Data.Desc or data.Name, Type = "Danger" })

	elseif name == "EventWarning" then
		self:ShowWarning({ Text = data.Description, Duration = data.Duration or 3 })

	elseif name == "CreditsUpdate" then
		self:UpdateCredits(data)

	elseif name == "ReturnToLobby" then
		self.State.InGame = false
		self.State.Phase = "Lobby"
		self.State.Night = 0
		self:HideAll()
		self:ShowLobby()

	elseif name == "EnergyUpdate" then
		-- handled by HUD
	end
end

function MainController:SetupInput()
	UserInputService.InputBegan:Connect(function(input, gp)
		-- ESPACIO en lobby: iniciar juego (ignorar gp porque Roblox lo usa para saltar)
		if input.KeyCode == Enum.KeyCode.Space and not self.State.InGame then
			warn("[DEBUG] Space presionado en lobby")
			warn("[DEBUG] RE existe:", RE ~= nil)
			if RE then
				local ev = RE:FindFirstChild("StartGame")
				warn("[DEBUG] StartGame existe:", ev ~= nil)
				if ev then
					ev:FireServer()
					warn("[DEBUG] StartGame enviado al servidor")
				end
			end
			return
		end

		if gp then return end

		if input.KeyCode == Enum.KeyCode.Q then
			self:ToggleCamera()
		elseif input.KeyCode == Enum.KeyCode.E and self.State.InGame then
			local ev = RE:FindFirstChild("PlayerNoise")
			if ev then ev:FireServer({ Type = "Footstep", Intensity = 0.2 }) end
		elseif input.KeyCode == Enum.KeyCode.F then
			self:Interact()
		elseif input.KeyCode == Enum.KeyCode.Tab then
			self:ToggleInventory()
		elseif input.KeyCode == Enum.KeyCode.Escape then
			self:TogglePause()
		elseif input.KeyCode == Enum.KeyCode.LeftControl and self.State.InGame then
			local ev = RE:FindFirstChild("ExtractionStart")
			if ev then ev:FireServer() end
		end
	end)
end

function MainController:RunLoop()
	task.spawn(function()
		while task.wait(0.5) do
			if self.State.InGame then
				self.State.Tension = math.max(0, self.State.Tension - 0.5)
				local ev = RE:FindFirstChild("PlayerNoise")
				if ev then ev:FireServer({ Type = "Breathing", Intensity = 0.02 }) end
			end
		end
	end)
end

-- UI HELPERS
function MainController:ShowHUD(data)
	local hud = playerGui:FindFirstChild("BF_HUD")
	if hud then
		hud.Enabled = true
		self:FireBindable(hud, "OnClientEvent", data)
	end
end

function MainController:ShowGameOver(data)
	local gui = playerGui:FindFirstChild("BF_GameOverUI")
	if gui then
		gui.Enabled = true
		self:FireBindable(gui, "OnClientEvent", data)
	end
end

function MainController:ShowLobby()
	local gui = playerGui:FindFirstChild("BF_LobbyUI")
	if gui then gui.Enabled = true end
end

function MainController:HideLobby()
	local gui = playerGui:FindFirstChild("BF_LobbyUI")
	if gui then gui.Enabled = false end
end

function MainController:ShowNotification(data)
	local gui = playerGui:FindFirstChild("BF_HUD")
	if gui then self:FireBindable(gui, "OnNotification", data) end
end

function MainController:ShowWarning(data)
	local gui = playerGui:FindFirstChild("BF_HUD")
	if gui then self:FireBindable(gui, "OnWarning", data) end
end

function MainController:ShowSubtitle(data)
	local gui = playerGui:FindFirstChild("BF_HUD")
	if gui then self:FireBindable(gui, "OnSubtitle", data) end
end

function MainController:ShowPowerOutage(data)
	local gui = playerGui:FindFirstChild("BF_HUD")
	if gui then self:FireBindable(gui, "OnPowerOut", data) end
end

function MainController:HidePowerOutage()
	local gui = playerGui:FindFirstChild("BF_HUD")
	if gui then self:FireBindable(gui, "OnPowerRestore") end
end

function MainController:TriggerJumpscare(data)
	local gui = playerGui:FindFirstChild("BF_JumpscareUI")
	if gui then
		gui.Enabled = true
		self:FireBindable(gui, "OnClientEvent", data)
	end
end

function MainController:UpdateHUD(data)
	local gui = playerGui:FindFirstChild("BF_HUD")
	if gui then self:FireBindable(gui, "OnUpdate", data) end
end

function MainController:UpdateBrainrotUI(data)
	local gui = playerGui:FindFirstChild("BF_HUD")
	if gui then self:FireBindable(gui, "OnBrainrotMove", data) end
end

function MainController:UpdateTension(amount)
	self.State.Tension = math.min(100, self.State.Tension + amount)
	local gui = playerGui:FindFirstChild("BF_HUD")
	if gui then self:FireBindable(gui, "OnTension", self.State.Tension) end
end

function MainController:UpdateCredits(amount)
	local gui = playerGui:FindFirstChild("BF_HUD")
	if gui then self:FireBindable(gui, "OnCredits", amount) end
end

function MainController:PlaySound(data)
	local audioCtrl = self:GetController("AudioController")
	if audioCtrl then audioCtrl:Play(data) end
end

function MainController:PlayBrainrotSound(data)
	local audioCtrl = self:GetController("AudioController")
	if audioCtrl then audioCtrl:PlayBrainrot(data) end
end

function MainController:ToggleCamera()
	if not self.State.InGame then return end
	if self.State.Phase ~= "Active" then return end
	local ev = RE:FindFirstChild("OpenCamera")
	if ev then ev:FireServer() end
end

function MainController:ToggleInventory()
	if not self.State.InGame then return end
	local gui = playerGui:FindFirstChild("BF_InventoryUI")
	if gui then gui.Enabled = not gui.Enabled end
end

function MainController:TogglePause()
	self.State.Paused = not self.State.Paused
	local gui = playerGui:FindFirstChild("BF_SettingsUI")
	if gui then gui.Enabled = self.State.Paused end
end

function MainController:Interact()
	if not self.State.InGame then return end
	local ctrl = self:GetController("InteractionController")
	if ctrl then ctrl:Interact() end
end

function MainController:FireBindable(gui, name, data)
	for _, child in ipairs(gui:GetDescendants()) do
		if child:IsA("BindableEvent") and child.Name == name then
			child:Fire(data)
			return
		end
	end
end

function MainController:GetController(name)
	return self.Controllers and self.Controllers[name]
end

function MainController:HideAll()
	for _, gui in ipairs(playerGui:GetChildren()) do
		if gui:IsA("ScreenGui") then gui.Enabled = false end
	end
end

MainController.Controllers = {}

function MainController:Register(name, ctrl)
	self.Controllers[name] = ctrl
end

MainController:Start()
