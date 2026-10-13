local ATT = {}

local iconfolder = "entities/uplp_attachements/"
local defatt = "arc9/def_att_icons/"

-- barels & handguards

ATT = {}

ATT.PrintName = "Bipod"
ATT.CompactName = "Bipod"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "type89/bipod.png", "mips smooth")

ATT.Bipod = true

-- Negatives
ATT.SprintToFireTimeAdd = 0.04
ATT.SwayAddSights = 0.05

ATT.Category = "uplp_signalis_type89_bipod"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.Model = "models/weapons/arc9/uplp/lhik_hg_grenadier.mdl"
ATT.LHIK = true
-- ATT.LHIKHook = function(wep, val) if wep:GetBipod() then return false end end
-- ATT.LHIKHook = function(wep, val) return false end
ATT.LHIK_Priority = 0
-- ATT.LHIK_PriorityHook = function(wep, val) if wep:GetBipod() then return -10 end end
ATT.ModelOffset = Vector(-7.5, -0.25, -1.5)

ARC9.LoadAttachment(ATT, "uplp_signalis_type89_bipod")

---------- uplp_signalis_type89_extralhik
ATT = {}

ATT.PrintName = "YOU SHOULD NOT SEE THIS ATT Australian Handguard, Bipod and Reinforced Barrel"
ATT.Description = ATT.PrintName
ATT.AttNotForNPCs = true
ATT.Icon = Material(iconfolder .. "type89/bipod.png", "mips smooth")

ATT.Category = "uplp_signalis_type89_extra"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.Model = "models/weapons/arc9/uplp/mp5_lhik_kurz.mdl"
ATT.LHIK = true
-- ATT.LHIKHook = function(wep, val) print(val, wep) return false  end
ATT.LHIK_Priority = 1
-- ATT.LHIK_PriorityHook = function(wep, val) print(val, wep) return 11  end
ATT.ModelOffset = Vector(-25.5, -2.2, 2.5)

ARC9.LoadAttachment(ATT, "uplp_signalis_type89_extralhik")

---------- uplp_signalis_type89_bar_long
ATT = {}

ATT.PrintName = "420mm Speer Barrel"
ATT.CompactName = "Long"
ATT.Description = ATT.PrintName
ATT.SortOrder = 0

ATT.Icon = Material(iconfolder .. "type89/barrel_long.png", "mips smooth")

ATT.Category = "uplp_signalis_type89_barrel"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ARC9.LoadAttachment(ATT, "uplp_signalis_type89_bar_long")

---------- uplp_signalis_type89_bar_carbine
ATT = {}

ATT.PrintName = "333mm Kurz Barrel"
ATT.CompactName = "Short"
ATT.Description = ATT.PrintName
ATT.SortOrder = 1

ATT.Icon = Material(iconfolder .. "type89/barrel_short.png", "mips smooth")

ATT.Category = "uplp_signalis_type89_barrel"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.MuzzleEffectQCA = 2

-- Positives
ATT.RPMAdd = 20
ATT.SpreadAddHipFire = -0.01
ATT.AimDownSightsTimeAdd = -0.04
ATT.SprintToFireTimeAdd = -0.04
ATT.RecoilAdd = -0.15
ATT.BarrelLengthAdd = -4

-- Negatives
ATT.PhysBulletMuzzleVelocityMult = 0.9
ATT.SpreadAdd = 0.005
ATT.RecoilPerShot = 1 / 4
ATT.RangeMinAdd = -30 / ARC9.HUToM
ATT.RangeMaxAdd = -70 / ARC9.HUToM

ATT.CustomizePosHook = function(wep, vec) return vec + Vector(-4, -2, 0) end
ATT.CustomizeRotateAnchorHook = function(wep, vec) return vec + Vector(-4, 0, 0) end

ARC9.LoadAttachment(ATT, "uplp_signalis_type89_bar_carbine")

---------- uplp_signalis_type89_bar_sawn
ATT = {}

ATT.PrintName = "240mm Blitz Barrel"
ATT.CompactName = "Sawn-Off"
ATT.Description = ATT.PrintName
ATT.SortOrder = 2

ATT.Icon = Material(iconfolder .. "type89/barrel_sawn.png", "mips smooth")

ATT.Category = "uplp_signalis_type89_barrel"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.MuzzleEffectQCA = 3
ATT.MuzzleParticleOverride = "muzzleflash_lmg"
ATT.MuzzleParticleOverride_Priority = 8

