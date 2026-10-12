--Source Code by TR@VIESO/Krinifes
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()
	self:PhysicsInit(SOLID_VPHYSICS);
	self:SetMoveType(MOVETYPE_VPHYSICS);
	self:SetSolid	(SOLID_VPHYSICS);

	self.foundentity = false
	self.destroy = false
end

function ENT:Think()
	self.founds = 0
	entities = ents.FindByClass(self:GetEntityType())
	for _, entity in pairs(entities) do
		if entity:GetName() == self:GetEntityName() then
			self.founds = self.founds +1
			if self.foundentity == false then
			   self.foundentity = true
			end
		end
	end
	if self.destroy || self.foundentity == true && self.founds == 0 then
		self:OnRemove()
	end
end

function stdestroyfunction(ply, ent)
      ent.destroy = true
end

function ENT:MyRestore()
	self:BindingNumpads(self.plyIndex)
end

function ENT:OnRemove()
    numpad.Remove(self.Keypad1) 
    self:Remove()
end

function ENT:BindingNumpads(plyIndex, key1)
	if(!self.plyIndex) then
		self.plyIndex = plyIndex
	end

	if(key1) then
		self.key1 = key1
	end
	
	local EntPly = player.GetByID(plyIndex)
	if(self.key1) then
		self.Keypad1 = numpad.OnDown(EntPly, self.key1, "stdestroy", self)
	end
end

numpad.Register("stdestroy", stdestroyfunction )