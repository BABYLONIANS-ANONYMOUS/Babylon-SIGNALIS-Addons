AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")

include("shared.lua")

function ENT:Initialize()
	self:SetModel("models/ageofchivalry/balista_top.mdl")

	self:PhysicsInit( SOLID_VPHYSICS )
	self:SetMoveType( MOVETYPE_VPHYSICS )
	self:SetSolid( SOLID_VPHYSICS )
	self:SetCollisionGroup( COLLISION_GROUP_DEBRIS )
	
	local phys = self:GetPhysicsObject()
	
	if phys:IsValid() then
		phys:Wake()
		phys:SetVelocity( vector_origin )
	end

	self.ShadowParams = {}
	
	self:StartMotionController()
	self:SetUseType(SIMPLE_USE)

	self.IsFiring = false
	self.Shooter = NULL
	self.TurretAngle = Angle(0,0,0)

	self.FireTimer = CurTime()
	self.ReloadTimer = nil
	self.IdleTimer = nil
end

function ENT:SpawnFunction(ply,tr,class)
	local base = ents.Create("prop_physics")
	base:SetModel("models/ageofchivalry/balista_base.mdl")
	base:SetPos( tr.HitPos )
	base:SetAngles( Angle(0,tr.Normal:Angle().yaw,0) )
	base:Spawn()
	base:Activate()

	base:DropToFloor()

	local ent = ents.Create(class)
	ent:SetPos( tr.HitPos + vector_up * 15 )
	ent:SetAngles( base:GetAngles() )
	ent:Spawn() 
	ent:Activate()

	constraint.NoCollide(base,ent,0,0)
	
	ent.BalistaBase = base

	return ent
end

function ENT:GetBoltPos()
	return self:LocalToWorld(Vector(-3.15,0.03,8.82))
end

function ENT:Think()
	if self.Shooter:IsValid() or self.ReloadTimer or self.IdleTimer then
		if self.Shooter:IsValid() then
			if not self.Shooter:Alive() or self.Shooter:GetPos():DistToSqr(self:GetPos()) > 120*120 then
				self:FinishShooter()
				return
			end

			local vec = util.TraceLine( {
				start = self.Shooter:GetShootPos(),
				endpos = self.Shooter:GetShootPos() + self.Shooter:GetAimVector() * 1000,
				filter = { self , self.BalistaBase , self.Shooter },
				mask = MASK_SOLID,
			} ).HitPos - self:GetBoltPos()

			local newAng = self.BalistaBase:WorldToLocalAngles(( vec ):GetNormalized():Angle())
			self.TurretAngle.pitch = math.ApproachAngle(self.TurretAngle.pitch,newAng.pitch - math.deg( math.asin( vec:Length() / 12000 ) / 2 ),1)
			self.TurretAngle.yaw = math.ApproachAngle(self.TurretAngle.yaw,newAng.yaw,1)

			self.TurretAngle.pitch = math.Clamp( math.NormalizeAngle(self.TurretAngle.pitch ) , -30, 30 )

			self.TurretAngle.yaw = math.Clamp( math.NormalizeAngle(self.TurretAngle.yaw) , -45, 45)

			self.TurretAngle.roll = 0

			if self.FireTimer and CurTime() >= self.FireTimer and self.Shooter:KeyDown(IN_BULLRUSH) then
				self:EmitSound("AOC_Balista.Fire")

				self.FireTimer = nil
				self:ResetSequence( self:LookupSequence("Fire") )
				self.ReloadTimer = CurTime() + self:SequenceDuration()

				timer.Simple( self:SequenceDuration() * 0.3 , function()
					if self:IsValid() then
						self:FireBolt()
					end
				end)

			end
		else
			--self.TurretAngle = nil
			self.IsFiring = false
		end

		if self.ReloadTimer and CurTime() >= self.ReloadTimer then
			self:EmitSound("AOC_Balista.Reload")

			self.ReloadTimer = nil
			self:ResetSequence( self:LookupSequence("Reload") )
			self.IdleTimer = CurTime() + self:SequenceDuration()
		end

		if self.IdleTimer and CurTime() >= self.IdleTimer then
			self.IdleTimer = nil
			self:ResetSequence( self:LookupSequence("Idle") )
			self.FireTimer = CurTime()
		end

		self:NextThink(CurTime())
		return true
	else
		--self.TurretAngle = nil
		self.IsFiring = false
	end
end

function ENT:FireBolt()
	local bolt = ents.Create( "aoc_firedbalista" )

	local ang = self.BalistaBase:LocalToWorldAngles( self.TurretAngle )

	bolt:SetPos( self:GetBoltPos() )
	bolt:SetAngles( ang )
	bolt:Spawn()
	bolt:SetOwner( self.Shooter )
	bolt:SetPhysicsAttacker( self.Shooter )
	local phys = bolt:GetPhysicsObject()
	phys:SetVelocityInstantaneous( ang:Forward() * 3000)
	bolt:EmitSound("Arrow.Fly")
	
	constraint.NoCollide(self,bolt,0,0)
	constraint.NoCollide(self.BaslistaBase,bolt,0,0)
end

function ENT:FinishShooter()
	if self.Shooter:IsValid() then 
		self.Shooter:DrawViewModel(true)
		self.Shooter:SetNWBool("AOC_TurretMode",false)

		self.Shooter = NULL
	end
end

function ENT:StartShooter(ply)
	self.Shooter = ply

	ply:DrawViewModel(false)
	ply:SetNWBool("AOC_TurretMode",true)
end

function ENT:Use( activator , caller , usetype , value )
	if not activator:IsPlayer() then return end

	if activator == self.Shooter then
		self:FinishShooter()
	elseif not activator:GetNWBool("AOC_TurretMode") then
		self:StartShooter(activator)
	end
end

function ENT:PhysicsSimulate( phys, deltatime )
	phys:Wake()
 
	self.ShadowParams.secondstoarrive = 0.01 
	self.ShadowParams.pos = self.BalistaBase:LocalToWorld( Vector(0,0,40) )
	self.ShadowParams.angle = self.BalistaBase:LocalToWorldAngles( self.TurretAngle )
	self.ShadowParams.maxangular = 5000
	self.ShadowParams.maxangulardamp = 10000
	self.ShadowParams.maxspeed = 1000000 
	self.ShadowParams.maxspeeddamp = 10000
	self.ShadowParams.dampfactor = 0.8
	self.ShadowParams.teleportdistance = 200
	self.ShadowParams.deltatime = deltatime
 
	phys:ComputeShadowControl(self.ShadowParams)
end

function ENT:OnRemove()
	self:FinishShooter()

	SafeRemoveEntity( self.BalistaBase )
end