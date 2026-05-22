local AudioData = {}

AudioData.Ambient = {
	FacilityHum = { Id = "rbxassetid://0", Vol = 0.3, Loop = true },
	VentNoise = { Id = "rbxassetid://0", Vol = 0.2, Loop = true },
	DistantAlarm = { Id = "rbxassetid://0", Vol = 0.15, Loop = true },
	DarkAmbient = { Id = "rbxassetid://0", Vol = 0.4, Loop = true },
}

AudioData.Tension = {
	Calm = { Id = "rbxassetid://0", Vol = 0.0 },
	Uneasy = { Id = "rbxassetid://0", Vol = 0.15 },
	Tense = { Id = "rbxassetid://0", Vol = 0.3 },
	Danger = { Id = "rbxassetid://0", Vol = 0.5 },
	Critical = { Id = "rbxassetid://0", Vol = 0.7 },
}

AudioData.SFX = {
	Click = { Id = "rbxassetid://0", Vol = 0.4 },
	DoorOpen = { Id = "rbxassetid://0", Vol = 0.6 },
	DoorClose = { Id = "rbxassetid://0", Vol = 0.6 },
	DoorBump = { Id = "rbxassetid://0", Vol = 0.8 },
	CameraUp = { Id = "rbxassetid://0", Vol = 0.3 },
	CameraDown = { Id = "rbxassetid://0", Vol = 0.3 },
	Static = { Id = "rbxassetid://0", Vol = 0.5 },
	VentRattle = { Id = "rbxassetid://0", Vol = 0.5 },
	VentBurst = { Id = "rbxassetid://0", Vol = 0.8 },
	Footstep = { Id = "rbxassetid://0", Vol = 0.2 },
	FootstepMetal = { Id = "rbxassetid://0", Vol = 0.3 },
	PowerOut = { Id = "rbxassetid://0", Vol = 0.9 },
	PowerOn = { Id = "rbxassetid://0", Vol = 0.5 },
	Breathing = { Id = "rbxassetid://0", Vol = 0.3 },
	Heartbeat = { Id = "rbxassetid://0", Vol = 0.4 },
	Jumpscare = { Id = "rbxassetid://0", Vol = 1.0 },
	Glitch = { Id = "rbxassetid://0", Vol = 0.6 },
	Whisper = { Id = "rbxassetid://0", Vol = 0.2 },
	Alarm = { Id = "rbxassetid://0", Vol = 0.7 },
	Generator = { Id = "rbxassetid://0", Vol = 0.4 },
	Extraction = { Id = "rbxassetid://0", Vol = 0.6 },
	ItemPickup = { Id = "rbxassetid://0", Vol = 0.4 },
	TaskComplete = { Id = "rbxassetid://0", Vol = 0.5 },
	TaskFail = { Id = "rbxassetid://0", Vol = 0.5 },
}


AudioData.Brainrot = {
	Sigma = {
		Move = { Id = "rbxassetid://0", Vol = 0.2 },
		Detect = { Id = "rbxassetid://0", Vol = 0.5 },
		Stare = { Id = "rbxassetid://0", Vol = 0.6 },
		Jumpscare = { Id = "rbxassetid://0", Vol = 1.0 },
	},
	Skibidi = {
		Move = { Id = "rbxassetid://0", Vol = 0.3 },
		Screech = { Id = "rbxassetid://0", Vol = 0.7 },
		VentRattle = { Id = "rbxassetid://0", Vol = 0.4 },
		Jumpscare = { Id = "rbxassetid://0", Vol = 1.0 },
	},
	Italian = {
		Move = { Id = "rbxassetid://0", Vol = 0.2 },
		Mimic = { Id = "rbxassetid://0", Vol = 0.5 },
		Laugh = { Id = "rbxassetid://0", Vol = 0.6 },
		Jumpscare = { Id = "rbxassetid://0", Vol = 1.0 },
	},
	NpcLive = {
		Appear = { Id = "rbxassetid://0", Vol = 0.3 },
		Breathe = { Id = "rbxassetid://0", Vol = 0.4 },
		Static = { Id = "rbxassetid://0", Vol = 0.5 },
		Jumpscare = { Id = "rbxassetid://0", Vol = 1.0 },
	},
	Queen = {
		Move = { Id = "rbxassetid://0", Vol = 0.4 },
		Roar = { Id = "rbxassetid://0", Vol = 0.8 },
		Heartbeat = { Id = "rbxassetid://0", Vol = 0.6 },
		Jumpscare = { Id = "rbxassetid://0", Vol = 1.0 },
	},
	Gooner = {
		Move = { Id = "rbxassetid://0", Vol = 0.1 },
		Breathe = { Id = "rbxassetid://0", Vol = 0.3 },
		Whisper = { Id = "rbxassetid://0", Vol = 0.2 },
		Jumpscare = { Id = "rbxassetid://0", Vol = 0.8 },
	},
}

function AudioData.GetSFX(name) return AudioData.SFX[name] end
function AudioData.GetAmbient(name) return AudioData.Ambient[name] end
function AudioData.GetTension(name) return AudioData.Tension[name] end
function AudioData.GetBrainrotAudio(name, key)
	local b = AudioData.Brainrot[name]
	return b and b[key]
end

return AudioData
