AddCSLuaFile()
SWEP.Base = "arc9_uplp_base"
SWEP.Category = "ARC9 - Poly Arms (Signalis)"
SWEP.Spawnable = true

---- FUNDAMENTALS

SWEP.Slot = 1 -- Which slot the weapon is in; starts at 1
SWEP.SlotPos = 2

---- Name, Description, Class, Category and Trivia
SWEP.PrintName = ARC9:GetPhrase("uplp_weapon_signalis_cz75")
SWEP.Description = ARC9:GetPhrase("uplp_weapon_signalis_cz75_desc")

SWEP.Class = ARC9:GetPhrase("uplp_class_weapon_pistol") -- In the Customization Menu
SWEP.SubCategory = ARC9:GetPhrase("uplp_category_weapon_pistol") -- In the Spawnmenu

SWEP.Trivia = {
    [ ARC9:GetPhrase( "uplp_realname" ) ] = ARC9:GetPhrase("uplp_weapon_signalis_cz75_real"),

    [ ARC9:GetPhrase( "uplp_manufacturer" ) ] = ARC9:GetPhrase( "uplp_weapon_signalis_manufacturer" ),
    [ ARC9:GetPhrase( "uplp_caliber" ) ] = ARC9:GetPhrase( "uplp_caliber_signalis_10mm"),
    [ ARC9:GetPhrase( "uplp_mechanism" ) ] = ARC9:GetPhrase( "uplp_mechanism_shortrecoil") .. " / " .. ARC9:GetPhrase( "uplp_mechanism_lockedbreech" ),
	--ARC9:GetPhrase( "uplp_mechanism_doubleactionsingleaction"), --real mechanism, but ingame manual for pistol says otherwise
	[ ARC9:GetPhrase( "uplp_country" ) ] = ARC9:GetPhrase( "uplp_country_eusan" ),
    [ ARC9:GetPhrase( "uplp_year" ) ] = string.format( ARC9:GetPhrase("uplp_year_present"), "??? / 1998" ),
}

SWEP.Credits = {
    [ ARC9:GetPhrase( "uplp_lua" ) ] = "Moka, 8Z, UMP45, Shootnstar",
    [ ARC9:GetPhrase( "uplp_assets" ) ] = "rose-engine, th30, Shootnstar",
    [ ARC9:GetPhrase( "uplp_animations" ) ] = "Partexedd",
    [ ARC9:GetPhrase( "uplp_sounds" ) ] = "rose-engine, New World Interactive",
    [ ARC9:GetPhrase( "uplp_general" ) ] = "UMP45, Shootnstar",
}

SWEP.StandardPresets = {

}

---- Muzzle Effects, Shell Effects, Camera
SWEP.MuzzleParticle = "muzzleflash_pistol"
SWEP.MuzzleEffectQCA = 5

SWEP.TracerNum = 1
SWEP.TracerSize = 1
SWEP.TracerColor = Color(208, 105, 44)

SWEP.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_10mm.mdl"
SWEP.ShellScale = 1
SWEP.ShellPitch = 0
SWEP.ShellSounds = {
    "uplp_urban_temp/signalis_shells/cz75_casing.wav",
	"uplp_urban_temp/signalis_shells/cz75_casing.wav",
	"uplp_urban_temp/signalis_shells/cz75_casing.wav",
	"uplp_urban_temp/signalis_shells/cz75_casing.wav",
	"uplp_urban_temp/signalis_shells/cz75_casing.wav",
	"uplp_urban_temp/signalis_shells/cz75_casing.wav",
}
SWEP.NoShellEjectManualAction = true
SWEP.ManualActionNoLastCycle = true

SWEP.CaseEffectQCA = 2
SWEP.CamQCA = 3
SWEP.CamOffsetAng = Angle(0, 0, 90)

---- View & Worldmodel
SWEP.ViewModel = "models/weapons/arc9/signalis/c_uplp_signalis_cz75.mdl"
SWEP.WorldModel = "models/weapons/arc9/w_uplp_fn57.mdl"

