AddCSLuaFile()

ENT.Base 			= "aoc_itembase"
ENT.Category		= "Age of Chivalry"
ENT.PrintName		= "Knife"
ENT.Spawnable		= true

ENT.Model = "models/weapons/ageofchivalry/w_dagger2.mdl"

function ENT:PickupItem(ply)
	if not ply:HasWeapon("aoc_dagger_thrown") then	
		ply:Give("aoc_dagger_thrown",true)
	elseif ply:GetAmmoCount("daggers") >= 999 then
		return
	end
	
	ply:GiveAmmo(1,"daggers")

end