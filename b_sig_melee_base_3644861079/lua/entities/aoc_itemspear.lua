AddCSLuaFile()

ENT.Base 			= "aoc_itembase"
ENT.Category		= "Age of Chivalry"
ENT.PrintName		= "Javelin"
ENT.Spawnable		= true

ENT.Model = "models/weapons/ageofchivalry/w_spear.mdl"

function ENT:PickupItem(ply)
	if not ply:HasWeapon("aoc_spear_thrown") then	
		ply:Give("aoc_spear_thrown",true)
	elseif ply:GetAmmoCount("spears") >= 999 then
		return
	end
	
	ply:GiveAmmo(1,"spears")

end