local ATT = {}

local iconfolder = "entities/uplp_attachements/"
local iconfoldersignalis = "entities/"

-------------------- BARRELS
---------- uplp_signalis_nitro_sawed

ATT = {}

ATT.PrintName = "Sawed-off Barrel"
ATT.CompactName = "Sawed"
ATT.Description = ATT.PrintName
ATT.SortOrder = 2

ATT.Icon = Material(iconfolder .. "nitroexpress/barrel_sawn.png", "mips smooth")
ATT.Category = "uplp_signalis_nitro_barrel"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.OneHandedSprint = false
ATT.SprintAng = Angle(2, 33, -7)
ATT.SprintPos = Vector(4, -2.1, -9)

-- Positives
ATT.AimDownSightsTimeAdd = -0.28
ATT.SprintToFireTimeAdd = -0.28
ATT.SpeedAdd = 0.05
ATT.RPMAdd = 20
ATT.SwayMult = 0.3
ATT.ReloadTimeMult = 0.92
ATT.BarrelLength = 37
ATT.RecoilMult = 0.8
ATT.VisualRecoilMult = 0.5

-- Negatives
ATT.PenetrationAdd = -29
ATT.PenetrationDeltaAdd = -0.29
ATT.SpreadAdd = 0.065
ATT.RangeMaxAdd = -25 / ARC9.HUToM
ATT.ArmorPiercingMult = 0.8
ATT.PhysBulletMuzzleVelocityMult = 0.4

ATT.MuzzleEffectQCA = 3

ARC9.LoadAttachment(ATT, "uplp_signalis_nitro_sawed")

---------- uplp_signalis_nitro_short

ATT = {}

ATT.PrintName = "Short Barrel"
ATT.CompactName = "Short"
ATT.Description = ATT.PrintName
ATT.SortOrder = 1

ATT.Icon = Material(iconfolder .. "nitroexpress/barrel_short.png", "mips smooth")
ATT.Category = "uplp_signalis_nitro_barrel"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

-- Positives
ATT.AimDownSightsTimeAdd = -0.015
ATT.SprintToFireTimeAdd = -0.015
ATT.SpeedAdd = 0.01
ATT.RPMAdd = 5
ATT.SwayMult = 0.75
ATT.ReloadTimeMult = 0.98
ATT.BarrelLength = 41
ATT.RecoilMult = 0.95

-- Negatives
ATT.SpreadAdd = 0.005
ATT.RangeMaxAdd = -15 / ARC9.HUToM
ATT.PhysBulletMuzzleVelocityMult = 0.65
ATT.VisualRecoilMult = 0.9

ATT.MuzzleEffectQCA = 2

ARC9.LoadAttachment(ATT, "uplp_signalis_nitro_short")

---------- uplp_signalis_nitro_long

ATT = {}

ATT.PrintName = "Long Barrel"
ATT.CompactName = "Long"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "nitroexpress/barrel_long.png", "mips smooth")
ATT.Category = "uplp_signalis_nitro_barrel"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

-- Positives
ATT.AimDownSightsTimeAdd = 0.015
ATT.SprintToFireTimeAdd = 0.015
ATT.SpeedAdd = -0.01
ATT.RPMAdd = -5
ATT.SwayMult = 1.1

ARC9.LoadAttachment(ATT, "uplp_signalis_nitro_long")

-------------------- TACTICAL
---------- uplp_signalis_rhino_laser

ATT = {}

ATT.PrintName = "BW-5 Integral Laser"
ATT.CompactName = "Laser"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "nitroexpress/handguard.png", "mips smooth")

ATT.Model = "models/weapons/arc9/uplp/signalis/cz75_laser.mdl"
ATT.ActivateElements = {"uplp_tac_used"}

ATT.ToggleOnF = true -- This attachment is toggleable with the flashlight key.
ATT.ToggleStats = {
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_on"),
        Laser = true,
        LaserStrength = 2,
        LaserColor = Color(255, 0, 0),
        LaserAttachment = 1,
        Flare = true,
        FlareColor = Color(255, 0, 0),
        FlareSize = 1,
        FlareAttachment = 1,
        FlareFocus = false,
        -- Positives
		SwayMultHipFire = 0.5,
        SpreadAddHipFire = -0.04,
        RecoilPerShotMult = 0.9,

    },
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_off"),
    }
}

ATT.CustomPros = {
[ARC9:GetPhrase("uplp_togglestat_on") .. " - " .. ARC9:GetPhrase("autostat.spread") .. " " .. ARC9:GetPhrase("autostat.secondary.hipfire")] = "-0.04",
[ARC9:GetPhrase("uplp_togglestat_on") .. " - " .. ARC9:GetPhrase("autostat.sway") .. " " .. ARC9:GetPhrase("autostat.secondary.hipfire")] = "-50%",
[ARC9:GetPhrase("uplp_togglestat_on") .. " - " .. ARC9:GetPhrase("autostat.recoilpershot")] = "-10%",
}

ATT.SprintToFireTimeMult = 1.025

