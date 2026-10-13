AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")

include("shared.lua")

-- ..\SourceEngine2007\src_main\game\server\hl2\item_ammo.cpp

local AE_AMMOCRATE_PICKUP_AMMO = 24

local AMMO_CRATE_CLOSE_DELAY = 1.5

function ENT:Initialize()
	self:SetModel("models/ageofchivalry/ammochest.mdl")

	self:SetMoveType(MOVETYPE_VPHYSICS) --MOVETYPE_NONE
	self:SetSolid(SOLID_VPHYSICS)
	self:PhysicsInit(SOLID_VPHYSICS)

	self.CloseTime = CurTime()

	self.Opened = false
	self.Activator = NULL
	self.UseCrate = false
	
	self:ResetSequence( self:LookupSequence( "Idle" ) )
	self:SetBodygroup( 1 , 1 )

	self:SetPlaybackRate(0)
	self:SetCycle(0)
	self:SetUseType(USE_TOGGLE)
end

function ENT:SpawnFunction(ply,tr,ClassName)
	local ent = ents.Create(ClassName)
	ent:SetPos(tr.HitPos+Vector(0,0,15))
	ent:SetAngles(Angle(0,180+ply:EyeAngles().yaw,0))
	ent:Spawn() 
	ent:Activate()

	ent:GetPhysicsObject():EnableMotion(false)

	return ent
end

function ENT:Think()
	if self.UseCrate then
		local seq = self:LookupSequence("Close")

		if self:GetSequence() == seq then
			if self:IsSequenceFinished() then
				self:EmitSound("AmmoCrate.Close")
				self:ResetSequence( self:LookupSequence("Idle") )
				self:SetBodygroup( 1 , 1 )

				self.UseCrate = false
			end
		else
			if self.CloseTime <= CurTime() then
				self.Activator = NULL
				self:ResetSequence(seq)
			end
		end
	end
	
	self:NextThink( CurTime() )
	return true
end

function ENT:PickupAmmo(ply)
	local given = false 

	if ply:HasWeapon( "aoc_longbow" ) then
		ply:GiveAmmo( 20 , "arrows" )

		given = true
	end

	if ply:HasWeapon( "aoc_crossbow" ) then
		ply:GiveAmmo( 20 , "XBowBolt" )

		given = true
	end

	if ply:HasWeapon( "aoc_oilpot" ) then
		ply:GiveAmmo( 2 , "oilpots" )

		given = true
	end

	if ply:HasWeapon( "aoc_smokepot" ) then
		ply:GiveAmmo( 2 , "smokepots" )

		given = true
	end

	if ply:HasWeapon( "aoc_dagger_thrown" ) then
		ply:GiveAmmo( 2 , "daggers" )

		given = true
	end
	
	if ply:HasWeapon( "aoc_axe_thrown" ) then
		ply:GiveAmmo( 2 , "axes" )

		given = true
	end

	if ply:HasWeapon( "aoc_spear_thrown" ) then
		ply:GiveAmmo( 10 , "spears" )

		given = true
	end

	if ply:HasWeapon( "aoc_dart_thrown" ) then
		ply:GiveAmmo( 10 , "darts" )

		given = true
	end


	return given
end

function ENT:Use( activator , caller , usetype , value )
	if not activator:IsPlayer() then return end

	local seq = self:LookupSequence( "Open" )

	if self:GetSequence() ~= seq then
		self:ResetSequence(seq)
		self:EmitSound("AmmoCrate.Open")
		self.Activator = activator
		self.UseCrate = true
	end

	self.CloseTime = CurTime() + AMMO_CRATE_CLOSE_DELAY
end

function ENT:HandleAnimEvent(event,time,cycle,type,options)
	if event == AE_AMMOCRATE_PICKUP_AMMO then
		if IsValid( self.Activator ) then
			if self:PickupAmmo( self.Activator ) then
				self:SetBodygroup( 1 , 0 )
			end

			self.Activator = NULL
		end
	end
end
