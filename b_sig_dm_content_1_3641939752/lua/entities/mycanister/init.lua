--Source Code by TR@VIESO/Krinifes
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()
    self:SetModel("models/blackout.mdl")
	self.activatecanistervalue = false
	self.activatecanisterinbyradius = false
end

function ENT:Think()
	if self:GetActivateInRadius() > 0 then
		plys = ents.FindInSphere(self:GetPos(),self:GetActivateInRadius())
		for k,v in pairs(plys) do
			if v:IsPlayer() then
				self.activatecanisterinbyradius = true
				break
			end
		end
	end
  	if self:GetSimultanius() == 1 then
    	if self.activatecanistervalue == true || self.activatecanisterinbyradius == true then
            local target = ents.Create("info_target")
            local ent = ents.Create("env_headcrabcanister")
            self.target = target
            self.ent = ent

            if (self:GetMethod() == 0) then
				self.target:SetPos(self:LocalToWorld(Vector(35000,0,50000)))
				self.ent:SetPos(self:LocalToWorld(Vector(0,0,0)))
			elseif (self:GetMethod() == 1) then
				self.target:SetPos(self:LocalToWorld(Vector(-35000,0,50000)))
				self.ent:SetPos(self:LocalToWorld(Vector(0,0,0)))
			elseif (self:GetMethod() == 2) then
				self.target:SetPos(self:LocalToWorld(Vector(0,0,0) + Vector(0, 1, 50000)))
				self.ent:SetPos(self:LocalToWorld(Vector(0,0,0)))
			end

			self.target:SetKeyValue("targetname", "target")
			self.target:Spawn()
			self.target:Activate()

			local Offset = self.target:GetPos() - self:GetHitposs()
			local Angle = Offset:Angle()

            ent:SetAngles(Angle)
			ent:SetKeyValue("HeadcrabType", self:GetType())
			ent:SetKeyValue("HeadcrabCount", self:GetNumber())
			ent:SetKeyValue("LaunchPositionName", "target")
			ent:SetKeyValue("FlightSpeed", 100)
			ent:SetKeyValue("FlightTime", self:GetFtime())
			ent:SetKeyValue("Damage", self:GetDamage())
			ent:SetKeyValue("DamageRadius", self:GetRadius())
			ent:SetKeyValue("SmokeLifetime", self:GetLifetime())    
            ent:Fire("Spawnflags", "16384", 0)
            ent:Fire("FireCanister", "", 0)
       	    ent:Fire("AddOutput", "OnImpacted OpenCanister", 0)
	        ent:Fire("AddOutput", "OnOpened SpawnHeadcrabs", 0)
            ent:Spawn()
	        ent:Activate()	
            self.activatecanistervalue = false
            self.target:Remove()
            self:Remove()
     	end
  	elseif self:GetSimultanius() == 0 then
     	if (activatecanistervalue == true && self:GetActivateInRadius() == 0) || self.activatecanisterinbyradius == true then
            local target = ents.Create("info_target")
            local ent = ents.Create("env_headcrabcanister")
            self.target = target
            self.ent = ent

            if (self:GetMethod() == 0) then
				self.target:SetPos(self:LocalToWorld(Vector(35000,0,50000)))
				self.ent:SetPos(self:LocalToWorld(Vector(0,0,0)))
			elseif (self:GetMethod() == 1) then
				self.target:SetPos(self:LocalToWorld(Vector(-35000,0,50000)))
				self.ent:SetPos(self:LocalToWorld(Vector(0,0,0)))
			elseif (self:GetMethod() == 2) then
				self.target:SetPos(self:LocalToWorld(Vector(0,0,0) + Vector(0, 1, 50000)))
				self.ent:SetPos(self:LocalToWorld(Vector(0,0,0)))
			end

			self.target:SetKeyValue("targetname", "target")
			self.target:Spawn()
			self.target:Activate()

			local Offset = self.target:GetPos() - self:GetHitposs()
			local Angle = Offset:Angle()

            ent:SetAngles(Angle)
			ent:SetKeyValue("HeadcrabType", self:GetType())
			ent:SetKeyValue("HeadcrabCount", self:GetNumber())
			ent:SetKeyValue("LaunchPositionName", "target")
			ent:SetKeyValue("FlightSpeed", 100)
			ent:SetKeyValue("FlightTime", self:GetFtime())
			ent:SetKeyValue("Damage", self:GetDamage())
			ent:SetKeyValue("DamageRadius", self:GetRadius())
			ent:SetKeyValue("SmokeLifetime", self:GetLifetime())    
            ent:Fire("Spawnflags", "16384", 0)
            ent:Fire("FireCanister", "", 0)
       	    ent:Fire("AddOutput", "OnImpacted OpenCanister", 0)
	        ent:Fire("AddOutput", "OnOpened SpawnHeadcrabs", 0)
            ent:Spawn()
	        ent:Activate()	
            activatecanistervalue = false
            self.target:Remove()
            self:Remove()
     	end
  	end
	return 
end

function firecanisterfunction( pl, ent ) 
	activatecanistervalue = true
end

function firecanistersimultaniusfunction( pl, ent )  
    ent.activatecanistervalue = true
end

function ENT:OnRemove()
	numpad.Remove(self.Keypad1)
    self:Remove()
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
		if self:GetActivateInRadius() == 0 then
			if self:GetSimultanius() == 0 then
				self.Keypad1 = numpad.OnDown(EntPly, self.key1, "activatecanister", self)
		      	numpad.Register("activatecanister", firecanisterfunction )
			else
			  	self.Keypad1 = numpad.OnDown(EntPly, self.key1, "activatecanistersimul", self)
				numpad.Register("activatecanistersimul", firecanistersimultaniusfunction )
			end
		end	
	end
end