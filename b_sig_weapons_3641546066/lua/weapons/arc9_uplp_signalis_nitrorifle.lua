AddCSLuaFile()
SWEP.Base = "arc9_uplp_base"
SWEP.Category = "ARC9 - Poly Arms (Signalis)"
SWEP.Spawnable = true

---- FUNDAMENTALS

SWEP.Slot = 3 -- Which slot the weapon is in; starts at 0
SWEP.SlotPos = 3

---- Name, Description, Class, Category and Trivia
SWEP.PrintName = ARC9:GetPhrase("uplp_weapon_signalis_nitro")
SWEP.Description = ARC9:GetPhrase("uplp_weapon_signalis_nitro_desc")

SWEP.Class = ARC9:GetPhrase("uplp_class_weapon_huntingrifle") -- In the Customization Menu
SWEP.SubCategory = ARC9:GetPhrase("uplp_category_weapon_sniper") -- In the Spawnmenu

SWEP.Trivia = {
    [ ARC9:GetPhrase( "uplp_realname" ) ] = ARC9:GetPhrase("uplp_weapon_signalis_nitro_real"),

    [ ARC9:GetPhrase( "uplp_manufacturer" ) ] = ARC9:GetPhrase( "uplp_weapon_signalis_manufacturer" ),
    [ ARC9:GetPhrase( "uplp_caliber" ) ] = ARC9:GetPhrase( "uplp_caliber_signalis_16mm"),
    [ ARC9:GetPhrase( "uplp_mechanism" ) ] = ARC9:GetPhrase("uplp_mechanism_breakaction" ),
    [ ARC9:GetPhrase( "uplp_country" ) ] = ARC9:GetPhrase( "uplp_country_eusan" ),
    [ ARC9:GetPhrase( "uplp_year" ) ] = string.format( ARC9:GetPhrase("uplp_year_present"), "???" ),
}

SWEP.Credits = {
    [ ARC9:GetPhrase( "uplp_lua" ) ] = "Moka, 8Z, UMP45, Shootnstar",
    [ ARC9:GetPhrase( "uplp_assets" ) ] = "rose-engine, th30, Shootnstar",
    [ ARC9:GetPhrase( "uplp_animations" ) ] = "Urban Renewal",
    [ ARC9:GetPhrase( "uplp_sounds" ) ] = "rose-engine, Shootnstar",
    [ ARC9:GetPhrase( "uplp_general" ) ] = "UMP45, Shootnstar",
}

SWEP.StandardPresets = {
}

--SWEP.DefaultBodygroups = "000000000" -- Might as well prepare for the future

---- Muzzle Effects, Shell Effects, Camera
SWEP.MuzzleParticle = "muzzleflash_nitroexpress"
SWEP.MuzzleEffectQCA = 1

SWEP.AfterShotEffect = "arc9_aftershoteffect"
SWEP.AfterShotParticle = "barrel_smoke_heavy" -- Particle to spawn after shooting
SWEP.AfterShotParticleDelay = 0.01 -- Delay before spawning the particle

SWEP.TracerColor = Color(208, 105, 44)
SWEP.TracerNum = 1
SWEP.TracerSize = 2

SWEP.ShellEffect = "shelleffect_signalis"
SWEP.ShellSmokeParticle = "shellsmoke_nitro"
SWEP.PortSmokeParticle = "portsmoke_nitro"
SWEP.ForceShellSmokeParticle = true
SWEP.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_nitro.mdl"
SWEP.ShellScale = 1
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
SWEP.CamOffsetAng = Angle(0, 0, 0)

---- View & Worldmodel
SWEP.ViewModel = "models/weapons/arc9/signalis/c_uplp_signalis_nitrorifle.mdl"
SWEP.WorldModel = "models/weapons/arc9/w_uplp_590.mdl"

SWEP.MirrorVMWM = true
SWEP.NoTPIKVMPos = true
-- SWEP.WorldModelMirror = "models/weapons/arc9/c_uplp_vepr.mdl"
SWEP.WorldModelOffset = {
    Pos = Vector(-5.5, 2.5, -5),
    Ang = Angle(-10, 0, 180),
    TPIKPos = Vector(-4, 4, -5),
    TPIKAng = Angle(-11.85, 0, 180),
	TPIKPosSightOffset = Vector(1, 0.5, -5),
	TPIKPosReloadOffset = Vector(-4, 2, 1),
	TPIKAngReloadOffset = Angle(0, 0, 0),
    Scale = 1
}


