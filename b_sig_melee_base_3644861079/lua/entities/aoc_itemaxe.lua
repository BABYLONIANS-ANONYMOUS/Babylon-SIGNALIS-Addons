AddCSLuaFile()

ENT.Base 			= "aoc_itembase"
ENT.Category		= "Age of Chivalry"
ENT.PrintName		= "Axe"
ENT.Spawnable		= true

ENT.Model = "models/weapons/ageofchivalry/w_throwable_axe.mdl"

function ENT:PickupItem(ply)
	if not ply:HasWeapon("aoc_axe_thrown") then	
		ply:Give("aoc_axe_thrown",true)
	elseif ply:GetAmmoCount("axes") >= 999 then
		return
	end
	
	ply:GiveAmmo(1,"axes")
end