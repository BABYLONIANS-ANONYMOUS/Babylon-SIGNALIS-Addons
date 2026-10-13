AddCSLuaFile()
SWEP.Base = "arc9_uplp_base"
SWEP.Category = "ARC9 - Poly Arms (Signalis)"
SWEP.Spawnable = true

---- FUNDAMENTALS

SWEP.Slot = 2 -- Which slot the weapon is in; starts at 0
SWEP.SlotPos = 3

---- Name, Description, Class, Category and Trivia
SWEP.PrintName = ARC9:GetPhrase("uplp_weapon_signalis_stg")
SWEP.Description = ARC9:GetPhrase("uplp_weapon_signalis_stg_desc")

SWEP.Class = ARC9:GetPhrase("uplp_class_weapon_ar") -- In the Customization Menu
SWEP.SubCategory = ARC9:GetPhrase("uplp_category_weapon_signalis_noncanon") -- In the Spawnmenu

SWEP.Trivia = {
    [ ARC9:GetPhrase( "uplp_realname" ) ] = ARC9:GetPhrase("uplp_weapon_signalis_stg_real"),

    [ ARC9:GetPhrase( "uplp_manufacturer" ) ] = ARC9:GetPhrase( "uplp_weapon_signalis_manufacturer" ),
    [ ARC9:GetPhrase( "uplp_caliber" ) ] = ARC9:GetPhrase( "uplp_caliber_signalis_8mmrifle"),
    [ ARC9:GetPhrase( "uplp_mechanism" ) ] = string.format( ARC9:GetPhrase("uplp_mechanism_2" ), ARC9:GetPhrase( "uplp_mechanism_gasoperated" ), ARC9:GetPhrase( "uplp_mechanism_rotatingbolt" ) ),
    [ ARC9:GetPhrase( "uplp_country" ) ] = ARC9:GetPhrase( "uplp_country_eusan" ),
    [ ARC9:GetPhrase( "uplp_year" ) ] = string.format( "Out of Service/Surplus" ),
}

SWEP.Credits = {
    [ ARC9:GetPhrase( "uplp_lua" ) ] = "Moka, Cylowalker, 8Z, UMP45, Shootnstar",
    [ ARC9:GetPhrase( "uplp_assets" ) ] = "TastyTony, kazuiin_",
    [ ARC9:GetPhrase( "uplp_animations" ) ] = "Partexedd",
    [ ARC9:GetPhrase( "uplp_sounds" ) ] = "Stock SFX/oneshotofficial",
    [ ARC9:GetPhrase( "uplp_general" ) ] = "UMP45, Shootnstar",
}


SWEP.StandardPresets = {
"[ST-49]XQAAAQAsAgAAAAAAAAA9iIIiM7hMNz0dhIkbkvJZHs6byFCnDJk1f3aTRRV4OFa3wf6yribQGFKbPpgtufjv8UkOLMv0loV+0OUQKwX3iv0EPQ7wiVjMonGkxlm5xCTfDeJnQxVm1nMXpik94MLVWG9oUl8IKeXYyVPtLalxMVQCTRjrIMdGEtjPvOxU/XnEG/NTF4LCa9x4kUC6origxet0nb038+WxgALVS+/KWavxKWZBjdNEQ7Z4Wa38EgRLRQBgEd2StFv3AA==",
"[Bullpup]XQAAAQAKAgAAAAAAAAA9iIIiM7hMNz0dhIkbkvJZHs6byFCnDJk1f3aTRRV4OFa3wf6yribQEXk8Uv0IoMRBVedny9y+M2CdarGnEs/VATyQUwTe+cTO/boUcyhcQi3Es8iR2mMYO1t6hpdkNuDvGZeCgFKkpsxpXBawu4ZA9/znggxh1h/vA6Z5LNz6KmdjdUf95YYQXg73vzp7uj4VEcBebgEAFviRzD/AhajJPrMmVwjItvRDVjXvT3LNEf+OVly8h4Dstg==",
"[KMP S]XQAAAQAPAgAAAAAAAAA9iIIiM7hMNz0dhIkbkvJZHs6byFCnDJk1f3aTRRV4OFa3wf6yribQGFKbPpgtufjv8UkOLMv0loV+0OUQKwX3iv0EPQ7wiVjMonGkxlm5xCTfDeJhrWfAlt72zfNDn6bpeMNRthDj7L9nRa2DYAzdTOTBAfSWB29jI11v5OZdlff7+ZoWAsNIiRSOod55ihGh3vNmec7lVhZG2IKQ45NND/7hZwHSVppBXsC/so8HxiYgAA==",
}

SWEP.DefaultBodygroups = "0000000000"

---- Muzzle Effects, Shell Effects, Camera
SWEP.MuzzleParticle = "muzzleflash_ak47"
SWEP.MuzzleEffectQCA = 1

SWEP.TracerNum = 1
SWEP.TracerSize = 1
SWEP.TracerColor = Color(208, 105, 44)

SWEP.ShellEffect = "shelleffect_signalis"
SWEP.ShellSmokeParticle = "shellsmoke_rifle"
SWEP.PortSmokeParticle = "port_smoke"
SWEP.ForceShellSmokeParticle = false
SWEP.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_8mmr.mdl"
SWEP.ShellScale = 1.4
SWEP.ShellPitch = 90

SWEP.AfterShotEffect = "arc9_aftershoteffect"
SWEP.AfterShotParticle = "barrel_smoke" -- Particle to spawn after shooting
SWEP.AfterShotParticleDelay = 0.01 -- Delay before spawning the particle

SWEP.CaseEffectQCA = 2
SWEP.CamQCA = 3
SWEP.CamOffsetAng = Angle(0, 0, 90)

---- View & Worldmodel
SWEP.ViewModel = "models/weapons/arc9/signalis/c_uplp_signalis_stg.mdl"
SWEP.WorldModel = "models/weapons/arc9/w_uplp_ak.mdl"

SWEP.MirrorVMWM = true
SWEP.NoTPIKVMPos = true
-- SWEP.WorldModelMirror = "models/weapons/arc9/c_uplp_ak.mdl"
SWEP.WorldModelOffset = {
    Pos = Vector(-3.5, 3, -7),
    Ang = Angle(0, 0, 180),
    TPIKPos = Vector(-7.5, 4, -7),
    TPIKAng = Angle(-12, -0, 180),
	TPIKPosSightOffset = Vector(1, 2, 1.4),
	TPIKPosAlternative = Vector(-13, 4, -5),
    Scale = 1
}

