local ATT = {}

local iconfolder = "entities/uplp_attachements/"
local pathUTC = ")uplp_urban_temp/common/"

-------------------------------------------
--- Shotgun Ammo

ATT = {}

ATT.PrintName = "18.5mm Flechettes"
ATT.CompactName = "Flechette"
ATT.Description = ATT.PrintName
ATT.SortOrder = -1

ATT.Icon = Material(iconfolder .. "ein12/signalis_12flec.png", "mips smooth")
ATT.InstallSound = "uplp_urban_temp/signalis_ui/ammo_shotgun.wav"
ATT.UninstallSound = "uplp_urban_temp/signalis_ui/beep.wav"
ATT.Category = "uplp_signalis_sg_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.Ammo = "185x70mmflechette"

-- Positives
--ATT.SpreadMult = 0.5
ATT.DamageMaxOverride = 200
ATT.DamageMinOverride = 25
ATT.HeadshotDamage = 1.25
ATT.RangeMaxMult = 1.25
ATT.SpreadMultSights = 0.8
ATT.PhysBulletMuzzleVelocityMult = 1.5
--ATT.DispersionSpreadAddRecoil = -0.01
--ATT.RecoilDissipationRateMult = 1.5
ATT.ArmorPiercing = 0.5
ATT.Penetration = 44
ATT.PenetrationDelta = 0.25
ATT.ImpactForce = 3

-- Negatives
ATT.NumOverride = 7

ATT.SweetSpotOverride = false

ATT.MuzzleParticleOverride = "muzzleflash_m3"
ATT.MuzzleParticleOverride_Priority = 1

ATT.ActivateElements = {"uplp_sg_shell_red"}

ARC9.LoadAttachment(ATT, "uplp_signalis_sg_shell_flech")

-------------------------------------------

ATT = {}

ATT.PrintName = "00 Buckshot Rounds"
ATT.CompactName = "Buckshot"
ATT.Description = ATT.PrintName
ATT.SortOrder = 0

ATT.Icon = Material(iconfolder .. "ein12/signalis_12buck.png", "mips smooth")
ATT.InstallSound = "uplp_urban_temp/signalis_ui/ammo_shotgun.wav"
ATT.UninstallSound = "uplp_urban_temp/signalis_ui/beep.wav"
ATT.Category = "uplp_signalis_sg_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.Ammo = "185x70mmbuckshot"

ATT.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_blue.mdl"

ATT.ActivateElements = {"uplp_sg_shell_blue"}
ATT.CustomPros = {
[ARC9:GetPhrase("uplp_signalis_stat_sweetspot")] = "225",
}

ARC9.LoadAttachment(ATT, "uplp_signalis_sg_shell_red")

-------------------------------------------

ATT = {}

ATT.PrintName = "18.5mm Slug"
ATT.CompactName = "Slug"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ein12/signalis_12slug.png", "mips smooth")
ATT.InstallSound = "uplp_urban_temp/signalis_ui/ammo_shotgun.wav"
ATT.UninstallSound = "uplp_urban_temp/signalis_ui/beep.wav"
ATT.Category = "uplp_signalis_sg_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.Ammo = "185x70mmslug"

ATT.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_green.mdl"

-- Positives
ATT.ImpactForce = 22
ATT.HeadshotDamage = 2
ATT.SpreadMult = 0.3
ATT.RangeMaxMult = 2
ATT.Penetration = 41
ATT.PenetrationDelta = 0.3
ATT.ArmorPiercing = 0.35
ATT.PhysBulletMuzzleVelocityMult = 1.35
ATT.RicochetChance = 0.7

-- Negatives
ATT.NumOverride = 1
ATT.DamageMaxMult = 1.2
--ATT.DamageMaxOverride = 100
--ATT.DamageMinOverride = 25
ATT.RecoilDissipationRateMult = 0.75

ATT.SweetSpotOverride = false 

ATT.MuzzleParticleOverride = "muzzleflash_slug"
ATT.MuzzleParticleOverride_Priority = 1

ATT.ActivateElements = {"uplp_sg_shell_green"}

ARC9.LoadAttachment(ATT, "uplp_signalis_sg_shell_green")

-------------------------------------------

ATT = {}

ATT.PrintName = "18.5mm Sabot Slug"
ATT.CompactName = "Sabot"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ein12/signalis_12apslug.png", "mips smooth")
ATT.InstallSound = "uplp_urban_temp/signalis_ui/ammo_shotgun.wav"
ATT.UninstallSound = "uplp_urban_temp/signalis_ui/beep.wav"
ATT.Category = "uplp_signalis_sg_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.Ammo = "185x70mmsabotslug"

ATT.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_black.mdl"

-- Positives
ATT.DamageType = DMG_BULLET + DMG_AIRBOAT
ATT.ImpactForce = 12
ATT.HeadshotDamage = 1.5
ATT.SpreadMult = 0.2
ATT.RangeMaxMult = 3
ATT.Penetration = 54
ATT.PenetrationDelta = 0.58
ATT.ArmorPiercing =    0.89
ATT.PhysBulletMuzzleVelocityMult = 2
ATT.RicochetChance = 1

