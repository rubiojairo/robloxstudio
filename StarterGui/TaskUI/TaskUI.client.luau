-- TaskUI.client.luau
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local gui = script.Parent

local RE = ReplicatedStorage:FindFirstChild("BF_RemoteEvents")

gui.Name = "BF_TaskUI"
gui.ResetOnSpawn = false
gui.Enabled = false

local frame = Instance.new("Frame")
frame.Name = "MainFrame"
frame.Size = UDim2.new(0, 450, 0, 300)
frame.Position = UDim2.new(0.5, -225, 0.5, -150)
frame.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
frame.BorderSizePixel = 0
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Name = "Title"
title.Size = UDim2.new(1, -20, 0, 30)
title.Position = UDim2.new(0, 10, 0, 10)
title.BackgroundTransparency = 1
title.Text = "TAREA"
title.TextColor3 = Color3.fromRGB(255, 200, 50)
title.TextScaled = true
title.Font = Enum.Font.GothamBlack
title.Parent = frame

local desc = Instance.new("TextLabel")
desc.Name = "Description"
desc.Size = UDim2.new(1, -20, 0, 25)
desc.Position = UDim2.new(0, 10, 0, 40)
desc.BackgroundTransparency = 1
desc.Text = "Instrucciones de la tarea"
desc.TextColor3 = Color3.fromRGB(200, 200, 200)
desc.TextScaled = true
desc.Font = Enum.Font.GothamMedium
desc.Parent = frame

local progressBg = Instance.new("Frame")
progressBg.Name = "ProgressBg"
progressBg.Size = UDim2.new(0.8, 0, 0, 15)
progressBg.Position = UDim2.new(0.1, 0, 0, 70)
progressBg.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
progressBg.BorderSizePixel = 0
progressBg.Parent = frame

local progressFill = Instance.new("Frame")
progressFill.Name = "ProgressFill"
progressFill.Size = UDim2.new(0, 0, 1, 0)
progressFill.BackgroundColor3 = Color3.fromRGB(255, 200, 50)
progressFill.BorderSizePixel = 0
progressFill.Parent = progressBg

local timerLabel = Instance.new("TextLabel")
timerLabel.Name = "Timer"
timerLabel.Size = UDim2.new(0, 100, 0, 20)
timerLabel.Position = UDim2.new(1, -110, 0, 5)
timerLabel.BackgroundTransparency = 1
timerLabel.Text = "30s"
timerLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
timerLabel.TextScaled = true
timerLabel.Font = Enum.Font.GothamBold
timerLabel.Parent = frame

local minigameArea = Instance.new("Frame")
minigameArea.Name = "MinigameArea"
minigameArea.Size = UDim2.new(0.8, 0, 0, 120)
minigameArea.Position = UDim2.new(0.1, 0, 0, 95)
minigameArea.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
minigameArea.BorderSizePixel = 0
minigameArea.Parent = frame

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0, 5)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = frame
closeBtn.MouseButton1Click:Connect(function()
	gui.Enabled = false
end)

UserInputService.InputBegan:Connect(function(input, gp)
	if gp then return end
	if not gui.Enabled then return end
	if input.KeyCode == Enum.KeyCode.Space then
		RE:FindFirstChild("TaskProgress"):FireServer("", 1)
	end
end)

local ev = Instance.new("BindableEvent")
ev.Name = "OnClientEvent"
ev.Parent = script
ev.Event:Connect(function(data)
	if not data or not data.Name then return end

	title.Text = data.Data and data.Data.Name or data.Name
	desc.Text = data.Data and data.Data.Desc or ""

	if data.MaxProgress then
		progressFill.Size = UDim2.new(0, 0, 1, 0)
		local pMax = data.MaxProgress
		local steps = data.Data and data.Data.Steps or pMax
	end

	gui.Enabled = true

	if data.TimeLimit then
		task.spawn(function()
			local t = data.TimeLimit
			while t > 0 and gui.Enabled do
				timerLabel.Text = t .. "s"
				t -= 1
				task.wait(1)
			end
			if gui.Enabled then
				RE:FindFirstChild("TaskFailed"):FireServer(data.Name)
				gui.Enabled = false
			end
		end)
	end
end)
