--Source Code by TR@VIESO/Krinifes--
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()
	self:SetModel("models/blackout.mdl")
	timer.Simple(0.1,function() self:CreateBullseye() end)
end

function ENT:SetTakeDmg(number)
	self.TakeDmg = number
end

function ENT:MyRestore()
	self:CreateBullseye()
end

function ENT:CreateBullseye()
	local mybullseye = ents.Create("npc_bullseye")
	mybullseye:SetPos(self:GetPos())
	mybullseye:SetAngles(self:GetAngles())
	if self.TakeDmg == 0 then
		mybullseye:SetKeyValue( "spawnflags", "131072")
	end
	mybullseye:SetModel("models/blackout.mdl")
	mybullseye:Spawn()
	mybullseye:Activate()
	mybullseye:SetSolid(0)
	mybullseye:SetName(tostring(self:GetName()))

	self:DeleteOnRemove(mybullseye)
	mybullseye:DeleteOnRemove(self)
end