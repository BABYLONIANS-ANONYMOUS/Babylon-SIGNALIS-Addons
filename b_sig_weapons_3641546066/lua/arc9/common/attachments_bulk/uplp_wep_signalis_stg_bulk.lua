local ATT = {}

local iconfolder = "entities/uplp_attachements/"

-------------------------------------------

ATT = {}

ATT.PrintName = "30-Round 8x40mm"
ATT.CompactName = "30R 8mm"
ATT.Description = ATT.PrintName

ATT.ClipSize = 30

ATT.Icon = Material(iconfolder .. "kolisch/mag_30.png", "mips smooth")
ATT.Category = {"uplp_signalis_stg_mag"}
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivateElements = {"uplp_signalis_stg_mag_556"}

ARC9.LoadAttachment(ATT, "uplp_signalis_stg_mag_556")

-------------------------------------------

ATT = {}

ATT.PrintName = "15-Round 8x40mm"
ATT.CompactName = "15R 8mm"
ATT.Description = ATT.PrintName

ATT.ClipSize = 15
ATT.ReloadTimeMult = 0.87
ATT.AimDownSightsTimeAdd = -0.03
ATT.SprintToFireTimeAdd = -0.02
ATT.SwayMultSights = 0.9
ATT.SpeedMultSights = 1.1

ATT.DropMagazineModel = "models/weapons/arc9/uplp/signalis/kolisch_mag_15.mdl"

ATT.Icon = Material(iconfolder .. "kolisch/mag_15.png", "mips smooth")
ATT.Category = {"uplp_signalis_stg_mag"}
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.Hook_TranslateAnimation = function(wep, anim)
	if anim == "reload_empty" then
        return anim .. "_15"
    end
	if anim == "reload" then
        return anim .. "_15"
    end
end

ATT.ActivateElements = {"uplp_signalis_stg_mag_komp"}

ARC9.LoadAttachment(ATT, "uplp_signalis_stg_mag_komp")

-------------------------------------------

ATT = {}

ATT.PrintName = "KMP-60 Grip"
ATT.CompactName = "Polymer"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "kolisch/grip_def.png", "mips smooth")
ATT.Category = "uplp_signalis_stg_grip"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.Model = "models/weapons/arc9/uplp/signalis/kolisch_grips.mdl"
ATT.ModelBodygroups = "0"
ATT.ModelOffset = Vector(-10.75, -3.59084, 7.84)

ATT.ActivateElements = {"uplp_ak_grip_used"}

ARC9.LoadAttachment(ATT, "uplp_signalis_stg_grip_def")

-------------------------------------------

ATT = {}

ATT.PrintName = "Modern Grip"
ATT.CompactName = "Modern"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "kolisch/grip_wieg.png", "mips smooth")
ATT.Category = "uplp_signalis_stg_grip"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.Model = "models/weapons/arc9/uplp/signalis/kolisch_grips.mdl"
ATT.ModelBodygroups = "9"
ATT.ModelOffset = Vector(-10.75, -3.59084, 7.84)

ATT.ActivateElements = {"uplp_ak_grip_used"}

-- Positives
ATT.RecoilMult = 1.05
ATT.RecoilAutoControlMult = 0.95

-- Negatives
ATT.AimDownSightsTimeAdd = -0.01
ATT.SprintToFireTimeAdd = -0.02

ARC9.LoadAttachment(ATT, "uplp_signalis_stg_grip_poly")

-------------------------------------------

ATT = {}

ATT.PrintName = "Modern Handguard"
ATT.CompactName = "Modern"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "kolisch/hg_wieg.png", "mips smooth")
ATT.Category = "uplp_signalis_stg_handguard"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.SprintToFireTimeAdd = 0.1
ATT.AimDownSightsTimeAdd = -0.02
ATT.RecoilMult = 0.96
ATT.SpeedAddSights = -0.05
ATT.SwayMultSights = 1.25

ATT.ActivateElements = {"uplp_signalis_stg_hg_poly"}
ATT.ExcludeElements = {"uplp_signalis_stg_barrel_short"}

ARC9.LoadAttachment(ATT, "uplp_signalis_stg_hg_poly")

