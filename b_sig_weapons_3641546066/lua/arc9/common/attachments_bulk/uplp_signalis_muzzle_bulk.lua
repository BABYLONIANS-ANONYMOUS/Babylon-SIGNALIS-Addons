local ATT = {}

local iconfolder = "entities/uplp_attachements/"
local defatt = "arc9/def_att_icons/"

---------- uplp_signalis_8mm_supp

ATT = {}

ATT.PrintName = "Type-84 Suppressor"
ATT.CompactName = "T-89 Supp."
ATT.Description = ATT.PrintName

ATT.Icon = Material("entities/uplp_attachements/type84/supp_hv.png", "mips smooth")
ATT.Category = "uplp_signalis_muzzle"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.Model = "models/weapons/arc9/uplp/signalis/muzzle_drache_supp.mdl"
ATT.MuzzleDevice = true
ATT.ModelAngleOffset = Angle(0, 0, 180)
ATT.ModelBodygroups = "1"
ATT.ModelOffset = Vector(-3.9, 0, 0)

ATT.ActivateElements = {"uplp_suppr_used"}

ATT.Silencer = true
ATT.MuzzleParticleOverride = "muzzleflash_suppressed"
ATT.MuzzleParticleOverride_Priority = 10
ATT.MuzzleDevice = true

ATT.ShootVolumeMult = 0.7

ATT.SwayAdd = 0.3
ATT.BarrelLengthAdd = 3
ATT.SpreadMult = 0.9
ATT.AimDownSightsTimeAdd = 0.02
ATT.SprintToFireTimeAdd = 0.02
ATT.RecoilMult = 0.85

ATT.CustomPros = {
[ARC9:GetPhrase("uplp_stat_suppressed")] = " ",
}

ARC9.LoadAttachment(ATT, "uplp_signalis_8mm_supp")

---------- uplp_signalis_10mm_supp

ATT = {}

ATT.PrintName = "Type-75 Suppressor"
ATT.CompactName = "T-75 Supp."
ATT.Description = ATT.PrintName

ATT.Icon = Material("entities/uplp_attachements/type75/10mmsupp.png", "mips smooth")
ATT.Category = "uplp_signalis_muzzle"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.Model = "models/weapons/arc9/uplp/signalis/muzzle_10mm_supp.mdl"
ATT.MuzzleDevice = true
ATT.ModelAngleOffset = Angle(0, 0, 180)

ATT.ActivateElements = {"uplp_suppr_used"}

ATT.Silencer = true
ATT.MuzzleParticleOverride = "muzzleflash_suppressed"
ATT.MuzzleParticleOverride_Priority = 10
ATT.MuzzleDevice = true

ATT.ShootVolumeMult = 0.75

ATT.BarrelLengthAdd = 4
ATT.RangeMaxMult = 0.85
ATT.AimDownSightsTimeAdd = 0.04
ATT.SprintToFireTimeAdd = 0.03

ATT.CustomPros = {
[ARC9:GetPhrase("uplp_stat_suppressed")] = " ",
}

ARC9.LoadAttachment(ATT, "uplp_signalis_10mm_supp")

---------- uplp_signalis_thread_prot

ATT = {}

ATT.PrintName = "Thread Protector"
ATT.CompactName = "Thread Prot."
ATT.Description = ATT.PrintName

ATT.Icon = Material("entities/uplp_attachements/signalis_threadprot.png", "mips smooth")
ATT.Category = "uplp_signalis_muzzle"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.Model = "models/weapons/arc9/uplp/signalis/muzzle_thread_prot.mdl"
ATT.MuzzleDevice = true
ATT.ModelAngleOffset = Angle(0, 0, 180)

ATT.ActivateElements = {"uplp_muzzle_used"}

ATT.MuzzleDevice = true

ARC9.LoadAttachment(ATT, "uplp_signalis_thread_prot")

---------- uplp_signalis_type89_comp

ATT = {}

ATT.PrintName = "Type-89 Compensator"
ATT.CompactName = "T-89 Comp."
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "type89/comp.png", "mips smooth")
ATT.Category = "uplp_signalis_muzzle_rifle"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.Model = "models/weapons/arc9/uplp/signalis/muzzle_rifle_comp.mdl"
ATT.MuzzleDevice = true
ATT.ModelAngleOffset = Angle(0, 0, 0)
ATT.MuzzleParticleOverride = "muzzleflash_svd"
ATT.MuzzleParticleOverride_Priority = 7

ATT.ActivateElements = {"uplp_muzzle_used"}

ATT.RecoilRandomUpMult = 0.95
ATT.RecoilRandomSideMult = 0.85

ATT.BarrelLengthAdd = 1
ATT.SpeedMultSights = 0.95

ATT.Attachments = {
	{
        PrintName = "Bayonet",
        Category = {"uplp_signalis_type89_bayonet"},
        DefaultIcon = Material(defatt .. "bayonet.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "root",
        Pos = Vector(-1, 0, 0),
        Ang = Angle(0, 0, 0),
        Scale = 1
    },
}

ARC9.LoadAttachment(ATT, "uplp_signalis_type89_comp")