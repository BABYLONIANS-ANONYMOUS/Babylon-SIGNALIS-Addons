--Source Code by TR@VIESO/Krinifes
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()
	self:SetModel("models/props_c17/streetsign004f.mdl")
	self:PhysicsInit(SOLID_VPHYSICS);
	self:SetMoveType(MOVETYPE_VPHYSICS);
	self:SetSolid	(SOLID_VPHYSICS);

	if self:GetFastShots() == 1 || self:GetExtendedShots() == 1 then
		self.fastshots = false
		self.fastoff = false
		self.fastactivate = false
	    self.againsfasts = true
	  	self.firsttimefast = true
	  	self.fastblock = false
	  	self.nohealthactivateforfast = true
		if self:GetTimeOnFastShots() == 0 || self:GetTimeOffFastShots() == 0 then
			self.disablefasttime = true
			self.fastcounts = false
		else
		    if self:GetCountsFastShots() > 0 then
				self.fastcounts = true
		    else
				self.fastcounts = false
		    end
			self.fastfires = 0
		end
	end
	
	if self:GetDeadlyShots() == 1 then
		self.deadlyshots = false
		self.deadlyoff = false
		self.deadlyactivate = false
		self.againsdeadlys = true
		self.firsttimedeadly = true
		self.deadlyblock = false
		self.nohealthactivatefordeadly = true
		if self:GetTimeOnDeadlyShots() == 0 || self:GetTimeOffDeadlyShots() == 0 then
			self.disabledeadlytime = true
			self.deadlycounts = false
		else
		    if self:GetCountsDeadlyShots() > 0 then
				self.deadlycounts = true
		    else
				self.deadlycounts = false
		    end
			self.deadlyfires = 0
		end
	end

	if self:GetBombing() == 1 then
	  	self.bombing = false
	  	self.bombingoff = false
	  	self.bombingactivate = false
	  	self.againsbombing = true
	  	self.firsttimebombing = true
	  	self.bombingblock = false
	  	self.nohealthactivateforbombing = true
	  	if self:GetTimeOnBombing() == 0 || self:GetTimeOffBombing() == 0 then
			self.disablebombingtime = true
			self.bombingcounts = false
	  	else
	    	if self:GetCountsBombing() > 0 then
				self.bombingcounts = true
	      	else
				self.bombingcounts = false
	      	end
			self.bombingfires = 0
	 	end
	end
	self.foundentity = false
end

