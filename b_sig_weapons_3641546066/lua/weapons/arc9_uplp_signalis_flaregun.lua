AddCSLuaFile()
SWEP.Base = "arc9_uplp_base"
SWEP.Category = "ARC9 - Poly Arms (Signalis)"
SWEP.Spawnable = true

---- FUNDAMENTALS

SWEP.Slot = 4 -- Which slot the weapon is in; starts at 0
SWEP.SlotPos = 2

---- Name, Description, Class, Category and Trivia
SWEP.PrintName = ARC9:GetPhrase("uplp_weapon_signalis_flaregun")
SWEP.Description = ARC9:GetPhrase("uplp_weapon_signalis_flaregun_desc")

SWEP.Class = ARC9:GetPhrase("uplp_class_weapon_flaregun") -- In the Customization Menu
SWEP.SubCategory = ARC9:GetPhrase("uplp_category_weapon_utils") -- In the Spawnmenu

SWEP.Trivia = {
    [ ARC9:GetPhrase( "uplp_realname" ) ] = ARC9:GetPhrase("uplp_weapon_signalis_flaregun_real"),

    [ ARC9:GetPhrase( "uplp_manufacturer" ) ] = ARC9:GetPhrase( "uplp_weapon_signalis_manufacturer" ),
    [ ARC9:GetPhrase( "uplp_caliber" ) ] = ARC9:GetPhrase( "uplp_caliber_signalis_flare"),
    [ ARC9:GetPhrase( "uplp_mechanism" ) ] = ARC9:GetPhrase("uplp_mechanism_breakaction" ),
    [ ARC9:GetPhrase( "uplp_country" ) ] = ARC9:GetPhrase( "uplp_country_eusan" ),
    [ ARC9:GetPhrase( "uplp_year" ) ] = string.format( ARC9:GetPhrase("uplp_year_present"), "???" ),
}

SWEP.Credits = {
    [ ARC9:GetPhrase( "uplp_lua" ) ] = "Moka, 8Z, UMP45",
    [ ARC9:GetPhrase( "uplp_assets" ) ] = "rose-engine, Shootnstar",
    [ ARC9:GetPhrase( "uplp_animations" ) ] = "Urban Renewal, Dummified",
    [ ARC9:GetPhrase( "uplp_sounds" ) ] = "rose-engine",
    [ ARC9:GetPhrase( "uplp_general" ) ] = "UMP45, Shootnstar",
}

SWEP.StandardPresets = {
}

SWEP.DefaultBodygroups = "0000000000" -- Might as well prepare for the future

---- Muzzle Effects, Shell Effects, Camera
SWEP.MuzzleParticle = "muzzleflash_1"
SWEP.MuzzleEffectQCA = 1

SWEP.TracerNum = 1
SWEP.TracerSize = 1

SWEP.ShellEffect = "shelleffect_signalis"
SWEP.ShellSmokeParticle = "shellsmoke_nitro"
SWEP.PortSmokeParticle = "portsmoke_nitro"
SWEP.ForceShellSmokeParticle = true
SWEP.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_flare.mdl"
SWEP.ShellScale = 1.5
SWEP.ShellPitch = 90
SWEP.ShellSounds = {
    "uplp_urban_temp/signalis_shells/nitro_casing.wav",
	"uplp_urban_temp/signalis_shells/nitro_casing.wav",
	"uplp_urban_temp/signalis_shells/nitro_casing.wav",
	"uplp_urban_temp/signalis_shells/nitro_casing.wav",
	"uplp_urban_temp/signalis_shells/nitro_casing.wav",
	"uplp_urban_temp/signalis_shells/nitro_casing.wav",
}

SWEP.CaseEffectQCA = 2
SWEP.CamQCA = 0
SWEP.CamOffsetAng = Angle(0, 0, 90)

---- View & Worldmodel
SWEP.ViewModel = "models/weapons/arc9/signalis/c_uplp_signalis_flaregun.mdl"
SWEP.WorldModel = "models/weapons/arc9/w_uplp_deagle.mdl"

