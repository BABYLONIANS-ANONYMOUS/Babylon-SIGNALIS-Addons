local path = "weapons/tfa_cold_war_walther_mpl/"
local pref = "TFA_MPL_REMAKE"
local hudcolor = Color(255, 255, 255, 255)

sound.Add( {
	name = "TFA_WALTHER_MPL_Fire.1",
	channel = CHAN_STATIC,
	volume = 1.0,
	level = 93,
	pitch = { 100 },
	sound = {"weapons/tfa_cold_war_walther_mpl/MP7-1.wav", "weapons/tfa_cold_war_walther_mpl/MP7-2.wav", "weapons/tfa_cold_war_walther_mpl/MP7-3.wav"}
} )

TFA.AddWeaponSound(pref .. ".out", path .. "out.wav")
TFA.AddWeaponSound(pref .. ".in1", path .. "in1.wav")
TFA.AddWeaponSound(pref .. ".in2", path .. "in2.wav")
TFA.AddWeaponSound(pref .. ".pull", path .. "pull.wav")
TFA.AddWeaponSound(pref .. ".release", path .. "release.wav")

if killicon and killicon.Add then
	killicon.Add("tfa_cold_war_walther_mpl", "vgui/hud/tfa_cold_war_walther_mpl", hudcolor)
end