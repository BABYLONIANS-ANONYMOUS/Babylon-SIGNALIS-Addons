local ATT = {}

local iconfolder = "entities/uplp_attachements/"

-- pistol optics on pistols
local stats_pistol = {
    SpeedAddSights = -0.1,
    AimDownSightsTimeAdd = 0.02,
}

-- pistol optics on full rails
local sway_small = nil --0.25
local stats_small = {
    -- SwayAddSights = 0.25,
    SpeedAddSights = -0.15,
    --AimDownSightsTimeAdd = 0.01,

    --CustomCons = { [ARC9:GetPhrase("uplp_stat_scopedsway")] = sway_small },
}

-- mid range but not magnified
local sway_cqc = nil --0.2
local stats_cqc = {
    -- SwayAddSights = 0.2,
    SpeedAddSights = -0.1,
    AimDownSightsTimeAdd = 0.02,

    --CustomCons = { [ARC9:GetPhrase("uplp_stat_scopedsway")] = sway_cqc },
}

-- magnifiers
local sway_mag = 1.5
local stats_mag = {
    -- SwayAddSights = 0.75,
    SpeedAddSights = -0.15,
    AimDownSightsTimeAdd = 0.03,

    CustomCons = { [ARC9:GetPhrase("uplp_stat_scopedsway")] = sway_mag },
}

-- mid range magnified
local sway_mid = 2
local stats_mid = {
    -- SwayAddSights = 1,
    SpeedAddSights = -0.2,
    AimDownSightsTimeAdd = 0.05,

    CustomCons = { [ARC9:GetPhrase("uplp_stat_scopedsway")] = sway_mid },
}

-- hunter/kraken
local sway_midbig = 2.5
local stats_midbig = {
    -- SwayAddSights = 1,
    SpeedAddSights = -0.27,
    AimDownSightsTimeAdd = 0.06,

    CustomCons = { [ARC9:GetPhrase("uplp_stat_scopedsway")] = sway_midbig },
}

-- sniper scopes
local sway_big = 3
local stats_big = {
    -- SwayAddSights = 2,
    SpeedAddSights = -0.3,
    AimDownSightsTimeAdd = 0.08,

    CustomCons = { [ARC9:GetPhrase("uplp_stat_scopedsway")] = sway_big },
}

-- for very big sniper scopes
local sway_bigger = 4
local stats_bigger = {
    -- SwayAddSights = 2.5,
    SpeedAddSights = -0.4,
    AimDownSightsTimeAdd = 0.1,

    CustomCons = { [ARC9:GetPhrase("uplp_stat_scopedsway")] = sway_bigger },
}

---------- uplp_signalis_1_25xscope


ATT = {}

ATT.PrintName = "1.25x Scope"
ATT.CompactName = "Short Scope"
ATT.Description = ATT.PrintName

ATT.ActivateElements = {"uplp_optic_used"}
ATT.ExcludeElements = {"uplp_shortopticonly"}

ATT.Folder = "1-2x"

ATT.Icon = Material(iconfolder .. "signalis_1_25x.png", "mips smooth")

ATT.Model = "models/weapons/arc9/uplp/signalis/optic_vendetta.mdl"
ATT.FoldSights = true

ATT.Sights = {
    {
        Pos = Vector(0, 7, -1.448),
        Ang = Angle(0, -0, 0),
        Magnification = 1.25,
        ViewModelFOV = 50,
        --RTScopeFOV = 57 / 4,
        RTScopeMagnification = 1.75,

        SwayAddSights = sway_mid,
    },
}

ATT.ActivePosHook = function(swep, pos)
    return pos - Vector(0, 0, 0.5)
end

ATT.RTScope = true
ATT.RTScopeSubmatIndex = 2
ATT.RTScopeFOV = 57 / 4
ATT.RTScopeMagnification = 1.25
ATT.RTScopeReticle = Material("vgui/signalis_reticles/circle.png")
ATT.RTScopeReticleScale = 1.5
ATT.RTScopeColorable = true
ATT.RTScopeShadowIntensity = 1
ATT.RTScopeBlackBox = true
ATT.RTScopeBlackBoxShadow = true

ATT.ScopeScreenRatio = 527/1080

ATT.Category = {"uplp_signalis_optic_small", "uplp_signalis_optic_mid"}
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

table.Merge(ATT, stats_mag)

ARC9.LoadAttachment(ATT, "uplp_signalis_1_25xscope")

---------- uplp_signalis_2_5xscope


ATT = {}

ATT.PrintName = "2.5x Scope"
ATT.CompactName = "Pistol Scope"
ATT.Description = ATT.PrintName
ATT.ModelBodygroups = "0"

ATT.ActivateElements = {"uplp_optic_used"}
ATT.ExcludeElements = {"uplp_shortopticonly"}

ATT.Folder = "1-2x"

ATT.Icon = Material(iconfolder .. "signalis_2_5x.png", "mips smooth")

