include("shared.lua")
include("sh_turret.lua")

function ENT:OnSpawn()
	self:CreateBonePoseParameter( "side_hatch", 1, Angle(0,0,0), Angle(0,0,0), Vector(0,0,0), Vector(0,0,0) )
	self:CreateBonePoseParameter( "side_hatch", 2, Angle(0,0,0), Angle(0,0,0), Vector(0,0,0), Vector(0,0,0) )
	self:CreateBonePoseParameter( "rear_hatch", 3, Angle(0,0,0), Angle(0,0,0), Vector(0,0,0), Vector(0,0,0) )
	self:CreateBonePoseParameter( "rear_hatch", 4, Angle(0,0,0), Angle(0,0,0), Vector(0,0,0), Vector(0,0,0) )
	self:CreateBonePoseParameter( "autocannon_rotationZ", 5, Angle(0,0,0), Angle(0,0,0), Vector(0,0,0), Vector(0,0,0) )
	self:CreateBonePoseParameter( "autocannon_rotationY", 6, Angle(0,0,0), Angle(0,0,0), Vector(0,0,0), Vector(0,0,0) )
	--local mins,maxs = self:GetRenderBounds()
	--self:SetRenderBounds(mins,maxs + Vector(200,200,200))
end

function ENT:OnEngineActiveChanged( Active )
	if Active then
		self:EmitSound( "lvs/vehicles/scp_apc/APC_Engine_Start.wav", 75, 100,  LVS.EngineVolume )
	else
		self:EmitSound( "lvs/vehicles/scp_apc/APC_Engine_Off.wav", 75, 100,  LVS.EngineVolume )
	end
end

function ENT:OnChangeGear( oldGear, newGear )
    self:SuppressViewPunch( self.TransShiftSpeed )
end