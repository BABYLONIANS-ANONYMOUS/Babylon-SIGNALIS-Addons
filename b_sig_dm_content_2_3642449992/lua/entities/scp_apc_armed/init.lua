AddCSLuaFile( "shared.lua" )
AddCSLuaFile( "cl_init.lua" )
AddCSLuaFile( "sh_turret.lua" )
include("shared.lua")
include("sh_turret.lua")

local OpenAnimHornDoors = {
	['SC_CTF_1'] = true,
	['SC_CTF_2'] = true
}
function ENT:OnSpawn( PObj )

	self.AHornSND = self:AddSoundEmitter( self.HornPos or vector_origin, self.HornSound, self.HornSoundInterior )
	self.AHornSND:SetSoundLevel( 75 )
	self.AHornSND:SetDoppler( true )
	
	local DriverSeat = self:AddDriverSeat( Vector(-160,-28,89), Angle(0,90,0) )
	DriverSeat.ExitPos = Vector(-89,-132,5)
	DriverSeat.HidePlayer = true

	local GunnerSeat = self:AddPassengerSeat( Vector(-160,28,89), Angle(0,90,0) )
	GunnerSeat.ExitPos = Vector(-49,-132,5)
	GunnerSeat.HidePlayer = true
	
	local PassengerSeat1 = self:AddPassengerSeat( Vector(7.071,-39.8,64.551), Angle(0,0,0) )
	PassengerSeat1.ExitPos = Vector(188,-65,5)
	
	local PassengerSeat2 = self:AddPassengerSeat( Vector(36.33,-39.6,64.551), Angle(0,0,0) )
	PassengerSeat2.ExitPos = Vector(188,-24,5)
	
	local PassengerSeat3 = self:AddPassengerSeat( Vector(65.589,-39.6,64.551), Angle(0,0,0) )
	PassengerSeat3.ExitPos = Vector(234,-65,5)
	
	local PassengerSeat4 = self:AddPassengerSeat( Vector(94.848,-39.6,64.551), Angle(0,0,0) )
	PassengerSeat4.ExitPos = Vector(234,-24,5)
	
	local PassengerSeat5 = self:AddPassengerSeat( Vector(7.071,39.6,64.551), Angle(0,180,0) )
	PassengerSeat5.ExitPos = Vector(188,65,5)
	
	local PassengerSeat6 = self:AddPassengerSeat( Vector(36.33,39.6,64.551), Angle(0,180,0) )
	PassengerSeat6.ExitPos = Vector(188,24,5)
	
	local PassengerSeat7 = self:AddPassengerSeat( Vector(65.589,39.6,64.551), Angle(0,180,0) )
	PassengerSeat7.ExitPos = Vector(234,65,5)
	
	local PassengerSeat8 = self:AddPassengerSeat( Vector(94.848,39.6,64.551), Angle(0,180,0) )
	PassengerSeat8.ExitPos = Vector(234,24,5)
	

	self:AddEngine( Vector(-184.5,0,98), Angle(0,0,0), Vector(-18.5,-30,-19), Vector(18.5,30,22) )
-- left armor
	local addarmor = 300
	local addheavyarmor = 2300
	self:AddArmor( Vector(24.074,-79.033,122.445), Angle(0,0,0), Vector(-24.439,-13.875,-34.518), Vector(24.439,13.875,34.518), 5000, addarmor )
	
	self:AddArmor( Vector(108.895,-79.624,122.445), Angle(0,0,0), Vector(-60.449,-14.467,-34.518), Vector(60.449,14.467,34.518), 5000, addheavyarmor )
-- right armor	
	self:AddArmor( Vector(24.074,79.033,122.445), Angle(0,0,0), Vector(-24.439,-13.875,-34.518), Vector(24.439,13.875,34.518), 5000, addarmor )
	
	self:AddArmor( Vector(108.895,79.624,122.445), Angle(0,0,0), Vector(-60.449,-14.467,-34.518), Vector(60.449,14.467,34.518), 5000, addheavyarmor )
-- front armor	
	self:AddArmor( Vector(-212.023,0,123.414), Angle(0,0,0), Vector(-32.337,-44.859,-28.014), Vector(32.337,44.859,28.014), 5000, addheavyarmor )
	
	self:AddArmor( Vector(-222.555,0,62.129), Angle(0,0,0), Vector(-23.988,-44.859,-25.431), Vector(23.988,44.859,25.431), 5000, addheavyarmor )
-- front side armor	
	self:AddArmor( Vector(-204.179,-68.399,96.691), Angle(0,0,0), Vector(-44.038,-23.65,-60.272), Vector(44.038,23.65,60.272), 5000, addarmor )
	
	self:AddArmor( Vector(-204.179,68.399,96.691), Angle(0,0,0), Vector(-44.038,-23.65,-60.272), Vector(44.038,23.65,60.272), 5000, addarmor )
