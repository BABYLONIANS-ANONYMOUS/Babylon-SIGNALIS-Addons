ENT.Type 			= "anim"
ENT.Base 			= "base_entity"
ENT.PrintName		= "Rock"
ENT.Spawnable		= false

sound.Add({
	name = "Rock.Hit",
	channel = CHAN_ITEM,
	volume = 1.0,
	level = 80,
	pitch = {95,110},

	sound = {
		"physics/concrete/rock_impact_hard1.wav",
		"physics/concrete/rock_impact_hard2.wav",
		"physics/concrete/rock_impact_hard3.wav",
		"physics/concrete/rock_impact_hard4.wav",
		"physics/concrete/rock_impact_hard5.wav",
		"physics/concrete/rock_impact_hard6.wav",
	},
})