AddCSLuaFile()
SWEP.Base = "arc9_uplp_base"
SWEP.Category = "ARC9 - Poly Arms (Signalis)"
SWEP.Spawnable = true

---- FUNDAMENTALS

SWEP.Slot = 3 -- Which slot the weapon is in; starts at 0
SWEP.SlotPos = 2

---- Name, Description, Class, Category and Trivia
SWEP.PrintName = ARC9:GetPhrase("uplp_weapon_signalis_ks23")
SWEP.Description = ARC9:GetPhrase("uplp_weapon_signalis_ks23_desc")

SWEP.Class = ARC9:GetPhrase("uplp_class_weapon_shotgun") -- In the Customization Menu
SWEP.SubCategory = ARC9:GetPhrase("uplp_category_weapon_signalis_noncanon") -- In the Spawnmenu

SWEP.Trivia = {
    [ ARC9:GetPhrase( "uplp_realname" ) ] = ARC9:GetPhrase("uplp_weapon_signalis_ks23_real"),

    [ ARC9:GetPhrase( "uplp_manufacturer" ) ] = ARC9:GetPhrase( "uplp_weapon_signalis_manufacturer" ),
    [ ARC9:GetPhrase( "uplp_caliber" ) ] = ARC9:GetPhrase( "uplp_caliber_signalis_23mm"),
    [ ARC9:GetPhrase( "uplp_mechanism" ) ] = ARC9:GetPhrase( "uplp_mechanism_pumpaction" ),
	[ ARC9:GetPhrase( "uplp_country" ) ] = ARC9:GetPhrase( "uplp_country_eusan" ),
    [ ARC9:GetPhrase( "uplp_year" ) ] = string.format( ARC9:GetPhrase("uplp_year_present"), "??? / 1979" ),
}

SWEP.Credits = {
    [ ARC9:GetPhrase( "uplp_lua" ) ] = "Moka, 8Z, UMP45, Shootnstar",
    [ ARC9:GetPhrase( "uplp_assets" ) ] = "rose-engine, th30, Shootnstar",
    [ ARC9:GetPhrase( "uplp_animations" ) ] = "Urban Renewal",
    [ ARC9:GetPhrase( "uplp_sounds" ) ] = "rose-engine, New World Interactive, Firearms: Source",
    [ ARC9:GetPhrase( "uplp_general" ) ] = "UMP45, Shootnstar",
}

SWEP.StandardPresets = {

}

SWEP.DefaultBodygroups = "000000000" -- Might as well prepare for the future

---- Muzzle Effects, Shell Effects, Camera
SWEP.MuzzleParticle = "muzzleflash_shotgun"
SWEP.MuzzleEffectQCA = 1
SWEP.AfterShotParticle = "muzzleflash_m79" -- Particle to spawn after shooting
SWEP.AfterShotParticleDelay = -0.45 -- Delay before spawning the particle

SWEP.TracerColor = Color(208, 105, 44)
SWEP.TracerNum = 1
SWEP.TracerSize = 1.2

SWEP.ShellModel = "models/weapons/arc9/uplp/signalis/shells/4ga_buck.mdl"
SWEP.ShellEffect = "shelleffect_signalis"
SWEP.ShellSmokeParticle = "shellsmoke_rifle"
SWEP.PortSmokeParticle = "port_smoke"
SWEP.ForceShellSmokeParticle = true
SWEP.ShellScale = 1.4
SWEP.ShellPitch = 90
SWEP.ShellSounds = {
    "uplp_urban_temp/signalis_shells/spas12_casing.wav",
	"uplp_urban_temp/signalis_shells/spas12_casing.wav",
	"uplp_urban_temp/signalis_shells/spas12_casing.wav",
	"uplp_urban_temp/signalis_shells/spas12_casing.wav",
	"uplp_urban_temp/signalis_shells/spas12_casing.wav",
	"uplp_urban_temp/signalis_shells/spas12_casing.wav",
}

SWEP.CaseEffectQCA = 2
SWEP.CamQCA = 4
SWEP.CamOffsetAng = Angle(0, 0, 0)