-- center armor
	self:AddArmor( Vector(-70.968,0,99.838), Angle(0,0,0), Vector(-24.076,-93.376,-64.786), Vector(24.076,93.376,64.786), 5000, addarmor )
	
	local SideDoor = self:AddDoorHandler( "side_hatch", Vector(-67.368,-62.842,99.838), Angle(0,0,0), Vector(-16.811,-32.672,-42.713), Vector(16.811,32.672,42.713) )
	SideDoor:LinkToSeat( DriverSeat )
	SideDoor:SetRate( 2 )

	function SideDoor:GetLinkedSeat()
		return not IsValid(DriverSeat:GetDriver()) and DriverSeat or GunnerSeat
	end
	function SideDoor:Open( ply )
		if self:IsOpen() then return end
		if IsValid(DriverSeat:GetDriver()) and IsValid(GunnerSeat:GetDriver()) then return end

		if IsValid( self._LinkedSeat ) then
			local Driver = self:GetLinkedSeat():GetDriver()
			if IsValid( Driver ) and ply ~= Driver then return end
		end

		self.UseRange = 0
        timer.Simple(1.5,function()
        	self.UseRange = 75
        end)

		self:SetActive( true )
		self:SetMins( self:GetMinsOpen() )
		self:SetMaxs( self:GetMaxsOpen() )

		self:OnOpen( ply )

		local snd = self:GetSoundOpen()

		if not snd then return end

		self:EmitSound( snd )
	end
	
	local RearDoor = self:AddDoorHandler( "rear_hatch", Vector(130.246,0,99.838), Angle(0,0,0), Vector(-16.811,-32.672,-42.713), Vector(16.811,32.672,42.713) )
	RearDoor:LinkToSeat( PassengerSeat1 )
	RearDoor:SetRate( 1 )
	RearDoor:SetRateExponent(1.5)
	
	function RearDoor:Open()
		return 
	end

	function RearDoor:Close()
		return
	end
	
	local WheelModel = "models/warden/scp_apc/apc_wheel.mdl"
		width = 34
	
	local WheelFrontLeft = self:AddWheel( { pos = Vector(-141.598,-70.847,38.194), mdl_ang = Angle(0,0,0), mdl = WheelModel } )
	local WheelFrontRight = self:AddWheel( { pos = Vector(-141.598,70.847,38.194), mdl_ang = Angle(180,0,0), mdl = WheelModel } )
	
	local WheelMiddleLeft = self:AddWheel( { pos = Vector(-4.733,-70.847,38.194), mdl_ang = Angle(0,0,0), mdl = WheelModel } )
	local WheelMiddleRight = self:AddWheel( { pos = Vector(-4.733,70.847,38.194), mdl_ang = Angle(180,0,0), mdl = WheelModel } )

	local WheelRearLeft = self:AddWheel( {pos = Vector(86.951,-70.847,38.194), mdl_ang = Angle(0,0,0), mdl = WheelModel} )
	local WheelRearRight = self:AddWheel( {pos = Vector(86.951,70.847,38.194), mdl_ang = Angle(180,0,0), mdl = WheelModel} )

	function WheelFrontLeft:OnTakeDamage( dmginfo )
		return
	end	
	function WheelMiddleLeft:OnTakeDamage( dmginfo )
		return
	end	
	function WheelRearLeft:OnTakeDamage( dmginfo )
		return
	end	

	function WheelFrontRight:OnTakeDamage( dmginfo )
		return
	end	
	function WheelMiddleRight:OnTakeDamage( dmginfo )
		return
	end	
	function WheelRearRight:OnTakeDamage( dmginfo )
		return
	end	
	local SuspensionSettings = {
		Height = 4,
		MaxTravel = 5,
		ControlArmLength = 45,
		SpringConstant = 30000,
		SpringDamping = 3500,
		SpringRelativeDamping = 3500,
	}
	
	local RearSuspensionSettings = {
		Height = 4,
		MaxTravel = 5,
		ControlArmLength = 45,
		SpringConstant = 20000,
		SpringDamping = 3500,
		SpringRelativeDamping = 3500,
	}
	
	local FrontAxle = self:DefineAxle( {
		Axle = {
			ForwardAngle = Angle(0,180,0),
			SteerType = LVS.WHEEL_STEER_FRONT,
			SteerAngle = 17,
			TorqueFactor = 0.33,
			BrakeFactor = 1,
			UseHandbrake = true,
		},
		Wheels = { WheelFrontLeft, WheelFrontRight },
		Suspension = SuspensionSettings,
	} )
	
		local MiddleAxle = self:DefineAxle( {
		Axle = {
			ForwardAngle = Angle(0,180,0),
			SteerType = LVS.WHEEL_STEER_REAR,
			SteerAngle = 6,
			TorqueFactor = 0.33,
			BrakeFactor = 1,
			UseHandbrake = true,
		},
		Wheels = { WheelMiddleLeft, WheelMiddleRight },
		Suspension = SuspensionSettings,
	} )
	
	local RearAxle = self:DefineAxle( {
		Axle = {
			ForwardAngle = Angle(0,180,0),
			SteerType = LVS.WHEEL_STEER_REAR,
			SteerAngle = 6,
			TorqueFactor = 0.33,
			BrakeFactor = 1,
			UseHandbrake = true,
		},
		Wheels = { WheelRearLeft, WheelRearRight },
		Suspension = RearSuspensionSettings,
	} )
end

function ENT:OnEngineActiveChanged( Active )
	if Active then
		self:SetSkin(1)
	else
		self:SetSkin(0)
	end
end

--[[

function ENT:OnReverseChanged( reversing )
    if not IsValid( self.SoundEmitter ) then return end

    if reversing then
        self.SoundEmitter:Play()
    else
        self.SoundEmitter:Stop()
    end
end

function ENT:OnTick()
    local Reverse = self:GetReverse()

    if self.oldReverse ~= Reverse then
        self.oldReverse = Reverse

        self:OnReverseChanged( Reverse )
    end
end

function ENT:OnEngineActiveChanged( Active )
	if Active then
		self:SetSkin(1)
	else
		self:SetSkin(0)
	end
end

--]]
