-- CameraUI.client.luau
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local gui = script.Parent

gui.Name = "BF_CameraUI"
gui.ResetOnSpawn = false
gui.Enabled = false

local frame = Instance.new("Frame")
frame.Name = "MainFrame"
frame.Size = UDim2.new(0.8, 0, 0.8, 0)
frame.Position = UDim2.new(0.1, 0, 0.1, 0)
frame.BackgroundColor3 = Color3.fromRGB(5, 5, 10)
frame.BorderSizePixel = 0
frame.Parent = gui

local view = Instance.new("ImageLabel")
view.Name = "CameraView"
view.Size = UDim2.new(0.9, 0, 0.85, 0)
view.Position = UDim2.new(0.05, 0, 0.05, 0)
view.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
view.Image = "rbxassetid://0"
view.ScaleType = Enum.ScaleType.Fit
view.Parent = frame

local staticOverlay = Instance.new("ImageLabel")
staticOverlay.Name = "StaticOverlay"
staticOverlay.Size = UDim2.new(1, 0, 1, 0)
staticOverlay.BackgroundTransparency = 1
staticOverlay.Image = "rbxassetid://0"
staticOverlay.ImageTransparency = 1
staticOverlay.ZIndex = 2
staticOverlay.Parent = view

local nameLabel = Instance.new("TextLabel")
nameLabel.Name = "CameraName"
nameLabel.Size = UDim2.new(0, 250, 0, 25)
nameLabel.Position = UDim2.new(0.05, 10, 0.05, 5)
nameLabel.BackgroundTransparency = 1
nameLabel.Text = "CÁMARA"
nameLabel.TextColor3 = Color3.fromRGB(200, 50, 200)
nameLabel.TextScaled = true
nameLabel.Font = Enum.Font.GothamBlack
nameLabel.TextXAlignment = Enum.TextXAlignment.Left
nameLabel.Parent = frame

local roomLabel = Instance.new("TextLabel")
roomLabel.Name = "RoomName"
roomLabel.Size = UDim2.new(0, 200, 0, 20)
roomLabel.Position = UDim2.new(0.05, 10, 0.05, 30)
roomLabel.BackgroundTransparency = 1
roomLabel.Text = ""
roomLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
roomLabel.TextScaled = true
roomLabel.Font = Enum.Font.GothamMedium
roomLabel.TextXAlignment = Enum.TextXAlignment.Left
roomLabel.Parent = frame

local liveDot = Instance.new("Frame")
liveDot.Name = "LiveDot"
liveDot.Size = UDim2.new(0, 8, 0, 8)
liveDot.Position = UDim2.new(0.9, -4, 0.88, 0)
liveDot.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
liveDot.BorderSizePixel = 0
liveDot.Parent = view

local liveLabel = Instance.new("TextLabel")
liveLabel.Size = UDim2.new(0, 40, 0, 15)
liveLabel.Position = UDim2.new(0.9, 8, 0.88, -3)
liveLabel.BackgroundTransparency = 1
liveLabel.Text = "LIVE"
liveLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
liveLabel.TextScaled = true
liveLabel.Font = Enum.Font.GothamBold
liveLabel.TextXAlignment = Enum.TextXAlignment.Left
liveLabel.Parent = view

local bottomBar = Instance.new("Frame")
bottomBar.Size = UDim2.new(1, 0, 0, 35)
bottomBar.Position = UDim2.new(0, 0, 1, -35)
bottomBar.BackgroundColor3 = Color3.fromRGB(5, 5, 10)
bottomBar.BackgroundTransparency = 0.3
bottomBar.BorderSizePixel = 0
bottomBar.Parent = frame

local controls = Instance.new("TextLabel")
controls.Size = UDim2.new(1, 0, 1, 0)
controls.BackgroundTransparency = 1
controls.Text = "Q: Cerrar | E: Siguiente | R: Visión Nocturna"
controls.TextColor3 = Color3.fromRGB(100, 100, 100)
controls.TextScaled = true
controls.Font = Enum.Font.GothamMedium
controls.TextXAlignment = Enum.TextXAlignment.Center
controls.Parent = bottomBar

local onEvent = Instance.new("BindableEvent")
onEvent.Name = "OnClientEvent"
onEvent.Parent = script