-- Negatives
ATT.NumOverride = 1
ATT.DamageMaxMult = 1.12
ATT.DamageMinMult = 1.667
--ATT.DamageMaxOverride = 100
--ATT.DamageMinOverride = 25
ATT.RecoilDissipationRateMult = 0.65
ATT.RecoilMult = 1.55
ATT.VisualRecoilUpMult = 1.55

ATT.SweetSpotOverride = false 

ATT.MuzzleParticleOverride = "muzzleflash_slug"
ATT.MuzzleParticleOverride_Priority = 1

ATT.ActivateElements = {"uplp_sg_shell_black"}

ARC9.LoadAttachment(ATT, "uplp_signalis_sg_shell_black")

-------------------------------------------

ATT = {}

ATT.PrintName = "18.5mm Drachenatem"
ATT.CompactName = "Drachenatem"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ein12/signalis_12drache.png", "mips smooth")
ATT.InstallSound = "uplp_urban_temp/signalis_ui/ammo_shotgun.wav"
ATT.UninstallSound = "uplp_urban_temp/signalis_ui/beep.wav"
ATT.Category = "uplp_signalis_sg_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.Ammo = "185x70mmdragonsbreath"

ATT.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_orange.mdl"

ATT.AfterShotEffect = "arc9_aftershoteffect"
ATT.AfterShotParticle = "muzzle_sparks_drachenatem" -- Particle to spawn after shooting
ATT.AfterShotParticleDelay = -1 -- Delay before spawning the particle

-- Positives
ATT.RecoilMult = 0.85
ATT.SpreadAdd = -0.015

ATT.CustomPros = {
[ARC9:GetPhrase("uplp_stat_ignite_chance")] = "75%",
}

-- Negatives
ATT.Distance = 1200
ATT.RPMMult = 0.75
--ATT.DamageMaxMult = 0.667
--ATT.RangeMaxMult = 0.75
ATT.PhysBulletMuzzleVelocityMult = 0.5

ATT.ImpactDecal = "FadingScorch"
ATT.ImpactEffect = "cball_bounce"


ATT.MuzzleParticleOverride = "muzzleflash_slug"
ATT.MuzzleParticleOverride_Priority = 1

-- This is code from the CoD2019 pack - consider replacing at some point
local cov = 1 -- ??

local badblood = { -- it's actually the good type
    [-1] = true,
    [3] = true,
}

ATT.Hook_BulletImpact = function(wep,data)
    if CLIENT then return end
    local ent = data.tr.Entity

    local test1 = !(ent:IsNPC() or ent:IsPlayer() or ent:IsNextBot()) and true or false
    local test2 = (!ent:GetBloodColor() or badblood[ent:GetBloodColor()]) and true or false

    if IsValid(ent) and !test1 then
        if math.Rand(0, 1) <= 0.75 then
            if vFireInstalled then
                CreateVFire(ent, data.tr.HitPos, data.tr.HitNormal, data.dmg:GetDamage() * 0.02)
            else
                ent:Ignite(4, 0)
				data.dmg:SetDamageType(DMG_BURN)
            end
        end
    end

    if IsValid(ent) and (test1 or test2) then
        data.dmg:SetDamage(data.dmg:GetDamage() * cov)
        local eff = EffectData()
        eff:SetOrigin(data.tr.HitPos)
        util.Effect("cball_explode", eff)
    end
end

ATT.ActivateElements = {"uplp_sg_shell_orange"}

ARC9.LoadAttachment(ATT, "uplp_signalis_sg_shell_orange")

-------------------------------------------

ATT = {}

ATT.PrintName = "18.5mm Explosive Slug"
ATT.CompactName = "Exp. Slug"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ein12/signalis_12expl.png", "mips smooth")
ATT.InstallSound = "uplp_urban_temp/signalis_ui/ammo_shotgun.wav"
ATT.UninstallSound = "uplp_urban_temp/signalis_ui/beep.wav"
ATT.Category = "uplp_signalis_sg_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.Ammo = "185x70mmexplosiveslug"

ATT.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_yellow.mdl"

-- Positives
ATT.SpreadMult = 0.5

ATT.ExplosionRadiusOverride = 96
ATT.ExplosionDamageOverride = 60
ATT.ExplosionEffect = "explosion" -- placeholder
ATT.ImpactDecal = "FadingScorch"

ATT.Override_DamageType = DMG_BLAST + DMG_AIRBOAT
ATT.DamageType = DMG_BLAST + DMG_AIRBOAT

-- Negatives
ATT.DamageMaxMult = 0.4
ATT.DamageMinMult = 0.5
ATT.RPMMult = 0.75
ATT.NumOverride = 1
ATT.PhysBulletGravityMult = 2
ATT.PhysBulletMuzzleVelocityMult = 0.6667

