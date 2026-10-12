-- shared shotgun
TFA.AddFireSound("weapon_bo3_shotgun.TailInside", {"weapons/bo3/shotgun/shared/wpn_shotgun_decay_int.wav"}, false, ")")
TFA.AddFireSound("weapon_bo3_shotgun.TailOutside", {"weapons/bo3/shotgun/shared/wpn_shotgun_decay_close_ext.wav"}, false, ")")

-- olympia
TFA.AddFireSound("weapon_bo3_olympia.fire", {"weapons/bo3/shotgun/olympia/wpn_shotgun_olympia_fire.wav"}, true, ")")
TFA.AddFireSound("weapon_bo3_olympia.fire_supp", {"weapons/bo3/shotgun/olympia/wpn_shotgun_olympia_fire_supp.wav"}, true, ")")

TFA.AddWeaponSound("weapon_bo3_olympia.latch", {"weapons/bo3/shotgun/olympia/fly_olympia_latch_open.wav"})
TFA.AddWeaponSound("weapon_bo3_olympia.open", "weapons/bo3/shotgun/olympia/fly_olympia_barrel_open.wav")
TFA.AddWeaponSound("weapon_bo3_olympia.close", "weapons/bo3/shotgun/olympia/fly_olympia_barrel_close.wav")
TFA.AddWeaponSound("weapon_bo3_olympia.spring", {"weapons/bo3/shotgun/olympia/fly_olympia_spring.wav"})
TFA.AddWeaponSound("weapon_bo3_olympia.shell_1", "weapons/bo3/shotgun/olympia/fly_olympia_shell_1.wav")
TFA.AddWeaponSound("weapon_bo3_olympia.shell_2", "weapons/bo3/shotgun/olympia/fly_olympia_shell_2.wav")

if CLIENT then
killicon.Add( "tfa_bo3_olympia", "vgui/killicons/tfa_bo3_olympia", Color( 255, 0, 0, 255 ) )
end