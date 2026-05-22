-- SettingsUI.client.luau (also serves as pause menu)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local gui = script.Parent

local RE = ReplicatedStorage:FindFirstChild("BF_RemoteEvents")

gui.Name = "BF_SettingsUI"
gui.ResetOnSpawn = false
gui.Enabled = false

local bg = Instance.new("Frame")
bg.Name = "Background"
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
bg.BackgroundTransparency = 0.5
bg.Parent = gui

local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.Size = UDim2.new(0, 400, 0, 350)
panel.Position = UDim2.new(0.5, -200, 0.5, -175)
panel.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
panel.BorderSizePixel = 0
panel.Parent = bg

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 10)
title.BackgroundTransparency = 1
title.Text = "PAUSA"
title.TextColor3 = Color3.fromRGB(200, 50, 200)
title.TextScaled = true
title.Font = Enum.Font.GothamBlack
title.Parent = panel

local resumeBtn = Instance.new("TextButton")
resumeBtn.Size = UDim2.new(0.7, 0, 0, 40)
resumeBtn.Position = UDim2.new(0.15, 0, 0.2, 0)
resumeBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
resumeBtn.Text = "REANUDAR"
resumeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
resumeBtn.TextScaled = true
resumeBtn.Font = Enum.Font.GothamBold
resumeBtn.BorderSizePixel = 0
resumeBtn.Parent = panel
resumeBtn.MouseButton1Click:Connect(function()
	game:GetService("UserInputService").InputBegan:Fire(Enum.KeyCode.Escape, false)
end)

local lobbyBtn = Instance.new("TextButton")
lobbyBtn.Size = UDim2.new(0.7, 0, 0, 40)
lobbyBtn.Position = UDim2.new(0.15, 0, 0.35, 0)
lobbyBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
lobbyBtn.Text = "VOLVER AL LOBBY"
lobbyBtn.TextColor3 = Color3.fromRGB(255, 200, 200)
lobbyBtn.TextScaled = true
lobbyBtn.Font = Enum.Font.GothamBold
lobbyBtn.BorderSizePixel = 0
lobbyBtn.Parent = panel
lobbyBtn.MouseButton1Click:Connect(function()
	RE:FindFirstChild("ReturnToLobby"):FireServer()
end)

local quitBtn = Instance.new("TextButton")
quitBtn.Size = UDim2.new(0.7, 0, 0, 40)
quitBtn.Position = UDim2.new(0.15, 0, 0.5, 0)
quitBtn.BackgroundColor3 = Color3.fromRGB(40, 20, 20)
quitBtn.Text = "SALIR"
quitBtn.TextColor3 = Color3.fromRGB(200, 100, 100)
quitBtn.TextScaled = true
quitBtn.Font = Enum.Font.GothamBold
quitBtn.BorderSizePixel = 0
quitBtn.Parent = panel
quitBtn.MouseButton1Click:Connect(function()
	game:Shutdown()
end)

local controls = Instance.new("TextLabel")
controls.Size = UDim2.new(0.8, 0, 0, 100)
controls.Position = UDim2.new(0.1, 0, 0.6, 0)
controls.BackgroundTransparency = 1
controls.Text = "CONTROLES:\nQ: Cámaras\nF: Interactuar\nTAB: Inventario\nCTRL: Extracción\nESC: Pausa"
controls.TextColor3 = Color3.fromRGB(100, 100, 100)
controls.TextScaled = true
controls.Font = Enum.Font.GothamMedium
controls.TextXAlignment = Enum.TextXAlignment.Left
controls.Parent = panel
