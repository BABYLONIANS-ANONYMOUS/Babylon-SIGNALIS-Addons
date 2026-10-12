--Source Code by TR@VIESO/Krinifes
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()
	self:SetModel("models/props_c17/streetsign004e.mdl")
	self:PhysicsInit(SOLID_VPHYSICS);
	self:SetMoveType(MOVETYPE_VPHYSICS);
	self:SetSolid(SOLID_VPHYSICS);
	self:InitActions()
end

function ENT:InitActions()
	self.strider = self:GetStrider()
	if self:GetTargetPlayer() == 0 then
	   self.target = self:GetTarget()
	end
	if self:GetPercent() > 0 then
	   self.againslaser = true
	   self.nohealthactivate = true
	else
	   self.cannonactive = false
	end

	self.bullsspawned = false
	self.bullseyetable = {}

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
		if self.cannonactive == true then
			self:CheckNextDelay(self:GetTime(),self:GetMinTime(),self:GetMaxTime())
		    if CurTime() >= self.nextfire then
			    striders = ents.FindByClass("npc_strider")
			    for _, strider in pairs(striders) do
					if strider:GetName() == self.strider then
				  		//print("encontro la strider")
				  		//print("disparando cannon de strider: ",strider)
						if self:GetTargetPlayer() == 1 then
			  				self:CheckPlayerTargets(strider)
					   	end
					   	if self:GetTargetPlayer() == 0 then
					   		strider:Fire("setcannontarget", self.target)
					   	else
							strider:Fire("setcannontarget", tostring(playertarget))
					   	end

				   	   	if self.counts == true then
				       		self.fires = self.fires + 1
				       		if self.fires == self:GetCounts() then
					    		self.cannonactive = false
					    		self.fires = 0
					    		self.firsttime = true
				       		end
				   	   	end
				  	end
				end
				self.nextfire = self:NextFireTime(self:GetTime(),self:GetMinTime(),self:GetMaxTime())
		    end		
		end
	else
	  	self:CheckNextDelay(self:GetTime(),self:GetMinTime(),self:GetMaxTime())
		if CurTime() >= self.nextfire then
		  	striders = ents.FindByClass("npc_strider")
		  	for _, strider in pairs(striders) do
				if strider:GetName() == self.strider then
				    if self.nohealthactivate == true then
				        self:CalculateHealthPercent(strider)
						self.nohealthactivate = false
				    end
			        if (strider:Health() <= self.healthactivate && self.againslaser == true) then
				   		if self:GetTargetPlayer() == 1 then
		  					self:CheckPlayerTargets(strider)
				   		end
				   		if self:GetTargetPlayer() == 0 then
				   			strider:Fire("setcannontarget", self.target)
				   		else
							strider:Fire("setcannontarget", tostring(playertarget))
				   		end 	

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
		  	self.nextfire = self:NextFireTime(self:GetTime(),self:GetMinTime(),self:GetMaxTime())
		end
	end

	if self.bullsspawned == true then
		for _, bull in pairs(self.bullseyetable) do
		   	if bull.bullslifetime <= CurTime() then
		   		//print("borrando un bullseye: ", bull)
		   		bull:Remove()
		   		self.bullseyetable[_] = nil 
		   	end
	    end
	    if table.Count(self.bullseyetable) == 0 then
	    	self.bullsspawned = false
	    	//print("ya no hay ningun bullseye")
	    end
	end
end

function ENT:CalculateHealthPercent(strider)
	self.healthactivate = (self:GetPercent() * strider:Health())/100
end

function ENT:CheckPlayerTargets(strider)
	for _, p in pairs(player:GetAll()) do
		if strider:Visible(p) then
			local objetive = ents.Create("npc_bullseye")
			objetive:SetPos(p:GetPos())
			objetive:SetAngles(self:GetAngles())
			objetive:SetKeyValue( "spawnflags", "131072")
			objetive:SetModel("models/blackout.mdl")
			objetive:Spawn()
		    objetive:Activate()
			objetive:SetSolid(0)
			objetive:SetName(tostring(playertarget))
			objetive.bullslifetime = CurTime() + 5
			table.insert(self.bullseyetable,objetive)
			//print("creando bullseye: ", objetive)
		end
	end
	self.bullsspawned = true
end

function ENT:RemovePlayerTargets()
	for _, bull in pairs(self.bullseyetable) do
	   bull:Remove()
	   self.bullseyetable[_] = nil 
    end
	self.bullsspawned = false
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
    if self:GetPercent() == 0 then
		if self.firsttime == true then
			self.nextfire = self:NextFireTime(time,min,max)
			self.firsttime = false
			//print("CheckNextDelay nextfire es: ", CurTime() - self.nextfire )
		end
    else
		if self.firsttime == true then
			self.nextfire = CurTime()
			self.firsttime = false
		end
    end

end

function ENT:NextFireTime(time,min,max)
	//print("entro a nextfire (time,min,max): ",time," ",min," ",max)
	if time > 5 then
		nextfire = CurTime() + time
	else
		nextfire = CurTime() + math.random(min,max)
	end
  	//print("nextfire es: ", CurTime() - nextfire)
	return nextfire
end

function firecannonfunction( pl, ent ) 
	ent.cannonactive = true 
end

function firecannonofffunction( pl, ent )
	ent.cannonactive = false 
end

function ENT:MyRestore()
	self:BindingNumpads(self.plyIndex)
	self:InitActions()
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
		self.Keypad1 = numpad.OnDown(EntPly, self.key1, "firecannon", self)
	end
	if(self.key2) then
		self.Keypad2 = numpad.OnDown(EntPly, self.key2, "firecannonoff", self)
	end
end

function ENT:OnRemove()
	self:RemovePlayerTargets()
	numpad.Remove(self.Keypad1)
	numpad.Remove(self.Keypad2)
    self:Remove()
end

numpad.Register("firecannon", firecannonfunction )
numpad.Register("firecannonoff", firecannonofffunction )