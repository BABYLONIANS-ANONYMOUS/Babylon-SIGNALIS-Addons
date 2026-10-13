AddCSLuaFile()

SWEP.Base = "aoc_base"
SWEP.Spawnable = false

SWEP.PrintName = "Thrown"
SWEP.Category = "Age of Chivalry"

SWEP.Slot = 4
SWEP.SlotPos = 0
SWEP.AutoSwitchFrom = true
SWEP.AutoSwitchTo = true

SWEP.BobScale = 1
SWEP.SwayScale = 1

SWEP.Weight = 5
SWEP.DrawAmmo = true

SWEP.Primary.Damage = 1
SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = 3
SWEP.Primary.Automatic = false
SWEP.Primary.Ammo = "grenades"

SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Automatic = false
SWEP.Secondary.Ammo = "none"

SWEP.HoldType = "grenade"
SWEP.ThrowSound = "WeaponFrag.Throw"

function SWEP:SetupDataTables()
	self:NetworkVar( "Float" , 0 , "NextIdle" )
	self:NetworkVar( "Float" , 1 , "NextDraw" )
	self:NetworkVar( "Float" , 2 , "ThrowTime" )
	self:NetworkVar( "Bool" , 0, "Loaded" )

	self:SetLoaded( false )

	self:SetNextDraw( 0 )
	self:SetNextIdle( 0 )
	self:SetThrowTime( 0 )
end

function SWEP:Initialize()
	self:SetHoldType(self.HoldType)

	self:SetSaveValue("m_fMaxRange1",512)
	self:SetSaveValue("m_fMaxRange2",512)
end

function SWEP:Deploy()
	self:SetHoldType(self.HoldType)
	
	self:SetNextIdle( CurTime() + self:SequenceDuration() )
	
	if self.Owner:IsPlayer() then	
		self.Owner:DoAnimationEvent( PLAYERANIMEVENT_AOC_DRAW )
	end
end

function SWEP:CanPrimaryAttack()
	if self.Owner:IsNPC() then return true end
	
	return CurTime() >= self:GetNextPrimaryFire()
end

function SWEP:PrimaryAttack()
	if not self:CanPrimaryAttack() then return end

	if self.Owner:IsNPC() then
		local dur = self.Owner:SequenceDuration( self.Owner:SelectWeightedSequence( self.ActivityTranslateAI[ ACT_RANGE_ATTACK1 ] ) )

		timer.Simple(dur * 0.3,function()
			if not self:IsValid() or not self.Owner:IsValid() then return end

			self:EmitSound( self.ThrowSound )
		
			self:Throw()

			self:SetNoDraw(true)
		end)

		timer.Simple(dur,function()
			if not self:IsValid() or not self.Owner:IsValid() then return end
			
			self:SetNoDraw(false)
		end)
	elseif not self:GetLoaded() and self:GetThrowTime() == 0 then
		self:SendWeaponAnim( ACT_VM_PULLBACK_HIGH )
		self:SetLoaded( true )
		self:SetThrowTime( CurTime() + self:SequenceDuration() )
		self:SetNextIdle( 0 )
		if SERVER then
			self.Owner:AOC_SetNextStamina(0)
		end
	end	
end

function SWEP:SecondaryAttack()
	self:PrimaryAttack()
end

function SWEP:Think()
	if SERVER then
		if self:GetLoaded() and GetConVarNumber("gmod_suit") ~= 0 and self.Owner:IsPlayer() then
			local stamina = self.Owner:GetSuitPower()

			self.MaxStamina = math.min( self.MaxStamina or stamina , stamina )
		
			if stamina > self.MaxStamina then
				self.Owner:SetSuitPower( self.MaxStamina )
			end
		else
			self.MaxStamina = nil
		end
	end

	if self:GetLoaded() and not self.Owner:KeyDown(IN_ATTACK) and not self.Owner:KeyDown(IN_ATTACK2) then
		if CurTime() >= self:GetThrowTime() then
			self:EmitSound( self.ThrowSound )
			self:SendWeaponAnim( ACT_VM_THROW )
			local dur = self:SequenceDuration()
			
			self.Owner:DoAttackEvent()
			self:SetNextIdle( 0 )
			self:SetNextPrimaryFire( CurTime() + dur )
			self:SetNextDraw( CurTime() + dur )
			self:TakePrimaryAmmo(1)

			if SERVER then
				self:Throw()

				if GetConVarNumber("gmod_suit") ~= 0 then
					self.Owner:SetSuitPower( math.max( self.Owner:GetSuitPower() - 10 , 0 ) )
				end

				self:SetNoDraw( true )
			end

			self:SetLoaded( false )
			self:SetThrowTime( 0 )
			if SERVER then
				self.Owner:AOC_SetNextStamina(CurTime() + dur)
			end
		end
	end

	if self:GetNextDraw() ~= 0 and CurTime() >= self:GetNextDraw() then
		if SERVER then
			self:SetNoDraw( false )
		end

		self:SendWeaponAnim( ACT_VM_DRAW )
		self:SetNextDraw( 0 )
	elseif self:GetNextIdle() ~= 0 and CurTime() >= self:GetNextIdle() then
		self:SendWeaponAnim(ACT_VM_IDLE)

		self:SetNextIdle( 0 ) -- CurTime() + self:SequenceDuration()
	end

	if SERVER and CurTime() >= self:GetNextPrimaryFire() and self.Owner:GetAmmoCount( self.Primary.Ammo ) <= 0 then
		self.Owner:StripWeapon( self:GetClass() )

		return nil
	end
end

function SWEP:Reload()
end

function SWEP:Holster()
	if self.Owner:IsNPC() then return true end

	if self:GetLoaded() then return false end

	if SERVER then
		self.Owner:AOC_SetNextStamina(-1)
	end
	
	return true
end

function SWEP:GetNPCBulletSpread(prof)
	return 0
end

function SWEP:GetNPCRestTimes()
	local dur = self.Owner:SequenceDuration( self.Owner:SelectWeightedSequence( self.ActivityTranslateAI[ ACT_RANGE_ATTACK1 ] ) )

	return dur,dur
end
