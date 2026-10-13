local ATT = {}

local path75 = "uplp_urban_temp/signalis_cz75/"
local iconfolder = "entities/uplp_attachements/"
local iconfoldersignalis = "entities/"


-------------------- MAGAZINES
---------- uplp_signalis_cz75_mag_ext


ATT = {}

ATT.PrintName = "15-Round Extended Magazine"
ATT.CompactName = "15R Ext."
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "type75/mag_ext.png", "mips smooth")

ATT.Category = "uplp_signalis_cz75_mag"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivateElements = {"uplp_signalis_cz75_mag_ext"}

ATT.ClipSizeOverride = 15
ATT.DropMagazineModel = "models/weapons/arc9/uplp/signalis/cz75_mag_ext.mdl"

ATT.AimDownSightsTimeMult = 1.25
ATT.SprintToFireTimeMult = 1.25
ATT.ReloadTimeMult = 1.05

ATT.Hook_TranslateAnimation = function(wep, anim)
    if anim == "reload_empty" then
        return anim .. "_ext"
    end
	if anim == "reload" then
        return anim .. "_ext"
    end
end

ARC9.LoadAttachment(ATT, "uplp_signalis_cz75_mag_ext")


-------------------- ACTIONS
---------- uplp_signalis_cz75_trigger_auto


ATT = {}

ATT.PrintName = "Automatic Action"
ATT.CompactName = "Automatic"
ATT.Description = ATT.PrintName
ATT.SortOrder = 1

ATT.Icon = Material(iconfolder .. "type75/action_matik.png", "mips smooth")

ATT.Category = "uplp_signalis_cz75_action"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivateElements = {"uplp_signalis_cz75_trigger_auto"}

ATT.RPM = 1000
ATT.Firemodes = { { Mode = -1 } }

ATT.ShootSound = {
    path75 .. "cz75auto-1.wav",
    path75 .. "cz75auto-2.wav",
    path75 .. "cz75auto-3.wav",
    path75 .. "cz75auto-4.wav",
}

ATT.RecoilMult = 1.5
ATT.RecoilSideMult = 1.5
ATT.VisualRecoilUp = 1.2
ATT.SpreadAddRecoil = 0.012
ATT.DeployTimeMult = 1.25
ATT.SpreadAdd = 0.008
ATT.CustomPros = {
    [ARC9:GetPhrase("uplp_fn57_trigger_auto.printname")] = ARC9:GetPhrase("autostat.enable.pre"),
}

ARC9.LoadAttachment(ATT, "uplp_signalis_cz75_trigger_auto")

---------- uplp_signalis_cz75_trigger_manual

ATT = {}

ATT.PrintName = "Silencer Kit"
ATT.CompactName = "Silenced"
ATT.Description = ATT.PrintName
ATT.SortOrder = 0

ATT.Icon = Material(iconfolder .. "type75/action_hush.png", "mips smooth")

ATT.Category = "uplp_signalis_cz75_action"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.Firemodes = {
    { Mode = 1, 
	PrintName = ARC9:GetPhrase("uplp_mechanism_manualaction"), 
	ManualAction = true, 
	HeadshotDamageMult = 1.75, 
	SuppressEmptySuffix = true, 
	uplp_semi = true,
	}, -- Manual
    { Mode = 1 
	}, -- Semi
}

ATT.Hook_TranslateAnimation = function(wep, anim)
    if !IsValid(wep:GetOwner()) then return end

    local clip = wep:Clip1()
    local empty = clip == 0
    local insemi = wep:GetValue("uplp_semi") -- This is a lie. This is pump-action mode.

    --if (true or swep:GetEmptyReload()) and anim == "reload_finish" then
    --    return "reload_finish_empty"
    --end

    -- Pump-action mode suppresses the empty suffix
    if anim == "reload_empty" or (anim == "reload" and wep:GetEmptyReload()) then
    if insemi then
            return "reload_empty"
        end
	end
end

