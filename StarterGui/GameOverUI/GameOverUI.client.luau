-- GameOverUI.client.luau
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = script.Parent

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RE = ReplicatedStorage:FindFirstChild("BF_RemoteEvents")

gui.Name = "BF_GameOverUI"
gui.ResetOnSpawn = false
gui.Enabled = false

local bg = Instance.new("Frame")
bg.Name = "Background"
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
bg.BackgroundTransparency = 0.3
bg.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(0, 500, 0, 80)
title.Position = UDim2.new(0.5, -250, 0.3, -40)
title.BackgroundTransparency = 1
title.Text = "GAME OVER"
title.TextColor3 = Color3.fromRGB(200, 0, 0)
title.TextScaled = true
title.Font = Enum.Font.GothamBlack
title.Parent = bg

local subtitle = Instance.new("TextLabel")
subtitle.Name = "Subtitle"
subtitle.Size = UDim2.new(0, 400, 0, 30)
subtitle.Position = UDim2.new(0.5, -200, 0.42, 0)
subtitle.BackgroundTransparency = 1
subtitle.Text = "Los Brainrots ganaron..."
subtitle.TextColor3 = Color3.fromRGB(150, 150, 150)
subtitle.TextScaled = true
subtitle.Font = Enum.Font.GothamMedium
subtitle.Parent = bg

local retryBtn = Instance.new("TextButton")
retryBtn.Size = UDim2.new(0, 250, 0, 50)
retryBtn.Position = UDim2.new(0.5, -125, 0.6, -25)
retryBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
retryBtn.Text = "REINTENTAR"
retryBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
retryBtn.TextScaled = true
retryBtn.Font = Enum.Font.GothamBold
retryBtn.BorderSizePixel = 0
retryBtn.Parent = bg

local lobbyBtn = Instance.new("TextButton")
lobbyBtn.Size = UDim2.new(0, 250, 0, 50)
lobbyBtn.Position = UDim2.new(0.5, -125, 0.7, -25)
lobbyBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
lobbyBtn.Text = "LOBBY"
lobbyBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
lobbyBtn.TextScaled = true
lobbyBtn.Font = Enum.Font.GothamBold
lobbyBtn.BorderSizePixel = 0
lobbyBtn.Parent = bg

retryBtn.MouseButton1Click:Connect(function()
	RE:FindFirstChild("StartGame"):FireServer()
end)

lobbyBtn.MouseButton1Click:Connect(function()
	RE:FindFirstChild("ReturnToLobby"):FireServer()
end)

local ev = Instance.new("BindableEvent")
ev.Name = "OnClientEvent"
ev.Parent = script
ev.Event:Connect(function(data)
	if not data then return end
	local sub = gui:FindFirstChild("Subtitle")
	if sub then
		sub.Text = (data.Brainrot or "Algo") .. " te atrapó en la noche " .. (data.Night or "?")
	end
	gui.Enabled = true
end)