ATT.MuzzleParticleOverride = "muzzleflash_slug"
ATT.MuzzleParticleOverride_Priority = 1

ATT.ActivateElements = {"uplp_sg_shell_yellow"}

ARC9.LoadAttachment(ATT, "uplp_signalis_sg_shell_yellow")

-------------------------------------------

--- Nitro Express Ammo

ATT = {}

ATT.PrintName = "16x80mm HEIAP Ammo"
ATT.CompactName = "AP Exp."
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "nitroexpress/nitro_heiap.png", "mips smooth")
ATT.Category = "uplp_signalis_nitro_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.Ammo = "16x80mmheiap"

-- Positives
ATT.ExplosionRadiusOverride = 120
ATT.ExplosionDamageOverride = 60
ATT.ExplosionEffect = "explosion" -- placeholder
ATT.ImpactDecal = "FadingScorch"
ATT.ImpactSound = "uplp_urban_temp/signalis_flaregun/he/flaregun_he_explode.wav"
ATT.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_nitroexp.mdl"
ATT.AdminOnly = true

ATT.PhysBulletGravityMult = 2
ATT.PhysBulletMuzzleVelocityMult = 1.15
ATT.RecoilMult = 1.15

ATT.Override_DamageType = DMG_BLAST + DMG_AIRBOAT
ATT.DamageType = DMG_BLAST + DMG_AIRBOAT

-- Negatives
ATT.DamageMaxMult = 0.4
ATT.DamageMinMult = 0.5

ATT.Hook_BulletImpact = function(wep,data)
    if CLIENT then return end
    local ent = data.tr.Entity

    local test1 = !(ent:IsNPC() or ent:IsPlayer() or ent:IsNextBot()) and true or false
--    local test2 = (!ent:GetBloodColor() or badblood[ent:GetBloodColor()]) and true or false

    if IsValid(ent) and !test1 then
            if vFireInstalled then
                CreateVFire(ent, data.tr.HitPos, data.tr.HitNormal, data.dmg:GetDamage() * 0.02)
            end
    end

	for _, e in pairs(ents.FindInSphere(data.tr.HitPos, 96)) do
	if (e:IsPlayer() || e:IsNPC() || e:IsNextBot() || (e:GetClass():find("prop_") && IsValid(e))) then
			data.dmg:SetDamageType(DMG_BURN)
			e:Ignite(3,12)
			end
    end

--    if IsValid(ent) and (test1 or test2) then
--        data.dmg:SetDamage(data.dmg:GetDamage() * cov)
--        local eff = EffectData()
--        eff:SetOrigin(data.tr.HitPos)
--        util.Effect("cball_bounce", eff)
--    end
end

ARC9.LoadAttachment(ATT, "uplp_signalis_nitro_explosive")

-------------------------------------------

ATT = {}

ATT.PrintName = "16x80mm APFSDS Ammo"
ATT.CompactName = "AP Dart"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "nitroexpress/nitro_dart.png", "mips smooth")
ATT.Category = "uplp_signalis_nitro_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.Ammo = "16x80mmapfsds"

-- Positives
ATT.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_nitrodart.mdl"

ATT.TracerSize = 0.5
ATT.RecoilMult = 0.9
ATT.VisualRecoilMult = 0.9
ATT.SpreadMult = 0.025
ATT.PhysBulletGravityMult = 0.5
ATT.PhysBulletDragMult = 0.5
ATT.PhysBulletMuzzleVelocityMult = 2.5
ATT.ImpactForceOverride = 4
ATT.PenetrationMult = 2
ATT.PenetrationDelta = 1

ATT.Override_DamageType = DMG_RADIATION + DMG_AIRBOAT
ATT.DamageType = DMG_RADIATION + DMG_AIRBOAT

ATT.BodyDamageMults = {
    [HITGROUP_HEAD] = 2,
    [HITGROUP_CHEST] = 0.9,
    [HITGROUP_STOMACH] = 0.9,
    [HITGROUP_LEFTARM] = 0.5,
    [HITGROUP_RIGHTARM] = 0.5,
    [HITGROUP_LEFTLEG] = 0.5,
    [HITGROUP_RIGHTLEG] = 0.5,
}

-- Negatives
ATT.DamageMaxMult = 0.3
ATT.DamageMinMult = 3
ATT.RangeMaxMult = 2

ARC9.LoadAttachment(ATT, "uplp_signalis_nitro_dart")

-------------------------------------------

ATT = {}

ATT.PrintName = "16mm Slug"
ATT.CompactName = "Slug"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "nitroexpress/slug.png", "mips smooth")
ATT.InstallSound = "uplp_urban_temp/signalis_ui/ammo_shotgun.wav"
ATT.UninstallSound = "uplp_urban_temp/signalis_ui/beep.wav"
ATT.Category = "uplp_signalis_nitro_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ShellVelocity = 0.6
ATT.ShellSmokeParticle = "shellsmoke_rifle"