---- View & Worldmodel
SWEP.ViewModel = "models/weapons/arc9/signalis/c_uplp_signalis_ks23.mdl"
SWEP.WorldModel = "models/weapons/arc9/w_uplp_spas.mdl"

SWEP.MirrorVMWM = true
SWEP.NoTPIKVMPos = true
-- SWEP.WorldModelMirror = "models/weapons/arc9/c_uplp_vepr.mdl"
SWEP.WorldModelOffset = {
    Pos = Vector(-5.5, 4, -5),
    Ang = Angle(-5, 0, 180),
    TPIKPos = Vector(-8, 4, -5),
    TPIKAng = Angle(-11.85, 0, 180),
	TPIKPosSightOffset = Vector(1, 0.75, -3),
	TPIKPosReloadOffset = Vector(-4, 2, 1),
	TPIKAngReloadOffset = Angle(0, 0, 0),
    Scale = 1
}

SWEP.ViewModelFOVBase = 66

SWEP.BobSettingsMove =  {0.85, -0.45, 0.5,    0.9, -1.5, 1.15}
SWEP.BobSettingsSpeed = {0.9, 1, 0.92,    1, 0.92, 0.8}

SWEP.ActivePos = Vector(-2, 4, 0)
SWEP.ActiveAng = Angle(0.05, 0.6, -2.5)

SWEP.AnimShoot = ACT_HL2MP_GESTURE_RANGE_ATTACK_AR2
SWEP.AnimReload = ACT_HL2MP_GESTURE_RELOAD_MAGIC

SWEP.LaserAlwaysOnTargetInPeek = false

---- Weapon Stats and Behaviour
-- Damage
SWEP.DamageMax = 400
SWEP.DamageMin = 25
SWEP.DistributeDamage = true
SWEP.HeadshotDamage = 1
SWEP.DamageType = DMG_BULLET + DMG_BUCKSHOT

-- for faster falloff after ~5 meters
SWEP.SweetSpot = true
SWEP.SweetSpotDamage = 400
SWEP.SweetSpotRange = 10 / ARC9.HUToM
SWEP.SweetSpotWidth = 3 / ARC9.HUToM
SWEP.SweetSpotPeak = 3 / ARC9.HUToM

SWEP.BodyDamageMults = {
    [HITGROUP_HEAD] = 1.15,
    [HITGROUP_CHEST] = 1.1,
    [HITGROUP_STOMACH] = 1,
    [HITGROUP_LEFTARM] = 1,
    [HITGROUP_RIGHTARM] = 1,
    [HITGROUP_LEFTLEG] = 1,
    [HITGROUP_RIGHTLEG] = 1,
}

SWEP.Penetration = 11 -- Units of wood that can be penetrated
SWEP.ImpactForce = 12 -- How much kick things will have when hit

-- Range
SWEP.RangeMin = 4 / ARC9.HUToM
SWEP.RangeMax = 12 * 2 / ARC9.HUToM

-- Physical Bullets
SWEP.PhysBulletMuzzleVelocity = 600 / ARC9.HUToM
SWEP.PhysBulletGravity = 1.5
SWEP.PhysBulletDrag = 2.5

-- Magazine Info
SWEP.Ammo = "185x70mmflechette" -- What ammo type this gun uses.

SWEP.ChamberSize = 1
SWEP.ClipSize = 3

-- Recoil
SWEP.Recoil 					= 0.3
SWEP.RecoilMultSights 			= 0.8

SWEP.RecoilUp 					= 30
SWEP.RecoilSide 				= 0

SWEP.RecoilRandomUp 			= 5
SWEP.RecoilRandomSide 			= 3

SWEP.RecoilDissipationRate 		= 90
SWEP.RecoilResetTime 			= 0.1
SWEP.RecoilFullResetTime 		= 0.3


SWEP.RecoilPerShot = 1
SWEP.RecoilMax = nil

-- Additional recoil when firing rapidly
SWEP.RecoilMultRecoil = 2
SWEP.VisualRecoilMultRecoil = 2

SWEP.RecoilRise = 8
SWEP.MaxRecoilBlowback = 0
SWEP.RecoilPunch = 15
SWEP.RecoilAutoControl = 1.25