-------------------------------------------

ATT = {}

ATT.PrintName = "wo ist die Käse"
ATT.CompactName = "Grater"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "kolisch/hg_grater.png", "mips smooth")
ATT.Category = "uplp_signalis_stg_handguard"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivateElements = {"uplp_signalis_stg_hg_grater"}

ARC9.LoadAttachment(ATT, "uplp_signalis_stg_hg_grater")

-------------------------------------------

ATT = {}

ATT.PrintName = "Railed Handguard"
ATT.CompactName = "Rail"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "kolisch/hg_rail.png", "mips smooth")
ATT.Category = "uplp_signalis_stg_handguard"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.AimDownSightsTimeAdd = 0.02

ATT.Attachments = {
    {
        PrintName = ARC9:GetPhrase("uplp_category_grip"),
        Category = {"uplp_signalis_grip_vert","uplp_grip_vert"},
        DefaultIcon = Material("entities/uplp_attachements/def/grip.png", "mips smooth"),
        Pos = Vector(3, 0, 1.2825),
        Ang = Angle(0, 0, -3.5),
        Icon_Offset = Vector(0, 0, -1),
    },
}

ATT.ActivateElements = {"uplp_signalis_stg_hg_rail"}

ARC9.LoadAttachment(ATT, "uplp_signalis_stg_hg_rail")

-------------------------------------------

ATT = {}

ATT.PrintName = "Dong Handguard"
ATT.CompactName = "Dong"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "kolisch/hg_amd.png", "mips smooth")
ATT.Category = "uplp_signalis_stg_handguard"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.Model = "models/weapons/arc9/uplp/ak_lhik_dong.mdl"
ATT.ModelOffset = Vector(-23.5, -2.2, 2.8)
ATT.LHIK = true
ATT.LHIK_Priority = 5

-- Positives
ATT.RecoilMult = 0.85
ATT.RecoilAutoControlMult = 1.05

ATT.AimDownSightsTimeAdd = 0.03
ATT.SprintToFireTimeAdd = 0.05

ATT.ActivateElements = {"uplp_signalis_stg_hg_amd"}
ATT.ExcludeElements = {"uplp_signalis_stg_barrel_short"}

ARC9.LoadAttachment(ATT, "uplp_signalis_stg_hg_amd")

-------------------------------------------

ATT = {}

ATT.PrintName = "Bullpup Handguard"
ATT.CompactName = "Bullpup"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "kolisch/hg_groza.png", "mips smooth")
ATT.Category = "uplp_signalis_stg_handguard"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.Model = "models/weapons/arc9/signalis/uplp/flaregun_ik.mdl"
ATT.ModelOffset = Vector(-15.2, -1.9, 1.2)
ATT.ModelBodygroups = "0"
ATT.LHIK = true
ATT.LHIK_Priority = 5
ATT.RHIK = true
ATT.RHIK_Priority = 100

ATT.ActivePos = Vector(-0.25, -5, -0.25)
ATT.MovingAng = Angle(0, 0, -2.5)
ATT.ActiveAng = Angle(0, 0, 2.5)
ATT.SprintPos = Vector(0, -5, -0.5)

ATT.IronSights = {
     Pos = Vector(-2.2825, -5, -0.5),
     Ang = Angle(0.375, 0, -2.5),
     Magnification = 1.15,
     ViewModelFOV = 55,
}

ATT.Hook_TranslateAnimation = function(wep, anim)
	if anim == "reload_empty" then
        return anim .. "_groza"
    end
end

ATT.TPIKAlternativePos = true

--Postivies
ATT.AimDownSightsTimeAdd = -0.04
ATT.SprintToFireTimeAdd = -0.06
ATT.SpeedMultSights = 1.15
ATT.BarrelLengthAdd = -6
--Negatives
ATT.RecoilMult = 1.3

ATT.ToggleStats = {
    {
        PrintName = ARC9:GetPhrase("uplp_stat_style") .. " A",
        ActivateElements = {"uplp_signalis_stg_groza_def"},
    },
    {
        PrintName = ARC9:GetPhrase("uplp_stat_style") .. " B",
        ActivateElements = {"uplp_signalis_stg_groza_grater"},
    },
}

