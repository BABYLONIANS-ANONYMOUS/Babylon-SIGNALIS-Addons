AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")

include("shared.lua")

local SF_FIRE_START_ON = 4

function ENT:Initialize()
	self:SetModel("models/ageofchivalry/catapult_ammo.mdl")
	self:PhysicsInit(SOLID_VPHYSICS)
	self:SetSolid(SOLID_VPHYSICS)
	self.Done = false
	
	local phys = self:GetPhysicsObject()
	if phys:IsValid() then
		phys:SetMass(100)
		phys:Wake()
		phys:EnableMotion(true)
	end
end

function ENT:Think()
	if self.Done == true then
		self:Remove()
	end
end

function ENT:PhysicsCollide(data, phys)
	if self.Done then return end

	sound.Play("physics/concrete/concrete_break2.wav",self:GetPos())
	
	self:SetNoDraw(true)

	self:PrecacheGibs()
	self:GibBreakClient(data.OurOldVelocity,self:GetColor())
	--self:Fire("Break")
	--local splash = EffectData()
	--splash:SetOrigin(self:GetPos())
	--splash:SetNormal(data.HitNormal)
	--util.Effect("aoc_catapult_hit",splash,true)
	
	util.ScreenShake( data.HitPos, 15, 5, 1, 1000 )

	local effect = EffectData()
	effect:SetOrigin(self:GetPos())
	util.Effect("helicoptermegabomb",effect,true)

	local dmg = DamageInfo()
	dmg:SetAttacker(self:GetOwner())
	dmg:SetInflictor(self)
	dmg:SetDamageType(DMG_CRUSH)
	dmg:SetDamage(200)
	util.BlastDamageInfo(dmg,data.HitPos,300)

	local fire = ents.Create("env_fire")
	fire:SetPos(data.HitPos + data.HitNormal)
	fire:SetKeyValue("health",20)
	fire:SetKeyValue("firesize",300)
	fire:SetKeyValue("SpawnFlags",SF_FIRE_START_ON)
	fire:SetKeyValue("damagescale",1)
	fire:Spawn()
	fire:Activate()

	fire:EmitSound("ambient/fire/fireball.wav")

	util.Decal("Scorch",data.HitPos,data.HitPos + data.HitNormal,self)

	self.Done = true
end
