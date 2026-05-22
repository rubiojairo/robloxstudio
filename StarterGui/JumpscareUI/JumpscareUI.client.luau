-- JumpscareUI.client.luau
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local player = Players.LocalPlayer
local gui = script.Parent

gui.Name = "BF_JumpscareUI"
gui.ResetOnSpawn = false
gui.Enabled = false
gui.IgnoreGuiInset = true

local img = Instance.new("ImageLabel")
img.Name = "JumpscareImage"
img.Size = UDim2.new(1.2, 0, 1.2, 0)
img.Position = UDim2.new(-0.1, 0, -0.1, 0)
img.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
img.Image = "rbxassetid://0"
img.ImageTransparency = 1
img.ScaleType = Enum.ScaleType.Fit
img.ZIndex = 100
img.Parent = gui

local flash = Instance.new("Frame")
flash.Name = "FlashFrame"
flash.Size = UDim2.new(1, 0, 1, 0)
flash.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
flash.BackgroundTransparency = 1
flash.BorderSizePixel = 0
flash.ZIndex = 99
flash.Parent = gui

local ev = Instance.new("BindableEvent")
ev.Name = "OnClientEvent"
ev.Parent = script
ev.Event:Connect(function(data)
	if not data then return end
	gui.Enabled = true

	flash.BackgroundTransparency = 0
	TweenService:Create(flash, TweenInfo.new(0.1), { BackgroundTransparency = 1 }):Play()

	if data.Image and data.Image ~= "rbxassetid://0" then img.Image = data.Image end
	img.ImageTransparency = 0

	if data.ScreenShake ~= false then
		local cam = Workspace.CurrentCamera
		if cam then
			local orig = cam.CFrame
			task.spawn(function()
				local t = 0
				local dur = data.Duration or 1.5
				local int = data.Intensity or 5
				while t < dur do
					cam.CFrame = orig * CFrame.new((math.random() - 0.5) * int * 0.5, (math.random() - 0.5) * int * 0.5, 0)
					t += 0.05
					task.wait(0.05)
				end
				cam.CFrame = orig
			end)
		end
	end

	task.delay(data.Duration or 1.5, function()
		TweenService:Create(img, TweenInfo.new(0.3), { ImageTransparency = 1 }):Play()
		task.delay(0.3, function() gui.Enabled = false end)
	end)
end)
