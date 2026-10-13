local ATT = {}

local iconfolder = "entities/uplp_attachements/spas/"

-------------------- BARRELS
---------- uplp_spas_short

ATT = {}

ATT.PrintName = "460mm LAW Barrel + 6-Round Magazine"
ATT.CompactName = "Short Variant"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "short.png", "mips smooth")
ATT.Category = "uplp_spas_barrel"
ATT.MenuCategory = "ARC9 - Poly Arms Attachments"

-- Positives
ATT.AimDownSightsTimeAdd = -0.03
ATT.SprintToFireTimeAdd = -0.03
ATT.SpeedAdd = 0.02
ATT.RPMAdd = 20
ATT.ReloadTimeMult = 0.92

-- Negatives
ATT.SpreadAdd = 0.005
ATT.ClipSizeOverride = 6
ATT.RangeMaxAdd = -10 / ARC9.HUToM
ATT.PhysBulletMuzzleVelocityMult = 0.9

ATT.CustomizePosHook = function(wep, vec) return vec + Vector(-2, -3, 0) end
ATT.CustomizeRotateAnchorHook = function(wep, vec) return vec + Vector(-2, 0, 0) end

ARC9.LoadAttachment(ATT, "uplp_spas_short")

-------------------- STOCKS
---------- uplp_spas_stock_fixed

ATT = {}

ATT.PrintName = "Fixed Stock"
ATT.CompactName = "Fixed"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "fix.png", "mips smooth")

ATT.Category = "uplp_spas_stock"
ATT.MenuCategory = "ARC9 - Poly Arms Attachments"

ATT.ActivateElements = {"uplp_spas_stock_fixed"}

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

ATT.CustomizePosHook = function(wep, vec) return vec + Vector(-5, 3, 0) end
ATT.CustomizeRotateAnchorHook = function(wep, vec) return vec + Vector(-5, 0, 0) end

ARC9.LoadAttachment(ATT, "uplp_spas_stock_fixed")

---------- uplp_spas_stock_folding

ATT = {}

ATT.PrintName = "Folding Stock"
ATT.CompactName = "Folding"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "fold.png", "mips smooth")

ATT.Category = "uplp_spas_stock"
ATT.MenuCategory = "ARC9 - Poly Arms Attachments"

ATT.CustomPros = {
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. ARC9:GetPhrase("autostat.recoilautocontrol")] = "+40%",
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. ARC9:GetPhrase("autostat.recoil")] = "-0.8",
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. string.format( ARC9:GetPhrase("autostat.secondary.hipfire"), ARC9:GetPhrase("autostat.visualrecoil") )] = "-65%",
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. string.format( ARC9:GetPhrase("autostat.secondary.sights"), ARC9:GetPhrase("autostat.sway") )] = "-1",
    [ARC9:GetPhrase("uplp_togglestat_folded") .. " - " .. string.format( ARC9:GetPhrase("autostat.secondary.sights"), ARC9:GetPhrase("autostat.sway") )] = "-0.5",
}

ATT.CustomCons = {
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. ARC9:GetPhrase("autostat.aimdownsightstime")] = "+0.1s",
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. ARC9:GetPhrase("autostat.sprinttofiretime")] = "+0.08s",
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. ARC9:GetPhrase("autostat.speed")] = "-5%",
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. string.format( ARC9:GetPhrase("autostat.secondary.sights"), ARC9:GetPhrase("autostat.speed") )] = "×85%",
    [ARC9:GetPhrase("uplp_togglestat_folded") .. " - " .. ARC9:GetPhrase("autostat.sprinttofiretime")] = "+0.05s",
}

ATT.ToggleStats = {
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_extended"),
        ActivateElements = {"uplp_spas_stock_folding_e"},

        -- Positives
        RecoilAutoControlMult = 1.4,
        VisualRecoilMultHipFire = 0.35,

        -- Buffer Tube stats
        RecoilAdd = -0.8,
        SwayAddSights = -1,
        AimDownSightsTimeAdd = 0.1,
        SprintToFireTimeAdd = 0.1 - 0.02,
        SpeedMultSights = 0.85,
        SpeedAdd = -0.05,
		
		CustomizePosHook = function(wep, vec) return vec + Vector(-6, 4, 0) end,
		CustomizeRotateAnchorHook = function(wep, vec) return vec + Vector(-6, 0, 0) end,

    },
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_folded"),
        ActivateElements = {"uplp_spas_stock_folding_f", "uplp_no_optics"},

        SwayAddSights = -0.5,
        SprintToFireTimeAdd = 0.05,
		CantPeek = true,
    },
}

