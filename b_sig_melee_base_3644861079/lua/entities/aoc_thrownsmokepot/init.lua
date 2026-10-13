AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include( "shared.lua" )

function ENT:Initialize()
	self:SetModel( "models/weapons/ageofchivalry/w_grenade_smoke.mdl" )
	self:PhysicsInit( SOLID_VPHYSICS )
	self:SetMoveType( MOVETYPE_VPHYSICS )
	self:SetSolid( SOLID_VPHYSICS )
	self:SetCollisionGroup(COLLISION_GROUP_NONE)
end

function ENT:Think()
end

function ENT:PhysicsCollide( data, physobj )
	if self.HitObject then return end

	sound.Play("AOC_OilPot.Explode",self:GetPos())

	local impact = EffectData()
	impact:SetOrigin(self:GetPos())
	util.Effect("glassimpact",impact,true)

	local smoke = EffectData()
	smoke:SetOrigin(self:GetPos())
	smoke:SetMagnitude(8) -- Time of smoking
	util.Effect("aoc_smoke",smoke,true)

	util.Decal("Scorch",data.HitPos,data.HitPos + data.HitNormal,self)

	SafeRemoveEntityDelayed(self,0)

	self.HitObject = true
	
	return true
end
	