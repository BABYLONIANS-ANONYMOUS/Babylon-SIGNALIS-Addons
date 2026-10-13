local ATT = {}

local iconfolder = "entities/uplp_attachements/"

-------------------- HANDGUARDS & BARRELS
---------- uplp_signalis_smg2_supp_LV

ATT = {}

ATT.PrintName = "Type-84 Suppressor (Low Velocity)"
ATT.CompactName = "Suppressor (LV)"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "type84/supp_lv.png", "mips smooth")
ATT.Category = "uplp_signalis_smg2_muzzle"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.Model = "models/weapons/arc9/uplp/signalis/muzzle_drache_supp.mdl"
ATT.MuzzleDevice = true
ATT.ModelAngleOffset = Angle(0, 0, 180)

ATT.TracerSize = 0
ATT.Silencer = true
ATT.MuzzleParticleOverride = "muzzleflash_suppressed"
ATT.MuzzleParticleOverride_Priority = 10
ATT.MuzzleDevice = true
local pathUT = "uplp_urban_temp/signalis_smg2/"
ATT.ShootSoundSilenced = {
    pathUT .. "/supp/smg2_supp-01.wav",
    pathUT .. "/supp/smg2_supp-02.wav",
    pathUT .. "/supp/smg2_supp-03.wav",
	pathUT .. "/supp/smg2_supp-04.wav",
}

ATT.ShootSoundSilencedIndoor = ""
ATT.LayerSoundIndoor = ""
ATT.DistantShootSoundSilenced = ""
ATT.DistantShootSoundSilencedIndoor = ""

ATT.ShootVolumeMult = 0.5

ATT.RecoilAdd = -0.05
ATT.RPMMult = 0.875
ATT.RangeMaxMult = 0.8
ATT.BarrelLengthAdd = 3
ATT.SpreadMult = 1.1
ATT.PhysBulletMuzzleVelocityMult = 0.87
ATT.AimDownSightsTimeAdd = 0.02
ATT.SprintToFireTimeAdd = 0.02

ATT.CustomPros = {
[ARC9:GetPhrase("uplp_stat_suppressed")] = " ",
[ARC9:GetPhrase("uplp_stat_tracerless")] = " ",
}

ATT.CustomizePosHook = function(wep, vec) return vec + Vector(3, 4, 0) end
ATT.CustomizeRotateAnchorHook = function(wep, vec) return vec + Vector(3, 0, 0) end

ARC9.LoadAttachment(ATT, "uplp_signalis_smg2_supp_LV")

---------- uplp_signalis_smg2_supp_HV

ATT = {}

ATT.PrintName = "Type-84 Suppressor (High Velocity)"
ATT.CompactName = "Suppressor (HV)"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "type84/supp_hv.png", "mips smooth")
ATT.Category = "uplp_signalis_smg2_muzzle"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.Model = "models/weapons/arc9/uplp/signalis/muzzle_drache_supp.mdl"
ATT.MuzzleDevice = true
ATT.ModelAngleOffset = Angle(0, 0, 180)

ATT.Silencer = true
ATT.MuzzleParticleOverride = "muzzleflash_suppressed"
ATT.MuzzleParticleOverride_Priority = 10
ATT.MuzzleDevice = true

ATT.ShootVolumeMult = 0.75

ATT.BarrelLengthAdd = 3
ATT.SpreadMult = 0.9
ATT.AimDownSightsTimeAdd = 0.02
ATT.SprintToFireTimeAdd = 0.02

ATT.CustomPros = {
[ARC9:GetPhrase("uplp_stat_suppressed")] = " ",
}

ATT.CustomizePosHook = function(wep, vec) return vec + Vector(3, 4, 0) end
ATT.CustomizeRotateAnchorHook = function(wep, vec) return vec + Vector(3, 0, 0) end

ARC9.LoadAttachment(ATT, "uplp_signalis_smg2_supp_HV")

---------- uplp_signalis_smg2_foregrip

ATT = {}

ATT.PrintName = "Type-84 Foregrip"
ATT.CompactName = "Foregrip"
ATT.Description = ATT.PrintName
ATT.SortOrder = 0

ATT.Icon = Material(iconfolder .. "type84/grip.png", "mips smooth")

ATT.Category = "uplp_signalis_smg2_grip"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.Model = "models/weapons/arc9/uplp/mp5_lhik_kurzgrip.mdl"
ATT.ModelOffset = Vector(-18.2, -2.2, 3.0)
ATT.LHIK = true
ATT.LHIK_Priority = 5

ATT.SpeedAddShooting = 0.1
ATT.SwayAddSights = -0.3