-- Positives

-- Negatives

ARC9.LoadAttachment(ATT, "uplp_spas_stock_folding")

---------- uplp_spas_stock_folding_hook

ATT = {}

ATT.PrintName = "Folding Stock with Hook"
ATT.CompactName = "Folding (H)"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "hook.png", "mips smooth")

ATT.Category = "uplp_spas_stock"
ATT.MenuCategory = "ARC9 - Poly Arms Attachments"

ATT.CustomPros = {
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. ARC9:GetPhrase("autostat.recoilautocontrol")] = "+40%",
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. ARC9:GetPhrase("autostat.recoil")] = "-0.8",
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. string.format( ARC9:GetPhrase("autostat.secondary.hipfire"), ARC9:GetPhrase("autostat.visualrecoil") )] = "-65%",
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. string.format( ARC9:GetPhrase("autostat.secondary.sights"), ARC9:GetPhrase("autostat.sway") )] = "-1",
    [ARC9:GetPhrase("uplp_togglestat_folded") .. " - " .. string.format( ARC9:GetPhrase("autostat.secondary.sights"), ARC9:GetPhrase("autostat.sway") )] = "-0.5",
}

ATT.CustomCons = {
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. ARC9:GetPhrase("autostat.aimdownsightstime")] = "+0.1s",
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. ARC9:GetPhrase("autostat.sprinttofiretime")] = "+0.08s",
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. ARC9:GetPhrase("autostat.speed")] = "-5%",
    [ARC9:GetPhrase("uplp_togglestat_extended") .. " - " .. string.format( ARC9:GetPhrase("autostat.secondary.sights"), ARC9:GetPhrase("autostat.speed") )] = "×85%",
    [ARC9:GetPhrase("uplp_togglestat_folded") .. " - " .. ARC9:GetPhrase("autostat.sprinttofiretime")] = "+0.05s",
}

ATT.ToggleStats = {
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_extended"),
        ActivateElements = {"uplp_spas_stock_folding_e", "uplp_spas_hook"},

        -- Positives
        RecoilAutoControlMult = 1.4,
        VisualRecoilMultHipFire = 0.35,

        -- Buffer Tube stats
        RecoilAdd = -0.8,
        SwayAddSights = -1,
        AimDownSightsTimeAdd = 0.1,
        SprintToFireTimeAdd = 0.1 - 0.02,
        SpeedMultSights = 0.85,
        SpeedAdd = -0.05,
		
		CustomizePosHook = function(wep, vec) return vec + Vector(-6, 4, 0) end,
		CustomizeRotateAnchorHook = function(wep, vec) return vec + Vector(-6, 0, 0) end,
    },
    {
        PrintName = ARC9:GetPhrase("uplp_togglestat_folded"),
        ActivateElements = {"uplp_spas_stock_folding_f", "uplp_spas_hookf", "uplp_no_optics"},

        SwayAddSights = -0.5,
        SprintToFireTimeAdd = 0.05,
		CantPeek = true,
    },
}

-- Positives

-- Negatives

ARC9.LoadAttachment(ATT, "uplp_spas_stock_folding_hook")

---------- uplp_spas_stock_tube

ATT = {}

ATT.PrintName = "buffr Stock"
ATT.CompactName = "buffa"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "tub.png", "mips smooth")

ATT.Category = "uplp_spas_stock"
ATT.MenuCategory = "ARC9 - Poly Arms Attachments"

ATT.ActivateElements = {"uplp_spas_stock_tube"}

ATT.Attachments = {
    {
        PrintName = ARC9:GetPhrase("uplp_category_stock"),
        Category = {"uplp_ar15_stock"},
        DefaultIcon = Material("entities/uplp_attachements/def/arstock.png", "mips smooth"),
        Pos = Vector(2.5, 0, -0.3),
        Scale = 1.04,
        Ang = Angle(-7, 0, 0),
    },
}

