local ATT = {}

local iconfolder = "entities/uplp_attachements/"

---------- uplp_signalis_flashlight

ATT = {}

ATT.PrintName = "Flashlight"
ATT.CompactName = "Flashlight"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "signalis_flash.png", "mips smooth")

ATT.Model = "models/weapons/arc9/uplp/signalis/tac_flashlight.mdl"
ATT.ActivateElements = {"uplp_tac_used"}
ATT.ModelBodygroups = "0"

ATT.ToggleOnF = true -- This attachment is toggleable with the flashlight key.
ATT.ToggleStats = {
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_on"),
        Flashlight = true,
        FlashlightColor = Color(255, 249, 242),
        FlashlightMaterial = "effects/signalis_flashlight_cookie",
        FlashlightDistance = 2048,
        FlashlightFOV = 65,
		FlashlightBrightness = 0.5,
        FlashlightAttachment = 1,
		ModelBodygroups = "1"
    },
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_off"),
    }
}

ATT.Category = "uplp_signalis_tactical"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

-- Negatives
ATT.SprintToFireTimeMult = 1.1

ATT.ModelOffset = Vector(0, 0, 0)

ARC9.LoadAttachment(ATT, "uplp_signalis_flashlight")

---------- uplp_signalis_laser

ATT = {}

ATT.PrintName = "Laser Sight"
ATT.CompactName = "Laser"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "signalis_laser.png", "mips smooth")

ATT.Model = "models/weapons/arc9/uplp/signalis/tac_laser_red.mdl"
ATT.ActivateElements = {"uplp_tac_used"}

ATT.ToggleOnF = true -- This attachment is toggleable with the flashlight key.
ATT.ToggleStats = {
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_on"),
        Laser = true,
		LaserColorPlayer = true,
        LaserStrength = 2,
        LaserAttachment = 1,
        Flare = true,
        FlareSize = 1,
        FlareAttachment = 1,
        FlareFocus = true,
        -- Positives
        SpreadAddHipFire = -0.015,

        -- Negatives
        -- AimDownSightsTimeMult = 1.25,
    },
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_off"),
    }
}

ATT.CustomPros = {
[ARC9:GetPhrase("uplp_togglestat_on") .. " - " .. string.format( ARC9:GetPhrase("autostat.secondary.hipfire"), ARC9:GetPhrase("autostat.spread") )] = "-0.015",
-- [ARC9:GetPhrase("uplp_togglestat_on") .. " - " .. ARC9:GetPhrase("autostat.recoilpershot")] = "-50%",
}

-- ATT.CustomCons = {
-- [ARC9:GetPhrase("uplp_togglestat_on") .. " - " .. ARC9:GetPhrase("autostat.aimdownsightstime")] = "+25%",
-- }

ATT.AimDownSightsTimeAdd = 0.05

ATT.Category = "uplp_signalis_tactical"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ModelOffset = Vector(-0.22, 0, 0)

ARC9.LoadAttachment(ATT, "uplp_signalis_laser")

---------- uplp_signalis_laser_pistol

ATT = {}

ATT.PrintName = "Pistol Laser"
ATT.CompactName = "Pistol Laser"
ATT.Description = "Trigger guard mounted aiming module that provides a laser sight for use in the dark."

ATT.Icon = Material(iconfolder .. "signalis_pistlaser.png", "mips smooth")

ATT.Model = "models/weapons/arc9/uplp/signalis/tac_laser_pistol.mdl"
ATT.ActivateElements = {"uplp_tac_pist_used"}

ATT.ToggleOnF = true -- This attachment is toggleable with the flashlight key.
ATT.ToggleStats = {
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_on"),
        Laser = true,
		LaserColorPlayer = true,
        LaserStrength = 1,
        LaserAttachment = 1,
        Flare = true,
        FlareSize = 1,
        FlareAttachment = 1,
        FlareFocus = true,
        -- Positives
        SpreadAddHipFire = -0.0125,

        -- Negatives
        -- AimDownSightsTimeMult = 1.25,
    },
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_off"),
    }
}

ATT.CustomPros = {
[ARC9:GetPhrase("uplp_togglestat_on") .. " - " .. string.format( ARC9:GetPhrase("autostat.secondary.hipfire"), ARC9:GetPhrase("autostat.spread") )] = "-0.0125",
-- [ARC9:GetPhrase("uplp_togglestat_on") .. " - " .. ARC9:GetPhrase("autostat.recoilpershot")] = "-50%",
}

-- ATT.CustomCons = {
-- [ARC9:GetPhrase("uplp_togglestat_on") .. " - " .. ARC9:GetPhrase("autostat.aimdownsightstime")] = "+25%",
-- }

ATT.AimDownSightsTimeAdd = 0.025

ATT.Category = "uplp_signalis_tactical_pistol"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ModelOffset = Vector(0, 0, 0)

ARC9.LoadAttachment(ATT, "uplp_signalis_laser_pistol")

---------- uplp_signalis_flashlight_pistol

ATT = {}

ATT.PrintName = "Pistol Flashlight"
ATT.CompactName = "Pistol Light"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "signalis_pistflash.png", "mips smooth")

ATT.Model = "models/weapons/arc9/uplp/signalis/tac_flashlight_pistol.mdl"
ATT.ActivateElements = {"uplp_tac_pist_used"}
ATT.ModelBodygroups = "0"

ATT.ToggleOnF = true -- This attachment is toggleable with the flashlight key.
ATT.ToggleStats = {
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_on"),
        Flashlight = true,
        FlashlightColor = Color(255, 249, 242),
        FlashlightMaterial = "effects/signalis_flashlight_cookie",
        FlashlightDistance = 1536,
        FlashlightFOV = 45,
		FlashlightBrightness = 0.5,
        FlashlightAttachment = 1,
		ModelBodygroups = "1"
    },
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_off"),
    }
}

ATT.Category = "uplp_signalis_tactical_pistol"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

-- Negatives
ATT.SprintToFireTimeMult = 1.1

ATT.ModelOffset = Vector(-0.2, 0, 0.2)

ARC9.LoadAttachment(ATT, "uplp_signalis_flashlight_pistol")