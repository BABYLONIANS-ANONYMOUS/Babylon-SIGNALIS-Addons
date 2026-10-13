AddCSLuaFile()
SWEP.Base = "arc9_uplp_base"
SWEP.Category = "ARC9 - Poly Arms (Signalis)"
SWEP.Spawnable = true

---- FUNDAMENTALS

SWEP.Slot = 1 -- Which slot the weapon is in; starts at 0
SWEP.SlotPos = 3

---- Name, Description, Class, Category and Trivia
SWEP.PrintName = ARC9:GetPhrase("uplp_weapon_signalis_glock")
SWEP.Description = ARC9:GetPhrase("uplp_weapon_signalis_glock_desc")

SWEP.Class = ARC9:GetPhrase("uplp_class_weapon_pistol") -- In the Customization Menu
SWEP.SubCategory = ARC9:GetPhrase("uplp_category_weapon_signalis_noncanon") -- In the Spawnmenu

SWEP.Trivia = {
    [ ARC9:GetPhrase( "uplp_realname" ) ] = ARC9:GetPhrase("uplp_weapon_signalis_glock_real"),

    [ ARC9:GetPhrase( "uplp_manufacturer" ) ] = ARC9:GetPhrase( "uplp_weapon_signalis_manufacturer" ),
    [ ARC9:GetPhrase( "uplp_caliber" ) ] = ARC9:GetPhrase( "uplp_caliber_signalis_8mm"),
    [ ARC9:GetPhrase( "uplp_mechanism" ) ] = ARC9:GetPhrase( "uplp_mechanism_glockwtf"),
    [ ARC9:GetPhrase( "uplp_country" ) ] = ARC9:GetPhrase( "uplp_country_eusan" ),
    [ ARC9:GetPhrase( "uplp_year" ) ] = string.format( ARC9:GetPhrase("uplp_year_present"), "???" ),
}

SWEP.Credits = {
    [ ARC9:GetPhrase( "uplp_lua" ) ] = "Moka, UMP45, Shootnstar",
    [ ARC9:GetPhrase( "uplp_assets" ) ] = "TastyTony, rose-engine, kazuiin_, Shootnstar",
    [ ARC9:GetPhrase( "uplp_animations" ) ] = "Urban Decay",
    [ ARC9:GetPhrase( "uplp_sounds" ) ] = "rose-engine, Firearms: Source",
    [ ARC9:GetPhrase( "uplp_general" ) ] = "UMP45, Shootnstar",
}

SWEP.StandardPresets = {
}

---- Muzzle Effects, Shell Effects, Camera
SWEP.MuzzleParticle = "muzzleflash_pistol"
SWEP.MuzzleEffectQCA = 1

SWEP.TracerColor = Color(208, 105, 44)
SWEP.TracerNum = 1
SWEP.TracerSize = 1

SWEP.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_8mm.mdl"
SWEP.ShellScale = 1
SWEP.ShellPitch = 180
SWEP.ShellSounds = {
    "uplp_urban_temp/signalis_shells/smg2_casing.wav",
	"uplp_urban_temp/signalis_shells/smg2_casing.wav",
	"uplp_urban_temp/signalis_shells/smg2_casing.wav",
	"uplp_urban_temp/signalis_shells/smg2_casing.wav",
	"uplp_urban_temp/signalis_shells/smg2_casing.wav",
	"uplp_urban_temp/signalis_shells/smg2_casing.wav",
}

SWEP.CaseEffectQCA = 2
SWEP.CamQCA = 4
SWEP.CamOffsetAng = Angle(0, 0, 90)

---- View & Worldmodel
SWEP.ViewModel = "models/weapons/arc9/signalis/c_uplp_signalis_glock.mdl"
SWEP.WorldModel = "models/weapons/arc9/w_uplp_deagle.mdl"

