local path = "weapons/tfa_isonzo_mannlicherschon1903/"
local pref = "TFA_ISONZO_MANNLICHERSCHON1903"
local hudcolor = Color(255, 255, 255, 255)

sound.Add( {
	name = "TFA_ISONZO_MANNLICHERSCHON1903.1",
	channel = CHAN_STATIC,
	volume = 1.0,
	level = 93,
	pitch = { 100 },
	sound = {"weapons/tfa_isonzo_mannlicherschon1903/mannlicherschon_1.wav", "weapons/tfa_isonzo_mannlicherschon1903/mannlicherschon_2.wav", "weapons/tfa_isonzo_mannlicherschon1903/mannlicherschon_3.wav"}
} )

TFA.AddWeaponSound(pref .. ".Boltrelease", path .. "mannlicherschon_boltrelease.wav")
TFA.AddWeaponSound(pref .. ".Boltback", path .. "mannlicherschon_boltback.wav")
TFA.AddWeaponSound(pref .. ".Boltforward", path .. "mannlicherschon_boltforward.wav")
TFA.AddWeaponSound(pref .. ".BoltLatch", path .. "mannlicherschon_boltlatch.wav")
TFA.AddWeaponSound(pref .. ".Roundsin", path .. "g88_bulletsin.wav")
TFA.AddWeaponSound(pref .. ".Roundin", path .. "type30_38_bulletin.wav")
TFA.AddWeaponSound(pref .. ".StripperClipEject", path .. "kar98_clipremove.wav")
TFA.AddWeaponSound(pref .. ".Magin", path .. "g88_magin.wav")

if killicon and killicon.Add then
              killicon.Add("tfa_isonzo_mannlicher_schonauer", "vgui/hud/tfa_isonzo_mannlicher_schonauer", hudcolor)
end