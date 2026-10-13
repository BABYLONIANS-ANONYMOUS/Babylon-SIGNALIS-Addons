local ATT = {}

local iconfolder = "entities/uplp_attachements/"
local defatt = "arc9/def_att_icons/"

-------------------- BARRELS
---------- uplp_signalis_spas12_bar_short

ATT = {}

ATT.PrintName = "460mm Barrel"
ATT.CompactName = "Short Barrel"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ein12/barrel_short.png", "mips smooth")
ATT.Category = "uplp_signalis_spas12_barrel"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivateElements = {"uplp_bar_used"}

-- Positives
ATT.AimDownSightsTimeAdd = -0.03
ATT.SprintToFireTimeAdd = -0.03
ATT.SpeedAdd = 0.02
ATT.RPMAdd = 20

-- Negatives
ATT.SpreadAdd = 0.005
ATT.RangeMaxAdd = -10 / ARC9.HUToM
ATT.PhysBulletMuzzleVelocityMult = 0.9

ARC9.LoadAttachment(ATT, "uplp_signalis_spas12_bar_short")

---------- uplp_signalis_spas12_bar_mid

ATT = {}

ATT.PrintName = "500mm Barrel"
ATT.CompactName = "Medium Barrel"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ein12/barrel_mid.png", "mips smooth")
ATT.Category = "uplp_signalis_spas12_barrel"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivateElements = {"uplp_bar_used"}

-- Positives
ATT.AimDownSightsTimeAdd = -0.015
ATT.SprintToFireTimeAdd = -0.015
ATT.SpeedAdd = 0.01
ATT.RPMAdd = 10

-- Negatives
ATT.SpreadAdd = 0.0025
ATT.RangeMaxAdd = -5 / ARC9.HUToM
ATT.PhysBulletMuzzleVelocityMult = 0.95

ARC9.LoadAttachment(ATT, "uplp_signalis_spas12_bar_mid")

---------- uplp_signalis_spas12_bar_mid

ATT = {}

ATT.PrintName = "545mm Barrel"
ATT.CompactName = "Long Barrel"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ein12/barrel_long.png", "mips smooth")
ATT.Category = "uplp_signalis_spas12_barrel"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ARC9.LoadAttachment(ATT, "uplp_signalis_spas12_bar_long")

-------------------- STOCKS
---------- uplp_signalis_spas12_stock_folding

ATT = {}

ATT.PrintName = "Underfolding Stock"
ATT.CompactName = "Folding"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ein12/stock.png", "mips smooth")

ATT.Category = "uplp_signalis_spas12_stock"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.CustomPros = {
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. ARC9:GetPhrase("autostat.recoilautocontrol") .. " " .. ARC9:GetPhrase("autostat.secondary.hipfire")] = "+40%",
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. ARC9:GetPhrase("autostat.recoilside") .. " " .. ARC9:GetPhrase("autostat.secondary.hipfire")] = "-75%",
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. ARC9:GetPhrase("autostat.visualrecoil") .. " " .. ARC9:GetPhrase("autostat.secondary.hipfire")] = "-25%",
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. ARC9:GetPhrase("autostat.sway") .. " " .. ARC9:GetPhrase("autostat.secondary.sights")] = "-0.6",
    [ARC9:GetPhrase("uplp_togglestat_folded") .. " - " .. ARC9:GetPhrase("autostat.sway") .. " " .. ARC9:GetPhrase("autostat.secondary.sights")] = "-0.3",
}

ATT.CustomCons = {
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. ARC9:GetPhrase("autostat.aimdownsightstime")] = "+0.1s",
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. ARC9:GetPhrase("autostat.sprinttofiretime")] = "+0.08s",
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. ARC9:GetPhrase("autostat.speed")] = "-5%",
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. ARC9:GetPhrase("autostat.speed") .. " " .. ARC9:GetPhrase("autostat.secondary.sights")] = "×85%",
    [ARC9:GetPhrase("uplp_togglestat_folded") .. " - " .. ARC9:GetPhrase("autostat.sprinttofiretime")] = "+0.05s",
}

ATT.ToggleStats = {
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_extended"),
        ActivateElements = {"uplp_spas_stock_folding_e"},
        CustomizePos = Vector(17, 31.5, 4),
		ActivePos = Vector(-0.8, -1.8, -0.8),
		IronSights = {
		Pos = Vector(-2.625, -6, 0.25),
		Ang = Angle(0.025, 0, 0),
		Magnification = 1.15,
		ViewModelFOV = 55,
		},

        -- Positives
        RecoilAutoControlHipFireMult = 1.4,
        VisualRecoilMultHipFire = 0.75,
        --RecoilMult = 0.8,
		RecoilRandomSideHipFireMult = 0.25,
        SwayAddSights = -0.6,
        AimDownSightsTimeAdd = 0.1,
        SprintToFireTimeAdd = 0.1 - 0.02,
        SpeedMultSights = 0.85,
        SpeedAdd = -0.05,
    },
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_folded"),
        ActivateElements = {"uplp_spas_stock_folding_f"},

        SwayAddSights = -0.3,
        SprintToFireTimeAdd = 0.05,
    },
}

