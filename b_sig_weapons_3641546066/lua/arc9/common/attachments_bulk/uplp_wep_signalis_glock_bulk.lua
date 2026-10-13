local ATT = {}

local iconfolder = "entities/uplp_attachements/"
local iconfoldersignalis = "entities/"


-------------------- MAGAZINES
---------- uplp_signalis_glock_mag_comp

ATT = {}

ATT.PrintName = "33-Round Extended Magazine"
ATT.CompactName = "33R Ext."
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "glock/mag_33.png", "mips smooth")

ATT.Category = "uplp_signalis_glock_mag"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivateElements = {"uplp_signalis_glock_mag_ext"}

ATT.ClipSizeOverride = 33
ATT.DeployTimeMult = 1.25
ATT.AimDownSightsTimeMult = 1.25
ATT.SprintToFireTimeMult = 1.25
ATT.DropMagazineModel = "models/weapons/arc9/uplp/signalis/glock_mag_ext.mdl"

ATT.Hook_TranslateAnimation = function(wep, anim)
    if anim == "reload" then
        return anim .. "_33"
    end
	if anim == "reload_empty" then
        return anim .. "_33"
    end
end

ARC9.LoadAttachment(ATT, "uplp_signalis_glock_mag_comp")

-------------------- ACTIONS
---------- uplp_signalis_glock_trigger_semi

ATT = {}

ATT.PrintName = "Fully-Automatic Action"
ATT.CompactName = "Full-Auto"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "glock/selector.png", "mips smooth")

ATT.Category = "uplp_signalis_glock_action"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivateElements = {"uplp_signalis_glock_trigger_semi"}


ATT.Firemodes = {
    { 
		Mode = -1, -- Auto
		RecoilMult = 1.1,
		RecoilSideMult = 1.1,
		SpreadAddRecoil = 0.001,
		SpreadAdd = 0.002
	},
	{
		Mode = 1,
		VisualRecoilMult = 0.8,
		RecoilSideMult = 0.9,
		SpreadAddRecoil = -0.001,
		SpreadAdd = 0.002,
		RPM = 780,
		HeadshotDamageMult = 1.25,
		uplp_semi = true
	}
}

ATT.CustomPros = {
    [ARC9:GetPhrase("uplp_signalis_glock_trigger_semi.printname")] = ARC9:GetPhrase("autostat.enable.pre"),
}

ARC9.LoadAttachment(ATT, "uplp_signalis_glock_trigger_semi")

-------------------- SLIDE
---------- uplp_signalis_glock_slide_long

ATT = {}

ATT.PrintName = "Long Slide"
ATT.CompactName = "Long"
ATT.Description = ATT.PrintName
ATT.SortOrder = -1

ATT.Icon = Material(iconfolder .. "glock/bar_long.png", "mips smooth")

ATT.Category = {"uplp_signalis_glock_slide"}
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.RecoilMult = 0.9
ATT.RecoilMultFirstShot = 0.65
ATT.RangeMaxMult = 1.2
ATT.RangeMinMult = 1.1
ATT.SpreadMult = 0.89
ATT.AimDownSightsTimeMult = 1.25
ATT.MuzzleEffectQCA = 1
ATT.RPMAdd = -150
ATT.BarrelLengthAdd = 1

ATT.ActivateElements = {"uplp_signalis_glock_bar_long"}

ARC9.LoadAttachment(ATT, "uplp_signalis_glock_slide_long")

---------- uplp_signalis_glock_slide_comp

ATT = {}

ATT.PrintName = "Compensator Slide"
ATT.CompactName = "Comp."
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "glock/bar_comp.png", "mips smooth")

ATT.Category = {"uplp_signalis_glock_slide"}
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.VisualRecoilMult = 0.85
ATT.RecoilAutoControlMult = 0.4
ATT.VisualRecoilUpMult = 0.85
ATT.AimDownSightsTimeMult = 0.98
ATT.MuzzleEffectQCA = 1

ATT.AfterShotEffect = "arc9_aftershoteffect"
ATT.AfterShotParticle = "glock_18c_flame_b" -- Particle to spawn after shooting
ATT.AfterShotParticleDelay = -1 -- Delay before spawning the particle

ATT.ActivateElements = {"uplp_signalis_glock_bar_comp"}

ARC9.LoadAttachment(ATT, "uplp_signalis_glock_slide_comp")

---------- uplp_signalis_glock_threadbarrel

ATT = {}

ATT.PrintName = "130mm Threaded Barrel"
ATT.CompactName = "Thread. Barrel"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "glock/bar_thread.png", "mips smooth")

ATT.Category = "uplp_signalis_glock_slide"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.ActivateElements = {"uplp_signalis_glock_bar_thread"}

ARC9.LoadAttachment(ATT, "uplp_signalis_glock_threadbarrel")

-------------------- TACTICAL
---------- uplp_signalis_glock_laser

ATT = {}

ATT.PrintName = "Type-33 Integral Laser"
ATT.CompactName = "Laser"
ATT.Description = ATT.PrintName

ATT.Icon = Material("vgui/uplp_reticles/" .. "dot4.png", "mips smooth")

ATT.Model = "models/weapons/arc9/uplp/signalis/cz75_laser.mdl"
ATT.ActivateElements = {"uplp_tac_used"}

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

ATT.SprintToFireTimeMult = 1.025

ATT.Category = {"uplp_signalis_glock_tac"}
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ModelOffset = Vector(-0.6, -0.005, -0.6725)

ARC9.LoadAttachment(ATT, "uplp_signalis_glock_laser")

---------- uplp_signalis_glock_stock

ATT = {}

ATT.PrintName = "P-33 Stock"
ATT.CompactName = "Stock"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "glock/stock.png", "mips smooth")

ATT.Category = "uplp_signalis_glock_stock"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivePos = Vector(-0.6, -5.5, 1.5)
ATT.ActiveAng = Angle(0, 0, -2)

ATT.SwayMultSights = 0.5
ATT.SpreadAddRecoil = -0.01
ATT.RecoilAddRecoil = -0.15
ATT.RecoilRandomSideMult = 0.6
ATT.AimDownSightsTimeAdd = 0.09
ATT.SprintToFireTimeAdd = 0.07
ATT.SpeedMultSights = 0.6
ATT.SpeedMult = 0.9
ATT.SpreadAddHipFire = 0.01

ATT.Hook_TranslateAnimation = function(wep, anim)
    if anim == "fire" then
        return anim .. "_stock"
    end
	if anim == "fire_empty" then
        return anim .. "_stock"
    end
end

ARC9.LoadAttachment(ATT, "uplp_signalis_glock_stock")