SWEP.Base = "aoc_base"

SWEP.PrintName = "Melee"
SWEP.Spawnable = false

SWEP.ViewModel = ""
SWEP.WorldModel = ""

-- Flags
SWEP.AOC_Melee = true
SWEP.AOC_Hands = false
SWEP.AOC_HasShield = false
SWEP.AOC_IsBlunt = false
SWEP.AOC_IsSword = false
SWEP.AOC_IsDagger = false

SWEP.BlockDrain = 1
SWEP.ParryDuration = 1

SWEP.Primary.Drain = 1
SWEP.Primary.Duration = 1
SWEP.Primary.Damage = 10
SWEP.Primary.Range = 70
SWEP.Primary.Time = 0.1
SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Automatic = true
SWEP.Primary.Ammo = "none"
SWEP.Primary.Sound = "AOC_Crowbar.Single"

SWEP.Secondary.Drain = 1
SWEP.Secondary.Duration = 1
SWEP.Secondary.Damage = 10
SWEP.Secondary.Range = 70
SWEP.Secondary.Time = 0.1
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = "none"
SWEP.Secondary.Sound = "AOC_Crowbar.Single"

SWEP.Tertiary = {}

SWEP.Tertiary.Drain = 1
SWEP.Tertiary.Duration = 1
SWEP.Tertiary.Damage = 10
SWEP.Tertiary.Range = 70
SWEP.Tertiary.Time = 0.1
SWEP.Tertiary.Sound = "AOC_Crowbar.Single"

SWEP.HoldType = "melee"

SWEP.BlockSound = "AOC_Crowbar.Single"
SWEP.DeflectSound = "AOC_Crowbar.Single"

function SWEP:SetupDataTables()
	self:NetworkVar( "Float" , 0 , "NextIdle" )
	self:NetworkVar( "Float" , 1 , "NextHolster" )
	self:NetworkVar( "Float" , 2 , "SliceTime" )
	self:NetworkVar( "Float" , 3 , "NextBlock" )
	self:NetworkVar( "Float" , 4 , "BlockFinish" )
	self:NetworkVar( "Int" , 0 , "CurrentAttack" )
	self:NetworkVar( "Int" , 1 , "CurrentSlice" )
	self:NetworkVar( "Bool" , 0 , "Block")

	self:SetNextBlock( CurTime() )
	self:SetNextHolster( CurTime() )
	self:SetBlock( false )

	self:SetNextIdle( 0 )
	self:SetSliceTime( 0 )
	self:SetCurrentAttack( 0 )
	self:SetCurrentSlice( 0 )
	self:SetBlockFinish( 0 )
end

function SWEP:Initialize()
	self:SetHoldType(self.HoldType)

	if SERVER then
		if self.Owner:IsNPC() and not self.Owner:IsScripted() then
			hook.Add("Think",self,self.Think)
		end

		self:SetSaveValue("m_fMaxRange1",64)
		self:SetSaveValue("m_fMaxRange2",64)
	end
end

function SWEP:CanPrimaryAttack()
	if self.Owner:IsNPC() then return true end

	return not self:GetBlock() and CurTime() >= self:GetNextPrimaryFire()
end

function SWEP:PrimaryAttack()
	if self.Owner:IsPlayer() then
		if self.Owner:KeyDown(IN_ALT1) then
			self:DoAttack(AOC_ATTACK_OVERHEAD)
		elseif self.Owner:KeyDown(IN_ALT2) then
			self:DoAttack(AOC_ATTACK_STAB)
		else
			self:DoAttack(AOC_ATTACK_SLASH)
		end
	else
		self:DoAttack(AOC_ATTACK_SLASH)
	end
end

function SWEP:SecondaryAttack()
	-- self:DoAttack(AOC_ATTACK_OVERHEAD)

	if self.Owner:KeyDown(IN_WEAPON1) and self.AOC_HasShield then
		self:ToggleBlock(true)
	else
		self:DoBlock()
	end
end

