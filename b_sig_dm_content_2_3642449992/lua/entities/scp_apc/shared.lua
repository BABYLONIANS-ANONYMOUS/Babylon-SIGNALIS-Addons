ENT.Base = "lvs_base_wheeldrive"

ENT.PrintName = "SCP APC"
ENT.Author = "Warden"
ENT.Information = ""
ENT.Category = "[LVS] SCP"

ENT.Spawnable			= true
ENT.AdminSpawnable		= false

ENT.SpawnNormalOffset = 200

ENT.MDL = "models/warden/scp_apc/scp_apc.mdl"

ENT.AITEAM = 1

ENT.MaxHealth = 10000
ENT.MaxHealthEngine = 400

ENT.DSArmorIgnoreForce = 1700
ENT.DSArmorBulletPenetrationType = DMG_AIRBOAT + DMG_SNIPER + DMG_BULLET

ENT.MaxVelocity = 2150
ENT.MaxVelocityReverse = 300
ENT.EngineTorque = 300
ENT.EngineIdleRPM = 1000
ENT.EngineMaxRPM = 9000
ENT.TransGears = 4
ENT.TransGearsReverse = 1
ENT.DeleteOnExplode = true

ENT.SteerSpeed = 2
ENT.SteerReturnSpeed = 2

--ENT.FastSteerActiveVelocity = 350
--ENT.FastSteerAngleClamp = 5
ENT.PhysicsMass = 1000
ENT.PhysicsDampingForward = true
ENT.PhysicsDampingReverse = true
ENT.PhysicsDampingSpeed = 1000
ENT.PhysicsInertia = Vector(3000,3000,1500)

ENT.HornSound = "lvs/vehicles/scp_truck/scp_truck_horn.wav"
ENT.HornSoundInterior = "lvs/vehicles/scp_truck/scp_truck_horn_inside.wav"
ENT.HornPos = Vector(-144.41,0,23.335)


ENT.EngineSounds = {
	{
		sound = "lvs/vehicles/scp_apc/APC_Engine_Idle.wav",
		sound_int = "lvs/vehicles/scp_apc/APC_Engine_Idle_Interior.wav",
		Volume = 1,
		Pitch = 100,
		PitchMul = 25,
		SoundLevel = 75,
		SoundType = LVS.SOUNDTYPE_IDLE_ONLY,
	},
	{
		sound = "lvs/vehicles/scp_apc/APC_Engine_humbling_idle.wav",
		sound_int = "lvs/vehicles/scp_apc/APC_Engine_humbling_idle_inside.wav",
		Volume = 1,
		Pitch = 100,
		PitchMul = 0,
		SoundLevel = 75,
		SoundType = LVS.SOUNDTYPE_ALL,
	},
	{
		sound = "lvs/vehicles/scp_apc/APC_Engine_fullthrottle.wav",
		sound_int = "lvs/vehicles/scp_apc/APC_Engine_fullthrottle_Interior.wav",
		Volume = 1,
		Pitch = 100,
		PitchMul = 100,
		SoundLevel = 75,
		SoundType = LVS.SOUNDTYPE_NONE,
		UseDoppler = true,
	},
}

ENT.Lights = {
	{
		Trigger = "main",
		SubMaterialID = 4, 
		ProjectedTextures = {
			{ pos = Vector(-237.597,-50.636,91.148), ang = Angle(180,0,0), colorR = 140, colorG = 211, colorB = 255, shadows = true },
			{ pos = Vector(-237.597,50.636,91.148), ang = Angle(180,0,0), colorR = 140, colorG = 211, colorB = 255, shadows = true },
		},
	},
	{
		Trigger = "high",
		SubMaterialID = 10,
		Sprites = {
			{ pos = Vector(-246,0,92.318), width = 600, height = 75, colorR = 140, colorG = 211, colorB = 255, colorA = 200 },
		},
		ProjectedTextures = {
			{ pos = Vector(-246.267,0,92.318), ang = Angle(180,0,0), colorR = 140, colorG = 211, colorB = 255, shadows = true },
		},
	},
	{
		Trigger = "reverse",
		SubMaterialID = 2,
		Sprites = {
			{ pos = Vector(165,-74.405,90.78), width = 200, height = 35, colorR = 255, colorG = 255, colorB = 255, colorA = 100 },
			{ pos = Vector(165,74.405,90.78), width = 200, height = 35, colorR = 255, colorG = 255, colorB = 255, colorA = 100 },
		},
	},
	{
		Trigger = "turnright",
		SubMaterialID = 5,
		Sprites = {
			{ width = 35, height = 35, pos = Vector(163.492,78.834,96.777), colorG = 100, colorB = 0, colorA = 150 },
		},
	},
	{
		Trigger = "turnleft",
		SubMaterialID = 3,
		Sprites = {
			{ width = 35, height = 35, pos = Vector(163.492,-78.834,96.777), colorG = 100, colorB = 0, colorA = 150 },
		},
	},
}

