
		--[[
			DESTRUCTION TYPES
			- 0 = Normal gib
			- 1 = Turret goes boom
			- 2 = Jet fire only
			- 3 = Jet fire and boom
			- 4 = Jet fire and boom and turret goes boom
			- 5 = Short jet fire and boom and turret goes boom
			- 6 = Turret and tank go boom
		]]

local Type
function table.FullCopy(tab)
	if (!tab) then return nil end
	
	local res = {}
	for k,v in pairs(tab) do
		Type = type(v)
		
		if Type == "table" then
			res[k] = table.FullCopy(v)
		elseif Type == "Vector" then
			res[k] = Vector(v.x,v.y,v.z)
		elseif Type == "Angle" then
			res[k] = Angle(v.p,v.y,v.r)
		else
			res[k] = v
		end
	end
	
	return res
end


list.Set("simfphys_lights","t55a",{
	L_HeadLampPos = Vector(48.64,-11.44,57.44),
	R_HeadLampPos = Vector(48.88,-19.8,58.64),
	L_HeadLampAng = Angle(15,0,0),
	R_HeadLampAng = Angle(15,0,0),
	
	Headlight_sprites = { 
		Vector(48.64,-11.44,57.44),
		Vector(48.88,-19.8,58.64),
	},
	
	Rearlight_sprites = {
		Vector(43.12,40.85,61.66),
		Vector(41.2,-42.18,61.66),
		Vector(41.2,-42.18,61.66),
		Vector(-161.92,-44.1467,55.64),
		Vector(-161.92,44.192,55.688),
	},
	
	Brakelight_sprites = {
		Vector(-161.92,-44.1467,55.64),
		Vector(-161.92,44.192,55.688),
	},
})
list.Set("simfphys_lights","t54_1947",{
	R_HeadLampPos = Vector(48.0,-23.8,53.48),
	R_HeadLampAng = Angle(15,0,0),
	L_HeadLampPos = Vector(8.80001,42.76,49.04),
	L_HeadLampAng = Angle(15,0,0),
	
	Headlight_sprites = { 
		Vector(48.0,-23.8,53.48),
		Vector(8.80001,42.76,49.04),
	},
	
	Rearlight_sprites = {
		Vector(-161.16,-38.72,53.54),
		Vector(-161.16,37.76,53.54),
	},
	
	Brakelight_sprites = {
		Vector(-161.16,-38.72,53.54),
		Vector(-161.16,37.76,53.54),
	},
})
list.Set("simfphys_lights","t54_1949",{
	R_HeadLampPos = Vector(45.84,-25.72,52.64),
	R_HeadLampAng = Angle(15,0,0),
	
	Headlight_sprites = { 
		Vector(45.84,-25.72,52.64),
	},
	
	Rearlight_sprites = {
		Vector(-161.32,-41.03,52.6634),
		Vector(-161.32,41.03,52.6634),
	},
	
	Brakelight_sprites = {
		Vector(-161.32,-41.03,52.6634),
		Vector(-161.32,41.03,52.6634),
	},
})
list.Set("simfphys_lights","t54_1951",{
	R_HeadLampPos = Vector(47.32,-25.72,52.64),
	R_HeadLampAng = Angle(15,0,0),
	L_HeadLampPos = Vector(35.48,42.2933,55.6489),
	L_HeadLampAng = Angle(15,0,0),
	
	Headlight_sprites = { 
		Vector(47.32,-25.72,52.64),
		Vector(35.48,42.2933,55.6489),
		Vector(42.28,-41.5433,55.67),
	},
	
	Rearlight_sprites = {
		Vector(-158.44,-43.6,53.04),
		Vector(-158.44,43.88,53.04),
	},
	
	Brakelight_sprites = {
		Vector(-158.44,-43.6,53.04),
		Vector(-158.44,43.88,53.04),
	},
})

