AddCSLuaFile()
SWEP.Base = "arc9_uplp_base"
SWEP.Category = "ARC9 - Poly Arms (Signalis)"
SWEP.Spawnable = true

---- FUNDAMENTALS

SWEP.Slot = 2 -- Which slot the weapon is in; starts at 0

---- Name, Description, Class, Category and Trivia
SWEP.PrintName = ARC9:GetPhrase("uplp_weapon_signalis_type89")
SWEP.Description = ARC9:GetPhrase("uplp_weapon_signalis_type89_desc")

SWEP.Class = ARC9:GetPhrase("uplp_class_weapon_ar") -- In the Customization Menu
SWEP.SubCategory = ARC9:GetPhrase("uplp_category_weapon_signalis_noncanon") -- In the Spawnmenu

SWEP.Trivia = {
    [ ARC9:GetPhrase( "uplp_realname" ) ] = ARC9:GetPhrase("uplp_weapon_signalis_type89_real"),

    [ ARC9:GetPhrase( "uplp_manufacturer" ) ] = ARC9:GetPhrase( "uplp_weapon_signalis_manufacturer" ),
    [ ARC9:GetPhrase( "uplp_caliber" ) ] = ARC9:GetPhrase( "uplp_caliber_signalis_7mm"),
    [ ARC9:GetPhrase( "uplp_mechanism" ) ] = string.format( ARC9:GetPhrase("uplp_mechanism_2" ),
                                                                        ARC9:GetPhrase( "uplp_mechanism_gasoperated_shortstroke" ),
                                                                        ARC9:GetPhrase( "uplp_mechanism_rotatingbolt" ) ),
    [ ARC9:GetPhrase( "uplp_country" ) ] = ARC9:GetPhrase( "uplp_country_eusan" ),
    [ ARC9:GetPhrase( "uplp_year" ) ] = string.format( ARC9:GetPhrase("uplp_year_present"), "??? / 1989" ),
}


SWEP.Credits = {
    [ ARC9:GetPhrase( "uplp_lua" ) ] = "Moka, 8Z, ShootnStar",
    [ ARC9:GetPhrase( "uplp_assets" ) ] = "8sianguy, ShootnStar",
    [ ARC9:GetPhrase( "uplp_animations" ) ] = "Partexedd",
    [ ARC9:GetPhrase( "uplp_sounds" ) ] = "ShootnStar, rzen1th",
    [ ARC9:GetPhrase( "uplp_general" ) ] = "ShootnStar",
}

SWEP.StandardPresets = {
-- "[416]XQAAAQDhAQAAAAAAAAA9iIIiM7tuo1AtUBf3wUZreRPidMvXAAUCqlMrs4OI6dTSJt77JfvIpuy+e6dRbrd3I4q5cBedufeWIoNR3lGwPSLGNhTXJZ34UCCQs9Ta/xSvCyxLNexALqfMtZlGexYMeO6aD0MAhCTvhwLcFp8zKgw+wsMqND7gRoeyCXrZ5xSq+/BTgcKYAybtebsmG6MTWFpxJkoIkXFkrEv9M6rNR8utqvr1JssjAb1Zmr/Ndi+UZsyjJL7yPA==",
-- "[A1]XQAAAQDrAQAAAAAAAAA9iIIiM7tupQCpjtobRJEkdYYzR6F4P3FJEqy9RgTXBPo9Utbzsdt9mvHqXCUqUhDC2iSHCJwrlAYaf/YT16tmwSbV6q6mxsRLbYxxlBSyemA555/Ceaq0hOnyryDtInKwEDAv9pYiPhtDf25wfn3gDXWA80GyNmbQfGCpxVDaI/BpO6enUt7q1YTtwbPJuwCmqn5cEBQV2EzhDZtkQ7y2qE9WYBXbc6UNtDfK4ojZ0ihrZWi9GdTPyzr7/8OFiNGZGx+uIA==",
-- "[Sport]XQAAAQCOAgAAAAAAAAA9iIIiM7tuo1AtUBf3wUZreRPidMvXAAUCqlMrjd0SKMmAyPITES4rkUVkdpiVULCIr1fwTdWljx6t+gfb2u7phOPKfC+2nR0SGxNhMV7j379gITOgT9sIVIYX/mxsAcZmcg6zaeJSsbQIpy/uQLAMMMqOfkkWLOH/rOvnXU9M4sxtkFlFwnU4Eb/mN20bviFPzHYOpi9KvmoRGgkKMjslXd4hkVvEUN/DbFk9Lw1s6wW/+7OilH7Al0LKzW+DTmhjgEoES2tEoqezRuHFkNypCloPk8JmQUTDGFXtgu0z5lwrPXXMbmzPq+K6fM40hFblI83nsGt8Glggwir8JwA=",
-- "[Hoki]XQAAAQB3AgAAAAAAAAA9iIIiM7tuo1AtUBf3wUZreRPidMvXAAT/ifQCK5SlTJbmAAaseaElv0CNCKUvsQ07KKZJjS8KiExsKyKudoesLVmckFB3KspRgzmKGU44iCbs9m1oiSHeDBaslK9ojOdpmkzpAq9e8m8IsFPz4kt9TkvyYPksMdUr8fa2NA4E5o1KTYpsxMDvNLJjB7mdu067NhJayvfLq6VczghryaK2VyQWGebVX+9a4toEZYMOlKZWO5l7zxxZi1hcUCmIGwxZSmQ7Dg8f+uuhYyE1LtqiOPnvGD7PUxz6Hyn//qSyhK/DwKvxeqOFAA=="
}

