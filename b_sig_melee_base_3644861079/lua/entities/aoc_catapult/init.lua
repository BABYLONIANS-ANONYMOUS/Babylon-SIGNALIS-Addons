AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")

include("shared.lua")

function ENT:Initialize()
	self:SetModel("models/ageofchivalry/catapult.mdl")

	self:PhysicsInit( SOLID_VPHYSICS )
	self:SetMoveType( MOVETYPE_VPHYSICS )
	self:SetSolid( SOLID_VPHYSICS )
	self:SetCollisionGroup( COLLISION_GROUP_DEBRIS )
	self:SetUseType(SIMPLE_USE)

	self.FireTimer = CurTime()
	self.ReloadTimer = nil
	self.IdleTimer = nil
end

function ENT:SpawnFunction(ply,tr,class)
	local ent = ents.Create(class)
	ent:SetPos( tr.HitPos + vector_up * 15 )
	ent:SetAngles( Angle(0,tr.Normal:Angle().yaw,0) )
	ent:Spawn() 
	ent:Activate()
	ent:GetPhysicsObject():EnableMotion(true)
	ent:GetPhysicsObject():Wake()

	return ent
end

function ENT:GetBallPos()
	return self:LocalToWorld(Vector(9.1,0,89))
end

function ENT:Think()
	if self.IdleTimer or self.ReloadTimer then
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
	end
end

function ENT:FireBall(shooter)
	local rock = ents.Create( "aoc_rockball" )
	if IsValid(rock) then
		rock:SetPos( self:GetBallPos() )
		rock:SetAngles( VectorRand():Angle() )
		rock:Spawn()
		rock:SetOwner( shooter )
		rock:SetPhysicsAttacker( shooter )
		local phys = rock:GetPhysicsObject()
		phys:SetVelocityInstantaneous((self:GetForward() + self:GetUp() )* 700)
		phys:SetAngleVelocityInstantaneous(VectorRand() * 1000)
		rock:EmitSound("Arrow.Fly")
		
		constraint.NoCollide(self,rock,0,0)
	end
end

function ENT:Use( activator , caller , usetype , value )
	if not activator:IsPlayer() then return end

	if self.FireTimer and CurTime() >= self.FireTimer then
		self:EmitSound("AOC_Balista.Fire")

		self.FireTimer = nil
		self:ResetSequence( self:LookupSequence("Fire") )
		self.ReloadTimer = CurTime() + self:SequenceDuration()

		timer.Simple( self:SequenceDuration() * 0.3 , function()
			if self:IsValid() then
				self:FireBall(activator)
			end
		end)
	end
end

function ENT:OnRemove()
end