list.Set("simfphys_vehicles","gred_simfphys_t55a",{
	Name = "T-55A", 
	Model = Model("models/gredwitch/t55/t55a.mdl"),
	Class = "gmod_sent_vehicle_fphysics_base",
	Category = "Gredwitch's Stuff",
	SpawnOffset = Vector(0,0,30),
	SpawnAngleOffset = 0,

	Members = {
		Mass = 8000,
		AirFriction = 0,
		Inertia = Vector(10000,80000,100000),
		
		LightsTable = "t55a",
		
		ApplyDamage = function( ent, damage, type ) 
			simfphys.TankApplyDamage(ent, damage, type)
		end,
		
		OnDestroyed = function(ent)
			local gib = ent.Gib
			if !IsValid(gib) then return end
			
			local pos,ang,skin,pitch,yaw = gib:GetPos(),gib:GetAngles(),gib:GetSkin(),ent:GetPoseParameter("spin_cannon"),ent:GetPoseParameter("spin_tower")
			gib:SetPoseParameter("spin_cannon",pitch)
			gib:SetPoseParameter("spin_tower",yaw)
			
			local function CreateAmmoFire(gib,ang)
				local bonepos = gib:GetBonePosition(gib:LookupBone("turret"))
				gib.AmmoFire = ents.Create("info_particle_system")
				gib.AmmoFire:SetKeyValue("effect_name","flame_jet")
				gib.AmmoFire:SetKeyValue("start_active",1)
				gib.AmmoFire:SetOwner(gib)
				gib.AmmoFire:SetPos(bonepos)
				gib.AmmoFire:SetAngles(ang)
				gib.AmmoFire:Spawn()
				gib.AmmoFire:Activate()
				gib.AmmoFire:SetParent(gib)
				
				gib.AmmoFireSound = CreateSound(gib,"gredwitch/burning_jet.wav")
				gib.AmmoFireSound:SetSoundLevel(120)
				gib.AmmoFireSound:Play()
				gib:CallOnRemove("removesnd",function(gib)
					gib.AmmoFireSound:Stop()
				end)
			end
			
			local function CreateTurret(gib,ang,pitch,yaw)
				for i = 0,30 do
					gib:SetBodygroup(i,1)
				end
				
				local bonepos = gib:GetBonePosition(gib:LookupBone("turret"))
				local prop = ents.Create("prop_physics")
				prop:SetModel("models/gredwitch/t55/t55a_turret.mdl")
				prop:SetAngles(ang + Angle(pitch,yaw))
				prop:SetPos(bonepos)
				prop:Spawn()
				prop:Activate()
				prop:SetMaterial( "models/player/player_chrome1" )
				prop:SetRenderMode( RENDERMODE_TRANSALPHA )
				gib.Turret = prop
				
				local phys = prop:GetPhysicsObject()
				if IsValid(phys) then
					phys:AddVelocity(gib:GetUp()*1200)
					phys:AddAngleVelocity(VectorRand()*math.random(600,1200))
				end
				
				gib:CallOnRemove("removeturret",function(gib)
					if IsValid(gib.Turret) then gib.Turret:Remove() end
				end)
			end
			
			local function StopAmmoFire(gib)
				gib.AmmoFire:Remove()
				gib.AmmoFireSound:Stop()
			end
			
			local function CreateExplosion(gib,ang)
				local pos = gib:LocalToWorld(Vector(-10,0,40))
				net.Start("gred_net_createparticle")
					net.WriteString("doi_flak88_explosion")
					net.WriteVector(pos)
					net.WriteAngle(ang)
					net.WriteBool(false)
				net.Broadcast()
				gred.CreateSound(pos,false,"explosions/fuel_depot_explode_close.wav","explosions/fuel_depot_explode_dist.wav","explosions/fuel_depot_explode_far.wav")
			end
			
			gred.TankDestruction(ent,gib,ang,skin,pitch,yaw,CreateAmmoFire,StopAmmoFire,CreateExplosion,CreateTurret)
		end,
		
		
		MaxHealth = 10500,
		
		IsArmored = true,
		
		NoWheelGibs = true,
		
		FirstPersonViewPos = Vector(0,0,0),
		
		FrontWheelRadius = 30,
		RearWheelRadius = 30,
		
		EnginePos = Vector(-70,0,50),
		
		CustomWheels = true,
		
		CustomWheelModel = "models/hunter/blocks/cube1x1x1.mdl",
		
		CustomWheelPosFL = Vector(40,50,17),
		CustomWheelPosFR = Vector(40,-50,17),
		
		CustomWheelPosML = Vector(-45,50,17),
		CustomWheelPosMR = Vector(-45,-50,17),
		
		CustomWheelPosRL = Vector(-130,50,17),
		CustomWheelPosRR = Vector(-130,-50,17),
		CustomWheelAngleOffset = Angle(0,180,0),
		
		CustomMassCenter = Vector(0,0,0),
		
		CustomSteerAngle = 1,
		FastSteeringAngle = 1,
		SteeringFadeFastSpeed = 1,
		
		TurnSpeed = 1,
		
		SeatOffset = Vector(12.64,-20.1,58),
		SeatPitch = 0,
		SeatYaw = 90,
		
		ModelInfo = {
			WheelColor = Color(0,0,0,0),
			-- WheelColor = Color(0,0,0,255),
		},
		
		ExhaustPositions = {
			{
				pos = Vector(-100.529,64.9698,52.5707),
				ang = Angle(90,90,0)
			},
		},
		
		PassengerSeats = {
			{
				pos = Vector(-50,30,45),
				ang = Angle(0,-90,0)
			},
			{
				pos = Vector(-60,-30,45),
				ang = Angle(0,-90,0)
			},
			{
				pos = Vector(-70,30,45),
				ang = Angle(0,-90,0)
			},
		},
		
		CustomSuspensionTravel = 10,
		
		FrontHeight = -4,
		FrontConstant = 800000,
		FrontDamping = 9000000000,
		FrontRelativeDamping = 9000000000,
		
		RearHeight = -4,
		RearConstant = 800000,
		RearDamping = 9000000000,
		RearRelativeDamping = 9000000000,
		
		MaxGrip = 800,
		Efficiency = 1,
		GripOffset = -300,
		BrakePower = 80,
		BulletProofTires = true,
		
		IdleRPM = 600,
		LimitRPM = 3000,
		PeakTorque = 100,
		PowerbandStart = 600,
		PowerbandEnd = 2500,
		Turbocharged = false,
		Supercharged = false,
		DoNotStall = false,
		
		FuelFillPos = Vector(-208.824,-52.8,47.256),
		FuelType = FUELTYPE_DIESEL,
		FuelTankSize = 1300,
		
		PowerBias = -0.4,
		
		EngineSoundPreset = 0,
		
		Sound_Idle = "gredwitch/panther/panther_engine_rpm_00.wav",
		Sound_IdlePitch = 1,
		
		Sound_Mid = "gredwitch/panther/panther_engine_rpm_66_load.wav",
		Sound_MidPitch = 1.5,
		Sound_MidVolume = 1,
		Sound_MidFadeOutRPMpercent = 100,
		Sound_MidFadeOutRate = 1,
		
		Sound_High = "gredwitch/panther/panther_engine_rpm_99_load.wav",
		Sound_HighPitch = 1.5,
		Sound_HighVolume = 1,
		Sound_HighFadeInRPMpercent = 50,
		Sound_HighFadeInRate = 0.2,
		
		Sound_Throttle = "",
		Sound_ThrottlePitch = 0,
		Sound_ThrottleVolume = 0,
		
		snd_horn = "common/null.wav",
		ForceTransmission = 1,
		
		DifferentialGear = 0.3,
		Gears = {-0.04,0,0.04,0.08,0.12,0.15,0.2,0.25}
	}
})
list.Set("simfphys_vehicles","gred_simfphys_t54_1947",{
	Name = "T-54 (1947)", 
	Model = Model("models/gredwitch/t54/t54_1947.mdl"),
	Class = "gmod_sent_vehicle_fphysics_base",
	Category = "Gredwitch's Stuff",
	SpawnOffset = Vector(0,0,30),
	SpawnAngleOffset = 0,

	Members = {
		Mass = 8000,
		AirFriction = 0,
		Inertia = Vector(10000,80000,100000),
		
		LightsTable = "t54_1947",
		
		ApplyDamage = function( ent, damage, type ) 
			simfphys.TankApplyDamage(ent, damage, type)
		end,
		
		OnDestroyed = function(ent)
			local gib = ent.Gib
			if !IsValid(gib) then return end
			
			local pos,ang,skin,pitch,yaw = gib:GetPos(),gib:GetAngles(),gib:GetSkin(),ent:GetPoseParameter("spin_cannon"),ent:GetPoseParameter("spin_tower")
			gib:SetPoseParameter("spin_cannon",pitch)
			gib:SetPoseParameter("spin_tower",yaw)
			
			local function CreateAmmoFire(gib,ang)
				local bonepos = gib:GetBonePosition(gib:LookupBone("turret"))
				gib.AmmoFire = ents.Create("info_particle_system")
				gib.AmmoFire:SetKeyValue("effect_name","flame_jet")
				gib.AmmoFire:SetKeyValue("start_active",1)
				gib.AmmoFire:SetOwner(gib)
				gib.AmmoFire:SetPos(bonepos)
				gib.AmmoFire:SetAngles(ang)
				gib.AmmoFire:Spawn()
				gib.AmmoFire:Activate()
				gib.AmmoFire:SetParent(gib)
				
				gib.AmmoFireSound = CreateSound(gib,"gredwitch/burning_jet.wav")
				gib.AmmoFireSound:SetSoundLevel(120)
				gib.AmmoFireSound:Play()
				gib:CallOnRemove("removesnd",function(gib)
					gib.AmmoFireSound:Stop()
				end)
			end
			
			local function CreateTurret(gib,ang,pitch,yaw)
				for i = 0,30 do
					gib:SetBodygroup(i,1)
				end
				
				local bonepos = gib:GetBonePosition(gib:LookupBone("turret"))
				local prop = ents.Create("prop_physics")
				prop:SetModel("models/gredwitch/t54/t54_1947_turret.mdl")
				prop:SetAngles(ang + Angle(pitch,yaw))
				prop:SetPos(bonepos)
				prop:Spawn()
				prop:Activate()
				prop:SetMaterial( "models/player/player_chrome1" )
				prop:SetRenderMode( RENDERMODE_TRANSALPHA )
				gib.Turret = prop
				
				local phys = prop:GetPhysicsObject()
				if IsValid(phys) then
					phys:AddVelocity(gib:GetUp()*1200)
					phys:AddAngleVelocity(VectorRand()*math.random(600,1200))
				end
				
				gib:CallOnRemove("removeturret",function(gib)
					if IsValid(gib.Turret) then gib.Turret:Remove() end
				end)
			end
			
			local function StopAmmoFire(gib)
				gib.AmmoFire:Remove()
				gib.AmmoFireSound:Stop()
			end
			
			local function CreateExplosion(gib,ang)
				local pos = gib:LocalToWorld(Vector(-10,0,40))
				net.Start("gred_net_createparticle")
					net.WriteString("doi_flak88_explosion")
					net.WriteVector(pos)
					net.WriteAngle(ang)
					net.WriteBool(false)
				net.Broadcast()
				gred.CreateSound(pos,false,"explosions/fuel_depot_explode_close.wav","explosions/fuel_depot_explode_dist.wav","explosions/fuel_depot_explode_far.wav")
			end
			
			gred.TankDestruction(ent,gib,ang,skin,pitch,yaw,CreateAmmoFire,StopAmmoFire,CreateExplosion,CreateTurret)
		end,
		
		
		MaxHealth = 10500,
		
		IsArmored = true,
		
		NoWheelGibs = true,
		
		FirstPersonViewPos = Vector(0,0,0),
		
		FrontWheelRadius = 30,
		RearWheelRadius = 30,
		
		EnginePos = Vector(-70,0,50),
		
		CustomWheels = true,
		
		CustomWheelModel = "models/hunter/blocks/cube1x1x1.mdl",
		
		CustomWheelPosFL = Vector(40,50,17),
		CustomWheelPosFR = Vector(40,-50,17),
		
		CustomWheelPosML = Vector(-45,50,17),
		CustomWheelPosMR = Vector(-45,-50,17),
		
		CustomWheelPosRL = Vector(-130,50,17),
		CustomWheelPosRR = Vector(-130,-50,17),
		CustomWheelAngleOffset = Angle(0,180,0),
		
		CustomMassCenter = Vector(0,0,0),
		
		CustomSteerAngle = 1,
		FastSteeringAngle = 1,
		SteeringFadeFastSpeed = 1,
		
		TurnSpeed = 1,
		
		SeatOffset = Vector(5,-20.1,52),
		SeatPitch = 0,
		SeatYaw = 90,
		
		ModelInfo = {
			WheelColor = Color(0,0,0,0),
			-- WheelColor = Color(0,0,0,255),
		},
		
		ExhaustPositions = {
			{
				pos = Vector(-100.529,64.9698,52.5707),
				ang = Angle(90,90,0)
			},
		},
		
		PassengerSeats = {
			{
				pos = Vector(-50,20,35),
				ang = Angle(0,-90,0)
			},
			{
				pos = Vector(-60,-30,35),
				ang = Angle(0,-90,0)
			},
			{
				pos = Vector(-70,30,35),
				ang = Angle(0,-90,0)
			},
		},
		
		CustomSuspensionTravel = 10,
		
		FrontHeight = -4,
		FrontConstant = 800000,
		FrontDamping = 9000000000,
		FrontRelativeDamping = 9000000000,
		
		RearHeight = -4,
		RearConstant = 800000,
		RearDamping = 9000000000,
		RearRelativeDamping = 9000000000,
		
		MaxGrip = 800,
		Efficiency = 1,
		GripOffset = -300,
		BrakePower = 80,
		BulletProofTires = true,
		
		IdleRPM = 600,
		LimitRPM = 3000,
		PeakTorque = 100,
		PowerbandStart = 600,
		PowerbandEnd = 2500,
		Turbocharged = false,
		Supercharged = false,
		DoNotStall = false,
		
		FuelFillPos = Vector(-208.824,-52.8,47.256),
		FuelType = FUELTYPE_DIESEL,
		FuelTankSize = 1300,
		
		PowerBias = -0.4,
		
		EngineSoundPreset = 0,
		
		Sound_Idle = "gredwitch/kv1/su_100_engine_rpm_33_load.wav",
		Sound_IdlePitch = 1,
		
		Sound_Mid = "gredwitch/kv1/su_100_engine_rpm_66_load.wav",
		Sound_MidPitch = 1.5,
		Sound_MidVolume = 1,
		Sound_MidFadeOutRPMpercent = 100,
		Sound_MidFadeOutRate = 1,
		
		Sound_High = "gredwitch/kv1/su_100_engine_rpm_99_load.wav",
		Sound_HighPitch = 1.5,
		Sound_HighVolume = 1,
		Sound_HighFadeInRPMpercent = 50,
		Sound_HighFadeInRate = 0.2,
		
		Sound_Throttle = "",
		Sound_ThrottlePitch = 0,
		Sound_ThrottleVolume = 0,
		
		snd_horn = "common/null.wav",
		ForceTransmission = 1,
		
		DifferentialGear = 0.3,
		Gears = {-0.04,0,0.04,0.08,0.12,0.15,0.2,0.25}
	}
})
list.Set("simfphys_vehicles","gred_simfphys_t54_1949",{
	Name = "T-54 (1949)", 
	Model = Model("models/gredwitch/t54/t54_1949.mdl"),
	Class = "gmod_sent_vehicle_fphysics_base",
	Category = "Gredwitch's Stuff",
	SpawnOffset = Vector(0,0,30),
	SpawnAngleOffset = 0,

	Members = {
		Mass = 8000,
		AirFriction = 0,
		Inertia = Vector(10000,80000,100000),
		
		LightsTable = "t54_1949",
		
		ApplyDamage = function( ent, damage, type ) 
			simfphys.TankApplyDamage(ent, damage, type)
		end,
		
		OnDestroyed = function(ent)
			local gib = ent.Gib
			if !IsValid(gib) then return end
			
			local pos,ang,skin,pitch,yaw = gib:GetPos(),gib:GetAngles(),gib:GetSkin(),ent:GetPoseParameter("spin_cannon"),ent:GetPoseParameter("spin_tower")
			gib:SetPoseParameter("spin_cannon",pitch)
			gib:SetPoseParameter("spin_tower",yaw)
			
			local function CreateAmmoFire(gib,ang)
				local bonepos = gib:GetBonePosition(gib:LookupBone("turret"))
				gib.AmmoFire = ents.Create("info_particle_system")
				gib.AmmoFire:SetKeyValue("effect_name","flame_jet")
				gib.AmmoFire:SetKeyValue("start_active",1)
				gib.AmmoFire:SetOwner(gib)
				gib.AmmoFire:SetPos(bonepos)
				gib.AmmoFire:SetAngles(ang)
				gib.AmmoFire:Spawn()
				gib.AmmoFire:Activate()
				gib.AmmoFire:SetParent(gib)
				
				gib.AmmoFireSound = CreateSound(gib,"gredwitch/burning_jet.wav")
				gib.AmmoFireSound:SetSoundLevel(120)
				gib.AmmoFireSound:Play()
				gib:CallOnRemove("removesnd",function(gib)
					gib.AmmoFireSound:Stop()
				end)
			end
			
			local function CreateTurret(gib,ang,pitch,yaw)
				for i = 0,30 do
					gib:SetBodygroup(i,1)
				end
				
				local bonepos = gib:GetBonePosition(gib:LookupBone("turret"))
				local prop = ents.Create("prop_physics")
				prop:SetModel("models/gredwitch/t54/t54_1949_turret.mdl")
				prop:SetAngles(ang + Angle(pitch,yaw))
				prop:SetPos(bonepos)
				prop:Spawn()
				prop:Activate()
				prop:SetMaterial( "models/player/player_chrome1" )
				prop:SetRenderMode( RENDERMODE_TRANSALPHA )
				gib.Turret = prop
				
				local phys = prop:GetPhysicsObject()
				if IsValid(phys) then
					phys:AddVelocity(gib:GetUp()*1200)
					phys:AddAngleVelocity(VectorRand()*math.random(600,1200))
				end
				
				gib:CallOnRemove("removeturret",function(gib)
					if IsValid(gib.Turret) then gib.Turret:Remove() end
				end)
			end
			
			local function StopAmmoFire(gib)
				gib.AmmoFire:Remove()
				gib.AmmoFireSound:Stop()
			end
			
			local function CreateExplosion(gib,ang)
				local pos = gib:LocalToWorld(Vector(-10,0,40))
				net.Start("gred_net_createparticle")
					net.WriteString("doi_flak88_explosion")
					net.WriteVector(pos)
					net.WriteAngle(ang)
					net.WriteBool(false)
				net.Broadcast()
				gred.CreateSound(pos,false,"explosions/fuel_depot_explode_close.wav","explosions/fuel_depot_explode_dist.wav","explosions/fuel_depot_explode_far.wav")
			end
			
			gred.TankDestruction(ent,gib,ang,skin,pitch,yaw,CreateAmmoFire,StopAmmoFire,CreateExplosion,CreateTurret)
		end,
		
		
		MaxHealth = 10500,
		
		IsArmored = true,
		
		NoWheelGibs = true,
		
		FirstPersonViewPos = Vector(0,0,0),
		
		FrontWheelRadius = 30,
		RearWheelRadius = 30,
		
		EnginePos = Vector(-70,0,50),
		
		CustomWheels = true,
		
		CustomWheelModel = "models/hunter/blocks/cube1x1x1.mdl",
		
		CustomWheelPosFL = Vector(40,50,17),
		CustomWheelPosFR = Vector(40,-50,17),
		
		CustomWheelPosML = Vector(-45,50,17),
		CustomWheelPosMR = Vector(-45,-50,17),
		
		CustomWheelPosRL = Vector(-130,50,17),
		CustomWheelPosRR = Vector(-130,-50,17),
		CustomWheelAngleOffset = Angle(0,180,0),
		
		CustomMassCenter = Vector(0,0,0),
		
		CustomSteerAngle = 1,
		FastSteeringAngle = 1,
		SteeringFadeFastSpeed = 1,
		
		TurnSpeed = 1,
		
		SeatOffset = Vector(5,-20.1,52),
		SeatPitch = 0,
		SeatYaw = 90,
		
		ModelInfo = {
			WheelColor = Color(0,0,0,0),
			-- WheelColor = Color(0,0,0,255),
		},
		
		ExhaustPositions = {
			{
				pos = Vector(-100.529,64.9698,52.5707),
				ang = Angle(90,90,0)
			},
		},
		
		PassengerSeats = {
			{
				pos = Vector(-50,20,35),
				ang = Angle(0,-90,0)
			},
			{
				pos = Vector(-60,-30,35),
				ang = Angle(0,-90,0)
			},
			{
				pos = Vector(-70,30,35),
				ang = Angle(0,-90,0)
			},
		},
		
		CustomSuspensionTravel = 10,
		
		FrontHeight = -4,
		FrontConstant = 800000,
		FrontDamping = 9000000000,
		FrontRelativeDamping = 9000000000,
		
		RearHeight = -4,
		RearConstant = 800000,
		RearDamping = 9000000000,
		RearRelativeDamping = 9000000000,
		
		MaxGrip = 800,
		Efficiency = 1,
		GripOffset = -300,
		BrakePower = 80,
		BulletProofTires = true,
		
		IdleRPM = 600,
		LimitRPM = 3000,
		PeakTorque = 100,
		PowerbandStart = 600,
		PowerbandEnd = 2500,
		Turbocharged = false,
		Supercharged = false,
		DoNotStall = false,
		
		FuelFillPos = Vector(-208.824,-52.8,47.256),
		FuelType = FUELTYPE_DIESEL,
		FuelTankSize = 1300,
		
		PowerBias = -0.4,
		
		EngineSoundPreset = 0,
		
		Sound_Idle = "gredwitch/kv1/su_100_engine_rpm_33_load.wav",
		Sound_IdlePitch = 1,
		
		Sound_Mid = "gredwitch/kv1/su_100_engine_rpm_66_load.wav",
		Sound_MidPitch = 1.5,
		Sound_MidVolume = 1,
		Sound_MidFadeOutRPMpercent = 100,
		Sound_MidFadeOutRate = 1,
		
		Sound_High = "gredwitch/kv1/su_100_engine_rpm_99_load.wav",
		Sound_HighPitch = 1.5,
		Sound_HighVolume = 1,
		Sound_HighFadeInRPMpercent = 50,
		Sound_HighFadeInRate = 0.2,
		
		Sound_Throttle = "",
		Sound_ThrottlePitch = 0,
		Sound_ThrottleVolume = 0,
		
		snd_horn = "common/null.wav",
		ForceTransmission = 1,
		
		DifferentialGear = 0.3,
		Gears = {-0.04,0,0.04,0.08,0.12,0.15,0.2,0.25}
	}
})
list.Set("simfphys_vehicles","gred_simfphys_t54_1951",{
	Name = "T-54 (1951)", 
	Model = Model("models/gredwitch/t54/t54_1951.mdl"),
	Class = "gmod_sent_vehicle_fphysics_base",
	Category = "Gredwitch's Stuff",
	SpawnOffset = Vector(0,0,30),
	SpawnAngleOffset = 0,

	Members = {
		Mass = 8000,
		AirFriction = 0,
		Inertia = Vector(10000,80000,100000),
		
		LightsTable = "t54_1951",
		
		ApplyDamage = function( ent, damage, type ) 
			simfphys.TankApplyDamage(ent, damage, type)
		end,
		
		OnDestroyed = function(ent)
			local gib = ent.Gib
			if !IsValid(gib) then return end
			
			local pos,ang,skin,pitch,yaw = gib:GetPos(),gib:GetAngles(),gib:GetSkin(),ent:GetPoseParameter("spin_cannon"),ent:GetPoseParameter("spin_tower")
			gib:SetPoseParameter("spin_cannon",pitch)
			gib:SetPoseParameter("spin_tower",yaw)
			
			local function CreateAmmoFire(gib,ang)
				local bonepos = gib:GetBonePosition(gib:LookupBone("turret"))
				gib.AmmoFire = ents.Create("info_particle_system")
				gib.AmmoFire:SetKeyValue("effect_name","flame_jet")
				gib.AmmoFire:SetKeyValue("start_active",1)
				gib.AmmoFire:SetOwner(gib)
				gib.AmmoFire:SetPos(bonepos)
				gib.AmmoFire:SetAngles(ang)
				gib.AmmoFire:Spawn()
				gib.AmmoFire:Activate()
				gib.AmmoFire:SetParent(gib)
				
				gib.AmmoFireSound = CreateSound(gib,"gredwitch/burning_jet.wav")
				gib.AmmoFireSound:SetSoundLevel(120)
				gib.AmmoFireSound:Play()
				gib:CallOnRemove("removesnd",function(gib)
					gib.AmmoFireSound:Stop()
				end)
			end
			
			local function CreateTurret(gib,ang,pitch,yaw)
				for i = 0,30 do
					gib:SetBodygroup(i,1)
				end
				
				local bonepos = gib:GetBonePosition(gib:LookupBone("turret"))
				local prop = ents.Create("prop_physics")
				prop:SetModel("models/gredwitch/t54/t54_1951_turret.mdl")
				prop:SetAngles(ang + Angle(pitch,yaw))
				prop:SetPos(bonepos)
				prop:Spawn()
				prop:Activate()
				prop:SetMaterial( "models/player/player_chrome1" )
				prop:SetRenderMode( RENDERMODE_TRANSALPHA )
				gib.Turret = prop
				
				local phys = prop:GetPhysicsObject()
				if IsValid(phys) then
					phys:AddVelocity(gib:GetUp()*1200)
					phys:AddAngleVelocity(VectorRand()*math.random(600,1200))
				end
				
				gib:CallOnRemove("removeturret",function(gib)
					if IsValid(gib.Turret) then gib.Turret:Remove() end
				end)
			end
			
			local function StopAmmoFire(gib)
				gib.AmmoFire:Remove()
				gib.AmmoFireSound:Stop()
			end
			
			local function CreateExplosion(gib,ang)
				local pos = gib:LocalToWorld(Vector(-10,0,40))
				net.Start("gred_net_createparticle")
					net.WriteString("doi_flak88_explosion")
					net.WriteVector(pos)
					net.WriteAngle(ang)
					net.WriteBool(false)
				net.Broadcast()
				gred.CreateSound(pos,false,"explosions/fuel_depot_explode_close.wav","explosions/fuel_depot_explode_dist.wav","explosions/fuel_depot_explode_far.wav")
			end
			
			gred.TankDestruction(ent,gib,ang,skin,pitch,yaw,CreateAmmoFire,StopAmmoFire,CreateExplosion,CreateTurret)
		end,
		
		
		MaxHealth = 10500,
		
		IsArmored = true,
		
		NoWheelGibs = true,
		
		FirstPersonViewPos = Vector(0,0,0),
		
		FrontWheelRadius = 30,
		RearWheelRadius = 30,
		
		EnginePos = Vector(-70,0,50),
		
		CustomWheels = true,
		
		CustomWheelModel = "models/hunter/blocks/cube1x1x1.mdl",
		
		CustomWheelPosFL = Vector(40,50,17),
		CustomWheelPosFR = Vector(40,-50,17),
		
		CustomWheelPosML = Vector(-45,50,17),
		CustomWheelPosMR = Vector(-45,-50,17),
		
		CustomWheelPosRL = Vector(-130,50,17),
		CustomWheelPosRR = Vector(-130,-50,17),
		CustomWheelAngleOffset = Angle(0,180,0),
		
		CustomMassCenter = Vector(0,0,0),
		
		CustomSteerAngle = 1,
		FastSteeringAngle = 1,
		SteeringFadeFastSpeed = 1,
		
		TurnSpeed = 1,
		
		SeatOffset = Vector(5,-20.1,52),
		SeatPitch = 0,
		SeatYaw = 90,
		
		ModelInfo = {
			WheelColor = Color(0,0,0,0),
			-- WheelColor = Color(0,0,0,255),
		},
		
		ExhaustPositions = {
			{
				pos = Vector(-100.529,64.9698,52.5707),
				ang = Angle(90,90,0)
			},
		},
		
		PassengerSeats = {
			{
				pos = Vector(-50,20,35),
				ang = Angle(0,-90,0)
			},
			{
				pos = Vector(-60,-30,35),
				ang = Angle(0,-90,0)
			},
			{
				pos = Vector(-70,30,35),
				ang = Angle(0,-90,0)
			},
		},
		
		CustomSuspensionTravel = 10,
		
		FrontHeight = -4,
		FrontConstant = 800000,
		FrontDamping = 9000000000,
		FrontRelativeDamping = 9000000000,
		
		RearHeight = -4,
		RearConstant = 800000,
		RearDamping = 9000000000,
		RearRelativeDamping = 9000000000,
		
		MaxGrip = 800,
		Efficiency = 1,
		GripOffset = -300,
		BrakePower = 80,
		BulletProofTires = true,
		
		IdleRPM = 600,
		LimitRPM = 3000,
		PeakTorque = 100,
		PowerbandStart = 600,
		PowerbandEnd = 2500,
		Turbocharged = false,
		Supercharged = false,
		DoNotStall = false,
		
		FuelFillPos = Vector(-208.824,-52.8,47.256),
		FuelType = FUELTYPE_DIESEL,
		FuelTankSize = 1300,
		
		PowerBias = -0.4,
		
		EngineSoundPreset = 0,
		
		Sound_Idle = "gredwitch/kv1/su_100_engine_rpm_33_load.wav",
		Sound_IdlePitch = 1,
		
		Sound_Mid = "gredwitch/kv1/su_100_engine_rpm_66_load.wav",
		Sound_MidPitch = 1.5,
		Sound_MidVolume = 1,
		Sound_MidFadeOutRPMpercent = 100,
		Sound_MidFadeOutRate = 1,
		
		Sound_High = "gredwitch/kv1/su_100_engine_rpm_99_load.wav",
		Sound_HighPitch = 1.5,
		Sound_HighVolume = 1,
		Sound_HighFadeInRPMpercent = 50,
		Sound_HighFadeInRate = 0.2,
		
		Sound_Throttle = "",
		Sound_ThrottlePitch = 0,
		Sound_ThrottleVolume = 0,
		
		snd_horn = "common/null.wav",
		ForceTransmission = 1,
		
		DifferentialGear = 0.3,
		Gears = {-0.04,0,0.04,0.08,0.12,0.15,0.2,0.25}
	}
})

