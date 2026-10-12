local path = "weapons/tfa_ww2_mp44_gfo/"
local pref = "TFA_WW2_MLG_STG44"
local hudcolor = Color(255, 255, 255, 255)

sound.Add( {
	name = "TFA_WW2_MLG_STG44.Single",
	channel = CHAN_STATIC,
	volume = 1.0,
	level = 93,
	pitch = { 100 },
	sound = {"weapons/tfa_ww2_mp44_gfo/stg44-1.wav", "weapons/tfa_ww2_mp44_gfo/stg44-2.wav", "weapons/tfa_ww2_mp44_gfo/stg44-3.wav"}
} )

TFA.AddWeaponSound(pref .. ".Magrelease", path .. "stg44_magrelease.wav")
TFA.AddWeaponSound(pref .. ".Magout", path .. "stg44_magout.wav")
TFA.AddWeaponSound(pref .. ".ROF", path .. "stg44_fireselect.wav")
TFA.AddWeaponSound(pref .. ".Magin", path .. "stg44_magin.wav")
TFA.AddWeaponSound(pref .. ".Boltrelease", path .. "stg44_slideforward.wav")
TFA.AddWeaponSound(pref .. ".Boltback", path .. "stg44_slideback.wav")
TFA.AddWeaponSound(pref .. ".Empty", path .. "stg44_empty.wav")

if killicon and killicon.Add then
	killicon.Add("tfa_ww2_mlg_stg44", "vgui/hud/tfa_ww2_mlg_stg44", hudcolor)
end