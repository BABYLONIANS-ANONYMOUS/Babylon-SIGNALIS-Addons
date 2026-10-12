--Attachments
TFA.AddWeaponSound("weapon_bo3_ui.equip", "weapons/bo3/shared/ui/cac_equipment_equip.wav")
TFA.AddWeaponSound("weapon_bo3_ui.remove", "weapons/bo3/shared/ui/cac_equipment_rem.wav")
--Inspect
--TFA.AddWeaponSound("weapon_bo3_ui.open", "weapons/bo3/shared/ui/cac_screen_fade.wav")
--TFA.AddWeaponSound("weapon_bo3_ui.close", "weapons/bo3/shared/ui/cac_ui_border.wav")

sound.Add(
{
    name = "weapon_bo3_ui.open",
    channel = CHAN_SATIC,
    volume = 0.3,
    soundlevel = 25,
    sound = {"weapons/bo3/shared/ui/cac_screen_fade.wav"}, 
})

sound.Add(
{
    name = "weapon_bo3_ui.close",
    channel = CHAN_SATIC,
    volume = 0.35,
    soundlevel = 25,
    sound = {"weapons/bo3/shared/ui/cac_ui_border.wav"}, 
})

sound.Add(
{
    name = "weapon_bo3_ui.zoom_toggle",
    channel = CHAN_STATIC,
    volume = 0.35,
    soundlevel = 25,
    sound = {"weapons/bo3/shared/ui/zoom_in.wav"}
})