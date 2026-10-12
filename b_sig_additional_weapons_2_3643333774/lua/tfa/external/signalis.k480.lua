local path = "weapons/signalis/k480/"
local pref = "SIGNALIS.K480"
local hudcolor = Color(255, 80, 0, 191)


TFA.AddFireSound("SIGNALIS.K480", {"weapons/signalis/k480/pt25_fire_fp_131.wav","weapons/signalis/k480/pt25_fire_fp_132.wav","weapons/signalis/k480/pt25_fire_fp_133.wav","weapons/signalis/k480/pt25_fire_fp_134.wav"}, false, ")" )

TFA.AddWeaponSound(pref .. ".CylinderOpen", path .. "cylinderopen.wav")
TFA.AddWeaponSound(pref .. ".CylinderClose", path .. "cylinderclose.wav")
TFA.AddWeaponSound(pref .. ".Draw", path .. "draw.wav")
TFA.AddWeaponSound(pref .. ".DumpRounds", {path .. "revolver_dump_rounds_01.wav", path .. "revolver_dump_rounds_02.wav", path .. "revolver_dump_rounds_03.wav"})
TFA.AddWeaponSound(pref .. ".SpeedLoaderInsert", path .. "speedloaderinsert.wav")

if killicon and killicon.Add then
	killicon.Add("k480_srurmwind", "vgui/killicons/k480", hudcolor)
end