SWEP.MirrorVMWM = true
SWEP.NoTPIKVMPos = true
SWEP.TPIKforcelefthand = true
SWEP.WorldModelOffset = {
    Pos = Vector(-4, 3, -7),
    Ang = Angle(0, -5, 180),
    TPIKPos = Vector(-13, 9, -1),
    TPIKAng = Angle(-5, 0, 180),
	TPIKPosSightOffset = Vector(10, -5, -6),
	TPIKPosReloadOffset = Vector(-3, 0, -3),
	TPIKAngReloadOffset = Angle(0, 0, 0),
	TPIKPosAlternative = Vector(-18, 9, -1),
    Scale = 1
}

SWEP.ViewModelFOVBase = 65
SWEP.ActivePos = Vector(1, 6, 0.5)

SWEP.OneHandedSprint = false
SWEP.SprintAng = Angle(2, 33, -7)
SWEP.SprintPos = Vector(2.5, 0.7, -4)
SWEP.HoldTypeSprint = "normal"

SWEP.AnimShoot = ACT_HL2MP_GESTURE_RANGE_ATTACK_AR2
SWEP.AnimReload = ACT_HL2MP_GESTURE_RELOAD_MAGIC
SWEP.ReloadInSights = false

---- Weapon Stats and Behaviour
-- Damage
SWEP.DamageMax = 60 -- Damage dealt point-blank
SWEP.DamageMin = 60 -- Damage dealt after maximum range
SWEP.DamageType = DMG_BULLET

-- Lethal in one shot on 13 meters, falls under 100 dmg on >68 m
SWEP.SweetSpot = true
SWEP.SweetSpotDamage = 105
SWEP.SweetSpotRange = 40 / ARC9.HUToM
SWEP.SweetSpotWidth = 90 / ARC9.HUToM
SWEP.SweetSpotPeak = 15 / ARC9.HUToM

SWEP.BodyDamageMults = {
    [HITGROUP_HEAD] = 2.5,
    [HITGROUP_CHEST] = 1.15,
    [HITGROUP_STOMACH] = 1,
    [HITGROUP_LEFTARM] = 1,
    [HITGROUP_RIGHTARM] = 1,
    [HITGROUP_LEFTLEG] = 0.9,
    [HITGROUP_RIGHTLEG] = 0.9,
}

SWEP.Penetration = 50 -- Units of wood that can be penetrated
SWEP.ImpactForce = 15 -- How much kick things will have when hit

-- Range
SWEP.RangeMin = 0 / ARC9.HUToM
SWEP.RangeMax = 200 / ARC9.HUToM

-- Physical Bullets
SWEP.PhysBulletMuzzleVelocity = 936 / 1.1 / ARC9.HUToM
SWEP.PhysBulletGravity = 1.5
SWEP.PhysBulletDrag = 1.5

-- Magazine Info
SWEP.Ammo = "265x80mml" -- What ammo type this gun uses.

SWEP.ChamberSize = 0
SWEP.ClipSize = 1

SWEP.NoShellEject = true

-- Recoil
SWEP.Recoil = 2
SWEP.RecoilUp = 1
SWEP.RecoilSide = 1

SWEP.RecoilRandomUp = 0.1
SWEP.RecoilRandomSide = 0.1

SWEP.RecoilRise = 1
SWEP.MaxRecoilBlowback = 1
SWEP.RecoilPunch = 1
SWEP.RecoilAutoControl = 0

SWEP.RecoilMultSights = 1
SWEP.RecoilMultCrouch = 1

SWEP.RecoilMultBipod = 0.4


-- Visual Recoil
SWEP.UseVisualRecoil						= true
SWEP.PhysicalVisualRecoil 					= true
SWEP.VisualRecoil 							= 2
SWEP.VisualRecoilMultSights 				= 1
SWEP.VisualRecoilCenter 					= Vector(2, -11, 2)
SWEP.VisualRecoilUp 						= -0.15 -- Vertical tilt
SWEP.VisualRecoilSide 						= -0.015 -- Horizontal tilt
SWEP.VisualRecoilRoll 						= 15 -- Roll tilt
SWEP.VisualRecoilPunch 						= 5 -- How far back visual recoil moves the gun
SWEP.VisualRecoilDampingConst 				= 80
SWEP.VisualRecoilSpringMagnitude 			= 0.44
SWEP.VisualRecoilPositionBumpUp 			= .25

