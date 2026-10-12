AddCSLuaFile()

DEFINE_BASECLASS( "alarm_base" )

ENT.PrintName		= "Security Breach Alarm"
ENT.Category		= "Alarms"

ENT.Editable		= false
ENT.Spawnable		= true
ENT.AdminOnly		= false

ENT.Model			=  "models/props_generic/loudspeaker001.mdl"
ENT.AlarmType		= 1 --1 basic, 2 serverwide
ENT.AlarmSND		= "Security_Breach_Alarm"
ENT.AlarmVolume		= 1
ENT.AlarmDBLvl		= 90 --75 normal, 100 siren, 140 airraid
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