gred = gred or {}
gred.simfphys = gred.simfphys or {}

local T55_SusData = {}

local Maxs = Vector(15,15,0)

for i = 1,5 do

	T55_SusData[i] = { 
		Attachment = "vehicle_suspension_l_"..i,
		PoseParameter = "sus_l_0"..i,
		PoseParameterMultiplier = 1,
		ReversePoseParam = true,
		Height = 20,
		GroundHeight = -40,
		Mins = -Maxs,
		Maxs = Maxs,
	}
	
	T55_SusData[i + 5] = { 
		Attachment = "vehicle_suspension_r_"..i,
		PoseParameter = "sus_r_0"..i,
		PoseParameterMultiplier = 1,
		ReversePoseParam = true,
		Height = 20,
		GroundHeight = -40,
		Mins = -Maxs,
		Maxs = Maxs,
	}
end

sound.Add({
	name = "GRED_DSHK_LOOP",
	channel = CHAN_AUTO,
	volume = 1.0,
	level = 130,
	sound = "^mg/loop_dshk.wav"
})
sound.Add({
	name = "GRED_DSHK_LOOP_INSIDE",
	channel = CHAN_AUTO,
	volume = 1.0,
	level = 0,
	sound = "mg/loop_dshk-001_interior.wav"
})
sound.Add({
	name = "GRED_DSHK_RELOAD",
	channel = CHAN_AUTO,
	volume = 1.0,
	level = 80,
	sound = "mg/reload_m2hb.ogg"
})