SWEP.VisualRecoilMultHipFire = 1
SWEP.VisualRecoilUpHipFire = 1
SWEP.VisualRecoilSideHipFire = -0.1
SWEP.VisualRecoilRollHipFire = 10
SWEP.VisualRecoilPunchHipFire = 1
SWEP.VisualRecoilDampingConstHipFire = 45
SWEP.VisualRecoilPositionBumpUpHipFire = .5

-- Accuracy and Spread
SWEP.Spread = 0
SWEP.SpreadAddHipFire = 0

SWEP.SpreadAddRecoil = 0
SWEP.SpreadAddMove = 0.02
SWEP.SpreadAddMidAir = 0.03

SWEP.RecoilDissipationRate = 1
SWEP.RecoilResetTime = 0
SWEP.RecoilPerShot = 1
SWEP.RecoilModifierCap = 1

-- Weapon handling
SWEP.FreeAimRadius = 0
SWEP.SpeedMult = 1 -- Walk speed multiplier
SWEP.SpeedMultSights = 0.85 -- When aiming

SWEP.BarrelLength = 20

SWEP.AimDownSightsTime = 0.18
SWEP.SprintToFireTime = 0.15

-- Shooting and Firemodes
SWEP.RPM = 250 -- How fast gun shoot

SWEP.Num = 1 -- How many bullets shot at once

SWEP.Firemodes = {
    {
		Mode = 1, -- Semi
    }
}

SWEP.ShootPitch = 100
SWEP.ShootVolume = 120

-- FLARE

SWEP.ShootEnt = "uplp_signalis_flare"
SWEP.ShootEntForce = 3000

-- HoldType Info
SWEP.HoldType = "pistol"
SWEP.HoldTypeSprint = "passive"
SWEP.HoldTypeHolstered = nil
SWEP.HoldTypeSights = "revolver"
SWEP.HoldTypeCustomize = "slam"
SWEP.HoldTypeNPC = nil

-- NPC Info
SWEP.NPCWeaponType = "weapon_ar2"
SWEP.NPCWeight = 60

-- Iron Sight and Sight Info

SWEP.HasSights = true
SWEP.IronSights = {
     Pos = Vector(0.5, 6, 1.5),
     Ang = Angle(0, 0, -3),
	 CrosshairInSights = true,
     Magnification = 1.15,
     ViewModelFOV = 65,
}
SWEP.PeekPos = Vector(-4.25, 3, -3.5)

-- Customization Menu Info
SWEP.CustomizePos = Vector(9, 30, 3.5)
SWEP.CustomizeAng = Angle(90, 0, 0)
SWEP.CustomizeRotateAnchor = Vector(15, -1.93, -3)

SWEP.CustomizeSnapshotPos = Vector(0, 5, 0)
SWEP.CustomizeSnapshotFOV = 70

-- Dropped Magazine
SWEP.ShouldDropMag = false
SWEP.ShouldDropMagEmpty = false

---- Sounds
local pathSG = "uplp_urban_temp/signalis_flaregun/"
-- urbna!
local pathUT = "uplp_urban_temp/awp/"
local pathDB = ")uplp_urban_temp/dbs/"
local pathUTC = "uplp_urban_temp/common/"

SWEP.ShootSound = {
    pathSG .. "flaregun-1.wav",
    pathSG .. "flaregun-2.wav",
    pathSG .. "flaregun-3.wav",
    pathSG .. "flaregun-4.wav"
}

local pathREV = "uplp_urban_temp/signalis_rhino/"
SWEP.DryFireSound = pathREV .. "rhino_inspect_close.wav"

---- Animations
-- HideBones, BulletBones, etc.

SWEP.Hook_HideBones = function(swep, bons)
    local loaded = swep:GetLoadedRounds()

    bons["dbshell2"] = bons["dbshell2"] or loaded > 0
    bons["dbshell1"] = bons["dbshell1"] or loaded > 1

    return bons
end

SWEP.BulletBones = {
    [1] = {"shelltip", "bullet2"},
    [2] = "bullet1",
}

SWEP.HideBones = {
}