SWEP.ViewModelFOVBase = 70
SWEP.ActivePos = Vector(-0.25, 0, 0.5)
SWEP.ActiveAng = Angle(0, 0, -2.5)
SWEP.MovingPos = Vector(0, 0, -0.3)
SWEP.MovingAng = Angle(0, 0, 2.5)
SWEP.NearWallPos = Vector(4, -2.1, -9)
SWEP.NearWallAng = Angle(2, 33, -7)
SWEP.SprintPos = Vector(0, 0, 0)
SWEP.SprintAng = Angle(10, -16, -15)
SWEP.PeekPos = Vector(-1.5, 3, -2.75)
SWEP.PeekAng = Angle(0, 0, -35)
SWEP.LaserAlwaysOnTargetInPeek = false

SWEP.AnimShoot = ACT_HL2MP_GESTURE_RANGE_ATTACK_AR2
SWEP.AnimReload = ACT_HL2MP_GESTURE_RELOAD_MAGIC

---- Weapon Stats and Behaviour
-- Damage
-- make sure ak12 matches this
SWEP.DamageMax = 28 -- Damage dealt point-blank
SWEP.DamageMin = 16 -- Damage dealt after maximum range
SWEP.HeadshotDamage = 1
SWEP.DamageType = DMG_BULLET

SWEP.Penetration = 16
SWEP.ImpactForce = 3

-- Range
SWEP.RangeMin = 25 / ARC9.HUToM
SWEP.RangeMax = 100 / ARC9.HUToM

-- Physical Bullets
SWEP.PhysBulletMuzzleVelocity = 380 / ARC9.HUToM
SWEP.PhysBulletGravity = 1.5
SWEP.PhysBulletDrag = 1.5

-- Magazine Info
SWEP.Ammo = "665x35mm" -- What ammo type this gun uses.

SWEP.ChamberSize = 1
SWEP.ClipSize = 30

-- Recoil
SWEP.Recoil = 1 + 0.5
SWEP.RecoilUp = 1.25
SWEP.RecoilSide = 1.25

SWEP.RecoilRandomUp = 1
SWEP.RecoilRandomSide = 1

SWEP.RecoilRise = 0
SWEP.MaxRecoilBlowback = 0
SWEP.RecoilPunch = 0
SWEP.RecoilAutoControl = 1.25

SWEP.RecoilMultSights = 1.15
SWEP.RecoilMultCrouch = 0.75

SWEP.RecoilKick 							= 3
SWEP.RecoilKickDamping 						= 70.151 -- Camera recoil damping

-- Visual Recoil
SWEP.PhysicalVisualRecoil 					= true
SWEP.VisualRecoil = 0.5
SWEP.VisualRecoilMultSights = 0.1
SWEP.VisualRecoilCenter = Vector(2, 11, 2)
SWEP.VisualRecoilUp = 0 -- Vertical tilt
SWEP.VisualRecoilSide = -0.015 -- Horizontal tilt
SWEP.VisualRecoilRoll = 5 -- Roll tilt
SWEP.VisualRecoilRollSights = 0 -- Roll tilt
SWEP.VisualRecoilPunch = 2.5 -- How far back visual recoil moves the gun
SWEP.VisualRecoilDampingConst = 110
SWEP.VisualRecoilSpringMagnitude = 0.44
SWEP.VisualRecoilPositionBumpUp = .1

SWEP.VisualRecoilMultHipFire = 1
SWEP.VisualRecoilUpHipFire = 1.5
SWEP.VisualRecoilSideHipFire = -0.2
SWEP.VisualRecoilRollHipFire = 20 * 2
SWEP.VisualRecoilPunchHipFire = 0.5
SWEP.VisualRecoilDampingConstHipFire = 45
SWEP.VisualRecoilPositionBumpUpHipFire = .75

-- Additional subtle visual recoil, in case your gun doesn't have animated fire. Acts like a second spring added on top with limited duration
 SWEP.SubtleVisualRecoil = 2 -- multiplier, set to something to enable this thing
 SWEP.SubtleVisualRecoilDirection = 0 -- roll angle, 5 is to right, -5 to left, 0 is nothing etc
 SWEP.SubtleVisualRecoilSpeed = 1 -- speed of it, be careful with this, 0.3 - 1.75

-- Accuracy and Spread
SWEP.Spread = 0.003
SWEP.SpreadAddHipFire = 0.02 - 0.01

SWEP.SpreadAddRecoil = 0.025
SWEP.SpreadAddMove = 0.02
SWEP.SpreadAddMidAir = 0.05

SWEP.SpreadMultSights = 1
SWEP.SpreadMultMove = 1

SWEP.RecoilDissipationRate = 5
SWEP.RecoilResetTime = 0.02
SWEP.RecoilPerShot = 3 / 9
SWEP.RecoilMax = 6
SWEP.RecoilModifierCap = 4

-- Weapon handling
SWEP.FreeAimRadius = 0
SWEP.Speed = 0.84 + 0.05 -- Walk speed multiplier
SWEP.SpeedMultSights = 0.6 / 0.85 -- When aiming
SWEP.SpeedMultShooting = 0.8

SWEP.AimDownSightsTime = 0.35 - 0.1 -- Time it takes to fully enter ADS
SWEP.SprintToFireTime = 0.35 - 0.1 -- Time it takes to fully enter sprint

SWEP.SwayAddSights = 1.4
SWEP.BarrelLength = 40

-- Melee

SWEP.Bash = false
SWEP.PrimaryBash = false
SWEP.BashWhileSprint = true
SWEP.PreBashTime = 0.25
SWEP.PostBashTime = 0.3
SWEP.BashDamage = 50
SWEP.BashLungeRange = 64
SWEP.BashRange = 100
SWEP.BashDamageType = DMG_SLASH
SWEP.BashDecal = "ManhackCut"
SWEP.BashImpact = false -- Creates a Impact effect that leaves a bullet hole.
SWEP.BashSpeed = 1

-- Shooting and Firemodes
SWEP.RPM = 600 -- How fast gun shoot
SWEP.HeatCapacity = 125 * 1.5 -- For suppresors; how many shots for full heat With big silencer (Small silencers will make this number lower down to 70%)

SWEP.Num = 1 -- How many bullets shot at once

