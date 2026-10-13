local ATT = {}

local iconfolder = "entities/uplp_attachements/"
local iconfoldersg = "entities/uplp_attachements/vepr/ammo/"

-------------------- ACTIONS
---------- uplp_signalis_ks23_semi

ATT = {}

ATT.PrintName = "Semi-Automatic Action"
ATT.CompactName = "Semi-Auto"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ks23/semi.png", "mips smooth")

ATT.Category = "uplp_signalis_ks23_action"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivateElements = {"uplp_signalis_ks23_semi"}

ATT.Firemodes = {
--	{ 
--		Mode = 1, -- Pump
--		PrintName = ARC9:GetPhrase("uplp_firemode_pump"),
--		ManualAction = true,
--		ManualActionNoLastCycle = true,
--		NoShellEjectManualAction = true,
--		uplp_semi = true,
--		SuppressEmptySuffix = true,
--		DispersionSpreadAddHipFire = -0.01,
--		SpreadMult = 0.8,
--		DamageMaxMult = 1.25, -- blehh :p
--		SweetSpotDamageMult = 1.25, -- blehh :p

--		RPM = 250,
--	},
	{
		Mode = 1, -- Semi
		ManualAction = false,
		SweetSpotDamageMult = 0.8,
	},
}

ATT.RecoilMult = 1.1
ATT.RecoilSideMult = 0.9
ATT.SpreadAddRecoil = 0.001
ATT.SpreadAdd = 0.002
ATT.CustomPros = {
    [ARC9:GetPhrase("uplp_signalis_glock_trigger_semi.printname")] = ARC9:GetPhrase("autostat.enable.pre"),
}

ARC9.LoadAttachment(ATT, "uplp_signalis_ks23_semi")

-------------------- BARRELS
---------- uplp_signalis_ks23_sawed

ATT = {}

ATT.PrintName = "Breaching Barrel"
ATT.CompactName = "Short"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ks23/barrel_breach.png", "mips smooth")
ATT.Category = "uplp_signalis_ks23_barrel"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

-- Positives
ATT.AimDownSightsTimeAdd = -0.06
ATT.SprintToFireTimeAdd = -0.06
ATT.SpeedAdd = 0.04
ATT.BarrelLength = 24
ATT.RecoilMult = 0.9
ATT.SwayAdd = -0.2
ATT.ReloadTimeMult = 0.95

-- Negatives
ATT.SpreadAdd = 0.02
ATT.RangeMaxAdd = -10 / ARC9.HUToM
ATT.PhysBulletMuzzleVelocityMult = 0.9

ARC9.LoadAttachment(ATT, "uplp_signalis_ks23_sawed")

--------------------- STOCKS
---------- uplp_signalis_ks23_stock

ATT = {}

ATT.PrintName = "Stock" 
ATT.CompactName = "Stock"
ATT.Icon = Material(iconfolder .. "ks23/stock.png", "mips smooth")
ATT.Description = ""

ATT.Model = "models/weapons/arc9/signalis/uplp/ks23_stock_ik.mdl"
ATT.ModelBodygroups = "0"
ATT.RHIK = true
ATT.RHIK_Priority = 100

ATT.ActivePos = Vector(-2, 1, 0)

ATT.IronSights = {
     Pos = Vector(-3.725, -2, 1.468),
     Ang = Angle(0.025, 0.715, 0.59),
     Magnification = 1.15,
     ViewModelFOV = 55,
}

ATT.Category = {"uplp_signalis_ks23_stock"}

ATT.ModelOffset = Vector(-6.7, -4, 4.1)
ATT.ModelAngleOffset = Angle(0, -90, 0)
ATT.SwayAddSights = -1.5

ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ARC9.LoadAttachment(ATT, "uplp_signalis_ks23_stock")

---------- uplp_signalis_ks23_grip

ATT = {}

ATT.PrintName = "Pistol Grip" 
ATT.CompactName = "Grip"
ATT.Icon = Material(iconfolder .. "ks23/grip.png", "mips smooth")
ATT.Description = ""

