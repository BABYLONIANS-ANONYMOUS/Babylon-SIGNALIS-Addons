local path = "weapons/tfa_l4d2/rhino/"
local pref = "TFA_L4D2.RHINO"
local hudcolor = Color(255, 80, 0, 191)

TFA.AddFireSound(pref .. ".1", {path .. "fire-1.wav", path .. "fire-2.wav", path .. "fire-3.wav"}, false, ")")

TFA.AddWeaponSound(pref .. ".CylinderOpen", path .. "cylinderopen.wav")
TFA.AddWeaponSound(pref .. ".CylinderClose", path .. "cylinderclose.wav")
TFA.AddWeaponSound(pref .. ".Draw", path .. "draw.wav")
TFA.AddWeaponSound(pref .. ".DumpRounds", {path .. "revolver_dump_rounds_01.wav", path .. "revolver_dump_rounds_02.wav", path .. "revolver_dump_rounds_03.wav"})
TFA.AddWeaponSound(pref .. ".SpeedLoaderInsert", path .. "speedloaderinsert.wav")

if killicon and killicon.Add then
	killicon.Add("tfa_l4d2_rhino", "vgui/killicons/tfa_l4d2_rhino", hudcolor)
end