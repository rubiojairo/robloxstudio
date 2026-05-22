-- ShopUI.client.luau
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local gui = script.Parent

local RE = ReplicatedStorage:FindFirstChild("BF_RemoteEvents")
local RF = ReplicatedStorage:FindFirstChild("BF_RemoteFunctions")

gui.Name = "BF_ShopUI"
gui.ResetOnSpawn = false
gui.Enabled = false

local frame = Instance.new("Frame")
frame.Name = "MainFrame"
frame.Size = UDim2.new(0, 400, 0, 350)
frame.Position = UDim2.new(0.5, -200, 0.5, -175)
frame.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
frame.BorderSizePixel = 0
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.Position = UDim2.new(0, 0, 0, 10)
title.BackgroundTransparency = 1
title.Text = "TIENDA"
title.TextColor3 = Color3.fromRGB(255, 200, 50)
title.TextScaled = true
title.Font = Enum.Font.GothamBlack
title.Parent = frame

local creditsLabel = Instance.new("TextLabel")
creditsLabel.Name = "CreditsLabel"
creditsLabel.Size = UDim2.new(1, -20, 0, 20)
creditsLabel.Position = UDim2.new(0, 10, 0, 45)
creditsLabel.BackgroundTransparency = 1
creditsLabel.Text = "Tus créditos: $0"
creditsLabel.TextColor3 = Color3.fromRGB(255, 200, 50)
creditsLabel.TextScaled = true
creditsLabel.Font = Enum.Font.GothamBold
creditsLabel.Parent = frame

local itemList = Instance.new("ScrollingFrame")
itemList.Name = "ItemList"
itemList.Size = UDim2.new(1, -20, 0, 200)
itemList.Position = UDim2.new(0, 10, 0, 75)
itemList.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
itemList.BorderSizePixel = 0
itemList.CanvasSize = UDim2.new(0, 0, 0, 0)
itemList.ScrollBarThickness = 4
itemList.Parent = frame

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0, 5)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = frame
closeBtn.MouseButton1Click:Connect(function() gui.Enabled = false end)