ATT.Category = {"uplp_signalis_nitro_tac"}
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ModelOffset = Vector(9.11, -0.618, 0.003)

ARC9.LoadAttachment(ATT, "uplp_signalis_nitro_laser")

---------- uplp_signalis_nitro_gripik

ATT = {}

ATT.PrintName = "Grip" 
ATT.CompactName = "Grip"
ATT.Icon = Material(iconfolder .. "m203.png", "mips smooth")
ATT.Description = ">GIVE RIFLE"
ATT.SortOrder = -99

ATT.Model = "models/weapons/arc9/signalis/uplp/nitro_ik.mdl"
ATT.ModelBodygroups = "0"
ATT.LHIK = true
ATT.LHIK_Priority = 100

ATT.Category = {"uplp_signalis_nitro_grip"}

ATT.ModelOffset = Vector(-2, 0.125, 2)
ATT.ModelAngleOffset = Angle(0, 0, 0)

ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ARC9.LoadAttachment(ATT, "uplp_signalis_nitro_gripik")

-------------------- STOCKS
---------- uplp_signalis_nitro_sawed_stock

ATT = {}

ATT.PrintName = "Sawed-off Stock"
ATT.CompactName = "Obrez"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "nitroexpress/stock_sawn.png", "mips smooth")
ATT.Category = "uplp_signalis_nitro_stock"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivePos = Vector(0, 0, 0)
ATT.IronSights = {
     Pos = Vector(-1.35, 2, 2.5),
     Ang = Angle(0, 0, 3),
     Magnification = 1.15,
     ViewModelFOV = 65,
}


-- Positives
ATT.AimDownSightsTimeAdd = -0.16
ATT.SprintToFireTimeAdd = -0.16
ATT.SpeedAdd = 0.046

-- Negatives
ATT.SwayAdd = 0.35
ATT.RecoilMult = 2.5
ATT.VisualRecoilUpMult	= 1.5

ARC9.LoadAttachment(ATT, "uplp_signalis_nitro_sawed_stock")

---------- uplp_signalis_nitro_skele_stock

ATT = {}

ATT.PrintName = "Skeletonized Stock"
ATT.CompactName = "Skeleton"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "nitroexpress/stock_skele.png", "mips smooth")
ATT.Category = "uplp_signalis_nitro_stock"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

-- Positives
ATT.AimDownSightsTimeAdd = -0.08
ATT.SprintToFireTimeAdd = -0.04
ATT.SpeedAdd = 0.016

-- Negatives
ATT.RecoilMult = 1.1
ATT.VisualRecoilUpMult	= 1.05

ARC9.LoadAttachment(ATT, "uplp_signalis_nitro_skele_stock")

---------- uplp_signalis_nitro_brake

ATT = {}

ATT.PrintName = "BW-5 Muzzle Brake"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "nitroexpress/brake.png", "mips smooth")
ATT.Category = "uplp_signalis_nitro_brake"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.MuzzleDevice = true
ATT.ModelAngleOffset = Angle(0, 0, 0)
ATT.MuzzleParticleOverride = "muzzleflash_m82"
ATT.MuzzleParticleOverride_Priority = 7
ATT.MuzzleEffectQCA = 1

ATT.VisualRecoilUpMult = 0.85
ATT.RecoilRandomSideMult = 0.7
ATT.SwayAdd = 0.1

ATT.BarrelLengthAdd = 1
ATT.SpeedMultSights = 0.95

ARC9.LoadAttachment(ATT, "uplp_signalis_nitro_brake")

---------- uplp_signalis_nitro_suppr

ATT = {}

ATT.PrintName = "BW-5 Suppressor"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "nitroexpress/suppr.png", "mips smooth")
ATT.Category = "uplp_signalis_nitro_supp"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.Silencer = true
ATT.MuzzleParticleOverride = "muzzleflash_suppressed"
ATT.MuzzleParticleOverride_Priority = 10
ATT.MuzzleDevice = true

ATT.CustomPros = {
[ARC9:GetPhrase("uplp_stat_suppressed")] = " ",
}

ATT.PhysBulletMuzzleVelocityMult = 0.8
ATT.DamageMaxMult = 0.92
ATT.AimDownSightsTimeAdd = 0.015
ATT.SprintToFireTimeAdd = 0.015
ATT.SpeedAdd = -0.01
ATT.RPMAdd = -5
ATT.SwayMult = 1.4
ATT.ReloadTimeMult = 1.02
ATT.BarrelLength = 51

-- Negatives
ATT.SpreadMult = 1.1
ATT.RangeMaxAdd = -25 / ARC9.HUToM
ATT.RecoilMult = 1.1
ATT.VisualRecoilMult = 0.9
ATT.DamageMinMult = 0.92
-- ATT.SpeedAddSights = -0.05

ATT.VisualRecoilUpMult = 0.85
ATT.RecoilRandomSideMult = 0.7

ATT.SpeedMultSights = 0.95

ATT.MuzzleEffectQCA = 1

ARC9.LoadAttachment(ATT, "uplp_signalis_nitro_suppr")