ATT.Model = "models/weapons/arc9/signalis/uplp/ks23_grip_ik.mdl"
ATT.ModelBodygroups = "0"
ATT.RHIK = true
ATT.RHIK_Priority = 100
ATT.ModelOffset = Vector(-6.7, -3.8, 4.1)
ATT.ModelAngleOffset = Angle(0, -90, 0)

ATT.Category = {"uplp_signalis_ks23_stock"}

ATT.RecoilMult = 1.2
ATT.ReloadTimeMult = 0.9
ATT.CustomCons = {
    [ARC9:GetPhrase("uplp_signalis_auto_recoil.printname")] = ARC9:GetPhrase("autostat.disable.pre"),
}
ATT.SwayAdd = 0.15
ATT.AimDownSightsTimeAdd = -0.26
ATT.SprintToFireTimeAdd = -0.26
ATT.SpeedAdd = 0.046
ATT.RecoilAutoControl = 0
ATT.VisualRecoilPunch = 3

ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ARC9.LoadAttachment(ATT, "uplp_signalis_ks23_grip")

---------- uplp_signalis_ks23_wirestock

ATT = {}

ATT.PrintName = "Wire Stock"
ATT.CompactName = "Wire"
ATT.Icon = Material(iconfolder .. "ks23/wirestock.png", "mips smooth")
ATT.Description = ""

ATT.IronSights = {
     Pos = Vector(-3.725, 4, 1.468),
     Ang = Angle(0.025, 0.715, 0.59),
     Magnification = 1.15,
     ViewModelFOV = 55,
}

ATT.ActivePos = Vector(-2, 1, 0)


ATT.Category = {"uplp_signalis_ks23_stock2"}

ATT.SwayAddSights = -1
ATT.RecoilMult = 0.9
ATT.ReloadTimeMult = 1.05
ATT.SwayAdd = -0.12
ATT.AimDownSightsTimeAdd = 0.13
ATT.SprintToFireTimeAdd = 0.13
ATT.SpeedAdd = -0.026
ATT.RecoilAutoControlAdd = 0.5
ATT.VisualRecoilPunch = 2.7

ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ARC9.LoadAttachment(ATT, "uplp_signalis_ks23_wirestock")

---------- uplp_signalis_ks23_mag4

ATT = {}

ATT.PrintName = "4-Round Magazine"
ATT.CompactName = "4R Ext."
ATT.Description = ""

ATT.Icon = Material("entities/uplp_attachements/ks23/mag_4rd.png", "mips smooth")
ATT.Category = "uplp_signalis_ks23_mag"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.ActivateElements = {"uplp_signalis_ks23_mags"}

ATT.AimDownSightsTimeAdd = 0.1
ATT.SprintToFireTimeAdd = 0.1
ATT.SpeedAdd = -0.04
ATT.ReloadTimeMult = 1.05
ATT.ClipSizeAdd = 1
ATT.SwayAdd = 0.2


-- Negatives

ARC9.LoadAttachment(ATT, "uplp_signalis_ks23_mag4")

---------- uplp_signalis_ks23_mag5

ATT = {}

ATT.PrintName = "5-Round Magazine"
ATT.CompactName = "5R Ext."
ATT.Description = ""

ATT.Icon = Material("entities/uplp_attachements/ks23/mag_5rd.png", "mips smooth")
ATT.Category = "uplp_signalis_ks23_mag"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.ActivateElements = {"uplp_signalis_ks23_mags"}

ATT.AimDownSightsTimeAdd = 0.15
ATT.SprintToFireTimeAdd = 0.15
ATT.SpeedAdd = -0.06
ATT.ReloadTimeMult = 1.1
ATT.ClipSizeAdd = 2
ATT.SwayAdd = 0.4

-- Negatives

ARC9.LoadAttachment(ATT, "uplp_signalis_ks23_mag5")