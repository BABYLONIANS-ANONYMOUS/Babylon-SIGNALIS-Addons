--Gear accents
--TFA.AddWeaponSound("weapon_bo3_gear.rattle", {"weapons/bo3/shared/gear/gear_rattle_13.wav", "weapons/bo3/shared/gear/gear_rattle_15.wav", "weapons/bo3/shared/gear/gear_rattle_16.wav", "weapons/bo3/shared/gear/gear_rattle_17.wav", "weapons/bo3/shared/gear/gear_rattle_18.wav", "weapons/bo3/shared/gear/gear_rattle_19.wav", "weapons/bo3/shared/gear/gear_rattle_20.wav", "weapons/bo3/shared/gear/gear_rattle_21.wav", "weapons/bo3/shared/gear/gear_rattle_22.wav", "weapons/bo3/shared/gear/gear_rattle_23.wav", "weapons/bo3/shared/gear/gear_rattle_24.wav", "weapons/bo3/shared/gear/gear_rattle_25.wav", "weapons/bo3/shared/gear/gear_rattle_27.wav", "weapons/bo3/shared/gear/gear_rattle_28.wav", "weapons/bo3/shared/gear/gear_rattle_29.wav", "weapons/bo3/shared/gear/gear_rattle_30.wav", "weapons/bo3/shared/gear/gear_rattle_31.wav", "weapons/bo3/shared/gear/gear_rattle_32.wav", "weapons/bo3/shared/gear/gear_rattle_45.wav", "weapons/bo3/shared/gear/gear_rattle_46.wav", "weapons/bo3/shared/gear/gear_rattle_47.wav", "weapons/bo3/shared/gear/gear_rattle_48.wav", "weapons/bo3/shared/gear/gear_rattle_49.wav", "weapons/bo3/shared/gear/gear_rattle_50.wav", "weapons/bo3/shared/gear/gear_rattle_51.wav"})
sound.Add(
{
    name = "weapon_bo3_gear.rattle",
    channel = CHAN_SATIC,
    volume = 0.35,
    soundlevel = 75,
    sound = {"weapons/bo3/shared/gear/gear_rattle_13.wav", "weapons/bo3/shared/gear/gear_rattle_15.wav", "weapons/bo3/shared/gear/gear_rattle_16.wav", "weapons/bo3/shared/gear/gear_rattle_17.wav", "weapons/bo3/shared/gear/gear_rattle_18.wav", "weapons/bo3/shared/gear/gear_rattle_19.wav", "weapons/bo3/shared/gear/gear_rattle_20.wav", "weapons/bo3/shared/gear/gear_rattle_21.wav", "weapons/bo3/shared/gear/gear_rattle_22.wav", "weapons/bo3/shared/gear/gear_rattle_23.wav", "weapons/bo3/shared/gear/gear_rattle_24.wav", "weapons/bo3/shared/gear/gear_rattle_25.wav", "weapons/bo3/shared/gear/gear_rattle_27.wav", "weapons/bo3/shared/gear/gear_rattle_28.wav", "weapons/bo3/shared/gear/gear_rattle_29.wav", "weapons/bo3/shared/gear/gear_rattle_30.wav", "weapons/bo3/shared/gear/gear_rattle_31.wav", "weapons/bo3/shared/gear/gear_rattle_32.wav", "weapons/bo3/shared/gear/gear_rattle_45.wav", "weapons/bo3/shared/gear/gear_rattle_46.wav", "weapons/bo3/shared/gear/gear_rattle_47.wav", "weapons/bo3/shared/gear/gear_rattle_48.wav", "weapons/bo3/shared/gear/gear_rattle_49.wav", "weapons/bo3/shared/gear/gear_rattle_50.wav", "weapons/bo3/shared/gear/gear_rattle_51.wav"}, 
})
--Melee accents
TFA.AddWeaponSound("weapon_bo3_melee.whoosh", {"weapons/bo3/shared/bash/melee_whoosh_00.wav", "weapons/bo3/shared/bash/melee_whoosh_01.wav", "weapons/bo3/shared/bash/melee_whoosh_02.wav"})
TFA.AddWeaponSound("weapon_bo3_melee.hit", {"weapons/bo3/shared/bash/rifle_hit_00.wav", "weapons/bo3/shared/bash/rifle_hitt_01.wav"})
--Cloth accents
sound.Add(
{
    name = "weapon_bo3_cloth.short",
    channel = CHAN_SATIC,
    volume = 0.45,
    soundlevel = 75,
    sound = {"weapons/bo3/shared/cloth/fly_cloth_shrt_00.wav", "weapons/bo3/shared/cloth/fly_cloth_shrt_01.wav", "weapons/bo3/shared/cloth/fly_cloth_shrt_02.wav", "weapons/bo3/shared/cloth/fly_cloth_shrt_03.wav", "weapons/bo3/shared/cloth/fly_cloth_shrt_04.wav", "weapons/bo3/shared/cloth/fly_cloth_shrt_05.wav", "weapons/bo3/shared/cloth/fly_cloth_shrt_06.wav"}, 
})