function ENT:Think()
    self:CheckEntityExist()
    if self:GetFastShots() == 1 || self:GetExtendedShots() == 1 then
		if self:GetPercentFastShots() == 0 then
			if self.fastshots == true || self.fastoff == true then
		   		helicopters = ents.FindByClass("npc_helicopter")
	     	   	for _, helicopter in pairs(helicopters) do
	            	if helicopter:GetName() == self:GetHelicopter() then
			  			self:CheckFirstTimeDelay(1)
		    	  		if CurTime() >= self.nextfirefast then
							self:ExecuteCommands(1, helicopter)
							if self.fastoff == true && self.fastactivate == false then 
								self.fastoff = false
			 				end
							if self.disablefasttime == true && self.fastactivate == true then
								self.fastshots = false
							else
		   	          			if self.fastcounts == true then
		       						self.fastfires = self.fastfires + 1
		       						if self.fastfires == self:GetCountsFastShots() then
			    						self.fastshots = false
			    						self.fastfires = 0
			    						self.firsttimefast = true
		       						end
		   	          			end
							end
			  			end	
		       		end
		   		end
			end
		else
	    	if self.fastblock == false then
				helicopters = ents.FindByClass("npc_helicopter")
	     		for _, helicopter in pairs(helicopters) do
	            	if helicopter:GetName() == self:GetHelicopter() then
			  			if self.nohealthactivateforfast == true then
		        			self:CalculateHealthPercent(helicopter,1)
							self.nohealthactivateforfast = false
		    	  		end
			  			if helicopter:Health() <= self.healthactivatefast && self.againsfasts == true then
			    			self:CheckFirstTimeDelay(1)
		    	    		if CurTime() >= self.nextfirefast then
								self:ExecuteCommands(1, helicopter)
								if self.disablefasttime == true && self.fastactivate == true then
									self.fastblock = true
								else
									if self.fastcounts == true then
		       							self.fastfires = self.fastfires + 1
		       							if self.fastfires == self:GetCountsFastShots() then
											self.againsfasts = false
			    							self.fastfires = 0
			    							self.firsttimefast = true
		       							end
		   	        				end
								end
			    			end
			  			end	
		       		end
				end
	    	end
		end
   	end
   	if self:GetDeadlyShots() == 1  then
		if self:GetPercentDeadlyShots() == 0 then
			if self.deadlyshots == true || self.deadlyoff == true then
		   		helicopters = ents.FindByClass("npc_helicopter")
	     	   	for _, helicopter in pairs(helicopters) do
	            	if helicopter:GetName() == self:GetHelicopter() then
			  			self:CheckFirstTimeDelay(2)
		    			if CurTime() >= self.nextfiredeadly then
							self:ExecuteCommands(2, helicopter)
							if self.deadlyoff == true && self.deadlyactivate == false then 
								self.deadlyoff = false
			 				end
							if self.disabledeadlytime == true && self.deadlyactivate == true then
								self.deadlyshots = false
							else
				 	 			if self.deadlycounts == true then
		       						self.deadlyfires = self.deadlyfires + 1
		       						if self.deadlyfires == self:GetCountsDeadlyShots() then
			    						self.deadlyshots = false
			    						self.deadlyfires = 0
			    						self.firsttimedeadly = true
		       						end
		   	        			end
							end
				  		end	
		        	end
		   		end
			end
		else
	    	if self.deadlyblock == false then
				helicopters = ents.FindByClass("npc_helicopter")
	     		for _, helicopter in pairs(helicopters) do
	            	if helicopter:GetName() == self:GetHelicopter() then
			  			if self.nohealthactivatefordeadly == true then
		        			self:CalculateHealthPercent(helicopter,2)
							self.nohealthactivatefordeadly = false
		    	  		end
			  			if helicopter:Health() <= self.healthactivatedeadly && self.againsdeadlys == true then
			    			self:CheckFirstTimeDelay(2)
		    	    		if CurTime() >= self.nextfiredeadly then
								self:ExecuteCommands(2, helicopter)
								if self.disabledeadlytime == true && self.deadlyactivate == true then
									self.deadlyblock = true
								else
		   	          				if self.deadlycounts == true then
		       							self.deadlyfires = self.deadlyfires + 1
		       							if self.deadlyfires == self:GetCountsDeadlyShots() then
											self.againsdeadlys = false
			    							self.deadlyfires = 0
			    							self.firsttimedeadly = true
		       							end
		   	          				end
								end
			    			end
			  			end	
		       		end
				end
	    	end
		end
   	end
   	if self:GetBombing() == 1  then
		if self:GetPercentBombing() == 0 then
			if self.bombing == true || self.bombingoff == true then
			   	helicopters = ents.FindByClass("npc_helicopter")
		     	for _, helicopter in pairs(helicopters) do
		            if helicopter:GetName() == self:GetHelicopter() then
						self:CheckFirstTimeDelay(3)
				    	if CurTime() >= self.nextfirebombing then
							self:ExecuteCommands(3, helicopter)
							if self.bombingoff == true && self.bombingactivate == false then 
								self.bombingoff = false
						 	end
							if self.disablebombingtime == true && self.bombingactivate == true then
								self.bombing = false
							else
				  				if self.bombingcounts == true then
		       						self.bombingfires = self.bombingfires + 1
		       						if self.bombingfires == (self:GetCountsBombing()*2) then
			    						self.bombing = false
			    						self.bombingfires = 0
			    						self.firsttimebombing = true
		       						end
		   	    			    end
							end
			  			end	
		       		end
		   		end
			end
		else
		    if self.bombingblock == false then
				helicopters = ents.FindByClass("npc_helicopter")
		     	for _, helicopter in pairs(helicopters) do
		            if helicopter:GetName() == self:GetHelicopter() then
						if self.nohealthactivateforbombing == true then
			        		self:CalculateHealthPercent(helicopter,3)
							self.nohealthactivateforbombing = false
			    		end
				  		if helicopter:Health() <= self.healthactivatebombing && self.againsbombing == true then
				    		self:CheckFirstTimeDelay(3)
			    	    	if CurTime() >= self.nextfirebombing then
								self:ExecuteCommands(3, helicopter)
								if self.disablebombingtime == true && self.bombingactivate == true then
									self.bombingblock = true
								else
						  			if self.bombingcounts == true then
			       						self.bombingfires = self.bombingfires + 1
			       						if self.bombingfires == (self:GetCountsBombing()*2) then
											self.againsbombing = false
				    						self.bombingfires = 0
				    						self.firsttimebombing = true
			       						end
			   	        			end
								end
				    		end
				  		end	
			       	end
				end
		    end
		end
   	end
end

function ENT:CalculateHealthPercent(helicopter,parameter)
	if parameter == 1 then
		self.healthactivatefast = (self:GetPercentFastShots() * helicopter:Health())/100
	elseif parameter == 2 then
		self.healthactivatedeadly = (self:GetPercentDeadlyShots() * helicopter:Health())/100
	elseif parameter == 3 then
		self.healthactivatebombing = (self:GetPercentBombing() * helicopter:Health())/100
	end
end