SWEP.ViewModelFOVBase = 65
--SWEP.ActivePos = Vector(0.25, 1.8, 0.5)
--SWEP.ActiveAng = Angle(0, 0, -2.5)
SWEP.ActivePos = Vector(0.4, -0.9, 1.5)
SWEP.ActiveAng = Angle(0, 0, -5)
SWEP.PeekPos = Vector(-1, 0, -3.5)
SWEP.PeekAng = Angle(0, 0, -55)
SWEP.SprintPos = Vector(2, -0.4, 0.8)
SWEP.SprintAng = Angle(33, -4, -35)
SWEP.NearWallPos = Vector(4, -2.1, -9)
SWEP.NearWallAng = Angle(2, 33, -7)

SWEP.AnimShoot = ACT_HL2MP_GESTURE_RANGE_ATTACK_AR2
SWEP.AnimReload = ACT_HL2MP_GESTURE_RELOAD_MAGIC
SWEP.NonTPIKAnimReload = ACT_HL2MP_GESTURE_RELOAD_SMG1
SWEP.ReloadInSights = false

---- Weapon Stats and Behaviour
-- Damage
SWEP.DamageMax = 180 -- Damage dealt point-blank
SWEP.DamageMin = 90 -- Damage dealt after maximum range
SWEP.DamageType = DMG_BULLET + DMG_AIRBOAT

-- Lethal in one shot on 13 meters, falls under 100 dmg on >68 m
SWEP.SweetSpot = false
SWEP.SweetSpotDamage = 150
SWEP.SweetSpotRange = 100 / ARC9.HUToM
SWEP.SweetSpotWidth = 90 / ARC9.HUToM
SWEP.SweetSpotPeak = 40 / ARC9.HUToM

SWEP.BodyDamageMults = {
    [HITGROUP_HEAD] = 2.5,
    [HITGROUP_CHEST] = 1.15,
    [HITGROUP_STOMACH] = 1,
    [HITGROUP_LEFTARM] = 0.6,
    [HITGROUP_RIGHTARM] = 0.6,
    [HITGROUP_LEFTLEG] = 0.6,
    [HITGROUP_RIGHTLEG] = 0.6,
}

SWEP.Penetration = 129 -- Units of wood that can be penetrated
SWEP.PenetrationDelta = 0.75
SWEP.ArmorPiercing = 1
SWEP.ImpactForce = 45 -- How much kick things will have when hit

-- Range
SWEP.RangeMin = 0 / ARC9.HUToM
SWEP.RangeMax = 200 / ARC9.HUToM

-- Physical Bullets
SWEP.PhysBulletMuzzleVelocity = 936 / 1.1 / ARC9.HUToM
SWEP.PhysBulletGravity = 1.5
SWEP.PhysBulletDrag = 1.5

-- Magazine Info
SWEP.Ammo = "16x80mm" -- What ammo type this gun uses.

SWEP.ChamberSize = 0
SWEP.ClipSize = 2

SWEP.NoShellEject = true

-- Recoil ---------------------------------------------------------------------------------------------
SWEP.Recoil 								= 0.5
SWEP.RecoilMultSights 						= 1.5

SWEP.RecoilUp 								= 30
SWEP.RecoilSide 							= 30

SWEP.RecoilRandomUp 						= 0
SWEP.RecoilRandomSide 						= 0.1

SWEP.RecoilDissipationRate 					= 1
SWEP.RecoilResetTime 						= 0
SWEP.RecoilFullResetTime 					= 2

SWEP.RecoilAutoControl 						= 0.2

SWEP.RecoilPerShot = 1
SWEP.RecoilMax = nil


-- Weapon Visual Recoil
SWEP.UseVisualRecoil						= true
SWEP.PhysicalVisualRecoil 					= true

SWEP.VisualRecoilCenter 					= Vector(0, 5, -15)

