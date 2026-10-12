local path = "weapons/tfa_ww2_pzb39/"
local pref = "TFA_WW2_PZB39"
local hudcolor = Color(255, 255, 255, 255)

TFA.AddWeaponSound(pref .. ".OpenLever", path .. "pzb39_leveropen.wav")
TFA.AddWeaponSound(pref .. ".AmmoBoxout", path .. "pzb39_ammoboxout.wav")
TFA.AddWeaponSound(pref .. ".AmmoBoxin", path .. "pzb39_ammoboxin.wav")
TFA.AddWeaponSound(pref .. ".OpenRightAmmoBox", path .. "pzb39_openrightammobox.wav")
TFA.AddWeaponSound(pref .. ".CloseRightAmmobox", path .. "pzb39_closerightammobox.wav")
TFA.AddWeaponSound(pref .. ".CloseLever", path .. "pzb39_leverclose.wav")
TFA.AddWeaponSound(pref .. ".Tap", path .. "pzb39_tap.wav")
TFA.AddWeaponSound(pref .. ".InsertRound", path .. "pzb39_insertround.wav")
TFA.AddWeaponSound(pref .. ".Safety", path .. "pzb39_safety.wav")

if killicon and killicon.Add then
	killicon.Add("tfa_ww2_pbz39", "vgui/hud/tfa_ww2_pbz39", hudcolor)
end