function SWEP:ToggleBlock(b)
	if b == self:GetBlock() then return end

	if b and not self:CanBlock() then return end
	
	if b then
		if GetConVarNumber("gmod_suit") ~= 0 then
			if self.Owner:GetSuitPower() <= self.BlockDrain then
				self:EmitPredictedSound("HL2Player.UseDeny")
	
				self:SetNextPrimaryFire( CurTime() + 0.25 )
				self:SetNextSecondaryFire( CurTime() + 0.25 )
				self:SetNextBlock( CurTime() + 0.25 )
	
				return
			elseif SERVER then
				self.Owner:SetSuitPower( self.Owner:GetSuitPower() - self.BlockDrain )
			end
		end
	
		self:EmitSound(self.BlockSound)
	end

	self:SendWeaponAnim( b and ACT_VM_IDLE_TO_LOWERED or ACT_VM_LOWERED_TO_IDLE )
	local dur = self:SequenceDuration()

	self:SetBlock( b )

	self:SetNextPrimaryFire( CurTime() + dur )
	self:SetNextSecondaryFire( CurTime() + dur )
	self:SetNextBlock( CurTime() + dur )
	self:SetBlockFinish( CurTime() + self.ParryDuration )

	if SERVER then
		self.Owner:AOC_SetNextStamina(b and 0 or CurTime() + dur)
	end

	self:SetNextIdle( CurTime() + dur )
	self.Owner:DoAnimationEvent( b and PLAYERANIMEVENT_AOC_BLOCK_UP or PLAYERANIMEVENT_AOC_BLOCK_DOWN )
end

function SWEP:DoBlock()
	if not self:CanBlock() then return end

	if GetConVarNumber("gmod_suit") ~= 0 then
		if self.Owner:GetSuitPower() <= self.BlockDrain then
			self:EmitPredictedSound("HL2Player.UseDeny")

			self:SetNextPrimaryFire( CurTime() + 0.25 )
			self:SetNextSecondaryFire( CurTime() + 0.25 )
			self:SetNextBlock( CurTime() + 0.25 )

			return
		elseif SERVER then
			self.Owner:SetSuitPower( self.Owner:GetSuitPower() - self.BlockDrain )
		end
	end

	local owner = self.Owner

	owner:DoAnimationEvent( PLAYERANIMEVENT_RELOAD )
	self:SendWeaponAnim( ACT_VM_HAULBACK )

	self:EmitSound( self.BlockSound )

	self:SetNextPrimaryFire( CurTime() + self.ParryDuration )
	self:SetNextSecondaryFire( CurTime() + self.ParryDuration )
	self:SetNextBlock( CurTime() + self.ParryDuration )

	self:SetNextIdle( CurTime() + self:SequenceDuration() )
	self:SetBlockFinish( CurTime() + self.ParryDuration )

	if SERVER then
		self.Owner:AOC_SetNextStamina(CurTime() + self.ParryDuration)
	end
end

function SWEP:DoAttack(attack)
	if not self:CanPrimaryAttack() then return end
	
	local data
	
	if attack == AOC_ATTACK_SLASH then
		data = self.Primary
	elseif attack == AOC_ATTACK_OVERHEAD then
		data = self.Secondary
	elseif attack == AOC_ATTACK_STAB then
		data = self.Tertiary
	end

	if self.Owner:IsNPC() then
		self:Slice(AOC_ATTACK_SLASH,data)
	else
		if GetConVarNumber("gmod_suit") ~= 0 then
			if self.Owner:GetSuitPower() <= data.Drain then
				self:EmitPredictedSound("HL2Player.UseDeny")
	
				self:SetNextPrimaryFire( CurTime() + 0.25 )
				self:SetNextSecondaryFire( CurTime() + 0.25 )
				self:SetNextBlock( CurTime() + 0.25 )
	
				return
			elseif SERVER then
				self.Owner:SetSuitPower( self.Owner:GetSuitPower() - data.Drain )
			end
		end
	
		self:EmitSound( data.Sound )

		self:SetNextPrimaryFire( CurTime() + data.Duration )
		self:SetNextBlock( CurTime() + data.Duration )

		if attack == AOC_ATTACK_SLASH then
			self.Owner:DoAnimationEvent(PLAYERANIMEVENT_ATTACK_PRIMARY)
			self:SendWeaponAnim(ACT_VM_PRIMARYATTACK)
		elseif attack == AOC_ATTACK_OVERHEAD then
			self.Owner:DoAnimationEvent(PLAYERANIMEVENT_ATTACK_SECONDARY)
			self:SendWeaponAnim(ACT_VM_SECONDARYATTACK)
		elseif attack == AOC_ATTACK_STAB then
			self.Owner:DoAnimationEvent( PLAYERANIMEVENT_ATTACK_GRENADE)
			self:SendWeaponAnim(ACT_VM_HITCENTER)
		end

		local dur = self:SequenceDuration()

		self:SetCurrentAttack( attack )
		self:SetSliceTime( CurTime() )
		self:SetCurrentSlice( 1 )

		self:SetNextHolster( CurTime() + data.Duration )

		self:SetNextIdle( CurTime() + dur )

		if SERVER then
			self.Owner:AOC_SetNextStamina(CurTime() + dur)
		end
	end
