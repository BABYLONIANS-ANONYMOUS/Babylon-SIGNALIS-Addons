AddCSLuaFile()

ENT.Base 			= "aoc_firedbase"
ENT.PrintName		= "Axe"
ENT.Spawnable		= false

ENT.Model = "models/weapons/ageofchivalry/w_throwable_axe.mdl"
ENT.DamageAmount = 80
ENT.ImpactSound = "AOC_OneHandAxe.Thrown_HitWorld"
ENT.HitSound = "AOC_OneHandAxe.Thrown_HitBody"
ENT.DamageType = DMG_SLASH

function ENT:OnImpact(data,phys)
	local ang = self:GetAngles()

	timer.Simple(0,function()
		if not IsValid(self) then return end

		local ang = data.HitNormal:Angle()
		ang:RotateAroundAxis( ang:Right() , 60 )
		ang:RotateAroundAxis( ang:Forward() , 180 )
		self:SetSolid( SOLID_NONE )
		self:SetMoveType( MOVETYPE_NONE )
		self:PhysicsInit( SOLID_NONE )
		self:SetMoveCollide( 0 )
		self:SetAngles( ang )
		self:SetPos( data.HitPos - data.HitNormal * 7)

		if IsValid( data.HitEntity ) then
			self:SetParent( data.HitEntity )
		end
	end)

	SafeRemoveEntityDelayed( self , 10 )
end