--ATT.ManualAction = true
ATT.RecoilMult = 0.75
ATT.ShootVolumeMult = 0.75
ATT.SpreadAdd = 0.008
ATT.TracerSize = 0
ATT.RangeMaxMult = 0.8
ATT.PhysBulletMuzzleVelocityMult = 0.87
--ATT.HeadshotDamageMult = 1.75
--ATT.SuppressEmptySuffix = true
--ATT.uplp_semi = true

ATT.CustomPros = {
[ARC9:GetPhrase("uplp_stat_tracerless")] = " ",
[ARC9:GetPhrase("uplp_stat_manual") .. "" .. ARC9:GetPhrase("autostat.headshotdamage")] = "+75%",
}

ATT.ShootSoundSilencedIndoor = ""
ATT.LayerSoundIndoor = ""
ATT.DistantShootSoundSilenced = ""
ATT.DistantShootSoundSilencedIndoor = ""

ATT.NoFiremodeWhenEmpty = true

ATT.RequireElements = {"uplp_suppr_used"}

ARC9.LoadAttachment(ATT, "uplp_signalis_cz75_trigger_manual")

-------------------- OPTICS
---------- uplp_signalis_cz75_raised_ironsights

ATT = {}

ATT.PrintName = "Raised Ironsights"
ATT.CompactName = "Raised"
ATT.Description = ATT.PrintName
ATT.SortOrder = -1

ATT.Icon = Material(iconfolder .. "type75/sights_raised.png", "mips smooth")

ATT.Category = {"uplp_signalis_cz75_optic"}
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.IronSights = {
     Pos = Vector(-1.92, 0, 0.475),
     Ang = Angle(0, 0, 0),
     Magnification = 1.1,
     ViewModelFOV = 70,
}

ATT.ActivateElements = {"uplp_signalis_cz75_raised_ironsights"}

ARC9.LoadAttachment(ATT, "uplp_signalis_cz75_raised_ironsights")

-------------------- HANDGUARDS & BARRELS
---------- uplp_signalis_cz75_autobarrel

ATT = {}

ATT.PrintName = "146mm Ported Barrel"
ATT.CompactName = "Ported Barrel"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "type75/barrel_long.png", "mips smooth")

ATT.Category = "uplp_signalis_cz75_barrel"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.ActivateElements = {"uplp_signalis_cz75_barrel_long"}
ATT.MuzzleEffectQCA = 7

-- Positives
ATT.VisualRecoilUpMult = 0.75
ATT.RecoilUpMult = 0.85
ATT.RecoilRandomUpMult = 0.9

-- Negatives
ATT.BarrelLengthAdd = 1
ATT.SpreadAdd = 0.008
ATT.SwayAddSights = 0.25
ATT.SpreadAddRecoil = 0.004
ATT.AimDownSightsTimeAdd = 0.05

ATT.CustomizePosHook = function(wep, vec) return vec + Vector(2, 2, 0) end
ATT.CustomizeRotateAnchorHook = function(wep, vec) return vec + Vector(2, 0, 0) end

ARC9.LoadAttachment(ATT, "uplp_signalis_cz75_autobarrel")

---------- uplp_signalis_cz75_threadbarrel

ATT = {}

ATT.PrintName = "130mm Threaded Barrel"
ATT.CompactName = "Thread. Barrel"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "type75/barrel_thread.png", "mips smooth")

ATT.Category = "uplp_signalis_cz75_barrel"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.ActivateElements = {"uplp_signalis_cz75_barrel_thread"}
ATT.MuzzleEffectQCA = 6

