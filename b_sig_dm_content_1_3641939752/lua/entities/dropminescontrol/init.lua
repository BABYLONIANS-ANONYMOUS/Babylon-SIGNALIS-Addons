--Source Code by TR@VIESO/Krinifes
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()
	self:SetModel("models/props_c17/streetsign004e.mdl")
	self:PhysicsInit(SOLID_VPHYSICS);
	self:SetMoveType(MOVETYPE_VPHYSICS);
	self:SetSolid	(SOLID_VPHYSICS);

	self.minesactive = false
	self.foundentity = false
	self.firsttime = true
	self.mines = self:CheckMinesNumber(self:GetMines(),self:GetMinMines(),self:GetMaxMines())
	self.launching = false

	if self:GetCounts() > 0 then
	   self.counts = true
	   self.fires = 0
	end
end

function ENT:Think()
	self:CheckEntityExist()
	if self:GetDefaultInterval() == 0 then
	  if self.minesactive == true then
	     dropships = ents.FindByClass("npc_combinedropship")
	     for _, dropship in pairs(dropships) do
	         if dropship:GetName() == self:GetDropship() then
		    self:CheckNextDelay(self:GetTime(),self:GetMinTime(),self:GetMaxTime())
		    if CurTime() >= self.nextfire then	
			   dropship:Fire("dropmines", 1)
			   self.dropshipaux = dropship
			   self.launching = true
			   self.minecount = 1
			   self.nextmine = CurTime() + self:GetInterval()

		   	   self.nextfire = nextfiretime(self:GetTime(),self:GetMinTime(),self:GetMaxTime())

		   	   if self.counts == true then
		       		self.fires = self.fires + 1
		       		if self.fires == self:GetCounts() then
			    		self.minesactive = false
			    		self.fires = 0
			    		self.firsttime = true
		       		end
		   	   end
		    end
		 end
	     end		
	  end
	  if self.launching == true && CurTime() >= self.nextmine && self.minecount < self.mines then
			  self.dropshipaux:Fire("dropmines", 1)
			  self.nextmine = CurTime() + self:GetInterval()
			  self.minecount = self.minecount +1
	  elseif self.minecount == self.mines then
		          self.launching = false
			  self.mines = self:CheckMinesNumber(self:GetMines(),self:GetMinMines(),self:GetMaxMines())
	  end
	else
	  if self.minesactive == true then
	     dropships = ents.FindByClass("npc_combinedropship")
	     for _, dropship in pairs(dropships) do
	         if dropship:GetName() == self:GetDropship() then
		    self:CheckNextDelay(self:GetTime(),self:GetMinTime(),self:GetMaxTime())
		    if CurTime() >= self.nextfire then	
			   dropship:Fire("dropmines", self.mines)

		   	   self.nextfire = nextfiretime(self:GetTime(),self:GetMinTime(),self:GetMaxTime())
			   self.mines = self:CheckMinesNumber(self:GetMines(),self:GetMinMines(),self:GetMaxMines())
		   	   if self.counts == true then
		       		self.fires = self.fires + 1
		       		if self.fires == self:GetCounts() then
			    		self.minesactive = false
			    		self.fires = 0
			    		self.firsttime = true
		       		end
		   	   end
		    end
		 end
	     end		
	  end
	end
end

function ENT:CheckEntityExist()
	self.founds = 0
	dropships = ents.FindByClass("npc_combinedropship")
	for _, dropship in pairs(dropships) do
		if dropship:GetName() == self:GetDropship() then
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
	if self.firsttime == true then
		self.nextfire = CurTime()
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


function ENT:CheckMinesNumber(mines,minmines,maxmines)
  if mines > 0 then
	minesnumber = mines
  else
	minesnumber = math.random(minmines,maxmines)
  end
return minesnumber
end


function fireminesfunction( pl, ent ) 
	ent.minesactive = true
end

function fireminesofffunction( pl, ent )
	ent.minesactive = false
end

function ENT:OnRemove()
	numpad.Remove(self.Keypad1)
	numpad.Remove(self.Keypad2)
    self:Remove()
end

function ENT:MyRestore()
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
		self.Keypad1 = numpad.OnDown(EntPly, self.key1, "firemines", self)
	end
	if(self.key2) then
		self.Keypad2 = numpad.OnDown(EntPly, self.key2, "fireminesoff", self)
	end
end

numpad.Register("firemines", fireminesfunction )
numpad.Register("fireminesoff", fireminesofffunction )