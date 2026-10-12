-- decay
--TFA.AddFireSound("weapon_bo3_smgs.TailOutsideFar", {"weapons/bo3/smgs/shared/wpn_smg_decay_ext_00.wav", "weapons/bo3/smgs/shared/wpn_smg_decay_ext_01.wav"}, false, ")")
TFA.AddFireSound("weapon_bo3_smgs.TailOutside", {"weapons/bo3/smgs/shared/wpn_smg_decay_close_ext.wav"}, true, ")")
TFA.AddFireSound("weapon_bo3_smgs.TailInside", {"weapons/bo3/smgs/shared/wpn_pistol_decay_int.wav"}, true, ")")

-- kuda
TFA.AddFireSound("weapon_bo3_kuda.fire", {"weapons/bo3/smgs/kuda/wpn_smg_standard_start.wav"}, true, ")")

sound.Add({name = "weapon_bo3_kuda.fire_loop", channel = CHAN_WEAPON, level = 140, pitch = 100, sound = "weapons/bo3/smgs/kuda/wpn_smg_standard_loop.wav"})
sound.Add({name = "weapon_bo3_kuda.fire_loop_rapid", channel = CHAN_WEAPON, level = 140, pitch = 100, sound = "weapons/bo3/smgs/kuda/wpn_smg_standard_loop_rapid.wav"})
TFA.AddFireSound("weapon_bo3_kuda.fire_end", {"weapons/bo3/smgs/kuda/wpn_smg_standard_stop.wav"}, true, ")")
--silenced
TFA.AddFireSound("weapon_bo3_kuda.fire_silenced", {"weapons/bo3/smgs/kuda/wpn_standard_sil_start.wav"}, true, ")")
sound.Add({name = "weapon_bo3_kuda.fire_silenced_loop", channel = CHAN_WEAPON, level = 140, pitch = 100, sound = "weapons/bo3/smgs/kuda/wpn_standard_sil_loop.wav"})
sound.Add({name = "weapon_bo3_kuda.fire_silenced_loop_rapid", channel = CHAN_WEAPON, level = 140, pitch = 100, sound = "weapons/bo3/smgs/kuda/wpn_standard_sil_loop_rapid.wav"})
TFA.AddFireSound("weapon_bo3_kuda.fire_silenced_end", {"weapons/bo3/smgs/kuda/wpn_standard_sil_stop.wav"}, true, ")")

TFA.AddWeaponSound("weapon_bo3_kuda.mag_out", "weapons/bo3/smgs/kuda/fly_ap9_mag_out_00.wav")
TFA.AddWeaponSound("weapon_bo3_kuda.mag_in", "weapons/bo3/smgs/kuda/fly_ap9_mag_in_00.wav")
TFA.AddWeaponSound("weapon_bo3_kuda.bolt_back", "weapons/bo3/smgs/kuda/fly_ap9_bolt_back.wav")
TFA.AddWeaponSound("weapon_bo3_kuda.bolt_forward", "weapons/bo3/smgs/kuda/fly_ap9_bolt_forward.wav")

--Gear accents
--TFA.AddWeaponSound("weapon_bo3_gear.rattle", {"weapons/bo3/shared/gear/gear_rattle_13.wav", "weapons/bo3/shared/gear/gear_rattle_15.wav", "weapons/bo3/shared/gear/gear_rattle_16.wav", "weapons/bo3/shared/gear/gear_rattle_17.wav", "weapons/bo3/shared/gear/gear_rattle_18.wav", "weapons/bo3/shared/gear/gear_rattle_19.wav", "weapons/bo3/shared/gear/gear_rattle_20.wav", "weapons/bo3/shared/gear/gear_rattle_21.wav", "weapons/bo3/shared/gear/gear_rattle_22.wav", "weapons/bo3/shared/gear/gear_rattle_23.wav", "weapons/bo3/shared/gear/gear_rattle_24.wav", "weapons/bo3/shared/gear/gear_rattle_25.wav", "weapons/bo3/shared/gear/gear_rattle_27.wav", "weapons/bo3/shared/gear/gear_rattle_28.wav", "weapons/bo3/shared/gear/gear_rattle_29.wav", "weapons/bo3/shared/gear/gear_rattle_30.wav", "weapons/bo3/shared/gear/gear_rattle_31.wav", "weapons/bo3/shared/gear/gear_rattle_32.wav", "weapons/bo3/shared/gear/gear_rattle_45.wav", "weapons/bo3/shared/gear/gear_rattle_46.wav", "weapons/bo3/shared/gear/gear_rattle_47.wav", "weapons/bo3/shared/gear/gear_rattle_48.wav", "weapons/bo3/shared/gear/gear_rattle_49.wav", "weapons/bo3/shared/gear/gear_rattle_50.wav", "weapons/bo3/shared/gear/gear_rattle_51.wav"})

if CLIENT then
--killicon.Add( "tfa_bo3_hvk30", "vgui/killicons/tfa_bo3_hvk30", Color( 255, 0, 0, 255 ) )
end 