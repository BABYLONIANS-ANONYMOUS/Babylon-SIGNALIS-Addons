AddCSLuaFile()

ENT.Base 			= "aoc_firedbase"
ENT.PrintName		= "Knife"
ENT.Spawnable		= false

ENT.Model = "models/weapons/ageofchivalry/w_dagger2.mdl"
ENT.DamageAmount = 50
ENT.TrailWidth = 10
ENT.ImpactSound = "AOC_Dagger2.Thrown_HitWorld"
ENT.HitSound = "AOC_Dagger2.Thrown_HitBody"
ENT.DamageType = DMG_SLASH

function ENT:OnImpact(data,phys)
	local ang = self:GetAngles()

	timer.Simple(0,function()
		if not IsValid(self) then return end
		
		local ang = data.HitNormal:Angle()
		ang:RotateAroundAxis( ang:Up() , 180 )
		self:SetSolid( SOLID_NONE )
		self:SetMoveType( MOVETYPE_NONE )
		self:PhysicsInit( SOLID_NONE )
		self:SetMoveCollide( 0 )
		self:SetAngles( ang )
		self:SetPos( data.HitPos )

		if IsValid( data.HitEntity ) then
			self:SetParent( data.HitEntity )
		end
	end)

	SafeRemoveEntityDelayed( self , 10 )
end