ARC9.LoadAttachment(ATT, "uplp_signalis_spas12_stock_folding")

---------- uplp_signalis_spas12_stock_solid

ATT = {}

ATT.PrintName = "Solid Stock"
ATT.CompactName = "Solid"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ein12/stock_solid.png", "mips smooth")
ATT.Category = "uplp_signalis_spas12_stock"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.ActivateElements = {"uplp_grippose"}

-- buffer tube stats
ATT.ActivePos = Vector(-0.8, -1.8, -0.8)
ATT.RecoilMultFirstShotSights = 0.45
ATT.RecoilMultRecoil = 1.25
ATT.SwayAddSights = -1
ATT.AimDownSightsTimeAdd = -0.1
ATT.SprintToFireTimeAdd = 0.25
ATT.SpreadAddHipFire = 0.015
ATT.SpeedAddSights = -0.1
ATT.SpeedAdd = -0.05

ARC9.LoadAttachment(ATT, "uplp_signalis_spas12_stock_solid")

-------------------- TACTICAL
---------- uplp_signalis_spas12_laser

ATT = {}

ATT.PrintName = "EIN-12 Laser"
ATT.CompactName = "Laser"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ein12/laser.png", "mips smooth")

ATT.Model = "models/weapons/arc9/uplp/signalis/cz75_laser.mdl"

