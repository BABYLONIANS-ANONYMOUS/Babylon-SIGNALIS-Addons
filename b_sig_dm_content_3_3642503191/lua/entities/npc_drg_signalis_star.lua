if not DrGBase then return end -- return if DrGBase isn't installed
ENT.Base = "drgbase_nextbot" -- DO NOT TOUCH (obviously)

-- Misc --
ENT.PrintName = "Corrupted STAR"
ENT.Category = "Signalis"
ENT.Models = {"models/signalis/monsters/star.mdl"}
ENT.BloodColor = BLOOD_COLOR_MECH
ENT.CollisionBounds = Vector(12, 12, 100)
ENT.DefaultRelationship=D_HT
ENT.RagdollOnDeath = false

ENT.Acceleration = 999
ENT.Deceleration = 999

ENT.SpawnHealth = 1500
ENT.SightRange = 350
ENT.SightFOV = 90

ENT.RangeAttackRange = 0
ENT.MeleeAttackRange = 26
ENT.ReachEnemyRange = 26
ENT.AvoidEnemyRange = 0

ENT.Factions = {"FACTION_SIGNAILS_MONSTERS"}

ENT.AttackAnim = {"attack"}

--ENT.UseWalkframes = true
ENT.UseWalkframes = false
ENT.RunSpeed = 60
ENT.WalkSpeed = 30

ENT.RunAnimation = "walk_agressive"
ENT.WalkAnimation = "walk_calm"
ENT.IdleAnimation = "idle"

ENT.DownAnim = "death"
ENT.StandAnim = "stand up shield"
ENT.DyingAnim = "silly moves"

-- Detection --
ENT.EyeBone = "bip_head"
ENT.EyeOffset = Vector(0, 0, 0)

-- Possession --
ENT.PossessionEnabled = true
ENT.PossessionMovement = POSSESSION_MOVE_1DIR
ENT.PossessionViews = {
	{
		offset = Vector(0, 0, 40),
		distance = 100
	},
	{
		offset = Vector(7.5, 0, 0),
		distance = 0,
		eyepos = true
	}
}
ENT.PossessionBinds = {
	[IN_ATTACK] = {{
		coroutine = true,
		onkeydown = function(self)
			self:OnMeleeAttack()
		end
	}}
}

ENT.IsSignalisNPC=true
ENT.IdleSND="signalis/monsters/star_idle.wav"

