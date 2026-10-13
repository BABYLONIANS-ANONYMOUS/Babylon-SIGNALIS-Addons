include('sh_turret.lua')

ENT.Base = "lvs_base_wheeldrive"

ENT.PrintName = "SCP APC ARMED"
ENT.Author = "Warden"
ENT.Information = ""
ENT.Category = "[LVS] SCP"

ENT.Spawnable			= true
ENT.AdminSpawnable		= false

ENT.SpawnNormalOffset = 200

ENT.MDL = "models/warden/scp_apc/scp_apc_armed.mdl"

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
	weapon.Delay = 5
	weapon.HeatRateUp = 0
	weapon.HeatRateDown = 0
	weapon.UseableByAI = false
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
	weapon.Icon = Material("lvs/weapons/hmg.png")
	weapon.Ammo = 500
	weapon.Delay = 0.3
	weapon.HeatRateUp = 0.2
	weapon.HeatRateDown = 0.25
	weapon.Attack = function( ent )
		local base = ent:GetVehicle()
		if not IsValid( base ) then return end

		local ID = base:LookupAttachment( "muzzle" )

		local Muzzle = base:GetAttachment( ID )

		if not Muzzle then return end

		local Pos = Muzzle.Pos
		local Dir = Muzzle.Ang:Forward() * -1

		local bullet = {}
		bullet.Src 	= Pos
		bullet.Dir 	= Dir
		bullet.Spread 	= Vector(0.01,0.01,0)
		bullet.TracerName = "lvs_tracer_cannon"
		bullet.Force	= 3900
		bullet.HullSize 	= 50 * math.max( Dir.z, 0 )
		bullet.Damage	= 40
		bullet.EnableBallistics = true
		bullet.SplashDamage = 20
		bullet.SplashDamageRadius = 100
		bullet.SplashDamageEffect = "lvs_defence_explosion"
		bullet.SplashDamageType = DMG_SONIC
		bullet.Velocity = 50000
		bullet.Attacker 	= ent:GetDriver()
		ent:LVSFireBullet( bullet )

		local effectdata = EffectData()
		effectdata:SetOrigin( bullet.Src )
		effectdata:SetNormal( bullet.Dir )
		effectdata:SetEntity( ent )
		util.Effect( "lvs_muzzle", effectdata )

		base:PlayAnimation( "autocannon_fire" )

		self:EmitSound( "lvs/vehicles/scp_apc/APC_autocannon_fire.wav", 75, 100, 1 )

		ent:TakeAmmo( 1 )
	end
	weapon.HudPaint = function( ent, X, Y, ply )
		local base = ent:GetVehicle()
		if not IsValid( base ) then return end
		local ID = base:LookupAttachment(  "muzzle" )

		local Muzzle = base:GetAttachment( ID )

		if Muzzle then
				local traceTurret = util.TraceLine( {
					start = Muzzle.Pos,
					endpos = Muzzle.Pos + Muzzle.Ang:Forward() * -50000,
					filter = base:GetCrosshairFilterEnts()

				} )

				local MuzzlePos2D = traceTurret.HitPos:ToScreen() 


				base:LVSPaintHitMarker( MuzzlePos2D )
			if not self:GetDriverSeat():GetThirdPersonMode() and ply:lvsKeyDown("ZOOM") then
				local traceTurret = util.TraceLine( {
					start = Muzzle.Pos,
					endpos = Muzzle.Pos + Muzzle.Ang:Forward() * -50000,
					filter = ent:GetCrosshairFilterEnts()
				} )

				local MuzzlePos2D = traceTurret.HitPos:ToScreen() 

				if (MuzzlePos2D.x > -X and MuzzlePos2D.x < X * 2) and (MuzzlePos2D.y > -Y and MuzzlePos2D.y < Y * 2) then
					local ScopeMat = Material( "models/warden/scp_apc/sight/APC_autocannon_sight.png" )
					surface.SetMaterial( ScopeMat )
					surface.SetDrawColor( 0, 0, 0, 255 )
					surface.DrawTexturedRect( MuzzlePos2D.x - 600, MuzzlePos2D.y - 600, 1200, 1200 )
				else
					surface.SetDrawColor( 0, 0, 0, 255 )
					surface.DrawRect( 0, 0, X, Y )
				end
			else
				base:PaintCrosshairOuter( MuzzlePos2D, COLOR_WHITE )
				base:PaintCrosshairCenter( MuzzlePos2D, COLOR_WHITE )
			end
		end
	end
	weapon.OnOverheat = function( ent )
		local base = ent:GetVehicle()
		if not IsValid( base ) then return end
		base:EmitSound("lvs/vehicles/222/cannon_overheat.wav")
	end
	weapon.CalcView = function( ent, ply, pos, angles, fov, pod )
		if not pod:GetThirdPersonMode() then
		   if ply:lvsKeyDown("ZOOM") then
				local zIn = ply:KeyDown( IN_FORWARD ) and 1 or 0
				local zOut = ply:KeyDown( IN_BACK ) and 1 or 0
				self.curZoom = self.curZoom and math.Clamp(self.curZoom + (zOut - zIn) * FrameTime() * 150,40,90) or 0

				local ID = self:LookupAttachment( "view" )
				local Attachment = self:GetAttachment( ID )
				local view = {}
				view.origin = Attachment.Pos + Attachment.Ang:Forward() * -3
				view.angles = angles
				view.fov = self.curZoom
				return view	
			else
				local ID = self:LookupAttachment( "view" )
				local Attachment = self:GetAttachment( ID )
				local view = {}
				view.origin = Attachment.Pos + Attachment.Ang:Forward() * -3
				view.angles = angles
				return view	
			end
		else
			pos = pos + Vector(0,0,128)
			fov = 100
			return self:LVSCalcView( ply, pos, angles, fov, pod )
		end
	end
	self:AddWeapon( weapon,2 )

	local weapon = {}
	weapon.Icon = Material("lvs/weapons/tank_noturret.png")
	weapon.Ammo = -1
	weapon.Delay = 0
	weapon.HeatRateUp = 0
	weapon.HeatRateDown = 0
	weapon.OnSelect = function( ent )
		local base = ent:GetVehicle()
		if not IsValid( base ) then return end

		if base.SetTurretEnabled then
			base:SetTurretEnabled( false )
		end
	end
	weapon.OnDeselect = function( ent )
		local base = ent:GetVehicle()
		if not IsValid( base ) then return end

		if base.SetTurretEnabled then
			base:SetTurretEnabled( true )
		end
	end
	weapon.HudPaint = function( ent, X, Y, ply )
		local base = ent:GetVehicle()
		if not IsValid( base ) then return end
		local ID = base:LookupAttachment(  "muzzle" )

		local Muzzle = base:GetAttachment( ID )

		if Muzzle then
			local traceTurret = util.TraceLine( {
					start = Muzzle.Pos,
					endpos = Muzzle.Pos + Muzzle.Ang:Forward() * -50000,
					filter = base:GetCrosshairFilterEnts()

				} )

				local MuzzlePos2D = traceTurret.HitPos:ToScreen() 

				base:LVSPaintHitMarker( MuzzlePos2D )
			if not self:GetDriverSeat():GetThirdPersonMode() and ply:lvsKeyDown("ZOOM") then
				local traceTurret = util.TraceLine( {
					start = Muzzle.Pos,
					endpos = Muzzle.Pos + Muzzle.Ang:Forward() * -50000,
					filter = ent:GetCrosshairFilterEnts()
				} )

				local MuzzlePos2D = traceTurret.HitPos:ToScreen() 

				if (MuzzlePos2D.x > -X and MuzzlePos2D.x < X * 2) and (MuzzlePos2D.y > -Y and MuzzlePos2D.y < Y * 2) then
					local ScopeMat = Material( "models/warden/scp_apc/sight/APC_autocannon_sight.png" )
					surface.SetMaterial( ScopeMat )
					surface.SetDrawColor( 0, 0, 0, 255 )
					surface.DrawTexturedRect( MuzzlePos2D.x - 600, MuzzlePos2D.y - 600, 1200, 1200 )
				else
					surface.SetDrawColor( 0, 0, 0, 255 )
					surface.DrawRect( 0, 0, X, Y )
				end
			else
				base:PaintCrosshairOuter( MuzzlePos2D, COLOR_WHITE )
				base:PaintCrosshairCenter( MuzzlePos2D, COLOR_WHITE )
			end
		end
	end
	weapon.CalcView = function( ent, ply, pos, angles, fov, pod )
		if not pod:GetThirdPersonMode() then
		   if ply:lvsKeyDown("ZOOM") then
				local zIn = ply:KeyDown( IN_FORWARD ) and 1 or 0
				local zOut = ply:KeyDown( IN_BACK ) and 1 or 0
				self.curZoom = self.curZoom and math.Clamp(self.curZoom + (zOut - zIn) * FrameTime() * 150,40,90) or 0

				local ID = self:LookupAttachment( "view" )
				local Attachment = self:GetAttachment( ID )
				local view = {}
				view.origin = Attachment.Pos + Attachment.Ang:Forward() * -3
				view.angles = angles
				view.fov = self.curZoom
				return view	
			else
				local ID = self:LookupAttachment( "view" )
				local Attachment = self:GetAttachment( ID )
				local view = {}
				view.origin = Attachment.Pos + Attachment.Ang:Forward() * -3
				view.angles = angles
				return view	
			end
		else
			return self:LVSCalcView( ply, pos, angles, fov, pod )
		end
	end

	self:AddWeapon( weapon, 2 )
end	