ATT.ToggleOnF = true -- This attachment is toggleable with the flashlight key.
ATT.ToggleStats = {
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_on"),
        Laser = true,
        LaserStrength = 1,
        LaserColor = Color(0, 255, 0),
        LaserAttachment = 1,
        Flare = true,
        FlareColor = Color(0, 255, 0),
        FlareSize = 2,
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

ATT.SprintToFireTimeMult = 1.025

ATT.Category = "uplp_signalis_spas12_tac"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ModelOffset = Vector(-0.9,0,-0.3)

ARC9.LoadAttachment(ATT, "uplp_signalis_spas12_laser")

---------- uplp_signalis_spas12_bayomount

ATT = {}

ATT.PrintName = "EIN-12 Bayonet Adapter"
ATT.CompactName = "Bayonet Lug"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ein12/bayonetlug.png", "mips smooth")

ATT.SprintToFireTimeMult = 1.025
ATT.MuzzleDevice = true

ATT.Attachments = {
	{
        PrintName = "Bayonet",
        Category = {"uplp_signalis_type89_bayonet"},
        DefaultIcon = Material(defatt .. "bayonet.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "bayolug",
        Pos = Vector(-1,0,0),
        Ang = Angle(0, 0, 180),
        Scale = 1.14
    },
}

ATT.RequireElements = {"uplp_signalis_spas12_bar_long"}
ATT.ExcludeElements = {"uplp_signalis_spas12_slimline"}

ATT.Category = "uplp_signalis_spas12_tac"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ARC9.LoadAttachment(ATT, "uplp_signalis_spas12_bayomount")

---------- uplp_signalis_spas12_slamfire

ATT = {}

ATT.PrintName = "Slamfire Action"
ATT.CompactName = "Slamfire"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ein12/trigger.png", "mips smooth")

ATT.RecoilMultRecoil = 1.25
ATT.CycleTimeAdd = -0.15
ATT.DispersionSpreadAddRecoil = 0.06
ATT.Firemodes = {
    { Mode = -1, -- Slam
        PrintName = "Slamfire",
        ManualAction = true,
        ManualActionNoLastCycle = true,
        NoShellEjectManualAction = true,
        SuppressEmptySuffix = true,
		SlamFire = true,
		RPM = 999,
    },
    { Mode = 1, -- Pump
        PrintName = ARC9:GetPhrase("uplp_firemode_pump"),
        ManualAction = true,
        ManualActionNoLastCycle = true,
        NoShellEjectManualAction = true,
        SuppressEmptySuffix = true,
    },
}

ATT.Hook_TranslateAnimation = function(wep, anim)
	if anim == "cycle" then return anim .. "_slam" end
end

ATT.Category = "uplp_signalis_spas12_action"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ARC9.LoadAttachment(ATT, "uplp_signalis_spas12_slamfire")

-------------------------------------------

---------- uplp_signalis_spas12_magdef

ATT = {}

ATT.Model = "models/weapons/arc9/uplp/signalis/ein12_magtube.mdl"
ATT.ModelBodygroups = "3"
ATT.ModelAngleOffset = Angle(90, 90, 180)

ATT.PrintName = "5-Round Magazine (Long)"
ATT.CompactName = "5R Long"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ein12/mag_longlimit.png", "mips smooth")
ATT.Category = "uplp_signalis_spas12_mag"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ARC9.LoadAttachment(ATT, "uplp_signalis_spas12_magdef")

---------- uplp_signalis_spas12_magshort

ATT = {}

ATT.Model = "models/weapons/arc9/uplp/signalis/ein12_magtube.mdl"
ATT.ModelBodygroups = "2"
ATT.ModelAngleOffset = Angle(90, 90, 180)

ATT.PrintName = "5-Round Magazine (Short)"
ATT.CompactName = "5R Short"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ein12/mag_short.png", "mips smooth")
ATT.Category = "uplp_signalis_spas12_mag"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.AimDownSightsTimeAdd = -0.06
ATT.SprintToFireTimeAdd = -0.06
ATT.SpeedAdd = 0.04
ATT.ReloadTimeMult = 0.87

-- Negatives

ARC9.LoadAttachment(ATT, "uplp_signalis_spas12_magshort")

---------- uplp_signalis_spas12_magmid

ATT = {}

ATT.Model = "models/weapons/arc9/uplp/signalis/ein12_magtube.mdl"
ATT.ModelBodygroups = "1"
ATT.ModelAngleOffset = Angle(90, 90, 180)

ATT.PrintName = "6-Round Magazine"
ATT.CompactName = "6R Tube"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ein12/mag_mid.png", "mips smooth")
ATT.Category = "uplp_signalis_spas12_mag"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.AimDownSightsTimeAdd = -0.03
ATT.SprintToFireTimeAdd = -0.03
ATT.SpeedAdd = 0.02

-- Negatives

ARC9.LoadAttachment(ATT, "uplp_signalis_spas12_magmid")

---------- uplp_signalis_spas12_maglong

ATT = {}

ATT.Model = "models/weapons/arc9/uplp/signalis/ein12_magtube.mdl"
ATT.ModelBodygroups = "0"
ATT.ModelAngleOffset = Angle(90, 90, 180)

ATT.PrintName = "7-Round Magazine"
ATT.CompactName = "7R Tube"
ATT.Description = ATT.PrintName
ATT.Icon = Material(iconfolder .. "ein12/mag_long.png", "mips smooth")
ATT.Category = "uplp_signalis_spas12_mag"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.AimDownSightsTimeAdd = 0.03
ATT.SprintToFireTimeAdd = 0.03
ATT.SpeedAdd = -0.02
ATT.ReloadTimeMult = 1.08
ATT.ClipSizeAdd = 2

-- Negatives

ARC9.LoadAttachment(ATT, "uplp_signalis_spas12_maglong")

-------------------------------------------

---------- uplp_signalis_spas12_slimline

ATT = {}

ATT.PrintName = "Ein-12/8 Receiver"
ATT.CompactName = "Slimline"
ATT.Description = ATT.PrintName
ATT.SortOrder = 7

ATT.Icon = Material(iconfolder .. "ein12/pa8.png", "mips smooth")

ATT.Category = "uplp_signalis_spas12_receiver"
ATT.MenuCategory = "ARC9 - Poly Arms Attachments"

--ATT.Model = "models/weapons/arc9/uplp/ak_lhik_dong.mdl"
--ATT.ModelOffset = Vector(-17, -2.3, 3)
--ATT.LHIK = true
--ATT.LHIK_Priority = 5

-- Positives
ATT.AimDownSightsTimeAdd = -0.03
ATT.SprintToFireTimeAdd = -0.04
ATT.SpeedMult = 1.01
ATT.SpeedMultSights = 1.15
ATT.RPMAdd = 50

-- Negatives
ATT.SpreadAdd = 0.003
ATT.RecoilPerShotAdd = 1 / 5
ATT.RecoilMult = 1.2

ARC9.LoadAttachment(ATT, "uplp_signalis_spas12_slimline")

-------------------------------------------

ATT = {}

ATT.PrintName = "Side Rail"
ATT.CompactName = "Rail"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ein12/rail.png", "mips smooth")
ATT.Category = "uplp_signalis_spas12_rail"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivateElements = {"uplp_optic_used"}

ARC9.LoadAttachment(ATT, "uplp_signalis_spas12_rail")