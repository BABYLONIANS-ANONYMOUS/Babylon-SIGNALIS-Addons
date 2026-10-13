AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include( "shared.lua" )

local SF_FIRE_START_ON = 4

function ENT:Initialize()
	self:SetModel( "models/weapons/ageofchivalry/w_grenade.mdl" )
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

	local effect = EffectData()
	effect:SetOrigin(self:GetPos())
	util.Effect("helicoptermegabomb",effect,true)

	dmg = DamageInfo()
	dmg:SetDamageType(DMG_BURN)
	dmg:SetDamage(10)
	dmg:SetInflictor(self)
	dmg:SetAttacker(self:GetOwner())
	dmg:SetDamagePosition(self:GetPos())
	util.BlastDamageInfo(dmg,self:GetPos(),256)

	local fire = ents.Create("env_fire")
	fire:SetPos(data.HitPos + data.HitNormal)
	fire:SetKeyValue("health",20)
	fire:SetKeyValue("firesize",150)
	fire:SetKeyValue("SpawnFlags",SF_FIRE_START_ON)
	fire:SetKeyValue("damagescale",5)
	fire:Spawn()
	fire:Activate()

	util.Decal("Scorch",data.HitPos,data.HitPos + data.HitNormal,self)

	SafeRemoveEntityDelayed(self,0)

	self.HitObject = true
	
	return true
end
	