gred.simfphys["gred_simfphys_t55a"] = {
	Seats = {
		[0] = { -- Driver
			ArcadeMode = {
				PlayerBoneManipulation = {
					["ValveBiped.Bip01_Spine"] = Angle(0,60,0),
					-- ["ValveBiped.Bip01_L_Calf"] = Angle(10,-30),
				},
				
				FirstPersonViewPos = Vector(5,0,5),
				ThirdPersonViewPos = Vector(20,50,80),
				ViewAttachment = "periscope",
				
				MuzzleDirection = Vector(0,0.5,0),
				MuzzleAttachment = "turret_cannon",
				FirstPersonViewPosIsInside = true,
				TraverseIndicator = true,
				SynchronousElevation = true,
				
				ViewPort = {
					Attachment = "periscope",
					Pos = Vector(5,10,0),
					Ang = Angle(),
					
					MinAng = Angle(-7,-7,-90),
					MaxAng = Angle(7,7,90),
					
					ModelAngOffset = Angle(0,180),
					
					Model = "models/gredwitch/viewports/viewport_gunner.mdl",
					ModelPosOffset = Vector(8,0,-0.25),
					-- Model = "models/gredwitch/viewports/viewport_driver_alt.mdl",
					-- ModelPosOffset = Vector(3.7,0,-0.6),
				},
				
				Hatches = {
					{
						PoseParameters = {
							"hatch_03",
						},
						ViewAttachment = "",
						PosOffset = Vector(11,5,20),
						AngOffset = Angle(0,0,0),
						PlayerBoneManipulation = {
							["ValveBiped.Bip01_R_Calf"] = Angle(10,20,0),
							["ValveBiped.Bip01_L_Calf"] = Angle(-10,20,0),
							
							["ValveBiped.Bip01_R_Thigh"] = Angle(10,60,-10),
							["ValveBiped.Bip01_L_Thigh"] = Angle(-10,60,10),
							
							["ValveBiped.Bip01_R_Foot"] = Angle(20,-20),
							["ValveBiped.Bip01_L_Foot"] = Angle(-20,-20),
							
							-- ["ValveBiped.Bip01_R_Bicept"] = Angle(90,0),
							-- ["ValveBiped.Bip01_L_Bicept"] = Angle(90,0),
						},
					},
				},
				
				Sight = {
					SightPosOffset = Vector(0,25,0),
					SightAngOffset = Angle(0,0,0),
					SightAttachment = "periscope",
					SightFOV = 21,
					SightFOVZoom = 11, -- ammount of FOV to remove, not the actual zoom value
					Stabilizer = false,
					SightMaterial = "gredwitch/overlay_russian_tanksight_01",
				},
				
				Primary = {
					{
						Type = "Cannon",
						AutoLoader = true,
						ReloadTime = 11.1,
						ShootAnimation = "shoot",
						GunBreachModuleID = 0, -- Module ID
						
						Sounds = {
							Shoot = {
								"100MM_D10T_1",
								"100MM_D10T_2",
								"100MM_D10T_3",
							},
							ShootInside = {
								"GRED_BIG_CANNON_01",
								"GRED_BIG_CANNON_02",
								"GRED_BIG_CANNON_03",
							},
							Reload = {
								"sherman_reload",
							},
						},
						MuzzleFlash = "gred_arti_muzzle_blast_alt",
						Muzzles = {
							"turret_cannon",
						},
						-- MuzzlePosOffset = Vector(0,0,0),
						-- MuzzleAngOffset = Angle(0,0,0),
						
						ShellTypes = {
							{
								Caliber = 100,
								ShellType = "HE",
								MuzzleVelocity = 880,
								Mass = 15,
								TNTEquivalent = 1.46,
								LinearPenetration = 19,
								TracerColor = "white",
							},
							{
								Caliber = 100,
								ShellType = "APCBC",
								MuzzleVelocity = 887,
								Mass = 16,
								Normalization = 4,
								TNTEquivalent = 0.1037,
								TracerColor = "white",
							},
							{
								Caliber = 100,
								ShellType = "APDS",
								MuzzleVelocity = 1415,
								Mass = 4.1,
								Normalization = 1.5,
								CoreMass = 29,
								TracerColor = "white",
							},
							{
								Caliber = 100,
								ShellType = "APFSDS",
								MuzzleVelocity = 1430,
								Mass = 3.4,
								Normalization = 1.5,
								CoreMass = 27.61,
								TracerColor = "white",
							},
							{
								Caliber = 100,
								ShellType = "HEATFS",
								MuzzleVelocity = 1085,
								Mass = 10,
								TNTEquivalent = 1.59,
								LinearPenetration = 390,
								TracerColor = "white",
							},
							{
								Caliber = 100,
								ShellType = "Smoke",
								MuzzleVelocity = 880,
								Mass = 16,
								TracerColor = "white",
							},
						},
						MaxAmmo = 43,
						RecoilForce = 600000,
					},
				},
				
				Secondary = {
					Type = "MG",
					Caliber = "wac_base_7mm",
					ModuleID = 0,
					ExactCaliber = "7.62",
					Sequential = false,
					Muzzles = {
						"turret_machinegun",
					},
					FireRate = 600,
					Sounds = {
						Reload = {
							"GRED_SGMT_RELOAD",
						},
						Loop = {
							"GRED_SGMT_LOOP",
						},
						LoopInside = {
							"GRED_SGMT_LOOP_INSIDE",
						},
						Stop = {
							"GRED_MG_8MM_LASTSHOT_01",
							"GRED_MG_8MM_LASTSHOT_02",
							"GRED_MG_8MM_LASTSHOT_03",
						},
						StopInside = {
							"GRED_MG_8MM_LASTSHOT_INSIDE_01",
							"GRED_MG_8MM_LASTSHOT_INSIDE_02",
							"GRED_MG_8MM_LASTSHOT_INSIDE_03",
						},
					},
					Spread = 0.3,
					ReloadTime = 4,
					Ammo = 100,
					MuzzleFlash = "muzzleflash_mg42_3p",
					TracerColor = "green",
				},
				
				TurretTraverseSoundPitch = 100,
				TurretTraverseSoundLevel = 60,
				TurretTraverseSpeed = 14,
				TurretTraverseSound = "turret/turret_turn_loop_1.wav",
				
				TurretElevationSound = "turret/turret_turn_loop_1_manual.wav",
				TurretElevationSoundPitch = 100,
				TurretElevationSoundLevel = 60,
				TurretElevationSpeed = 7.1,
				
				MinTraverse = -180,
				MaxTraverse = 180,
				MinElevation = -5,
				MaxElevation = 18,
				
				PoseParameters = { -- turret pose parameter
					Yaw = {
						["turret_yaw"] = {
							Offset = 0,
							Invert = false,
						},
					},
					YawModuleName = "TurretRing",
					YawModuleID = 0,
					
					Pitch = {
						["spin_cannon"] = {
							Offset = 0,
							Invert = true,
						},
					},
					-- SteeringWheel = {
						-- ["steeringwheel"] = true,
					-- },
					-- Custom = function(vehicle,seat,ply,LocalAngles,ct,SlotID,SeatTab)
						
					-- end,
				},
				
			},
			NormalMode = {
				PlayerBoneManipulation = {
					["ValveBiped.Bip01_R_Calf"] = Angle(20,30),
					["ValveBiped.Bip01_L_Calf"] = Angle(-20,30),
				},
				FirstPersonViewPos = Vector(2,-8,5),
				ThirdPersonViewPos = Vector(0,15,80),
				FirstPersonViewPosIsInside = true,
			},
		},
		[1] = { -- Gunner
			ArcadeMode = {
				FirstPersonViewPosIsInside = true,
				Attachment = "turret",
				FirstPersonViewPos = Vector(0,0,5),
				ThirdPersonViewPos = Vector(0,0,30),
				
				ViewPort = {
					FreeView = true,
					Attachment = "periscope",
					Pos = Vector(20,0,0),
					Ang = Angle(),
					
					MinAng = Angle(-7,-7,-90),
					MaxAng = Angle(7,7,90),
					
					ModelAngOffset = Angle(0,180),
					
					Model = "models/gredwitch/viewports/viewport_driver.mdl",
					ModelPosOffset = Vector(5.15,0,-0.25),
					-- Model = "models/gredwitch/viewports/viewport_driver_alt.mdl",
					-- ModelPosOffset = Vector(3.7,0,-0.6),
				},
			},
		},
		[2] = { -- Loader
			ArcadeMode = {
				FirstPersonViewPosIsInside = true,
				Attachment = "turret",
				FirstPersonViewPos = Vector(0,0,5),
				ThirdPersonViewPos = Vector(0,0,30),
				IsLoader = 0,
				
				ViewPort = {
					FreeView = true,
					Attachment = "periscope",
					Pos = Vector(20,40,0),
					Ang = Angle(),
					
					MinAng = Angle(-7,-7,-90),
					MaxAng = Angle(7,7,90),
					
					ModelAngOffset = Angle(0,180),
					
					Model = "models/gredwitch/viewports/viewport_driver.mdl",
					ModelPosOffset = Vector(5.15,0,-0.25),
					-- Model = "models/gredwitch/viewports/viewport_driver_alt.mdl",
					-- ModelPosOffset = Vector(3.7,0,-0.6),
				},
				
				Hatches = {
					{
						PoseParameters = {
							"hatch_02"
						},
						PosOffset = Vector(0,10,35),
						AngOffset = Angle(0,0,0),
						PlayerHullMins = Vector(),
						PlayerHullMaxs = Vector(),
						
						PlayerBoneManipulation = {
							["ValveBiped.Bip01_R_Calf"] = Angle(0,-90),
							["ValveBiped.Bip01_L_Calf"] = Angle(0,-90),
							
							["ValveBiped.Bip01_R_Thigh"] = Angle(5,100,0),
							["ValveBiped.Bip01_L_Thigh"] = Angle(-5,100,0),
						},
					},
				},
				
				
				-- UseRawAngles = true,
				UseSeatAngles = true,
				MuzzleAttachment = "mg_turret_muzzle",
				
				RequiresHatch = {
					[1] = true, -- Hatch ID, this hatch needs to be open if we want to use the machinegun
				},
				-- Sight = {
					-- SightPosOffset = Vector(0,0,5),
					-- SightAngOffset = Angle(0,0,0),
					-- SightAttachment = "turret_machinegun",
					-- SightFOV = 40,
					-- Stabilizer = false,
					-- SightMaterial = "gredwitch/overlay_german_tanksight_01",
				-- },
				Primary = {
					{
						Type = "MG",
						ModuleID = 1,
						Caliber = "wac_base_12mm",
						ExactCaliber = "12.7",
						Sequential = false,
						Muzzles = {
							"mg_turret_muzzle",
						},
						FireRate = 600,
						Sounds = {
							Reload = {
								"GRED_DSHK_RELOAD",
							},
							Loop = {
								"GRED_DSHK_LOOP",
							},
							LoopInside = {
								"GRED_DSHK_LOOP_INSIDE",
							},
							Stop = {
								"GRED_MG_12MM_LASTSHOT_01",
								"GRED_MG_12MM_LASTSHOT_02",
								"GRED_MG_12MM_LASTSHOT_03",
							},
							StopInside = {
								"GRED_MG_12MM_LASTSHOT_INSIDE_01",
								"GRED_MG_12MM_LASTSHOT_INSIDE_02",
								"GRED_MG_12MM_LASTSHOT_INSIDE_03",
							},
						},
						Spread = 0.3,
						ReloadTime = 4,
						Ammo = 100,
						MuzzleFlash = "muzzleflash_mg42_3p",
						TracerColor = "green",
					},
				},
				
				MinTraverse = -90,
				MaxTraverse = 90,
				MinElevation = -180,
				MaxElevation = 180,
				
				PoseParameters = { -- turret pose parameter
					Yaw = {
						["mg_turret_yaw"] = {
							Offset = -90,
							Invert = false,
							ModuleName = "MG",
							ModuleID = 1,
						},
					},
					Pitch = {
						["mg_turret_pitch"] = {
							Offset = 0,
							Invert = true,
							ModuleName = "MG",
							ModuleID = 1,
						},
					},
				},
			},
		},
		[3] = { -- Commander
			ArcadeMode = {
				FirstPersonViewPosIsInside = true,
				Attachment = "turret",
				ThirdPersonViewPos = Vector(0,0,30),
				IsCommander = true,
				
				Hatches = {
					{
						PoseParameters = {
							"hatch_01"
						},
						PosOffset = Vector(5,-10,30),
						AngOffset = Angle(0,0,0),
						PlayerHullMins = Vector(),
						PlayerHullMaxs = Vector(),
						
						PlayerBoneManipulation = {
							["ValveBiped.Bip01_R_Calf"] = Angle(0,-90),
							["ValveBiped.Bip01_L_Calf"] = Angle(0,-90),
							
							["ValveBiped.Bip01_R_Thigh"] = Angle(5,100,0),
							["ValveBiped.Bip01_L_Thigh"] = Angle(-5,100,0),
						},
					},
				},
				
				ViewPort = {
					FreeView = true,
					-- Debug = true,
					Attachment = "turret",
					Pos = Vector(-10,-25,60),
					Ang = Angle(),
					
					MinAng = Angle(-7,-7,-90),
					MaxAng = Angle(7,7,90),
					
					ModelAngOffset = Angle(0,180),
					
					Model = "models/gredwitch/viewports/viewport_driver.mdl",
					ModelPosOffset = Vector(5.15,0,-0.25),
					-- Model = "models/gredwitch/viewports/viewport_driver_alt.mdl",
					-- ModelPosOffset = Vector(3.7,0,-0.6),
				},
			}
		},
	},
	Armour = {
		GetArmourThickness = function(vehicle,tr)
			if tr.LocalHitPos.z > 60.5 then
				tr.TurretHit = true
				
				if tr.PitchSideDetection == GRED_TANK_TOP then
					tr.ArmourThicknessKE = 30
				else
					if tr.YawSideDetection == GRED_TANK_REAR then
						tr.ArmourThicknessKE = 66
					else
						if tr.YawSideDetection == GRED_TANK_FRONT and tr.LocalHitPos.y < 8 and tr.LocalHitPos.y > -8 then
							tr.ArmourThicknessKE = 180
						elseif tr.YawSideDetection == GRED_TANK_FRONT and tr.LocalHitPos.y < 17 and tr.LocalHitPos.y > -17 and tr.LocalHitPos.z < 78.7 then
							tr.ArmourThicknessKE = 200
						elseif tr.LocalHitPos.z < 64 then
							tr.ArmourThicknessKE = 160
						elseif tr.LocalHitPos.z < 72 then
							tr.ArmourThicknessKE = 140
						elseif tr.LocalHitPos.z < 80 then
							tr.ArmourThicknessKE = 110
						else
							tr.ArmourThicknessKE = 100
						end
					end
				end
			else
				if tr.PitchSideDetection == GRED_TANK_TOP then
					if tr.LocalHitPos.x > 30 then
						tr.ArmourThicknessKE = 100
					else
						tr.ArmourThicknessKE = 30
					end
				elseif tr.PitchSideDetection == GRED_TANK_BOTTOM then
					if tr.LocalHitPos.x > 55 then
						tr.ArmourThicknessKE = 100
					else
						tr.ArmourThicknessKE = 20
					end
				else
					if tr.YawSideDetection == GRED_TANK_REAR then
						tr.ArmourThicknessKE = 45
					else
						tr.ArmourThicknessKE = 80
					end
				end
			end
			
			tr.ArmourThicknessKE = tr.ArmourThicknessKE or 10
			tr.ArmourThicknessCHEMICAL = tr.ArmourThicknessKE
			return tr
		end,
		
	},
	Tracks = {
		TrackMat = {
			["$basetexture"]				= "models/gredwitch/t55/ussr_t_62_track_c",
			["$bumpmap"]					= "models/gredwitch/t55/ussr_t_62_track_n",
			["$lightwarptexture"]			= "models/gredwitch/common/lightwarp",
											
			["$alphatest"] 					= "1",
			["$nocull"] 					= "1",
											
			["$phong"] 						= "1",
			["$phongboost"] 				= "3",
			["$phongexponent"] 				= "15",
			["$phongfresnelranges"] 		= "[0.3 1 4]",
			
			["$translate"] = "[0.0 0.0 0.0]",
			["Proxies"] = { 
				["TextureTransform"] = { 
					["translateVar"] = "$translate",
					["centerVar"]    = "$center",
					["resultVar"]    = "$basetexturetransform",
				}
			}
		},
		
		Smoother = 1,
		Divider = -110,
		LeftTrackID = 1,
		RightTrackID = 1,
		SeparateTracks =  true,
		RightTrackModel = "models/gredwitch/t55/t55a_sus_r.mdl",
		LeftTrackModel = "models/gredwitch/t55/t55a_sus_l.mdl",
		
		LowTrackSound  = "tracksounds/tracks_heavy_speed_33_1.wav",
		MedTrackSound  = "tracksounds/tracks_heavy_speed_66_1.wav",
		HighTrackSound = "tracksounds/tracks_heavy_speed_99_1.wav",
		TrackSoundLevel = 85,
		TrackSoundVolume = 0.65,
		HandBrakePower = 200,
		
		TankSteer = {
			HasNeutralSteering = true,
			MaxTurn = 30,
			TurnTorqueCenter = 70,
			TurnTorqueCenterRate = 1,
			TurnForceMul = 0.05,
		},
	},
	Info = {
		Nation = "Germany",
		ProductionDate = "April 1941 - March 1942",
		NumberProduced = 487,
		Description = "The Panzerkampfwagen IV (PzKpfw IV), commonly known as the Panzer IV,\nwas a German medium tank developed in the late 1930s and used extensively during the Second World War.\nThis particular version has a short 75mm KwK 37 cannon, which was designed for infantry support.\n However, its powerful HEAT rounds can penetrate 100mm of armour at any distance, making it useful in tank vs. tank combat.\nThe only real difference between the Panzer IV Ausf. E and the F1 is its slightly thicker armour on the front part of the turret.",
		BattleRating = 2.3
	},
	DetailMapSupport = {
		["vehicle_body_camo"] = 1, -- number = default scale
		["vehicle_turret_camo"] = 1.5,
		["vehicle_gun_camo"] = 1.5,
	},
	
	SusData = T55_SusData,
	
	OnCSTick = function(vehicle)
		if !IsValid(vehicle.RightTrack) or !IsValid(vehicle.LeftTrack) then return end
		vehicle.RightTrack:SetPoseParameter("spin_wr",vehicle.trackspin_r)
		vehicle.LeftTrack:SetPoseParameter("spin_wl",vehicle.trackspin_l)
		vehicle.RightTrack:InvalidateBoneCache()
		vehicle.LeftTrack:InvalidateBoneCache()
		
		local skin = vehicle:GetSkin()
		vehicle.RightTrack:SetSkin(skin)
		vehicle.LeftTrack:SetSkin(skin)
	end,
}
gred.simfphys["gred_simfphys_t55a"].Seats[0].NormalMode.Hatches = gred.simfphys["gred_simfphys_t55a"].Seats[0].ArcadeMode.Hatches
gred.simfphys["gred_simfphys_t55a"].Seats[0].NormalMode.ViewPort = {
	FreeView = true,
	Pos = Vector(38,22,60),
	Ang = Angle(),
	
	-- Debug = true,
	
	MinAng = Angle(-7,-7,-90),
	MaxAng = Angle(7,7,90),
	
	ModelAngOffset = Angle(0,180),
	
	Model = "models/gredwitch/viewports/viewport_driver.mdl",
	ModelPosOffset = Vector(5.15,0,-0.25),
	-- Model = "models/gredwitch/viewports/viewport_driver_alt.mdl",
	-- ModelPosOffset = Vector(3.7,0,-0.6),
}
gred.simfphys["gred_simfphys_t55a"].Seats[0].NormalMode.PlayerBoneManipulation = gred.simfphys["gred_simfphys_t55a"].Seats[0].ArcadeMode.PlayerBoneManipulation