-- Positives
ATT.RPMAdd = 50
ATT.AimDownSightsTimeAdd = -0.08
ATT.SprintToFireTimeAdd = -0.08
ATT.RecoilAdd = -0.25
ATT.BarrelLengthAdd = -6

-- Negatives
ATT.PhysBulletMuzzleVelocityMult = 0.78
ATT.SpreadMultSights = 1.2
ATT.SpreadAdd = 0.025
ATT.RecoilPerShot = 1 / 3
ATT.RangeMinAdd = -40 / ARC9.HUToM
ATT.RangeMaxAdd = -90 / ARC9.HUToM

ATT.CustomizePosHook = function(wep, vec) return vec + Vector(-4, -2, 0) end
ATT.CustomizeRotateAnchorHook = function(wep, vec) return vec + Vector(-4, 0, 0) end

ARC9.LoadAttachment(ATT, "uplp_signalis_type89_bar_sawn")

-------------------- Stocks
---------- uplp_signalis_type89_stock_fixed
ATT = {}

ATT.PrintName = "Fixed Stock"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "type89/stock_solid.png", "mips smooth")

ATT.Category = "uplp_signalis_type89_stock"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

-- Positives

-- Buffer Tube stats
ATT.RecoilMultSights = 0.6
ATT.RecoilMultHipfire = 0.9
ATT.SwayAddSights = -1
ATT.AimDownSightsTimeAdd = 0.1
ATT.SprintToFireTimeAdd = 0.1 - 0.02
ATT.SpeedMultSights = 0.85 + 0.08
ATT.SpeedAdd = -0.05
ATT.SpreadAddHipFire = 0.02
ATT.BashSpeedAdd = -0.125

-- ATT.ActivateElements = {"use_optics"}

ARC9.LoadAttachment(ATT, "uplp_signalis_type89_stock_fixed")

-- ---------- uplp_signalis_type89_stock_para
ATT = {}

ATT.PrintName = "Paratrooper Stock"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "type89/stock_para.png", "mips smooth")

ATT.Category = "uplp_signalis_type89_stock"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

-- Positives
ATT.SwayAddSights = -1
ATT.AimDownSightsTimeAdd = 0.04
ATT.SprintToFireTimeAdd = 0.03
ATT.SpreadAddHipFire = 0.002
ATT.SpeedMultSights = 0.98
ATT.SpeedAdd = -0.02
ATT.RecoilMultHipfire = 0.8
ATT.RecoilRandomSideMult = 0.4

-- Negatives
ATT.BashSpeedAdd = -0.115
ATT.RecoilAutoControlMult = 0.85

ARC9.LoadAttachment(ATT, "uplp_signalis_type89_stock_para")

-------------------- Magazines
---------- uplp_signalis_type89_mag_20
ATT = {}

ATT.PrintName = "20-Round 7.62x51mm"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "type89/20rd.png", "mips smooth")

ATT.Category = "uplp_signalis_type89_mag"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

-- Positives
ATT.AimDownSightsTimeAdd = -0.03
ATT.SprintToFireTimeAdd = -0.02
ATT.SwayMultSights = 0.9
ATT.SpeedMultSights = 1.1

-- Negatives
ATT.ClipSizeOverride = 20

ATT.Hook_TranslateAnimation = function(wep, anim)
    return anim .. "_20"
end

ATT.DropMagazineModel = "models/weapons/arc9/uplp/signalis/type89_mag_20.mdl"
-- ATT.DropMagazineTime = 0.65

-- ATT.ActivateElements = {"use_optics"}

ARC9.LoadAttachment(ATT, "uplp_signalis_type89_mag_20")

---------- uplp_signalis_type89_mag_22
ATT = {}

ATT.PrintName = "22-Round 10x20mm"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "type89/22rd.png", "mips smooth")

ATT.Category = "uplp_signalis_type89_mag"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

