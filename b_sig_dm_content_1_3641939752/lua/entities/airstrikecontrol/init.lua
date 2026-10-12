--Source Code by TR@VIESO/Krinifes
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()
	self:SetModel("models/props_c17/streetsign004e.mdl")
	self:PhysicsInit(SOLID_VPHYSICS);
	self:SetMoveType(MOVETYPE_VPHYSICS);
	self:SetSolid	(SOLID_VPHYSICS);

	self.gunship = self:GetGunship()
	if self:GetTargetPlayer() == 0 then
	   self.target = self:GetTargetName()
	end
	if self:GetPercent() > 0 then
	   self.againslaser = true
	   self.nohealthactivate = true
	else
	   self.laseractive = false
	end

	self.foundentity = false
	self.firsttime = true

	if self:GetCounts() > 0 then
	   self.counts = true
	   self.fires = 0
	end
end

function ENT:Think()
	self:CheckEntityExist()
	if self:GetPercent() == 0 then
	  	if self.laseractive == true then
	    	gunships = ents.FindByClass("npc_combinegunship")
	    	for _, gunship in pairs(gunships) do
	       		if gunship:GetName() == self.gunship then
		  			self:CheckNextDelay(self:GetTime(),self:GetMinTime(),self:GetMaxTime())
		  			if CurTime() >= self.nextfire then
				   		if self:GetTargetPlayer() == 1 then
		  					self:CheckPlayerTargets()
				   		end
				   		if self:GetTargetPlayer() == 0 then
				   			gunship:Fire("dogroundattack", self.target)
				   		else
							gunship:Fire("dogroundattack", tostring(playertarget))
				   		end
			     	   	self.nextfire = nextfiretime(self:GetTime(),self:GetMinTime(),self:GetMaxTime())

			     	   	if self.counts == true then
			       			self.fires = self.fires + 1
			       			if self.fires == self:GetCounts() then
					    		self.laseractive = false
					    		self.fires = 0
					    		self.firsttime = true
				       		end
			     	   	end
		  			end
		        end
		    end
		end
	else
	  	gunships = ents.FindByClass("npc_combinegunship")
	  	for _, gunship in pairs(gunships) do
			if gunship:GetName() == self.gunship then
			    if self.nohealthactivate == true then
			        self:CalculateHealthPercent(gunship)
					self.nohealthactivate = false
			    end
		        if (gunship:Health() <= self.healthactivate && self.againslaser == true) then
		   			self:CheckNextDelay(self:GetTime(),self:GetMinTime(),self:GetMaxTime())
					if CurTime() >= self.nextfire then
					   	if self:GetTargetPlayer() == 1 then
			  				self:CheckPlayerTargets()
					   	end
					   	if self:GetTargetPlayer() == 0 then
					   		gunship:Fire("dogroundattack", self.target)
					   	else
							gunship:Fire("dogroundattack", tostring(playertarget))
						end
					end
				    self.nextfire = nextfiretime(self:GetTime(),self:GetMinTime(),self:GetMaxTime())

				   	if self.counts == true then
				       	self.fires = self.fires + 1
				       	if self.fires == self:GetCounts() then
					    	self.againslaser = false
					    	self.fires = 0
					    	self.firsttime = true
				       	end
				   	end
		   		end
			end
	  	end
	end
end

function ENT:CalculateHealthPercent(gunship)
	self.healthactivate = (self:GetPercent() * gunship:Health())/100
end

function ENT:CheckPlayerTargets()
	for _, p in pairs(player:GetAll()) do
		p:SetName(tostring(playertarget))
	end
end

function ENT:CheckEntityExist()
	self.founds = 0
	gunships = ents.FindByClass("npc_combinegunship")
	for _, gunship in pairs(gunships) do
		if gunship:GetName() == self:GetGunship() then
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
    if self:GetPercent() == 0 then
		if self.firsttime == true then
			self.nextfire = nextfiretime(time,min,max)
			self.firsttime = false
		end
    else
		if self.firsttime == true then
			self.nextfire = CurTime()
			self.firsttime = false
		end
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

function firelaserfunction( pl, ent ) 
	ent.laseractive = true 
end

function firelaserofffunction( pl, ent )
	ent.laseractive = false 
end

function ENT:OnRemove()
	numpad.Remove(self.Keypad1)
	numpad.Remove(self.Keypad2)
    self:Remove()
end

function ENT:MyRestore()
	self.gunship = self:GetGunship()
	if self:GetTargetPlayer() == 0 then
	   self.target = self:GetTargetName()
	end
	if self:GetPercent() > 0 then
	   self.againslaser = true
	   self.nohealthactivate = true
	else
	   self.laseractive = false
	end

	self.foundentity = false
	self.firsttime = true

	if self:GetCounts() > 0 then
	   self.counts = true
	   self.fires = 0
	end
	self:BindingNumpads(self.plyIndex)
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
		self.Keypad1 = numpad.OnDown(EntPly, self.key1, "firelaser", self)
	end
	if(self.key2) then
		self.Keypad2 = numpad.OnDown(EntPly, self.key2, "firelaseroff", self)
	end
end
numpad.Register("firelaser", firelaserfunction )
numpad.Register("firelaseroff", firelaserofffunction )
