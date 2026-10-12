--Source Code by TR@VIESO/Krinifes--
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()
	self:SetModel("models/blackout.mdl")
end

function ENT:CreateNewDoor()
	self.door = ents.Create(self:GetDoorClass())
	self.door:SetModel(self:GetDoorModel())
	self.door:SetPos(self:GetDoorPos())
	self.door:SetAngles(self:GetAngles())
	if tostring(self:GetDoorClass()) == "prop_dynamic" then
		self.door:SetKeyValue("solid","6")
		self.door:SetKeyValue("MinAnimTime","1")
		self.door:SetKeyValue("MaxAnimTime","5")
	elseif tostring(self:GetDoorClass()) == "prop_door_rotating" then
		self.door:SetKeyValue("hardware",self:GetDoorHardware())
		self.door:SetKeyValue("distance","90")
		self.door:SetKeyValue("speed","100")
		self.door:SetKeyValue("returndelay","-1")
		self.door:SetKeyValue("spawnflags","8192")
		self.door:SetKeyValue("forceclosed","0")
	end
	self.door:Spawn()	
	self.door:Activate() 
	self:DeleteOnRemove(self.door)
end

function opendoor(ply,ent)
	if !ent.door:IsValid() then return end
	ent.door:Fire("setanimation","open","0")
	if ent:GetAutoclose() == 1 then ent.door:Fire("setanimation","close",ent:GetClosetime()) end
end

function closedoor(ply,ent)
	if !ent.door:IsValid() then return end
	ent.door:Fire("setanimation","close","0")
end

function ENT:OnRemove()
	numpad.Remove(self.Keypad1)
	numpad.Remove(self.Keypad2)
    self:Remove()
end

function ENT:MyRestore()
	self:CreateNewDoor()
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
		self.Keypad1 = numpad.OnDown(EntPly, self.key1, "door_open", self)
	end
	if(self.key2 && self:GetDoorClass() != "prop_door_rotating") then
		self.Keypad2 = numpad.OnDown(EntPly, self.key2, "door_close", self)
	end
end

numpad.Register("door_open", opendoor)
numpad.Register("door_close", closedoor)