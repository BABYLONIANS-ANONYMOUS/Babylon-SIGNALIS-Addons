local ATT = {}

local iconfolder = "entities/uplp_attachements/"
local iconfoldersignalis = "entities/"
local iconfoldersg = "entities/uplp_attachements/vepr/ammo/"

local sway_mid = 2
local stats_mid = {
    -- SwayAddSights = 1,
    SpeedAddSights = -0.2,
    AimDownSightsTimeAdd = 0.05,

    CustomCons = { [ARC9:GetPhrase("uplp_stat_scopedsway")] = sway_mid },
}

-------------------- BARRELS
---------- uplp_signalis_rhino_long

ATT = {}

ATT.PrintName = "127mm Barrel"
ATT.CompactName = "127mm"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "einhorn/barrel_long.png", "mips smooth")
ATT.Category = "uplp_signalis_rhino_barrel"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.IronSights = {
     Pos = Vector(-2.691, -1, 1.03),
     Ang = Angle(0, 0, 0),
     Magnification = 1.1,
     ViewModelFOV = 70,
}

-- Positives
ATT.BarrelLength = 28
ATT.SpreadAdd = -0.01
ATT.RangeMaxAdd = 15 / ARC9.HUToM
ATT.PhysBulletMuzzleVelocityMult = 1.15
ATT.VisualRecoilPunch = 7

-- Negatives
ATT.SwayAdd = 0.05
ATT.AimDownSightsTimeAdd = 0.08
ATT.SprintToFireTimeAdd = 0.08
ATT.ReloadTimeMult = 1.08
ATT.RecoilMult = 1.1

ATT.MuzzleEffectQCA = 4

local defatt = "arc9/def_att_icons/"

ATT.Attachments = {
	{
        PrintName = ARC9:GetPhrase("uplp_category_optic"),
		
        Category = { "uplp_optic_direct", "uplp_signalis_optic_mid" },
		
        DefaultIcon = Material(defatt .. "optic.png", "mips smooth"),
        ExcludeElements = {"nooptic"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(1.45, -1.55, 0),
        ExtraSightDistance = 0,
        Ang = Angle(0, 0, -90),
        Scale = 1
    },
}

local pathLG = "uplp_urban_temp/signalis_rhino/long/"

ATT.ShootSound = {
    pathLG .. "rhino-1.wav",
    pathLG .. "rhino-2.wav",
    pathLG .. "rhino-3.wav",
    pathLG .. "rhino-4.wav",
}

ARC9.LoadAttachment(ATT, "uplp_signalis_rhino_long")

---------- uplp_signalis_rhino_longer

ATT = {}

ATT.PrintName = "152mm Barrel"
ATT.CompactName = "152mm"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "einhorn/barrel_longer.png", "mips smooth")
ATT.Category = "uplp_signalis_rhino_barrel"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.IronSights = {
     Pos = Vector(-2.69, -1, 1),
     Ang = Angle(0, 0.2, 0),
     Magnification = 1.1,
     ViewModelFOV = 70,
}

-- Positives
ATT.BarrelLength = 30
ATT.SpreadAdd = -0.02
ATT.RangeMaxAdd = 22 / ARC9.HUToM
ATT.PhysBulletMuzzleVelocityMult = 1.2
ATT.VisualRecoilPunch = 7.4

-- Negatives
ATT.SwayAdd = 0.1
ATT.AimDownSightsTimeAdd = 0.12
ATT.SprintToFireTimeAdd = 0.12
ATT.ReloadTimeMult = 1.1
ATT.RecoilMult = 1.2

ATT.MuzzleEffectQCA = 4

local defatt = "arc9/def_att_icons/"