SWEP.MirrorVMWM = true
SWEP.NoTPIKVMPos = true
-- SWEP.TPIKParentToSpine4 = true
-- SWEP.WorldModelMirror = "models/weapons/arc9/c_uplp_deagle.mdl"
SWEP.WorldModelOffset = {
    Pos = Vector(-14, 2, -6.6),
    Ang = Angle(0, -5, 180),
    TPIKPos = Vector(-16, 3, -2),
    TPIKAng = Angle(-7, 1, 180),
	TPIKPosSightOffset = Vector(4.5, -0.5, -5),
	TPIKPosReloadOffset = Vector(-2, -1, 1),
	TPIKAngReloadOffset = Angle(0, 0, 0),
    Scale = 1
}

SWEP.ViewModelFOVBase = 75

SWEP.BobSettingsMove =  {0.85, -0.45, 0.5,    0.9, -1.5, 1.15}
SWEP.BobSettingsSpeed = {0.9, 1, 0.92,    1, 0.92, 0.8}

SWEP.AnimShoot = ACT_HL2MP_GESTURE_RANGE_ATTACK_PISTOL
SWEP.AnimReload = ACT_HL2MP_GESTURE_RELOAD_MAGIC

---- Weapon Stats and Behaviour
-- Damage
SWEP.DamageMax = 19
SWEP.DamageMin = 10
SWEP.DamageType = DMG_BULLET

SWEP.BodyDamageMults = {
    [HITGROUP_HEAD] = 1.85,
    [HITGROUP_CHEST] = 1,
    [HITGROUP_STOMACH] = 0.9,
    [HITGROUP_LEFTARM] = 0.9,
    [HITGROUP_RIGHTARM] = 0.9,
    [HITGROUP_LEFTLEG] = 0.8,
    [HITGROUP_RIGHTLEG] = 0.8,
}

SWEP.Penetration = 20 -- Units of wood that can be penetrated
SWEP.ImpactForce = 5 -- How much kick things will have when hit

-- Range
SWEP.RangeMin = 6 / ARC9.HUToM
SWEP.RangeMax = 32 / ARC9.HUToM

-- Physical Bullets
SWEP.PhysBulletMuzzleVelocity = 625 * 39.37
SWEP.PhysBulletGravity = 1.5
SWEP.PhysBulletDrag = 1.5

-- Magazine Info
SWEP.Ammo = "8x22mm" -- What ammo type this gun uses.

SWEP.ChamberSize = 1
SWEP.ClipSize = 17

-- Recoil
SWEP.Recoil = 1.2
SWEP.RecoilUp = 1.2
SWEP.RecoilSide = 0.9

SWEP.RecoilRandomUp = 0.25
SWEP.RecoilRandomSide = 0.75

SWEP.RecoilRise = 12
SWEP.MaxRecoilBlowback = 0
SWEP.RecoilPunch = 0
SWEP.RecoilAutoControl = 1.15

SWEP.RecoilMultSights = 1.2
SWEP.RecoilMultCrouch = 0.75

-- Visual Recoil
SWEP.VisualRecoil = 1
SWEP.PhysicalVisualRecoil = true
SWEP.VisualRecoilMultSights = 0.5
SWEP.VisualRecoilCenter = Vector(2, 11, 2)
SWEP.VisualRecoilUp = 0.03 -- Vertical tilt
SWEP.VisualRecoilSide = -0.008 -- Horizontal tilt
SWEP.VisualRecoilRoll = 10 -- Roll tilt
SWEP.VisualRecoilPunch = 0.25 -- How far back visual recoil moves the gun
SWEP.VisualRecoilDampingConst = 80
SWEP.VisualRecoilSpringMagnitude = 0.44
SWEP.VisualRecoilPositionBumpUp = .25
SWEP.VisualRecoilMultRecoil = 1.25

SWEP.VisualRecoilMultHipFire = 1
SWEP.VisualRecoilUpHipFire = 0.55
SWEP.VisualRecoilSideHipFire = -0.1
SWEP.VisualRecoilRollHipFire = 20
SWEP.VisualRecoilDampingConstHipFire = 45
SWEP.VisualRecoilPositionBumpUpHipFire = .5

-- Accuracy and Spread
SWEP.Spread = 0.004
SWEP.SpreadAddHipFire = 0.012

SWEP.SpreadAddRecoil = 0.02
SWEP.SpreadAddMove = 0.005
SWEP.SpreadAddMidAir = 0.05