ATT.ShootSound = {
    "uplp_urban_temp/signalis_nitro/nitro-1.wav",
    "uplp_urban_temp/signalis_nitro/nitro-2.wav",
    "uplp_urban_temp/signalis_nitro/nitro-3.wav",
    "uplp_urban_temp/signalis_nitro/nitro-4.wav"
}

ATT.ShootSoundIndoor = {
    "uplp_urban_temp/signalis_nitro/indoor/nitro-1.wav",
    "uplp_urban_temp/signalis_nitro/indoor/nitro-2.wav",
    "uplp_urban_temp/signalis_nitro/indoor/nitro-3.wav",
    "uplp_urban_temp/signalis_nitro/indoor/nitro-4.wav",
}

ATT.ShellSounds = {
    "uplp_urban_temp/signalis_shells/spas12_casing.wav",
	"uplp_urban_temp/signalis_shells/spas12_casing.wav",
	"uplp_urban_temp/signalis_shells/spas12_casing.wav",
	"uplp_urban_temp/signalis_shells/spas12_casing.wav",
	"uplp_urban_temp/signalis_shells/spas12_casing.wav",
	"uplp_urban_temp/signalis_shells/spas12_casing.wav",
}

ATT.DistantShootSound = {
    pathUTC .. "12gatails/fire-dist-12ga-pasg-ext-01.wav",
    pathUTC .. "12gatails/fire-dist-12ga-pasg-ext-02.wav",
    pathUTC .. "12gatails/fire-dist-12ga-pasg-ext-03.wav",
}

ATT.DistantShootSoundIndoor = {
    pathUTC .. "12gatails/fire-dist-12ga-pasg-int-01.wav",
    pathUTC .. "12gatails/fire-dist-12ga-pasg-int-02.wav",
    pathUTC .. "12gatails/fire-dist-12ga-pasg-int-03.wav",
}

ATT.ShootSoundSilenced = {
    ")uplp_urban_temp/870/fire-sup-01.wav",
    ")uplp_urban_temp/870/fire-sup-02.wav",
    ")uplp_urban_temp/870/fire-sup-03.wav",
}

ATT.LayerSoundIndoor = ATT.DistantShootSoundIndoor

ATT.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_black.mdl"
ATT.Ammo = "16x80mmslug"

ATT.ReloadTimeMult = 0.85

ATT.Override_DamageType = DMG_BULLET
ATT.DamageType = DMG_BULLET

-- Positives
ATT.SweetSpotOverride = false
ATT.ImpactForceOverride = 12
ATT.SpreadOverride = 0.011
ATT.RangeMaxOverride = 90 / ARC9.HUToM
ATT.PenetrationOverride = 54
ATT.PenetrationDeltaOverride = 0.78
ATT.ArmorPiercingOverride =    0.89
ATT.PhysBulletMuzzleVelocityOverride = 730 / ARC9.HUToM
ATT.RicochetChance = 1
ATT.RecoilDissipationRateMult = 5
ATT.RecoilKick = 1
ATT.RecoilAutoControlAdd = 2
ATT.VisualRecoilDampingConst = 126
ATT.PushBackForce = 0
ATT.VisualRecoilPositionBump = 0.3
ATT.BodyDamageMults = {
    [HITGROUP_HEAD] = 1.75,
    [HITGROUP_CHEST] = 0.9,
    [HITGROUP_STOMACH] = 0.9,
    [HITGROUP_LEFTARM] = 0.5,
    [HITGROUP_RIGHTARM] = 0.5,
    [HITGROUP_LEFTLEG] = 0.5,
    [HITGROUP_RIGHTLEG] = 0.5,
}

-- Negatives
ATT.DamageMaxOverride = 69
ATT.DamageMinOverride = 24
--ATT.DamageMaxOverride = 100
--ATT.DamageMinOverride = 25
ATT.RecoilMult = 0.5
ATT.VisualRecoilUpMult = 0.25

ATT.Hook_TranslateAnimation = function(wep, anim)
    if anim == "fire" then return anim .. "_shot" end
	if anim == "fire_iron" then return anim .. "_shot" end
	if anim == "fire_empty" then return anim .. "_shot" end
	if anim == "fire_iron_empty" then return anim .. "_shot" end
end

ATT.MuzzleParticleOverride = "muzzleflash_slug"
ATT.MuzzleParticleOverride_Priority = 10

ARC9.LoadAttachment(ATT, "uplp_signalis_nitro_shotshell")

-------------------------------------------

--- KS-23 Ammo

ATT = {}

ATT.PrintName = "Schrapnell-10"
ATT.CompactName = "Schrap-10"
ATT.Description = ATT.PrintName
ATT.SortOrder = 0

ATT.Icon = Material(iconfolder .. "ks23/rnd_buck.png", "mips smooth")
ATT.Category = "uplp_signalis_ks23_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.Ammo = "185x70mmbuckshot"

