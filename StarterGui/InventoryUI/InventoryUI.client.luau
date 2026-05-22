-- InventoryUI.client.luau
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local gui = script.Parent

local RE = ReplicatedStorage:FindFirstChild("BF_RemoteEvents")
local RF = ReplicatedStorage:FindFirstChild("BF_RemoteFunctions")

gui.Name = "BF_InventoryUI"
gui.ResetOnSpawn = false
gui.Enabled = false

local bg = Instance.new("Frame")
bg.Name = "Background"
bg.Size = UDim2.new(0, 350, 0, 400)
bg.Position = UDim2.new(0.5, -175, 0.5, -200)
bg.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
bg.BorderSizePixel = 0
bg.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -20, 0, 35)
title.Position = UDim2.new(0, 10, 0, 10)
title.BackgroundTransparency = 1
title.Text = "INVENTARIO"
title.TextColor3 = Color3.fromRGB(200, 100, 200)
title.TextScaled = true
title.Font = Enum.Font.GothamBlack
title.Parent = bg

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0, 5)
closeBtn.BackgroundTransparency = 1
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = bg
closeBtn.MouseButton1Click:Connect(function() gui.Enabled = false end)

local list = Instance.new("ScrollingFrame")
list.Name = "ItemList"
list.Size = UDim2.new(1, -20, 0, 250)
list.Position = UDim2.new(0, 10, 0, 55)
list.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
list.BorderSizePixel = 0
list.CanvasSize = UDim2.new(0, 0, 0, 0)
list.ScrollBarThickness = 4
list.Parent = bg

local creditsDisp = Instance.new("TextLabel")
creditsDisp.Name = "CreditsDisplay"
creditsDisp.Size = UDim2.new(1, -20, 0, 25)
creditsDisp.Position = UDim2.new(0, 10, 0, 315)
creditsDisp.BackgroundTransparency = 1
creditsDisp.Text = "Créditos: $0"
creditsDisp.TextColor3 = Color3.fromRGB(255, 200, 50)
creditsDisp.TextScaled = true
creditsDisp.Font = Enum.Font.GothamBold
creditsDisp.Parent = bg

local useBtn = Instance.new("TextButton")
useBtn.Name = "UseButton"
useBtn.Size = UDim2.new(0.45, -5, 0, 40)
useBtn.Position = UDim2.new(0.02, 0, 0.88, 0)
useBtn.BackgroundColor3 = Color3.fromRGB(30, 50, 30)
useBtn.Text = "USAR"
useBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
useBtn.TextScaled = true
useBtn.Font = Enum.Font.GothamBold
useBtn.BorderSizePixel = 0
useBtn.Parent = bg

local sellBtn = Instance.new("TextButton")
sellBtn.Name = "SellButton"
sellBtn.Size = UDim2.new(0.45, -5, 0, 40)
sellBtn.Position = UDim2.new(0.53, 0, 0.88, 0)
sellBtn.BackgroundColor3 = Color3.fromRGB(50, 30, 30)
sellBtn.Text = "VENDER"
sellBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
sellBtn.TextScaled = true
sellBtn.Font = Enum.Font.GothamBold
sellBtn.BorderSizePixel = 0
sellBtn.Parent = bg

useBtn.MouseButton1Click:Connect(function()
	local selected = list:FindFirstChild("Selected")
	if selected then
		RE:FindFirstChild("ItemUsed"):FireServer(selected.Name)
	end
end)

sellBtn.MouseButton1Click:Connect(function()
	local selected = list:FindFirstChild("Selected")
	if selected then
		RE:FindFirstChild("ShopItemSell"):FireServer(selected.Name)
		selected:Destroy()
	end
end)

local ev = Instance.new("BindableEvent")
ev.Name = "OnClientEvent"
ev.Parent = script
ev.Event:Connect(function(data) end)
