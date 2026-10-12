--Source Code by TR@VIESO/Krinifes--
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()
	self:SetModel("models/blackout.mdl")

end

function ENT:SetThumperType(number)
	self.ThumperType = number
end

function ENT:CreateThumper()
	self.thumper = ents.Create("prop_thumper")
	self.thumper:SetAngles(self:GetAngles())
    if (self.ThumperType == 0) then
		self.thumper:SetKeyValue("model","models/props_combine/CombineThumper002.mdl")
	elseif (self.ThumperType == 1) then
		self.thumper:SetKeyValue("model","models/props_combine/CombineThumper001a.mdl")
	end
	self.thumper:SetKeyValue("targetname","Thumpers")
	self.thumper:SetPos(self:GetPos())
	self.thumper:Spawn()
	self.thumper:Activate()
	self.thumper:PhysicsInit(SOLID_VPHYSICS);
	self.thumper:SetSolid(SOLID_VPHYSICS);
	self.thumper:Fire("disable")
	self.ThumperActive = false

	self:DeleteOnRemove(self.thumper)
	self.thumper:DeleteOnRemove(self)
end

function ENT:LoadThumper()
	for k, ent in pairs(ents.FindInSphere(self:GetPos() + Vector(0,0,50), 100)) do 
		if(ent:GetClass() == "prop_thumper") then
			self.thumper = ent
			if(!self.ThumperActive) then
				self.thumper:Fire("disable")
			else
				self.thumper:Fire("enable")
			end
			break
		end
	end	
end

function activatethumperfunction(ply,thumper)
	thumper.thumper:Fire("enable")
	thumper.ThumperActive = true
end

function deactivatethumperfunction(ply,thumper)
	thumper.thumper:Fire("disable")
	thumper.ThumperActive = false
end

function ENT:OnRemove()
	numpad.Remove(self.Keypad1)
	numpad.Remove(self.Keypad2)
    self:Remove()
end

function ENT:MyRestore()
	self:LoadThumper()
	self:BindingNumpads(self.plyIndex);
end

function ENT:BindingNumpads(plyIndex, key1, key2)
	if(!self.plyIndex) then
		self.plyIndex = plyIndex
	end

	if(key1) then
		self.key1 = key1
	end

	if(key2) then
		self.key2 = key2
	end

	local EntPly = player.GetByID(plyIndex)
	if(self.key1) then
		self.Keypad1 = numpad.OnDown(EntPly, self.key1, "activatethumper", self)
	end
	if(self.key2) then
		self.Keypad2 = numpad.OnDown(EntPly, self.key2, "deactivatethumper", self)
	end
end

numpad.Register("activatethumper",activatethumperfunction)
numpad.Register("deactivatethumper",deactivatethumperfunction)