-- ExtractionUI.client.luau
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = script.Parent

gui.Name = "BF_ExtractionUI"
gui.ResetOnSpawn = false
gui.Enabled = false

local frame = Instance.new("Frame")
frame.Name = "MainFrame"
frame.Size = UDim2.new(0, 300, 0, 100)
frame.Position = UDim2.new(0.5, -150, 0.5, -50)
frame.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
frame.BackgroundTransparency = 0.2
frame.BorderSizePixel = 0
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 30)
title.Position = UDim2.new(0, 0, 0, 10)
title.BackgroundTransparency = 1
title.Text = "EXTRACCIÓN"
title.TextColor3 = Color3.fromRGB(50, 255, 50)
title.TextScaled = true
title.Font = Enum.Font.GothamBlack
title.Parent = frame

local progress = Instance.new("Frame")
progress.Name = "ProgressBar"
progress.Size = UDim2.new(0.8, 0, 0, 12)
progress.Position = UDim2.new(0.1, 0, 0, 50)
progress.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
progress.BorderSizePixel = 0
progress.Parent = frame

local fill = Instance.new("Frame")
fill.Name = "ProgressFill"
fill.Size = UDim2.new(0, 0, 1, 0)
fill.BackgroundColor3 = Color3.fromRGB(50, 255, 50)
fill.BorderSizePixel = 0
fill.Parent = progress

local status = Instance.new("TextLabel")
status.Name = "Status"
status.Size = UDim2.new(1, 0, 0, 20)
status.Position = UDim2.new(0, 0, 0, 70)
status.BackgroundTransparency = 1
status.Text = "Extrayendo..."
status.TextColor3 = Color3.fromRGB(200, 200, 200)
status.TextScaled = true
status.Font = Enum.Font.GothamMedium
status.Parent = frame