SWEP.SpreadMultSights = 1
SWEP.SpreadMultMove = 1

SWEP.RecoilDissipationRate = 4
SWEP.RecoilResetTime = 0.01
SWEP.RecoilPerShot = 0.2
SWEP.RecoilModifierCap = 1
SWEP.RecoilMax = 3

-- Weapon handling
SWEP.FreeAimRadius = 0
SWEP.SpeedMult = 1 -- Walk speed multiplier
SWEP.SpeedMultSights = 0.85 -- When aiming

SWEP.AimDownSightsTime = 0.16 -- Time it takes to fully enter ADS
SWEP.SprintToFireTime = 0.15 -- Time it takes to fully enter sprint

-- Shooting and Firemodes
SWEP.RPM = 1200 -- How fast gun shoot
SWEP.HeatCapacity = 60 * 1.5 -- For suppresors; how many shots for full heat With big silencer (Small silencers will make this number lower down to 70%)

SWEP.Num = 1 -- How many bullets shot at once

SWEP.Firemodes = {
    { 
		Mode = 3, -- 3-Shot
		RunawayBurst = true,
		RecoilAutoControlMult = 2,
		PostBurstDelay = 0.2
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

SWEP.NoFiremodeWhenEmpty = true

SWEP.ShootPitch = 90
SWEP.ShootVol = 110

-- HoldType Info

SWEP.OneHandedSprint = false
SWEP.SprintAng = Angle(2, 33, -7)
SWEP.SprintPos = Vector(3, -8.6, -10.5)
SWEP.HoldTypeSprint = "normal"

SWEP.HoldType = "revolver"
SWEP.HoldTypeHolstered = nil
SWEP.HoldTypeSights = "revolver"
SWEP.HoldTypeCustomize = "slam"
SWEP.HoldTypeNPC = nil

-- NPC Info
SWEP.NPCWeaponType = "weapon_pistol"
SWEP.NPCWeight = 60

-- Iron Sight and Sight Info
SWEP.IronSights = {
     Pos = Vector(-2.3, -4, 2.63),
     Ang = Angle(0, 0, 0),
     Magnification = 1.1,
     ViewModelFOV = 70,
}

SWEP.PeekPos = Vector(-2, -2, -5)
SWEP.PeekAng = Angle(0, 0, -50)

SWEP.PeekPosReloading = Vector(-2, -2, -5)
SWEP.PeekAngReloading = Angle(0, 0, -25)

SWEP.ActivePos = Vector(-0.6, -6.5, 1.25)
SWEP.ActiveAng = Angle(0, 0, -5.5)

SWEP.LaserAlwaysOnTargetInPeek = false


-- Customization Menu Info
SWEP.CustomizePos = Vector(18, 30, 4)
SWEP.CustomizeAng = Angle(90, 0, 0)
SWEP.CustomizeRotateAnchor = Vector(18, -1.93, -4)

SWEP.CustomizeSnapshotPos = Vector(0, 5, 0)
SWEP.CustomizeSnapshotFOV = 70

-- Dropped Magazine
SWEP.ShouldDropMag = false
SWEP.ShouldDropMagEmpty = true
SWEP.DropMagazineModel = "models/weapons/arc9/uplp/signalis/glock_mag_std.mdl"
SWEP.DropMagazineTime = 0.533
SWEP.DropMagazineQCA = 3
SWEP.DropMagazinePos = Vector(0, 0, 0)
SWEP.DropMagazineAng = Angle(90, 0, 0)
SWEP.DropMagazineVelocity = Vector(0, -44, -44)

---- Sounds

-- urbna!
local pathUT = ")uplp_urban_temp/57/"
local pathUTC = "uplp_urban_temp/common/"
local pathRZ = "uplp_urban_temp/mp5/"
local pathSG = "uplp_urban_temp/signalis_glock/"
local path75 = "uplp_urban_temp/signalis_cz75/"
local pathUTar57 = ")uplp_urban_temp/ar57/"

SWEP.ShootSound = {
    pathSG .. "glock-1.wav",
}

SWEP.ShootSoundSilenced = {
    pathUTar57 .. "fire-sup-01.wav",
    pathUTar57 .. "fire-sup-02.wav",
    pathUTar57 .. "fire-sup-03.wav",
}

SWEP.ShootSoundSilencedIndoor = SWEP.ShootSoundSilenced

SWEP.DistantShootSound = {
    pathUTC .. "9mmtails/fire-dist-9x19-pistol-ext-01.wav",
    pathUTC .. "9mmtails/fire-dist-9x19-pistol-ext-02.wav",
    pathUTC .. "9mmtails/fire-dist-9x19-pistol-ext-03.wav",
}
SWEP.DistantShootSoundIndoor = {
    pathUTC .. "9mmtails/fire-dist-9x19-pistol-int-01.wav",
    pathUTC .. "9mmtails/fire-dist-9x19-pistol-int-02.wav",
    pathUTC .. "9mmtails/fire-dist-9x19-pistol-int-03.wav",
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
    pathUTC .. "smg_pistol_magdrop_1.ogg",
    pathUTC .. "smg_pistol_magdrop_2.ogg",
    pathUTC .. "smg_pistol_magdrop_3.ogg",
    pathUTC .. "smg_pistol_magdrop_4.ogg",
}

local mechh = {
}

SWEP.DryFireSound = path75 .. "cz75_empty.wav"

---- Animations
-- HideBones, BulletBones, etc.
SWEP.ReloadHideBonesFirstPerson = true
SWEP.BulletBones = {
    [1] = "bullet_chamber",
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
	[32] = "bullet31",
    [33] = "bullet32",
	[34] = "bullet33",
}

SWEP.HideBones = {
    "glock_magb",
}

SWEP.ReloadHideBoneTables = {
    [1] = {
        "glock_magb",
    },
    [2] = {
    "glock_mag",
	"bullet1",
    "bullet2",
    "bullet3",
    "bullet4",
    "bullet5",
    "bullet6",
    "bullet7",
    "bullet8",
    "bullet9",
    "bullet10",
    "bullet11",
    "bullet12",
    "bullet13",
    "bullet14",
    "bullet15",
    "bullet16",
    "bullet17",
    "bullet18",
    "bullet19",
    "bullet20",
	"bullet21",
    "bullet22",
    "bullet23",
    "bullet24",
    "bullet25",
    "bullet26",
    "bullet27",
    "bullet28",
    "bullet29",
    "bullet30",
	"bullet31",
	"bullet32",
	"bullet33",
    },
	[3] = {
    "glock_mag",
	"glock_magb",
	"bullet1",
    "bullet2",
    "bullet3",
    "bullet4",
    "bullet5",
    "bullet6",
    "bullet7",
    "bullet8",
    "bullet9",
    "bullet10",
    "bullet11",
    "bullet12",
    "bullet13",
    "bullet14",
    "bullet15",
    "bullet16",
    "bullet17",
    "bullet18",
    "bullet19",
    "bullet20",
	"bullet21",
    "bullet22",
    "bullet23",
    "bullet24",
    "bullet25",
    "bullet26",
    "bullet27",
    "bullet28",
    "bullet29",
    "bullet30",
	"bullet31",
	"bullet32",
	"bullet33",
    }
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
        EventTable = {
            {hide = 1, t = 0},
        },
        -- Time = 0.1,
    },


    ["draw"] = {
        Source = "draw",
		MinProgress = 0.65,
		FireASAP = true,
        EventTable = {
            { s = "uplp_urban_temp/57/draw.ogg", t = 0 / 60, c = ca, v = 0.8 },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },
    ["holster"] = {
        Source = "holster",
        MinProgress = 0.5,
        EventTable = {
            { s = pathUTC .. "rattle2.ogg", t = 0 / 60, c = ca },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },

    ["draw_empty"] = {
        Source = "draw_empty",
		MinProgress = 0.65,
		FireASAP = true,
        EventTable = {
            { s = "uplp_urban_temp/57/draw.ogg", t = 0 / 60, c = ca, v = 0.8 },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },
    ["holster_empty"] = {
        Source = "holster_empty",
        MinProgress = 0.5,
        EventTable = {
            { s = pathUTC .. "rattle2.ogg", t = 0 / 60, c = ca },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },


    ["fire"] = {
        Source = "fire",
        -- Time = 1,
        ShellEjectAt = 0.01,
        EventTable = { { s = mech, t = 0, v = 0.6 } },
    },
    ["fire_empty"] = {
        Source = "fire_empty",
        -- Time = 1,
        ShellEjectAt = 0.01,
        EventTable = { { s = mech, t = 0, v = 0.99 } },
    },
	["fire_stock"] = {
        Source = "fire_stock",
        -- Time = 1,
        ShellEjectAt = 0.01,
        EventTable = { { s = mech, t = 0, v = 0.6 } },
    },
    ["fire_empty_stock"] = {
        Source = "fire_empty_stock",
        -- Time = 1,
        ShellEjectAt = 0.01,
        EventTable = { { s = mech, t = 0, v = 0.99 } },
    },

    -- Reloads --

    ["reload"] = {
        Source = "reload",
        MinProgress = 0.85,
		PeekProgress = 0.85,
		--RefillProgress = 0.6,
		Mult = 1,
		NoMagSwap = true,
		FireASAP = true,
        EventTable = {
            { s = pathUTC .. "pistol_rattle_2.ogg", t = 0 / 60, c = ca },
            { s = pathSG .. "glock_magout.wav", t = 23 / 60, c = ca },
            { s = pathUTC .. "magpouch_pull_small.ogg", t = 23 / 60, v = 0.6 },
			{ s = pathSG .. "glock_magin.wav", t = 48 / 60, c = ca },
            { s = pathUTC .. "magpouch_replace_small.ogg", t = 90 / 60, c = ca },
            {hide = 1, t = 0},
            {hide = 0, t = 0.2}
            --{hide = 2, t = 1.533}
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.2, lhik = 0 },
            { t = 0.65, lhik = 0 },
            { t = 1, lhik = 1 },
        },
    },
    ["reload_empty"] = {
        Source = "reload_empty",
        MinProgress = 0.95,
		PeekProgress = 0.85,
		RefillProgress = 0.7,
		Mult = 1.1,
		FireASAP = true,
        EventTable = {
            { s = pathUTC .. "pistol_rattle_2.ogg", t = 0 / 60, c = ca },
            { s = pathSG .. "glock_magout_empty.wav", t = 11 / 60, c = ca },
            { s = pathUTC .. "magpouch_pull_small.ogg", t = 23 / 60, v = 0.6 },
            { s = pathSG .. "glock_magin.wav", t = 50 / 60, c = ca },
            { s = pathSG .. "glock_sliderelease.wav", t = 58.5 / 60, c = ca },
            { s = pathUTC .. "magpouch_replace_small.ogg", t = 100 / 60, c = ca },
            {hide = 1, t = 0},
            {hide = 3, t = 0.533},
            {hide = 1, t = 0.6},
            {hide = 1, t = 2.333},
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.75, lhik = 0 },
            { t = 1, lhik = 1 },
        },
    },
	
	["reload_33"] = {
        Source = "reload_33",
        MinProgress = 0.85,
		PeekProgress = 0.85,
		--RefillProgress = 0.6,
		Mult = 1,
		NoMagSwap = true,
		FireASAP = true,
        EventTable = {
            { s = pathUTC .. "pistol_rattle_2.ogg", t = 0 / 60, c = ca },
            { s = pathSG .. "glock_magout.wav", t = 23 / 60, c = ca },
            { s = pathUTC .. "magpouch_pull_small.ogg", t = 23 / 60, v = 0.6 },
			{ s = pathSG .. "glock_magin.wav", t = 48 / 60, c = ca },
            { s = pathUTC .. "magpouch_replace_small.ogg", t = 90 / 60, c = ca },
            {hide = 1, t = 0},
            {hide = 0, t = 0.2}--,
            --{hide = 2, t = 1.533}
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.2, lhik = 0 },
            { t = 0.65, lhik = 0 },
            { t = 1, lhik = 1 },
        },
    },
    ["reload_empty_33"] = {
        Source = "reload_empty_33",
        MinProgress = 0.95,
		PeekProgress = 0.85,
		RefillProgress = 0.7,
		Mult = 1.1,
		FireASAP = true,
        EventTable = {
            { s = pathUTC .. "pistol_rattle_2.ogg", t = 0 / 60, c = ca },
            { s = pathSG .. "glock_magout_empty.wav", t = 11 / 60, c = ca },
            { s = pathUTC .. "magpouch_pull_small.ogg", t = 23 / 60, v = 0.6 },
            { s = pathSG .. "glock_magin.wav", t = 50 / 60, c = ca },
            { s = pathSG .. "glock_sliderelease.wav", t = 58.5 / 60, c = ca },
            { s = pathUTC .. "magpouch_replace_small.ogg", t = 100 / 60, c = ca },
            {hide = 1, t = 0},
            {hide = 3, t = 0.533},
            {hide = 1, t = 0.6},
            {hide = 1, t = 2.333},
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.75, lhik = 0 },
            { t = 1, lhik = 1 },
        },
    },

    -- Inspecc --
	
	["inspect"] = {
        Source = "inspect",
        EventTable = {
            { s = pathUTC .. "cloth_2.ogg", t = 0 / 30, c = ca },
            { s = pathUTC .. "movement-pistol-02.ogg", t = 32 / 30, c = ca },
            { s = pathUTC .. "cloth_4.ogg", t = 36 / 30, c = ca, v = 0.5 },
            { s = pathUTC .. "cloth_1.ogg", t = 77 / 30, c = ca },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.75, lhik = 0 },
            { t = 1, lhik = 1 },
        },
    },
    ["inspect_empty"] = {
        Source = "inspect_empty",
        EventTable = {
            { s = pathUTC .. "cloth_2.ogg", t = 0 / 30, c = ca },
            { s = pathUTC .. "movement-pistol-02.ogg", t = 32 / 30, c = ca },
            { s = pathUTC .. "cloth_4.ogg", t = 36 / 30, c = ca, v = 0.5 },
            { s = pathUTC .. "cloth_1.ogg", t = 77 / 30, c = ca },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.75, lhik = 0 },
            { t = 1, lhik = 1 },
        },
    },


    ["firemode_1"] = {
        Source = "select_semi",
        EventTable = {
            { s = pathUTC .. "movement-rifle-02.ogg", t = 0 / 30, c = ca, v = 0.2 },
            { s = "uplp_urban_temp/signalis_smg2/smg2_selector.wav", t = 5 / 30, c = ca, v = 0.8 },
        },
    },
    ["firemode_2"] = {
        Source = "select_burst",
        EventTable = {
            { s = pathUTC .. "movement-rifle-02.ogg", t = 0 / 30, c = ca, v = 0.2 },
            { s = "uplp_urban_temp/signalis_smg2/smg2_selector.wav", t = 5 / 30, c = ca, v = 0.8 },
        },
    },
	
	["toggle"] = {
        Source = "modeswitch",
        EventTable = thetoggle
    },
    ["toggle_empty"] = {
        Source = "modeswitch_empty",
        EventTable = thetoggle
    },

    ["switchsights"] = {
        Source = "modeswitch",
        EventTable = thetoggle
    },
    ["switchsights_empty"] = {
        Source = "modeswitch_empty",
        EventTable = thetoggle
    },
}

