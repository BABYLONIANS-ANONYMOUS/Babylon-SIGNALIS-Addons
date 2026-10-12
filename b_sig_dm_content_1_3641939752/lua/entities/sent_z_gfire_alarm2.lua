AddCSLuaFile()

DEFINE_BASECLASS( "alarm_base" )

ENT.PrintName		= " GFire Alarm bs fire (uk) - alternating 2"
ENT.Category		= "Alarms"

ENT.Editable		= false
ENT.Spawnable		= true
ENT.AdminOnly		= false

ENT.Model			=  "models/firealarm/sounder.mdl"
ENT.AlarmType		= 1 --1 basic, 2 serverwide
ENT.AlarmSND		= "bs_fire-alternating_2"
ENT.AlarmVolume		= 1
ENT.AlarmDBLvl		= 85 --75 normal, 100 siren, 120 airraid
ENT.AlarmPitch		= 100

function ENT:SpawnFunction( ply, tr )
	if !tr.Hit then return end
	
	local ent = ents.Create( self.ClassName )
	if WireLib then
		ent:SetPlayer(ply)
	end
	ent:SetPos( tr.HitPos + tr.HitNormal * 16 ) 
	ent:Spawn()
	ent:Activate()

	return ent
end