SWEP.Firemodes = {
    { 
		Mode = -1, -- Full
		PoseParam = 1 
	},
    { 
		Mode = 1, -- Semi
		RPM = 450,
		PoseParam = 2
	}
}

SWEP.ShootPitch = 90
SWEP.ShootVolume = 120

-- HoldType Info
SWEP.HoldType = "ar2"
SWEP.HoldTypeSprint = "passive"
SWEP.HoldTypeHolstered = nil
SWEP.HoldTypeSights = "rpg"
SWEP.HoldTypeCustomize = "slam"
SWEP.HoldTypeNPC = nil

-- NPC Info
SWEP.NPCWeaponType = "weapon_ar2"
SWEP.NPCWeight = 60

-- Iron Sight and Sight Info
SWEP.IronSights = {
     Pos = Vector(-2.2825, -3, 0.91),
     Ang = Angle(0.375, 0, -2.5),
     Magnification = 1.15,
     ViewModelFOV = 55,
}

-- Customization Menu Info
SWEP.CustomizePos = Vector(15, 32.5, 4)
SWEP.CustomizeAng = Angle(90, 0, 0)
SWEP.CustomizeRotateAnchor = Vector(15, -2, -3)

SWEP.CustomizeSnapshotPos = Vector(0, 5, 0)
SWEP.CustomizeSnapshotFOV = 90

-- Dropped Magazine
SWEP.ShouldDropMag = true
SWEP.ShouldDropMagEmpty = true
SWEP.DropMagazineModel = "models/weapons/arc9/uplp/signalis/kolisch_mag_30.mdl"
SWEP.DropMagazineTime = 0.75 * 1.05
SWEP.DropMagazineQCA = 5
SWEP.DropMagazinePos = Vector(0, 0, 0)
SWEP.DropMagazineAng = Angle(90, 95, 90)
SWEP.DropMagazineVelocity = Vector(0, 80, -80)

---- Sounds
local pathSG = "uplp_urban_temp/signalis_stg/"
-- urbna!
local pathUT = "uplp_urban_temp/ak/"
local pathUTC = "uplp_urban_temp/common/"

SWEP.ShootSound = {
    pathSG .. "stg-1.wav",
	pathSG .. "stg-2.wav",
	pathSG .. "stg-3.wav",
	pathSG .. "stg-4.wav",
}

SWEP.ShootSoundSilenced = {
    pathUT .. "762/fire-sup-01.wav",
    pathUT .. "762/fire-sup-02.wav",
    pathUT .. "762/fire-sup-03.wav",
}


SWEP.ShootSoundSilencedIndoor = SWEP.ShootSoundSilenced

SWEP.DistantShootSound = {
    pathUTC .. "762x39tails/fire-dist-762x39-rif-ext-01.wav",
    pathUTC .. "762x39tails/fire-dist-762x39-rif-ext-02.wav",
    pathUTC .. "762x39tails/fire-dist-762x39-rif-ext-03.wav",
}

SWEP.DistantShootSoundIndoor = {
    pathUTC .. "762x39tails/fire-dist-762x39-rif-int-01.wav",
    pathUTC .. "762x39tails/fire-dist-762x39-rif-int-02.wav",
    pathUTC .. "762x39tails/fire-dist-762x39-rif-int-03.wav",
}

SWEP.LayerSoundIndoor = SWEP.DistantShootSoundIndoor

SWEP.DistantShootSoundSilenced = {
    pathUTC .. "generictails/sup-tail-01.wav",
    pathUTC .. "generictails/sup-tail-02.wav",
    pathUTC .. "generictails/sup-tail-03.wav",
    pathUTC .. "generictails/sup-tail-04.wav",
    pathUTC .. "generictails/sup-tail-05.wav",
}

SWEP.DistantShootSoundSilencedIndoor = {
    pathUTC .. "generictails/fire-dist-int-pistol-light-01.wav",
    pathUTC .. "generictails/fire-dist-int-pistol-light-02.wav",
    pathUTC .. "generictails/fire-dist-int-pistol-light-03.wav",
}

SWEP.DropMagazineSounds = {
    pathUTC .. "rifle_magdrop_1.ogg",
    pathUTC .. "rifle_magdrop_2.ogg",
    pathUTC .. "rifle_magdrop_3.ogg",
    pathUTC .. "rifle_magdrop_4.ogg",
    pathUTC .. "rifle_magdrop.ogg",
}

local pathSMG2 = "uplp_urban_temp/signalis_smg2/"
SWEP.DryFireSound = pathSMG2 .. "smg2_empty.wav"

---- Animations
-- HideBones, BulletBones, etc.
SWEP.BulletBones = {
    [1] = "bullet1",
    [2] = "bullet2",
    [3] = "bullet3",
    [4] = "bullet4",
}
SWEP.BulletBonesSub1 = true 

SWEP.HideBones = {
    "fakemag",
    "fakerounds",
}

SWEP.ReloadHideBoneTables = {
    [1] = {
        "fakemag",
        "fakerounds",
    },
    [2] = {
        "mag",
        "bullet1",
        "bullet2",
        "bullet3",
        "bullet4",
    },
}

local mechh = {
    pathUT .. "mech-01.wav",
    pathUT .. "mech-02.wav",
    pathUT .. "mech-03.wav",
    pathUT .. "mech-04.wav",
}

local UTCrattle = {
    -- pathUTC .. "rattle.ogg",
    pathUTC .. "rattle1.ogg",
    pathUTC .. "rattle2.ogg",
    pathUTC .. "rattle3.ogg",
}

local thetoggle = {{
    s = {
        "arc9/toggles/flashlight_laser_toggle_off_01.ogg",
        "arc9/toggles/flashlight_laser_toggle_off_02.ogg",
        "arc9/toggles/flashlight_laser_toggle_off_03.ogg",
        "arc9/toggles/flashlight_laser_toggle_on_01.ogg",
        "arc9/toggles/flashlight_laser_toggle_on_02.ogg",
        "arc9/toggles/flashlight_laser_toggle_on_03.ogg",
    }, t = 0
}}