ATT.ActivateElements = {"uplp_signalis_stg_groza", "use_optics"}

ARC9.LoadAttachment(ATT, "uplp_signalis_stg_hg_groza")

-------------------------------------------

ATT = {}

ATT.PrintName = "Heavy Barrel"
ATT.CompactName = "Heavy"
ATT.Description = ATT.PrintName

ATT.RecoilMult = 0.9
ATT.RecoilAutoControlMult = 1.2
ATT.RecoilDissipationRateMult = 1.25
ATT.SwayAddSights = 0.15
ATT.AimDownSightsTimeAdd = 0.04
ATT.SprintToFireTimeAdd = 0.06
ATT.SpeedMultSights = 0.85

ATT.Icon = Material(iconfolder .. "kolisch/barrel_wieg.png", "mips smooth")
ATT.Category = "uplp_signalis_stg_barrel"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivateElements = {"uplp_signalis_stg_barrel_wieg"}

ARC9.LoadAttachment(ATT, "uplp_signalis_stg_barrel_wieg")

-------------------------------------------

ATT = {}

ATT.PrintName = "Short Barrel"
ATT.CompactName = "Short"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "kolisch/barrel_short.png", "mips smooth")
ATT.Category = "uplp_signalis_stg_barrel"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivateElements = {"uplp_signalis_stg_barrel_short", "uplp_signalis_nobayo"}

-- Positives
--ATT.SpreadAddHipFire = -0.0055 - 0.01
ATT.SwayAddSights = -0.15
ATT.RecoilMult = 0.9
ATT.SpreadAddRecoil = -0.0025
ATT.AimDownSightsTimeAdd = -0.04
ATT.SprintToFireTimeAdd = -0.06
ATT.SpeedMultSights = 1.15
ATT.RPMAdd = 50
ATT.BarrelLengthAdd = -3
ATT.MuzzleEffectQCA = 7

-- Negatives
ATT.SpreadAdd = 0.0055
ATT.RangeMaxAdd = -50 / ARC9.HUToM
ATT.RangeMinAdd = -5 / ARC9.HUToM
ATT.PhysBulletMuzzleVelocityMult = 0.9
ATT.RecoilPerShot = 3 / 6

ATT.CustomizePosHook = function(wep, vec) return vec + Vector(-2.5, -1, 0) end
ATT.CustomizeRotateAnchorHook = function(wep, vec) return vec + Vector(-2.5, 0, 0) end

ARC9.LoadAttachment(ATT, "uplp_signalis_stg_barrel_short")

-------------------------------------------

ATT = {}

ATT.PrintName = "KMP-60 Suppressor"
ATT.CompactName = "Supp."
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "kolisch/supp.png", "mips smooth")
ATT.Category = "uplp_signalis_stg_muzzle"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.MuzzleDevice = true

ATT.Silencer = true
ATT.MuzzleParticleOverride = "muzzleflash_suppressed"
ATT.MuzzleParticleOverride_Priority = 10
ATT.MuzzleDevice = true
ATT.MuzzleEffectQCA = 6

ATT.ShootSoundSilencedIndoor = ""
ATT.LayerSoundIndoor = ""
ATT.DistantShootSoundSilenced = ""
ATT.DistantShootSoundSilencedIndoor = ""

-- Positives
ATT.SpreadAdd = 0.0055

ATT.CustomPros = {
    [ARC9:GetPhrase("uplp_stat_suppressed")] = " ",
}

ATT.ShootVolumeMult = 0.62

ATT.RecoilMult = 0.85
ATT.VisualRecoilMult = 0.85
ATT.BarrelLengthAdd = 4
ATT.RangeMaxMult = 0.825
ATT.AimDownSightsTimeAdd = 0.035
ATT.SprintToFireTimeAdd = 0.035
ATT.PhysBulletMuzzleVelocityMult = 0.9

ATT.ActivateElements = {"uplp_signalis_stg_mz_silencer"}
ATT.RequireElements = {"uplp_signalis_stg_barrel_short"}

