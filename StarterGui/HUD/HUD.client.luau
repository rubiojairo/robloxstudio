-- HUD.client.luau
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local gui = script.Parent

gui.Name = "BF_HUD"
gui.ResetOnSpawn = false
gui.Enabled = false
gui.IgnoreGuiInset = true

local function Build()
	local topBar = Instance.new("Frame")
	topBar.Name = "TopBar"
	topBar.Size = UDim2.new(1, 0, 0, 35)
	topBar.BackgroundColor3 = Color3.fromRGB(5, 5, 10)
	topBar.BackgroundTransparency = 0.3
	topBar.BorderSizePixel = 0
	topBar.Parent = gui

	local nightLabel = Instance.new("TextLabel")
	nightLabel.Name = "NightLabel"
	nightLabel.Size = UDim2.new(0, 200, 1, 0)
	nightLabel.Position = UDim2.new(0, 10, 0, 0)
	nightLabel.BackgroundTransparency = 1
	nightLabel.Text = "NOCHE 1"
	nightLabel.TextColor3 = Color3.fromRGB(200, 0, 200)
	nightLabel.TextScaled = true
	nightLabel.Font = Enum.Font.GothamBlack
	nightLabel.TextXAlignment = Enum.TextXAlignment.Left
	nightLabel.Parent = topBar

	local timerLabel = Instance.new("TextLabel")
	timerLabel.Name = "TimerLabel"
	timerLabel.Size = UDim2.new(0, 150, 1, 0)
	timerLabel.Position = UDim2.new(0.35, 0, 0, 0)
	timerLabel.BackgroundTransparency = 1
	timerLabel.Text = "5:00"
	timerLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
	timerLabel.TextScaled = true
	timerLabel.Font = Enum.Font.GothamBold
	timerLabel.TextXAlignment = Enum.TextXAlignment.Center
	timerLabel.Parent = topBar

	local creditsLabel = Instance.new("TextLabel")
	creditsLabel.Name = "CreditsLabel"
	creditsLabel.Size = UDim2.new(0, 100, 1, 0)
	creditsLabel.Position = UDim2.new(0.5, 0, 0, 0)
	creditsLabel.BackgroundTransparency = 1
	creditsLabel.Text = "$0"
	creditsLabel.TextColor3 = Color3.fromRGB(255, 200, 50)
	creditsLabel.TextScaled = true
	creditsLabel.Font = Enum.Font.GothamBold
	creditsLabel.TextXAlignment = Enum.TextXAlignment.Center
	creditsLabel.Parent = topBar

	local phaseLabel = Instance.new("TextLabel")
	phaseLabel.Name = "PhaseLabel"
	phaseLabel.Size = UDim2.new(0, 150, 1, 0)
	phaseLabel.Position = UDim2.new(0.65, 0, 0, 0)
	phaseLabel.BackgroundTransparency = 1
	phaseLabel.Text = "PREPARACIÓN"
	phaseLabel.TextColor3 = Color3.fromRGB(255, 200, 0)
	phaseLabel.TextScaled = true
	phaseLabel.Font = Enum.Font.GothamBold
	phaseLabel.TextXAlignment = Enum.TextXAlignment.Center
	phaseLabel.Parent = topBar

	local energyFrame = Instance.new("Frame")
	energyFrame.Name = "EnergyFrame"
	energyFrame.Size = UDim2.new(0, 120, 0, 18)
	energyFrame.Position = UDim2.new(1, -130, 0, 8)
	energyFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
	energyFrame.BorderSizePixel = 0
	energyFrame.Parent = topBar

	local energyFill = Instance.new("Frame")
	energyFill.Name = "EnergyFill"
	energyFill.Size = UDim2.new(1, 0, 1, 0)
	energyFill.BackgroundColor3 = Color3.fromRGB(0, 200, 255)
	energyFill.BorderSizePixel = 0
	energyFill.Parent = energyFrame

	local energyText = Instance.new("TextLabel")
	energyText.Name = "EnergyText"
	energyText.Size = UDim2.new(1, 0, 1, 0)
	energyText.BackgroundTransparency = 1
	energyText.Text = "100%"
	energyText.TextColor3 = Color3.fromRGB(255, 255, 255)
	energyText.TextScaled = true
	energyText.Font = Enum.Font.GothamBold
	energyText.Parent = energyFrame

	-- Notification
	local notifFrame = Instance.new("Frame")
	notifFrame.Name = "NotificationFrame"
	notifFrame.Size = UDim2.new(0, 400, 0, 40)
	notifFrame.Position = UDim2.new(0.5, -200, 0, 40)
	notifFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
	notifFrame.BackgroundTransparency = 0.5
	notifFrame.BorderSizePixel = 0
	notifFrame.Visible = false
	notifFrame.Parent = gui

	local notifText = Instance.new("TextLabel")
	notifText.Name = "NotificationText"
	notifText.Size = UDim2.new(1, -20, 1, 0)
	notifText.Position = UDim2.new(0, 10, 0, 0)
	notifText.BackgroundTransparency = 1
	notifText.Text = ""
	notifText.TextColor3 = Color3.fromRGB(255, 255, 255)
	notifText.TextScaled = true
	notifText.Font = Enum.Font.GothamMedium
	notifText.Parent = notifFrame

	-- Warning overlay
	local warnFrame = Instance.new("Frame")
	warnFrame.Name = "WarningFrame"
	warnFrame.Size = UDim2.new(1, 0, 1, 0)
	warnFrame.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
	warnFrame.BackgroundTransparency = 1
	warnFrame.BorderSizePixel = 0
	warnFrame.Visible = false
	warnFrame.ZIndex = 10
	warnFrame.Parent = gui

	local warnText = Instance.new("TextLabel")
	warnText.Name = "WarningText"
	warnText.Size = UDim2.new(1, 0, 0, 80)
	warnText.Position = UDim2.new(0, 0, 0.4, -40)
	warnText.BackgroundTransparency = 1
	warnText.TextColor3 = Color3.fromRGB(255, 255, 255)
	warnText.TextScaled = true
	warnText.Font = Enum.Font.GothamBlack
	warnText.TextStrokeTransparency = 0
	warnText.Parent = warnFrame

	-- Subtitle
	local subtitle = Instance.new("TextLabel")
	subtitle.Name = "SubtitleLabel"
	subtitle.Size = UDim2.new(1, 0, 0, 50)
	subtitle.Position = UDim2.new(0, 0, 0.8, 0)
	subtitle.BackgroundTransparency = 1
	subtitle.TextColor3 = Color3.fromRGB(255, 255, 255)
	subtitle.TextStrokeTransparency = 0.5
	subtitle.TextScaled = true
	subtitle.Font = Enum.Font.GothamMedium
	subtitle.TextTransparency = 1
	subtitle.Parent = gui

	-- Power outage overlay
	local powerOut = Instance.new("Frame")
	powerOut.Name = "PowerOutOverlay"
	powerOut.Size = UDim2.new(1, 0, 1, 0)
	powerOut.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	powerOut.BackgroundTransparency = 0.8
	powerOut.BorderSizePixel = 0
	powerOut.Visible = false
	powerOut.ZIndex = 20
	powerOut.Parent = gui

	local blackText = Instance.new("TextLabel")
	blackText.Size = UDim2.new(0, 200, 0, 30)
	blackText.Position = UDim2.new(0.5, -100, 0.5, -15)
	blackText.BackgroundTransparency = 1
	blackText.Text = "APAGÓN"
	blackText.TextColor3 = Color3.fromRGB(255, 0, 0)
	blackText.TextScaled = true
	blackText.Font = Enum.Font.GothamBlack
	blackText.ZIndex = 21
	blackText.Parent = powerOut

	-- Brainrot indicator
	local brainrotFrame = Instance.new("Frame")
	brainrotFrame.Name = "BrainrotFrame"
	brainrotFrame.Size = UDim2.new(0, 200, 0, 100)
	brainrotFrame.Position = UDim2.new(0.02, 0, 0.35, 0)
	brainrotFrame.BackgroundTransparency = 1
	brainrotFrame.BorderSizePixel = 0
	brainrotFrame.Parent = gui

	-- Task list
	local taskFrame = Instance.new("Frame")
	taskFrame.Name = "TaskFrame"
	taskFrame.Size = UDim2.new(0, 220, 0, 150)
	taskFrame.Position = UDim2.new(0.02, 0, 0.55, 0)
	taskFrame.BackgroundColor3 = Color3.fromRGB(5, 5, 10)
	taskFrame.BackgroundTransparency = 0.4
	taskFrame.BorderSizePixel = 0
	taskFrame.Parent = gui

	local taskTitle = Instance.new("TextLabel")
	taskTitle.Size = UDim2.new(1, -10, 0, 20)
	taskTitle.Position = UDim2.new(0, 5, 0, 5)
	taskTitle.BackgroundTransparency = 1
	taskTitle.Text = "TAREAS"
	taskTitle.TextColor3 = Color3.fromRGB(200, 200, 50)
	taskTitle.TextScaled = true
	taskTitle.Font = Enum.Font.GothamBold
	taskTitle.Parent = taskFrame

	-- Controls hint
	local controls = Instance.new("TextLabel")
	controls.Size = UDim2.new(1, 0, 0, 25)
	controls.Position = UDim2.new(0, 0, 0.95, 0)
	controls.BackgroundTransparency = 0.5
	controls.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	controls.Text = "Q: Cámaras | F: Interactuar | TAB: Inventario | CTRL: Extracción"
	controls.TextColor3 = Color3.fromRGB(100, 100, 100)
	controls.TextScaled = true
	controls.Font = Enum.Font.GothamMedium
	controls.TextXAlignment = Enum.TextXAlignment.Center
	controls.Parent = gui
