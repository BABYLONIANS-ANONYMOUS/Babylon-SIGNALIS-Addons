ENT.Base = "lvs_base_wheeldrive"

ENT.PrintName = "SCP Cargo Truck"
ENT.Author = "Warden"
ENT.Information = ""
ENT.Category = "[LVS] SCP"

ENT.Spawnable			= true
ENT.AdminSpawnable		= false

ENT.SpawnNormalOffset = 60

ENT.MDL = "models/warden/scp_truck/scp_truck.mdl"

ENT.AITEAM = 1

ENT.MaxHealth = 2000

ENT.DSArmorIgnoreForce = 1000

ENT.MaxVelocity = 2150
ENT.MaxVelocityReverse = 150
ENT.EngineTorque = 150
ENT.EngineIdleRPM = 1000
ENT.EngineMaxRPM = 9000
ENT.TransGears = 6

ENT.SteerSpeed = 0.7
ENT.SteerReturnSpeed = 0.7

ENT.FastSteerActiveVelocity = 350
ENT.FastSteerAngleClamp = 5
ENT.PhysicsDampingSpeed = 1000
ENT.PhysicsInertia = Vector(6000,6000,1500)

ENT.DeleteOnExplode = true

ENT.HornSound = "lvs/vehicles/scp_truck/scp_truck_horn.wav"
ENT.HornSoundInterior = "lvs/vehicles/scp_truck/scp_truck_horn_inside.wav"
ENT.HornPos = Vector(-144.41,0,23.335)


ENT.EngineSounds = {
	{
		sound = "lvs/vehicles/scp_truck/scp_truck_engine_idle.wav",
		sound_int = "lvs/vehicles/scp_truck/scp_truck_engine_idle_inside.wav",
		Volume = 1,
		Pitch = 85,
		PitchMul = 25,
		SoundLevel = 75,
		SoundType = LVS.SOUNDTYPE_IDLE_ONLY,
	},
	{
		sound = "lvs/vehicles/scp_truck/scp_truck_humbling_idle.wav",
		sound_int = "lvs/vehicles/scp_truck/scp_truck_humbling_idle_inside.wav",
		Volume = 1,
		Pitch = 85,
		PitchMul = 25,
		SoundLevel = 75,
		SoundType = LVS.SOUNDTYPE_ALL,
	},
	{
		sound = "lvs/vehicles/scp_truck/scp_truck_fullthrottle.wav",
		sound_int = "lvs/vehicles/scp_truck/scp_truck_fullthrottle_inside.wav",
		Volume = 1,
		Pitch = 50,
		PitchMul = 100,
		SoundLevel = 75,
		SoundType = LVS.SOUNDTYPE_NONE,
		UseDoppler = true,
	},
}

ENT.Lights = {
	{
		Trigger = "main",
		SubMaterialID = 2,
		Sprites = {
			{ pos = Vector(-144.41,-61.702,23.335), colorR = 140, colorG = 211, colorB = 255, colorA = 150 },
			{ pos = Vector(-144.41,61.702,23.335), colorR = 140, colorG = 211, colorB = 255, colorA = 150 },
		},
		ProjectedTextures = {
			{ pos = Vector(-144.41,-61.702,23.335), ang = Angle(180,0,0), colorR = 140, colorG = 211, colorB = 255, shadows = true },
			{ pos = Vector(-144.41,61.702,23.335), ang = Angle(180,0,0), colorR = 140, colorG = 211, colorB = 255, shadows = true },
		},
	},
	{
		Trigger = "high",
		SubMaterialID = 16,
		Sprites = {
			{ pos = Vector(-150.879,-52.137,23.335), colorR = 140, colorG = 211, colorB = 255, colorA = 200 },
			{ pos = Vector(-150.879,52.137,23.335), colorR = 140, colorG = 211, colorB = 255, colorA = 200 },
		},
		ProjectedTextures = {
			{ pos = Vector(-150.879,-52.137,23.335), ang = Angle(180,0,0), colorR = 140, colorG = 211, colorB = 255, shadows = true },
			{ pos = Vector(-150.879,52.137,23.335), ang = Angle(180,0,0), colorR = 140, colorG = 211, colorB = 255, shadows = true },
		},
	},
	{
		Trigger = "brake",
		Sprites = {
			{ pos = Vector(161.531,-40.556,44.033), colorG = 0, colorB = 0, colorA = 150 },
			{ pos = Vector(161.531,-27.926,44.033), colorG = 0, colorB = 0, colorA = 150 },
			{ pos = Vector(161.531,40.556,44.033), colorG = 0, colorB = 0, colorA = 150 },
			{ pos = Vector(161.531,27.926,44.033), colorG = 0, colorB = 0, colorA = 150 },
		}
	},
	{
		Trigger = "turnright",
		SubMaterialID = 4,
		Sprites = {
			{ width = 40, height = 40, pos = Vector(-135.893,72.724,21.351), colorG = 100, colorB = 0, colorA = 150 },
			{ width = 40, height = 40, pos = Vector(153.028,72.724,21.351), colorG = 100, colorB = 0, colorA = 150 },
		},
	},
	{
		Trigger = "turnleft",
		SubMaterialID = 3,
		Sprites = {
			{ width = 40, height = 40, pos = Vector(-135.893,-72.724,21.351), colorG = 100, colorB = 0, colorA = 150 },
			{ width = 40, height = 40, pos = Vector(153.028,-72.724,21.351), colorG = 100, colorB = 0, colorA = 150 },
		},
	},
}
		
		
		
		
		
		