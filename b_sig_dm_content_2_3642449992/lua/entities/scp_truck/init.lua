AddCSLuaFile( "shared.lua" )
AddCSLuaFile( "cl_init.lua" )
include("shared.lua")

function ENT:OnSpawn( PObj )

	self.SoundEmitter = self:AddSoundEmitter( Vector(0,0,0), "lvs/vehicles/scp_truck/reverse_beep.wav", "lvs/vehicles/scp_truck/reverse_beep_inside.wav" )
	self.SoundEmitter:SetSoundLevel( 73 )
	
	local DriverSeat = self:AddDriverSeat( Vector(-98,-28,42), Angle(0,90,0) )
	DriverSeat.ExitPos = Vector(-47,-105,20.6)

	local PassengerSeat1 = self:AddPassengerSeat( Vector(-108,28,51), Angle(0,90,0) )
	PassengerSeat1.ExitPos = Vector(-100,-105,20.6)
	
	local PassengerSeat2 = self:AddPassengerSeat( Vector(-49,46.7,64), Angle(0,90,0) )
	PassengerSeat2.ExitPos = Vector(4,-105,20.6)
	
	self:AddEngine( Vector(-153,0,36) )
	
	self:AddArmor( Vector(75.731,0,98.668), Angle(0,0,0), Vector(-88.434,-72.573,-56.23), Vector(88.434,72.573,56.23), 5000, 0 )
	
	local DoorHandler = self:AddDoorHandler( "left_door", Vector(-42.813,-66.988,76.22), Angle(0,0,0), Vector(-18.92,-7.614,-30.508), Vector(18.92,7.614,30.508), Vector(-18.92,-42.994,-30.508), Vector(21.76,7.614,30.508) )
	DoorHandler:LinkToSeat( DriverSeat )
	DoorHandler:SetSoundOpen( "lvs/vehicles/generic/car_door_open.wav" )
	DoorHandler:SetSoundClose( "lvs/vehicles/generic/car_door_close.wav" )
	DoorHandler:SetRate( 5 )
	function DoorHandler:GetLinkedSeat()
        return (not IsValid(DriverSeat:GetDriver()) and DriverSeat) or (not IsValid(PassengerSeat1:GetDriver()) and PassengerSeat1) or PassengerSeat2
    end
    function DoorHandler:Open( ply )
        if self:IsOpen() then return end

        if IsValid( self._LinkedSeat ) then
            local Driver = self:GetLinkedSeat():GetDriver()

            if IsValid( Driver ) and ply ~= Driver then return end
        end

        self:SetActive( true )
        self:SetMins( self:GetMinsOpen() )
        self:SetMaxs( self:GetMaxsOpen() )

        self:OnOpen( ply )

        local snd = self:GetSoundOpen()

        if not snd then return end

        self:EmitSound( snd )
    end
	
	local WheelModel = "models/warden/scp_truck/truck_wheel.mdl"
		width = 26
	
	local WheelFrontLeft = self:AddWheel( { pos = Vector(-97.747,-53.12,7.052), mdl_ang = Angle(0,0,0), mdl = WheelModel } )
	local WheelFrontRight = self:AddWheel( { pos = Vector(-97.747,53.12,7.052), mdl_ang = Angle(180,0,0), mdl = WheelModel } )
	
	local WheelMiddleLeft = self:AddWheel( { pos = Vector(0,-53.12,7.052), mdl_ang = Angle(0,0,0), mdl = WheelModel } )
	local WheelMiddleRight = self:AddWheel( { pos = Vector(0,53.12,7.052), mdl_ang = Angle(180,0,0), mdl = WheelModel } )

	local WheelRearLeft = self:AddWheel( {pos = Vector(97.747,-53.12,7.052), mdl_ang = Angle(0,0,0), mdl = WheelModel} )
	local WheelRearRight = self:AddWheel( {pos = Vector(97.747,53.12,7.052), mdl_ang = Angle(180,0,0), mdl = WheelModel} )
	
	local SuspensionSettings = {
		Height = 6,
		MaxTravel = 7,
		ControlArmLength = 30,
		SpringConstant = 20000,
		SpringDamping = 3500,
		SpringRelativeDamping = 3500,
	}
	
	local RearSuspensionSettings = {
		Height = 6,
		MaxTravel = 7,
		ControlArmLength = 30,
		SpringConstant = 30000,
		SpringDamping = 3500,
		SpringRelativeDamping = 3500,
	}
	
	local FrontAxle = self:DefineAxle( {
		Axle = {
			ForwardAngle = Angle(0,180,0),
			SteerType = LVS.WHEEL_STEER_FRONT,
			SteerAngle = 15,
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
			SteerType = LVS.WHEEL_STEER_NONE,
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
			SteerAngle = 15,
			TorqueFactor = 0.33,
			BrakeFactor = 1,
			UseHandbrake = true,
		},
		Wheels = { WheelRearLeft, WheelRearRight },
		Suspension = RearSuspensionSettings,
	} )
end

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