gred.simfphys["gred_simfphys_t55a"].Seats[1].NormalMode = table.FullCopy(gred.simfphys["gred_simfphys_t55a"].Seats[0].ArcadeMode) -- we use table.FullCopy so we can change stuff
gred.simfphys["gred_simfphys_t55a"].Seats[1].NormalMode.Hatches = gred.simfphys["gred_simfphys_t55a"].Seats[1].ArcadeMode.Hatches -- we want the seat's normal mode to have the same hatches as in arcade mode
gred.simfphys["gred_simfphys_t55a"].Seats[1].NormalMode.FirstPersonViewPosIsInside = true
gred.simfphys["gred_simfphys_t55a"].Seats[1].NormalMode.ViewAttachment = nil
gred.simfphys["gred_simfphys_t55a"].Seats[1].NormalMode.IsCommander = true
gred.simfphys["gred_simfphys_t55a"].Seats[1].NormalMode.SynchronousElevation = true
gred.simfphys["gred_simfphys_t55a"].Seats[1].NormalMode.ThirdPersonViewPos = Vector(30,0,50)
gred.simfphys["gred_simfphys_t55a"].Seats[1].NormalMode.Attachment = "turret"
gred.simfphys["gred_simfphys_t55a"].Seats[1].NormalMode.ViewPort = gred.simfphys["gred_simfphys_t55a"].Seats[0].ArcadeMode.ViewPort