---- Muzzle Effects, Shell Effects, Camera
SWEP.MuzzleParticle = "muzzleflash_1"
SWEP.MuzzleEffectQCA = 1

SWEP.TracerNum = 1
SWEP.TracerSize = 1
SWEP.TracerColor = Color(208, 105, 44)

SWEP.ShellEffect = "shelleffect_signalis"
SWEP.ShellSmokeParticle = "shellsmoke_rifle"
SWEP.PortSmokeParticle = "port_smoke"
SWEP.ForceShellSmokeParticle = false
SWEP.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_743mm.mdl"
SWEP.ShellScale = 1.0
--SWEP.ShellVelocity = math.Rand(0, 3)
SWEP.ShellPitch = 90

SWEP.CaseEffectQCA = 4
SWEP.CamQCA = 5
SWEP.CamOffsetAng = Angle(0, 0, 90)

---- View & Worldmodel
SWEP.ViewModel = "models/weapons/arc9/signalis/c_uplp_signalis_type89.mdl"
SWEP.WorldModel = "models/weapons/arc9/w_uplp_ar18.mdl"

SWEP.MirrorVMWM = true
SWEP.NoTPIKVMPos = true
-- SWEP.WorldModelMirror = "models/weapons/arc9/c_uplp_ar15.mdl"
SWEP.WorldModelOffset = {
    Pos = Vector(-3.5, 3, -8),
    Ang = Angle(0, 0, 180),
    TPIKPos = Vector(-4.5, 4, -5),
    TPIKAng = Angle(-12, -0, 180),
    Scale = 1,

    TPIKPosSightOffset = Vector(-1, 1, -2.8),
}

SWEP.ViewModelFOVBase = 70

SWEP.AnimShoot = ACT_HL2MP_GESTURE_RANGE_ATTACK_AR2
SWEP.AnimReload = ACT_HL2MP_GESTURE_RELOAD_MAGIC

SWEP.SprintPos = Vector(-1, 2, -1.9)
SWEP.SprintAng = Angle(19, -16, -15)
SWEP.NearWallPos = Vector(4, -2.1, -9)
SWEP.NearWallAng = Angle(2, 33, -7)
SWEP.PeekPos = Vector(-1.5, 3, -2.5)
SWEP.PeekAng = Angle(0, 0, -35)

SWEP.LaserAlwaysOnTargetInPeek = false

---- Weapon Stats and Behaviour
-- Damage
SWEP.DamageMax = 43 -- Damage dealt point-blank
SWEP.DamageMin = 21 -- Damage dealt after maximum range
SWEP.DamageType = DMG_BULLET

SWEP.Penetration = 18 -- Units of wood that can be penetrated
SWEP.ImpactForce = 3 -- How much kick things will have when hit

-- Range
SWEP.RangeMin = 45 / ARC9.HUToM
SWEP.RangeMax = 150 / ARC9.HUToM

-- Physical Bullets
SWEP.PhysBulletMuzzleVelocity = 715 / ARC9.HUToM
SWEP.PhysBulletGravity = 1.5
SWEP.PhysBulletDrag = 1.5

-- Magazine Info
SWEP.Ammo = "762x51mm" -- What ammo type this gun uses.

SWEP.ChamberSize = 1
SWEP.ClipSize = 30

-- Recoil
SWEP.Recoil 								= 1
SWEP.RecoilFirstShot 						= 0.5
SWEP.RecoilUp 								= 1.1 * 2
SWEP.RecoilSide 							= 0.6

SWEP.RecoilRandomUp 						= 1
SWEP.RecoilRandomSide 						= 1

SWEP.MaxRecoilBlowback 						= 0
SWEP.RecoilPunch 							= 5
SWEP.RecoilAutoControl 						= 1 * 1.4

SWEP.RecoilMultSights 						= 0.75
SWEP.RecoilMultCrouch 						= 0.85

SWEP.RecoilKick 							= 3
SWEP.RecoilKickDamping 						= 70.151 -- Camera recoil damping
-- Visual Recoil

