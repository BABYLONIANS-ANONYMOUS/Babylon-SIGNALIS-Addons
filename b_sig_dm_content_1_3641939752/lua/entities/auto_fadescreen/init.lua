--Source Code by TR@VIESO/Krinifes
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:Initialize()
	self:SetModel("models/props_junk/PopCan01a.mdl")
	self:PhysicsInit(SOLID_VPHYSICS);
	self:SetMoveType(MOVETYPE_VPHYSICS);
	self:SetSolid(SOLID_VPHYSICS);

	self.Firstime = true
	self.nexteffect = CurTime()
	self.PlayHeartbeat = false
	self.PlayBreathing = false
end

function ENT:Think()
	if self:GetActivateRange() == 1 then
		for _, v in pairs( ents.FindInSphere( self:GetPos(), self:GetRange()) ) do
			if v:IsPlayer() then
				if (self:GetCiclerMode() == 1 && self.nexteffect <= CurTime()) || self.Firstime == true then
					v:ScreenFade(SCREENFADE.IN, Color(self:GetRed(),self:GetGreen(),self:GetBlue(),self:GetAlpha()), self:GetTimeEffect(), self:GetTimeHold())
					if self:GetSoundTeleport() == 1 then
						local TeleportSounds = {"debris/beamstart1.wav",
												"debris/beamstart2.wav",
												"debris/beamstart7.wav"}
						local Result = TeleportSounds[math.random(1,3)]
						v:EmitSound(Result,100,100)
					end

					if self:GetSoundHeart() == 1 && self.PlayHeartbeat == false then
						if !self.HeartbeatLoop then
							self.HeartbeatLoop = CreateSound(v, "player/heartbeat1.wav")
						end
						self.HeartbeatLoop:Play()
						self.HeartbeatDuration = CurTime() + self:GetSoundHeartDuration()
						self.PlayHeartbeat = true
					end

					if self:GetSoundBreath() == 1 && self.PlayBreathing == false then
						if !self.BreathingLoop then
							self.BreathingLoop = CreateSound(v, "player/breathe1.wav")
						end
						self.BreathingLoop:Play()
						self.BreathingDuration = CurTime() + self:GetSoundBreathDuration()
						self.PlayBreathing = true
					end

					if self.Firstime == true then
						self.Firstime = false
					end
					if self:GetCiclerMode() == 1 then
						self.nexteffect = CurTime() + self:GetCiclerInterval()
					end
				end
			end
		end
	else
		if (self:GetCiclerMode() == 1 && self.nexteffect <= CurTime() && self.activate == true) || (self.Firstime == true && self.activate == true) then
			players = player:GetAll()
			for k,v in pairs(players) do 
				v:ScreenFade(SCREENFADE.IN, Color(self:GetRed(),self:GetGreen(),self:GetBlue(),self:GetAlpha()), self:GetTimeEffect(), self:GetTimeHold())
				if self:GetSoundTeleport() == 1 then
					local TeleportSounds = {"debris/beamstart1.wav",
											"debris/beamstart2.wav",
											"debris/beamstart7.wav"}
					local Result = TeleportSounds[math.random(1,3)]
					v:EmitSound(Result,100,100)
				end

				if self:GetSoundHeart() == 1 && self.PlayHeartbeat == false then
					if !self.HeartbeatLoop then
						self.HeartbeatLoop = CreateSound(v, "player/heartbeat1.wav")
					end
					self.HeartbeatLoop:Play()
					self.HeartbeatDuration = CurTime() + self:GetSoundHeartDuration()
					self.PlayHeartbeat = true
				end

				if self:GetSoundBreath() == 1 && self.PlayBreathing == false then
					if !self.BreathingLoop then
						self.BreathingLoop = CreateSound(v, "player/breathe1.wav")
					end
					self.BreathingLoop:Play()
					self.BreathingDuration = CurTime() + self:GetSoundBreathDuration()
					self.PlayBreathing = true
				end

				if self.Firstime == true then
					self.Firstime = false
				end
				if self:GetCiclerMode() == 1 then
					self.nexteffect = CurTime() + self:GetCiclerInterval()
				end
			end
		end
	end
	if self:GetSoundHeart() == 1 && self.PlayHeartbeat == true && self.HeartbeatDuration <= CurTime() then
		self.PlayHeartbeat = false
		self.HeartbeatLoop:Stop()
	end
	if self:GetSoundBreath() == 1 && self.PlayBreathing == true && self.BreathingDuration <= CurTime() then
		self.PlayBreathing = false
		self.BreathingLoop:Stop()
	end
end

function onfunction( pl, ent )
	ent.activate = true
	if ent.Firstime == false then
		ent.Firstime = true
	end
end

function offfunction( pl, ent )
	ent.activate = false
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
		self.Keypad1 = numpad.OnDown(EntPly, self.key1, "activate", self)
	end
	if(self.key2) then
		self.Keypad2 = numpad.OnDown(EntPly, self.key2, "desactivate", self)
	end
end

function ENT:OnRemove()
	if self:GetSoundHeart() == 1 && self.PlayHeartbeat == true then
		self.HeartbeatLoop:Stop()
	end
	if self:GetSoundBreath() == 1 && self.PlayBreathing == true then
		self.BreathingLoop:Stop()
	end
	numpad.Remove(self.Keypad1)
	numpad.Remove(self.Keypad2)
    self:Remove()
end

numpad.Register("activate", onfunction )
numpad.Register("desactivate", offfunction )