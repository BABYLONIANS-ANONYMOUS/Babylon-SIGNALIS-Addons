local path = "weapons/tfa_ww2_mg42/"
local pref = "TFA_WW2_MG42"
local hudcolor = Color(255, 255, 255, 255)

sound.Add( {
	name = "TFA_WW2_MG42.1",
	channel = CHAN_STATIC,
	volume = 1.0,
	level = 93,
	pitch = { 100 },
	sound = {"weapons/tfa_ww2_mg42/mg42-1.wav", "weapons/tfa_ww2_mg42/mg42-2.wav", "weapons/tfa_ww2_mg42/mg42-3.wav", "weapons/tfa_ww2_mg42/mg42-4.wav"}
} )

TFA.AddWeaponSound(pref .. ".Boltback", path .. "mg42_boltback.wav")
TFA.AddWeaponSound(pref .. ".Boltrelease", path .. "mg42_boltrelease.wav")
TFA.AddWeaponSound(pref .. ".DrumOut", path .. "mg42_drum_out.wav")
TFA.AddWeaponSound(pref .. ".DrumIn", path .. "mg42_drum_in.wav")
TFA.AddWeaponSound(pref .. ".BulletsMovement", path .. "mg42_bullets_movement.wav")
TFA.AddWeaponSound(pref .. ".BulletsMovement1", path .. "mg42_bullets_movement1.wav")
TFA.AddWeaponSound(pref .. ".OpenCover", path .. "mg42_coveropen.wav")
TFA.AddWeaponSound(pref .. ".CloseCover", path .. "mg42_coverclose.wav")

if killicon and killicon.Add then
	killicon.Add("tfa_ww2_mg42", "vgui/hud/tfa_ww2_mg42", hudcolor)
end