--
SWEP.PhysicalVisualRecoil 					= true
SWEP.VisualRecoil 							= 0.6 * 2
SWEP.VisualRecoilMultSights 				= 1
SWEP.VisualRecoilCenter 					= Vector(-2, 11, 2)
SWEP.VisualRecoilUp 						= 0.01 -- Vertical tilt
SWEP.VisualRecoilSide 						= 0.01 -- Horizontal tilt
SWEP.VisualRecoilRoll 						= 1.75 -- Roll tilt
SWEP.VisualRecoilPunch 						= 2 -- How far back visual recoil moves the gun
SWEP.VisualRecoilDampingConst 				= 80
SWEP.VisualRecoilSpringMagnitude 			= 0.44
SWEP.VisualRecoilPositionBumpUp 			= .25

SWEP.VisualRecoilMultHipFire 				= 0.35
SWEP.VisualRecoilUpHipFire 					= 2
SWEP.VisualRecoilSideHipFire 				= 0.4
SWEP.VisualRecoilRollHipFire 				= 10
SWEP.VisualRecoilPunchHipFire 				= 1
SWEP.VisualRecoilDampingConstHipFire 		= 24
SWEP.VisualRecoilPositionBumpUpHipFire 		= .4

-- Additional subtle visual recoil, in case your gun doesn't have animated fire. Acts like a second spring added on top with limited duration
 SWEP.SubtleVisualRecoil = 1 -- multiplier, set to something to enable this thing
 SWEP.SubtleVisualRecoilDirection = 0 -- roll angle, 5 is to right, -5 to left, 0 is nothing etc
 SWEP.SubtleVisualRecoilSpeed = 1 -- speed of it, be careful with this, 0.3 - 1.75

-- Accuracy and Spread
SWEP.Spread = 0.004
SWEP.SpreadAddHipFire = 0.034 - 0.01

SWEP.SpreadAddRecoil = 0.04
SWEP.SpreadAddMove = 0.01
SWEP.SpreadAddMidAir = 0.05

SWEP.SpreadMultSights = 1
SWEP.SpreadMultMove = 1

SWEP.RecoilDissipationRate = 10
SWEP.RecoilResetTime = 0.03
SWEP.RecoilPerShot = 0.33
SWEP.RecoilMax = 1
SWEP.RecoilModifierCap = 1

-- Weapon handling
SWEP.FreeAimRadius = 0
SWEP.Speed = 0.85 -- Walk speed multiplier
SWEP.SpeedMultSights = 0.7 / 0.85 -- When aiming
SWEP.SpeedMultShooting = 0.9

SWEP.AimDownSightsTime = 0.35 - 0.05 -- Time it takes to fully enter ADS
SWEP.SprintToFireTime = 0.38 - 0.05 -- Time it takes to fully enter sprint

SWEP.SwayAddSights = 1.5
SWEP.BarrelLength = 35

SWEP.SpreadAddBipod = -0.003
SWEP.RecoilMultBipod = 0.5
SWEP.VisualRecoilMultBipod = 0.25
SWEP.RecoilPerShotMultBipod = 1

-- Melee

SWEP.Bash = false
SWEP.PrimaryBash = false
SWEP.BashWhileSprint = true
SWEP.PreBashTime = 0.25
SWEP.PostBashTime = 0.2
SWEP.BashDamage = 50
SWEP.BashLungeRange = 64
SWEP.BashRange = 100
SWEP.BashDamageType = DMG_SLASH
SWEP.BashDecal = "ManhackCut"
SWEP.BashImpact = false -- Creates a Impact effect that leaves a bullet hole.
SWEP.BashSpeed = 1.125

-- Shooting and Firemodes
SWEP.RPM = 700 -- How fast gun shoot
SWEP.HeatCapacity = 100 * 1.5 -- For suppresors; how many shots for full heat With big silencer (Small silencers will make this number lower down to 70%)

SWEP.Num = 1 -- How many bullets shot at once

SWEP.Firemodes = {
    { Mode = -1, -- Full
    PoseParam = 1 },
	{ Mode = 3, -- Three
		RunawayBurst = true,
		RecoilAutoControlMult = 1.5,
		PostBurstDelay = 0.2,
		RPM = 750,
    PoseParam = 3 },
	{ Mode = 1, -- Semi
    RPM = 555,
	SwayAddSights = -0.5,
    PoseParam = 2 }
}

SWEP.ShootPitch = 90
SWEP.ShootVolume = 120

-- HoldType Info
SWEP.HoldType = "ar2"
SWEP.HoldTypeSprint = "passive"
SWEP.HoldTypeHolstered = nil
SWEP.HoldTypeSights = "smg"
SWEP.HoldTypeCustomize = "slam"
SWEP.HoldTypeNPC = nil

-- NPC Info
SWEP.NPCWeaponType = "weapon_ar2"
SWEP.NPCWeight = 60