ATT.CustomizePosHook = function(wep, vec) return vec + Vector(3, 4, 0) end
ATT.CustomizeRotateAnchorHook = function(wep, vec) return vec + Vector(3, 0, 0) end

ARC9.LoadAttachment(ATT, "uplp_signalis_stg_mz_silencer")

-------------------------------------------------------
-------------------- MEDIUM STOCKS --------------------
-------------------------------------------------------

ATT = {}
ATT.PrintName = "Folding Stock"
ATT.CompactName = "Folding"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "kolisch/stock_fold.png", "mips smooth")
ATT.Category = "uplp_signalis_stg_stock"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.SortOrder = -1

-- same as ar-15 light battle stock

-- Positives
ATT.RecoilAutoControlMult = 1.2
ATT.VisualRecoilMultHipFire = 0.5

-- Buffer Tube stats
ATT.RecoilAdd = -0.6
ATT.SwayAddSights = -1
ATT.AimDownSightsTimeAdd = 0.1 - 0.03
ATT.SprintToFireTimeAdd = 0.1 - 0.05
ATT.SpeedMultSights = 0.85 + 0.1
ATT.SpeedAdd = -0.05 + 0.03
ATT.SpreadAddHipFire = nil

ATT.CustomizePosHook = function(wep, vec) return vec + Vector(-3, 5, 0) end
ATT.CustomizeRotateAnchorHook = function(wep, vec) return vec + Vector(-3, 0, 0) end

ATT.ActivateElements = {"uplp_signalis_stg_stock_fold"}

ARC9.LoadAttachment(ATT, "uplp_signalis_stg_stock_fold")

-------------------------------------------

ATT = {}
ATT.PrintName = "Polymer Stock"
ATT.CompactName = "Polymer"
ATT.Description = ATT.PrintName
ATT.ActivateElements = {"canstocksticker"}

ATT.Icon = Material(iconfolder .. "kolisch/stock_wieg.png", "mips smooth")
ATT.Category = "uplp_signalis_stg_stock"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.SortOrder = 2 - 0.1

-- Same as M4 stock

-- Positives
ATT.RecoilAutoControlMult = 1.4
ATT.VisualRecoilMultHipFire = 0.35

-- Buffer Tube stats
ATT.RecoilAdd = -0.8
ATT.SwayAddSights = -1
ATT.AimDownSightsTimeAdd = 0.1
ATT.SprintToFireTimeAdd = 0.1 - 0.02
ATT.SpeedMultSights = 0.85
ATT.SpeedAdd = -0.05
ATT.SpreadAddHipFire = 0.01

ATT.CustomizePosHook = function(wep, vec) return vec + Vector(-3, 5, 0) end
ATT.CustomizeRotateAnchorHook = function(wep, vec) return vec + Vector(-3, 0, 0) end

ARC9.LoadAttachment(ATT, "uplp_signalis_stg_stock_poly")

-------------------------------------------

------------------------------------------------------
-------------------- HEAVY STOCKS --------------------
------------------------------------------------------

ATT = {}
ATT.PrintName = "Fixed Stock"
ATT.CompactName = "Fixed"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "kolisch/stock_fixed.png", "mips smooth")
ATT.Category = "uplp_signalis_stg_stock"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.SortOrder = 3 - 0.1

-- same as m16 stock

-- Positives
ATT.RecoilAutoControlMult = 1.75
ATT.VisualRecoilMultHipFire = 0.25
ATT.SwayMultSights = 0.8

-- Buffer Tube stats
ATT.RecoilAdd = -1
ATT.SwayAddSights = -1
ATT.AimDownSightsTimeAdd = 0.1
ATT.SprintToFireTimeAdd = 0.1 + 0.02
ATT.SpeedMultSights = 0.85 - 0.05
ATT.SpeedAdd = -0.05 - 0.02
ATT.SpreadAddHipFire = 0.01 + 0.005

ATT.CustomizePosHook = function(wep, vec) return vec + Vector(-3, 4, 0) end
ATT.CustomizeRotateAnchorHook = function(wep, vec) return vec + Vector(-3, 0, 0) end

ARC9.LoadAttachment(ATT, "uplp_signalis_stg_stock_fixed")

-------------------------------------------