function ENT:ExecuteCommands(type,helicopter)
	if type == 1 then
		if self.fastactivate == true then
			helicopter:Fire("startnormalshooting")
			self.fastactivate = false
		else
			if self:GetFastShots() == 1 then
				helicopter:Fire("startfastshooting")
			end
			if self:GetExtendedShots() == 1 then
				helicopter:Fire("startlongcycleshooting")
			end
			self.fastactivate = true
		end
		self.nextfirefast = self:NextFireTime(self:GetTimeOnFastShots(),self:GetTimeOffFastShots(),self.fastactivate)
	elseif type == 2 then
		if self.deadlyactivate == true then
			helicopter:Fire("disabledeadlyshooting")
			self.deadlyactivate = false
		else
			helicopter:Fire("enabledeadlyshooting")
			self.deadlyactivate = true
		end
		self.nextfiredeadly = self:NextFireTime(self:GetTimeOnDeadlyShots(),self:GetTimeOffDeadlyShots(),self.deadlyactivate)   	        		
	elseif type == 3 then
		if self.bombingactivate == true then
			helicopter:Fire("stopcarpetbombing")
			self.bombingactivate = false
		else
			helicopter:EmitSound("npc/attack_helicopter/aheli_megabomb_siren1.wav", 500, 100)
			helicopter:Fire("startcarpetbombing")
			self.bombingactivate = true
		end
		self.nextfirebombing = self:NextFireTime(self:GetTimeOnBombing(),self:GetTimeOffBombing(),self.bombingactivate)   	    		    
	end
end

function ENT:CheckEntityExist()
	self.founds = 0
	helicopters = ents.FindByClass("npc_helicopter")
	for _, helicopter in pairs(helicopters) do
		if helicopter:GetName() == self:GetHelicopter() then
			self.founds = self.founds +1
			if self.foundentity == false then
				self.foundentity = true
				if self:GetBombsConfig() == 1 then
					helicopter:Fire("startbombexplodeoncontact")
				end
			end
		end
	end
	if self.foundentity == true && self.founds == 0 then
		self:Remove()
	end
end

function ENT:CheckFirstTimeDelay(value)
   	if value == 1 then
		if self.firsttimefast == true then
			self.nextfirefast = CurTime()
			self.firsttimefast = false
		end
   	elseif value == 2 then
		if self.firsttimedeadly == true then
			self.nextfiredeadly = CurTime()
			self.firsttimedeadly = false
		end
   	elseif value == 3 then
		if self.firsttimebombing == true then
			self.nextfirebombing = CurTime()
			self.firsttimebombing = false
		end
   	end
end

function ENT:NextFireTime(timeon,timeoff,activate)
  	if activate == true then
		nextfire = CurTime() + timeon
  	else
		nextfire = CurTime() + timeoff
 	end
	return nextfire
end



function helionfastshotsfunction( pl, ent ) 
	ent.fastshots = true
end

function heliofffastshotsfunction( pl, ent, percentfast )
	ent.fastshots = false
	if percentfast == 0 then
		ent.fastoff = true
	end
end

function heliondeadlyshotsfunction( pl, ent ) 
	ent.deadlyshots = true
end

function helioffdeadlyshotsfunction( pl, ent, percentdeadly )
	ent.deadlyshots = false
	if percentdeadly == 0 then
		ent.deadlyoff = true
	end
end

function helionbombingfunction( pl, ent ) 
	ent.bombing = true
end

function helioffbombingfunction( pl, ent, percentbombing )
	ent.bombing = false
	if percentbombing == 0 then
		ent.bombingoff = true
	end
end

function ENT:OnRemove()
	numpad.Remove(self.Keypad1)
	numpad.Remove(self.Keypad2)
	numpad.Remove(self.Keypad3)
	numpad.Remove(self.Keypad4)
	numpad.Remove(self.Keypad5)
	numpad.Remove(self.Keypad6)
    self:Remove()
end

function ENT:MyRestore()
	self:BindingNumpads(self.plyIndex);
end

function ENT:BindingNumpads(plyIndex, key1, key2, key2percent, key3, key4, key4percent, key5, key6, key6percent)
	if(!self.plyIndex) then
		self.plyIndex = plyIndex
	end

	if(key1) then
		self.key1 = key1
	end

	if(key2) then
		self.key2 = key2
		self.key2percent = key2percent
	end

	if(key3) then
		self.key3 = key3
	end

	if(key4) then
		self.key4 = key4
		self.key4percent = key4percent
	end

	if(key5) then
		self.key5 = key5
	end

	if(key6) then
		self.key6 = key6
		self.key6percent = key6percent
	end

	local EntPly = player.GetByID(plyIndex)
	self.Keypad1 = numpad.OnDown(EntPly, self.key1, "onfastshots", self)
	self.Keypad2 = numpad.OnDown(EntPly, self.key2, "offfastshots", self, self.key2percent)
	self.Keypad3 = numpad.OnDown(EntPly, self.key3, "ondeadlyshots", self)
	self.Keypad4 = numpad.OnDown(EntPly, self.key4, "offdeadlyshots", self, self.key4percent)
	self.Keypad5 = numpad.OnDown(EntPly, self.key5, "onbombing", self)
	self.Keypad6 = numpad.OnDown(EntPly, self.key6, "offbombing", self, self.key6percent)
end

numpad.Register("onfastshots", helionfastshotsfunction )
numpad.Register("offfastshots", heliofffastshotsfunction )
numpad.Register("ondeadlyshots", heliondeadlyshotsfunction )
numpad.Register("offdeadlyshots", helioffdeadlyshotsfunction )
numpad.Register("onbombing", helionbombingfunction )
numpad.Register("offbombing", helioffbombingfunction )