--Source Code by TR@VIESO/Krinifes
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()
	self:SetModel("models/props_c17/streetsign004f.mdl")
	self:PhysicsInit(SOLID_VPHYSICS);
	self:SetMoveType(MOVETYPE_VPHYSICS);
	self:SetSolid	(SOLID_VPHYSICS);
	self.foundentity = false
end

function ENT:Think()
	self:CheckEntityExist()
	if self:GetVitalAlly() == 1 || self:GetRegen() == 1 then
		vortigaunts = ents.FindByClass("npc_vortigaunt")
		for _, vortigaunt in pairs(vortigaunts) do
			if vortigaunt:GetName() == self:GetVortigaunt() then
				if self:GetVitalAlly() == 1 && vortigaunt:GetNWBool("VortigauntControl_IsVitalAlly",false) == false then
					vortigaunt:Fire("makegameendally")
					vortigaunt:SetNWBool("VortigauntControl_IsVitalAlly", true)
				end
				if self:GetRegen() == 1 && vortigaunt:GetNWBool("VortigauntControl_Regenerate",false) == false then
					vortigaunt:Fire("enablehealthregeneration")
					vortigaunt:SetNWBool("VortigauntControl_Regenerate", true)
				end
			end
		end
	end
end

function ENT:CheckEntityExist()
	self.founds = 0
	vortigaunts = ents.FindByClass("npc_vortigaunt")
	for _, vortigaunt in pairs(vortigaunts) do
		if vortigaunt:GetName() == self:GetVortigaunt() then
			self.founds = self.founds +1
			if self.foundentity == false then
			   self.foundentity = true
			end
		end
	end
	if self.foundentity == true && self.founds == 0 then
		self:OnRemove()
	end
end

function extractfunction(ply, ent)
	vortigaunts = ents.FindByClass("npc_vortigaunt")
	for _, vortigaunt in pairs(vortigaunts) do
		if vortigaunt:GetName() == ent:GetVortigaunt() then
			local bodys = ents.FindInSphere(vortigaunt:GetPos(), 5000)
			for k,v in pairs(bodys) do
				if v:GetClass() == "prop_ragdoll" && v:GetModel() == "models/antlion_guard.mdl" then
					v:SetName("extractbugbaittarget")
				end
			end
			vortigaunt:Fire("extractbugbait", "extractbugbaittarget")
		end
	end
end

function ENT:MyRestore()
	self:BindingNumpads(self.plyIndex)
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
		self.Keypad1 = numpad.OnDown(EntPly, self.key1, "extractbugbait", self)
	end
end

function ENT:OnRemove()
    numpad.Remove(self.Keypad1)
    self:Remove()
end

numpad.Register("extractbugbait", extractfunction )