AddCSLuaFile()

DEFINE_BASECLASS( "alarm_base" )

ENT.PrintName		= "Goldeneye Alarm"
ENT.Category		= "Alarms"

ENT.Editable		= false
ENT.Spawnable		= true
ENT.AdminOnly		= false

ENT.Model			=  "models/props_blackmesa/firealarm_light.mdl"
ENT.AlarmType		= 1 --1 basic, 2 serverwide
ENT.AlarmSND		= "goldeneye_alarm"
ENT.AlarmVolume		= 0.5
ENT.AlarmDBLvl		= 85 --75 normal, 100 siren, 120 airraid
ENT.AlarmPitch		= 100

function ENT:SpawnFunction( ply, tr )
	if !tr.Hit then return end
	
	local ent = ents.Create( self.ClassName )
	if WireLib then
		ent:SetPlayer(ply)
	end
	ent:SetPos( tr.HitPos + tr.HitNormal * 8 ) 
	ent:Spawn()
	ent:Activate()
	ent:SetSkin(1)

	return ent
end