end

function SWEP:Slice( attack , data , slice )
	local owner = self.Owner

	local shoot = owner:GetShootPos()

	local tr

	if owner:IsNPC() then
		tr = util.TraceLine({
			start = shoot,
			endpos = shoot + owner:GetAimVector() * 80,
			filter = owner,
			mask = MASK_SHOT_HULL,
		})
	else
		local dir = ( owner:EyeAngles() + slice.Angle ):Forward()
			
		owner:LagCompensation( true )

		tr = util.TraceLine({
			start = shoot + dir * slice.Start,
			endpos = shoot + dir * slice.End,
			filter = owner,
			mask = MASK_SHOT_HULL,
		})
	
		owner:LagCompensation( false )
	end

	if not tr.Hit then return false end

	local dmgType = self.AOC_Hands and DMG_GENERIC or ( self.AOC_IsBlunt and DMG_CLUB or DMG_SLASH )

	local dmg = DamageInfo()
	dmg:SetAttacker( owner )
	dmg:SetInflictor( self )
	dmg:SetDamageForce( tr.Normal * self.Primary.Damage * 200 )
	dmg:SetDamageType( dmgType )
	dmg:SetDamagePosition( tr.HitPos )

	dmg:SetDamage( data.Damage )

	if tr.Entity:IsPlayer() then
		local wep = tr.Entity:GetActiveWeapon()

		if wep.AOC_Melee and ( self.AOC_Hands or not wep.AOC_Hands ) and wep:IsInBlock() and wep:CanBlockDamage(dmg) then
			if SERVER then
				wep:Parry(dmg)
			end

			if self.Owner:IsPlayer() then
				self:Deflect()
			end

			if IsFirstTimePredicted() and not wep.AOC_Hands and not self.AOC_Hands then
				local sparks = EffectData()
				sparks:SetOrigin(tr.HitPos)
				sparks:SetNormal(tr.HitNormal)
				sparks:SetMagnitude(1)
				sparks:SetScale(0.1)
				util.Effect( "Sparks" , sparks , true , false )
			end

			return true
		end
		
		if SERVER then
			if attack == AOC_ATTACK_STAB then
				tr.Entity:ViewPunch(Angle(math.Rand(-20,-5),math.Rand(-5,5),0))
			elseif attack == AOC_ATTACK_OVERHEAD then
				tr.Entity:ViewPunch(Angle(math.Rand(20,5),math.Rand(-5,5),0))
			elseif attack == AOC_ATTACK_SLASH then
				tr.Entity:ViewPunch(Angle(math.Rand(-5,5),math.Rand(-20,20),0))
			end
		end
	end
	
	if tr.Entity:IsValid() then
		if tr.Entity:IsPlayer() or tr.Entity:IsNPC() or tr.Entity:IsNextBot() then
			tr.Entity:EmitSound( self.AOC_IsBlunt and "AOCPlayer.HitBlunt" or
				( attack == AOC_ATTACK_STAB and
					( self.AOC_IsSword and "AOCPlayer.SwordStab" or "AOCPlayer.HitStab" ) or
					( self.AOC_IsSword and "AOCPlayer.SwordSlash" or "AOCPlayer.HitSlash" ) ) )
		end

		self:EmitSound( self.AOC_IsBlunt and "AOC_Axe.Melee_HitWorld" or "AOC_Sword.Melee_HitWorld" )
	else
		if self.AOC_IsBlunt then
			if tr.MatType == MAT_CONCRETE or tr.MatType == MAT_VENT then
				self:EmitSound( "AOC_Axe.Melee_HitConcrete" )
			elseif tr.MatType == MAT_WOOD then
				self:EmitSound( "AOC_Axe.Melee_HitWood" )
			elseif tr.MatType == MAT_METAL or tr.MatType == MAT_COMPUTER then
				self:EmitSound( "AOC_Axe.Melee_HitMetal" )
			elseif tr.MatType == MAT_ANTLION or tr.MatType == MAT_BLOODYFLESH or tr.MatType == MAT_FLESH or tr.MatType == MAT_ALIENFLESH then
				self:EmitSound( "AOC_Axe.Melee_HitFlesh" )
			else --if tr.MatType == MAT_GRASS or tr.MatType == MAT_SNOW or tr.MatType == MAT_SAND
				self:EmitSound( "AOC_OneHandAxe.Thrown_HitWorld" )
			end
		elseif self.AOC_IsDagger then
			if tr.MatType == MAT_CONCRETE or tr.MatType == MAT_VENT then
				self:EmitSound( "AOC_Dagger.Melee_HitConcrete" )
			else
				self:EmitSound( "AOC_Dagger.Melee_HitWorld" )
			end
		else
			self:EmitSound("AOC_Sword.Melee_HitConcrete")
		end
	end

	if not ( tr.Entity:IsValid() and tr.Entity:IsPlayer() and tr.Entity.AOC_bInBlock ) then
		if tr.Entity:IsPlayer() or tr.Entity:IsNPC() or tr.Entity:IsNextBot() then
			tr.Entity:DispatchTraceAttack( dmg , tr )
		else
			if SERVER then
				tr.Entity:TakeDamageInfo(dmg)
			end

			if IsFirstTimePredicted() then
				if tr.HitWorld then
					if not self.AOC_Hands then
						local sparks = EffectData()
						sparks:SetOrigin(tr.HitPos)
						sparks:SetNormal(tr.HitNormal)
						sparks:SetMagnitude(1)
						sparks:SetScale(0.1)
						util.Effect( "Sparks" , sparks , true , false )
					end
				elseif tr.MatType == MAT_ANTLION or tr.MatType == MAT_BLOODYFLESH or tr.MatType == MAT_FLESH or tr.MatType == MAT_ALIENFLESH then
					local bloodEffect = EffectData()
					bloodEffect:SetOrigin( tr.HitPos )
					bloodEffect:SetColor( ( tr.MatType == MAT_ANTLION or tr.MatType == MAT_ALIENFLESH ) and 1 or 0 )
					bloodEffect:SetScale(0.5)
					util.Effect( "BloodImpact" , bloodEffect , true , false )
				end
			
				local impactEffect = EffectData()
				impactEffect:SetOrigin( tr.HitPos - tr.HitNormal )
				impactEffect:SetStart( tr.StartPos )
				impactEffect:SetSurfaceProp( tr.SurfaceProps )
				impactEffect:SetDamageType( dmgType )
				impactEffect:SetHitBox( tr.HitBox )
				impactEffect:SetEntity( tr.Entity )
				if SERVER then
					impactEffect:SetEntIndex( tr.Entity:EntIndex() )
				end
				util.Effect( "Impact" , impactEffect , true , false )
			end
		end
	end

	return true