-- Animations
SWEP.Animations = {
    ["idle"] = {
        Source = "idle",
    },
    ["ready"] = {
        Source = "ready",
        EventTable = {
            { s = pathUTC .. "cloth_3.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "raise.ogg", t = 2 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_boltback.wav", t = 5 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_boltforward.wav", t = 9 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_4.ogg", t = 35 / 60, c = ca },
        },
        IKTimeLine = {
            { t = 0, lhik = 1, rhik = 1 },
            { t = 0.01, lhik = 0, rhik = 1 },
            { t = 0.6, lhik = 0, rhik = 1 },
            { t = 0.9, lhik = 1, rhik = 1 },
            { t = 1, lhik = 1, rhik = 1 },
        },
    },

    ["draw"] = {
        Source = "draw",
		MinProgress = 0.6,
		FireASAP = true,
        EventTable = {
            { s = pathUTC .. "cloth_3.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "raise.ogg", t = 2 / 30, c = ca, v = 0.8 },
        },
    },
    ["holster"] = {
        Source = "holster",
        MinProgress = 0.5,
        IKTimeLine = { { t = 0, lhik = 1, rhik = 1 } },
        EventTable = {
            { s = UTCrattle, t = 0 / 30, c = ca, v = 0.8 },
        },
    },

    ["fire"] = {
        Source = {"fire_01","fire_02","fire_03"},
        IKTimeLine = { { t = 0, lhik = 1, rhik = 1 } },
        EventTable = {
            { s = mechh, t = 0 },
        },
    },
	
	["bash"] = {
        Source = "bash",
		IKTimeLine = { { t = 0, lhik = 1, rhik = 1 } },
    },

    -- Reloads --

    ["reload"] = {
        Source = "reload_556",
        MinProgress = 0.9,
		PeekProgress = 0.865,
		RefillProgress = 0.6,
		FireASAP = true,
        Mult = 1.05,
		MagSwapTime = 0.8,
        EventTable = {
            { s = pathUTC .. "magpouch.ogg", t = 0.0, v = 0.4 },
            { s = pathUT .. "reload_start.ogg", t = 0.025, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magout.wav", t = 8 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magwell.wav", t = 16 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magin.wav", t = 24 / 30, c = ca, v = 0.8 },
            { s = UTCrattle, t = 20 / 30, c = ca, v = 0.8 },
            {hide = 1, t = 0},
            {hide = 0, t = 0.29},
            {hide = 2, t = 0.75}
        },
        IKTimeLine = {
            { t = 0, lhik = 1, rhik = 1 },
            { t = 0.15, lhik = 0, rhik = 1 },
            { t = 0.65, lhik = 0, rhik = 1 },
            { t = 0.9, lhik = 1, rhik = 1 },
            { t = 1, lhik = 1, rhik = 1 },
        },
    },
    ["reload_empty"] = {
        Source = "reload_empty_556",
        MinProgress = 0.9,
		PeekProgress = 0.825,
		RefillProgress = 0.7,
		FireASAP = true,
        Mult = 1.05,
		MagSwapTime = 0.8,
        EventTable = {
            { s = pathUTC .. "magpouch.ogg", t = 0.0, v = 0.4 },
            { s = pathUT .. "reload_start.ogg", t = 0.025, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magout.wav", t = 8 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magwell.wav", t = 16 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magin.wav", t = 24 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_boltback.wav", t = 39 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_boltforward.wav", t = 43 / 30, c = ca, v = 0.8 },
            { s = UTCrattle, t = 46 / 30, c = ca, v = 0.8 },
            {hide = 1, t = 0},
            {hide = 0, t = 0.29},
            {hide = 2, t = 0.75}
        },
        IKTimeLine = {
            { t = 0, lhik = 1, rhik = 1 },
            { t = 0.15, lhik = 0, rhik = 1 },
            { t = 0.75, lhik = 0, rhik = 1 },
            { t = 0.925, lhik = 1, rhik = 1 },
            { t = 1, lhik = 1, rhik = 1 },
        },
    },
	
	["reload_15"] = {
        Source = "reload_15",
        MinProgress = 0.9,
		PeekProgress = 0.865,
		RefillProgress = 0.6,
		FireASAP = true,
        Mult = 1.05,
		MagSwapTime = 0.8,
        EventTable = {
            { s = pathUTC .. "magpouch.ogg", t = 0.0, v = 0.4 },
            { s = pathUT .. "reload_start.ogg", t = 0.025, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magout.wav", t = 8 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magwell.wav", t = 16 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magin.wav", t = 24 / 30, c = ca, v = 0.8 },
            { s = UTCrattle, t = 20 / 30, c = ca, v = 0.8 },
            {hide = 1, t = 0},
            {hide = 0, t = 0.29},
            {hide = 2, t = 0.75}
        },
        IKTimeLine = {
            { t = 0, lhik = 1, rhik = 1 },
            { t = 0.15, lhik = 0, rhik = 1 },
            { t = 0.65, lhik = 0, rhik = 1 },
            { t = 0.9, lhik = 1, rhik = 1 },
            { t = 1, lhik = 1, rhik = 1 },
        },
    },
    ["reload_empty_15"] = {
        Source = "reload_empty_15",
        MinProgress = 0.9,
		PeekProgress = 0.825,
		RefillProgress = 0.7,
		FireASAP = true,
        Mult = 1.05,
		MagSwapTime = 0.8,
        EventTable = {
            { s = pathUTC .. "magpouch.ogg", t = 0.0, v = 0.4 },
            { s = pathUT .. "reload_start.ogg", t = 0.025, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magout.wav", t = 8 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magwell.wav", t = 16 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magin.wav", t = 24 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_boltback.wav", t = 39 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_boltforward.wav", t = 43 / 30, c = ca, v = 0.8 },
            { s = UTCrattle, t = 46 / 30, c = ca, v = 0.8 },
            {hide = 1, t = 0},
            {hide = 0, t = 0.29},
            {hide = 2, t = 0.75}
        },
        IKTimeLine = {
            { t = 0, lhik = 1, rhik = 1 },
            { t = 0.15, lhik = 0, rhik = 1 },
            { t = 0.75, lhik = 0, rhik = 1 },
            { t = 0.925, lhik = 1, rhik = 1 },
            { t = 1, lhik = 1, rhik = 1 },
        },
    },
	
	["reload_empty_groza"] = {
        Source = "reload_empty_groza",
        MinProgress = 0.9,
		PeekProgress = 0.825,
		RefillProgress = 0.7,
		FireASAP = true,
        Mult = 1.05,
		MagSwapTime = 0.8,
        EventTable = {
            { s = pathUTC .. "magpouch.ogg", t = 0.0, v = 0.4 },
            { s = pathUT .. "reload_start.ogg", t = 0.025, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magout.wav", t = 8 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magwell.wav", t = 16 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magin.wav", t = 24 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_boltback.wav", t = 39 / 30 + 0.16, c = ca, v = 0.8 },
            { s = pathSG .. "stg_boltforward.wav", t = 43 / 30 + 0.175, c = ca, v = 0.8 },
            { s = UTCrattle, t = 46 / 30, c = ca, v = 0.8 },
            {hide = 1, t = 0},
            {hide = 0, t = 0.29},
            {hide = 2, t = 0.75}
        },
        IKTimeLine = {
            { t = 0, lhik = 1, rhik = 1 },
            { t = 0.15, lhik = 0, rhik = 1 },
            { t = 0.75, lhik = 0, rhik = 1 },
            { t = 0.925, lhik = 1, rhik = 1 },
            { t = 1, lhik = 1, rhik = 1 },
        },
    },
	
	-- Drum

    ["reload_drum"] = {
        Source = "reload_drum",
        MinProgress = 0.9,
		PeekProgress = 0.865,
		RefillProgress = 0.6,
		FireASAP = true,
        Mult = 0.92,
		MagSwapTime = 0.8,
        EventTable = {
            { s = pathUT .. "reload_start.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magout_drum.wav", t = 13 / 30, c = ca, v = 1 },
            { s = pathUTC .. "magpouch.ogg", t = 25 / 30, c = ca, v = 0.8 },
			{ s = pathSG .. "stg_magwell_drum.wav", t = 43 / 30, c = ca, v = 1 },
            { s = pathSG .. "stg_magin_drum.wav", t = 50 / 30, c = ca, v = 1 },
            { s = pathSG .. "stg_magbonk_drum.wav", t = 64 / 30, c = ca, v = 1 },
            { s = UTCrattle, t = 74 / 30, c = ca, v = 0.8 },
            {hide = 1, t = 0},
            {hide = 0, t = 0.29},
            {hide = 2, t = 0.75}
        },
        IKTimeLine = {
            { t = 0, lhik = 1, rhik = 1 },
            { t = 0.15, lhik = 0, rhik = 1 },
            { t = 0.75, lhik = 0, rhik = 1 },
            { t = 0.975, lhik = 1, rhik = 1 },
            { t = 1, lhik = 1, rhik = 1 },
        },
    },
    ["reload_empty_drum"] = {
        Source = "reload_empty_drum",
        MinProgress = 0.9,
		PeekProgress = 0.825,
		RefillProgress = 0.7,
		FireASAP = true,
        Mult = 0.92,
		MagSwapTime = 0.8,
        EventTable = {
            { s = pathUT .. "reload_start.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magout_drum.wav", t = 13 / 30, c = ca, v = 1 },
            { s = pathUTC .. "magpouch.ogg", t = 25 / 30, c = ca, v = 0.8 },
			{ s = pathSG .. "stg_magwell_drum.wav", t = 44 / 30, c = ca, v = 1 },
            { s = pathSG .. "stg_magin_drum.wav", t = 50 / 30, c = ca, v = 1 },
            { s = pathUTC .. "cloth_4.ogg", t = 65 / 30, c = ca, v = 0.75 },
            { s = pathSG .. "stg_boltback.wav", t = 75 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_boltforward.wav", t = 78 / 30, c = ca, v = 0.8 },
            { s = UTCrattle, t = 90 / 30, c = ca, v = 0.8 },

            {hide = 0, t = 0.3},
            {hide = 2, t = 22 / 30},
            {hide = 0, t = 1.1},
        },
        IKTimeLine = {
            { t = 0, lhik = 1, rhik = 1 },
            { t = 0.15, lhik = 0, rhik = 1 },
            { t = 0.6, lhik = 0, rhik = 1 },
            { t = 0.725, lhik = 1, rhik = 1 },
            { t = 1, lhik = 1, rhik = 1 },
        },
    },

    -- Inspect

    ["inspect"] = {
        Source = {"inspect_556"},
        EventTable = {
            { s = pathUTC .. "cloth_4.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-03.ogg", t = 6 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magout.wav", t = 14 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_2.ogg", t = 44 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-04.ogg", t = 50 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "grab-polymer.ogg", t = 63 / 30, c = ca, v = 1 },
            { s = pathUTC .. "movement-rifle-02.ogg", t = 100 / 30, c = ca, v = 0.8 },
			{ s = pathSG .. "stg_magwell.wav", t = 116 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magin.wav", t = 122 / 30, c = ca, v = 0.8 },
            {hide = 1, t = 0},
        },
        IKTimeLine = {
            { t = 0, lhik = 1, rhik = 1 },
            { t = 0.15, lhik = 0, rhik = 1 },
            { t = 0.65, lhik = 0, rhik = 1 },
            { t = 0.85, lhik = 0, rhik = 1 },
            { t = 1, lhik = 1, rhik = 1 },
        },
    },
    ["inspect_look"] = {
        Source = {"inspect0"},
        EventTable = {
            { s = pathUTC .. "cloth_4.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-03.ogg", t = 5 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_2.ogg", t = 56 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-04.ogg", t = 62 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-02.ogg", t = 110 / 30, c = ca, v = 0.8 },
            {hide = 1, t = 0},
        },
        IKTimeLine = {
            { t = 0, lhik = 1, rhik = 1 },
            { t = 0.15, lhik = 0, rhik = 1 },
            { t = 0.65, lhik = 0, rhik = 1 },
            { t = 0.85, lhik = 0, rhik = 1 },
            { t = 1, lhik = 1, rhik = 1 },
        },
    },
	
	-- Drum
	
	["inspect_drum"] = {
        Source = {"inspect_drum"},
        EventTable = {
            { s = pathUTC .. "cloth_4.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-03.ogg", t = 5 / 30, c = ca, v = 0.8 },
			{ s = pathSG .. "stg_magwell_drum.wav", t = 9 / 30, c = ca, v = 0.8 },
			{ s = pathSG .. "stg_magwell_drum.wav", t = 11 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magout_drum.wav", t = 13 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_2.ogg", t = 48 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-04.ogg", t = 54 / 30, c = ca, v = 0.8 },
            { s = pathUT .. "scrape.ogg", t = 70 / 30, c = ca, v = 1 },
            { s = pathUTC .. "movement-rifle-02.ogg", t = 80 / 30, c = ca, v = 0.8 },
			{ s = pathSG .. "stg_magwell_drum.wav", t = 128 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "stg_magin_drum.wav", t = 136 / 30, c = ca, v = 0.8 },
        },
        IKTimeLine = {
            { t = 0, lhik = 1, rhik = 1 },
            { t = 0.15, lhik = 0, rhik = 1 },
            { t = 0.65, lhik = 0, rhik = 1 },
            { t = 0.85, lhik = 0, rhik = 1 },
            { t = 1, lhik = 1, rhik = 1 },
        },
    },
    ["inspect_look_drum"] = {
        Source = {"inspect0_drum"},
        EventTable = {
            { s = pathUTC .. "cloth_4.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-03.ogg", t = 5 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_2.ogg", t = 56 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-04.ogg", t = 62 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-02.ogg", t = 110 / 30, c = ca, v = 0.8 },
        },
        IKTimeLine = {
            { t = 0, lhik = 1, rhik = 1 },
            { t = 0.15, lhik = 0, rhik = 1 },
            { t = 0.65, lhik = 0, rhik = 1 },
            { t = 0.85, lhik = 0, rhik = 1 },
            { t = 1, lhik = 1, rhik = 1 },
        },
    },


    ["firemode_1"] = {
        Source = "firemode_0",
        EventTable = {
			{ s = pathSG .. "stg_selector.wav", t = 0.3, c = ca, v = 0.8 },
        },
		IKTimeLine = {
            { t = 0, rhik = 1, lhik = 1 },
            { t = 0.1, rhik = 1, lhik = 1 },
            { t = 0.6, rhik = 0, lhik = 1 },
			{ t = 0.9, rhik = 1, lhik = 1 },
            { t = 1, rhik = 1, lhik = 1 },
        },
    },
    ["firemode_2"] = {
        Source = "firemode_1",
        EventTable = {
            { s = pathSG .. "stg_selector.wav", t = 0.3, c = ca, v = 0.8 },
        },
		IKTimeLine = {
            { t = 0, rhik = 1, lhik = 1 },
            { t = 0.1, rhik = 1, lhik = 1 },
            { t = 0.6, rhik = 0, lhik = 1 },
			{ t = 0.9, rhik = 1, lhik = 1 },
            { t = 1, rhik = 1, lhik = 1 },
        },
    },

    ["toggle"] = {
        Source = "modeswitch",
        EventTable = thetoggle
    },
    ["switchsights"] = {
        Source = "modeswitch",
        EventTable = thetoggle
    },

    ["enter_bipod"] = {
        Source = "modeswitch",
    },
    ["exit_bipod"] = {
        Source = "modeswitch",
    },
}

SWEP.Hook_TranslateAnimation = function(swep, anim)
    if !IsFirstTimePredicted() then return end
    -- theres some mod for arc9eft that makes mag checks on bind and it manipulates EFTInspectnum value so well keep eft in name to keep functionality
    if anim == "inspect" or anim == "inspect_empty" then
        swep.EFTInspectnum = (swep.EFTInspectnum or 0) + 1
        local rand = swep.EFTInspectnum
        if rand == 1 then return anim .. "_look" end
        if rand == 2 then swep.EFTInspectnum = 0 rand = 0 end
    end
end

---- Attachments

SWEP.Hook_ModifyBodygroups = function(wep, data)
    local eles = data.elements
    local mdl = data.model

    local tac = eles["uplp_tac_used"]
	local sil = eles["uplp_signalis_stg_mz_silencer"]
	local groza = eles["uplp_signalis_stg_hg_groza"]
	local optic = (eles["uplp_optic_used"] or eles["uplp_backup_optic"])
	local amd, short, wieger = eles["uplp_signalis_stg_hg_amd"], eles["uplp_signalis_stg_barrel_short"], eles["uplp_signalis_stg_barrel_wieg"]
	local stockfold, stockdef, stockwieger = eles["uplp_signalis_stg_stock_fold"], eles["uplp_signalis_stg_stock_fixed"], eles["uplp_signalis_stg_stock_poly"]
	local muzz = eles["uplp_muz_used"]
	
	if muzz then mdl:SetBodygroup(9, 2) 
	else 
	if short then mdl:SetBodygroup(9, 1) end 
	end
	
	if groza then
		if optic then mdl:SetBodygroup(2, 2) end
		if !short and !wieger then mdl:SetBodygroup(4, 1) mdl:SetBodygroup(7, 4) end
		if short then mdl:SetBodygroup(4, 5) mdl:SetBodygroup(7, 3) end
		if wieger then mdl:SetBodygroup(4, 3) mdl:SetBodygroup(7, 4) end
		
		if stockfold then mdl:SetBodygroup(3, 4) end
		if stockdef then mdl:SetBodygroup(3, 5) end
		if stockwieger then mdl:SetBodygroup(3, 6) end
    else 
	
	if stockfold then mdl:SetBodygroup(3, 1) end
	if stockdef then mdl:SetBodygroup(3, 2) end
	if stockwieger then mdl:SetBodygroup(3, 3) end
	
	if short then 
	mdl:SetBodygroup(7, 1)
	mdl:SetBodygroup(4, 4)
	end
	
	if wieger then 
	mdl:SetBodygroup(4, 2)
	end
	
	if amd then 
	mdl:SetBodygroup(7, 2) 
	end
end
	
	if tac then
        if sil then mdl:SetBodygroup(8, 2) 
        else mdl:SetBodygroup(8, 1) end
    end

end

SWEP.AttachmentElements = {
	-- Magazines
    ["uplp_signalis_stg_mag_komp"] = { Bodygroups = { { 1, 1 } } },
	
	-- Rail Mounts
    ["uplp_ak_nmount"] = { Bodygroups = { { 2, 1 } } },
	--["uplp_tac_used"] = { Bodygroups = { { 8, 1 } } },
	
	-- Grip
	--["uplp_ak_grip_used"] = { Bodygroups = { { 5, 0 } } },
	--["uplp_signalis_stg_grip_fixed"] = { Bodygroups = { { 5, 1 } } },
	--["uplp_signalis_stg_grip_poly"] = { Bodygroups = { { 5, 2 } } },
	
	--Handguard
	["uplp_signalis_stg_hg_grater"] = { Bodygroups = { { 6, 1 } } },
	["uplp_signalis_stg_hg_rail"] = { Bodygroups = { { 6, 6 } } },
	["uplp_signalis_stg_hg_poly"] = { Bodygroups = { { 6, 2 } } },
	["uplp_signalis_stg_hg_amd"] = { Bodygroups = { { 6, 3 } } },
	["uplp_signalis_stg_hg_groza"] = { Bodygroups = { { 0, 2 } } , 
	AttPosMods = {[1] = { Pos = Vector(0, -2.25, 9.5)},
	[5] = { Pos = Vector(0, -2.35, 8.85)},
	[6] = { Pos = Vector(0, -2.35, 13.19)},
	[2] = { Pos = Vector(0, 4.555, 10.85)},
	}},
	["uplp_signalis_stg_groza_def"] = { Bodygroups = { { 6, 4 } } },
	["uplp_signalis_stg_groza_grater"] = { Bodygroups = { { 6, 5 } } },
	
	--Barrel
	--["uplp_signalis_stg_barrel_wieg"] = { Bodygroups = { { 4, 1 } } },
	["uplp_signalis_stg_barrel_short"] = { AttPosMods = 
	{[9] = { Pos = Vector(-0.000950, 1.707204, 15.309525)}, }},
	["uplp_signalis_stg_mz_silencer"] = { Bodygroups = { { 5, 1 } } },
	
	-- Stock
    ["uplp_ak_stock_pt1"] = { Bodygroups = { { 0, 1 } } },
	["uplp_ak_stock_molot"] = { Bodygroups = { { 0, 1 } } },
	--["uplp_signalis_stg_stock_poly"] = { Bodygroups = { { 3, 3 } } },
	--["uplp_signalis_stg_stock_groza"] = { Bodygroups = { { 3, 4 } } },
}

SWEP.AttachmentTableOverrides = {
	-- GRIPS
	["uplp_ak_grip_bak"] = { Model = "models/weapons/arc9/uplp/signalis/kolisch_grips.mdl", ModelOffset = Vector(-10.7, -3.59084, 7.84) },
	["uplp_ak_grip_tac"] = { Model = "models/weapons/arc9/uplp/signalis/kolisch_grips.mdl", ModelOffset = Vector(-10.7, -3.59084, 7.84) },
	["uplp_ak_grip_tapco"] = { Model = "models/weapons/arc9/uplp/signalis/kolisch_grips.mdl", ModelOffset = Vector(-10.7, -3.59084, 7.84) },
	["uplp_ak_grip_vityaz"] = { Model = "models/weapons/arc9/uplp/signalis/kolisch_grips.mdl", ModelOffset = Vector(-10.7, -3.59084, 7.84) },
	["uplp_ak_grip_beryl"] = { Model = "models/weapons/arc9/uplp/signalis/kolisch_grips.mdl", ModelOffset = Vector(-10.7, -3.59084, 7.84) },
	["uplp_ak_grip_12"] = { Model = "models/weapons/arc9/uplp/signalis/kolisch_grips.mdl", ModelOffset = Vector(-10.7, -3.59084, 7.84) },
	["uplp_ak_grip_agr"] = { Model = "models/weapons/arc9/uplp/signalis/kolisch_grips.mdl", ModelOffset = Vector(-10.7, -3.59084, 7.84) },
	-- MUZZLE
	["uplp_ak_mz_compact"] = { Model = "models/weapons/arc9/uplp/signalis/muzzle_ak_compact.mdl", ModelOffset = Vector(0,0,0) },
	["uplp_ak_mz_akm"] = { Model = "models/weapons/arc9/uplp/signalis/muzzle_ak_akm.mdl", ModelOffset = Vector(0,0,0) },
	["uplp_ak_mz_std"] = { Model = "models/weapons/arc9/uplp/signalis/muzzle_ak_std.mdl", ModelOffset = Vector(0,0,0) },
	["uplp_ak_mz_silencer"] = { Model = "models/weapons/arc9/uplp/signalis/muzzle_ak_silencer.mdl", ModelOffset = Vector(0,0,0) },
	-- STOCKS
	["uplp_ak_stock_cqr"] = { Model = "models/weapons/arc9/uplp/signalis/ak_stocks.mdl", ModelOffset = Vector(-8.637, -3.55557, 4.951), Icon = Material("entities/uplp_attachements/kolisch/stock_hera.png", "mips smooth") },
	["uplp_ak_stock_rpk"] = { Model = "models/weapons/arc9/uplp/signalis/ak_stocks.mdl", ModelOffset = Vector(-8.637, -3.55557, 4.951), Icon = Material("entities/uplp_attachements/kolisch/stock_rpk.png", "mips smooth") },
	["uplp_ak_stock_underfold"] = { Model = "models/weapons/arc9/uplp/signalis/ak_stocks.mdl", ModelOffset = Vector(-8.637, -3.55557, 4.951) },
	["uplp_ak_stock_pt1"] = { Model = "models/weapons/arc9/uplp/signalis/ak_stocks.mdl", ModelOffset = Vector(-8.637, -3.55557, 4.951) },
	["uplp_ak_stock_molot"] = { Model = "models/weapons/arc9/uplp/signalis/ak_stocks.mdl", ModelOffset = Vector(-8.637, -3.55557, 4.951) },
}

local defatt = "arc9/def_att_icons/"
local defatt2 = "entities/uplp_attachements/def/"

SWEP.Attachments = {
    {
        PrintName = ARC9:GetPhrase("uplp_category_optic"),
        Category = {"uplp_optic_small", "uplp_optic_mid", "uplp_optic_big", "uplp_signalis_optic_mid"},
        DefaultIcon = Material(defatt .. "optic.png", "mips smooth"),
        Bone = "body",
        Pos = Vector(0, -0.6, 1.5),
        Ang = Angle(90, 90, 180),
        RequireElements = {"use_optics"},
        ExcludeElements = {"uplp_optic_dovetail_used"},
		RejectAttachments = {
        ["uplp_optic_compm4"] = true,
        },
        CorrectiveAng = Angle(0.4, -0.35, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_pistol_grip"),
        Category = {"uplp_ak_grip", "uplp_ak_grip_12", "uplp_ak_grip_smg", "uplp_signalis_stg_grip"},
        DefaultIcon = Material(defatt2 .. "akgrip.png", "mips smooth"),
        ActiveElements = {"uplp_ak_grip"},
        ExcludeElements = {"uplp_no_pgrip"},
        Bone = "body",
		Installed = "uplp_signalis_stg_grip_def",
        Integral = "uplp_signalis_stg_grip_def",
        RejectAttachments = {
        ["uplp_ak_grip_12evo"] = true,
		["uplp_ak_grip_std"] = true,
		["uplp_ak_grip_molot"] = true,
		["uplp_ak_grip_old"] = true,
        },
        Pos = Vector(0, 5, -1.25),
        Ang = Angle(90, 90, 180),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_grip"),
        Category = {"uplp_signalis_grip_vert"},
        DefaultIcon = Material("entities/uplp_attachements/def/grip.png", "mips smooth"),
		Bone = "body",
		ExcludeElements = {"uplp_signalis_stg_hg_amd", "uplp_signalis_stg_hg_groza", "uplp_ak_stock_underfold", "uplp_signalis_stg_hg_rail", "uplp_no_grip"},
        Pos = Vector(0.045, 2.75, 11.5),
        Ang = Angle(-90, -90, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_dovetail"),
        Category = {"uplp_optic_dovetail", "uplp_optic_dovetail_cosmetic"},
        DefaultIcon = Material(defatt .. "optic.png", "mips smooth"),
        Bone = "body",
        Pos = Vector(0.66, 2.2, 1.2),
		Icon_Offset = Vector(0, 0, 0.15),
        Ang = Angle(90, 90, 180),
        ExcludeElements = {"uplp_signalis_stg_hg_groza"},
        CorrectiveAng = Angle(0.4, -0.35, 0),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_backup"),
        Category = {"uplp_backup_optic"},
        DefaultIcon = Material(defatt .. "rs.png", "mips smooth"),
        Bone = "body",
        Pos = Vector(0, -0.6, 0.5),
        Ang = Angle(90, 90, 180),
        ExcludeElements = {"uplp_no_backup"},
        RequireElements = {"use_optics"},
        CorrectiveAng = Angle(0.4, -0.35, 0),
        Icon_Offset = Vector(-1, 0, 0),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_backup"),
        Category = {"uplp_backup_optic_front"},
        Bone = "body",
        Pos = Vector(0, -0.6, 5.5),
        Ang = Angle(90, 90, 180),
        RequireElements = {"uplp_backup_optic_is"},
        Installed = "uplp_backup_optic_is_front",
        Integral = "uplp_backup_optic_is_front",
        Hidden = true,
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_handguard"),
        Category = {"uplp_signalis_stg_handguard"},
        DefaultIcon = Material(defatt2 .. "akhg.png", "mips smooth"),
        Bone = "body",
        Pos = Vector(0, 1.5, 14.5),
        Ang = Angle(90, 90, 180),
        Icon_Offset = Vector(-4.5, 0, -0.5),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_barrel"),
        Category = {"uplp_signalis_stg_barrel"},
        DefaultIcon = Material(defatt2 .. "akbar.png", "mips smooth"),
        Bone = "body",
        -- Installed = "uplp_ak_brl_16",
        -- Integral = "uplp_ak_brl_16",
        Pos = Vector(0, 1.5, 17),
        Icon_Offset = Vector(-5, 0, 0.5),
        Ang = Angle(90, 90, 180),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_muzzle"),
        Category = {"uplp_muzzle", "uplp_ak_muzzle","uplp_signalis_muzzle_rifle","uplp_signalis_stg_muzzle"},
        Bone = "body",
		ExcludeElements = {"nomuz"},
		InstalledElements = {"uplp_muz_used"},
        Pos = Vector(-0.000950, 1.707204, 22.729935),
        Ang = Angle(90, 90, 180),
		Scale = 1,
		RejectAttachments = {
			["uplp_ak_mz_rpk"] = true,
        }
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_stock"),
        Category = {"uplp_signalis_stg_stock"},
        DefaultIcon = Material(defatt2 .. "akstock.png", "mips smooth"),
        Bone = "body",
        Pos = Vector(0.03225, 2.1, -3.3),
        Ang = Angle(90, 90, 180),
		Scale = 1,
		Installed = "uplp_signalis_stg_stock_fold",
		MergeSlots = {11},
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_stock"),
        Category = {"uplp_ak_stock"},
        DefaultIcon = Material(defatt2 .. "akstock.png", "mips smooth"),
        Bone = "body",
		Hidden = true,
		ExcludeElements = {"uplp_signalis_stg_hg_groza"},
        Pos = Vector(0.03225, 2.1, -3.3),
        Ang = Angle(90, 90, 180),
		Scale = 1,
		RejectAttachments = {
			["uplp_ak_stock_poly"] = true,
			["uplp_ak_stock_fold"] = true,
			["uplp_ak_stock_old"] = true,
			["uplp_ak_stock_tube"] = true,
			["uplp_ak_stock_wood"] = true,
			["uplp_ak_stock_skele"] = true,
			["uplp_ak_stock_pt3"] = true,
			["uplp_ak_stock_rpk74"] = true,
        }
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_tactical"),
        Category = {"uplp_signalis_tactical"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		ExcludeElements = {"uplp_signalis_stg_hg_poly", "uplp_signalis_stg_barrel_short"},
        Bone = "body",
        Pos = Vector(-1.600945, 1.707203, 16.690773), --(-0.000954, 3.388253, 22.960278)
		--Icon_Offset = Vector(0, 0, 0),
        Ang = Angle(90, 0, 90),
		Scale = 1.1,
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_tactical"),
        Category = {"uplp_signalis_tactical"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		RequireElements = {"uplp_signalis_stg_mz_silencer"},
        Bone = "body",
        Pos = Vector(-0.000954, 3.388253, 23.420278), --(-0.000954, 3.388253, 22.960278)
		Icon_Offset = Vector(-0.46, 0, 0),
        Ang = Angle(90, 0, 90),
		Scale = 1.1,
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_magazine"),
        Category = {"uplp_signalis_stg_mag"},
        DefaultIcon = Material(defatt2 .. "armag.png", "mips smooth"),
        Bone = "body",
        Pos = Vector(0, 5, 5),
        Ang = Angle(90, 90, 180),
        Installed = "uplp_signalis_stg_mag_556",
        Integral = "uplp_signalis_stg_mag_556",
    },



    -- Cosmetic shit
    {
        PrintName = ARC9:GetPhrase("uplp_category_charm"),
        Category = "charm",
        Bone = "body",
        Pos = Vector(0.77, 1.25, 0),
        Ang = Angle(90, 0, -90),
    },
}

SWEP.HookP_NameChange = function(self, name)
    local att = self:GetElements()

    if att["uplp_signalis_stg_barrel_short"] then
        name = ARC9:GetPhrase("uplp_weapon_signalis_stg_short")
    end

    return name
end