-- Iron Sight and Sight Info
SWEP.IronSights = {
    Pos = Vector(-2.625, -3, 0.062),
     Ang = Angle(0, 0, 0),
     Magnification = 1.15,
     ViewModelFOV = 65,
}

SWEP.ActivePos = Vector(-0.5, 0, -0.2)
SWEP.ActiveAng = Angle(0, 0, -2.5)

-- SWEP.IronSightsHook = function(self) -- If any attachments equipped should alter Irons
--     local attached = self:GetElements()

--     if attached["uplp_ar15_rs_tall"] then
--         return {
--             Pos = Vector(-2.275, -3, 0.225),
--             Ang = Angle(0.35, 0.125, -3),
--             Magnification = 1.15,
--             ViewModelFOV = 65,
--         }
--     end

-- end

-- Customization Menu Info
SWEP.CustomizePos = Vector(16, 40, 4)
SWEP.CustomizeAng = Angle(90, 0, 0)
SWEP.CustomizeRotateAnchor = Vector(12.5, -2, -3)

SWEP.CustomizeSnapshotPos = Vector(0, 30, 0)
SWEP.CustomizeSnapshotFOV = 60

-- Dropped Magazine
SWEP.ShouldDropMag = true
SWEP.ShouldDropMagEmpty = true
SWEP.DropMagazineModel = "models/weapons/arc9/uplp/signalis/type89_mag_30.mdl"
SWEP.DropMagazineTime = 0.33
SWEP.DropMagazineQCA = 6
SWEP.DropMagazinePos = Vector(0, 1.75, -2.5)
SWEP.DropMagazineAng = Angle(90, 90, 90)
SWEP.DropMagazineVelocity = Vector(0, -15, 10)

---- Sounds

-- urbna!

local pathUT = "uplp_urban_temp/signalis_type89/"
local pathAR = ")uplp_urban_temp/ar15/"
local pathUTC = ")uplp_urban_temp/common/"

SWEP.FirstShootSound = pathUT .. "type89-fs.wav"

SWEP.ShootSound = {
    pathUT .. "type89-01.wav",
    pathUT .. "type89-02.wav",
    pathUT .. "type89-03.wav",
	pathUT .. "type89-04.wav",
}

SWEP.ShootSoundSilenced = {
    pathAR .. "fire-sup-01.wav",
    pathAR .. "fire-sup-02.wav",
    pathAR .. "fire-sup-03.wav",
}

SWEP.ShootSoundSilencedIndoor = SWEP.ShootSoundSilenced

