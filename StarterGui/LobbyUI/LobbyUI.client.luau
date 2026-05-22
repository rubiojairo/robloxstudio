-- LobbyUI.client.luau
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = script.Parent

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local RE = nil
local Ready = false

local function FireEvent(name, ...)
	if not Ready then return end
	local ev = RE:FindFirstChild(name)
	if ev then ev:FireServer(...) end
end

-- Inicializar conexiones en segundo plano
task.spawn(function()
	RE = ReplicatedStorage:WaitForChild("BF_RemoteEvents", 30)
	Ready = true
end)

gui.Name = "BF_LobbyUI"
gui.ResetOnSpawn = false
gui.Enabled = true

local function Build()
	local bg = Instance.new("Frame")
	bg.Name = "Background"
	bg.Size = UDim2.new(1, 0, 1, 0)
	bg.BackgroundColor3 = Color3.fromRGB(5, 5, 10)
	bg.BorderSizePixel = 0
	bg.Parent = gui

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(0, 600, 0, 100)
	title.Position = UDim2.new(0.5, -300, 0.1, -50)
	title.BackgroundTransparency = 1
	title.Text = "BRAINROT\nFACILITY"
	title.TextColor3 = Color3.fromRGB(200, 0, 200)
	title.TextScaled = true
	title.Font = Enum.Font.GothamBlack
	title.LineHeight = 0.8
	title.TextXAlignment = Enum.TextXAlignment.Center
	title.Parent = bg

	local sub = Instance.new("TextLabel")
	sub.Size = UDim2.new(0, 400, 0, 30)
	sub.Position = UDim2.new(0.5, -200, 0.22, 0)
	sub.BackgroundTransparency = 1
	sub.Text = "Night Shift - Cooperativo 1-6"
	sub.TextColor3 = Color3.fromRGB(150, 150, 150)
	sub.TextScaled = true
	sub.Font = Enum.Font.GothamMedium
	sub.TextXAlignment = Enum.TextXAlignment.Center
	sub.Parent = bg

	local info = Instance.new("TextLabel")
	info.Size = UDim2.new(0, 400, 0, 60)
	info.Position = UDim2.new(0.5, -200, 0.28, 0)
	info.BackgroundTransparency = 1
	info.Text = "Rondas infinitas. Brainrots peligrosos. \nCompleta tareas. Escapa con vida."
	info.TextColor3 = Color3.fromRGB(100, 100, 100)
	info.TextScaled = true
	info.Font = Enum.Font.GothamMedium
	info.TextXAlignment = Enum.TextXAlignment.Center
	info.Parent = bg

	local playerList = Instance.new("Frame")
	playerList.Name = "PlayerList"
	playerList.Size = UDim2.new(0, 300, 0, 200)
	playerList.Position = UDim2.new(0.5, -150, 0.4, 0)
	playerList.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
	playerList.BorderSizePixel = 0
	playerList.Parent = bg

	local listTitle = Instance.new("TextLabel")
	listTitle.Size = UDim2.new(1, 0, 0, 30)
	listTitle.BackgroundTransparency = 1
	listTitle.Text = "JUGADORES"
	listTitle.TextColor3 = Color3.fromRGB(200, 100, 200)
	listTitle.TextScaled = true
	listTitle.Font = Enum.Font.GothamBold
	listTitle.Parent = playerList

	local readyBtn = Instance.new("TextButton")
	readyBtn.Name = "ReadyButton"
	readyBtn.Size = UDim2.new(0, 250, 0, 50)
	readyBtn.Position = UDim2.new(0.5, -125, 0.75, -25)
	readyBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
	readyBtn.Text = "PREPARADO (ESPACIO)"
	readyBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
	readyBtn.TextScaled = true
	readyBtn.Font = Enum.Font.GothamBold
	readyBtn.BorderSizePixel = 0
	readyBtn.Parent = bg

	local nightInfo = Instance.new("TextLabel")
	nightInfo.Name = "NightInfo"
	nightInfo.Size = UDim2.new(0, 400, 0, 30)
	nightInfo.Position = UDim2.new(0.5, -200, 0.85, 0)
	nightInfo.BackgroundTransparency = 1
	nightInfo.Text = "Listo para entrar. Noche 1 - Fácil"
	nightInfo.TextColor3 = Color3.fromRGB(60, 60, 60)
	nightInfo.TextScaled = true
	nightInfo.Font = Enum.Font.GothamMedium
	nightInfo.TextXAlignment = Enum.TextXAlignment.Center
	nightInfo.Parent = bg

	local stats = Instance.new("TextLabel")
	stats.Name = "StatsLabel"
	stats.Size = UDim2.new(0, 400, 0, 30)
	stats.Position = UDim2.new(0.5, -200, 0.9, 0)
	stats.BackgroundTransparency = 1
	stats.Text = "Tus stats: 0 noches | 0 créditos"
	stats.TextColor3 = Color3.fromRGB(40, 40, 40)
	stats.TextScaled = true
	stats.Font = Enum.Font.GothamMedium
	stats.TextXAlignment = Enum.TextXAlignment.Center
	stats.Parent = bg

	readyBtn.MouseButton1Click:Connect(function()
		FireEvent("StartGame")
	end)

	UserInputService = game:GetService("UserInputService")
	UserInputService.InputBegan:Connect(function(input)
		if input.KeyCode == Enum.KeyCode.Space then
			FireEvent("StartGame")
		end
	end)
end

Build()

-- Ocultar Lobby cuando empiece la noche (backup, MainController tambien lo hace)
task.spawn(function()
	local r = ReplicatedStorage:WaitForChild("BF_RemoteEvents", 30)
	if r then
		local ev = r:FindFirstChild("NightStart")
		if ev then
			ev.OnClientEvent:Connect(function(data)
				gui.Enabled = false
			end)
		end
	end
end)