---- Attachments

SWEP.Hook_ModifyBodygroups = function(wep, data) ---------- I COULDNT FIGURE OUT POSEPARAMS FUCK MY STUPID BAKA LIFE
    local insemi = wep:GetValue("uplp_semi")
	local mdl = data.model
    if insemi then
            mdl:SetBodygroup(4, 1)
    end

end

SWEP.AttachmentTableOverrides = {
     ["uplp_signalis_laser_pistol"] = {
         ModelBodygroups = "1",
		 ModelOffset = Vector(0.9, 0, 0)
     }
}

SWEP.AttachmentElements = {
	-- Slide
    ["uplp_signalis_glock_bar_long"] =  { Bodygroups = { { 2, 1 }, { 3, 1 } } },
	["uplp_signalis_glock_bar_comp"] =  { Bodygroups = { { 2, 2 }, { 3, 2 } } },
	["uplp_signalis_glock_bar_thread"] =  { Bodygroups = { { 3, 3 } } },
	-- Magazine
    ["uplp_signalis_glock_mag_ext"] =  { Bodygroups = { { 1, 1 } } },
	-- Stock
	["uplp_signalis_glock_stock"] =  { Bodygroups = { { 5, 1 } } },
}
--
local defatt = "arc9/def_att_icons/"
local defatt2 = "entities/uplp_attachements/def/"