ATT.CustomizePosHook = function(wep, vec) return vec + Vector(-3, 2, 0) end
ATT.CustomizeRotateAnchorHook = function(wep, vec) return vec + Vector(-3, 0, 0) end

ARC9.LoadAttachment(ATT, "uplp_spas_stock_tube")

-------------------- 18.5x70mm SPAW-12 shells (SPAS-only; does not affect other uplp_sg_ammo shotguns)

local iconfoldersg = "entities/uplp_attachements/vepr/ammo/"

---------- uplp_spas_sig_blue (Birdshot → buckshot ammo)

ATT = {}

ATT.PrintName = "Birdshot Rounds"
ATT.CompactName = "Birdshot"
ATT.Description = ATT.PrintName
ATT.SortOrder = 1

ATT.Icon = Material(iconfoldersg .. "b.png", "mips smooth")
ATT.Category = "uplp_spas_sig_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms Attachments"

ATT.ShellModel = "models/weapons/arc9/uplp/shells/shell_blue.mdl"

ATT.ActivateElements = {"uplp_sg_shell_blue"}

ATT.Ammo = "185x70mmbuckshot"

-- Positives
ATT.NumMult = 1.5

-- Negatives
ATT.SpreadMult = 1.25

ARC9.LoadAttachment(ATT, "uplp_spas_sig_blue")

---------- uplp_spas_sig_red (Buckshot slot → flechette)

ATT = {}

ATT.PrintName = "00 Buckshot Rounds"
ATT.CompactName = "Buckshot"
ATT.Description = ATT.PrintName
ATT.SortOrder = 2

ATT.Icon = Material(iconfoldersg .. "r.png", "mips smooth")
ATT.Category = "uplp_spas_sig_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms Attachments"

ATT.ShellModel = "models/weapons/arc9/uplp/shells/shell_red.mdl"

ATT.ActivateElements = {"uplp_sg_shell_red"}

ATT.Ammo = "185x70mmflechette"

ARC9.LoadAttachment(ATT, "uplp_spas_sig_red")

---------- uplp_spas_sig_orange (Drachenatem / DB)

ATT = {}

ATT.PrintName = "Drachenatem"
ATT.CompactName = "Drachenatem"
ATT.Description = ATT.PrintName
ATT.SortOrder = 3

ATT.Icon = Material(iconfoldersg .. "o.png", "mips smooth")
ATT.Category = "uplp_spas_sig_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms Attachments"

ATT.ShellModel = "models/weapons/arc9/uplp/shells/shell_orange.mdl"

ATT.ActivateElements = {"uplp_sg_shell_orange"}

ATT.Ammo = "185x70mmdragonsbreath"

-- Positives
ATT.RecoilMult = 0.85

ATT.CustomPros = {
[ARC9:GetPhrase("uplp_stat_ignite_chance")] = "25%",
}

-- Negatives
ATT.RPMMult = 0.75
ATT.DamageMaxMult = 0.6
ATT.RangeMaxMult = 0.5
ATT.PhysBulletMuzzleVelocityMult = 0.5

ATT.ImpactDecal = "FadingScorch"

ATT.MuzzleParticleOverride = "muzzleflash_slug"
ATT.MuzzleParticleOverride_Priority = 1

local cov = 1

local badblood = {
    [-1] = true,
    [3] = true,
}

ATT.Hook_BulletImpact = function(wep,data)
    if CLIENT then return end
    local ent = data.tr.Entity

    local test1 = !(ent:IsNPC() or ent:IsPlayer() or ent:IsNextBot()) and true or false
    local test2 = (!ent:GetBloodColor() or badblood[ent:GetBloodColor()]) and true or false

    if IsValid(ent) and !test1 then
        if math.Rand(0, 1) <= 0.25 then
            if vFireInstalled then
                CreateVFire(ent, data.tr.HitPos, data.tr.HitNormal, data.dmg:GetDamage() * 0.02)
            else
                ent:Ignite(1.5, 0)
                data.dmg:SetDamageType(DMG_BURN)
            end
        end
    end

    if IsValid(ent) and (test1 or test2) then
        data.dmg:SetDamage(data.dmg:GetDamage() * cov)
        local eff = EffectData()
        eff:SetOrigin(data.tr.HitPos)
        util.Effect("cball_bounce", eff)
    end