SWEP.VisualRecoilMultHipFire 				= 1.0
SWEP.VisualRecoilMultSights 				= 0.6
SWEP.VisualRecoilMultCrouch 				= 1.0

SWEP.VisualRecoilUp 						= 12
SWEP.VisualRecoilUpSights 					= 1
SWEP.VisualRecoilRoll 						= 12
SWEP.VisualRecoilSide 						= 12

SWEP.VisualRecoilPunch 						= 2.5
SWEP.VisualRecoilPunchMultSights 			= 0.5

SWEP.VisualRecoilPositionBump				= 1.5
SWEP.VisualRecoilPositionBumpUp				= -0.08 -- its a mult

SWEP.VisualRecoilDampingConst 				= 8  -- spring
SWEP.VisualRecoilDampingConstSights 		= 126  -- spring
SWEP.VisualRecoilSpringPunchDamping 		= 5 -- wobbly 
SWEP.VisualRecoilSpringMagnitude 			= 2



SWEP.SubtleVisualRecoil 					= 1.4 -- multiplier, set to something to enable this thing
SWEP.SubtleVisualRecoilHipFire = 2
SWEP.SubtleVisualRecoilDirection 			= 8 -- roll angle, 5 is to right, -5 to left, 0 is nothing etc
SWEP.SubtleVisualRecoilSpeed 				= 1.4 -- speed of it, be careful with this, 0.3 - 1.75

SWEP.RecoilKick 							= 30
SWEP.RecoilKickDamping 						= 35.0 -- Camera recoil damping

SWEP.PushBackForce = 25

-- Accuracy and Spread
SWEP.Spread = 0
SWEP.SpreadAddHipFire = 0.065

SWEP.SpreadAddRecoil = 0.15
SWEP.SpreadAddCrouch = -0.02
SWEP.SpreadAddMove = 0.02
SWEP.SpreadAddMidAir = 0.03
SWEP.RicochetChance = 0.7

-- Weapon handling
SWEP.LaserAlwaysOnTargetInPeek = false
SWEP.FreeAimRadius = 0
SWEP.Speed = 0.8
SWEP.SpeedMultSights = 0.6
SWEP.SpeedMultShooting = 0.5

SWEP.AimDownSightsTime = 0.39
SWEP.SprintToFireTime = 0.4

SWEP.BarrelLength = 50

SWEP.Sway = 1
SWEP.SwayMultSights = 0

-- Shooting and Firemodes
SWEP.RPM = 700 -- How fast gun shoot

SWEP.Num = 1 -- How many bullets shot at once

SWEP.Firemodes = {
    {
		Mode = 1, -- Semi
    }
}

SWEP.ShootPitch = 100
SWEP.ShootVolume = 120
SWEP.ShootPitchVariation = 5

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
     Pos = Vector(-1.35, -2, 2.5),
     Ang = Angle(0, 0, 3),
     Magnification = 1.15,
     ViewModelFOV = 65,
}

-- Customization Menu Info
SWEP.CustomizePos = Vector(13, 32.5, 5)
SWEP.CustomizeAng = Angle(90, 0, 0)
SWEP.CustomizeRotateAnchor = Vector(20, -2, -3)

SWEP.CustomizeSnapshotPos = Vector(0, 12.5, 0)
SWEP.CustomizeSnapshotFOV = 90

-- Dropped Magazine
SWEP.ShouldDropMag = false
SWEP.ShouldDropMagEmpty = false

---- Sounds
local pathSG = "uplp_urban_temp/signalis_nitro/"
local pathSR = "uplp_urban_temp/signalis_rhino/"
-- urbna!
local pathUT = "uplp_urban_temp/awp/"
local pathUTC = "uplp_urban_temp/common/"

SWEP.ShootSound = {
    pathSG .. "nitro-01.wav",
    pathSG .. "nitro-02.wav",
    pathSG .. "nitro-03.wav",
    pathSG .. "nitro-04.wav"
}

SWEP.ShootSoundSilenced = {
    pathSG .. "nitro-sup-01.wav",
    pathSG .. "nitro-sup-02.wav",
    pathSG .. "nitro-sup-03.wav",
    pathSG .. "nitro-sup-04.wav"
}

SWEP.ShootSoundSilencedIndoor = SWEP.ShootSoundSilenced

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