SWEP.RecoilMultCrouch = 0.9

-- Visual Recoil
SWEP.UseVisualRecoil						= true
SWEP.PhysicalVisualRecoil 					= true

SWEP.VisualRecoil 							= 1

SWEP.VisualRecoilCenter 					= Vector(0, 5, -5)

SWEP.VisualRecoilMultHipFire 				= 0.8
SWEP.VisualRecoilMultSights 				= 0.8
SWEP.VisualRecoilMultCrouch 				= 1.0

SWEP.VisualRecoilUp 						= 0.25 + 0.5
SWEP.VisualRecoilRoll 						= 0   + 0.25
SWEP.VisualRecoilSide 						= 0.1 + 0.2

SWEP.VisualRecoilPunch 						= 2.5
SWEP.VisualRecoilPunchMultSights 			= -2


SWEP.VisualRecoilDampingConst 				= 25  -- spring
SWEP.VisualRecoilDampingConstSights 		= 120  -- spring
SWEP.VisualRecoilSpringPunchDamping 		= 5 -- wobbly 
SWEP.VisualRecoilSpringMagnitude 			= 2



SWEP.SubtleVisualRecoil 					= 2 -- multiplier, set to something to enable this thing
SWEP.SubtleVisualRecoilDirection 			= 0 -- roll angle, 5 is to right, -5 to left, 0 is nothing etc
SWEP.SubtleVisualRecoilSpeed 				= 1.4 -- speed of it, be careful with this, 0.3 - 1.75

SWEP.RecoilKick 							= 15
SWEP.RecoilKickDamping 						= 35.0 -- Camera recoil damping

-- Accuracy and Spread
SWEP.UseDispersion = true

SWEP.Spread = 0.03
SWEP.SpreadAddHipFire = 0.02
SWEP.SpreadAddMidAir = 0.05

SWEP.DispersionSpread = 0
SWEP.DispersionSpreadAddHipFire = 0.04
SWEP.DispersionSpreadAddCrouch = -0.02

SWEP.DispersionSpreadAddRecoil = 0.06
SWEP.DispersionSpreadAddMove = 0.03
SWEP.DispersionSpreadAddMidAir = 0.05

SWEP.RecoilDissipationRate = 2
SWEP.RecoilResetTime = 0
SWEP.RecoilPerShot = 0.4
SWEP.RecoilMax = 2
SWEP.RecoilModifierCap = 2

-- Weapon handling
SWEP.FreeAimRadius = 0
SWEP.SpeedMult = 0.82 -- Walk speed multiplier
SWEP.SpeedMultSights = 0.67 -- When aiming

SWEP.AimDownSightsTime = 0.65 - 0.1 -- Time it takes to fully enter ADS
SWEP.SprintToFireTime = 0.6 - 0.1 -- Time it takes to fully enter sprint

SWEP.Sway = 0.5
SWEP.BarrelLength = 30

-- Shooting and Firemodes
SWEP.RPM = 225 -- How fast gun shoot -- as fast for cycle anim to play instantly

SWEP.Num = 8 -- How many bullets shot at once

SWEP.Firemodes = {
    { Mode = 1, -- Pump
        PrintName = ARC9:GetPhrase("uplp_firemode_pump"),
        ManualAction = true,
        ManualActionNoLastCycle = true,
        NoShellEjectManualAction = true,
        SuppressEmptySuffix = true,
		uplp_semi = true,
    },
}

SWEP.NoFiremodeWhenEmpty = true

SWEP.ShootPitch = 90
SWEP.ShootVolume = 135

-- HoldType Info
SWEP.HoldType = "ar2"
SWEP.HoldTypeSprint = "passive"
SWEP.HoldTypeHolstered = nil
SWEP.HoldTypeSights = "ar2"
SWEP.HoldTypeCustomize = "slam"
SWEP.HoldTypeNPC = nil

-- NPC Info
SWEP.NPCWeaponType = "weapon_shotgun"
SWEP.NPCWeight = 60

-- Iron Sight and Sight Info
SWEP.IronSights = {
     Pos = Vector(-3.725, 4, 1.468),
     Ang = Angle(0.025, 0.715, 0.59),
     Magnification = 1.15,
     ViewModelFOV = 55,
}

