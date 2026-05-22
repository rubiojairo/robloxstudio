--[[
	BRAINROT FACILITY - LootManager.server.luau
	Gestión de loot, inventario, objetos y venta.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local function GetRE()
	local f = ReplicatedStorage:FindFirstChild("BF_RemoteEvents")
	if not f then
		f = Instance.new("Folder")
		f.Name = "BF_RemoteEvents"
		f.Parent = ReplicatedStorage
	end
	return f
end

local function GetRF()
	local f = ReplicatedStorage:FindFirstChild("BF_RemoteFunctions")
	if not f then
		f = Instance.new("Folder")
		f.Name = "BF_RemoteFunctions"
		f.Parent = ReplicatedStorage
	end
	return f
end

local function FireClient(name, plr, data)
	local folder = GetRE()
	local ev = folder:FindFirstChild(name)
	if ev and plr then ev:FireClient(plr, data) end
end

local Modules = ReplicatedStorage:FindFirstChild("Modules")

local LootData = require(Modules:FindFirstChild("LootData"))
local MapData = require(Modules:FindFirstChild("MapData"))

local LootManager = {}

function LootManager:Init()
	self:SetupShop()
	print("[BF] LootManager listo")
end

function LootManager:SetupShop()
	local funcFolder = GetRF()
	local shopFunc = funcFolder:FindFirstChild("GetShopItems")
	if shopFunc then
		shopFunc.OnServerInvoke = function(plr)
			return self:GetShopItems()
		end
	end

	local evFolder = GetRE()
	local buyEv = evFolder:FindFirstChild("ShopItemBuy")
	if buyEv then
		buyEv.OnServerEvent:Connect(function(plr, itemName)
			self:BuyItem(plr, itemName)
		end)
	end

	local sellEv = evFolder:FindFirstChild("ShopItemSell")
	if sellEv then
		sellEv.OnServerEvent:Connect(function(plr, itemName)
			self:SellItem(plr, itemName)
		end)
	end
end

function LootManager:GetShopItems()
	return {
		{ Name = "Battery", Price = 50, Stock = 5 },
		{ Name = "MedicalKit", Price = 150, Stock = 2 },
		{ Name = "Flashlight", Price = 30, Stock = 3 },
		{ Name = "Keycard", Price = 100, Stock = 2 },
		{ Name = "EMP", Price = 500, Stock = 1 },
		{ Name = "NightVision", Price = 750, Stock = 1 },
	}
end

function LootManager:BuyItem(plr, itemName)
	local gameManager = require(script.Parent:FindFirstChild("GameManager"))
	local pData = gameManager.State.Players[plr.Name]
	if not pData then return end

	local shop = self:GetShopItems()
	local found = nil
	for _, item in ipairs(shop) do
		if item.Name == itemName then
			found = item
			break
		end
	end

	if not found then
		self:Notify(plr, "Artículo no disponible", "Warning")
		return
	end

	if pData.Stats.Credits < found.Price then
		self:Notify(plr, "Créditos insuficientes! Necesitas $" .. found.Price, "Warning")
		return
	end

	if #pData.Inventory >= LootData.InventorySlots then
		self:Notify(plr, "Inventario lleno!", "Warning")
		return
	end

	pData.Stats.Credits -= found.Price
	table.insert(pData.Inventory, itemName)

	FireClient("CreditsUpdate", plr, pData.Stats.Credits)
	FireClient("InventoryUpdate", plr, pData.Inventory)
	self:Notify(plr, "Compraste " .. itemName, "Success")
end

function LootManager:SellItem(plr, itemName)
	local gameManager = require(script.Parent:FindFirstChild("GameManager"))
	local pData = gameManager.State.Players[plr.Name]
	if not pData then return end

	for i, name in ipairs(pData.Inventory) do
		if name == itemName then
			local item = LootData.GetItem(name)
			if not item then break end

			table.remove(pData.Inventory, i)
			local price = math.floor(item.Value * 0.6)
			pData.Stats.Credits += price

			FireClient("CreditsUpdate", plr, pData.Stats.Credits)
			FireClient("InventoryUpdate", plr, pData.Inventory)
			self:Notify(plr, "Vendiste " .. itemName .. " por $" .. price, "Success")
			return
		end
	end

	self:Notify(plr, "No tienes ese artículo", "Warning")
end

function LootManager:SpawnLootInRoom(roomName, night)
	local itemName = LootData.RollItem(roomName, night)
	local item = LootData.GetItem(itemName)
	if not item then return nil end

	return {
		Id = "loot_" .. tick() .. "_" .. math.random(1000, 9999),
		Name = itemName,
		Room = roomName,
		Collected = false,
		ItemData = item,
	}
end

function LootManager:Notify(plr, text, msgType)
	FireClient("ShowNotification", plr, {
		Text = text,
		Type = msgType or "Info",
	})
end

return LootManager
