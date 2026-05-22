-- AudioController.client.luau
local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")
local player = Players.LocalPlayer

local AudioController = {}

function AudioController:Init()
	self.Sounds = {}
	self.Folder = Instance.new("Folder")
	self.Folder.Name = "BF_Audio"
	self.Folder.Parent = player:WaitForChild("PlayerScripts")

	self.SoundGroup = Instance.new("SoundGroup")
	self.SoundGroup.Name = "BF_SoundGroup"
	self.SoundGroup.Parent = SoundService

	if _G.BF then _G.BF:Register("AudioController", self) end
end

function AudioController:Play(data)
	if not data then return end
	local sound = self:Get(data.Sound or data.SoundId)
	if sound then sound:Stop(); sound:Destroy() end

	sound = Instance.new("Sound")
	sound.SoundId = data.SoundId or "rbxassetid://0"
	sound.Volume = data.Volume or 0.5
	sound.Name = data.Sound or "SFX"
	sound.SoundGroup = self.SoundGroup
	sound.Parent = self.Folder

	if data.Looped then sound.Looped = true end
	sound:Play()

	table.insert(self.Sounds, sound)
	sound.Ended:Connect(function() self:Remove(sound) end)

	if data.Duration then
		task.delay(data.Duration, function()
			if sound and sound.Playing then sound:Stop(); self:Remove(sound) end
		end)
	end

	return sound
end

function AudioController:PlayBrainrot(data)
	if not data then return end
	self:Play({
		Sound = data.Brainrot .. "_" .. data.SoundKey,
		SoundId = data.SoundId,
		Volume = data.Volume or 0.4,
		Duration = 3,
	})
end

function AudioController:Stop(name)
	for i, s in ipairs(self.Sounds) do
		if s.Name == name then
			s:Stop(); s:Destroy()
			table.remove(self.Sounds, i)
			break
		end
	end
end

function AudioController:StopAll()
	for _, s in ipairs(self.Sounds) do
		s:Stop(); s:Destroy()
	end
	self.Sounds = {}
end

function AudioController:Get(name)
	for _, s in ipairs(self.Sounds) do
		if s.Name == name then return s end
	end
end

function AudioController:Add(name, sound)
	table.insert(self.Sounds, sound)
end

function AudioController:Remove(sound)
	for i, s in ipairs(self.Sounds) do
		if s == sound then
			table.remove(self.Sounds, i)
			s:Destroy()
			break
		end
	end
end

AudioController:Init()
return AudioController
