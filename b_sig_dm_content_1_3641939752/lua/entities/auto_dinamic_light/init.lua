--Source Code by TR@VIESO/Krinifes
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include('shared.lua')

function ENT:SetAmbSound( sound )
 	self.sound = sound
end

function ENT:Initialize()
	self:SetOn(true)
	self:InitActions()
end

function ENT:SetTableColors( colors )
	self.tablecolors = colors
	self:SetColor( Color(colors[0], colors[1], colors[2], 255) )
end

function ENT:SetmyOwner( pl )
	self.Owner = pl
end

function ENT:SetLightAlternate( number )
	self.alternate = number
end
	
function ENT:SetLightAlternateInterval( number )
	self.interval = number
end

function ENT:IsShining(boolean)
	self.IsShining = boolean
end

function ENT:Think()
	if self:GetOn() == true then
		if self.SoundLoop && !self.SoundLoop:IsPlaying() then
			if self.sound == 1 then
				self.SoundLoop:PlayEx(40,100)
			elseif self.sound == 2 then
				self.SoundLoop:PlayEx(60,100)
			elseif self.sound == 3 then
				self.SoundLoop:PlayEx(100,100)
			end
		end
		if self.nextsound != nil then
			if self.nextsound <= CurTime() then
				if self.SoundLoop && self.SoundLoop:IsPlaying() then
					self.SoundLoop:Stop()
				end
				if self.SoundLoop then
					if self.sound == 4 then
					self.SoundLoop:PlayEx(60,100)
					self.nextsound = CurTime() + 42.1
				elseif self.sound == 5 then

					self.SoundLoop:PlayEx(60,100)
					self.nextsound = CurTime() + 10.1
				elseif self.sound == 6 then
					self.SoundLoop:PlayEx(60,100)
					self.nextsound = CurTime() + 17.1
				elseif self.sound == 7 then
					self.SoundLoop:PlayEx(60,100)
					self.nextsound = CurTime() + 26.5
				end
				end
				
			end
		end
		if self.alternate == 1 || self.alternate == 2 then
			if self.nextchange < CurTime() then
				if self.alternate == 1 then
					local colors = self:GetColor()
					local r = colors.r
					local g = colors.g
					local b = colors.b
					local a = colors.a
					if r == 0 && g == 0 && b == 0 then
						self:SetColor( Color(self.tablecolors[0], self.tablecolors[1], self.tablecolors[2], 255) )
						colors = self:GetColor()
						r = colors.r
						g = colors.g
						b = colors.b
						a = colors.a
					end
					if self.nextcolor == 2 then
						if r < self.tablecolors[3] then
							if r + 3 > self.tablecolors[3] then
								r = r + 1
							else
								r = r + 3
							end
						elseif r > self.tablecolors[3] then
							if r - 3 < self.tablecolors[3] then
								r = r - 1
							else
								r = r - 3
							end
						else
							self.redready = true
						end

						if g < self.tablecolors[4] then
							if g + 3 > self.tablecolors[4] then
								g = g + 1
							else
								g = g + 3
							end
						elseif g > self.tablecolors[4] then
							if g - 3 < self.tablecolors[4] then
								g = g - 1
							else
								g = g - 3
							end
						else
							self.greenready = true
						end

						if b < self.tablecolors[5] then
							if b + 3 > self.tablecolors[5] then
								b = b + 1
							else
								b = b + 3
							end
						elseif b > self.tablecolors[5] then
							if b - 3 < self.tablecolors[5] then
								b = b - 1
							else
								b = b - 3
							end
						else
							self.blueready = true
						end
					else
						if r < self.tablecolors[0] then
							if r + 3 > self.tablecolors[0] then
								r = r + 1
							else
								r = r + 3
							end
						elseif r > self.tablecolors[0] then
							if r - 3 < self.tablecolors[0] then
								r = r - 1
							else
								r = r - 3
							end
						else
							self.redready = true
						end

						if g < self.tablecolors[1] then
							if g + 3 > self.tablecolors[1] then
								g = g + 1
							else
								g = g + 3
							end
						elseif g > self.tablecolors[1] then
							if g - 3 < self.tablecolors[1] then
								g = g - 1
							else
								g = g - 3
							end
						else
							self.greenready = true
						end

						if b < self.tablecolors[2] then
							if b + 3 > self.tablecolors[2] then
								b = b + 1
							else
								b = b + 3
							end
						elseif b > self.tablecolors[2] then
							if b - 3 < self.tablecolors[2] then
								b = b - 1
							else
								b = b - 3
							end
						else
							self.blueready = true
						end
					end
					self:SetColor(Color(r, g, b, a))
					if self.redready && self.greenready && self.blueready then
						self.nextchange = CurTime() + self.interval
						if self.nextcolor == 2 then
							self.nextcolor = 1
						else
							self.nextcolor = 2
						end
						self.redready = false
						self.greenready = false
						self.blueready = false
					end
				else
					if self.nextcolor == 2 then
						self:SetColor( Color(self.tablecolors[3], self.tablecolors[4], self.tablecolors[5], 255 ))
						self.nextcolor = 1
					else
						self:SetColor( Color(self.tablecolors[0], self.tablecolors[1], self.tablecolors[2], 255 ))
						self.nextcolor = 2
					end
					self.nextchange = CurTime() + self.interval
				end
			end
		else
			local colors = self:GetColor()
			local r = colors.r
			local g = colors.g
			local b = colors.b
			local a = colors.a
			if r == 0 && g == 0 && b == 0 then
				self:SetColor( Color(self.tablecolors[0], self.tablecolors[1], self.tablecolors[2], 255 ))
			end
		end
	else
		self:SetColor(Color(0, 0, 0, 0))
		self.nextcolor = 2
		self.redready = false
		self.greenready = false
		self.blueready = false
		self.nextchange = CurTime()
	end
