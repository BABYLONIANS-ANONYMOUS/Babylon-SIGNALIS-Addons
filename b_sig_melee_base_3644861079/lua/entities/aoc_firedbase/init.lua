
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "shared.lua" )
include( "shared.lua" )

ENT.TrailWidth = 5
ENT.Model = "models/weapons/w_bugbait.mdl"
ENT.DamageType = DMG_CLUB
ENT.DamageAmount = 1
ENT.ImpactSound = "AOCPlayer.Lightarmor.Arrow"
ENT.HitSound = ""
ENT.PhysicsRadius = 0.1
ENT.Mass = 0.1

function ENT:Initialize()
	self:SetModel( self.Model )
	self:PhysicsInit( SOLID_VPHYSICS )
	self:SetMoveType( MOVETYPE_FLYGRAVITY )
	self:SetSolid( SOLID_VPHYSICS )
	self:SetCollisionGroup( COLLISION_GROUP_NONE )
	self:PhysicsInitSphere( self.PhysicsRadius )
	self:SetMoveCollide( 3 )

	if self.TrailWidth and self.TrailWidth > 0 then
		self.Trail = util.SpriteTrail( self, 0, color_white, false, self.TrailWidth, 0, 0.5, 1 / ( self.TrailWidth + 0 ) * 0.5, "trails/laser" )
	end

	local phys = self.Entity:GetPhysicsObject()

	if phys:IsValid() then
		phys:Wake()
		phys:SetMass( self.Mass )
		phys:EnableDrag( false )
		phys:EnableGravity( true )
		phys:EnableMotion( true )
		phys:SetBuoyancyRatio( 0 )
	end
end

function ENT:StartThrowSound(snd)
	filter = RecipientFilter()
	filter:AddAllPlayers()
	self.ThrowSound = CreateSound(self,snd,filter)
	self.ThrowSound:Play()
end

function ENT:StopThrowSound()
	if self.ThrowSound then
		self.ThrowSound:Stop()
	end
end

--[[
function ENT:Think()
	if self.HitObject then return end

	local tr = util.TraceLine({
		start = self:WorldSpaceCenter(),
		endpos = self:WorldSpaceCenter() + self:GetForward() * self:BoundingRadius(),
		mask = MASK_SOLID,
		filter = { self, self:GetOwner() },
	})

	debugoverlay.Line( tr.StartPos , tr.HitPos , 0.1,color_white,true  )

	if tr.Hit then

		if tr.MatType == MAT_ANTLION or tr.MatType == MAT_BLOODYFLESH or tr.MatType == MAT_FLESH or tr.MatType == MAT_ALIENFLESH then
			local bloodEffect = EffectData()
			bloodEffect:SetOrigin( tr.HitPos )
			bloodEffect:SetColor( ( tr.MatType == MAT_ANTLION or tr.MatType == MAT_ALIENFLESH ) and 1 or 0 )
			bloodEffect:SetScale(0.5)
			util.Effect( "BloodImpact" , bloodEffect , true , true )
		end

		local impactEffect = EffectData()
		impactEffect:SetOrigin( tr.HitPos )
		impactEffect:SetStart( tr.StartPos )
		impactEffect:SetSurfaceProp( tr.SurfaceProps )
		impactEffect:SetDamageType( DMG_GENERIC )
		impactEffect:SetHitBox( tr.HitBox )
		impactEffect:SetEntity( tr.Entity )
		impactEffect:SetEntIndex( tr.Entity:EntIndex() )
		util.Effect( "Impact" , impactEffect , true , true )

	end

	self:NextThink(CurTime())
	return true
end
]]

local function GetPhysObjectHitBox(ent,phys)
		
	if not isnumber( ent:GetHitboxSetCount() ) then return 0 end

	for i = 0, ent:GetPhysicsObjectCount() - 1 do
		if ent:GetPhysicsObjectNum(i) == phys  then
			for hboxset = 0,ent:GetHitboxSetCount() - 1 do
				for hitbox = 0,ent:GetHitBoxCount( hboxset ) - 1 do
					if ent:GetHitBoxBone(hitbox, hboxset) == ent:TranslatePhysBoneToBone(i) then
						return hitbox
					end
				end
			end
		end
	end

	return 0
end

--[[
function ENT:Touch(ent)
	if self.HitObject then return end

end
]]

function ENT:PhysicsCollide( data, physobj )
	if self.HitObject then return end

	self:StopThrowSound()

	if IsValid( data.HitEntity ) and ( data.HitEntity:IsNPC() or data.HitEntity:IsPlayer() or data.HitEntity:IsNextBot() ) then
		self:EmitSound(self.HitSound)
		
		local dmg = DamageInfo()
		dmg:SetDamageForce( data.OurOldVelocity )
		dmg:SetInflictor( self )
		dmg:SetAttacker( self:GetOwner():IsValid() and self:GetOwner() or game.GetWorld() )
		dmg:SetDamage( self.DamageAmount )
		dmg:SetDamageType( self.DamageType )
		dmg:SetDamagePosition( data.HitPos )
		data.HitEntity:DispatchTraceAttack( dmg , self:WorldSpaceCenter() , data.HitPos )

		data.HitEntity:EmitSound("AOCPlayer.HitSlash")

		self:Remove()

		return
	end

	self:EmitSound( self.ImpactSound )

	local impactEffect = EffectData()
	impactEffect:SetOrigin( data.HitPos )
	impactEffect:SetStart( self:GetPos() )
	impactEffect:SetSurfaceProp( data.TheirSurfaceProps )
	impactEffect:SetDamageType( self.DamageType )
	impactEffect:SetHitBox( GetPhysObjectHitBox(data.HitEntity,data.HitObject) )
	impactEffect:SetEntity( data.HitEntity )
	impactEffect:SetEntIndex( data.HitEntity:EntIndex() )
	util.Effect( "Impact" , impactEffect , true )

	if IsValid( data.HitEntity ) and data.HitEntity:IsRagdoll() then
		self:Remove()

		return
	end

	self.HitObject = true

	SafeRemoveEntityDelayed(self.Trail,0.5)
	
	self:OnImpact( data, physobj )
end

function ENT:OnImpact(data,physobj)
	-- ...
end

function ENT:OnRemove()
	SafeRemoveEntity(self.Trail)
end