sound.Add(
{
    name = "weapon_bo3_cloth.med",
    channel = CHAN_SATIC,
    volume = 0.4,
    soundlevel = 75,
    sound = {"weapons/bo3/shared/cloth/fly_cloth_med_00.wav", "weapons/bo3/shared/cloth/fly_cloth_med_01.wav", "weapons/bo3/shared/cloth/fly_cloth_med_02.wav", "weapons/bo3/shared/cloth/fly_cloth_med_03.wav", "weapons/bo3/shared/cloth/fly_cloth_med_04.wav", "weapons/bo3/shared/cloth/fly_cloth_med_05.wav", "weapons/bo3/shared/cloth/fly_cloth_med_06.wav", "weapons/bo3/shared/cloth/fly_cloth_med_07.wav", "weapons/bo3/shared/cloth/fly_cloth_med_08.wav"}, 
})

sound.Add(
{
    name = "weapon_bo3_cloth.heavy",
    channel = CHAN_SATIC,
    volume = 0.4,
    soundlevel = 75,
    sound = {"weapons/bo3/shared/cloth/fly_heavy_cloth_long_00.wav"}, 
})
--TFA.AddWeaponSound("weapon_bo3_cloth.short", {"weapons/bo3/shared/cloth/fly_cloth_shrt_00.wav", "weapons/bo3/shared/cloth/fly_cloth_shrt_01.wav", "weapons/bo3/shared/cloth/fly_cloth_shrt_02.wav", "weapons/bo3/shared/cloth/fly_cloth_shrt_03.wav", "weapons/bo3/shared/cloth/fly_cloth_shrt_04.wav", "weapons/bo3/shared/cloth/fly_cloth_shrt_05.wav", "weapons/bo3/shared/cloth/fly_cloth_shrt_06.wav"})
--TFA.AddWeaponSound("weapon_bo3_cloth.med", {"weapons/bo3/shared/cloth/fly_cloth_med_00.wav", "weapons/bo3/shared/cloth/fly_cloth_med_01.wav", "weapons/bo3/shared/cloth/fly_cloth_med_02.wav", "weapons/bo3/shared/cloth/fly_cloth_med_03.wav", "weapons/bo3/shared/cloth/fly_cloth_med_04.wav", "weapons/bo3/shared/cloth/fly_cloth_med_05.wav", "weapons/bo3/shared/cloth/fly_cloth_med_06.wav", "weapons/bo3/shared/cloth/fly_cloth_med_07.wav", "weapons/bo3/shared/cloth/fly_cloth_med_08.wav"})
--TFA.AddWeaponSound("weapon_bo3_cloth.heavy", {"weapons/bo3/shared/cloth/fly_heavy_cloth_long_00.wav"})
