include("shared.lua")

SWEP.PrintName = "AOC"
SWEP.UseHands = true
SWEP.Slot = 0
SWEP.SlotPos = 0
SWEP.AutoSwitchFrom = true
SWEP.AutoSwitchTo = true
SWEP.ViewModelFOV = 60
SWEP.DrawCrosshair = true

SWEP.BobScale = 1
SWEP.SwayScale = 1

SWEP.Weight = 5
SWEP.DrawAmmo = false
	
function SWEP:EmitPredictedSound(snd)
	if not game.SinglePlayer() then
		self:EmitSound(snd)
	end
end