ATT.Model = "models/weapons/arc9/uplp/signalis/optic_manurhin.mdl"
ATT.FoldSights = true

ATT.Sights = {
    {
        Pos = Vector(0, 7, -1.448),
        Ang = Angle(0, -0, 0),
        --Magnification = 2.5,
        ViewModelFOV = 50,
        --RTScopeFOV = 57 / 4,
        RTScopeMagnification = 2.5,

        SwayAddSights = sway_mid,
    },
}

ATT.ActivePosHook = function(swep, pos)
    return pos - Vector(0, 0, 0.5)
end

ATT.RTScope = true
ATT.RTScopeSubmatIndex = 2
ATT.RTScopeFOV = 57 / 4
ATT.RTScopeMagnification = 2.5
ATT.RTScopeReticle = Material("vgui/signalis_reticles/revolversniper.png")
ATT.RTScopeReticleScale = 1.6
ATT.RTScopeColorable = true
ATT.RTScopeShadowIntensity = 1
ATT.RTScopeBlackBox = true
ATT.RTScopeBlackBoxShadow = true

ATT.ScopeScreenRatio = 527/1080

ATT.Category = {"uplp_signalis_optic_small", "uplp_signalis_optic_mid"}
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

table.Merge(ATT, stats_mid)

ARC9.LoadAttachment(ATT, "uplp_signalis_2_5xscope")

---------- uplp_signalis_comp


ATT = {}

ATT.PrintName = "Spec-Ops Reflex Sight" -- CompM4 Sight
ATT.CompactName = "Spec-Ops"
ATT.Description = ATT.PrintName

ATT.Folder = "1-2x"

ATT.ActivateElements = {"uplp_optic_used"}
ATT.ExcludeElements = {"uplp_shortopticonly"}

ATT.Icon = Material(iconfolder .. "signalis_comp.png", "mips smooth")

ATT.Model = "models/weapons/arc9/uplp/signalis/optic_compm2.mdl"
ATT.ModelBodygroups = "0"
ATT.FoldSights = true

ATT.Sights = {
    {
        Pos = Vector(0, 13, -1.15),
        Ang = Angle(0, -0, 0),
        Magnification = 1.25,
        ViewModelFOV = 30,

        SwayAddSights = sway_cqc,
    }
}

ATT.ActivePosHook = function(swep, pos)
    return pos - Vector(0, 0, 0.3)
end

ATT.HoloSight = true
ATT.HoloSightReticle = Material("vgui/uplp_reticles/dot2.png", "mips smooth")
ATT.HoloSightReticle:SetInt("$flags", bit.bor(ATT.HoloSightReticle:GetInt("$flags"), 128)) -- additive
ATT.HoloSightSize = 150
ATT.HoloSightColorable = false
ATT.HoloSightDepthAdjustment = -0.003

ATT.Category = {"uplp_signalis_optic_small", "uplp_signalis_optic_mid"}
ATT.MenuCategory = "ARC9 - Poly Arms Attachments"

table.Merge(ATT, stats_cqc)

ARC9.LoadAttachment(ATT, "uplp_signalis_comp")

---------- uplp_signalis_comp_bl


ATT = {}

ATT.PrintName = "Spec-Ops Reflex Sight (Black)" -- CompM4 Sight
ATT.CompactName = "Spec-Ops (BL)"
ATT.Description = ATT.PrintName

ATT.Folder = "1-2x"

ATT.ActivateElements = {"uplp_optic_used"}
ATT.ExcludeElements = {"uplp_shortopticonly"}

ATT.Icon = Material(iconfolder .. "signalis_compbl.png", "mips smooth")

ATT.Model = "models/weapons/arc9/uplp/signalis/optic_compm2.mdl"
ATT.ModelBodygroups = "1"
ATT.FoldSights = true

ATT.Sights = {
    {
        Pos = Vector(0, 13, -1.15),
        Ang = Angle(0, -0, 0),
        Magnification = 1.25,
        ViewModelFOV = 30,

        SwayAddSights = sway_cqc,
    }
}

ATT.ActivePosHook = function(swep, pos)
    return pos - Vector(0, 0, 0.3)
end

ATT.HoloSight = true
ATT.HoloSightReticle = Material("vgui/uplp_reticles/dot2.png", "mips smooth")
ATT.HoloSightReticle:SetInt("$flags", bit.bor(ATT.HoloSightReticle:GetInt("$flags"), 128)) -- additive
ATT.HoloSightSize = 150
ATT.HoloSightColorable = false
ATT.HoloSightDepthAdjustment = -0.003

ATT.Category = {"uplp_signalis_optic_small", "uplp_signalis_optic_mid"}
ATT.MenuCategory = "ARC9 - Poly Arms Attachments"

table.Merge(ATT, stats_cqc)

ARC9.LoadAttachment(ATT, "uplp_signalis_comp_bl")