if SERVER then
	--function ENT:EyePos()
	--	return self:GetBonePosition(self:LookupBone(self.EyeBone))
	--end
	function ENT:CustomThink()
		if !self:IsPossessed()and !self:IsAIDisabled()and(self:HasEnemy()or self.Alert)and !self:IsDead()then
			local e=self:GetEnemy()
			if !self.Alert or(self:IsInRange(e,self.SightRange*2.5)and self:Visible(e))then
				self.Alert=e:GetPos()
			else
				if !self:IsInRange(self.Alert,30)then
					self:ClearPatrols()
					if IsValid(e)then
						self:LoseEntity(e)
					else
						local result=self:FollowPath(self.Alert)
						if result=="stuck" or result=="reached" or result=="unreachable" then
							self.Alert=nil
						end
					end
				else
					self:AddPatrolPos(self:RandomPos(1500))self.Alert=nil
				end
			end
		end
	end
	function ENT:OnSound(ent, sound)
		if !self:HasEnemy()and !self:IsPossessed()and IsValid(ent)and !self:IsAlly(ent)then
			ent=ent:GetPos()
			self:ClearPatrols()
			if self.Alert then self.Alert=ent return end
			self:CallInCoroutine(function()self:FaceTo(ent)end)
			self:Timer(math.random(9,25)/9,function()
				if !self:HasEnemy()and !self.Alert and !self:IsPossessed()then
					self.Alert=self.Alert or ent
				end
			end)
		end
	end
	local function HandleSound(ent, sound)
		if #DrGBase.GetNextbots() == 0 then return end
		sound.Pos = sound.Pos or ent:GetPos()
		--[[local attenuation = SNDLVL_TO_ATTN(sound.SoundLevel)
		local distance = ((2*SOUND_NORMAL_CLIP_DIST)/attenuation*sound.Volume)/2]]
		local distance = math.pow(sound.SoundLevel/2, 2)*sound.Volume/2
		for i, nextbot in ipairs(DrGBase.GetNextbots()) do
			if ent == nextbot and !ent.IsSignalisNPC then continue end
			if nextbot:IsAIDisabled() then continue end
			if nextbot:IsDeaf() then continue end
			local mult = nextbot:VisibleVec(sound.Pos) and 1 or 0.5
			if (distance*nextbot:GetHearingCoefficient()*mult)^2 >= nextbot:GetRangeSquaredTo(sound.Pos) then
				nextbot:Timer(0, nextbot.OnSound, ent, sound)
			end
		end
	end
	local function HandleSound_Signalis(ent, sound)
		if #DrGBase.GetNextbots() == 0 then return end
		sound.Pos = sound.Pos or ent:GetPos()
		--[[local attenuation = SNDLVL_TO_ATTN(sound.SoundLevel)
		local distance = ((2*SOUND_NORMAL_CLIP_DIST)/attenuation*sound.Volume)/2]]
		local distance = math.pow(sound.SoundLevel/2, 2)*sound.Volume
		--print(distance)
		for i, nextbot in ipairs(DrGBase.GetNextbots()) do
			if ent == nextbot and ent.IsSignalisNPC then continue end
			if nextbot:IsAIDisabled() then continue end
			if nextbot:IsDeaf() then continue end
			local mult = nextbot:VisibleVec(sound.Pos) and 1 or 0.5
			if (distance*nextbot:GetHearingCoefficient()*mult)^2 >= nextbot:GetRangeSquaredTo(sound.Pos) then
				nextbot:Timer(0, nextbot.OnSound, ent, sound)
			end
		end
	end
	local EnableHearing = GetConVar("drgbase_ai_hearing")
	hook.Add("EntityEmitSound", "DrGBaseNextbotHearing", function(sound)
		if not EnableHearing:GetBool()then return end
		if not IsValid(sound.Entity)then return end
		local ent=sound.Entity
		if ent:IsPlayer()then
			HandleSound(ent, sound)
		elseif ent:IsVehicle()then
			local driver = ent:GetDriver()
			if IsValid(driver) and driver:IsPlayer() then
				HandleSound(driver, sound)
			end
		end
	end)
	local function IsCreature(ent)
		if IsValid(ent)and(ent:IsPlayer()or ent:IsNextBot()or ent:IsNPC())then
			return true
		end
	end
	hook.Add("EntityEmitSound", "DrGBaseNextbotHearingSignalis", function(sound)
		if not EnableHearing:GetBool()then return end
		if not IsValid(sound.Entity)then return end
		local ent=sound.Entity
		if IsCreature(ent)and !ent.IsSignalisNPC then
			if(ent:IsNextBot()or ent:IsNPC())and !ent.Alert then
				HandleSound_Signalis(ent, sound)
			end
		elseif ent:IsVehicle()then
			local driver = ent:GetDriver()
			if IsValid(driver)and driver:IsPlayer()then
				HandleSound_Signalis(driver, sound)
			end
		elseif IsCreature(ent:GetOwner())or IsCreature(ent:GetPhysicsAttacker())then
			HandleSound_Signalis(ent, sound)
		end
	end)
	function ENT:CustomInitialize()
		self:SetBodygroup(1,math.random(0,1))
		self:SetBodygroup(2,math.random(0,1))
		self:SetBodygroup(3,math.random(0,1))
		self:SetBodygroup(4,math.random(0,1))
		self:EmitSound(self.IdleSND)
		if self:GetBodygroup(3)>0 then
			self:SequenceEvent("attack_shield",{.3},function()
				self:Attack({damage=40,range=self.MeleeAttackRange,type=DMG_SLASH,delay=0,radius=60},
				function(self,hit)
					if #hit>0 then
						for _,h in pairs(hit)do
							if isentity(hit)and hit:Health()<=0 then return end
							h:EmitSound("npc/zombie/claw_strike3.wav")
						end
					else
						self:EmitSound("signalis/monsters/arar_swing.ogg")
					end
				end)
			end)
			self:SequenceEvent("attack",{.3},function()
				self:Attack({damage=40,range=self.MeleeAttackRange,type=DMG_SLASH,delay=0,radius=60},
				function(self,hit)
					if #hit>0 then
						for _,h in pairs(hit)do
							if isentity(hit)and hit:Health()<=0 then return end
							h:EmitSound("npc/zombie/claw_strike3.wav")
						end
					else
						self:EmitSound("signalis/monsters/arar_swing.ogg")
					end
				end)
			end)
		else
			self:SequenceEvent("attack_shield",{.3},function()
				self:Attack({damage=75,range=self.MeleeAttackRange,type=DMG_SLASH,delay=0,radius=60},
				function(self,hit)
					if #hit>0 then
						for _,h in pairs(hit)do
							if isentity(hit)and hit:Health()<=0 then return end
							h:EmitSound("signalis/monsters/star_taser.wav")
						end
					else
						self:EmitSound("signalis/monsters/arar_swing.ogg")
					end
				end)
			end)
			self:SequenceEvent("attack",{.3},function()
				self:Attack({damage=75,range=self.MeleeAttackRange,type=DMG_SLASH,delay=0,radius=60},
				function(self,hit)
					if #hit>0 then
						for _,h in pairs(hit)do
							if isentity(hit)and hit:Health()<=0 then return end
							h:EmitSound("signalis/monsters/star_taser.wav")
						end
					else
						self:EmitSound("signalis/monsters/arar_swing.ogg")
					end
				end)
			end)
		end
		if self:GetBodygroup(4)==0 then
			self.Shield=true
			self.RunAnimation="walk_agressive_shield"
			self.DownAnim="death shield"
			self.DyingAnim="silly moves shield"
			self.StandAnim="stand up shield"
			self.AttackAnim={"attack_shield"}
		end
		self:SequenceEvent("walk_calm",{.4,1},function()self:EmitFootstep()end)
		self:SequenceEvent("walk_agressive",{.4,.9},function()self:EmitFootstep()end)
		self:SequenceEvent("walk_agressive_shield",{.4,1},function()self:EmitFootstep()end)
		self:SequenceEvent("walk_agressive_shield_up",{.4,.9},function()self:EmitFootstep()end)
	end
	local function CallOnAnimChange(self, old, new)
		return self:OnAnimChange(self:GetSequenceName(old), self:GetSequenceName(new))
	end
	local function ResetSequence(self, seq)
		local len = self:SetSequence(seq)
		self:ResetSequenceInfo()
		self:SetCycle(0)
		return len
	end
	function ENT:PlaySequenceAndWait(seq, rate, callback,c)
		if self._DrGBaseDisablePSAW then return end
		if isstring(seq) then seq = self:LookupSequence(seq)
		elseif not isnumber(seq) then return end
		if seq == -1 then return end
		local current = self:GetSequence()
		self.IsPlayingSeq=true
		if seq == self:GetSequence() or CallOnAnimChange(self, current, seq) ~= false then
			self._DrGBasePlayingAnimation = seq
			ResetSequence(self, seq)
			self:SetPlaybackRate(rate or 1)
			local now = CurTime()
			local lastCycle = -1
			while seq == self:GetSequence() do
				local cycle = self:GetCycle()
				if lastCycle > cycle then break end
				if lastCycle == cycle and cycle == 1 then break end
				lastCycle = cycle
				if isfunction(callback) then
					self._DrGBaseDisablePSAW = true
					local res = callback(self, cycle)
					self._DrGBaseDisablePSAW = false
					if res or(!c and !self.IsPlayingSeq)then break end
				end
				self:YieldCoroutine(false)
			end
			self.IsPlayingSeq=false
			self._DrGBasePlayingAnimation = nil
			self:Timer(0, function()
				self:UpdateAnimation()
				self:UpdateSpeed()
			end)
			return CurTime() - now
		end
	end
	function ENT:PlaySequence(seq, rate, callback,c)
		if isstring(seq) then seq = self:LookupSequence(seq)
		elseif not isnumber(seq) then return end
		if seq == -1 then return end
		rate = isnumber(rate) and rate or 1
		if self._DrGBaseCurrentGestures[seq] then return end
		local duration = self:SequenceDuration(seq)/rate
		local layerID = self:AddGestureSequence(seq)
		if layerID == -1 then return 0 end
		self._DrGBaseCurrentGestures[seq] = true
		self:SetLayerPlaybackRate(layerID, rate)
		self.IsPlayingSeq=true
		coroutine.DrG_Create(function()
			local lastCycle = 0
			while IsValid(self) do
				local cycle = self:GetLayerCycle(layerID)
				if cycle < lastCycle and !c then break end
				--if cycle == lastCycle and cycle == 1 then break end
				self:_PlaySequenceEvents(seq, cycle, lastCycle)
				if not isfunction(callback) or
				not callback(self, cycle, layerID)or self.IsPlayingSeq or c then
					lastCycle = cycle
					coroutine.yield()
				else break end
			end
			if IsValid(self) then
				self._DrGBaseCurrentGestures[seq] = nil
			end
		end)
		self.IsPlayingSeq=false
		return duration
	end
	function ENT:OnMeleeAttack(enemy)
		--self:EmitSound("Zombie.Attack")
		self:PlaySequenceAndWait(self.AttackAnim[math.random(#self.AttackAnim)],1,self.FaceEnemy)
	end
	function ENT:HPPercent(n)n=n or 0
	return math.Clamp(self:Health()/self:GetMaxHealth()+n,0,1)end
	function ENT:OnTakeDamage(d,h,hw)
		--print(hw)
		local dt=d:GetDamageType()
		local da=d:GetDamage()
		if self.PrintName=="STAR" then
			if self:GetBodygroup(1)==0 then
				d:ScaleDamage(.5)
				if self.Shield then
					d:ScaleDamage(.8)
					self.RunAnim="walk_agressive_shield_up"
				end
			elseif self.Shield then
				d:ScaleDamage(.6)
				self.RunAnim="walk_agressive_shield_up"
			end
		end
		if self:Health()>da and(dt==64 or dt==134217792 or da>self:GetMaxHealth()/3)then
			self:CallInCoroutine(function()
				self:PlaySequenceAndWait("damage")
			end)
		elseif self:Health()<=da then
			self.IsPlayingSeq=false
		elseif self:HasEnemy()and !self:IsPossessed()then
			da=d:GetInflictor()or d:GetAttacker()
			if da then
				self:ClearPatrols()
				self.Alert=da:GetPos()
			end
		end
	end
	function ENT:OnReachedPatrol()
		self:Wait(math.random(3, 4))
	end
	function ENT:OnIdle()
		self:AddPatrolPos(self:RandomPos(1500))
	end
	function ENT:AfterStand()
	end
	function ENT:OnRemove()
		self:StopSound(self.IdleSND)
	end
	function ENT:OnPossessed()
		if self.PrintName=="STAR" then
			self.RunAnim="walk_agressive_shield_up"
		end
	end
	function ENT:OnDispossessed()
		if self.PrintName=="STAR" then
			self.RunAnim="walk_agressive_shield"
		end
	end
	function ENT:OnLastEnemy()
		if self.PrintName=="STAR" then
			self.RunAnim="walk_agressive_shield"
		end
	end
ENT.Woke=0
	function ENT:OnDowned(d)
		self.LastAttacker=d:GetAttacker()
		if self:IsDead()then self:SetNoTarget(true)return end
			self:SetCollisionBounds(
				Vector(self.CollisionBounds.x, self.CollisionBounds.y, 40),
				Vector(-self.CollisionBounds.x, -self.CollisionBounds.y, 0)
			)
		self:EmitSound("signalis/monsters/death.ogg")
		self:StopSound(self.IdleSND)
		self.IsPlayingSeq=false
		self:SetGodMode(false)
		self._DrGBaseHitGroupToHandle = true
		self:SetHealth(self:GetMaxHealth()*.05)
		self:SetNW2Bool("DrGBaseDown",false)
		self:SetNoTarget()
		self:SetCollisionGroup(COLLISION_GROUP_DEBRIS)
		local a=self.IdleAnimation
		self.IdleAnimation=self.DyingAnim
		self.RevTime=CurTime()
		if !self.DyingAnim then
			self:PlaySequenceAndWait(self.DownAnim,1,nil)
		else
			self:PlaySequence(self.DownAnim,1,nil)
		end
		while self.RevTime+15>CurTime()and self:Health()>1 do
			self:YieldCoroutine(false)
		end
		if self:Health()<=1 then
			if self.DyingAnim then
				self.IsPlayingSeq=false
			end
			self:Kill(self.LastAttacker or self,self.LastAttacker or self)return end
			self:SetCollisionBounds(
				Vector(self.CollisionBounds.x, self.CollisionBounds.y, self.CollisionBounds.z),
				Vector(-self.CollisionBounds.x, -self.CollisionBounds.y, 0)
			)
		self.IdleAnimation=a
		self:AfterStand()
		self.Woke=self.Woke+1
		self.IsPlayingSeq=false
		self:SetHealth(self:GetMaxHealth()*.15)
		self:SetCollisionGroup(9)
		self:PlaySequenceAndWait(self.StandAnim)
		self:EmitSound(self.IdleSND)
	end
	function ENT:OnFatalDamage()
		return true
	end
	function ENT:AfterStand()
		return true
	end
	function ENT:OnDeath(dmg, delay, hitgroup)
		self:StopSound(self.IdleSND)
		self:EmitSound("signalis/monsters/death.ogg")
		self:SetNoTarget(true)
        self:DrG_Dissolve()
		self:PlaySequenceAndWait(self.DyingAnim,1,nil,true)
        self:PauseCoroutine(false)
	end
	function ENT:OnNewEnemy()
		self:EmitSound("signalis/monsters/detected.wav")
	end
end

-- DO NOT TOUCH --
AddCSLuaFile()
DrGBase.AddNextbot(ENT)