ENT.ExhaustPositions = {
     {
         pos = Vector(-133.287,-84.799,136.03),
         ang = Angle(180,0,-90),
         effect = "lvs_exhaust_heatwave",
     },
     {
         pos = Vector(-133.287,84.799,136.03),
         ang = Angle(180,0,-90),
          effect = "lvs_exhaust_heatwave",
     },
 }

function ENT:InitWeapons()
	local COLOR_WHITE = Color(255,255,255,255)

	local weapon = {}
	weapon.Icon = Material("lvs/weapons/gunship_reardoor.png")
	weapon.Ammo = -1
	weapon.Delay = 2
	weapon.HeatRateUp = 0
	weapon.HeatRateDown = 0
	weapon.Attack = function( ent )
		local base = ent:GetVehicle()
		if not IsValid( base ) then return end
		if base.RearDoor == nil then -- pls Luna add weapon.OnInit(). Doors are initializing after weapons :'(
			for k,v in ipairs(self:GetDoorHandlers()) do
				if v:GetPoseName() == 'rear_hatch' then
					base.RearDoor = v
				end
			end
		end

		base.RearDoor:SetActive(not base.RearDoor:GetActive())
	end
	weapon.CalcView = function( ent, ply, pos, angles, fov, pod )
		if pod:GetNWInt('pPodIndex',0) ~= 1 then return self:LVSCalcView( ply, pos, angles, fov, pod ) end
		if not pod:GetThirdPersonMode() then
			local ID = self:LookupAttachment( "viewdriver" )
			local Attachment = self:GetAttachment( ID )
			local view = {}
			view.origin = Attachment.Pos + Attachment.Ang:Forward() * -10
			view.angles = angles
			return view	
		else
			return self:LVSCalcView( ply, pos, angles, fov, pod )
		end
	end
	self:AddWeapon( weapon, 1 )

	local weapon = {}
	weapon.Icon = Material("lvs/weapons/horn.png")
	weapon.Ammo = -1
	weapon.Delay = 0.5
	weapon.HeatRateUp = 0
	weapon.HeatRateDown = 0
	weapon.UseableByAI = false
	weapon.Attack = function( ent ) end
	weapon.StartAttack = function( ent )
		if not IsValid( ent.AHornSND ) then return end
		ent.AHornSND:Play()
	end
	weapon.FinishAttack = function( ent )
		if not IsValid( ent.AHornSND ) then return end
		ent.AHornSND:Stop()
	end
	weapon.CalcView = function( ent, ply, pos, angles, fov, pod )
		if pod:GetNWInt('pPodIndex',0) ~= 1 then return self:LVSCalcView( ply, pos, angles, fov, pod ) end
		if not pod:GetThirdPersonMode() then
			local ID = self:LookupAttachment( "viewdriver" )
			local Attachment = self:GetAttachment( ID )
			local view = {}
			view.origin = Attachment.Pos + Attachment.Ang:Forward() * -10
			view.angles = angles
			return view	
		else
			return self:LVSCalcView( ply, pos, angles, fov, pod )
		end
	end
	self:AddWeapon( weapon, 1 )
-------------------------------------------------------------------------
	local weapon = {}
	weapon.Icon = Material("lvs/weapons/tank_noturret.png")
	weapon.Ammo = -1
	weapon.Delay = 0
	weapon.HeatRateUp = 0
	weapon.HeatRateDown = 0
	weapon.CalcView = function( ent, ply, pos, angles, fov, pod )
		if not pod:GetThirdPersonMode() then
			local ID = self:LookupAttachment( "viewgunner" )
			local Attachment = self:GetAttachment( ID )
			local view = {}
			view.origin = Attachment.Pos + Attachment.Ang:Forward() * -10
			view.angles = angles
			return view	
		else
			return self:LVSCalcView( ply, pos, angles, fov, pod )
		end
	end

	self:AddWeapon( weapon, 2 )
end		