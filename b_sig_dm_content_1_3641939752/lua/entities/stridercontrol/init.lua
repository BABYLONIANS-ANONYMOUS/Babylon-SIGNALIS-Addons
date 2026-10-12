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
	self.firsttime = true
	self.crouch = false
	self.setdisablecrouch = true
	self.enable = false

	if self:GetCounts() > 0 then
	   self.counts = true
	   self.fires = 0
	end

end

function ENT:Think()
	self:CheckEntityExist()
	if self.enable == true && self:GetDisableCrouch() == 0 then
	    self:CheckNextDelay(self:GetTime(),self:GetMinTime(),self:GetMaxTime())
		if CurTime() >= self.nextfire then
		    striders = ents.FindByClass("npc_strider")
		    for _, strider in pairs(striders) do
		        if strider:GetName() == self:GetStrider() then
				    if self.crouch == false then
					    strider:Fire("crouch")
				    else
				     	strider:Fire("stand")
				    end
			   	    if self.counts == true then
			       		self.fires = self.fires + 1
			       		if self.fires == self:GetCounts() then
				    		self.enable = false
				    		self.fires = 0
				    		self.firsttime = true
			       		end
			   	    end
				    
		        end
		    end	
		    if self.crouch == false then
			    self.crouch = true
		    else
	            self.crouch = false
		    end
		    self.nextfire = nextfiretime(self:GetTime(),self:GetMinTime(),self:GetMaxTime())
	    end	
	end
	if self:GetExplode() == 1 then
		 striders = ents.FindByClass("npc_strider")
		 for _, strider in pairs(striders) do
		   if strider:GetName() == self:GetStrider() then
			if strider:Health() <= 40 then
			   
			   local bar = ents.Create("env_shake")
				bar:SetPos(strider:GetPos())
				bar:SetKeyValue("amplitude","8")
				bar:SetKeyValue("radius","4000")
				bar:SetKeyValue("duration","0.75")
				bar:SetKeyValue("frequency","128")
				bar:Fire( "StartShake", 0, 0 )
			   local blargity = EffectData()
				blargity:SetStart(strider:GetPos())
				blargity:SetOrigin(strider:GetPos())
				blargity:SetScale(50)
				sound.Play("weapons/strider_buster/strider_buster_detonate.wav",strider:GetPos(),500,100,1)
				sound.Play("ambient/explosions/explode_3.wav",strider:GetPos(),500,100,1)
				util.Effect("HelicopterMegaBomb", blargity)
				util.Effect("ThumperDust", blargity)
				util.Effect("Explosion", blargity)
				local mygibs = ents.Create("gib_spawner")
				if IsValid(mygibs) then
					mygibs:SetPos(strider:GetPos())
					mygibs:SetBloodType(2)
					mygibs:SetMode(0)
					mygibs:SetGibSkin(1)
					mygibs:Spawn()
				end
				strider:Fire("explode")
			   self:OnRemove()
			end
		   end
		 end
	end
	if self:GetDisableCrouch() == 1 && self.setdisablecrouch == true then
		 striders = ents.FindByClass("npc_strider")
		 for _, strider in pairs(striders) do
		   if strider:GetName() == self:GetStrider() then
			   strider:Fire("disablecrouch")
			   self.setdisablecrouch = false
		   end
		 end
	end
end

function ENT:CheckEntityExist()
	self.founds = 0
	striders = ents.FindByClass("npc_strider")
	for _, strider in pairs(striders) do
		if strider:GetName() == self:GetStrider() then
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

function ENT:CheckNextDelay(time,min,max)
	if self.firsttime == true then
		self.nextfire = nextfiretime(time,min,max)
		self.firsttime = false
	end
end

function nextfiretime(time,min,max)
  if time > 0 then
	nextfire = CurTime() + time
  else
	nextfire = CurTime() + math.random(min,max)
  end
return nextfire
end



function stridercrouchfunction( pl, ent, disablecrouch ) 
	if disablecrouch == 0 then	
	  ent.enable = true
	else
	  pl:PrintMessage(HUD_PRINTTALK, "La Strider especificada tiene prohibido agacharse")
	end
end

function striderstandfunction( pl, ent )
	ent.enable = false
end

function ENT:MyRestore()
	self:BindingNumpads(self.plyIndex)
	if self:GetCounts() > 0 then
	   self.counts = true
	   self.fires = 0
	end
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
		self.Keypad1 = numpad.OnDown(EntPly, self.key1, "stridercrouch", self, self:GetDisableCrouch())
	end
	if(self.key2) then
		self.Keypad2 = numpad.OnDown(EntPly, self.key2, "striderstand", self)
	end
end

function ENT:OnRemove()
	numpad.Remove(self.Keypad1)
	numpad.Remove(self.Keypad2)
    self:Remove()
end

numpad.Register("striderstand", striderstandfunction )
numpad.Register("stridercrouch", stridercrouchfunction )  