ARC9.LoadAttachment(ATT, "uplp_signalis_smg2_foregrip")

---------- uplp_signalis_smg2_grip_raw

ATT = {}

ATT.PrintName = "Type-84 Handguard"
ATT.CompactName = "Handguard"
ATT.Description = ATT.PrintName
ATT.SortOrder = -1

ATT.Icon = Material(iconfolder .. "type84/gripless.png", "mips smooth")

ATT.Category = "uplp_signalis_smg2_grip"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.Model = "models/weapons/arc9/uplp/ak_lhik_short.mdl"
ATT.ModelOffset = Vector(-19.3, -2.2, 2.5)
ATT.ModelAngleOffset = Angle(10, 0, 0)
ATT.LHIK = true
ATT.LHIK_Priority = 5

ATT.SpeedAdd = 0.04
ATT.SpeedAddSights = 0.1
ATT.SpeedAddShooting = -0.1
ATT.SwayAddSights = 0.2
ATT.RecoilAdd = 0.2
ATT.AimDownSightsTimeAdd = -0.1 - 0.03
ATT.SprintToFireTimeAdd = -0.1 - 0.05

ARC9.LoadAttachment(ATT, "uplp_signalis_smg2_grip_raw")

-------------------- STOCKS
---------- uplp_signalis_smg2_stock_extended

ATT = {}

ATT.PrintName = "Extended Stock"
ATT.CompactName = "Extended"
ATT.Description = ATT.PrintName
	
ATT.Icon = Material(iconfolder .. "type84/stock_collapsible.png", "mips smooth")

ATT.Category = "uplp_signalis_smg2_stock"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivateElements = {"uplp_signalis_smg2_stock_extended"}

--nonsens
ATT.HoldTypeSprint = "passive"
ATT.SprintPos = Vector(-1, 2, -1.2)
ATT.SprintAng = Angle(8, -16, -15)
ATT.OneHandedSprint = false

-- Positives
ATT.RecoilAutoControlMult = 1.2
ATT.VisualRecoilMultHipFire = 0.5

-- Buffer Tube stats
ATT.RecoilAdd = -0.2
ATT.SwayAddSights = -1
ATT.AimDownSightsTimeAdd = 0.1 - 0.03
ATT.SprintToFireTimeAdd = 0.1 - 0.05
ATT.SpeedMultSights = 0.85 + 0.1
ATT.SpeedAdd = -0.05 + 0.03
ATT.SpreadAddHipFire = nil

ARC9.LoadAttachment(ATT, "uplp_signalis_smg2_stock_extended")

-------------------- TACTICAL
---------- uplp_signalis_smg2_laser


ATT = {}

ATT.PrintName = "Type-84 Integral Foregrip Laser"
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
        SpreadAddHipFire = -0.02,
        RecoilPerShotMult = 0.5,

    },
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_off"),
    }
}

ATT.CustomPros = {
[ARC9:GetPhrase("uplp_togglestat_on") .. " - " .. ARC9:GetPhrase("autostat.spread") .. " " .. ARC9:GetPhrase("autostat.secondary.hipfire")] = "-0.02",
[ARC9:GetPhrase("uplp_togglestat_on") .. " - " .. ARC9:GetPhrase("autostat.recoilpershot")] = "-50%",
}

ATT.SprintToFireTimeMult = 1.025

ATT.Category = {"uplp_signalis_smg2_tac"}
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ModelOffset = Vector(-1.05, 0, -0.285)

ARC9.LoadAttachment(ATT, "uplp_signalis_smg2_laser")

---------- uplp_signalis_smg2_mag_15

ATT = {}

ATT.PrintName = "15-Round 8x22mm Magazine"
ATT.CompactName = "15-R Mag."
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "type84/15rd.png", "mips smooth")

ATT.Category = "uplp_signalis_smg2_mag"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivateElements = {"uplp_signalis_smg2_mag_15"}

ATT.DropMagazineModel = "models/weapons/arc9/uplp/signalis/smg2_mag15.mdl"

ATT.Hook_TranslateAnimation = function(wep, anim)
    if anim == "reload_empty" then
        return anim .. "_catch"
    end
end

ATT.ClipSizeOverride = 15

ATT.AimDownSightsTimeAdd = -0.03
ATT.SprintToFireTimeAdd = -0.02
ATT.SwayMultSights = 0.9
ATT.SpeedMultSights = 1.1
ATT.ReloadTimeMult = 0.925

ARC9.LoadAttachment(ATT, "uplp_signalis_smg2_mag_15")