-- Customization Menu Info
SWEP.CustomizePos = Vector(18, 32, 3.25)
SWEP.CustomizeAng = Angle(90, 0, 0)
SWEP.CustomizeRotateAnchor = Vector(22, -3, -4)

SWEP.CustomizeSnapshotPos = Vector(1.5, 15, 0)
SWEP.CustomizeSnapshotFOV = 90

-- Dropped Magazine
SWEP.ShouldDropMag = false
SWEP.ShouldDropMagEmpty = false
-- SWEP.DropMagazineModel = "models/weapons/arc9/uplp/vepr_mag_std.mdl"
-- SWEP.DropMagazineTime = 0.6
-- SWEP.DropMagazineQCA = 4
-- SWEP.DropMagazinePos = Vector(0, 0, 0)
-- SWEP.DropMagazineAng = Angle(90, 90, 90)
-- SWEP.DropMagazineVelocity = Vector(0, -5, 10)

SWEP.ReloadInSights = false
SWEP.ShotgunReload = true
SWEP.ShotgunReloadIncludesChamber = true

-- Peek
SWEP.PeekPos = Vector(-0.75, 7.5, -4)
SWEP.PeekAng = Angle(-0.05, -0.05, -40)

---- Sounds

-- urbna!
local pathUT = "uplp_urban_temp/spas12/"
local pathUTC = "uplp_urban_temp/common/"
local pathSG = "uplp_urban_temp/signalis_spas12/"
local pathUT870 = ")uplp_urban_temp/870/"
local pathKS23 = "uplp_urban_temp/signalis_ks23/"

SWEP.FiremodeSound = pathSG .. "spas12_empty.wav"

SWEP.ShootSound = {
    pathKS23 .. "ks23-1.wav",
}

SWEP.ShootSoundIndoor = {
    pathKS23 .. "indoor/ks23-1.wav",
}

SWEP.ShootSoundSilenced = {
    pathUT870 .. "fire-sup-01.wav",
    pathUT870 .. "fire-sup-02.wav",
    pathUT870 .. "fire-sup-03.wav",
}

SWEP.ShootSoundSilencedIndoor = SWEP.ShootSoundSilenced

SWEP.DistantShootSound = {
    pathUTC .. "12gatails/fire-dist-12ga-pasg-ext-01.wav",
    pathUTC .. "12gatails/fire-dist-12ga-pasg-ext-02.wav",
    pathUTC .. "12gatails/fire-dist-12ga-pasg-ext-03.wav",
}
SWEP.DistantShootSoundIndoor = {
    pathUTC .. "12gatails/fire-dist-12ga-pasg-int-01.wav",
    pathUTC .. "12gatails/fire-dist-12ga-pasg-int-02.wav",
    pathUTC .. "12gatails/fire-dist-12ga-pasg-int-03.wav",
}

SWEP.LayerSoundIndoor = SWEP.DistantShootSoundIndoor

SWEP.DistantShootSoundSilenced = {
    pathUTC .. "generictails/sup-tail-01.wav",
    pathUTC .. "generictails/sup-tail-02.wav",
    pathUTC .. "generictails/sup-tail-03.wav",
    pathUTC .. "generictails/sup-tail-04.wav",
    pathUTC .. "generictails/sup-tail-05.wav",
}
SWEP.DistantShootSoundIndoorSilenced = {
    pathUTC .. "9mmtails/fire-dist-9x19-pistol-int-01.wav",
    pathUTC .. "9mmtails/fire-dist-9x19-pistol-int-02.wav",
    pathUTC .. "9mmtails/fire-dist-9x19-pistol-int-03.wav",
}

SWEP.DryFireSound = pathSG .. "spas12_empty.wav"

---- Animations
-- HideBones, BulletBones, etc.
SWEP.BulletBones = {
    [1] = "12shell",
	[2] = "12shell2",
}

SWEP.HideBones = {
    -- "fakemag",
    -- "fakerounds",
}