end

Build()

-- Bindable events for communication with MainController
local notifEvent = Instance.new("BindableEvent")
notifEvent.Name = "OnNotification"
notifEvent.Parent = script
notifEvent.Event:Connect(function(data)
	local frame = gui:FindFirstChild("NotificationFrame")
	local text = frame and frame:FindFirstChild("NotificationText")
	if not frame or not text then return end

	text.Text = data.Text or ""
	local color = data.Type == "Danger" and Color3.fromRGB(255, 50, 50)
		or data.Type == "Warning" and Color3.fromRGB(255, 200, 50)
		or data.Type == "Success" and Color3.fromRGB(50, 255, 50)
		or Color3.fromRGB(255, 255, 255)
	text.TextColor3 = color

	frame.Visible = true
	frame.BackgroundTransparency = 0.3

	task.delay(data.Duration or 3, function()
		local t = TweenService:Create(frame, TweenInfo.new(0.3), { BackgroundTransparency = 1 })
		t:Play()
		task.delay(0.3, function() frame.Visible = false end)
	end)
end)

local warnEvent = Instance.new("BindableEvent")
warnEvent.Name = "OnWarning"
warnEvent.Parent = script
warnEvent.Event:Connect(function(data)
	local frame = gui:FindFirstChild("WarningFrame")
	local text = frame and frame:FindFirstChild("WarningText")
	if not frame or not text then return end

	text.Text = data.Text or ""
	frame.BackgroundTransparency = 0.7
	frame.Visible = true

	TweenService:Create(frame, TweenInfo.new(data.Duration or 3), { BackgroundTransparency = 1 }):Play()
	task.delay((data.Duration or 3) + 0.5, function() frame.Visible = false end)
end)

