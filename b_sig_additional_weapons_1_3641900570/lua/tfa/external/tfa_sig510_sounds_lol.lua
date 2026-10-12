local path = "weapons/tfa_coldwar_sig510/"
local pref = "TFA_COLDWAR_SIG510"
local hudcolor = Color(255, 255, 255, 255)

sound.Add( {
	name = "TFA_COLDWAR_SIG510.1",
	channel = CHAN_STATIC,
	volume = 1.0,
	level = 93,
	pitch = { 100 },
	sound = {"weapons/tfa_coldwar_sig510/sig510-1.wav", "weapons/tfa_coldwar_sig510/sig510-2.wav", "weapons/tfa_coldwar_sig510/sig510-3.wav"}
} )

TFA.AddWeaponSound(pref .. ".Magout", path .. "sig510_magout.wav")
TFA.AddWeaponSound(pref .. ".Magin", path .. "sig510_magin.wav")
TFA.AddWeaponSound(pref .. ".Boltrelease", path .. "sig510_boltrelease.wav")
TFA.AddWeaponSound(pref .. ".Boltback", path .. "sig510_boltback.wav")

if killicon and killicon.Add then
	killicon.Add("tfa_cold_war_chinese_type63", "vgui/hud/tfa_cold_war_chinese_type63", hudcolor)
end