ATT.ShellModel = "models/weapons/arc9/uplp/signalis/shells/4ga_buck.mdl"

ATT.ActivateElements = {"uplp_sg_shell_shrap10"}

ARC9.LoadAttachment(ATT, "uplp_signalis_ks23_shell_buckshot")

-------------------------------------------

ATT = {}

ATT.PrintName = "Schrapnell-25"
ATT.CompactName = "Schrap-25"
ATT.Description = ATT.PrintName
ATT.SortOrder = 0

ATT.Icon = Material(iconfolder .. "ks23/rnd_buck25.png", "mips smooth")
ATT.Category = "uplp_signalis_ks23_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.Ammo = "185x70mmbuckshot"

ATT.ShellModel = "models/weapons/arc9/uplp/signalis/shells/4ga_25buck.mdl"
ATT.ShellSounds = {
    "uplp_urban_temp/signalis_shells/nitro_casing.wav",
	"uplp_urban_temp/signalis_shells/nitro_casing.wav",
	"uplp_urban_temp/signalis_shells/nitro_casing.wav",
	"uplp_urban_temp/signalis_shells/nitro_casing.wav",
	"uplp_urban_temp/signalis_shells/nitro_casing.wav",
	"uplp_urban_temp/signalis_shells/nitro_casing.wav",
}

ATT.ActivateElements = {"uplp_sg_shell_shrap25"}
ATT.DamageMaxMult = 0.8
ATT.DamageMinMult = 0.9
ATT.RangeMinMult = 2
ATT.RangeMaxMult = 2
ATT.PenetrationAdd = -3
ATT.RecoilMult = 1.1
ATT.VisualRecoilMult = 1.1
ATT.SpreadMult = 0.8
ATT.NumOverride = 8

ARC9.LoadAttachment(ATT, "uplp_signalis_ks23_shell_buckshot25")

-------------------------------------------

ATT = {}

ATT.PrintName = "Barrikade"
ATT.CompactName = "Slug"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ks23/rnd_slug.png", "mips smooth")
ATT.Category = "uplp_signalis_ks23_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.Ammo = "185x70mmslug"

ATT.ShellModel = "models/weapons/arc9/uplp/signalis/shells/4ga_slug.mdl"

-- Positives
ATT.SpreadMult = 0.035
ATT.DamageMinOverride = 40
ATT.RangeMinMult = 2
ATT.RangeMaxMult = 4
ATT.DispersionSpreadAddRecoil = -0.025
ATT.Penetration = 49
ATT.ImpactForce = 16
ATT.ArmorPiercing = 0.5

ATT.DamageType = DMG_BULLET + DMG_AIRBOAT

ATT.BodyDamageMults = {
    [HITGROUP_HEAD] = 2,
    [HITGROUP_CHEST] = 1.25,
    [HITGROUP_STOMACH] = 1,
    [HITGROUP_LEFTARM] = 0.75,
    [HITGROUP_RIGHTARM] = 0.75,
    [HITGROUP_LEFTLEG] = 0.75,
    [HITGROUP_RIGHTLEG] = 0.75,
}

-- Negatives
ATT.NumOverride = 1
ATT.DamageMaxOverride = 120
ATT.RecoilDissipationRateMult = 0.75

ATT.SweetSpotOverride = false

ATT.ActivateElements = {"uplp_sg_shell_barrik"}

ARC9.LoadAttachment(ATT, "uplp_signalis_ks23_shell_slug")

-------------------------------------------

ATT = {}

ATT.PrintName = "Hollowpoint Slug"
ATT.CompactName = "Hollowpoint"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ks23/rnd_hp.png", "mips smooth")
ATT.Category = "uplp_signalis_ks23_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.Ammo = "185x70mmhollowpointslug"

ATT.ShellModel = "models/weapons/arc9/uplp/signalis/shells/4ga_hp.mdl"
ATT.ShellSounds = {
    "uplp_urban_temp/signalis_shells/nitro_casing.wav",
	"uplp_urban_temp/signalis_shells/nitro_casing.wav",
	"uplp_urban_temp/signalis_shells/nitro_casing.wav",
	"uplp_urban_temp/signalis_shells/nitro_casing.wav",
	"uplp_urban_temp/signalis_shells/nitro_casing.wav",
	"uplp_urban_temp/signalis_shells/nitro_casing.wav",
}

ATT.ActivateElements = {"uplp_sg_shell_hp"}

ATT.RicochetChance = 0
ATT.Distance = 2969
ATT.SpreadMult = 0.05
ATT.DamageMinMult = 0.2
ATT.DamageMaxMult = 2
ATT.RangeMinMult = 0.5
ATT.RangeMaxMult = 1.3
ATT.Penetration = 1
ATT.ImpactForce = 24
ATT.ArmorPiercing = 0
ATT.PenetrationDelta = 0