--SWEP.ShootSoundIndoor = {
--    pathSG .. "indoor/nitro-01.wav",
--    pathSG .. "indoor/nitro-02.wav",
--    pathSG .. "indoor/nitro-03.wav",
--    pathSG .. "indoor/nitro-04.wav",
--}

SWEP.DistantShootSound = {
    pathUTC .. "50bmgtails/fire-dist-50bmg-rif-ext-01.wav",
    pathUTC .. "50bmgtails/fire-dist-50bmg-rif-ext-02.wav",
    pathUTC .. "50bmgtails/fire-dist-50bmg-rif-ext-03.wav",
}
SWEP.DistantShootSoundIndoor = {
    pathUTC .. "50bmgtails/fire-dist-50bmg-rif-int-01.wav",
    pathUTC .. "50bmgtails/fire-dist-50bmg-rif-int-02.wav",
    pathUTC .. "50bmgtails/fire-dist-50bmg-rif-int-03.wav",
}

SWEP.LayerSoundIndoor = SWEP.DistantShootSoundIndoor

SWEP.DropMagazineSounds = {
    pathUTC .. "rifle_magdrop_1.ogg",
    pathUTC .. "rifle_magdrop_2.ogg",
    pathUTC .. "rifle_magdrop_3.ogg",
    pathUTC .. "rifle_magdrop_4.ogg",
    pathUTC .. "rifle_magdrop.ogg",
}

SWEP.DryFireSound = pathSG .. "nitro_empty.wav"

---- Animations
-- HideBones, BulletBones, etc.
SWEP.HideBones = {
	"shell1expired",
	"shell2expired",
}

SWEP.BulletBones = {
}

SWEP.ReloadHideBoneTables = {
	[1] = {
        "shell1",
		"shell2",
    },
	[2] = {
        "shell1expired",
		"shell2expired",
    },
}

SWEP.ReloadHideBonesFirstPerson = true -- Set to true to enable HideBones even in first person.
-- Come on, fix your damn animations! (lol. lmao.)