SWEP.MirrorVMWM = true
SWEP.NoTPIKVMPos = true
-- SWEP.TPIKParentToSpine4 = true
-- SWEP.WorldModelMirror = "models/weapons/arc9/c_uplp_deagle.mdl"
SWEP.WorldModelOffset = {
    Pos = Vector(-9, 2.5, -5),
    Ang = Angle(0, 0, 180),
    TPIKPos = Vector(-16, 3, -2),
    TPIKAng = Angle(-7, 1, 180),
	TPIKPosSightOffset = Vector(7.5, -0.5, -5),
	TPIKPosReloadOffset = Vector(1, -1, 1),
	TPIKAngReloadOffset = Angle(0, 0, 0),
    Scale = 1
}

SWEP.ViewModelFOVBase = 75

SWEP.BobSettingsMove =  {0.85, -0.45, 0.5,    0.9, -1.5, 1.15}
SWEP.BobSettingsSpeed = {0.9, 1, 0.92,    1, 0.92, 0.8}

SWEP.AnimShoot = ACT_HL2MP_GESTURE_RANGE_ATTACK_AR2
SWEP.AnimReload = ACT_HL2MP_GESTURE_RELOAD_MAGIC
SWEP.NonTPIKAnimReload = ACT_HL2MP_GESTURE_RELOAD_PISTOL

---- Weapon Stats and Behaviour
-- Damage
SWEP.DamageMax = 32
SWEP.DamageMin = 20
SWEP.DamageType = DMG_BULLET

SWEP.BodyDamageMults = {
    [HITGROUP_HEAD] = 2,
    [HITGROUP_CHEST] = 1.1,
    [HITGROUP_STOMACH] = 1,
    [HITGROUP_LEFTARM] = 1,
    [HITGROUP_RIGHTARM] = 1,
    [HITGROUP_LEFTLEG] = 0.8,
    [HITGROUP_RIGHTLEG] = 0.8,
}

SWEP.Penetration = 22 -- Units of wood that can be penetrated
SWEP.ImpactForce = 8 -- How much kick things will have when hit

-- Range
SWEP.RangeMin = 10 / ARC9.HUToM
SWEP.RangeMax = 35 / ARC9.HUToM

-- Physical Bullets
SWEP.PhysBulletMuzzleVelocity = 395 * 39.37
SWEP.PhysBulletGravity = 1.5
SWEP.PhysBulletDrag = 1.5

-- Magazine Info
SWEP.Ammo = "10x20mm" -- What ammo type this gun uses.

SWEP.ChamberSize = 1
SWEP.ClipSize = 10

-- Recoil
SWEP.Recoil 						  = 0.75
SWEP.RecoilUp						  = 1.7
SWEP.RecoilSide 					  = 0.9

SWEP.RecoilRandomUp 				  = 0.5
SWEP.RecoilRandomSide 				  = 0.75

SWEP.RecoilRise 					  = 12
SWEP.MaxRecoilBlowback 				  = 0
SWEP.RecoilPunch 					  = 0
SWEP.RecoilAutoControl 				  = 1.15

SWEP.RecoilMultSights 				  = 1
SWEP.RecoilMultCrouch 				  = 0.75

-- Visual Recoil
SWEP.UseVisualRecoil				  = true
SWEP.PhysicalVisualRecoil 		      = true
SWEP.VisualRecoil                     = 0.6
SWEP.VisualRecoilMultSights           = 1
SWEP.VisualRecoilCenter               = Vector(2, 11, 2)
SWEP.VisualRecoilUp                   = 0 -- Vertical tilt
SWEP.VisualRecoilSide                 = 0 -- Horizontal tilt
SWEP.VisualRecoilRoll                 = 12 -- Roll tilt
SWEP.VisualRecoilPunch                = 3 -- How far back visual recoil moves the gun
SWEP.VisualRecoilDampingConst         = 50
SWEP.VisualRecoilSpringMagnitude      = 0.44
SWEP.VisualRecoilPositionBumpUp       = .25