ATT.BodyDamageMults = {
    [HITGROUP_HEAD] = 3,
    [HITGROUP_CHEST] = 2.25,
    [HITGROUP_STOMACH] = 1,
    [HITGROUP_LEFTARM] = 0.45,
    [HITGROUP_RIGHTARM] = 0.45,
    [HITGROUP_LEFTLEG] = 0.25,
    [HITGROUP_RIGHTLEG] = 0.25,
}

ATT.PhysBulletMuzzleVelocityMult = 1.2
ATT.ImpactDecal = "Impact.Sand"

-- Negatives
ATT.NumOverride = 1
ATT.RecoilDissipationRateMult = 0.75

--ATT.SweetSpotOverride = false

ATT.MuzzleParticleOverride = "muzzleflash_nitroexpress"
ATT.MuzzleParticleOverride_Priority = 1


ARC9.LoadAttachment(ATT, "uplp_signalis_ks23_shell_hp")

-------------------------------------------

ATT = {}

ATT.PrintName = "Drachenatem"
ATT.CompactName = "Slug DB"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "ks23/rnd_drache.png", "mips smooth")
ATT.Category = "uplp_signalis_ks23_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"
ATT.Ammo = "185x70mmdragonsbreath"

ATT.ShellModel = "models/weapons/arc9/uplp/signalis/shells/4ga_drache.mdl"
local pathKS23 = "uplp_urban_temp/signalis_ks23/"

-- Positives
ATT.CustomPros = {
[ARC9:GetPhrase("uplp_stat_ignite_chance")] = "75%",
}

ATT.SpreadMult = 0.035
ATT.DamageMaxMult = 0.667
ATT.RangeMinMult = 2
ATT.RangeMaxMult = 4
ATT.DispersionSpreadAddRecoil = -0.025
ATT.Penetration = 4
ATT.ImpactForce = 12

ATT.BodyDamageMults = {
    [HITGROUP_HEAD] = 1.8,
    [HITGROUP_CHEST] = 1,
    [HITGROUP_STOMACH] = 1,
    [HITGROUP_LEFTARM] = 0.75,
    [HITGROUP_RIGHTARM] = 0.75,
    [HITGROUP_LEFTLEG] = 0.75,
    [HITGROUP_RIGHTLEG] = 0.75,
}

-- Negatives
ATT.NumOverride = 1
ATT.DamageMaxMult = 0.4
ATT.RecoilDissipationRateMult = 0.75

ATT.SweetSpotOverride = false

ATT.MuzzleParticleOverride = "muzzleflash_M82"
ATT.MuzzleParticleOverride_Priority = 1

ATT.ImpactDecal = "FadingScorch"

-- This is code from the CoD2019 pack - consider replacing at some point (lol. lmao)
local cov = 1 -- ??

--local badblood = { -- it's actually the good type
--    [-1] = true,
--    [3] = true,
--}

ATT.Hook_BulletImpact = function(wep,data)
    if CLIENT then return end
    local ent = data.tr.Entity

    local test1 = !(ent:IsNPC() or ent:IsPlayer() or ent:IsNextBot()) and true or false
--    local test2 = (!ent:GetBloodColor() or badblood[ent:GetBloodColor()]) and true or false

    if IsValid(ent) and !test1 then
        if math.Rand(0, 1) <= 0.75 then
            if vFireInstalled then
                CreateVFire(ent, data.tr.HitPos, data.tr.HitNormal, data.dmg:GetDamage() * 0.02)
            else
                ent:Ignite(5.5, 0)
            end
        end
    end

--    if IsValid(ent) and (test1 or test2) then
--        data.dmg:SetDamage(data.dmg:GetDamage() * cov)
--        local eff = EffectData()
--        eff:SetOrigin(data.tr.HitPos)
--        util.Effect("cball_bounce", eff)
--    end
end

ATT.ActivateElements = {"uplp_sg_shell_drache"}

ARC9.LoadAttachment(ATT, "uplp_signalis_ks23_shell_dbslug")

-------------------- EINHORN

---------- uplp_signalis_rhino_ammo_fmj

ATT = {}

ATT.PrintName = ARC9:GetPhrase("uplp_signalis_rhino_ammo_fmj.printname")
ATT.CompactName = ARC9:GetPhrase("uplp_signalis_rhino_ammo_fmj.compactname")
ATT.Description = ARC9:GetPhrase("uplp_signalis_rhino_ammo_fmj.description")

ATT.Icon = Material(iconfolder .. "einhorn/fmj.png", "mips smooth")
ATT.Category = "uplp_signalis_rhino_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_12mm_fmj.mdl"
ATT.ExtraShellModels = {
    [1] = {
        model = "models/weapons/arc9/uplp/signalis/shells/shell_12mm_fmj_unspent.mdl",
        physbox = Vector(1, 1, 1),
        smoke = false
    },
}

-- Positives
ATT.SpreadAddHipFire = -0.005
ATT.RangeMinMult = 1.2
ATT.RangeMaxMult = 1.2