end

function SWEP:IsInBlock()
	return self:GetBlock() or CurTime() < self:GetBlockFinish()
end

function SWEP:CanBlockDamage( dmg )
	if dmg:IsDamageType( DMG_ACID ) or 
		dmg:IsDamageType( DMG_BURN ) or
		dmg:IsDamageType( DMG_DISSOLVE ) or
		dmg:IsDamageType( DMG_RADIATION ) or
		dmg:IsDamageType( DMG_FALL ) or
		dmg:IsDamageType( DMG_SHOCK ) or
		dmg:IsDamageType( DMG_ENERGYBEAM ) or
		dmg:IsDamageType( DMG_DROWN ) or
		dmg:IsDamageType( DMG_POISON ) or
		dmg:IsDamageType( DMG_PARALYZE ) or
		dmg:IsDamageType( DMG_NERVEGAS ) or
		dmg:IsDamageType( DMG_DROWNRECOVER ) or
		dmg:IsDamageType( DMG_SLOWBURN ) or
		dmg:IsDamageType( DMG_PLASMA ) then
			
		return false
	end

	if ( not self.AOC_HasShield or self.AOC_Hands ) and dmg:IsBulletDamage() then return false end
	
	local pos = dmg:GetDamagePosition()

	--[[ Hack: if dmg pos is not set
	if pos == vector_origin then
		local attacker = dmg:GetAttacker()

		if attacker:IsNPC() or attacker:IsPlayer() then
			pos = attacker:GetShootPos()
		else
			pos = attacker:WorldSpaceCenter()
		end
	end
	]]

	local aim = self.Owner:GetAimVector()
	local dmgDir = ( pos - self.Owner:GetShootPos() ):GetNormalized()

	-- if damage got from over 60 degrees

	if aim:Dot(dmgDir) < math.cos(math.rad(60)) then return false end

	return true
end

function SWEP:DoImpactEffect()
	return true
end

function SWEP:Deploy()
	self:SetHoldType(self.HoldType)
	
	self:SetNextIdle( CurTime() + self:SequenceDuration() )

	if self.Owner:IsPlayer() then	
		self.Owner:DoAnimationEvent( PLAYERANIMEVENT_AOC_DRAW )
	end
end

local NPC_DURATION = 1 