local subEvent = Instance.new("BindableEvent")
subEvent.Name = "OnSubtitle"
subEvent.Parent = script
subEvent.Event:Connect(function(data)
	local label = gui:FindFirstChild("SubtitleLabel")
	if not label then return end
	label.Text = data.Text or ""
	label.TextTransparency = 0
	task.delay((data.Duration or 3) - 0.5, function()
		TweenService:Create(label, TweenInfo.new(0.5), { TextTransparency = 1 }):Play()
	end)
end)

local powerOutEvent = Instance.new("BindableEvent")
powerOutEvent.Name = "OnPowerOut"
powerOutEvent.Parent = script
powerOutEvent.Event:Connect(function(data)
	local overlay = gui:FindFirstChild("PowerOutOverlay")
	if overlay then overlay.Visible = true end
	-- Apagar HUD también
	local topBar = gui:FindFirstChild("TopBar")
	if topBar then topBar.Visible = false end
end)

local powerRestoreEvent = Instance.new("BindableEvent")
powerRestoreEvent.Name = "OnPowerRestore"
powerRestoreEvent.Parent = script
powerRestoreEvent.Event:Connect(function()
	local overlay = gui:FindFirstChild("PowerOutOverlay")
	if overlay then overlay.Visible = false end
	local topBar = gui:FindFirstChild("TopBar")
	if topBar then topBar.Visible = true end
end)