SWEP.ReloadHideBoneTables = {
    -- [1] = {
        -- "mag",
        -- "round1",
        -- "round2",
        -- "round3",
        -- "round4",
        -- "round5",
        -- "round6",
        -- "round7",
        -- "round8",
        -- "round9",
        -- "round10",
        -- "round11",
        -- "round12",
        -- "round13",
        -- "round14",
        -- "round15",
        -- "round16",
        -- "round17",
        -- "round18",
        -- "round19",
    -- },
    -- [2] = {
        -- "fakemag",
        -- "fakerounds",
    -- }
}

local mechh = {
    pathSG .. "spas12_empty.wav",
}

local UTCrattle = {
    pathUTC .. "rattle1.ogg",
    pathUTC .. "rattle2.ogg",
    pathUTC .. "rattle3.ogg",
}

local ShellInsert = {
    pathKS23 .. "ks23_insert1.wav",
	pathKS23 .. "ks23_insert2.wav",
	pathKS23 .. "ks23_insert3.wav",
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

SWEP.Hook_TranslateAnimation = function(swep, anim)
    if !IsValid(swep:GetOwner()) then return end

    local empty = swep:Clip1() == 0
    local insemi = swep:GetValue("uplp_semi")

    if anim == "reload_start" or anim == "reload_start_empty" then
        if empty then
            timer.Simple(0.12, function()
                if IsValid(swep) then swep:SetLoadedRounds(1) end -- magswap doesnt want to replinish our ammo!
            end)

            if swep:GetOwner():GetAmmoCount(swep.Ammo) <= 1 then
                swep.dontcontinuereload = true
                if insemi then return "reload_start_empty_only_pumpy" end
                return "reload_start_empty_only"
            end

            if insemi then
                return "reload_start_empty_pumpy"
            end
        end

    elseif anim == "reload_finish" or anim == "reload_insert" then
        if swep.dontcontinuereload then
            swep.dontcontinuereload = nil
            return "idle"
        end
    elseif insemi and anim == "fire" then
        return "fire_pump"
    end

    return anim
end

-- Animations
SWEP.Animations = {
    ["idle"] = {
        Source = "idle",
    },
    ["idle_empty"] = {
        Source = "idle_empty_semi",
    },

    ["draw"] = {
        Source = "draw",
        EventTable = {
            { s = pathUTC .. "cloth_3.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "raise.ogg", t = 2 / 30, c = ca, v = 0.8 },
        },
    },
    ["holster"] = {
        Source = "holster",
        MinProgress = 0.5,
        IKTimeLine = { { t = 0, lhik = 1 }, { t = 0, rhik = 1 } },
        EventTable = {
            { s = UTCrattle, t = 0 / 30, c = ca, v = 0.8 },
        },
    },
    ["draw_empty"] = {
        Source = "draw_empty",
        EventTable = {
            { s = pathUTC .. "cloth_3.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "raise.ogg", t = 2 / 30, c = ca, v = 0.8 },
        },
    },
    ["holster_empty"] = {
        Source = "holster_empty",
        MinProgress = 0.5,
        IKTimeLine = { { t = 0, lhik = 1 }, { t = 0, rhik = 1 } },
        EventTable = {
            { s = UTCrattle, t = 0 / 30, c = ca, v = 0.8 },
        },
    },


    ["fire"] = {
        Source = {"fire_semi"},
        IKTimeLine = { { t = 0, lhik = 1 }, { t = 0, rhik = 1 } },
        EventTable = {
            { s = mechh, t = 0, v = 0.25 },
        },
    },

    ["fire_pump"] = {
        Source = {"fire_pump"},
        IKTimeLine = { { t = 0, lhik = 1 }, { t = 0, rhik = 1 } },
        EventTable = {
            -- { s = mechh, t = 0, v = 0.75 },
        },
    },

    ["fire_empty"] = {
        Source = "fire_empty_semi",
        IKTimeLine = { { t = 0, lhik = 1 }, { t = 0, rhik = 1 } },
        EventTable = {
            { s = pathKS23 .. "ks23_boltback.wav", t = 0, v = 0.6 },
        },
    },

    ["cycle"] = {
        Source = {"cycle"},
        IKTimeLine = { { t = 0, lhik = 1 }, { t = 0, rhik = 1 } },
        EjectAt = 3.5 / 30,
		Mult = 1.25,
		MinProgress = 0.6,
        EventTable = {
            { s = pathKS23 .. "ks23_pumpback.wav", t = 1 / 30, v = 0.6 },
            { s = pathKS23 .. "ks23_pumpforward.wav", t = 7 / 30, v = 0.6 },
        },
    },

    -- Reloads --

    ["reload_start"] = {
        Source = "sgreload_start",
		IKTimeLine = { 
			{ t = 0, lhik = 1 },
			{ t = 0, rhik = 1 },
			{ t = 0.8, lhik = 0 },
			{ t = 0.8, rhik = 0 },
		},
        EventTable = {
            { s = UTCrattle, t = 0 / 30, c = ca, v = 0.8 },
        },
    },
    ["reload_start_empty"] = {
        Source = "sgreload_start_empty_semi",
		IKTimeLine = { 
			{ t = 0, lhik = 1 },
			{ t = 0, rhik = 1 },
			{ t = 0.4, lhik = 0 },
			{ t = 0.4, rhik = 0 },
		},
        RestoreAmmo = 1,
        EventTable = {
            { s = UTCrattle, t = 68 / 30, c = ca, v = 0.8 },
            { s = pathKS23 .. "ks23_insert_port.wav", t = 27 / 30, v = 0.6},
			{ s = pathUT .. "presscheck1.ogg", t = 40 / 30, v = 0.4 },
            { s = pathKS23 .. "ks23_boltcatch.wav", t = 43 / 30, v = 0.6 },
        },
    },
    ["reload_start_empty_pumpy"] = {
        Source = "sgreload_start_empty",
		IKTimeLine = { 
			{ t = 0, lhik = 1 },
			{ t = 0, rhik = 1 },
			{ t = 0.4, lhik = 0 },
			{ t = 0.4, rhik = 0 },
			{ t = 0.6, lhik = 1 },
			{ t = 0.6, rhik = 1 },
			{ t = 1, lhik = 0 },
			{ t = 1, rhik = 0 },
		},
        EjectAt = 0.15,
        RestoreAmmo = 1,
        EventTable = {
            { s = pathKS23 .. "ks23_pumpback.wav", t = 1 / 30, v = 0.6 },
            { s = pathKS23 .. "ks23_insert_port.wav", t = 24 / 30, v = 0.6 },
            { s = pathKS23 .. "ks23_pumpforward.wav", t = 46 / 30, v = 0.6 },
			{ s = UTCrattle, t = 62 / 30, c = ca, v = 0.8 },
        },
    },

	["reload_start_empty_only"] = {
        Source = "sgreload_finish_only_semi",
		IKTimeLine = { 
			{ t = 0, lhik = 1 },
			{ t = 0, rhik = 1 },
			{ t = 0.4, lhik = 0 },
			{ t = 0.4, rhik = 0 },
			{ t = 0.6, lhik = 1 },
			{ t = 0.6, rhik = 1 },
			{ t = 1, lhik = 0 },
			{ t = 1, rhik = 0 },
		},
        RestoreAmmo = 1,
        MinProgress = 0.45,
        EventTable = {
            { s = UTCrattle, t = 0 / 30, c = ca, v = 0.8 },
            { s = ShellInsert, t = 27 / 30, v = 0.6},
			{ s = pathUT .. "presscheck1.ogg", t = 40 / 30, v = 0.4 },
            { s = pathKS23 .. "ks23_boltcatch.wav", t = 43 / 30, v = 0.6 },
            { s = pathUTC .. "rattle_b2i_rifle.ogg", t = 50 / 30, v = 0.6 },
        },
    },

    ["reload_start_empty_only_pumpy"] = {
        Source = "sgreload_finish_only",
		IKTimeLine = { 
			{ t = 0, lhik = 1 },
			{ t = 0, rhik = 1 },
			{ t = 0.4, lhik = 0 },
			{ t = 0.4, rhik = 0 },
			{ t = 1, lhik = 1 },
			{ t = 1, rhik = 1 },
		},
        RestoreAmmo = 1,
        EjectAt = 0.15,
        MinProgress = 0.55,
        EventTable = {
            { s = pathKS23 .. "ks23_pumpback.wav", t = 1 / 30, v = 0.6 },
            { s = UTCrattle, t = 3 / 30, c = ca, v = 0.8 },
            { s = ShellInsert, t = 24 / 30, v = 0.6 },
            { s = pathKS23 .. "ks23_pumpforward.wav", t = 46 / 30, v = 0.6 },
        },
    },

    ["reload_insert"] = {
        Source = "sgreload_insert",
		IKTimeLine = { { t = 0, lhik = 0 }, { t = 0, rhik = 0 } },
        MinProgress = 0.5,
        EventTable = {
            { s = ShellInsert, t = 7.5 / 30, v = 0.6 },
        },
    },

    ["reload_finish"] = {
        Source = "sgreload_finish",
		IKTimeLine = { 
			{ t = 0, lhik = 0 },
			{ t = 0, rhik = 0 },
			{ t = 0.15, lhik = 1 },
			{ t = 0.35, rhik = 1 },
		},
        MinProgress = 0.75,
        EventTable = {
            { s = UTCrattle, t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "rattle_b2i_rifle.ogg", t = 5 / 30, v = 0.6 },
        },
    },

    ["inspect"] = {
        Source = {"look"},
		IKTimeLine = { { t = 0, lhik = 1 }, { t = 0, rhik = 1 } },
        MinProgress = 0.95,
        FireASAP = true,
        EventTable = {
            { s = pathUTC .. "cloth_4.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-03.ogg", t = 5 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_2.ogg", t = 40 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-04.ogg", t = 45 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_2.ogg", t = 80 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-02.ogg", t = 85 / 30, c = ca, v = 0.8 },
            {hide = 1, t = 0},
        },
		IKTimeLine = { 
			{ t = 0, rhik = 1 },
		},
    },
	
	["inspect_empty"] = {
        Source = {"look_empty"},
		IKTimeLine = { { t = 0, lhik = 1 }, { t = 0, rhik = 1 } },
        MinProgress = 0.95,
        FireASAP = true,
        EventTable = {
            { s = pathUTC .. "cloth_4.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-03.ogg", t = 5 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_2.ogg", t = 40 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-04.ogg", t = 45 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_2.ogg", t = 80 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-02.ogg", t = 85 / 30, c = ca, v = 0.8 },
            {hide = 1, t = 0},
        },
		IKTimeLine = { 
			{ t = 0, rhik = 1 },
		},
    },
}

---- Attachments

SWEP.Hook_ModifyBodygroups = function(wep, data)
    local eles = data.elements
    local mdl = data.model

    local tac = eles["uplp_tac_used"]
	local mags = eles["uplp_signalis_ks23_mags"]
	
	if tac then
        if mags then mdl:SetBodygroup(3, 2) 
        else mdl:SetBodygroup(3, 1) end
    end

end

SWEP.AttachmentElements = {
	
	-- RECEIVER
    ["uplp_signalis_ks23_semi"] = { Bodygroups = { { 4, 1 } } },
	["uplp_signalis_ks23_sawed"] = { Bodygroups = { { 6, 1 } } },
	["uplp_signalis_ks23_grip"] = { Bodygroups = { { 5, 1 } } },
	["uplp_signalis_ks23_wirestock"] = { Bodygroups = { { 8, 1 } } },
    -- SHELLS
    ["uplp_sg_shell_shrap10"] = { Bodygroups = { { 1, 0 } } },
    ["uplp_sg_shell_barrik"] = { Bodygroups = { { 1, 1 } } },
	["uplp_sg_shell_drache"] = { Bodygroups = { { 1, 2 } } },
	["uplp_sg_shell_shrap25"] = { Bodygroups = { { 1, 3 } } },
	["uplp_sg_shell_hp"] = { Bodygroups = { { 1, 4 } } },
	-- MAGS
    ["uplp_signalis_ks23_mag4"] =  { Bodygroups = { { 7, 1 } },
    AttPosMods = {
        [5] = { Pos = Vector(1.200610, 18.969641, -0.795806), }} },
    ["uplp_signalis_ks23_mag5"] =  { Bodygroups = { { 7, 2 } },
    AttPosMods = {
        [5] = { Pos = Vector(1.200610, 18.969641, -0.795806), }} },
	
	-- RAIL
    ["uplp_optic_used"] = { Bodygroups = { { 2, 1 } } },
	--["uplp_tac_used"] = { Bodygroups = { { 3, 1 } } },
}

SWEP.CustomPoseParamsHandler = function(swep, ent, iswm)
    local eles = swep:GetElements()
    ent:SetPoseParameter("owo", eles["uplp_gripposemoar"] and 1 or 0.7) -- different animations for grip stocks
end

local defatt = "arc9/def_att_icons/"
local defatt2 = "entities/uplp_attachements/def/"

SWEP.Attachments = {
    {
        PrintName = ARC9:GetPhrase("uplp_category_optic"),
        Category = {"uplp_optic_small", "uplp_optic_micro", "uplp_signalis_optic_mid"},
        DefaultIcon = Material(defatt .. "optic.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "spas_parent",
		ExtraSightDistance = 1,
		ExcludeElements = {"uplp_no_optics"},
		RejectAttachments = {
        ["uplp_optic_compm4"] = true,
        },
        Pos = Vector(0, -1.75, 0.25),
        Ang = Angle(180, 90, 180),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_ammo"),
        Category = {"uplp_signalis_ks23_ammo"},
        Bone = "12shell",
        Pos = Vector(0, -1, 0),
        Ang = Angle(0, 0, 0),
        Installed = "uplp_signalis_ks23_shell_buckshot",
        Integral = "uplp_signalis_ks23_shell_buckshot",
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_internals"),
        Category = {"uplp_signalis_ks23_action"},
        DefaultIcon = Material(defatt2 .. "trigger.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "trigger",
        Pos = Vector(0, -0.9, 0),
        Ang = Angle(0, 0, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_barrel"),
        Category = {"uplp_signalis_ks23_barrel"},
		DefaultIcon = Material(defatt .. "barrel.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "spas_parent",
        Pos = Vector(0, 10, -1),
        Ang = Angle(0, 0, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_tactical"),
        Category = {"uplp_signalis_tactical"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "spas_parent", 
		ExcludeElements = {"uplp_signalis_ks23_sawed"},
        Pos = Vector(0.853328, 18.969641, -1.635377),
        Ang = Angle(0, -90, 0),
		LaserCorrectionAngle = Angle(0, 0, 0.6),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_grip"),
        Category = {"uplp_signalis_ks23_stock"},
        DefaultIcon = Material(defatt2 .. "grip.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "spas_parent",
        Pos = Vector(0, -6, -2),
        Ang = Angle(0, 0, 0),
		Installed = "uplp_signalis_ks23_stock",
		Integral = "uplp_signalis_ks23_stock",
    },
	
	{
        PrintName = ARC9:GetPhrase("uplp_category_magazine"),
        Category = {"uplp_signalis_ks23_mag"},
        DefaultIcon = Material(defatt .. "barrel.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "spas_parent",
        Pos = Vector(0, 16.25, -2.275),
        Ang = Angle(0, 0, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_stock"),
        Category = {"uplp_signalis_ks23_stock2"},
        DefaultIcon = Material(defatt2 .. "akstock.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "spas_parent",
		RequireElements = {"uplp_signalis_ks23_grip"},
        Pos = Vector(0, -8, -3.75),
        Ang = Angle(0, 0, 0),
    },

    -- Cosmetic shit
    {
        PrintName = ARC9:GetPhrase("uplp_category_charm"),
        Category = "charm",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "pump",
        Pos = Vector(1.2, -9.8, 0.5),
        Ang = Angle(0, -90, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_sticker") .. " A",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/ks23_1.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "spas_parent",
        Pos = Vector(0, -4.75, 0.3),
        Ang = Angle(90, 90, 180),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_sticker") .. " B",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/ks23_2.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "spas_parent",
        Pos = Vector(0.5, -2.75, -1),
        Ang = Angle(90, 90, 180),
    },
}