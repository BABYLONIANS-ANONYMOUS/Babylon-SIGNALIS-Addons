--Source Code by TR@VIESO/Krinifes
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()
	self:SetModel("models/props_c17/streetsign004f.mdl")
	self:PhysicsInit(SOLID_VPHYSICS);
	self:SetMoveType(MOVETYPE_VPHYSICS);
	self:SetSolid	(SOLID_VPHYSICS);
	self.activate = false
end

function ENT:Think()
	if self.pathdirector == nil || !self.pathdirector:IsValid() then
		return
	end
	if self.activate then
		self.activate = false
		if self.unit == "apc" then
			tbl = ents.FindByClass("npc_apcdriver")
			for k,v in pairs(tbl) do
				if v:GetName() == self.unitname && IsValid(v.vehicle) then
					self.pathdirector:NewAPC(v.vehicle,v)
				end
			end
		else
			tbl = ents.FindByClass(self.unit)
			for k,v in pairs(tbl) do
				if v:GetName() == self.unitname then
					if self.unit == "npc_strider" then
						self.pathdirector:NewStrider(v)
					else
						self.pathdirector:NewNPC(v)
					end
				end
			end
		end
		if self.removeme then
			self:Remove()
		end
	end
end

function ENT:SetUnit(unit,name)
	self.unit = unit
	self.unitname = name
end

function ENT:SetPath(ent, pathidentifier)
	self.pathidentifier = pathidentifier
	self.pathdirector = ent
end

function ENT:SetRemoveOnKey(value)
	self.removeme = value
end

function activatelinkerfunction(pl, ent)
	ent.activate = true
end

function ENT:OnRemove()
	numpad.Remove(self.Keypad1)
    self:Remove()
end

function ENT:MyRestore()
	local t = ents.FindByClass("ent_pathdirector")
	for k,v in pairs(t) do
		if v:GetUnit() == self.unit && v:GetIdentifier() == self.pathidentifier then
			self.pathdirector = v
			break
		end
	end
	self:BindingNumpads(self.plyIndex);
end

function ENT:BindingNumpads(plyIndex, key1)
	if(!self.plyIndex) then
		self.plyIndex = plyIndex
	end

	if(key1) then
		self.key1 = key1
	end
	
	local EntPly = player.GetByID(plyIndex)
	self.Keypad1 = numpad.OnDown(EntPly, self.key1, "activatelinkerkey", self)
end


numpad.Register("activatelinkerkey", activatelinkerfunction )