local path = "weapons/tfa_ww2_g41/"
local pref = "TFA_WW2_G41"
local hudcolor = Color(255, 255, 255, 255)

TFA.AddWeaponSound(pref .. ".Draw", path .. "equip.wav")
TFA.AddWeaponSound(pref .. ".ClipOut", path .. "g41_clipout.wav")
TFA.AddWeaponSound(pref .. ".ClipIn", path .. "g41_clipin.wav")
TFA.AddWeaponSound(pref .. ".BoltForward", path .. "g41_boltforward.wav")
TFA.AddWeaponSound(pref .. ".BoltBack", path .. "g41_boltback.wav")
TFA.AddWeaponSound(pref .. ".StripperclipEject", path .. "g41_stripperclip_eject.wav")

if killicon and killicon.Add then
	killicon.Add("tfa_ww2_g41", "vgui/hud/tfa_ww2_g41", hudcolor)
end