ATT.Attachments = {
	{
        PrintName = ARC9:GetPhrase("uplp_category_optic"),
		
        Category = {"uplp_optic_direct", "uplp_signalis_optic_mid",},
		
        DefaultIcon = Material(defatt .. "optic.png", "mips smooth"),
        ExcludeElements = {"nooptic"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(1.45, -1.55, 0),
        ExtraSightDistance = 1,
        Ang = Angle(0, 0, -90),
        Scale = 1
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_bipod"),
        Category = "uplp_signalis_rhino_bipod",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        DefaultIcon = Material(defatt .. "bipod.png", "mips smooth"),
        Bone = "body",
        Pos = Vector(-5.5, 0, 0),
        Ang = Angle(0, 0, 0),
        -- MergeSlots = {3},
        -- Hidden = true,
    },
}

local pathLG = "uplp_urban_temp/signalis_rhino/long/"

ATT.ShootSound = {
    pathLG .. "rhino-1.wav",
    pathLG .. "rhino-2.wav",
    pathLG .. "rhino-3.wav",
    pathLG .. "rhino-4.wav",
}

ARC9.LoadAttachment(ATT, "uplp_signalis_rhino_longer")
-------------------- TACTICAL
---------- uplp_signalis_rhino_laser

ATT = {}

ATT.PrintName = "Eu-K508 Integral Laser"
ATT.CompactName = "Laser"
ATT.Description = ATT.PrintName

ATT.Icon = Material("vgui/uplp_reticles/" .. "dot2.png", "mips smooth")

ATT.Model = "models/weapons/arc9/uplp/signalis/cz75_laser.mdl"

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
		SwayAddHipfire = -0.05,
        SpreadAddHipFire = -0.04,
        RecoilPerShotMult = 0.9,

    },
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_off"),
    }
}

ATT.CustomPros = {
[ARC9:GetPhrase("uplp_togglestat_on") .. " - " .. ARC9:GetPhrase("autostat.spread") .. " " .. ARC9:GetPhrase("autostat.secondary.hipfire")] = "-0.04",
[ARC9:GetPhrase("uplp_togglestat_on") .. " - " .. ARC9:GetPhrase("autostat.sway") .. " " .. ARC9:GetPhrase("autostat.secondary.hipfire")] = "-0.05",
[ARC9:GetPhrase("uplp_togglestat_on") .. " - " .. ARC9:GetPhrase("autostat.recoilpershot")] = "-10%",
}

ATT.SprintToFireTimeMult = 1.025

ATT.Category = {"uplp_signalis_rhino_tac"}
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ModelOffset = Vector(-5, -0.68, -0.31)

ARC9.LoadAttachment(ATT, "uplp_signalis_rhino_laser")

-----------------------uplp_signalis_rhino_grip_mateba

ATT = {}

ATT.PrintName = "Sharp Shooter Grip"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "einhorn/grip_mateba.png", "mips smooth")
ATT.Category = "uplp_signalis_rhino_grip"
ATT.MenuCategory = "ARC9 - Poly Arms Attachments"
ATT.ActivePos = Vector(-1.2, 1, -0.2)

ATT.SwayOverrideSights = 0
ATT.AimDownSightsTimeAdd = -0.01
ATT.RecoilPerShotMult = 1.2

ARC9.LoadAttachment(ATT, "uplp_signalis_rhino_grip_mateba")

-------------------------------------------

-----------------------uplp_signalis_rhino_trig_heavy

ATT = {}

ATT.PrintName = "Heavy Trigger"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "einhorn/trigger_heavy.png", "mips smooth")
ATT.Category = "uplp_signalis_rhino_trig"
ATT.MenuCategory = "ARC9 - Poly Arms Attachments"

-- minor delay/slowness on shooting
ATT.Firemodes = {
    { Mode = 1, PrintName = ARC9:GetPhrase("uplp_mechanism_doubleaction"), SpreadAdd = -0.01, TriggerDelayTime = 0.125, RPMMult = 0.9, RecoilPerShotMult = 0.8, RecoilAutoControlMult = 2 },
    { Mode = 1, PrintName = ARC9:GetPhrase("uplp_mechanism_singleaction"), ManualAction = true, RPM = 200, TriggerDelay = false, RecoilKickMult = 0.75 },
}
--ATT.SpreadAdd = -0.01
--ATT.TriggerDelayTime = 0.125
--ATT.RPMMult = 0.9
--ATT.RecoilPerShotMult = 0.8
--ATT.RecoilAutoControlMult = 2

ARC9.LoadAttachment(ATT, "uplp_signalis_rhino_trig_heavy")

-------------------------------------------
-----------------------uplp_signalis_rhino_trig_light

ATT = {}

ATT.PrintName = "Light Trigger"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "einhorn/trigger_light.png", "mips smooth")
ATT.Category = "uplp_signalis_rhino_trig"
ATT.MenuCategory = "ARC9 - Poly Arms Attachments"