end

function ENT:OnRemove()
	if self.SoundLoop then
		if self.SoundLoop:IsPlaying() then
			self.SoundLoop:Stop()
		end
	end
	numpad.Remove(self.Keypad1) 
    self:Remove()
end

function ENT:MyRestore()
	self:ResetClientVars()
	self:InitActions()
	self:BindingNumpads(self.plyIndex)
end

function ENT:ResetClientVars()
	self:SetLightSize(self.myLightSize)
	self:SetBrightness(self.myBrightness)
	self:SetGlow(self.myGlow)
	self:SetGlowSize(self.myGlowSize)
	self:SetGlowIntensity(self.myGlowIntensity)
end

function ENT:InitActions()
	if self.sound != 0 then
		self.nextsound = nil
		if self.sound == 1 then
			self.SoundLoop = CreateSound(self, "ambient/fire/fire_small_loop2.wav")
			self.SoundLoop:PlayEx(40,100)
		elseif self.sound == 2 then
			self.SoundLoop = CreateSound(self, "ambient/fire/fire_med_loop1.wav")
			self.SoundLoop:PlayEx(60,100)
		elseif self.sound == 3 then
			self.SoundLoop = CreateSound(self, "ambient/fire/fire_big_loop1.wav")
			self.SoundLoop:PlayEx(80,100)
		elseif self.sound == 4 then
			self.SoundLoop = CreateSound(self, "sirens/siren_police.mp3")
			self.SoundLoop:PlayEx(60,100)
			//self:EmitSound("sirens/siren_police.mp3",75,110)
			self.nextsound = CurTime() + 42.1
		elseif self.sound == 5 then
			self.SoundLoop = CreateSound(self, "sirens/siren_aliendefence.mp3")
			self.SoundLoop:PlayEx(60,100)
			//self:EmitSound("sirens/siren_aliendefence.mp3",75,100)
			self.nextsound = CurTime() + 10.2
		elseif self.sound == 6 then
			self.SoundLoop = CreateSound(self, "sirens/siren_ambulance.mp3")
			self.SoundLoop:PlayEx(60,100)
			//self:EmitSound("sirens/siren_ambulance.mp3",75,100)
			self.nextsound = CurTime() + 17.1
		elseif self.sound == 7 then
			self.SoundLoop = CreateSound(self, "sirens/siren_Firetruck.mp3")
			self.SoundLoop:PlayEx(100,100)
			//self:EmitSound("sirens/siren_Firetruck.mp3",75,100)
			self.nextsound = CurTime() + 26.5
		end
	end
	if self.alternate == 1 || self.alternate == 2 then
		self.nextchange = CurTime() + self.interval
		self.nextcolor = 2
		if self.alternate == 1 then
			self.redready = false
			self.greenready = false
			self.blueready = false
		end
	end

	local dist = 0
	local parent = nil
	for k,v in pairs(ents.FindInSphere(self:GetPos(),2)) do
		if (v:GetClass() == "prop_physics" || v:GetPhysicsObject():IsValid()) && dist < v:GetPos():Distance(self:GetPos()) then
			dist = v:GetPos():Distance(self:GetPos())
			parent = v
			//print("Parent detectado: ", v:GetModel())
		end
	end
	if IsValid(parent) then
		//print("Parent elejido: ", parent:GetModel())
		self:SetParent(parent)
	end

	if self.IsShining then
		self:SetOn(true) 
	else
		self:SetOn(false) 
		if self.SoundLoop then
			if self.SoundLoop:IsPlaying() then
				self.SoundLoop:Stop()
			end
		end
		if self.nextsound != nil then
			self.nextsound = 0
		end
	end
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
		self.Keypad1 = numpad.OnDown(EntPly, self.key1, "toggle", self)
	end
end

function togglefunction( pl, ent )	
	if ent:GetOn() == true then
		ent:SetOn(false) 
		ent.IsShining = false
		if ent.SoundLoop then
			if ent.SoundLoop:IsPlaying() then
				ent.SoundLoop:Stop()
			end
		end
		if ent.nextsound != nil then
			ent.nextsound = 0
		end
	else
		ent:SetOn(true) 
		ent.IsShining = true
	end    
end

numpad.Register("toggle", togglefunction )