local updateEvent = Instance.new("BindableEvent")
updateEvent.Name = "OnUpdate"
updateEvent.Parent = script
updateEvent.Event:Connect(function(data)
	if not data then return end

	local timer = gui:FindFirstChild("TimerLabel")
	if timer and data.TimeRemaining then
		local mins = math.floor(data.TimeRemaining / 60)
		local secs = data.TimeRemaining % 60
		timer.Text = string.format("%d:%02d", mins, secs)
	end

	local phase = gui:FindFirstChild("PhaseLabel")
	if phase and data.Phase then
		phase.Text = data.Phase == "Prep" and "PREPARACIÓN" or data.Phase == "Active" and "ACTIVO" or "EXTRACCIÓN"
		phase.TextColor3 = data.Phase == "Prep" and Color3.fromRGB(255, 200, 0)
			or data.Phase == "Active" and Color3.fromRGB(0, 255, 100)
			or Color3.fromRGB(255, 50, 50)
	end

	if data.Energy then
		local ef = gui:FindFirstChild("EnergyFrame")
		local fill = ef and ef:FindFirstChild("EnergyFill")
		local text = ef and ef:FindFirstChild("EnergyText")
		if fill then
			fill.Size = UDim2.new(data.Energy / 100, 0, 1, 0)
			fill.BackgroundColor3 = data.Energy > 50 and Color3.fromRGB(0, 200, 255)
				or data.Energy > 25 and Color3.fromRGB(255, 200, 0)
				or Color3.fromRGB(255, 50, 50)
		end
		if text then text.Text = math.floor(data.Energy) .. "%" end
	end
end)

local brainrotEvent = Instance.new("BindableEvent")
brainrotEvent.Name = "OnBrainrotMove"
brainrotEvent.Parent = script
brainrotEvent.Event:Connect(function(data)
	local frame = gui:FindFirstChild("BrainrotFrame")
	if not frame then return end
	local label = frame:FindFirstChild(data.Brainrot)
	if not label then
		label = Instance.new("TextLabel")
		label.Name = data.Brainrot
		label.Size = UDim2.new(1, 0, 0, 16)
		label.Position = UDim2.new(0, 0, 0, #frame:GetChildren() * 16)
		label.BackgroundTransparency = 1
		label.TextColor3 = Color3.fromRGB(255, 100, 100)
		label.TextScaled = true
		label.Font = Enum.Font.GothamMedium
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.Parent = frame
	end
	label.Text = data.Brainrot .. " -> " .. data.To
end)

local tensionEvent = Instance.new("BindableEvent")
tensionEvent.Name = "OnTension"
tensionEvent.Parent = script
tensionEvent.Event:Connect(function(value) end)

local creditsEvent = Instance.new("BindableEvent")
creditsEvent.Name = "OnCredits"
creditsEvent.Parent = script
creditsEvent.Event:Connect(function(amount)
	local label = gui:FindFirstChild("CreditsLabel")
	if label then label.Text = "$" .. tostring(amount) end
end)