gred.simfphys["gred_simfphys_t55a"].Seats[2].NormalMode = table.FullCopy(gred.simfphys["gred_simfphys_t55a"].Seats[2].ArcadeMode) -- we use table.FullCopy so we can change stuff
gred.simfphys["gred_simfphys_t55a"].Seats[2].NormalMode.IsLoader = 1

gred.simfphys["gred_simfphys_t55a"].Seats[3].NormalMode = gred.simfphys["gred_simfphys_t55a"].Seats[3].ArcadeMode

gred.simfphys["gred_simfphys_t54_1947"] = table.FullCopy(gred.simfphys["gred_simfphys_t55a"])

local TrackOffset = Vector(-3.5,0,-3.8)

gred.simfphys["gred_simfphys_t54_1947"].Seats[0].ArcadeMode.Hatches[1].PoseParameters[1] = "hatch_07"
gred.simfphys["gred_simfphys_t54_1947"].Seats[0].ArcadeMode.Hatches[1].PosOffset.x = 15
gred.simfphys["gred_simfphys_t54_1947"].Seats[0].NormalMode.Hatches[1].PoseParameters[1] = "hatch_07"
gred.simfphys["gred_simfphys_t54_1947"].Seats[0].NormalMode.Hatches[1].PosOffset.x = 15