-- Negatives
ATT.DamageMaxMult = 0.8
ATT.DamageMinMult = 0.9

ATT.BodyDamageMults = {
    [HITGROUP_HEAD] = 1.75,
    [HITGROUP_CHEST] = 1,
    [HITGROUP_STOMACH] = 1,
    [HITGROUP_LEFTARM] = 1,
    [HITGROUP_RIGHTARM] = 1,
    [HITGROUP_LEFTLEG] = 0.6,
    [HITGROUP_RIGHTLEG] = 0.6,
}
ATT.Penetration = 20 -- Units of wood that can be penetrated
ATT.ImpactForce = 10 -- How much kick things will have when hit

ARC9.LoadAttachment(ATT, "uplp_signalis_rhino_ammo_fmj")

---------- uplp_signalis_rhino_ammo_hp

ATT = {}

ATT.PrintName = ARC9:GetPhrase("uplp_signalis_rhino_ammo_hp.printname")
ATT.CompactName = ARC9:GetPhrase("uplp_signalis_rhino_ammo_hp.compactname")
ATT.Description = ARC9:GetPhrase("uplp_signalis_rhino_ammo_hp.description")

ATT.Icon = Material(iconfolder .. "einhorn/hp.png", "mips smooth")
ATT.Category = "uplp_signalis_rhino_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.CustomPros = {
    [ARC9:GetPhrase("autostat.damagemin")] = "+10%",
    --[ARC9:GetPhrase("autostat.damagemax")] = "+40%",
	[ARC9:GetPhrase("autostat.headshotdamage")] = "+75%",
	[ARC9:GetPhrase("autostat.impactforce")] = "15",
}

ATT.DamageMaxMult = 1.2

ATT.CustomCons = {
    [ARC9:GetPhrase("autostat.spread") .. " " .. ARC9:GetPhrase("autostat.secondary.hipfire")] = "+17.2%",
    [ARC9:GetPhrase("autostat.rangemin")] = "-20%",
    [ARC9:GetPhrase("autostat.rangemax")] = "-20%",
	[ARC9:GetPhrase("autostat.penetration")] = "102mm",
}

ARC9.LoadAttachment(ATT, "uplp_signalis_rhino_ammo_hp")

---------- uplp_signalis_rhino_ammo_ap

ATT = {}

ATT.PrintName = ARC9:GetPhrase("uplp_signalis_rhino_ammo_ap.printname")
ATT.CompactName = ARC9:GetPhrase("uplp_signalis_rhino_ammo_ap.compactname")
ATT.Description = ARC9:GetPhrase("uplp_signalis_rhino_ammo_ap.description")

ATT.Icon = Material(iconfolder .. "einhorn/ap.png", "mips smooth")
ATT.Category = "uplp_signalis_rhino_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_12mm.mdl"
ATT.ExtraShellModels = {
    [1] = {
        model = "models/weapons/arc9/uplp/signalis/shells/shell_12mm_ap_unspent.mdl",
        physbox = Vector(1, 1, 1),
        smoke = false
    },
}

-- Positives
ATT.DamageType = DMG_BULLET + DMG_AIRBOAT
ATT.SpreadAddHipFire = -0.007
ATT.RangeMinMult = 0.5
ATT.RangeMaxMult = 1.4
ATT.PenetrationDelta = 0.68
ATT.ArmorPiercing =    0.78
ATT.PhysBulletMuzzleVelocityMult = 1.17

-- Negatives
ATT.RecoilMult = 0.98
ATT.DamageMaxMult = 0.7
ATT.DamageMinMult = 0.8

ATT.BodyDamageMults = {
    [HITGROUP_HEAD] = 2,
    [HITGROUP_CHEST] = 0.9,
    [HITGROUP_STOMACH] = 0.9,
    [HITGROUP_LEFTARM] = 0.9,
    [HITGROUP_RIGHTARM] = 0.9,
    [HITGROUP_LEFTLEG] = 0.6,
    [HITGROUP_RIGHTLEG] = 0.6,
}
ATT.Penetration = 55 -- Units of wood that can be penetrated
ATT.ImpactForce = 7 -- How much kick things will have when hit

ARC9.LoadAttachment(ATT, "uplp_signalis_rhino_ammo_ap")

---------- uplp_signalis_rhino_ammo_match

ATT = {}

ATT.PrintName = ARC9:GetPhrase("uplp_signalis_rhino_ammo_match.printname")
ATT.CompactName = ARC9:GetPhrase("uplp_signalis_rhino_ammo_match.compactname")
ATT.Description = ARC9:GetPhrase("uplp_signalis_rhino_ammo_match.description")

ATT.Icon = Material(iconfolder .. "einhorn/match.png", "mips smooth")
ATT.Category = "uplp_signalis_rhino_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_12mm.mdl"
ATT.ExtraShellModels = {
    [1] = {
        model = "models/weapons/arc9/uplp/signalis/shells/shell_12mm_match_unspent.mdl",
        physbox = Vector(1, 1, 1),
        smoke = false
    },
}