SWEP.ReloadHideBoneTables = {
	[1] = {
        "shell1",
    },
	[2] = {
        "dbshell1",
        "dbshell2",
    },
    [3] = {
        "dbshell1",
    },
}

SWEP.ReloadHideBonesFirstPerson = true -- Set to true to enable HideBones even in first person.
-- Come on, fix your damn animations! (lol. lmao.)

local mechh = {
    pathDB .. "mech-01.wav",
    pathDB .. "mech-02.wav",
    pathDB .. "mech-03.wav",
    pathDB .. "mech-04.wav",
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

local movementpistol = {
    pathUTC .. "movement-pistol-01.ogg",
    pathUTC .. "movement-pistol-02.ogg",
    pathUTC .. "movement-pistol-03.ogg",
    pathUTC .. "movement-pistol-04.ogg",
}

-- Animations

SWEP.Animations = {
    ["idle"] = {
        Source = "idle",
		IKTimeLine = {
			{
                 t = 0,
                 rhik = 1,
                 lhik = 1
             }
        },
    },
	["idle_empty"] = {
        Source = "idle_empty",
		IKTimeLine = {
			{
                 t = 0,
                 rhik = 1,
                 lhik = 1
             }
        },
    },
    ["draw"] = {
        Source = "draw",
        SoundTable = {
            {s = movementpistol, t = 0},
            {s = pathUTC .. "raise.ogg", t = 0},
        },
		IKTimeLine = {
			{
                 t = 0,
                 rhik = 1,
                 lhik = 1
             },
             {
                 t = 1,
                 rhik = 1,
                 lhik = 1
             }
        },
    },
	["draw_empty"] = {
        Source = "draw_empty",
        SoundTable = {
            {s = movementpistol, t = 0},
            {s = pathUTC .. "raise.ogg", t = 0},
        },
		IKTimeLine = {
			{
                 t = 0,
                 rhik = 1,
                 lhik = 1
             },
             {
                 t = 1,
                 rhik = 1,
                 lhik = 1
             }
        },
    },
    ["inspect"] = {
        Source = "inspect",
        EventTable = {
            { s = pathUTC .. "cloth_2.ogg", t = 5 / 30, c = ca },
            { s = pathUTC .. "movement-pistol-02.ogg", t = 52 / 30, c = ca },
            { s = pathUTC .. "cloth_4.ogg", t = 56 / 30, c = ca, v = 0.5 },
            { s = pathUTC .. "cloth_1.ogg", t = 92 / 30, c = ca },
        },
		IKTimeLine = {
			{
                 t = 0,
                 rhik = 1,
                 lhik = 1
             }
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
			{
                 t = 0,
                 rhik = 1,
                 lhik = 1
             }
        },
    },
    ["holster"] = {
        Source = "holster",
        Time = 20 / 30,
        SoundTable = {
            {s = movementpistol, t = 0},
        },
		IKTimeLine = {
			{
                 t = 0,
                 rhik = 1,
                 lhik = 1
             }
        },
    },

    ["holster_empty"] = {
        Source = "holster_empty",
        Time = 20 / 30,
        SoundTable = {
            {s = movementpistol, t = 0},
        },
		IKTimeLine = {
			{
                 t = 0,
                 rhik = 1,
                 lhik = 1
             }
        },
    },

    ["fire"] = {
        Source = "fire",
        SoundTable = {{ s = mechh, t = 0, v = 0.25 }},
		IKTimeLine = {
			{
                 t = 0,
                 rhik = 1,
                 lhik = 1
             }
        },
    },

    ["fire_empty"] = {
        Source = "fire_empty",
        SoundTable = {{ s = mechh, t = 0, v = 0.25 }},
		IKTimeLine = {
			{
                 t = 0,
                 rhik = 1,
                 lhik = 1
             }
        },
    },

    ["reload"] = {
        Source = "reload",
		MinProgress = 0.95,
		MagSwapTime = 1.25,
        EventTable = {
            {s = pathUTC .. "cloth_5.ogg", t = 0},
            {s = pathSG .. "flaregun_open.wav", t = 0.2},
            {s = pathSG .. "flaregun_eject.wav", t = 0.6},
            {s = movementpistol, t = 0.3},
            {s = pathUTC .. "magpouch_replace_small.ogg", t = 0.9, v = 0.5},
            {s = pathSG .. "flaregun_insert.wav", t = 1.75},
            {s = pathSG .. "flaregun_close.wav", t = 2.35},
            {s = pathUTC .. "cloth_6.ogg", t = 2.35},
			{s = pathSG .. "flaregun_cock.wav", t = 2.78},
			{shelleject = true, att = 6, t = 1.15 },
			{hide = 1, t = 1.15},
			{hide = 0, t = 1.25},
        },
		IKTimeLine = {
			{
                 t = 0,
                 rhik = 0,
                 lhik = 0
             },
			 {
                 t = 0.95,
                 rhik = 0,
                 lhik = 0
             },
             {
                 t = 1,
                 rhik = 1,
                 lhik = 1
             }
        },
    },
	
	["reload_empty"] = {
        Source = "reload",
		MinProgress = 0.95,
		MagSwapTime = 1.25,
        EventTable = {
            {s = pathUTC .. "cloth_5.ogg", t = 0},
            {s = pathSG .. "flaregun_open.wav", t = 0.2},
            {s = pathSG .. "flaregun_eject.wav", t = 0.6},
            {s = movementpistol, t = 0.3},
            {s = pathUTC .. "magpouch_replace_small.ogg", t = 0.9, v = 0.5},
            {s = pathSG .. "flaregun_insert.wav", t = 1.75},
            {s = pathSG .. "flaregun_close.wav", t = 2.35},
            {s = pathUTC .. "cloth_6.ogg", t = 2.35},
			{s = pathSG .. "flaregun_cock.wav", t = 2.78},
			{shelleject = true, att = 6, t = 1.15 },
			{hide = 1, t = 1.15},
			{hide = 0, t = 1.25},
        },
		IKTimeLine = {
			{
                 t = 0,
                 rhik = 0,
                 lhik = 0
             },
			 {
                 t = 0.95,
                 rhik = 0,
                 lhik = 0
             },
             {
                 t = 1,
                 rhik = 1,
                 lhik = 1
             }
        },
    },
	
	["reload_long"] = {
        Source = "reload",
		MinProgress = 0.95,
		MagSwapTime = 1.25,
        EventTable = {
            {s = pathUTC .. "cloth_5.ogg", t = 0},
            {s = pathSG .. "flaregun_open.wav", t = 0.2},
            {s = pathSG .. "flaregun_eject.wav", t = 0.6},
            {s = movementpistol, t = 0.3},
            {s = pathUTC .. "magpouch_replace_small.ogg", t = 0.9, v = 0.5},
            {s = pathSG .. "flaregun_insert.wav", t = 1.75},
            {s = pathSG .. "flaregun_close.wav", t = 2.35},
            {s = pathUTC .. "cloth_6.ogg", t = 2.35},
			{s = pathSG .. "flaregun_cock.wav", t = 2.92},
			{shelleject = true, att = 6, t = 1.15 },
			{hide = 1, t = 1.15},
			{hide = 0, t = 1.25},
        },
		IKTimeLine = {
			{
                 t = 0,
                 rhik = 0,
                 lhik = 0
             },
			 {
                 t = 0.95,
                 rhik = 0,
                 lhik = 0
             },
             {
                 t = 1,
                 rhik = 1,
                 lhik = 1
             }
        },
    },
	
	--DOUBLE BARREL--
	
	["idle_db"] = {
        Source = "idle_db",
    },

    ["draw_db"] = {
        Source = "draw_db",
        MinProgress = 0.6,
        FireASAP = true,
        EventTable = {
            { s = pathUTC .. "raise.ogg", t = 2 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "flaregun_close.wav", t = 4 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_4.ogg", t = 10 / 60, c = ca },
        },
    },
    ["holster_db"] = {
        Source = "holster_db",
        MinProgress = 0.4,
        IKTimeLine = { { t = 0, lhik = 1, rhik = 1 } },
        EventTable = {
            { s = UTCrattle, t = 0 / 30, c = ca, v = 0.8 },
        },
    },

    ["fire_db"] = {
        Source = {"fire_db"},
        IKTimeLine = { { t = 0, lhik = 1, rhik = 1 } },
        EventTable = {
            { s = mechh, t = 0, v = 0.25 },
        },
    },
    -- Reloads --
    ["reload_db"] = {
        Source = "reload1_db",
        RefillProgress= 0.65,
        MinProgress= 0.8,
        -- DropMagAt = 29/30,
        MagSwapTime = 20/30,
        FireASAP = true,
        EventTable = {
            { s = UTCrattle, t = 0 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "flaregun_open.wav", t = 3.5 / 30, c = ca, v = 1 },
            { s = pathDB .. "struggle.ogg", t = 24 / 30 + 0.2, c = ca, v = 0.5 },
            { s = pathSG .. "flaregun_insert.wav", t = 30 / 30 + 0.1, c = ca, v = 1 }, -- Shell
            { s = pathSG .. "flaregun_close.wav", t = 39 / 30 + 0.25, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_2.ogg", t = 44 / 30 + 0.2, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-pistol-02.ogg", t = 46.5 / 30 + 0.2, c = ca, v = 0.8 },

            {hide = 0, t = 0},
            {hide = 3, t = 10/30},
            {hide = 0, t = 20/30},

            {shelleject = true, att = 8, t = 10/30 },
        },
        IKTimeLine = {
            { t = 0, lhik = 1, rhik = 1 },
            { t = 0.15, lhik = 0, rhik = 1 },
            { t = 0.7, lhik = 0, rhik = 1 },
            { t = 0.9, lhik = 1, rhik = 1 },
            { t = 1, lhik = 1, rhik = 1 },
        },
    },
    ["reload_empty_db"] = {
        Source = "reload2_db",
        -- EjectAt = 2.25,
        RefillProgress= 0.65,
        MinProgress= 0.85,
        -- DropMagAt = 29/30,
        MagSwapTime = 20/30,
        FireASAP = true,
        EventTable = {
            { s = UTCrattle, t = 0 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "flaregun_open.wav", t = 3.5 / 30, c = ca, v = 1 },
            { s = pathDB .. "struggle.ogg", t = 24 / 30, c = ca, v = 0.25 },
            { s = pathSG .. "flaregun_insert.wav", t = 30 / 30, c = ca, v = 1 }, -- Shell
            { s = pathDB .. "struggle.ogg", t = 40 / 30 + 0.2, c = ca, v = 0.5 },
            { s = pathSG .. "flaregun_insert.wav", t = 46 / 30 + 0.2, c = ca, v = 1 }, -- Shell
            { s = pathSG .. "flaregun_close.wav", t = 57 / 30 + 0.4, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_2.ogg", t = 62 / 30 + 0.25, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-pistol-02.ogg", t = 64.5 / 30 + 0.25, c = ca, v = 0.8 },

            {hide = 0, t = 0},
            {hide = 2, t = 10/30},
            {hide = 0, t = 20/30},

            {shelleject = true, att = 8, t = 10/30 },
            {shelleject = true, att = 9, t = 10/30 },
        },
        IKTimeLine = {
            { t = 0, lhik = 1, rhik = 1 },
            { t = 0.15, lhik = 0, rhik = 1 },
            { t = 0.55, lhik = 0, rhik = 1 },
            { t = 0.775, lhik = 1, rhik = 1 },
            { t = 1, lhik = 1, rhik = 1 },
        },
    },
	
    ["inspect_db"] = {
        Source = "look_db",
        MinProgress = 0.85,
        FireASAP = true,
        EventTable = {
            { s = pathUTC .. "cloth_4.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-pistol-01.ogg", t = 5 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_2.ogg", t = 25 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-pistol-04.ogg", t = 35 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_2.ogg", t = 65 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-pistol-03.ogg", t = 70 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "flaregun_open.wav", t = 84 / 30, c = ca, v = 1 },
            { s = pathSG .. "flaregun_close.wav", t = 117 / 30, c = ca, v = 1 },
            { s = pathUTC .. "cloth_4.ogg", t = 130 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-pistol-04.ogg", t = 135 / 30, c = ca, v = 0.8 },
            -- {hide = 1, t = 0},
        },
        IKTimeLine = {
            { t = 0, lhik = 1, rhik = 1 },
            { t = 0.17, lhik = 1, rhik = 1 },
            { t = 0.4, lhik = 1, rhik = 1 },
			{ t = 0.5, lhik = 0, rhik = 1 },
            { t = 0.75, lhik = 0, rhik = 1 },
            { t = 0.9, lhik = 1, rhik = 1 },
            { t = 1, lhik = 1, rhik = 1 },
        },
    },

    ["toggle_db"] = {
        Source = "modeswitch_db",
        EventTable = thetoggle
    },

    ["switchsights_db"] = {
        Source = "modeswitch_db",
        EventTable = thetoggle
    },
	
}

---- Attachments

SWEP.Hook_ModifyBodygroups = function(wep, data)
    local eles = data.elements
    local mdl = data.model

    if eles["uplp_signalis_flaregun_double"] then
        if eles["uplp_signalis_flaregun_he"] then mdl:SetBodygroup(1, 3) end
		if !eles["uplp_signalis_flaregun_he"] then mdl:SetBodygroup(1, 2) end
    else if eles["uplp_signalis_flaregun_he"] then mdl:SetBodygroup(1, 1) end end
end

SWEP.AttachmentElements = {
    -- RECEIVERS
	["uplp_signalis_flaregun_double"] = {
        Bodygroups = { { 0, 1 } },
        AttPosMods = { [4] = { Pos = Vector(0, -2, 1.5) } },
    },
	
	["uplp_signalis_flaregun_ext"] = { Bodygroups = { { 2, 1 } } },
	
	-- RECEIVERS
    --["uplp_signalis_flaregun_he"] = { Bodygroups = { { 1, 1 } } },
	
	-- RAIL
	["uplp_tac_pist_used"] = { Bodygroups = { { 3, 1 } } },
}

local defatt = "arc9/def_att_icons/"
local defatt2 = "entities/uplp_attachements/def/"

SWEP.Attachments = {
    {
        PrintName = ARC9:GetPhrase("uplp_category_ammo"),
        Category = {"uplp_signalis_flaregun_ammo"},
        DefaultIcon = Material(defatt .. "ammotype.png", "mips smooth"),
        Bone = "body",
        Pos = Vector(0, 2.5, 0.2),
        Ang = Angle(0, 0, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_barrel"),
        Category = {"uplp_signalis_flaregun_barrel"},
        DefaultIcon = Material(defatt .. "barrel.png", "mips smooth"),
        Bone = "barrels",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Pos = Vector(0, -1, 1.475),
        Ang = Angle(0, 0, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_tactical"),
        Category = {"uplp_signalis_tactical_pistol"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		RejectAttachments = { ["uplp_signalis_flashlight_pistol"] = true },
		ExcludeElements = {"uplp_signalis_flaregun_double"},
        Bone = "tac",
        Pos = Vector(0, 0.45, 0),
		Icon_Offset = Vector(0.45, 0, 0),
        Ang = Angle(0, 90, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_grip"),
        Category = {"uplp_signalis_flaregun_grip"},
        DefaultIcon = Material(defatt2 .. "grip.png", "mips smooth"),
        Bone = "body",
        Pos = Vector(0, 2, 0),
        Ang = Angle(0, 0, 0),
		Installed = "uplp_signalis_flaregun_gripik",
		Integral = "uplp_signalis_flaregun_gripik",
		Hidden = true,
    },

}

SWEP.NoAimAssist = true
SWEP.NoAimAssistLock = false

SWEP.CustomPoseParamsHandler = function(swep, ent, iswm) ---------- I figured poseparams out YIPEE
	if swep:GetElements()["uplp_signalis_flaregun_double"] then
	
	if swep:Clip1() == 2 then
		ent:SetPoseParameter("selector2", 1)
	end
	
	if swep:Clip1() == 1 then
		ent:SetPoseParameter("selector1", 1)
	end
	
	if swep:Clip1() == 0 then
		ent:SetPoseParameter("selector0", 1)
	end
	
	end
	
end

SWEP.HookP_NameChange = function(self, name)
    local att = self:GetElements()

    if att["uplp_signalis_flaregun_double"] then
        name = ARC9:GetPhrase("uplp_weapon_signalis_flaregun_db")
    end

    return name
end