SWEP.VisualRecoilMultHipFire = 1
SWEP.VisualRecoilUpHipFire = 2
SWEP.VisualRecoilSideHipFire = -0.1
SWEP.VisualRecoilRollHipFire = 20
SWEP.VisualRecoilPunchHipFire = 2
SWEP.VisualRecoilDampingConstHipFire = 45
SWEP.VisualRecoilPositionBumpUpHipFire = .5

-- Accuracy and Spread
SWEP.Spread = 0.005
SWEP.SpreadAddHipFire = 0.012

SWEP.SpreadAddRecoil = 0.012
SWEP.SpreadAddMove = 0.006
SWEP.SpreadAddMidAir = 0.05

SWEP.SpreadMultSights = 1
SWEP.SpreadMultMove = 1

SWEP.RecoilDissipationRate = 3
SWEP.RecoilResetTime = 0.03
SWEP.RecoilPerShot = 1 / 3
SWEP.RecoilModifierCap = 1
SWEP.RecoilMax = 1

-- Weapon handling
SWEP.FreeAimRadius = 0
SWEP.Sway = 0.15
SWEP.SpeedMult = 1 -- Walk speed multiplier
SWEP.SpeedMultSights = 0.85 -- When aiming

SWEP.BarrelLength = 25

SWEP.AimDownSightsTime = 0.21
SWEP.SprintToFireTime = 0.18

-- Shooting and Firemodes
SWEP.RPM = 450 -- How fast gun shoot
SWEP.HeatCapacity = 50 * 2 -- For suppresors; how many shots for full heat With big silencer (Small silencers will make this number lower down to 70%)

SWEP.Num = 1 -- How many bullets shot at once

SWEP.Firemodes = {
    { Mode = 1 }, -- Semi
}

SWEP.ShootPitch = 90
SWEP.ShootVolume = 120

-- HoldType Info
SWEP.HoldType = "revolver"
SWEP.HoldTypeSprint = "normal"
SWEP.HoldTypeHolstered = nil
SWEP.HoldTypeSights = "revolver"
SWEP.HoldTypeCustomize = "slam"
SWEP.HoldTypeNPC = "pistol"

SWEP.OneHandedSprint = false
SWEP.SprintAng = Angle(2, 33, -7)
SWEP.SprintPos = Vector(4, -2.1, -9)
SWEP.HoldTypeSprint = "normal"

-- NPC Info
SWEP.NPCWeaponType = "weapon_357"
SWEP.NPCWeight = 60

-- Iron Sight and Sight Info
SWEP.IronSights = {
     Pos = Vector(-1.93, 0, 0.8),
     Ang = Angle(0, 0.1, 0),
     Magnification = 1.1,
     ViewModelFOV = 70,
}

SWEP.ActivePos = Vector(-0.2, 0, -0.5)
SWEP.ActiveAng = Angle(0, 0, -2.5)

SWEP.PeekPos = Vector(-0.5, 0, -3)
SWEP.PeekAng = Angle(0, 0, -40)

SWEP.PeekPosReloading = Vector(0.5, 0, -1)
SWEP.PeekAngReloading = Angle(0, 0.4, -5)

SWEP.LaserAlwaysOnTargetInPeek = false

-- Customization Menu Info
SWEP.CustomizePos = Vector(14, 30, 2.5)
SWEP.CustomizeAng = Angle(90, 0, 0)
SWEP.CustomizeRotateAnchor = Vector(15, -1.93, -3)

SWEP.CustomizeSnapshotPos = Vector(0, 5, 0)
SWEP.CustomizeSnapshotFOV = 70

-- Dropped Magazine
SWEP.ShouldDropMag = true
SWEP.ShouldDropMagEmpty = true
SWEP.DropMagazineModel = "models/weapons/arc9/uplp/signalis/cz75_mag_std.mdl"
SWEP.DropMagazineTime = 0.4 * 1.1
SWEP.DropMagazineQCA = 4
SWEP.DropMagazinePos = Vector(0, 0, 0)
SWEP.DropMagazineAng = Angle(180, 90, 0)
SWEP.DropMagazineVelocity = Vector(0, -40, 0)

---- Sounds

