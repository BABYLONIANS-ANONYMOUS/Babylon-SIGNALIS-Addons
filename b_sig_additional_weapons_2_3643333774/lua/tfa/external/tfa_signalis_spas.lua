local path = "weapons/sravage/"
local pref = "sravage"
local hudcolor = Color(255, 255, 255, 255)

TFA.AddFireSound("TFA_COD13_SPAS12.1", path .. "shotgun_fire_player_01.wav", true, ")" )
TFA.AddFireSound("TFA_COD13_SPAS12.2", path .. "fire_sil.wav", true, ")" )
TFA.AddWeaponSound(pref .. ".First_Raise", path .. "first_raise.wav")
TFA.AddWeaponSound(pref .. ".Insert_Shell", { path .. "insertshell-1.wav", path .. "insertshell-2.wav", path .. "insertshell-3.wav" })
TFA.AddWeaponSound(pref .. ".Pump", path .. "pump.wav")
TFA.AddWeaponSound(pref .. ".Rechamber_Shell", path .. "rechamber_shell.wav")

--if killicon and killicon.Add then
--	killicon.Add("", "", hudcolor)
--end