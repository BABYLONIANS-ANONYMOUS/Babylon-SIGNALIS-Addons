AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
AddCSLuaFile("sh_anim.lua")
include("shared.lua")

function SWEP:EmitPredictedSound(snd)
	if game.SinglePlayer() then
		self:EmitSound(snd)
	end
end