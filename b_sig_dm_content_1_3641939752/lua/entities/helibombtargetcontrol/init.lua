--Source Code by TR@VIESO/Krinifes
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()
	self:SetModel("models/props_c17/streetsign004e.mdl")
	self:PhysicsInit(SOLID_VPHYSICS);
	self:SetMoveType(MOVETYPE_VPHYSICS);
	self:SetSolid	(SOLID_VPHYSICS);

	self.helicopter = self:GetHelicopter()
	if self:GetTargetPlayer() == 0 then
	   self.target = self:GetTarget()
	end
	if self:GetPercent() > 0 then
	   self.againsbomb = true
	   self.nohealthactivate = true
	else
	   self.bombsactive = false
	end
	self.foundentity = false
	self.firsttime = true
	self.bombs = self:CheckBombsNumber(self:GetBombs(),self:GetMinBombs(),self:GetMaxBombs())
	self.launching = false

	if self:GetCounts() > 0 then
	   self.counts = true
	   self.fires = 0
	end
end

function ENT:Think()
	self:CheckEntityExist()
	if self:GetPercent() == 0 then
	  if self.bombsactive == true then
	     helicopters = ents.FindByClass("npc_helicopter")
	     for _, helicopter in pairs(helicopters) do
	        if helicopter:GetName() == self.helicopter then
		   self:CheckNextDelay(self:GetTime(),self:GetMinTime(),self:GetMaxTime())
		   if CurTime() >= self.nextfire then
			  if self:GetTargetPlayer() == 1 then
	  			self:CheckPlayerTargets()
			  end
			  if self:GetTargetPlayer() == 0 then
			     helicopter:Fire("dropbombattargetalways", self.target)
			  else
			     helicopter:Fire("dropbombattargetalways", tostring(playertarget))
			  end
			  self.helicopteraux = helicopter
			  self.launching = true
			  self.bombcount = 1
			  self.nextbomb = CurTime() + self:GetInterval()

		   	  self.nextfire = nextfiretime(self:GetTime(),self:GetMinTime(),self:GetMaxTime())

		   	  if self.counts == true then
		       		self.fires = self.fires + 1
		       		if self.fires == self:GetCounts() then
			    		self.bombsactive = false
			    		self.fires = 0
			    		self.firsttime = true
		       		end
		   	  end
		   end
		end
	     end
	  end
	else
	   helicopters = ents.FindByClass("npc_helicopter")
	   for _, helicopter in pairs(helicopters) do
		if helicopter:GetName() == self.helicopter then
		    if self.nohealthactivate == true then
		        self:CalculateHealthPercent(helicopter)
			self.nohealthactivate = false
		    end
	            if helicopter:Health() <= self.healthactivate && self.againsbomb == true then
			self:CheckNextDelay(self:GetTime(),self:GetMinTime(),self:GetMaxTime())
			if CurTime() >= self.nextfire then
			  if self:GetTargetPlayer() == 1 then
	  			self:CheckPlayerTargets()
			  end
			  if self:GetTargetPlayer() == 0 then
			     	helicopter:Fire("dropbombattargetalways", self.target)
			  else
			     	helicopter:Fire("dropbombattargetalways", tostring(playertarget))
			  end
			  self.helicopteraux = helicopter
			  self.launching = true
			  self.bombcount = 1
			  self.nextbomb = CurTime() + self:GetInterval()

		   	  self.nextfire = nextfiretime(self:GetTime(),self:GetMinTime(),self:GetMaxTime())

		   	  if self.counts == true then
		             self.fires = self.fires + 1
		             if self.fires == self:GetCounts() then
			        self.againsbomb = false
			        self.fires = 0
			        self.firsttime = true
		             end
		          end
		        end
		    end
		end
	   end	
	end
	if self.launching == true && CurTime() >= self.nextbomb && self.bombcount < self.bombs then
			  if self:GetTargetPlayer() == 0 then
			     self.helicopteraux:Fire("dropbombattargetalways", self.target)
			  else
			     self.helicopteraux:Fire("dropbombattargetalways", tostring(playertarget))
			  end
			  self.nextbomb = CurTime() + self:GetInterval()
			  self.bombcount = self.bombcount +1
	elseif self.bombcount == self.bombs then
		          self.launching = false
			  self.bombs = self:CheckBombsNumber(self:GetBombs(),self:GetMinBombs(),self:GetMaxBombs())
	end
end

function ENT:CalculateHealthPercent(helicopter)
	self.healthactivate = (self:GetPercent() * helicopter:Health())/100
end

function ENT:CheckEntityExist()
	self.founds = 0
	helicopters = ents.FindByClass("npc_helicopter")
	for _, helicopter in pairs(helicopters) do
		if helicopter:GetName() == self:GetHelicopter() then
			self.founds = self.founds +1
			if self.foundentity == false then
			   self.foundentity = true
			end
		end
	end
	if self.foundentity == true && self.founds == 0 then
		self:Remove()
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

function ENT:CheckPlayerTargets()
	for _, p in pairs(player:GetAll()) do
		p:SetName(tostring(playertarget))
	end
end

function ENT:CheckBombsNumber(bombs,minbombs,maxbombs)
  if bombs > 0 then
	bombsnumber = bombs
  else
	bombsnumber = math.random(minbombs,maxbombs)
  end
return bombsnumber
end

function firebombstargetfunction( pl, ent ) 
	ent.bombsactive = true 
end

function firebombstargetofffunction( pl, ent )
	ent.bombsactive = false 
end

function ENT:OnRemove()
	numpad.Remove(self.Keypad1)
	numpad.Remove(self.Keypad2)
    self:Remove()
end

function ENT:MyRestore()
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
	self.Keypad1 = numpad.OnDown(EntPly, self.key1, "firebombstarget", self)
	self.Keypad2 = numpad.OnDown(EntPly, self.key2, "firebombstargetoff", self)
end

numpad.Register("firebombstargetoff", firebombstargetofffunction )
numpad.Register("firebombstarget", firebombstargetfunction )