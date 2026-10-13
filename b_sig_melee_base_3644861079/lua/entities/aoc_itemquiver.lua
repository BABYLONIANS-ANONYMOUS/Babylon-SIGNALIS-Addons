AddCSLuaFile()

ENT.Base 			= "aoc_itembase"
ENT.Category		= "Age of Chivalry"
ENT.PrintName		= "Arrows"
ENT.Spawnable		= true

ENT.Model = "models/weapons/ageofchivalry/quiver.mdl"

function ENT:PickupItem(ply)
	ply:GiveAmmo(10,"arrows")
end