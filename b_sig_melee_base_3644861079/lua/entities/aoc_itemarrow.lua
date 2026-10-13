AddCSLuaFile()

ENT.Base 			= "aoc_itembase"
ENT.Category		= "Age of Chivalry"
ENT.PrintName		= "Arrow"
ENT.Spawnable		= true

ENT.Model = "models/weapons/ageofchivalry/aoc_arrow.mdl"

function ENT:PickupItem(ply)
	ply:GiveAmmo(1,"arrows")
end