end

ARC9.LoadAttachment(ATT, "uplp_spas_sig_orange")

---------- uplp_spas_sig_yellow (Explosive slug)

ATT = {}

ATT.PrintName = "Explosive Slug Rounds"
ATT.CompactName = "Exp. Slug"
ATT.Description = ATT.PrintName
ATT.SortOrder = 4

ATT.Icon = Material(iconfoldersg .. "y.png", "mips smooth")
ATT.Category = "uplp_spas_sig_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms Attachments"

ATT.ShellModel = "models/weapons/arc9/uplp/shells/shell_yellow.mdl"

ATT.ActivateElements = {"uplp_sg_shell_yellow"}

ATT.Ammo = "185x70mmexplosiveslug"

ATT.SpreadMult = 0.5

ATT.ExplosionRadiusOverride = 96
ATT.ExplosionDamageOverride = 45
ATT.ExplosionEffect = "HelicopterMegaBomb"
ATT.ImpactDecal = "FadingScorch"

ATT.Override_DamageType = DMG_BLAST + DMG_AIRBOAT
ATT.DamageType = DMG_BLAST + DMG_AIRBOAT

ATT.DamageMaxMult = 0.3
ATT.DamageMinMult = 0.4
ATT.RPMMult = 0.75
ATT.NumOverride = 1
ATT.PhysBulletGravityMult = 2
ATT.PhysBulletMuzzleVelocityMult = 0.6667

ATT.MuzzleParticleOverride = "muzzleflash_slug"
ATT.MuzzleParticleOverride_Priority = 1

ARC9.LoadAttachment(ATT, "uplp_spas_sig_yellow")

---------- uplp_spas_sig_green (Slug)

ATT = {}

ATT.PrintName = "Slug Rounds"
ATT.CompactName = "Slug"
ATT.Description = ATT.PrintName
ATT.SortOrder = 5

ATT.Icon = Material(iconfoldersg .. "g.png", "mips smooth")
ATT.Category = "uplp_spas_sig_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms Attachments"

ATT.ShellModel = "models/weapons/arc9/uplp/shells/shell_green.mdl"

ATT.ActivateElements = {"uplp_sg_shell_green"}

ATT.Ammo = "185x70mmslug"

ATT.SpreadMult = 0.1

ATT.HeadshotDamage = 2
ATT.RangeMin = 6
ATT.RangeMaxMult = 4
ATT.DispersionSpreadAddRecoil = -0.025

ATT.NumOverride = 1
ATT.DamageMaxMult = 0.8
ATT.DamageMinOverride = 25
ATT.RecoilDissipationRateMult = 0.75

ATT.SweetSpotOverride = false

ATT.MuzzleParticleOverride = "muzzleflash_slug"
ATT.MuzzleParticleOverride_Priority = 1

ARC9.LoadAttachment(ATT, "uplp_spas_sig_green")

---------- uplp_spas_sig_black (Slug x2 → hollowpoint)

ATT = {}

ATT.PrintName = "Double Slug Rounds"
ATT.CompactName = "Slug x2"
ATT.Description = ATT.PrintName
ATT.SortOrder = 6

ATT.Icon = Material(iconfoldersg .. "bl.png", "mips smooth")
ATT.Category = "uplp_spas_sig_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms Attachments"

ATT.ShellModel = "models/weapons/arc9/uplp/shells/shell_black.mdl"

ATT.ActivateElements = {"uplp_sg_shell_black"}

ATT.Ammo = "185x70mmhollowpointslug"

ATT.SpreadMult = 0.3

ATT.HeadshotDamage = 1.5
ATT.RangeMin = 4
ATT.RangeMaxMult = 2
ATT.DispersionSpreadAddRecoil = -0.01

ATT.NumOverride = 2
ATT.DamageMaxOverride = 100
ATT.DamageMinOverride = 16
ATT.RecoilDissipationRateMult = 0.9

ATT.SweetSpotOverride = false

ATT.MuzzleParticleOverride = "muzzleflash_slug"
ATT.MuzzleParticleOverride_Priority = 1

ARC9.LoadAttachment(ATT, "uplp_spas_sig_black")