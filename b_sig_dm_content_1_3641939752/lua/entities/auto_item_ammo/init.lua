--Source Code by TR@VIESO/Krinifes--
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()
	self:SetModel("models/blackout.mdl")
	timer.Simple(0.1,function() self:CreateBoxAmmo() end)
end

function ENT:SetBoxAmmoType(Type)
	self.ammo = Type
end

function ENT:BoxType(Type)
	self.boxType = Type
end

function ENT:CreateBoxAmmo()
	if(self.boxType == 1) then
		self.mybox = ents.Create("item_item_crate")
		self.mybox:SetPos(self:GetPos())
		self.mybox:SetAngles(self:GetAngles())
		self.mybox:SetKeyValue("itemclass", "item_dynamic_resupply")
		self.mybox:SetKeyValue("itemcount", math.random(1,4))
		self.mybox:Spawn()
		self.mybox:Activate()
	else
		self.mybox = ents.Create("item_ammo_crate")
		if (self.ammo == 0) then
			self.mybox:SetKeyValue("AmmoType","0")
		elseif (self.ammo == 1) then
			self.mybox:SetKeyValue("AmmoType","1")
		elseif (self.ammo == 2) then
			self.mybox:SetKeyValue("AmmoType","2")
		elseif (self.ammo == 3) then
			self.mybox:SetKeyValue("AmmoType","3")
		elseif (self.ammo == 4) then
			self.mybox:SetKeyValue("AmmoType","4")
		elseif (self.ammo == 5) then
			self.mybox:SetKeyValue("AmmoType","5")
		elseif (self.ammo == 6) then
			self.mybox:SetKeyValue("AmmoType","6")
		elseif (self.ammo == 7) then
			self.mybox:SetKeyValue("AmmoType","7")
		elseif (self.ammo == 8) then
			self.mybox:SetKeyValue("AmmoType","8")
		elseif (self.ammo == 9) then
			self.mybox:SetKeyValue("AmmoType","9")
		end

		self.mybox.ammo = self.ammo
		self.mybox:PhysicsInit(SOLID_VPHYSICS)
		self.mybox:SetMoveType(MOVETYPE_VPHYSICS)
		self.mybox:SetSolid	(SOLID_VPHYSICS)
		self.mybox:SetKeyValue("targetname","ammocrates")
		self.mybox:SetPos(self:GetPos())
		self.mybox:SetAngles(Angle(0,self:GetAngles().y,0))
		self.mybox:Spawn()
	end

	self:DeleteOnRemove(self.mybox)
	self.mybox:DeleteOnRemove(self)
end