-- BRAINROT FACILITY - Remote Events & Functions
-- Coloca este script en ReplicatedStorage y ejecútalo una vez

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local EventFolder = ReplicatedStorage:FindFirstChild("BF_RemoteEvents")
if not EventFolder then
	EventFolder = Instance.new("Folder")
	EventFolder.Name = "BF_RemoteEvents"
	EventFolder.Parent = ReplicatedStorage
end

local FuncFolder = ReplicatedStorage:FindFirstChild("BF_RemoteFunctions")
if not FuncFolder then
	FuncFolder = Instance.new("Folder")
	FuncFolder.Name = "BF_RemoteFunctions"
	FuncFolder.Parent = ReplicatedStorage
end

local Events = {
	-- Game flow
	"StartGame", "EndGame", "GameOver", "ExtractionComplete",
	"ReturnToLobby", "PlayerReady", "PlayerJoined", "PlayerLeft",

	-- Night
	"NightStart", "NightEnd", "NightUpdate", "TimeRemaining",
	"PrepPhase", "PrepPhaseEnd",

	-- Camera
	"OpenCamera", "CloseCamera", "SwitchCamera", "CameraFeed",
	"CameraStatic", "CameraGlitch",

	-- Energy
	"EnergyUpdate", "EnergyLow", "PowerOut", "PowerRestore",

	-- Doors
	"DoorToggle", "DoorState", "DoorJam", "DoorUnjam",

	-- Vents
	"VentState", "VentNoise", "VentBreach", "VentRattle",

	-- Tasks
	"TaskAssigned", "TaskProgress", "TaskComplete", "TaskFailed",
	"TaskListUpdate", "CoopTaskSync",

	-- Loot
	"LootSpawn", "LootPickup", "LootDrop", "InventoryUpdate",
	"ItemUsed",

	-- Inventory
	"OpenInventory", "CloseInventory", "ItemSelected",

	-- Brainrot
	"BrainrotMove", "BrainrotState", "BrainrotProximity",
	"BrainrotAttack", "BrainrotJumpscare", "BrainrotDeath",
	"BrainrotSpawned", "BrainrotBuff",

	-- Events
	"RandomEvent", "EventWarning", "EventEnd",

	-- Extraction
	"ExtractionStart", "ExtractionProgress", "ExtractionCalled",

	-- Audio
	"PlaySound", "StopSound", "SetAudioLayer", "PlayVoice",
	"PlayTension", "PlayBrainrotSound",

	-- Player
	"PlayerHurt", "PlayerHeal", "PlayerStun", "PlayerDeath",
	"PlayerRespawn", "PlayerNoise", "PlayerRoomChanged",

	-- UI
	"ShowHUD", "ShowNotification", "ShowSubtitle", "ShowWarning",
	"FlashScreen", "TensionUpdate",

	-- Coop
	"CoopAction", "CoopSync", "PlayerTaskStarted", "PlayerTaskCompleted",

	-- Progression
	"SaveData", "LoadData", "DataLoaded", "CreditsUpdate",
	"ShopItemBuy", "ShopItemSell",
}

local Functions = {
	"GetGameState", "GetNightConfig", "GetTasks", "GetInventory",
	"GetBrainrotStatus", "GetPlayerData", "GetShopItems",
	"InteractObject", "GetExtractionStatus",
}

for _, name in ipairs(Events) do
	local ev = Instance.new("RemoteEvent")
	ev.Name = name
	ev.Parent = EventFolder
end

for _, name in ipairs(Functions) do
	local fn = Instance.new("RemoteFunction")
	fn.Name = name
	fn.Parent = FuncFolder
end

print("[BF] " .. #Events .. " RemoteEvents y " .. #Functions .. " RemoteFunctions creados.")
