AddCSLuaFile()

DEFINE_BASECLASS( "alarm_base" )

ENT.PrintName		= "LCARS Biohazard Warning"
ENT.Category		= "Alarms"

ENT.Editable		= false
ENT.Spawnable		= true
ENT.AdminOnly		= true

ENT.Model			=  "models/props_stu/siren_001.mdl"
ENT.AlarmType		= 2 --1 basic, 2 serverwide
ENT.AlarmSND		= "LCARS_Biohazard_Warning"
ENT.AlarmVolume		= 1
ENT.AlarmDBLvl		= 120 --75 normal, 100 siren, 120 airraid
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