-- minor delay/slowness on shooting
ATT.Firemodes = {
    { Mode = 1, PrintName = ARC9:GetPhrase("uplp_mechanism_doubleaction"), SpreadAdd = 0.01, TriggerDelayTime = 0.05, RPMMult = 1.1, RecoilPerShotMult = 1.2 },
    { Mode = 1, PrintName = ARC9:GetPhrase("uplp_mechanism_singleaction"), ManualAction = true, RPM = 200, TriggerDelay = false, RecoilKickMult = 0.75 },
}
--ATT.SpreadAdd = 0.01
--ATT.TriggerDelayTime = 0.05
--ATT.RPMMult = 1.1
--ATT.RecoilPerShotMult = 1.2

ARC9.LoadAttachment(ATT, "uplp_signalis_rhino_trig_light")

-------------------------------------------

-----------------------uplp_signalis_rhino_bipod

ATT = {}

ATT.PrintName = "Bipod"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "einhorn/bipod.png", "mips smooth")
ATT.Category = "uplp_signalis_rhino_bipod"
ATT.MenuCategory = "ARC9 - Poly Arms Attachments"
ATT.ActivateElements = {"uplp_bipod_used"}

-- Positives
ATT.Bipod = true

-- Negatives
ATT.SprintToFireTimeAdd = 0.04
ATT.SwayAdd = 0.4

-- minor delay/slowness on shooting

ARC9.LoadAttachment(ATT, "uplp_signalis_rhino_bipod")

-------------------------------------------

-----------------------uplp_signalis_rhino_shield

ATT = {}

ATT.PrintName = "Shield"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfoldersignalis .. "arc9_uplp_signalis_shield.png", "mips smooth")
ATT.Category = "uplp_signalis_rhino_shield"
ATT.MenuCategory = "ARC9 - Poly Arms Attachments"


--self:SprintLock()

ATT.IronSights = {
     Pos = Vector(0, 0, 0),
     Ang = Angle(0, 0, 0),
	 CrosshairInSights = true,
	 ViewModelFOV = 95,
	 Blur = false,
}

ATT.ReloadInSights = false

ATT.Hook_TranslateAnimation = function(wep, anim)
 if !wep:GetBipod() then
    return anim .. "_shield" end
end

ATT.ActivateElements = {"uplp_signalis_shield", "nooptic"}

ATT.SprintPos = Vector(0, 6, -2)
ATT.SprintAng = Angle(0, 0, 9)
ATT.Firemodes = {
    { Mode = 1, 
	PrintName = ARC9:GetPhrase("uplp_mechanism_doubleaction"),
	uplp_semi = true,
	}, -- Manual
}

ATT.WorldModelOffset = {
    Pos = Vector(-9, 3, -4.6),
    Ang = Angle(0, -5, 180),
    TPIKPos = Vector(-12, 3, -1),
    TPIKAng = Angle(-5, 0, 180),
	TPIKPosSightOffset = Vector(0, 0, 0),
	TPIKPosReloadOffset = Vector(0, 0, 0),
	TPIKAngReloadOffset = Angle(0, 0, 0),
    Scale = 1
}

ATT.VisualRecoilUp = 2
ATT.HoldType = "melee2"
ATT.HoldTypeSprint = "melee2"
ATT.HoldTypeSights = "duel"
ATT.ShootWhileSprint = true
ATT.BashWhileSprint = true 
ATT.ActivePos = Vector(0, 3, -1.75)
ATT.ActiveAng = Angle(0, 0, 0)
ATT.CrouchPos = Vector(0, 3, 1)
ATT.CrouchAng = Angle(0, 0, -0)
ATT.PeekPos = Vector(-3.25, 0, 0.5)
ATT.PeekAng = Angle(0.2, 0, 5)
ATT.VManipOffsetPos = Vector(0, 0, -8)
ATT.VManipOffsetAng = Angle(0, -5, 4)
ATT.ViewModelFOVBase = 95
ATT.SpeedMult = 0.8
ATT.SpeedMultSights = 1
ATT.Bash = true
ATT.CamQCA_Mult = 0.5

ATT.CustomizePosHook = function(wep, vec) return vec + Vector(4.5, -3, 0) end
ATT.CustomizeRotateAnchorHook = function(wep, vec) return vec + Vector(4.5, -3, 0) end

ARC9.LoadAttachment(ATT, "uplp_signalis_rhino_shield")