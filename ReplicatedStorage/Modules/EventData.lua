local EventData = {}

EventData.Events = {
	BreakerTrip = {
		Name = "Breaker saltó",
		Desc = "Un breaker saltó en una zona aleatoria. Sin luces ahí.",
		Chance = 0.25, Duration = 8, Type = "Electrical",
		CanKill = false, Warning = true,
	},
	CameraOut = {
		Name = "Cámaras caídas",
		Desc = "Las cámaras de seguridad dejaron de funcionar.",
		Chance = 0.2, Duration = 6, Type = "Technical",
		CanKill = false, Warning = true,
	},
	DoorJam = {
		Name = "Puerta atascada",
		Desc = "Una puerta se atascó. No se puede abrir/cerrar.",
		Chance = 0.15, Duration = 12, Type = "Mechanical",
		CanKill = true, Warning = false,
	},
	VentBurst = {
		Name = "Ventilación explotó",
		Desc = "Un conducto reventó. Los Brainrots pueden entrar más fácil.",
		Chance = 0.12, Duration = 15, Type = "Critical",
		CanKill = true, Warning = true,
	},
	FakeAlarm = {
		Name = "Falsa alarma",
		Desc = "Una alarma se activa. Es falsa. O no.",
		Chance = 0.2, Duration = 5, Type = "Audio",
		CanKill = false, Warning = false,
	},
	PowerSurge = {
		Name = "Sobrecarga",
		Desc = "Pico de energía. Drena 20% de golpe.",
		Chance = 0.15, Duration = 2, Type = "Electrical",
		CanKill = false, Warning = true,
	},
	Whisper = {
		Name = "Susurro",
		Desc = "Escuchas tu nombre en la oscuridad. No respondas.",
		Chance = 0.3, Duration = 2, Type = "Psychological",
		CanKill = false, Warning = false,
	},
	Glitch = {
		Name = "Glitch visual",
		Desc = "La realidad parpadea. Ves cosas que no están.",
		Chance = 0.2, Duration = 3, Type = "Visual",
		CanKill = false, Warning = false,
	},
	BrainrotSpawn = {
		Name = "Erupción",
		Desc = "Un Brainrot aparece de la nada en la sala.",
		Chance = 0.08, Duration = 0, Type = "Spawn",
		CanKill = true, Warning = true,
	},
	ExtractionPoint = {
		Name = "Punto de extracción",
		Desc = "El punto de extracción cambió de ubicación.",
		Chance = 0.1, Duration = 0, Type = "Map",
		CanKill = true, Warning = true,
	},
	Blackout = {
		Name = "Apagón total",
		Desc = "TODO se apaga. Oscuridad absoluta. 15 segundos.",
		Chance = 0.05, Duration = 15, Type = "Critical",
		CanKill = true, Warning = true,
	},
	Earthquake = {
		Name = "Temblor",
		Desc = "La instalación tiembla. Los objetos caen. El techo... cruje.",
		Chance = 0.08, Duration = 4, Type = "Physical",
		CanKill = true, Warning = true,
	},
}

EventData.Rare = {
	MassHunt = {
		Name = "CAZA GENERAL",
		Desc = "TODOS los Brainrots van tras los jugadores. 30 segundos de infierno.",
		Chance = 0.02, Duration = 30, Type = "Critical",
		CanKill = true, Warning = true,
	},
	Friendly = {
		Name = "Presencia amigable",
		Desc = "Por un momento, los Brainrots no te atacan. Te miran. Y luego...",
		Chance = 0.01, Duration = 10, Type = "Mystery",
		CanKill = true, Warning = false,
	},
	QueenAppear = {
		Name = "La Reina despierta",
		Desc = "Brainrot Queen aparece en el mapa. Todos los demás se vuelven LOCOS.",
		Chance = 0.03, Duration = 0, Type = "Boss",
		CanKill = true, Warning = true,
	},
}

function EventData.Roll(night)
	local roll = math.random()
	for name, data in pairs(EventData.Events) do
		local adjChance = data.Chance + (night * 0.005)
		if roll <= adjChance then return name, data end
	end

	roll = math.random()
	for name, data in pairs(EventData.Rare) do
		if roll <= data.Chance then return name, data end
	end

	return nil, nil
end

function EventData.GetEventData(name)
	return EventData.Events[name] or EventData.Rare[name]
end

return EventData
