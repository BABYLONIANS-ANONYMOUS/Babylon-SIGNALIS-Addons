AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")

include("shared.lua")

local ITEM_PICKUP_BOX_BLOAT = 24

ENT.Model = ""

function ENT:Initialize()
	self:SetModel(self.Model)
	self:SetCollisionGroup(COLLISION_GROUP_WEAPON)
	self:SetTrigger(true)

	self:SetMoveType(MOVETYPE_VPHYSICS)
	self:SetSolid(SOLID_VPHYSICS)
	self:PhysicsInit(SOLID_VPHYSICS)
	self:AddEFlags(EFL_NO_ROTORWASH_PUSH)
	self:AddSolidFlags(FSOLID_NOT_STANDABLE)
	self:AddSolidFlags(FSOLID_TRIGGER)

	self:SetUseType(SIMPLE_USE)

	self:UseTriggerBounds(true,ITEM_PICKUP_BOX_BLOAT)

	self.Touched = false
end

function ENT:SpawnFunction(ply,tr,class)
	local item = ents.Create(class)

	if not IsValid(item) then return end

	item:Spawn()
	item:Activate()
	local boxize = item:OBBMaxs()-item:OBBMins()
	item:SetPos(tr.HitPos+tr.HitNormal*boxize.z)
	item:DropToFloor()
	
	local phys = item:GetPhysicsObject()
	
	if IsValid(phys) then
		phys:Wake()
		phys:EnableMotion(true)
	end

	return item
end

function ENT:OnTakeDamage(dmg)
	self:TakePhysicsDamage(dmg)
end

function ENT:PhysicsCollide(data,phys)
	if data.Speed > 100 and data.DeltaTime > 0.1 then
		self:EmitSound( string.format("physics/metal/weapon_impact_hard%u.wav",math.random(1,3)), math.min(60,data.Speed / 3))
	end
end

function ENT:Use(activator)
	if activator:IsPlayer() and not self:IsPlayerHolding() and gamemode.Call("AllowPlayerPickup",activator,self) ~= false then
		activator:PickupObject(self)
	end
end

function ENT:CanBeTouchedByPlayer(ply)
	if ply:InVehicle() then
		return true
	end

	local tr = util.TraceLine({
		start = self:LocalToWorld(self:OBBCenter()),
		endpos = ply:EyePos(),
		filter = {self,ply},
		mask = MASK_SOLID,
	})

	if tr.Fraction < 1 then
		return false
	end

	return true
end

function ENT:Touch(activator)
	if not self.Touched and activator:IsPlayer() and self:CanBeTouchedByPlayer(activator) and gamemode.Call("PlayerCanPickupItem",activator,self) ~= false then
		self:PickupItem(activator)

		self.Touched = true
		self:Remove()
	end
end

function ENT:PickupItem(ply)

end