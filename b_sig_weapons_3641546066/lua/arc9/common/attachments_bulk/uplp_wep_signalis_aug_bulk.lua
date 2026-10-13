local ATT = {}

local iconfolder = "entities/uplp_attachements/aug/"
local iconfolderar = "entities/uplp_attachements/ar15/"
local iconfolderak = "entities/uplp_attachements/ak/"
local iconfolderax = "entities/uplp_attachements/awp/"

-------------------- BOTTOM RAIL
---------- uplp_aug_bot_alt

ATT = {}

ATT.PrintName = "Underbarrel Tactical Rail Mount"
ATT.CompactName = "Tac Rail"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "altrail.png", "mips smooth")

ATT.Category = "uplp_signalis_aug_grip"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivateElements = {"uplp_aug_bot_alt"}

ARC9.LoadAttachment(ATT, "uplp_signalis_aug_bot_alt")

-------------------- BARRELS
---------- uplp_signalis_aug_brl_smg

ATT = {}

ATT.PrintName = "508mm Barrel"
ATT.CompactName = "508mm"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "short.png", "mips smooth")

ATT.Category = "uplp_signalis_aug_barrel"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivateElements = {"uplp_aug_brl_smg"}

ATT.CustomizePos = Vector(9, 28, 4)

-- Positives
ATT.RPMAdd = 40
ATT.SpreadAddHipFire = -0.005
ATT.SpreadAddRecoil = -0.001
ATT.AimDownSightsTimeAdd = -0.04
ATT.SprintToFireTimeAdd = -0.05
ATT.SpeedMultSights = 1.12
ATT.BarrelLengthAdd = -10

-- Negatives
ATT.RecoilMult = 1.25
ATT.RecoilSideAdd = 0.25
ATT.SpreadAdd = 0.004
ATT.RangeMaxMult = 0.85
ATT.SweetSpotRangeAdd = -15 / ARC9.HUToM
ATT.SweetSpotWidthAdd = -10 / ARC9.HUToM
ATT.SweetSpotPeakAdd = -5 / ARC9.HUToM
ATT.RangeMinAdd = -4 / ARC9.HUToM
ATT.PhysBulletMuzzleVelocityMult = 0.8
ATT.RecoilPerShot = 1 / 5

ARC9.LoadAttachment(ATT, "uplp_signalis_aug_brl_smg")

-------------------- MAGAZINES
---------- uplp_aug_mag_919_25

local pathSG = "uplp_urban_temp/signalis_aug/"
local pathUTC = "uplp_urban_temp/common/"

local shoot7mm = {
    pathSG .. "aug-556-1.wav",
    pathSG .. "aug-556-2.wav",
    pathSG .. "aug-556-3.wav",
    pathSG .. "aug-556-4.wav",
}

local shoot7mmindoor = {
    pathSG .. "indoor/aug-556-1.wav",
    pathSG .. "indoor/aug-556-2.wav",
    pathSG .. "indoor/aug-556-3.wav",
    pathSG .. "indoor/aug-556-4.wav",
}

local dropsound7mm = {
    pathUTC .. "rifle_magdrop_1.ogg",
    pathUTC .. "rifle_magdrop_2.ogg",
    pathUTC .. "rifle_magdrop_3.ogg",
    pathUTC .. "rifle_magdrop_4.ogg",
    pathUTC .. "rifle_magdrop.ogg",
}

local stat9 = {
    SpreadAdd = 0.004,
    RPMAdd = 75,
    RecoilAdd = -0.25,
    DamageMaxAdd = -1.5,
    DamageMinAdd = -3.5,
    RangeMaxMult = 0.5,
    RangeMinMult = 0.8,
    PhysBulletMuzzleVelocity = 400 / ARC9.HUToM,

    Ammo = "pistol",

    HeadshotDamageMult = 0.8,
}

ATT = {}

ATT.SortOrder = 1

ATT.PrintName = "20-Round 8x22mm"
ATT.CompactName = "20R 8mm"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "925.png", "mips smooth")

ATT.DropMagazineModel = "models/weapons/arc9/uplp/aug_mag_919_25.mdl"
ATT.DropMagazineTime = 1

ATT.Category = "uplp_signalis_aug_mag"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivateElements = {"uplp_aug_mag_919_25", "uplp_aug_smg"}

table.Merge(ATT, stat9)

ATT.AimDownSightsTimeAdd = -0.02
ATT.SprintToFireTimeAdd = -0.03

ATT.SpreadAddHipFire = 0.01

ATT.ClipSizeOverride = 20

ARC9.LoadAttachment(ATT, "uplp_signalis_aug_mag_8mm")

---------- uplp_aug_mag_919_40

ATT = {}

ATT.SortOrder = 2

ATT.PrintName = "40-Round 8x22mm Extended Magazine"
ATT.CompactName = "40R 8mm"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "940.png", "mips smooth")

ATT.DropMagazineModel = "models/weapons/arc9/uplp/aug_mag_919_40.mdl"

ATT.Category = "uplp_signalis_aug_mag"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ActivateElements = {"uplp_aug_mag_919_40", "uplp_aug_smg"}

ATT.Hook_TranslateAnimation = function(wep, anim)
    return anim .. "_40"
end

table.Merge(ATT, stat9)

ATT.ClipSizeOverride = 40

ATT.SpreadAddHipFire = 0.01

ARC9.LoadAttachment(ATT, "uplp_signalis_aug_mag_8mm_40")

---------- uplp_aug_mag_556

ATT = {}

ATT.SortOrder = 3

ATT.PrintName = "30-Round 6.65x35mm"
ATT.CompactName = "30R 6.65"
ATT.Description = ATT.PrintName

ATT.Icon = Material(iconfolder .. "30p.png", "mips smooth")

ATT.DropMagazineModel = "models/weapons/arc9/uplp/aug_mag_556_30_pmag.mdl"

ATT.Category = "uplp_signalis_aug_mag"
ATT.MenuCategory = "ARC9 - Poly Arms (Signalis) Attachments"

ATT.ShootSound = shoot7mm
ATT.ShootSoundIndoor = shoot7mmindoor
ATT.DropMagazineSounds = dropsound7mm

ATT.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_10mm.mdl"
ATT.ShellSounds = {
    "uplp_urban_temp/signalis_shells/aug_casing1.wav",
	"uplp_urban_temp/signalis_shells/aug_casing1.wav",
	"uplp_urban_temp/signalis_shells/aug_casing1.wav",
	"uplp_urban_temp/signalis_shells/aug_casing1.wav",
	"uplp_urban_temp/signalis_shells/aug_casing1.wav",
	"uplp_urban_temp/signalis_shells/aug_casing1.wav",
}

ATT.Ammo = "665x35mm"

ATT.ClipSizeOverride = 30

ATT.CustomPros = {
    [ ARC9:GetPhrase("customize.stats.ammo") ] = ARC9:GetPhrase("ammo.665x35mm"),
}


ATT.ActivateElements = {"uplp_aug_mag_556"}

ATT.Hook_TranslateAnimation = function(wep, anim)
    return anim .. "_556"
end
ARC9.LoadAttachment(ATT, "uplp_signalis_aug_mag_556")