ATT.Attachments = {
    {
        PrintName = ARC9:GetPhrase("uplp_category_muzzle"),
        Category = {"uplp_signalis_muzzle"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(-4.317864, 0.003282, -0.001671), --(-0.003282, -2.451671, 7.567864)
        Ang = Angle(0, 0, 180),
		MergeSlots = {2},
    },
	{
        PrintName = "",
        Category = {"uplp_muzzle_pistol"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
		Hidden = true,
        Pos = Vector(-4.317864, 0.003282, -0.001671), --(-0.003282, -2.451671, 7.567864)
        Ang = Angle(0, 0, 0),
    },
}

ARC9.LoadAttachment(ATT, "uplp_signalis_cz75_threadbarrel")

---------- uplp_signalis_cz75_shortbarrel

ATT = {}

ATT.PrintName = "97mm Compact Barrel"
ATT.CompactName = "Compact Barrel"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "type75/slide_compact.png", "mips smooth")

ATT.Category = "uplp_signalis_cz75_barrel"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.ActivateElements = {"uplp_signalis_cz75_barrel_short"}
ATT.MuzzleEffectQCA = 5

-- Positives
ATT.AimDownSightsTimeAdd = -0.05
ATT.SprintToFireTimeAdd = -0.03
ATT.SpeedAdd = 0.02
ATT.VisualRecoilMult = 0.8
ATT.ReloadTimeMult = 0.92

-- Negatives
ATT.SpreadAdd = 0.003
ATT.RangeMaxAdd = -10 / ARC9.HUToM
ATT.PhysBulletMuzzleVelocityMult = 0.9

ARC9.LoadAttachment(ATT, "uplp_signalis_cz75_shortbarrel")

---------- uplp_signalis_cz75_foremag

ATT = {}

ATT.PrintName = "Magazine Front Grip"
ATT.CompactName = "Front Grip"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "type75/foregrip.png", "mips smooth")

ATT.Category = "uplp_signalis_cz75_foregrip"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivateElements = {"uplp_signalis_cz75_foremag"}

ATT.ActivePos = Vector(-0.5, -0.6, -0.2)
ATT.ActiveAng = Angle(0, 0, -6)
ATT.OneHandedSprint = true

ATT.Model = "models/weapons/arc9/uplp/raffica_lrhik.mdl"
ATT.LHIK = true
ATT.RHIK = true
ATT.LHIK_Priority = 0
ATT.ModelOffset = Vector(-16.6, -1.918, 4.72)

ATT.RecoilRandomSideMult = 0.25
ATT.AimDownSightsTimeMult = 1.5
ATT.SprintToFireTimeMult = 1.25
ATT.ReloadTimeMult = 1.05

ARC9.LoadAttachment(ATT, "uplp_signalis_cz75_foremag")

---------- uplp_signalis_cz75_comfortgrip

ATT = {}

ATT.PrintName = "Comfort Grips"
ATT.CompactName = "Comfort"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "type75/grip_comfort.png", "mips smooth")
ATT.Category = "uplp_signalis_cz75_grips"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.ActivateElements = {"uplp_signalis_cz75_sharpshoot_grips"}

ATT.SwayOverrideSights = 0
ATT.AimDownSightsTimeAdd = -0.01
ATT.RecoilPerShotMult = 1.2

ARC9.LoadAttachment(ATT, "uplp_signalis_cz75_comfortgrip")

-------------------------------------------

---------- uplp_signalis_cz75_lasergrip


ATT = {}

ATT.PrintName = "Type-75 Laser Grips"
ATT.CompactName = "Laser"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "type75/grip_laser.png", "mips smooth")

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

ATT.Category = {"uplp_signalis_cz75_grips"}
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ModelOffset = Vector(0, -0.69, -2.29) -- front left up

ARC9.LoadAttachment(ATT, "uplp_signalis_cz75_lasergrip")

---------- uplp_signalis_cz75_mountgrip

ATT = {}

ATT.PrintName = "Railed Grips"
ATT.CompactName = "Rail"
ATT.Description = ATT.PrintName

ATT.SwayAdd = 0.15
ATT.AimDownSightsTimeAdd = 0.01

ATT.Icon = Material(iconfolder .. "type75/grip_rail.png", "mips smooth")
ATT.Category = "uplp_signalis_cz75_grips"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.ActivateElements = {"uplp_signalis_cz75_mount_grips"}

ARC9.LoadAttachment(ATT, "uplp_signalis_cz75_mountgrip")