gred.simfphys["gred_simfphys_t54_1947"].Seats[0].NormalMode.MuzzleAttachment = "hull_mg_muzzle_1"
gred.simfphys["gred_simfphys_t54_1947"].Seats[0].NormalMode.Primary = {
	{
		Type = "MG",
		Caliber = "wac_base_7mm",
		ModuleID = 0,
		ExactCaliber = "7.62",
		Sequential = false,
		Muzzles = {
			"hull_mg_muzzle_1",
			"hull_mg_muzzle_2",
		},
		FireRate = 600,
		Sounds = {
			Reload = {
				"GRED_DT_RELOAD",
			},
			Shoot = {
				"GRED_DT_SHOOT",
			},
			LoopInside = {
				"GRED_DT_LOOP_INSIDE",
			},
			StopInside = {
				"GRED_MG_8MM_LASTSHOT_INSIDE_01",
				"GRED_MG_8MM_LASTSHOT_INSIDE_02",
				"GRED_MG_8MM_LASTSHOT_INSIDE_03",
			},
		},
		Spread = 0.3,
		ReloadTime = 4,
		Ammo = 126,
		MuzzleFlash = "muzzleflash_mg42_3p",
		TracerColor = "green",
	}
}

gred.simfphys["gred_simfphys_t54_1947"].Seats[0].ArcadeMode.MaxElevation = 17
gred.simfphys["gred_simfphys_t54_1947"].Seats[1].NormalMode.MaxElevation = 17
gred.simfphys["gred_simfphys_t54_1947"].Seats[0].ArcadeMode.MinElevation = -4
gred.simfphys["gred_simfphys_t54_1947"].Seats[1].NormalMode.MinElevation = -4
gred.simfphys["gred_simfphys_t54_1947"].Seats[0].ArcadeMode.TurretTraverseSpeed = 12
gred.simfphys["gred_simfphys_t54_1947"].Seats[1].NormalMode.TurretTraverseSpeed = 12
gred.simfphys["gred_simfphys_t54_1947"].Seats[0].ArcadeMode.Primary[1].MaxAmmo = 34
gred.simfphys["gred_simfphys_t54_1947"].Seats[1].NormalMode.Primary[1].MaxAmmo = 34

