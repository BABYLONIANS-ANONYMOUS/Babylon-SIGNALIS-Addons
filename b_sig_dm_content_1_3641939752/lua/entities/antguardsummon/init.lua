--Source Code by TR@VIESO/Krinifes
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()
    self.tblmyentity = {}
    self.Entity:SetModel("models/blackout.mdl")
	self.unburrow = false
	self.unburrowed = false
	self.firtstime = true
	self.nextbark = 0
	self.time = CurTime() + 0.5
	self.CreatingGuardTime = 0
end

function ENT:Think()
    for _, ent in pairs(self.tblmyentity) do 
		if !IsValid(ent) then 
		    self.tblmyentity[_] = nil
		    self:OnRemove()
		end 
    end

    if(self.CreatingGuardTime != 0 && self.CreatingGuardTime < CurTime()) then
    	if(self.mode == 2) then
    		self:UnBurrowAntGuard(false,false,true)
    	else
    		self:UnBurrowAntGuard(true,true,false)
    	end
    	self.CreatingGuardTime = 0
    end

    if self:GetActivateRange() == 1 then
		if self.unburrowed == true && CurTime() >= self.nextbark then
			local tracedata = {}
			tracedata.start = self.myantguard:GetPos()
			tracedata.endpos = self.myantguard:GetPos() + self.myantguard:GetUp()*-300
			tracedata.filter = self.myantguard
			local trace = util.TraceLine(tracedata)
			if trace.MatType == MAT_SAND then
				//print("llamando antlions por comando de TRATools")
				self.myantguard:Fire("summonedantliondied", 20)
			end
			self.nextbark = CurTime() + 7
		end
		if self.unburrowed || self.CreatingGuardTime != 0 then return end
		for _, v in pairs(ents.FindInSphere(self:GetPos() + Vector(0,0,50), self:GetRangeAlert())) do
			if self:GetPlayersOnly() == 0 then
				if v && IsValid( v ) && CurTime() > self.time && v:GetClass() != "npc_antlionguard" && v:GetClass() != "npc_antlion" && v:GetClass() != "npc_antlion_worker" && v:GetClass() != "npc_antlion_grub" && v:GetClass() != "npc_combine_camera" && v:GetClass() != "npc_clawscanner" && v:GetClass() != "combine_mine" && v:GetClass() != "npc_combinedropship" && v:GetClass() != "npc_combinegunship" && v:GetClass() != "npc_barnacle" && v:GetClass() != "npc_helicopter" && v:GetClass() != "npc_crow" && v:GetClass() != "npc_pigeon" && v:GetClass() != "npc_seagull" && v:GetClass() != "npc_manhack" && v:GetClass() != "npc_cscanner" && (v:IsNPC() || v:IsPlayer()) then
						self:CreateAntGuard()
						self.mode = 1
				end
			else
				if v and IsValid( v ) and v:IsPlayer() && CurTime() > self.time then
					self:CreateAntGuard()
					self.mode = 1
				end
			end
		end
    else
		if self.unburrow == true && self.firtstime == true && CurTime() > self.time && self.CreatingGuardTime == 0 then
			self:CreateAntGuard()
			self.mode = 2
		end
		if self.firtstime == false && CurTime() >= self.nextbark then
			self.myantguard:Fire("summonedantliondied", 20)
			self.nextbark = CurTime() + 7
		end
    end
end

function ENT:UnBurrowAntGuard(unburrowed, firtstime, setTime)
	self.myantguard:Fire( "unburrow", "", 0 )
	self.myantguard:Fire("summonedantliondied", 3)
	self.unburrowed = unburrowed
	self.firtstime = firtstime
	if(setTime) then
		self.nextbark = CurTime() + 7
	end
end

function ENT:CreateAntGuard()
  	self.CreatingGuardTime = CurTime() + 1
  	self.myantguard = ents.Create("npc_antlionguard")
  	self.myantguard:SetPos(self:GetPos() +Vector(0,0,50))
  	self.myantguard:SetAngles(Angle(0,self:GetAngles().y + 180,0))
  	self.myantguard:SetKeyValue( "startburrowed", "1" )
  	self.myantguard:SetKeyValue( "allowbark", "1" )
  	self.myantguard:SetNWBool("TRATool_AntlionGuard",true)
  	if self:GetModelAntGuard() == 1 || self:GetModelAntGuard() == 4 then
		self.myantguard:SetKeyValue( "spawnflags", "516" )
		self.myantguard:SetKeyValue( "incavern", "1" )
		if self:GetModelAntGuard() == 1 then
			self.myantguard:SetKeyValue( "cavernbreed", "1" )
		end
  	end
  	if self:GetModelAntGuard() == 2 then
		self.myantguard:SetKeyValue( "Skin", 3 )
	elseif self:GetModelAntGuard() == 3 then
		self.myantguard:SetKeyValue( "Skin", 4 )
	elseif self:GetModelAntGuard() == 4 then
		self.myantguard:SetKeyValue( "Skin", 2 )
	elseif self:GetModelAntGuard() == 5 then
		self.myantguard:SetKeyValue( "Skin", 6 )
	elseif self:GetModelAntGuard() == 6 then
		self.myantguard:SetKeyValue( "Skin", 5 )
  	end
  	self.myantguard:Spawn()
  	self.myantguard:Activate()
  	
  	if self:GetModelAntGuard() == 1 || self:GetModelAntGuard() == 4 then
		self.myantguard:SetMaxHealth(GetConVarNumber("sk_antlioncaveguard_health") || 3000)
		self.myantguard:SetHealth(GetConVarNumber("sk_antlioncaveguard_health") || 3000)
  	elseif self:GetModelAntGuard() == 5 || self:GetModelAntGuard() == 6 then
  		self.myantguard:SetMaxHealth(GetConVarNumber("sk_antlionguardblack_health") || 2500)
		self.myantguard:SetHealth(GetConVarNumber("sk_antlionguardblack_health") || 2500)
  	end

  	table.insert(self.tblmyentity, self.myantguard)
end

function unburrowsummonfunction( pl, ent )
	ent.unburrow = true    
end

function ENT:OnRemove()
      if IsValid(self.myantguard) then self.myantguard:Remove() end
      numpad.Remove(self.Keypad1)
      self:Remove()
end

function ENT:MyRestore()
	self.time = CurTime() + 0.5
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
		self.Keypad1 = numpad.OnDown(EntPly, self.key1, "unburrow", self)
	end
end

numpad.Register("unburrow", unburrowsummonfunction )