local mechh = {
    pathUT .. "mech-01.wav",
    pathUT .. "mech-02.wav",
    pathUT .. "mech-03.wav",
    pathUT .. "mech-04.wav",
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

local movementsniper = {
    pathUTC .. "movement-sniper-01.ogg",
    pathUTC .. "movement-sniper-02.ogg",
    pathUTC .. "movement-sniper-03.ogg",
    pathUTC .. "movement-sniper-04.ogg",
}

-- Animations

SWEP.Animations = {
    ["idle"] = {
        Source = "idle",
    },
    ["draw"] = {
        Source = "draw",
        --Time = 20 / 30,
        SoundTable = {
            {s = movementsniper, t = 0},
            {s = pathUTC .. "grab-polymer.ogg", t = 0.2},
            {s = pathUTC .. "cloth_1.ogg", t = 0.35},
        },
		IKTimeLine = {
			{ t = 0, lhik = 0 },
			{ t = 0.35, lhik = 0 },
			{ t = 0.55, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },
    ["ready"] = {
        Source = "deploy",
        Time = 26 / 30,
        SoundTable = {
            {s = pathSG .. "nitro_close.wav", t = 0.1},
            {s = pathUTC .. "grab-polymer.ogg", t = 0.455},
        },
		IKTimeLine = {
			{ t = 0, lhik = 0 },
			{ t = 0.4, lhik = 0 },
            { t = 0.5, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },
    ["holster"] = {
        Source = "holster",
        Time = 20 / 30,
        SoundTable = {
            {s = movementsniper, t = 0},
        },
    },

    ["fire"] = { -- first barrel
        Source = "fire",
		Mult = 0.4,
        -- Time = 23 / 25,--30,
        SoundTable = {{ s = mechh, t = 0, v = 0.25 }},
    },
    ["fire_iron"] = {
        Source = "fire",
		Mult = 0.4,
        -- Time = 23 / 25,--30,
        SoundTable = {{ s = mechh, t = 0, v = 0.25 }},
    },

    ["fire_empty"] = { -- second barrel
        Source = "fire_empty", -- fire_empty
		Mult = 0.4,
        -- Time = 23 / 25,--30,
        SoundTable = {{ s = mechh, t = 0, v = 0.25 }},
    },
    ["fire_iron_empty"] = {
        Source = "fire_empty", -- fire_empty
		Mult = 0.4,
        -- Time = 23 / 25,--30,
        SoundTable = {{ s = mechh, t = 0, v = 0.25 }},
    },
	
	["fire_shot"] = { -- first barrel
        Source = "fire",
        -- Time = 23 / 25,--30,
        SoundTable = {{ s = mechh, t = 0, v = 0.25 }},
    },
    ["fire_iron_shot"] = {
        Source = "fire",
        -- Time = 23 / 25,--30,
        SoundTable = {{ s = mechh, t = 0, v = 0.25 }},
    },

    ["fire_empty_shot"] = { -- second barrel
        Source = "fire_empty", -- fire_empty
        -- Time = 23 / 25,--30,
        SoundTable = {{ s = mechh, t = 0, v = 0.25 }},
    },
    ["fire_iron_empty_shot"] = {
        Source = "fire_empty", -- fire_empty
        -- Time = 23 / 25,--30,
        SoundTable = {{ s = mechh, t = 0, v = 0.25 }},
    },

    ["fire_2bst"] = { -- both
        Source = "fireboth",
        -- Time = 35 / 25,--30,
        SoundTable = {{ s = mechh, t = 0, v = 0.25 }},
        MinProgress = 0.3
    },

    ["reload"] = {
        Source = "reload",
		MinProgress = 0.75,
		Mult = 1.1,
        EventTable = {
            {s = pathUTC .. "cloth_1.ogg", t = 0},
            {s = pathSG .. "nitro_open.wav", t = 0.2},
            {s = pathSG .. "nitro_eject.wav", t = 0.25},
            {s = movementsniper, t = 0.3},
            {s = pathUTC .. "magpouch_replace_small.ogg", t = 0.55, v = 0.5},
            {s = pathSG .. "nitro_insert.wav", t = 1.15},
            {s = pathSG .. "nitro_close.wav", t = 1.7},
            {s = pathUTC .. "cloth_4.ogg", t = 1.85},
			{hide = 1, t = 0},
			{hide = 2, t = 0.45},
			{shelleject = true, att = 8, t = 0.45 },
        },
		IKTimeLine = {
			{ t = 0, lhik = 1 },
            { t = 0.05, lhik = 0 },
			{ t = 0.7, lhik = 0 },
            { t = 0.8, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },
    ["reload_empty"] = {
        Source = "reload_empty",
		MinProgress = 0.8,
		Mult = 1.15,
        EventTable = {
            {s = pathUTC .. "cloth_1.ogg", t = 0},
            {s = pathSG .. "nitro_open.wav", t = 0.2},
            {s = pathSG .. "nitro_eject.wav", t = 0.25},
            {s = movementsniper, t = 0.3},
            {s = pathUTC .. "magpouch_replace_small.ogg", t = 0.55, v = 0.5},
            {s = pathSG .. "nitro_insert.wav", t = 1.14},
			{s = pathSG .. "nitro_insert.wav", t = 1.9},
            {s = pathSG .. "nitro_close.wav", t = 2.45},
            {s = pathUTC .. "cloth_4.ogg", t = 2.55},
			{shelleject = true, att = 8, t = 0.45 },
			{shelleject = true, att = 9, t = 0.45 },
			{hide = 1, t = 0},
			{hide = 2, t = 0.45},
        },
		IKTimeLine = {
			{ t = 0, lhik = 1 },
            { t = 0.05, lhik = 0 },
			{ t = 0.7, lhik = 0 },
            { t = 0.85, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },
	["reload_scope"] = {
        Source = "reload_scope",
		MinProgress = 0.65,
		Mult = 1.1,
        EventTable = {
		    {s = pathSR .. "rhino_eject2.wav", t = 0.05 },
		    {s = pathSR .. "rhino_open.wav", t = 0.31 },
            {s = pathUTC .. "cloth_1.ogg", t = 0 + 0.7},
            {s = pathSG .. "nitro_open.wav", t = 0.2 + 0.7},
            {s = pathSG .. "nitro_eject.wav", t = 0.25 + 0.7},
            {s = movementsniper, t = 0.3 + 0.7},
            {s = pathUTC .. "magpouch_replace_small.ogg", t = 0.55 + 0.7, v = 0.5},
            {s = pathSG .. "nitro_insert.wav", t = 1.15 + 0.7},
            {s = pathSG .. "nitro_close.wav", t = 1.7 + 0.7},
			{s = pathSR .. "rhino_speedloader.wav", t = 2.4 + 0.7},
			{s = pathSR .. "rhino_close.wav", t = 2.42 + 0.7},
			{s = pathUTC .. "cloth_4.ogg", t = 2.6 + 0.7},
			{hide = 1, t = 0 + 0.7},
			{hide = 2, t = 0.46 + 0.7},
			{shelleject = true, att = 8, t = 0.46 + 0.7 },
        },
		IKTimeLine = {
			{ t = 0, lhik = 1 },
            { t = 0.4, lhik = 0 },
			{ t = 0.6, lhik = 0 },
            { t = 0.7, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },
	["reload_empty_scope"] = {
        Source = "reload_empty_scope",
		MinProgress = 0.725,
		Mult = 1.15,
        EventTable = {
		    {s = pathSR .. "rhino_eject2.wav", t = 0.05 },
		    {s = pathSR .. "rhino_open.wav", t = 0.31 },
            {s = pathUTC .. "cloth_1.ogg", t = 0 + 0.7},
            {s = pathSG .. "nitro_open.wav", t = 0.2 + 0.7},
            {s = pathSG .. "nitro_eject.wav", t = 0.25 + 0.7},
            {s = movementsniper, t = 0.3 + 0.7},
            {s = pathUTC .. "magpouch_replace_small.ogg", t = 0.55 + 0.7, v = 0.5},
            {s = pathSG .. "nitro_insert.wav", t = 1.14 + 0.7},
			{s = pathSG .. "nitro_insert.wav", t = 1.9 + 0.7},
            {s = pathSG .. "nitro_close.wav", t = 2.45 + 0.7},
            {s = pathSR .. "rhino_speedloader.wav", t = 2.4 + 1.4},
			{s = pathSR .. "rhino_close.wav", t = 2.42 + 1.4},
			{s = pathUTC .. "cloth_4.ogg", t = 2.6 + 1.4},
			{shelleject = true, att = 8, t = 0.45 + 0.7 },
			{shelleject = true, att = 9, t = 0.45 + 0.7 },
			{hide = 1, t = 0 + 0.7},
			{hide = 2, t = 0.46 + 0.7},
        },
		IKTimeLine = {
			{ t = 0, lhik = 1 },
            { t = 0.3, lhik = 0 },
			{ t = 0.65, lhik = 0 },
            { t = 0.7, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },
	["inspect"] = {
        Source = "inspect",
        EventTable = {
            { s = pathUTC .. "cloth_2.ogg", t = 1 / 30, c = ca },
            { s = pathUTC .. "cloth_4.ogg", t = 46 / 30, c = ca, v = 0.5 },
			{ s = movementsniper, t = 85 / 30, c = ca },
            { s = pathUTC .. "cloth_1.ogg", t = 92 / 30, c = ca },
        },
		IKTimeLine = {
			{ t = 0, lhik = 1 },
            { t = 0.05, lhik = 0 },
			{ t = 0.7, lhik = 0 },
            { t = 0.97, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },
}

---- Attachments

SWEP.Hook_TranslateAnimation = function(swep, anim)
	local eles = swep:GetElements()
	if anim == "reload" and eles["uplp_optic_used"] then return anim .. "_scope" end
	if anim == "reload_empty" and eles["uplp_optic_used"] then return anim .. "_scope" end
end

SWEP.AttachmentElements = {
    -- BARRELS
    ["uplp_signalis_nitro_sawed"] = { Bodygroups = { { 3, 2 } } },
	["uplp_signalis_nitro_short"] = { Bodygroups = { { 3, 1 } } },
	["uplp_signalis_nitro_brake"] = { Bodygroups = { { 5, 1 } } },
	["uplp_signalis_nitro_suppr"] = { Bodygroups = { { 5, 2 } } },
	["uplp_optic_used"] = { Bodygroups = { { 6, 1 } } },
	-- FURNITURE
    ["uplp_signalis_nitro_sawed_stock"] = { Bodygroups = { { 1, 1 } } },
	["uplp_signalis_nitro_skele_stock"] = { Bodygroups = { { 1, 2 } } },
	["uplp_signalis_nitro_laser"] = { Bodygroups = { { 4, 1 } } },
	-- AMMO
	["uplp_signalis_nitro_explosive"] = { Bodygroups = { { 2, 1 } } },
	["uplp_signalis_nitro_dart"] = { Bodygroups = { { 2, 3 } } },
	["uplp_signalis_nitro_shotshell"] = { Bodygroups = { { 2, 2 } } },
}

local defatt = "arc9/def_att_icons/"
local defatt2 = "entities/uplp_attachements/def/"

SWEP.Attachments = {
    {
        PrintName = ARC9:GetPhrase("uplp_category_tactical"),
        Category = {"uplp_signalis_nitro_tac"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "barrels",
        Pos = Vector(1.15, -2.2, -0.6),
        Ang = Angle(0, 90, 0),
		Icon_Offset = Vector(4.15, -0.62, 0.29),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_grip"),
        Category = {"uplp_signalis_nitro_grip"},
        DefaultIcon = Material(defatt2 .. "grip.png", "mips smooth"),
        Bone = "barrels",
        Pos = Vector(0.5, -5, -0.5),
        Ang = Angle(0, 90, 0),
		Installed = "uplp_signalis_nitro_gripik",
		Integral = "uplp_signalis_nitro_gripik",
		Hidden = true,
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_optic"),
        Category = {"uplp_optic_small", "uplp_optic_mid", "uplp_optic_big", "uplp_signalis_optic_mid"},
        DefaultIcon = Material(defatt .. "optic.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "sidemount",
        CorrectiveAng = Angle(0, 0, 0),
        Pos = Vector(-0.907095, -1.1, 2.82),
        Ang = Angle(0, 90, 0),
        Icon_Offset = Vector(0, 0, 0),
		RejectAttachments = {
        ["uplp_optic_compm4"] = true,
        },
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_ammo"),
        Category = {"uplp_signalis_nitro_ammo"},
		DefaultIcon = Material(defatt .. "ammotype.png", "mips smooth"),
        Bone = "body",
        Pos = Vector(-0.1, 2, 0),
        Ang = Angle(90, 90, 180),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_barrel"),
        Category = {"uplp_signalis_nitro_barrel"},
        DefaultIcon = Material(defatt .. "barrel.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		Installed = "uplp_signalis_nitro_long",
		Integral = "uplp_signalis_nitro_long",
        Bone = "barrels",
        Pos = Vector(0.5, -8, 0.5),
        Ang = Angle(0, 0, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_stock"),
        Category = {"uplp_signalis_nitro_stock"},
        DefaultIcon = Material(defatt2 .. "snipstock.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0, 6, -0.9),
        Ang = Angle(0, 0, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_muzzle"),
        Category = {"uplp_signalis_nitro_brake"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		RequireElements = {"uplp_signalis_nitro_long"},
        Bone = "barrels",
        Pos = Vector(0.5, -25, 0.75),
        Ang = Angle(0, 0, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_muzzle"),
        Category = {"uplp_signalis_nitro_supp"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		RequireElements = {"uplp_signalis_nitro_short"},
        Bone = "barrels",
        Pos = Vector(0.5, -20, 0.75),
        Ang = Angle(0, 0, 0),
    },

    -- Cosmetic shit
    {
        PrintName = ARC9:GetPhrase("uplp_category_charm"),
        Category = "charm",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        -- ExcludeElements = {"xstock"},
        Bone = "body",
        Pos = Vector(-0.7, 1.5, -0.9),
        Ang = Angle(0, 90, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_sticker") .. " A",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/nitro_1.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(-1, 0.65, -0.5),
        Ang = Angle(90, 90, 180),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_sticker") .. " B",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/nitro_2.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(-1, 4, -0.5),
        Ang = Angle(90, 90, 180),
    },
}

SWEP.NoAimAssist = true
SWEP.NoAimAssistLock = false