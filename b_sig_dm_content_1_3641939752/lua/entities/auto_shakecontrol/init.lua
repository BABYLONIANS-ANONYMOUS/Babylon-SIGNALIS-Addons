--Source Code by TR@VIESO/Krinifes
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()
	self:SetModel("models/props_junk/PopCan01a.mdl")
	self:PhysicsInit(SOLID_VPHYSICS);
	self:SetMoveType(MOVETYPE_VPHYSICS);
	self:SetSolid(SOLID_VPHYSICS);

	self:InitActions()
end

function ENT:InitActions()
	self.Firstime = true
	self.SpecialSound = false
	self.SpecialSoundTimeForShake = 0
	self.SpecialSoundTimerCount = 0
	self.SpecialSoundPlaying = false
	self.nexteffect = CurTime()
	self.myplayers = {}

	if self:GetExplosionSound() == 16 || self:GetExplosionSound() == 17 || self:GetExplosionSound() == 18 then
		self.SpecialSound = true
		if self:GetExplosionSound() == 16 then
			self.SpecialSoundTimeForShake = 2.2
		elseif self:GetExplosionSound() == 17 then
			self.SpecialSoundTimeForShake = 5.5
		else
			self.SpecialSoundTimeForShake = 6.2
		end
	end
end

function ENT:Think()
	if self:GetActivateRange() == 1 then
		players = player:GetAll()
		for _,v in pairs(players) do
			if v:IsPlayer() then
				
				if (self:GetCiclerMode() == 1 && self.nexteffect <= CurTime()) || self.Firstime == true then
					if self.SpecialSoundTimeForShake == 0 && self:GetPos():Distance(v:GetPos()) <= self:GetRange() then
						local shake = ents.Create("env_shake")
					    shake:SetPos(v:GetPos())
	            		shake:SetKeyValue("amplitude",self:GetAmplitude())
		     			shake:SetKeyValue("radius",self:GetRadius())
		     			shake:SetKeyValue("duration",self:GetDuration())
		 				shake:SetKeyValue("frequency",self:GetFrequency())
		    			local flags = 1 + 4 + 8 + 16
		     			shake:SetKeyValue("spawnflags", flags)
						if self:GetExplosionSound() != 0 then
							self:PlayExplosion(self:GetExplosionSound(),v)
						end
						shake:Fire( "StartShake", 0, 0 )
		     			shake:Remove()
						if self.Firstime == true then
							self.Firstime = false
						end
						if self:GetCiclerMode() == 1 then
							self.nexteffect = CurTime() + math.random(self:GetCiclerIntervalMin(),self:GetCiclerIntervalMax())
						end
					else
						if !self.SpecialSoundPlaying && self:GetPos():Distance(v:GetPos()) <= self:GetRange() then
							self:PlayExplosion(self:GetExplosionSound(),v)
							table.insert(self.myplayers,v)
						 	self.SpecialSoundPlaying = true
						 	self.SpecialSoundTimerCount = CurTime() + self.SpecialSoundTimeForShake
						elseif self.SpecialSoundTimerCount <= CurTime() && self.SpecialSoundPlaying then
							
							local execute = false
							for l,j in pairs(self.myplayers) do
								if v == j then
									execute = true
									self.myplayers[l] = nil
									break
								end
							end

							if execute then
								local shake = ents.Create("env_shake")
							    shake:SetPos(v:GetPos())
			            		shake:SetKeyValue("amplitude",self:GetAmplitude())
				     			shake:SetKeyValue("radius",self:GetRadius())
				     			shake:SetKeyValue("duration",self:GetDuration())
				 				shake:SetKeyValue("frequency",self:GetFrequency())
				    			local flags = 1 + 4 + 8 + 16
				     			shake:SetKeyValue("spawnflags", flags)
								shake:Fire( "StartShake", 0, 0 )
				     			shake:Remove()
				     		end
							
							if self.Firstime == true then
								self.Firstime = false
							end
							if self:GetCiclerMode() == 1 then
								self.nexteffect = CurTime() + math.random(self:GetCiclerIntervalMin(),self:GetCiclerIntervalMax())
							end
							self.SpecialSoundPlaying = false
						end
					end
				end
			end
		end
	else
		if (self:GetCiclerMode() == 1 && self.nexteffect <= CurTime() && self.activate == true) || (self.Firstime == true && self.activate == true) then
			players = player:GetAll()
			for k,v in pairs(players) do
				if self.SpecialSoundTimeForShake == 0 then
					local shake = ents.Create("env_shake")
					shake:SetPos(v:GetPos())
	           		shake:SetKeyValue("amplitude",self:GetAmplitude())
		     		shake:SetKeyValue("radius",self:GetRadius())
		   			shake:SetKeyValue("duration",self:GetDuration())
		 			shake:SetKeyValue("frequency",self:GetFrequency())
		    		local flags = 1 + 4 + 8 + 16
		     		shake:SetKeyValue("spawnflags", flags)
					if self:GetExplosionSound() != 0 then
							self:PlayExplosion(self:GetExplosionSound(),v)
					end
					shake:Fire( "StartShake", 0, 0 )
		     		shake:Remove()

					if self.Firstime == true then
						self.Firstime = false
					end
					if self:GetCiclerMode() == 1 then
						self.nexteffect = CurTime() + math.random(self:GetCiclerIntervalMin(),self:GetCiclerIntervalMax())
					end
				else
					if !self.SpecialSoundPlaying then
						self:PlayExplosion(self:GetExplosionSound(),v)
					 	self.SpecialSoundPlaying = true
					 	self.SpecialSoundTimerCount = CurTime() + self.SpecialSoundTimeForShake
					elseif self.SpecialSoundTimerCount <= CurTime() && self.SpecialSoundPlaying then
						local shake = ents.Create("env_shake")
					    shake:SetPos(v:GetPos())
		           		shake:SetKeyValue("amplitude",self:GetAmplitude())
			    		shake:SetKeyValue("radius",self:GetRadius())
			    		shake:SetKeyValue("duration",self:GetDuration())
			 			shake:SetKeyValue("frequency",self:GetFrequency())
			    		local flags = 1 + 4 + 8 + 16
			    		shake:SetKeyValue("spawnflags", flags)
						shake:Fire( "StartShake", 0, 0 )
			     		shake:Remove()
						if self.Firstime == true then
							self.Firstime = false
						end
						if self:GetCiclerMode() == 1 then
							self.nexteffect = CurTime() + math.random(self:GetCiclerIntervalMin(),self:GetCiclerIntervalMax())
						end
						self.SpecialSoundPlaying = false
					end
				end
			end
		end
	end
