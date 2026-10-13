include("shared.lua")

function ENT:OnSpawn()
	self:CreateBonePoseParameter( "left_door", 2, Angle(0,0,0), Angle(0,0,105), Vector(0,0,0), Vector(0,0,0) )
--	self:CreateBonePoseParameter( "vehicle_steer", 5, Angle(0,0,0), Angle(0,0,0), Vector(-128.393,-27.912,67.546), Vector(-128.393,-27.912,67.546) )
--	self:CreateBonePoseParameter( "tacho_gauge", 4, Angle(0,0,0), Angle(0,0,120), Vector(-140.729,-26.078,72.521), Vector(0,0,0) )
--	self:CreateBonePoseParameter( "vehicle_gauge", 1, Angle(0,0,0), Angle(0,0,120), Vector(-140.752,-34.964,72.547), Vector(-140.752,-34.964,72.547) )
	
end

function ENT:UpdatePoseParameters( steer, speed_kmh, engine_rpm )
	self:SetPoseParameter( "vehicle_steer", steer * 2.5 ) -- keep default behavior
	self:SetPoseParameter( "tacho_gauge", engine_rpm / 9000 )
	self:SetPoseParameter( "vehicle_gauge", speed_kmh / 240 )
end

function ENT:OnEngineActiveChanged( Active )
	if Active then
		self:EmitSound( "lvs/vehicles/generic/engine_start1.wav", 75, 100,  LVS.EngineVolume )
	else
		self:EmitSound( "lvs/vehicles/scp_truck/scp_truck_engine_off.wav", 75, 100,  LVS.EngineVolume )
	end
end

function ENT:OnChangeGear( oldGear, newGear )
    self:SuppressViewPunch( self.TransShiftSpeed )
end