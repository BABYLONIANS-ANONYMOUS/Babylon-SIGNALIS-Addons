AddCSLuaFile()

ENT.Base 			= "aoc_firedbase"
ENT.PrintName		= "Arrow"
ENT.Spawnable		= false

ENT.Model = "models/weapons/ageofchivalry/aoc_arrow.mdl"
ENT.DamageAmount = 70
ENT.ImpactSound = "AOC_Crossbow.BoltHitWorld"
ENT.HitSound = "AOC_Crossbow.BoltHitBody"

function ENT:OnImpact(data,phys)
	local ang = self:GetAngles()

	timer.Simple(0,function()
		if not IsValid(self) then return end
		
		self:SetSolid( SOLID_NONE )
		self:SetMoveType( MOVETYPE_NONE )
		self:PhysicsInit( SOLID_NONE )
		self:SetMoveCollide( 0 )
		self:SetAngles( ang )
		self:SetPos( data.HitPos + data.HitNormal * 0.83 )

		if IsValid( data.HitEntity ) then
			self:SetParent( data.HitEntity )
		end
	end)

	SafeRemoveEntityDelayed( self , 10 )
end