function SWEP:Think()
	if not IsValid( self.Owner ) then return end

	if self.Owner:IsNPC() then
		if self.Owner:GetActivity() == ACT_MELEE_ATTACK1 then
			local seqDur = math.max(self.Owner:SequenceDuration(self.Owner:SelectWeightedSequence(self.ActivityTranslateAI[ACT_RANGE_ATTACK1])),0.8)

			local speed = seqDur / NPC_DURATION

			self.Owner:SetPlaybackRate( speed )

		else
			self.Owner:SetPlaybackRate( 1 )
		end

		if IsValid( self.Owner:GetEnemy() ) and self.Owner:GetPos():Distance(self.Owner:GetEnemy():GetPos()) <= 70 then
			if CurTime() >= (self.NextNPCAttack or 0) then
				self.Owner:SetSchedule(SCHED_MELEE_ATTACK1)
				local seqDur = math.max(self.Owner:SequenceDuration(self.Owner:SelectWeightedSequence(self.ActivityTranslateAI[ACT_RANGE_ATTACK1])),0.8)

				local speed = seqDur / NPC_DURATION

				self.Owner:SetPlaybackRate( speed )
				
				self.NextNPCAttack = CurTime() + NPC_DURATION * 0.8

				timer.Simple(NPC_DURATION * 0.5,function()
					if IsValid(self) and IsValid(self.Owner) then
						ProtectedCall(function() self:PrimaryAttack() end)
					end
				end)

				timer.Simple(NPC_DURATION,function()
					if IsValid(self) and IsValid(self.Owner) then
						self.Owner:SetPlaybackRate( 1 )
					end
				end)
			end
		end

		return nil
	end

	if GetConVarNumber("gmod_suit") ~= 0 then
		local stamina = self.Owner:GetSuitPower()

		if stamina <= 0 then
			self:ToggleBlock(false)
		end
	end

	local sliceTime = self:GetSliceTime()

	if sliceTime ~= 0 then
		local data

		local sliceAttack = self:GetCurrentAttack()

		if sliceAttack == AOC_ATTACK_SLASH then
			data = self.Primary
		elseif sliceAttack == AOC_ATTACK_OVERHEAD then
			data = self.Secondary
		elseif sliceAttack == AOC_ATTACK_STAB then
			data = self.Tertiary
		end

		local sliceID = self:GetCurrentSlice()

		local slice = data[ sliceID ]

		if ( CurTime() - sliceTime ) >= slice.Time then
			if self:Slice( sliceAttack , data , slice ) or sliceID >= #data then
				self:GetCurrentAttack( 0 )
				self:SetSliceTime( 0 )
				self:SetCurrentSlice( 0 )
			else
				self:SetCurrentSlice( sliceID + 1 )
			end
		end

		return nil
	end

	if IsFirstTimePredicted() and self:GetBlock() and not self.Owner:KeyDown(IN_WEAPON1) and CurTime() >= self:GetNextBlock() then
		self:ToggleBlock( false )

		return nil
	end
	
	if self:GetNextIdle() ~= 0 and CurTime() >= self:GetNextIdle() then
		self:SendWeaponAnim(self:GetBlock() and ACT_VM_IDLE_LOWERED or ACT_VM_IDLE)

		self:SetNextIdle( 0 )

		return nil
	end
end

function SWEP:CanBlock()
	return CurTime() > self:GetNextBlock()
end

function SWEP:Deflect()
	self.Owner:DoAnimationEvent( PLAYERANIMEVENT_AOC_DEFLECT )
	self:SendWeaponAnim( ACT_VM_DRYFIRE )

	self:EmitSound( self.DeflectSound )

	self:SetNextIdle( CurTime() + self:SequenceDuration() )

	if SERVER then
		self.Owner:AOC_SetNextStamina(CurTime() + self:SequenceDuration())
	end
end

function SWEP:Parry( dmg )
	self:EmitSound( self.AOC_Hands and "Body.ImpactMedium" or ( self.AOC_HasShield and "AOCPlayer.ShieldDeflect" or "AOCPlayer.Parry" ) )

	self:SetNextPrimaryFire( math.min( self:GetNextPrimaryFire() , CurTime() + 0.05 ) )
	self:SetNextSecondaryFire( math.min( self:GetNextSecondaryFire() , CurTime() + 0.05 ) )
	self:SetNextBlock( math.min( self:GetNextBlock() , CurTime() + 0.05 ) )
end

function SWEP:Reload()
	if not self.Owner:IsPlayer() then return end
end

function SWEP:Holster()
	if self:GetBlock() or CurTime() < self:GetNextHolster() then
		return false
	end
	
	if SERVER then
		self.Owner:AOC_SetNextStamina(-1)
	end

	return true
end