end

function ENT:PlayExplosion(sound,player)
	if sound == 1 then
		player:EmitSound("ambient/explosions/citadel_end_explosion1.wav",100,100)
	elseif sound == 2 then
		local ExplosionsSounds = {"ambient/explosions/exp1.wav",
									"ambient/explosions/exp2.wav",
									"ambient/explosions/exp3.wav",
									"ambient/explosions/exp4.wav"}
		local Result = ExplosionsSounds[math.random(1,4)]
		player:EmitSound(Result,100,100)
	elseif sound == 3 then
		player:EmitSound("ambient/explosions/explode_1.wav",100,100)
	elseif sound == 4 then
		player:EmitSound("ambient/explosions/explode_2.wav",100,100)
	elseif sound == 5 then
		player:EmitSound("ambient/explosions/explode_3.wav",100,100)
	elseif sound == 6 then
		player:EmitSound("ambient/explosions/explode_4.wav",100,100)
	elseif sound == 7 then
		local ExplosionsSounds = {"ambient/explosions/explode_5.wav",
									"ambient/explosions/explode_6.wav"}
		local Result = ExplosionsSounds[math.random(1,2)]
		player:EmitSound(Result,100,100)
	elseif sound == 8 then
		player:EmitSound("ambient/explosions/explode_7.wav",100,100)
	elseif sound == 9 then
		local ExplosionsSounds = {"ambient/explosions/explode_8.wav",
									"ambient/explosions/explode_9.wav"}
		local Result = ExplosionsSounds[math.random(1,2)]
		player:EmitSound(Result,100,100)
	elseif sound == 10 then
		local ExplosionsSounds = {"ambient/levels/labs/electric_explosion1.wav",
									"ambient/levels/labs/electric_explosion2.wav",
									"ambient/levels/labs/electric_explosion3.wav",
									"ambient/levels/labs/electric_explosion4.wav",
									"ambient/levels/labs/electric_explosion5.wav"}
		local Result = ExplosionsSounds[math.random(1,5)]
		player:EmitSound(Result,100,100)
	elseif sound == 11 then
		player:EmitSound("npc/combine_gunship/gunship_explode2.wav",100,100)
	elseif sound == 12 then
		player:EmitSound("npc/env_headcrabcanister/explosion.wav",100,100)
	elseif sound == 13 then
		player:EmitSound("npc/roller/mine/rmine_explode_shock1.wav",100,100)
	elseif sound == 14 then
		local ExplosionsSounds = {"weapons/explode3.wav",
									"weapons/explode4.wav",
									"weapons/explode5.wav"}
		local Result = ExplosionsSounds[math.random(1,3)]
		player:EmitSound(Result,100,100)
	elseif sound == 15 then
		local ExplosionsSounds = {"weapons/mortar/mortar_explode1.wav",
									"weapons/mortar/mortar_explode2.wav",
									"weapons/mortar/mortar_explode3.wav"}
		local Result = ExplosionsSounds[math.random(1,3)]
		player:EmitSound(Result,100,100)
	elseif sound == 16 then
		player:EmitSound("bigexplosion_jairo.wav",500,100)
	elseif sound == 17 then
		player:EmitSound("jet.mp3",500,100)
	elseif sound == 18 then
		player:EmitSound("bunker_misslle.wav",500,100)
	end
end

function startshakes( pl, ent )
	ent.activate = true
	if ent.Firstime == false then
		ent.Firstime = true
	end
end

function stopshakes( pl, ent )
	ent.activate = false
end

function ENT:OnRemove()
    self:Remove()
end

function ENT:MyRestore()
	self:InitActions()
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
	self.Keypad1 = numpad.OnDown(EntPly, self.key1, "onshake", self)
	self.Keypad2 = numpad.OnDown(EntPly, self.key2, "offshake", self)
end

numpad.Register("onshake", startshakes )
numpad.Register("offshake", stopshakes )