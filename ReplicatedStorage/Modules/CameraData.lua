local CameraData = {}

CameraData.Cameras = {
	MainHall = { Name = "Pasillo Principal", Room = "Hallway_Main", Static = 0.05, NV = true },
	LeftCorridor = { Name = "Corredor Izquierdo", Room = "Hallway_A", Static = 0.1, NV = true },
	RightCorridor = { Name = "Corredor Derecho", Room = "Hallway_B", Static = 0.1, NV = true },
	Security = { Name = "Seguridad", Room = "SecurityRoom", Static = 0.0, NV = false },
	Server = { Name = "Servidores", Room = "ServerRoom", Static = 0.15, NV = true },
	Generator = { Name = "Generador", Room = "GeneratorRoom", Static = 0.1, NV = false },
	Lab = { Name = "Laboratorio", Room = "Laboratory", Static = 0.2, NV = true },
	Storage = { Name = "Almacén", Room = "Storage", Static = 0.25, NV = true },
	Vents = { Name = "Ventilación", Room = "Vents", Static = 0.3, NV = true },
	Basement = { Name = "Sótano", Room = "Basement", Static = 0.35, NV = true },
	Containment = { Name = "Contención", Room = "Containment", Static = 0.4, NV = true },
	DataCenter = { Name = "Datacenter", Room = "DataCenter", Static = 0.1, NV = false },
}

CameraData.Order = {"MainHall", "LeftCorridor", "RightCorridor", "Security", "Server", "Generator", "Lab", "Storage", "Vents", "Basement", "Containment", "DataCenter"}

function CameraData.Get(name) return CameraData.Cameras[name] end

function CameraData.Next(current)
	local found = false
	for _, name in ipairs(CameraData.Order) do
		if found then return name end
		if name == current then found = true end
	end
	return CameraData.Order[1]
end

function CameraData.Prev(current)
	local prev = CameraData.Order[#CameraData.Order]
	for _, name in ipairs(CameraData.Order) do
		if name == current then return prev end
		prev = name
	end
	return prev
end

function CameraData.IsValid(name)
	return CameraData.Cameras[name] ~= nil
end

return CameraData