gred.simfphys["gred_simfphys_t54_1947"].Armour.GetArmourThickness = function(vehicle,tr)
	if tr.LocalHitPos.z > 56 then
		tr.TurretHit = true
		
		if tr.PitchSideDetection == GRED_TANK_TOP then
			tr.ArmourThicknessKE = (tr.LocalHitPos.x > -78 and tr.LocalHitPos.x < -30 and tr.LocalHitPos.y > -35 and tr.LocalHitPos.y < 35) and 30 or 60
		else
			if tr.YawSideDetection == GRED_TANK_REAR then
				tr.ArmourThicknessKE = 52
			else
				if tr.YawSideDetection == GRED_TANK_FRONT then
					if math.abs(tr.LocalHitPos.y) < 23 and math.abs(tr.LocalHitPos.y) > 18 then
						tr.ArmourThicknessKE = 200
					else
						tr.ArmourThicknessKE = 180
					end
				elseif tr.YawSideDetection == GRED_TANK_FRONT and tr.LocalHitPos.y < 17 and tr.LocalHitPos.y > -17 and tr.LocalHitPos.z < 78.7 then
					tr.ArmourThicknessKE = 200
				elseif tr.LocalHitPos.z < 64 then
					tr.ArmourThicknessKE = 160
				elseif tr.LocalHitPos.z < 72 then
					tr.ArmourThicknessKE = 145
				elseif tr.LocalHitPos.z < 80 then
					tr.ArmourThicknessKE = 125
				else
					tr.ArmourThicknessKE = 100
				end
			end
		end
	else
		if tr.PitchSideDetection == GRED_TANK_TOP then
			if tr.LocalHitPos.x > 30 then
				tr.ArmourThicknessKE = 120
			else
				tr.ArmourThicknessKE = 30
			end
		elseif tr.PitchSideDetection == GRED_TANK_BOTTOM then
			if tr.LocalHitPos.x > 55 then
				tr.ArmourThicknessKE = 120
			else
				tr.ArmourThicknessKE = 20
			end
		else
			if tr.YawSideDetection == GRED_TANK_REAR then
				tr.ArmourThicknessKE = 45
			else
				tr.ArmourThicknessKE = 80
			end
		end
	end
	
	tr.ArmourThicknessKE = tr.ArmourThicknessKE or 10
	tr.ArmourThicknessCHEMICAL = tr.ArmourThicknessKE
	return tr
end


gred.simfphys["gred_simfphys_t54_1947"].PostSVInit = function(vehicle)
	local pos = vehicle:LocalToWorld(TrackOffset)
	
	vehicle.LeftTrack:SetPos(pos)
	vehicle.RightTrack:SetPos(pos)
end

gred.simfphys["gred_simfphys_t54_1949"] = table.FullCopy(gred.simfphys["gred_simfphys_t54_1947"])

gred.simfphys["gred_simfphys_t54_1949"].Seats[0].NormalMode.MuzzleAttachment = "hull_muzzle"
gred.simfphys["gred_simfphys_t54_1949"].Seats[0].NormalMode.Primary[1].Ammo = 63
gred.simfphys["gred_simfphys_t54_1949"].Seats[0].NormalMode.Primary[1].Muzzles = {"hull_muzzle"}

gred.simfphys["gred_simfphys_t54_1949"].Seats[2].ArcadeMode.PoseParameters.Yaw["mg_turret_yaw"].Offset = 90
gred.simfphys["gred_simfphys_t54_1949"].Seats[2].NormalMode.PoseParameters.Yaw["mg_turret_yaw"].Offset = 90
gred.simfphys["gred_simfphys_t54_1949"].Armour.GetArmourThickness = function(vehicle,tr)
	if tr.LocalHitPos.z > 56 then
		tr.TurretHit = true
		
		if tr.PitchSideDetection == GRED_TANK_TOP then
			tr.ArmourThicknessKE = (tr.LocalHitPos.x > -78 and tr.LocalHitPos.x < -30 and tr.LocalHitPos.y > -35 and tr.LocalHitPos.y < 35) and 30 or 60
		else
			if tr.YawSideDetection == GRED_TANK_REAR then
				tr.ArmourThicknessKE = 52
			else
				if tr.YawSideDetection == GRED_TANK_FRONT and tr.LocalHitPos.y < 8 and tr.LocalHitPos.y > -8 then
					tr.ArmourThicknessKE = 180
				elseif tr.YawSideDetection == GRED_TANK_FRONT and tr.LocalHitPos.y < 17 and tr.LocalHitPos.y > -17 and tr.LocalHitPos.z < 78.7 then
					tr.ArmourThicknessKE = 200
				elseif tr.LocalHitPos.z < 64 then
					tr.ArmourThicknessKE = 160
				elseif tr.LocalHitPos.z < 72 then
					tr.ArmourThicknessKE = 140
				elseif tr.LocalHitPos.z < 80 then
					tr.ArmourThicknessKE = 110
				else
					tr.ArmourThicknessKE = 100
				end
			end
		end
	else
		if tr.PitchSideDetection == GRED_TANK_TOP then
			if tr.LocalHitPos.x > 30 then
				tr.ArmourThicknessKE = 100
			else
				tr.ArmourThicknessKE = 30
			end
		elseif tr.PitchSideDetection == GRED_TANK_BOTTOM then
			if tr.LocalHitPos.x > 55 then
				tr.ArmourThicknessKE = 100
			else
				tr.ArmourThicknessKE = 20
			end
		else
			if tr.YawSideDetection == GRED_TANK_REAR then
				tr.ArmourThicknessKE = 45
			else
				tr.ArmourThicknessKE = 80
			end
		end
	end
	
	tr.ArmourThicknessKE = tr.ArmourThicknessKE or 10
	tr.ArmourThicknessCHEMICAL = tr.ArmourThicknessKE
	return tr
end

gred.simfphys["gred_simfphys_t54_1951"] = table.FullCopy(gred.simfphys["gred_simfphys_t54_1949"])
gred.simfphys["gred_simfphys_t54_1951"].Seats[0].NormalMode.MuzzleAttachment = "muzzle_hull"
gred.simfphys["gred_simfphys_t54_1951"].Seats[0].NormalMode.Primary[1].Muzzles = {"muzzle_hull"}