-- Positives
ATT.SpreadMult = 0.5
ATT.RangeMinMult = 0.8
ATT.RangeMaxMult = 2.2
ATT.PhysBulletMuzzleVelocityMult = 1.57

-- Negatives
ATT.RPMAdd = -25
ATT.RecoilMult = 1.37
ATT.DamageMaxMult = 0.7
ATT.DamageMinMult = 1.4

ATT.BodyDamageMults = {
    [HITGROUP_HEAD] = 2.2,
    [HITGROUP_CHEST] = 0.9,
    [HITGROUP_STOMACH] = 0.9,
    [HITGROUP_LEFTARM] = 0.9,
    [HITGROUP_RIGHTARM] = 0.9,
    [HITGROUP_LEFTLEG] = 0.6,
    [HITGROUP_RIGHTLEG] = 0.6,
}
ATT.Penetration = 10 -- Units of wood that can be penetrated
ATT.ImpactForce = 9 -- How much kick things will have when hit

ARC9.LoadAttachment(ATT, "uplp_signalis_rhino_ammo_match")

---------- uplp_signalis_rhino_ammo_shotgun

ATT = {}

ATT.PrintName = ARC9:GetPhrase("uplp_signalis_rhino_ammo_shotgun.printname")
ATT.CompactName = ARC9:GetPhrase("uplp_signalis_rhino_ammo_shotgun.compactname")
ATT.Description = ARC9:GetPhrase("uplp_signalis_rhino_ammo_shotgun.description")

ATT.Icon = Material(iconfolder .. "einhorn/410.png", "mips smooth")
ATT.Category = "uplp_signalis_rhino_ammo"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_410.mdl"
ATT.ExtraShellModels = {
    [1] = {
        model = "models/weapons/arc9/uplp/signalis/shells/shell_410_unspent.mdl",
        physbox = Vector(1, 1, 1),
        smoke = false
    },
}
ATT.ShellSounds = ARC9.ShotgunShellSoundsTable

ATT.CustomPros = {
[ARC9:GetPhrase("uplp_signalis_stat_sweetspot")] = "200",
}

-- Positives
ATT.DamageMaxMult = 1.4
ATT.DamageMinMult = 1.2
ATT.NumOverride = 5
ATT.Ammo = "185x70mmbuckshot"
ATT.DamageType = DMG_BULLET + DMG_BUCKSHOT

-- Negatives
ATT.ShootVolume = 125
ATT.SpreadAdd = 0.04
--ATT.SpreadAddHipFire = 0.005
ATT.RecoilMult = 1
ATT.VisualRecoilPunchMult = 2
ATT.VisualRecoilMult = 2
ATT.VisualRecoilMultHipFire = 2
ATT.RangeMinMult = 0.2
ATT.RangeMaxMult = 0.2

ATT.DistributeDamage = true
-- for faster falloff after ~5 meters
ATT.SweetSpot = true
ATT.SweetSpotDamage = 200
ATT.SweetSpotRange = 2 / ARC9.HUToM
ATT.SweetSpotWidth = 2 / ARC9.HUToM
ATT.SweetSpotPeak = 2 / ARC9.HUToM

ATT.BodyDamageMults = {
    [HITGROUP_HEAD] = 1.25,
    [HITGROUP_CHEST] = 1,
    [HITGROUP_STOMACH] = 1,
    [HITGROUP_LEFTARM] = 1,
    [HITGROUP_RIGHTARM] = 1,
    [HITGROUP_LEFTLEG] = 1,
    [HITGROUP_RIGHTLEG] = 1,
}
ATT.Penetration = 2 -- Units of wood that can be penetrated
ATT.ImpactForce = 6 -- How much kick things will have when hit
-- Physical Bullets
ATT.PhysBulletGravity = 1.5
ATT.PhysBulletDrag = 2

local pathSG = "uplp_urban_temp/signalis_rhino/shotgun/"

ATT.ShootSound = {
    pathSG .. "rhino-1.wav",
    pathSG .. "rhino-2.wav",
    pathSG .. "rhino-3.wav",
    pathSG .. "rhino-4.wav",
}

ATT.ShootSoundIndoor = {
    pathSG .. "indoor/rhino-1.wav",
    pathSG .. "indoor/rhino-2.wav",
    pathSG .. "indoor/rhino-3.wav",
    pathSG .. "indoor/rhino-4.wav",
}

ATT.MuzzleParticleOverride = "muzzleflash_shotgun"
ATT.MuzzleParticleOverride_Priority = 1

-- delay/slowness on shooting
ATT.TriggerDelayTime = 0.15
ATT.RPMMult = 0.75

ATT.Hook_TranslateAnimation = function(wep, anim)
    if anim == "fire" then return anim .. "_shotgun" end
end

ARC9.LoadAttachment(ATT, "uplp_signalis_rhino_ammo_shotgun")