AddCSLuaFile()

ENT.Base 			= "aoc_itembase"
ENT.Category		= "Age of Chivalry"
ENT.PrintName		= "Dart"
ENT.Spawnable		= true

ENT.Model = "models/ageofchivalry/balista_ammo.mdl"

function ENT:PickupItem(ply)
	if not ply:HasWeapon("aoc_dart_thrown") then	
		ply:Give("aoc_dart_thrown",true)
	elseif ply:GetAmmoCount("darts") >= 999 then
		return
	end
	
	ply:GiveAmmo(1,"darts")

end