local pathUTC = "uplp_urban_temp/common/"
ATT.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_10mm.mdl"
ATT.ShellScale = 1
ATT.ShellPitch = 90
ATT.ShellSounds = {
    "uplp_urban_temp/signalis_shells/cz75_casing.wav",
	"uplp_urban_temp/signalis_shells/cz75_casing.wav",
	"uplp_urban_temp/signalis_shells/cz75_casing.wav",
	"uplp_urban_temp/signalis_shells/cz75_casing.wav",
	"uplp_urban_temp/signalis_shells/cz75_casing.wav",
	"uplp_urban_temp/signalis_shells/cz75_casing.wav",
}
ATT.FirstShootSound = "uplp_urban_temp/signalis_type89/type89-smg-01.wav"
ATT.ShootSound = {
    "uplp_urban_temp/signalis_type89/type89-smg-01.wav",
    "uplp_urban_temp/signalis_type89/type89-smg-02.wav",
    "uplp_urban_temp/signalis_type89/type89-smg-03.wav",
	"uplp_urban_temp/signalis_type89/type89-smg-04.wav",
}
ATT.DropMagazineSounds = {
    pathUTC .. "smg_pistol_magdrop_1.ogg",
    pathUTC .. "smg_pistol_magdrop_2.ogg",
    pathUTC .. "smg_pistol_magdrop_3.ogg",
    pathUTC .. "smg_pistol_magdrop_4.ogg",
}

ATT.MuzzleParticleOverride = "muzzleflash_mp5"
ATT.MuzzleParticleOverride_Priority = 9

-- Positives
ATT.Ammo = "10x20mm"
ATT.AimDownSightsTimeAdd = -0.06
ATT.SprintToFireTimeAdd = -0.04
ATT.SwayMultSights = 0.7
ATT.SpeedMultSights = 1.25
ATT.RecoilMult = 0.5
ATT.VisualRecoilMult = 0.5
ATT.VisualRecoilRollMult = 0.05
ATT.VisualRecoilPunchMult = 0.5
ATT.RecoilKickMult 	= 0.25
ATT.VisualRecoilRollHipFireMult = 0.15
ATT.SubtleVisualRecoil = 0.2

-- Negatives
ATT.SpreadAdd = 0.005
ATT.PhysBulletMuzzleVelocityMult = 0.5
ATT.DamageMax = 22
ATT.DamageMin = 16
ATT.ClipSizeOverride = 22

ATT.Hook_TranslateAnimation = function(wep, anim)
    return anim .. "_20"
end

ATT.DropMagazineModel = "models/weapons/arc9/uplp/signalis/type89_mag_22.mdl"
-- ATT.DropMagazineTime = 0.65

-- ATT.ActivateElements = {"use_optics"}

ARC9.LoadAttachment(ATT, "uplp_signalis_type89_mag_22")

---------- uplp_signalis_type89_bayo

ATT = {}

ATT.PrintName = "Type-89 Bayonet"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "signalis_bayonet.png", "mips smooth")
ATT.Category = "uplp_signalis_type89_bayonet"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.Model = "models/weapons/arc9/uplp/signalis/muzzle_rifle_bayo.mdl"
ATT.ModelOffset = Vector(-1, 0, 0)

ATT.ExcludeElements = {"uplp_signalis_nobayo"}

ATT.BarrelLengthAdd = 2
ATT.SpeedMultSights = 0.95
ATT.Bash = true
ATT.SwayAddSights = 0.15


ARC9.LoadAttachment(ATT, "uplp_signalis_type89_bayo")

---------- uplp_signalis_type89_laser

ATT = {}

ATT.PrintName = "Type-89 Laser"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "type89/laser.png", "mips smooth")
ATT.Category = "uplp_signalis_type89_tac"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.BarrelLengthAdd = 2
ATT.SpeedMultSights = 0.95
ATT.SwayAddSights = 0.08

ATT.Model = "models/weapons/arc9/uplp/signalis/t89_laser.mdl"
ATT.ModelOffset = Vector(2.25, 0, -0.637740)

ATT.ToggleOnF = true -- This attachment is toggleable with the flashlight key.
ATT.ToggleStats = {
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_on"),
        Laser = true,
        LaserStrength = 1,
        LaserColor = Color(255, 0, 0),
        LaserAttachment = 1,
        Flare = true,
        FlareColor = Color(255, 0, 0),
        FlareSize = 1,
        FlareAttachment = 1,
        FlareFocus = false,
        -- Positives
        SpreadAddHipFire = -0.01,
        RecoilPerShotMult = 0.75,

    },
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_off"),
    }
}

ATT.CustomPros = {
[ARC9:GetPhrase("uplp_togglestat_on") .. " - " .. ARC9:GetPhrase("autostat.spread") .. " " .. ARC9:GetPhrase("autostat.secondary.hipfire")] = "-0.01",
[ARC9:GetPhrase("uplp_togglestat_on") .. " - " .. ARC9:GetPhrase("autostat.recoilpershot")] = "-25%",
}


ARC9.LoadAttachment(ATT, "uplp_signalis_type89_laser")