SWEP.DistantShootSound = {
    pathUTC .. "556tails/fire-dist-556x45-rif-ext-01.wav",
    pathUTC .. "556tails/fire-dist-556x45-rif-ext-02.wav",
    pathUTC .. "556tails/fire-dist-556x45-rif-ext-03.wav",
}
SWEP.DistantShootSoundIndoor = {
    pathUTC .. "556tails/fire-dist-556x45-rif-int-01.wav",
    pathUTC .. "556tails/fire-dist-556x45-rif-int-02.wav",
    pathUTC .. "556tails/fire-dist-556x45-rif-int-03.wav",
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


---- Animations
-- HideBones, BulletBones, etc.
SWEP.BulletBones = {
    [1] = "bulletchamber",
    [2] = "bullet1",
    [3] = "bullet2",
    [4] = "bullet3",
    [5] = "bullet4",
    [6] = "bullet5",
    [7] = "bullet6",
    [8] = "bullet7",
    [9] = "bullet8",
    [10] = "bullet9",
    [11] = "bullet10",
    [12] = "bullet11",
    [13] = "bullet12",
    [14] = "bullet13",
    [15] = "bullet14",
    [16] = "bullet15",
    [17] = "bullet16",
    [18] = "bullet17",
    [19] = "bullet18",
    [20] = "bullet19",
    [21] = "bullet20",
	[22] = "bullet21",
    [23] = "bullet22",
    [24] = "bullet23",
    [25] = "bullet24",
    [26] = "bullet25",
    [27] = "bullet26",
    [28] = "bullet27",
    [29] = "bullet28",
    [30] = "bullet29",
    [31] = "bullet30",
}

-- SWEP.HideBones = {
    -- "fakemag",
    -- "fakerounds",
    -- "bullet1",
    -- "bullet2",
    -- "bullet3",
    -- "bullet4",
-- }

SWEP.ReloadHideBoneTables = {
    [1] = {
        "mag",
        "bullet1",
        "bullet2",
        "bullet3",
    },
}

local mechh = {
    pathUT .. "mech-01.wav",
    pathUT .. "mech-02.wav",
    pathUT .. "mech-03.wav",
    pathUT .. "mech-04.wav",
}

local mechh45 = {
    pathAR .. "45/mech-01.wav",
    pathAR .. "45/mech-02.wav",
    pathAR .. "45/mech-03.wav",
    pathAR .. "45/mech-04.wav",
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
        IKTimeLine = { { t = 0, lhik = 1 } },
    },
    ["ready"] = {
        Source = "ready",
		MinProgress = 0.75,
		FireASAP = true,
        EventTable = {
            { s = pathUTC .. "raise.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUT .. "chback.ogg", t = 3 / 30, c = ca, v = 0.8 },
            { s = pathUT .. "chamber.ogg", t = 9 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_4.ogg", t = 32 / 60, c = ca },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.5, lhik = 0 },
            { t = 0.8, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },

    ["draw"] = {
        Source = "draw",
        MinProgress = 0.6,
		FireASAP = true,
        FireASAP = true,
        EventTable = {
            { s = pathUTC .. "raise.ogg", t = 0 / 30, c = ca, v = 0.8 },
        },
    },
    ["holster"] = {
        Source = "holster",
        MinProgress = 0.4,
        EventTable = {
            { s = pathUTC .. "rattle2.ogg", t = 0 / 30, c = ca, v = 0.8 },
        },
        IKTimeLine = { { t = 0, lhik = 1 } },
    },
    ["draw_empty"] = {
        Source = "draw_empty",
        MinProgress = 0.6,
        FireASAP = true,
        EventTable = {
            { s = pathUTC .. "raise.ogg", t = 0 / 30, c = ca, v = 0.8 },
        },
    },
    ["holster_empty"] = {
        Source = "holster_empty",
        MinProgress = 0.4,
        EventTable = {
            { s = pathUTC .. "rattle2.ogg", t = 0 / 30, c = ca, v = 0.8 },
        },
        IKTimeLine = { { t = 0, lhik = 1 } },
    },

    ["fire"] = {
        Source = {"fire_01","fire_02","fire_03"},
        ShellEjectAt = 0.01,
        IKTimeLine = { { t = 0, lhik = 1 } },
        EventTable = { { s = mechh, t = 0 } },
    },
    ["fire_empty"] = {
        Source = "fire_empty",
        ShellEjectAt = 0.01,
        IKTimeLine = { { t = 0, lhik = 1 } },
        EventTable = { { s = pathAR .. "mech_last.wav", t = 0 } },
    },
	
	["bash"] = {
        Source = "melee",
		IKTimeLine = { { t = 0, lhik = 1 } },
    },
	
	["bash_empty"] = {
        Source = "melee_empty",
		IKTimeLine = { { t = 0, lhik = 1 } },
    },

    -- Reloads --

    ["reload"] = {
        Source = "reload",
        MinProgress = 0.85,
        PeekProgress = 0.775,
        RefillProgress = 0.6,
        FireASAP = true,
        -- Mult = 1.1,
        EventTable = {
            { s = pathUTC .. "magpouch.ogg", t = 4 / 30, v = 0.4 },
            { s = pathUTC .. "movement-rifle-04.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUT .. "magout.ogg", t = 5 / 30, c = ca, v = 1 },
			{ s = pathUT .. "maghit.ogg", t = 18 / 30, c = ca, v = 1 },
            { s = pathUT .. "magin.ogg", t = 24 / 30 - 0.25, c = ca, v = 1 },
            { s = pathUTC .. "cloth_4.ogg", t = 25 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_4.ogg", t = 32 / 30 - 0.07, c = ca, v = 0.3 },

            {hide = 0, t = 0},
            {hide = 1, t = 0.33},
            {hide = 0, t = 0.45}
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.6, lhik = 0 },
            { t = 0.85, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },
    ["reload_empty"] = {
        Source = "reload_empty",
        MinProgress = 0.9,
        PeekProgress = 0.775,
        RefillProgress = 0.65,
        FireASAP = true,
        -- Mult = 1.1,
        EventTable = {
            { s = pathUTC .. "magpouch.ogg", t = 4 / 30, v = 0.4 },
            { s = pathUTC .. "movement-rifle-04.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUT .. "magout.ogg", t = 5 / 30, c = ca, v = 0.8 },
			{ s = pathUT .. "maghit.ogg", t = 18 / 30, c = ca, v = 1 },
            { s = pathUT .. "magin.ogg", t = 24 / 30 - 0.25, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_1.ogg", t = 25 / 30, c = ca, v = 0.8 },
            { s = pathUT .. "chback.ogg", t = 37 / 30, c = ca, v = 0.3 },
            { s = pathUT .. "boltdrop.ogg", t = 43 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_4.ogg", t = 42 / 30 - 0.07, c = ca, v = 0.3 },

            {hide = 0, t = 0},
            {hide = 1, t = 0.33},
            {hide = 0, t = 0.45}
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.7, lhik = 0 },
            { t = 0.92, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },

    ["reload_20"] = {
        Source = "reload20",
        MinProgress = 0.85,
        PeekProgress = 0.775,
        RefillProgress = 0.6,
        FireASAP = true,
        -- Mult = 1.1,
        EventTable = {
            { s = pathUTC .. "magpouch.ogg", t = 4 / 30, v = 0.4 },
            { s = pathUTC .. "movement-rifle-04.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUT .. "magout.ogg", t = 3 / 30, c = ca, v = 0.8 },
			{ s = pathUT .. "maghit.ogg", t = 18 / 30, c = ca, v = 1 },
            { s = pathUT .. "magin.ogg", t = 24 / 30 - 0.25, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_4.ogg", t = 25 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_4.ogg", t = 32 / 30 - 0.07, c = ca, v = 0.3 },

            {hide = 0, t = 0},
            {hide = 1, t = 0.34},
            {hide = 0, t = 0.42}
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.6, lhik = 0 },
            { t = 0.85, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },
    ["reload_empty_20"] = {
        Source = "reload_empty20",
        MinProgress = 0.9,
        PeekProgress = 0.775,
        RefillProgress = 0.65,
        FireASAP = true,
        -- Mult = 1.1,
        EventTable = {
            { s = pathUTC .. "magpouch.ogg", t = 4 / 30, v = 0.4 },
            { s = pathUTC .. "movement-rifle-04.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUT .. "magout.ogg", t = 3 / 30, c = ca, v = 0.8 },
			{ s = pathUT .. "maghit.ogg", t = 16 / 30, c = ca, v = 1 },
            { s = pathUT .. "magin.ogg", t = 22 / 30 - 0.25, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_1.ogg", t = 25 / 30, c = ca, v = 0.8 },
            { s = pathUT .. "chback.ogg", t = 33 / 30, c = ca, v = 0.3 },
            { s = pathUT .. "boltdrop.ogg", t = 38 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_4.ogg", t = 40 / 30 - 0.07, c = ca, v = 0.3 },

            {hide = 0, t = 0},
            {hide = 1, t = 0.34},
            {hide = 0, t = 0.42}
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.7, lhik = 0 },
            { t = 0.95, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },

    ["reload_40"] = {
        Source = "reload40",
        MinProgress = 0.85,
        PeekProgress = 0.775,
        RefillProgress = 0.6,
        FireASAP = true,
        -- Mult = 1.1,
        EventTable = {
            { s = pathUTC .. "magpouch.ogg", t = 4 / 30, v = 0.4 },
            { s = pathUTC .. "movement-rifle-04.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUT .. "magout.ogg", t = 7 / 30, c = ca, v = 0.8 },
            { s = pathUT .. "magin.ogg", t = 26 / 30 - 0.25, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_4.ogg", t = 31 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_4.ogg", t = 37 / 30 - 0.07, c = ca, v = 0.3 },

            {hide = 0, t = 0},
            {hide = 1, t = 0.33},
            {hide = 0, t = 0.45}
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.7, lhik = 0 },
            { t = 0.95, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },
    ["reload_empty_40"] = {
        Source = "reload_empty40",
        MinProgress = 0.9,
        PeekProgress = 0.775,
        RefillProgress = 0.7,
        FireASAP = true,
        -- Mult = 1.1,
        EventTable = {
            { s = pathUTC .. "magpouch.ogg", t = 4 / 30, v = 0.4 },
            { s = pathUTC .. "movement-rifle-04.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUT .. "magout.ogg", t = 7 / 30, c = ca, v = 0.8 },
            { s = pathUT .. "magin.ogg", t = 26 / 30 - 0.25, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_1.ogg", t = 31 / 30, c = ca, v = 0.8 },
            { s = pathUT .. "chback.ogg", t = 49 / 30, c = ca, v = 0.3 },
            { s = pathUT .. "boltdrop.ogg", t = 55 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_4.ogg", t = 52 / 30 - 0.07, c = ca, v = 0.3 },

            {hide = 0, t = 0},
            {hide = 1, t = 0.33},
            {hide = 0, t = 0.45}
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.8, lhik = 0 },
            { t = 0.9, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },

    -- Inspecc --

    ["inspect"] = {
        Source = {"inspect"},
        EventTable = {
            { s = pathUTC .. "cloth_1.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-02.ogg", t = 5 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_2.ogg", t = 70 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-04.ogg", t = 75 / 30, c = ca, v = 0.8 },
            { s = pathUT .. "chback.ogg", t = 94 / 30, c = ca, v = 1 },
            { s = pathUT .. "chamber.ogg", t = 121 / 30, c = ca, v = 1 },
            { s = pathUTC .. "cloth_3.ogg", t = 122 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-03.ogg", t = 130 / 30, c = ca, v = 0.8 },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.65, lhik = 0 },
            { t = 0.85, lhik = 0 },
            { t = 1, lhik = 1 },
        },
    },
    ["inspect_empty"] = {
        Source = {"inspect_empty"},
        EventTable = {
            { s = pathUTC .. "cloth_1.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-02.ogg", t = 5 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_2.ogg", t = 70 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-04.ogg", t = 75 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_3.ogg", t = 100 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-03.ogg", t = 110 / 30, c = ca, v = 0.8 },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.65, lhik = 0 },
            { t = 0.85, lhik = 0 },
            { t = 1, lhik = 1 },
        },
    },
    -- Firemodee --

    ["firemode_1"] = {
        Source = "modeswitch",
        EventTable = {
            { s = ")uplp_urban_temp/ar15/selector-06.ogg", t = 0 },
        }
    },
    ["firemode_2"] = {
        Source = "modeswitch",
        EventTable = {
            { s = ")uplp_urban_temp/ar15/selector-01.ogg", t = 0 },
        }
    },

    ["toggle"] = {
        Source = "modeswitch",
        EventTable = thetoggle
    },
    ["switchsights"] = {
        Source = "modeswitch",
        EventTable = thetoggle
    },
    ["toggle_empty"] = {
        Source = "modeswitch_empty",
        EventTable = thetoggle
    },
	["enter_bipod"] = {
        Source = "modeswitch",
    },
	
	["exit_bipod"] = {
        Source = "modeswitch",
	},
	
	["enter_bipod_empty"] = {
        Source = "modeswitch_empty",
    },
	
    ["exit_bipod_empty"] = {
        Source = "modeswitch_empty",
	},
	
    ["switchsights_empty"] = {
        Source = "modeswitch_empty",
        EventTable = thetoggle
    },

}

---- Attachments
SWEP.Hook_ModifyBodygroups = function(wep, data)
    local eles = data.elements
    local mdl = data.model

    local grip = eles["uplp_grip_used"]
	local carb = eles["uplp_signalis_type89_bar_carbine"]
	
	    if eles["uplp_signalis_type89_laser"] then
        if carb then mdl:SetBodygroup(5, 2) 
        else mdl:SetBodygroup(5, 1) end
    end

    if wep:GetBipod() and (!grip) then
            mdl:SetBodygroup(4, 2)
    end

end

SWEP.Hook_ModifyElements = function(wep, eles)
    if wep:GetBipod() then
        eles["extralhik"] = true
    end

    return eles
end


SWEP.AttachmentElements = {
    -- Barrel / Handguard
	    ["uplp_signalis_type89_bar_carbine"] =  { Bodygroups = { { 1, 1 } },
    AttPosMods = {
        [2] = { Pos = Vector(0.043830, 1.229688, 17.524128), },
        [3] = { Pos = Vector(0, 0.199748, 16.028526), }} },
		
		["uplp_signalis_type89_bar_sawn"] =  { Bodygroups = { { 1, 2 } } },

    -- Stocks
    ["uplp_signalis_type89_stock_fixed"] =  { Bodygroups = { { 2, 1 } } },
    ["uplp_signalis_type89_stock_para"] =  { Bodygroups = { { 2, 2 } } },

    -- mag
    ["uplp_signalis_type89_mag_20"] =  { Bodygroups = { { 3, 1 } } },
	["uplp_signalis_type89_mag_22"] =  { Bodygroups = { { 3, 2 } } },
--    ["uplp_ar18_mag_40"] =  { Bodygroups = { { 4, 2 } } },
    ["uplp_signalis_type89_bipod"] =  { Bodygroups = { { 4, 1 } } },
	["uplp_signalis_type89_laser"] =  { Bodygroups = { { 5, 1 } } },

    ["uplp_optic_used"] =  { Bodygroups = { { 6, 1 } } },
--    ["uplp_tac_used"] =  { Bodygroups = { { 6, 1 } } },
}

SWEP.AttachmentTableOverrides = {
     ["uplp_signalis_grip_pistol"] = {
         ModelBodygroups = "1",
		 ModelOffset = Vector(0, -1.2, 0)
     }
}

local defatt = "arc9/def_att_icons/"
local defatt2 = "entities/uplp_attachements/def/"

SWEP.Attachments = {
    {
        PrintName = ARC9:GetPhrase("uplp_category_optic"),
        Category = {"uplp_optic_micro", "uplp_optic_mid", "uplp_signalis_optic_mid"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        DefaultIcon = Material(defatt .. "optic.png", "mips smooth"),
        Bone = "body",
        Pos = Vector(0.044, -0.4, 3.25),
        Ang = Angle(90, 90, 180),
		RejectAttachments = {
        ["uplp_optic_compm4"] = true,
        },
        -- RequireElements = {"use_optics"},
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_muzzle"),
        Category = {"uplp_signalis_muzzle_rifle", "uplp_muzzle"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0.043830, 1.229688, 20.948826),
        Ang = Angle(90, 0, -90),
		ExcludeElements = {"uplp_signalis_type89_bar_sawn"},
        -- Installed = "uplp_fal_muz_long",
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_tactical"),
        Category = {"uplp_signalis_type89_tac"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
		ExcludeElements = {"uplp_signalis_type89_bar_sawn"},
        Pos = Vector(0, 0.199748, 19.453197),
        Ang = Angle(90, 90, -90), --(90, 90, -90)
        Icon_Offset = Vector(0, 0, 0),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_barrel"),
        Category = "uplp_signalis_type89_barrel",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        DefaultIcon = Material(defatt .. "barrel.png", "mips smooth"),
        Bone = "body",
		Installed = "uplp_signalis_type89_bar_long",
        Integral = "uplp_signalis_type89_bar_long",
        Pos = Vector(0, 0.5, 17),
        Ang = Angle(90, 90, 180),
        Icon_Offset = Vector(-6.5, 0, -0.5),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_grip"),
        Category = {"uplp_signalis_grip_vert","uplp_grip_vert"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        DefaultIcon = Material(defatt2 .. "grip.png", "mips smooth"),
        Bone = "body",
        Pos = Vector(0.045, 1.92, 9.2),
        Ang = Angle(90, 90, 178),
    },
	    {
        PrintName = ARC9:GetPhrase("uplp_category_bipod"),
        Category = "uplp_signalis_type89_bipod",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        DefaultIcon = Material(defatt .. "bipod.png", "mips smooth"),
        Bone = "body",
        Pos = Vector(0, 1.5, 17.65),
        Ang = Angle(90, 90, 180),
        ExcludeElements = {"uplp_grip_used", "uplp_signalis_type89_bar_carbine", "uplp_signalis_type89_bar_sawn"},
        -- MergeSlots = {3},
        -- Hidden = true,
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_backup"),
        Category = {"uplp_signalis_type89_extra"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0, 0.5, 14),
        Ang = Angle(90, 90, 180),
        RequireElements = {"extralhik"},
        Installed = "uplp_signalis_type89_extralhik",
        Integral = "uplp_signalis_type89_extralhik",
        Hidden = true,
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_magazine"),
        Category = {"uplp_signalis_type89_mag"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        DefaultIcon = Material(defatt2 .. "armag.png", "mips smooth"),
        Bone = "body",
        Pos = Vector(0, 5, 5),
        Ang = Angle(90, 90, 180),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_stock"),
        Category = "uplp_signalis_type89_stock",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        DefaultIcon = Material(defatt2 .. "akstock.png", "mips smooth"),
        Bone = "body",
        Pos = Vector(0, 1.5, -5.25),
        Ang = Angle(90, 90, 180),
        Installed = "uplp_signalis_type89_stock_fixed",
    },



    -- Cosmetic shit
    {
        PrintName = ARC9:GetPhrase("uplp_category_charm"),
        Category = "charm",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0.7, 1.25, 5),
        Ang = Angle(90, 0, -90),
    },


    {
        PrintName = ARC9:GetPhrase("uplp_category_sticker") .. " A",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/type89_1.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(1, 1, 3),
        Ang = Angle(90, 90, 180),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_sticker") .. " B",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/type89_2.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(1, 1 + 1.5, 0.7),
        Ang = Angle(90, 90, 180),
    },
}

SWEP.HookP_NameChange = function(self, name)
    local att = self:GetElements()

    if att["uplp_signalis_type89_stock_para"] then
        name = ARC9:GetPhrase("uplp_weapon_signalis_type89f")
    end

    if att["uplp_signalis_type89_mag_22"] then
        name = ARC9:GetPhrase("uplp_weapon_signalis_type89mp")
    end

    return name
end

-- edits to make bipod network gun atts, bipod forces new attachment for new lhik

function SWEP:EnterBipod()
    if self:GetBipod() then return end

    self:SetBipod(true)
    local soundtab1 = {
        name = "enterbipod",
        sound = self:RandomChoice(self:GetProcessedValue("EnterBipodSound", true))
    }
    self:PlayTranslatedSound(soundtab1)
    self:PlayAnimation(self.SightIsAlsoBipodAnims and "enter_sights" or "enter_bipod", 1, true)
    self:SetEnterBipodTime(CurTime())

    local owner = self:GetOwner()

    self:SetBipodAng(owner:EyeAngles())
    self:SetBipodPos(owner:EyePos() + (owner:EyeAngles():Forward() * 4) - Vector(0, 0, 2))

    self:ExitSights()


    -- our change
    self:SendWeapon()
end

function SWEP:ExitBipod(force)
    if !self:GetBipod() then return end

    self:SetBipod(false)
    local soundtab1 = {
        name = "exitbipod",
        sound = self:RandomChoice(self:GetProcessedValue("ExitBipodSound", true))
    }
    self:PlayTranslatedSound(soundtab1)
    self:SetEnterBipodTime(CurTime())

    self:PlayAnimation(self.SightIsAlsoBipodAnims and "exit_sights" or "exit_bipod", 1, true)

    self:CancelReload()

    self:ExitSights()


    -- our change
    self:SendWeapon()
end