local path75 = "uplp_urban_temp/signalis_cz75/"
-- urbna!
local pathUT = "uplp_urban_temp/57/"
local pathUTC = "uplp_urban_temp/common/"
local path1911 = ")uplp_urban_temp/1911/"


SWEP.ShootSound = {
    path75 .. "cz75-1.wav",
    path75 .. "cz75-2.wav",
    path75 .. "cz75-3.wav",
    path75 .. "cz75-4.wav",
}

SWEP.ShootSoundSilenced = {
    path1911 .. "fire-9-sup-01.wav",
    path1911 .. "fire-9-sup-02.wav",
    path1911 .. "fire-9-sup-03.wav",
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

SWEP.DryFireSound = path75 .. "cz75_empty.wav"

---- Animations
-- HideBones, BulletBones, etc.
SWEP.BulletBones = {
    [1] = "round1",
	[2] = "round2",
	[3] = "round3",
	[4] = "round4",
	[5] = "round5",
	[6] = "round6",
	[7] = "round7",
	[8] = "round8",
	[9] = "round9",
	[10] = "round10",
}

SWEP.HideBones = {
    "magb",
}

SWEP.ReloadHideBoneTables = {
    [1] = {
        "round1",
		"round2",
		"round3",
		"round4",
		"round5",
		"round6",
		"round7",
		"round8",
		"round9",
		"round10",
    },
}

local mechh = {
    path1911 .. "mech-01.wav",
    path1911 .. "mech-02.wav",
    path1911 .. "mech-03.wav",
    path1911 .. "mech-04.wav",
}

local UTCrattle = {
    pathUTC .. "pistol_rattle_1.ogg",
    pathUTC .. "pistol_rattle_2.ogg",
    pathUTC .. "pistol_rattle_3.ogg",
    pathUTC .. "pistol_rattle_4.ogg",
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
	["enter_sprint"] = {
        Source = "entersprint",
        -- Time = 0.1,
    },
	["enter_sprint_empty"] = {
        Source = "entersprint_empty",
        -- Time = 0.1,
    },
	["idle_sprint"] = {
        Source = "idlesprint",
        -- Time = 0.1,
    },
	["idle_sprint_empty"] = {
        Source = "idlesprint_empty",
        -- Time = 0.1,
    },
	["exit_sprint"] = {
        Source = "exitsprint",
        -- Time = 0.1,
    },
	["exit_sprint_empty"] = {
        Source = "exitsprint_empty",
        -- Time = 0.1,
    },
    ["ready"] = {
        Source = "ready",
        Mult = 1,
        EventTable = {
            { s = pathUTC .. "raise.ogg", t = 0 / 60, c = ca, v = 0.6 },
            { s = path75 .. "cz75_boltback.wav", t = 9 / 60, c = ca, v = 0.8 },
            { s = path75 .. "cz75_boltforward.wav", t = 24 / 60, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_4.ogg", t = 24 / 60, c = ca, v = 0.6},
			{hide = 1, t = 0},
            {hide = 0, t = 0.2},
            {hide = 2, t = 1.44}
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.65, lhik = 0 },
            { t = 0.92, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },

    ["draw"] = {
        Source = "draw",
		MinProgress = 0.5,
		Mult = 1,
		FireASAP = true,
        EventTable = {
            { s = pathUT .. "draw.ogg", t = 0 / 60, c = ca, v = 0.6 },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.65, lhik = 0 },
            { t = 0.92, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },
    ["draw_empty"] = {
        Source = "draw_empty",
		MinProgress = 0.5,
		Mult = 0.75,
		FireASAP = true,
        EventTable = {
            { s = pathUT .. "draw.ogg", t = 0 / 60, c = ca, v = 0.6 },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.65, lhik = 0 },
            { t = 0.92, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },
    ["holster"] = {
        Source = "holster",
        MinProgress = 0.5,
		Mult = 0.75,
        EventTable = {
            {s = pathUTC .. "cloth_2.ogg", t = 0, c = ca, v = 0.6},
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.65, lhik = 0 },
            { t = 0.92, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },
    ["holster_empty"] = {
        Source = "holster_empty",
        MinProgress = 0.5,
        EventTable = {
            {s = pathUTC .. "cloth_2.ogg", t = 0},
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.65, lhik = 0 },
            { t = 0.92, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },


    ["fire"] = {
        Source = {"fire_01", "fire_02", "fire_03"},
        -- Time = 1,
        ShellEjectAt = 0.01,
        EventTable = { { s = mechh, t = 0, v = 0.3 } },
    },
	
	["fire_sil"] = {
        Source = "fire_sil",
		NoIdle = true,
    },
    ["fire_empty"] = {
        Source = "fire_empty",
        -- Time = 1,
        ShellEjectAt = 0.01,
        EventTable = { { s = mechh, t = 0, v = 0.3 } },
    },
	
	["cycle"] = {
        Source = "cycle",
        Mult = 1,
		MinProgress = 0.75,
        EventTable = {
            { s = pathUTC .. "raise.ogg", t = 0 / 60, c = ca, v = 0.6 },
			{ s = ")uplp_urban_temp/ar15/selector-06.ogg", t = 4 / 60 },
            { s = path75 .. "cz75_boltback.wav", t = 9 / 60, c = ca, v = 0.8 },
            { s = path75 .. "cz75_boltforward.wav", t = 24 / 60, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_4.ogg", t = 24 / 60, c = ca, v = 0.6 },
			{ s = ")uplp_urban_temp/ar15/selector-01.ogg", t =  47 / 60 },
			{hide = 1, t = 0},
            {hide = 0, t = 0.2},
            {hide = 2, t = 1.44},
			{shelleject = true, att = 2, t = 17 / 60 }
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.65, lhik = 0 },
            { t = 0.92, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },

    -- Reloads --

    ["reload"] = {
        Source = "reload",
        MinProgress = 0.95,
		PeekProgress = 0.75,
		RefillProgress = 0.6,
		FireASAP = true,
        Mult = 1.02,
        EventTable = {
            { s = pathUTC .. "pistol_rattle_2.ogg", t = 0 / 60, c = ca },
            { s = path75 .. "cz75_magout.wav", t = 4 / 60, c = ca },
            { s = path75 .. "cz75_magin.wav", t = 27 / 60, c = ca },
            { s = UTCrattle, t = 55 / 60, c = ca },
            {hide = 1, t = 0},
            {hide = 0, t = 0.2},
            {hide = 2, t = 1.44}
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.65, lhik = 0 },
            { t = 0.92, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },
    ["reload_empty"] = {
        Source = "reload_empty",
        MinProgress = 0.95,
		PeekProgress = 0.85,
		RefillProgress = 0.675,
		FireASAP = true,
        Mult = 1.02,
        EventTable = {
            { s = pathUTC .. "pistol_rattle_2.ogg", t = 0 / 60, c = ca },
            { s = path75 .. "cz75_magout.wav", t = 4 / 60, c = ca },
            { s = path75 .. "cz75_magin.wav", t = 27 / 60, c = ca },
            { s = path75 .. "cz75_boltforward.wav", t = 45 / 60, c = ca },
            { s = UTCrattle, t = 60 / 60, c = ca },

            -- {hide = 1, t = 0},
            -- {hide = 3, t = 0.66},
            -- {hide = 1, t = 0.8},
            -- {hide = 1, t = 2},
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.65, lhik = 0 },
            { t = 0.92, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },

    ["reload_ext"] = {
        Source = "reload_ext",
        MinProgress = 0.95,
		PeekProgress = 0.725,
		RefillProgress = 0.6,
		FireASAP = true,
        Mult = 1.05,
        EventTable = {
            { s = pathUTC .. "pistol_rattle_2.ogg", t = 0 / 60, c = ca },
            { s = path75 .. "cz75_magout.wav", t = 6 / 60, c = ca },
            { s = path75 .. "cz75_magin.wav", t = 37 / 60, c = ca },
            { s = UTCrattle, t = 60 / 60, c = ca },
            {hide = 1, t = 0},
            {hide = 0, t = 0.3},
            {hide = 2, t = 1.733}
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.65, lhik = 0 },
            { t = 0.92, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },
    ["reload_empty_ext"] = {
        Source = "reload_empty_ext",
        MinProgress = 0.95,
		PeekProgress = 0.8,
		RefillProgress = 0.675,
		FireASAP = true,
        Mult = 1.05,
        EventTable = {
            { s = pathUTC .. "pistol_rattle_2.ogg", t = 0 / 60, c = ca },
            { s = path75 .. "cz75_magout.wav", t = 6 / 60, c = ca },
            { s = path75 .. "cz75_magin.wav", t = 37 / 60, c = ca },
            { s = path75 .. "cz75_boltforward.wav", t = 55 / 60, c = ca },
            { s = UTCrattle, t = 65 / 60, c = ca },
            -- {hide = 1, t = 0},
            -- {hide = 3, t = 0.733},
            -- {hide = 1, t = 1.07},
            -- {hide = 1, t = 2.333},
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.65, lhik = 0 },
            { t = 0.92, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },

    -- Inspecc --

    ["inspect"] = {
        Source = "inspect",
        EventTable = {
            { s = pathUTC .. "cloth_2.ogg", t = 5 / 30, c = ca },
            { s = pathUTC .. "movement-pistol-02.ogg", t = 52 / 30, c = ca },
            { s = pathUTC .. "cloth_4.ogg", t = 56 / 30, c = ca, v = 0.5 },
            { s = pathUTC .. "cloth_1.ogg", t = 92 / 30, c = ca },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.65, lhik = 0 },
            { t = 0.99, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },
    ["inspect_empty"] = {
        Source = "inspect_empty",
        EventTable = {
            { s = pathUTC .. "cloth_2.ogg", t = 5 / 30, c = ca },
            { s = pathUTC .. "movement-pistol-02.ogg", t = 52 / 30, c = ca },
            { s = pathUTC .. "cloth_4.ogg", t = 56 / 30, c = ca, v = 0.5 },
            { s = pathUTC .. "cloth_1.ogg", t = 92 / 30, c = ca },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.65, lhik = 0 },
            { t = 0.99, lhik = 1 },
            { t = 1, lhik = 1 },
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

SWEP.Hook_ModifyBodygroups = function(wep, data)
    local eles = data.elements
    local mdl = data.model

    local sights = eles["uplp_signalis_cz75_raised_ironsights"]
	local short = eles["uplp_signalis_cz75_barrel_short"]
	
	if sights then
        if short then mdl:SetBodygroup(4, 2) 
        else mdl:SetBodygroup(4, 1) end
    end

end

SWEP.Hook_TranslateAnimation = function(swep, anim)
	local eles = swep:GetElements()
	local fm = swep:GetFiremode()
	if anim == "fire" and eles["uplp_signalis_cz75_trigger_manual"] and fm == 1 then return anim .. "_sil" end
end

SWEP.AttachmentElements = {
    ["uplp_signalis_cz75_sharpshoot_grips"] = { Bodygroups = { { 7, 1 } } },
	["uplp_signalis_cz75_mount_grips"] = { Bodygroups = { { 7, 2 } } },
    ["uplp_signalis_cz75_barrel_long"] = { Bodygroups = { { 5, 1 } } },
	["uplp_signalis_cz75_barrel_thread"] = { Bodygroups = { { 5, 2 } } },
	["uplp_signalis_cz75_barrel_short"] =  { Bodygroups = { { 5, 3 }, { 0, 1 }, { 1, 1 } } },
   -- AttPosMods = {
--[8] = { Pos = Vector(0.32, -1.94, 5), }} },
	
    ["uplp_signalis_cz75_mag_ext"] = { Bodygroups = { { 3, 1 } } },
	["uplp_signalis_cz75_trigger_auto"] = { Bodygroups = { { 2, 1 } } },
	["uplp_signalis_cz75_trigger_manual"] = { Bodygroups = { { 2, 2 } } },
	["uplp_signalis_cz75_foremag"] = { Bodygroups = { { 6, 1 } } },
	["uplp_signalis_flashlight_pistol"] = { Bodygroups = { { 6, 2 } } },
	--["uplp_signalis_cz75_raised_ironsights"] = { Bodygroups = { { 4, 1 } } },
    ["uplp_optic_tacrds"] = { AttPosMods = {
    [1] = { Pos = Vector(0, -0.9, -1.55), Scale = 1 },
    }},
}

SWEP.AttachmentTableOverrides = {
     ["uplp_signalis_laser_pistol"] = {
         ModelBodygroups = "1",
		 ModelOffset = Vector(1, 0, 0.1)
     }
}

local defatt = "arc9/def_att_icons/"
local defatt2 = "entities/uplp_attachements/def/"

SWEP.Attachments = {
    {
        PrintName = ARC9:GetPhrase("uplp_category_optic"),
        Category = {"uplp_optic_direct", "uplp_signalis_cz75_optic"},
        DefaultIcon = Material(defatt .. "optic.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "slide",
        Pos = Vector(0, -0.6, -1.6),
        -- Pos = Vector(0, -2, -1.6),
        ExtraSightDistance = 1,
		ExcludeElements = {"uplp_signalis_cz75_mount_grips"},
        Ang = Angle(90, 90, 180),
        Scale = 1
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_grip"),
        Category = {"uplp_signalis_cz75_foregrip"},
        DefaultIcon = Material(defatt2 .. "grip.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
		MergeSlots = {7},
		Hidden = true,
		ExcludeElements = {"uplp_signalis_cz75_trigger_manual"},
        Pos = Vector(0, 1.35, 5.5),
        Ang = Angle(90, 90, 180),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_barrel"),
        Category = {"uplp_signalis_cz75_barrel"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0, -2.45, 3.25),
        Ang = Angle(90, 90, 180),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_magazine"),
        Category = {"uplp_signalis_cz75_mag"},
        DefaultIcon = Material(defatt .. "mag_pistol.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "mag",
        Pos = Vector(0, 4, -0.5),
        Ang = Angle(90, 90, 180),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_internals"),
        Category = {"uplp_signalis_cz75_action"},
        DefaultIcon = Material(defatt2 .. "trigger.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0, -1.5, 2.65),
        Ang = Angle(90, 90, 180),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_pistol_grip"),
        Category = {"uplp_signalis_cz75_grips"},
        DefaultIcon = Material(defatt2 .. "argrip.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
		Integral = "uplp_signalis_cz75_lasergrip",
		Installed = "uplp_signalis_cz75_lasergrip",
        Pos = Vector(0, 0.5, 0.1), --left up front
        Ang = Angle(90, 90, 0),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_tactical"),
        Category = {"uplp_signalis_tactical_pistol"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0, -0.375, 5.15),
        Ang = Angle(90, -90, 0),
		ExcludeElements = {"uplp_signalis_cz75_foremag"}
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_optic"),
        Category = {"uplp_optic_micro", "uplp_optic_small", "uplp_signalis_optic_small"},
        DefaultIcon = Material(defatt .. "optic.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0, -3.55, 2.6),
        ExtraSightDistance = 1,
		RequireElements = {"uplp_signalis_cz75_mount_grips"},
		RejectAttachments = {
        ["uplp_optic_compm4"] = true,
        },
        Ang = Angle(90, 90, 180),
        Scale = 1
    },



    -- Cosmetic shit
    {
        PrintName = ARC9:GetPhrase("uplp_category_charm"),
        Category = "charm",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0.32, -1.94, 6.6),
        Ang = Angle(90, 0, -90),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_sticker") .. " A",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/cz75_1.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "slide",
        Pos = Vector(0.5, -0.3, 2.1),
        Ang = Angle(90, 90, 180),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_sticker") .. " B",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/cz75_2.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0.5, -0.5, 0.5),
        Ang = Angle(90, 90, 180),
    },
}

SWEP.HookP_NameChange = function(self, name)
    local att = self:GetElements()

    if att["uplp_signalis_cz75_trigger_auto"] then
        name = ARC9:GetPhrase("uplp_weapon_signalis_cz75_auto")
    end
	if att["uplp_signalis_cz75_trigger_manual"] then
        name = ARC9:GetPhrase("uplp_weapon_signalis_cz75_sd")
    end

    return name
end