SWEP.Attachments = {
    {
        PrintName = ARC9:GetPhrase("uplp_category_barrel"),
        Category = {"uplp_signalis_glock_slide"},
		DefaultIcon = Material(defatt2 .. "deagbr.png", "mips smooth"),
        Bone = "glock_slide",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Pos = Vector(0, -0.1, 2),
        Ang = Angle(0, 0, 0),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_optic"),
        Category = {"uplp_optic_direct"},
        DefaultIcon = Material(defatt .. "optic.png", "mips smooth"),
        ExcludeElements = {"nooptic"},
        Bone = "glock_slide",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Pos = Vector(0, -0.45, 0),
        ExtraSightDistance = 3,
        Ang = Angle(90, 90, 180),
        Scale = 1
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_muzzle"),
        Category = {"uplp_signalis_muzzle"},
        ExcludeElements = {"nomuz"},
		RequireElements = {"uplp_signalis_glock_threadbarrel"},
        Bone = "glock_flash",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		MergeSlots = {4},
        Pos = Vector(-0.005496, 0.056439, 0.267534),
        Ang = Angle(90, -90, 180),
        Scale = 1
    },
	{
        PrintName = "",
        Category = {"uplp_muzzle_pistol"},
        ExcludeElements = {"nomuz"},
		RequireElements = {"uplp_signalis_glock_threadbarrel"},
        Bone = "glock_flash",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		Hidden = true,
        Pos = Vector(-0.005496, 0.056439, 0.267534),
        Ang = Angle(90, 90, 180),
        Scale = 1
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_tactical"),
        Category = {"uplp_signalis_glock_tac"},
        Bone = "glock_parent",
		ExcludeElements = {
		"uplp_signalis_8mm_supp",
		"uplp_signalis_10mm_supp",
		"uplp_muzzle_heavypistolsup",
		"uplp_muzzle_lightsup",
		"uplp_muzzle_modernsup",
		"uplp_muzzle_shortsup"
		},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Pos = Vector(0, -1.2, 6.25),
		Icon_Offset = Vector (0, 0, 0),
        Ang = Angle(90, 90, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_tactical"),
        Category = {"uplp_signalis_tactical_pistol"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "glock_parent",
        Pos = Vector(0, -0.1, 5),
        Ang = Angle(90, -90, 0),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_magazine"),
        Category = {"uplp_signalis_glock_mag"},
        ExcludeElements = {"nomag"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "glock_mag",
        Pos = Vector(0, -1, -0.8),
        Ang = Angle(90, 90, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_internals"),
        Category = {"uplp_signalis_glock_action"},
        DefaultIcon = Material(defatt2 .. "trigger.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "glock_slide",
        Pos = Vector(0, 0, -1.1),
        Ang = Angle(90, 90, 180),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_stock"),
        Category = {"uplp_signalis_glock_stock"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "glock_parent",
        Pos = Vector(0, 2, -2.5),
        Ang = Angle(90, -90, 0),
    },

    -- Cosmetic shit
    {
        PrintName = ARC9:GetPhrase("uplp_category_charm"),
        Category = "charm",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "glock_parent",
        Pos = Vector(0.325, -0.05, 3.45),
        Ang = Angle(90, 0, -90),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_sticker") .. " A",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/glock_1.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "glock_slide",
        Pos = Vector(0, 0, -2.1),
        Ang = Angle(90, 90, 180),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_sticker") .. " B",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/glock_2.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "glock_parent",
        Pos = Vector(0.5, 2, -0.5),
        Ang = Angle(90, 90, 180),
    },
}