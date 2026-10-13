AddCSLuaFile()
SWEP.Base = "arc9_uplp_base"
SWEP.Category = "ARC9 - Poly Arms (Signalis)"
SWEP.Spawnable = true

---- FUNDAMENTALS

SWEP.Slot = 3 -- Which slot the weapon is in; starts at 0
SWEP.SlotPos = 2

---- Name, Description, Class, Category and Trivia
SWEP.PrintName = ARC9:GetPhrase("uplp_weapon_signalis_spas12")
SWEP.Description = ARC9:GetPhrase("uplp_weapon_signalis_spas12_desc")

SWEP.Class = ARC9:GetPhrase("uplp_class_weapon_shotgun") -- In the Customization Menu
SWEP.SubCategory = ARC9:GetPhrase("uplp_category_weapon_shotgun") -- In the Spawnmenu

SWEP.SubCategory = ARC9:GetPhrase("uplp_category_weapon_shotgun")

SWEP.Trivia = {
    [ ARC9:GetPhrase( "uplp_realname" ) ] = ARC9:GetPhrase("uplp_weapon_signalis_spas12_real"),

    [ ARC9:GetPhrase( "uplp_manufacturer" ) ] = ARC9:GetPhrase( "uplp_weapon_signalis_manufacturer" ),
    [ ARC9:GetPhrase( "uplp_caliber" ) ] = ARC9:GetPhrase( "uplp_caliber_signalis_185mm"),
    [ ARC9:GetPhrase( "uplp_mechanism" ) ] = ARC9:GetPhrase( "uplp_mechanism_pumpaction" ),
	[ ARC9:GetPhrase( "uplp_country" ) ] = ARC9:GetPhrase( "uplp_country_eusan" ),
    [ ARC9:GetPhrase( "uplp_year" ) ] = string.format( ARC9:GetPhrase("uplp_year_present"), "??? / 1979" ),
}

SWEP.Credits = {
    [ ARC9:GetPhrase( "uplp_lua" ) ] = "Moka, 8Z, UMP45, Shootnstar",
    [ ARC9:GetPhrase( "uplp_assets" ) ] = "rose-engine, th30, Shootnstar",
    [ ARC9:GetPhrase( "uplp_animations" ) ] = "Partexedd, Darsu",
    [ ARC9:GetPhrase( "uplp_sounds" ) ] = "rose-engine",
    [ ARC9:GetPhrase( "uplp_general" ) ] = "UMP45, Shootnstar",
}

SWEP.StandardPresets = {

}

SWEP.DefaultBodygroups = "021000000000000" -- Might as well prepare for the future

---- Muzzle Effects, Shell Effects, Camera
SWEP.MuzzleParticle = "muzzleflash_m3"
SWEP.MuzzleEffectQCA = 1

SWEP.TracerNum = 1
SWEP.TracerSize = 1
SWEP.TracerColor = Color(208, 105, 44)

SWEP.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_red.mdl"
SWEP.ShellScale = 1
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
SWEP.CamQCA = 3
SWEP.CamOffsetAng = Angle(0, 0, 90)

---- View & Worldmodel
SWEP.ViewModel = "models/weapons/arc9/signalis/c_uplp_signalis_spas12.mdl"
SWEP.WorldModel = "models/weapons/arc9/w_uplp_spas.mdl"

SWEP.MirrorVMWM = true
SWEP.NoTPIKVMPos = true
-- SWEP.WorldModelMirror = "models/weapons/arc9/c_uplp_vepr.mdl"
SWEP.WorldModelOffset = {
    Pos = Vector(-5.5, 4, -5),
    Ang = Angle(-5, 0, 180),
    TPIKPos = Vector(-6, 2, -5),
    TPIKAng = Angle(0, 0, 180),
    Scale = 1
}

SWEP.ViewModelFOVBase = 66

SWEP.BobSettingsMove =  {0.85, -0.45, 0.5,    0.9, -1.5, 1.15}
SWEP.BobSettingsSpeed = {0.9, 1, 0.92,    1, 0.92, 0.8}

SWEP.ActivePos = Vector(0.2, 1, -1)
SWEP.ActiveAng = Angle(-0.9, -1.2, -2.5)

SWEP.SprintPos = Vector(0.532, -0.4, 0.5)
SWEP.SprintAng = Angle(19, -20, -15)

SWEP.NearWallPos = Vector(4, -2.1, -9)
SWEP.NearWallAng = Angle(2, 33, -7)

SWEP.PeekPos = Vector(-0.75, 7.5, -4)
SWEP.PeekAng = Angle(0, 0, -40)

SWEP.AnimShoot = ACT_SHOTGUN_PUMP
SWEP.AnimReload = ACT_HL2MP_GESTURE_RELOAD_MAGIC
SWEP.NonTPIKAnimReload = ACT_HL2MP_GESTURE_RELOAD_SHOTGUN

SWEP.LaserAlwaysOnTargetInPeek = false

---- Weapon Stats and Behaviour
-- Damage
SWEP.DamageMax = 225
SWEP.DamageMin = 25
SWEP.DistributeDamage = true
SWEP.HeadshotDamage = 1
SWEP.DamageType = DMG_BULLET + DMG_BUCKSHOT

-- for faster falloff after ~5 meters
SWEP.SweetSpot = true
SWEP.SweetSpotDamage = 225
SWEP.SweetSpotRange = 2 / ARC9.HUToM
SWEP.SweetSpotWidth = 2 / ARC9.HUToM
SWEP.SweetSpotPeak = 2 / ARC9.HUToM

SWEP.BodyDamageMults = {
    [HITGROUP_HEAD] = 1,
    [HITGROUP_CHEST] = 1,
    [HITGROUP_STOMACH] = 1,
    [HITGROUP_LEFTARM] = 1,
    [HITGROUP_RIGHTARM] = 1,
    [HITGROUP_LEFTLEG] = 1,
    [HITGROUP_RIGHTLEG] = 1,
}

SWEP.Penetration = 12 -- Units of wood that can be penetrated
SWEP.ImpactForce = 9 -- How much kick things will have when hit

-- Range
SWEP.RangeMin = 2 / ARC9.HUToM
SWEP.RangeMax = 30 / ARC9.HUToM

-- Physical Bullets
SWEP.PhysBulletMuzzleVelocity = 365 / ARC9.HUToM
SWEP.PhysBulletGravity = 1.5
SWEP.PhysBulletDrag = 2

-- Magazine Info
SWEP.Ammo = "185x70mmflechette" -- What ammo type this gun uses.

SWEP.ChamberSize = 1
SWEP.ClipSize = 5

-- Recoil
SWEP.Recoil = 2 + 1
SWEP.RecoilUp = 1.2
SWEP.RecoilSide = 1.25

-- Additional recoil when firing rapidly
SWEP.RecoilMultRecoil = 1.75
SWEP.RecoilMultSights = 5

SWEP.RecoilRandomUp = 0.35
SWEP.RecoilRandomSide = 1

SWEP.RecoilRise = 1
SWEP.MaxRecoilBlowback = 0
SWEP.RecoilPunch = 1
SWEP.RecoilAutoControl = 1.25

SWEP.RecoilMultSights = 1
SWEP.RecoilMultCrouch = 0.75

-- Visual Recoil
SWEP.UseVisualRecoil						= true
SWEP.PhysicalVisualRecoil 					= true
SWEP.VisualRecoil = 1
SWEP.VisualRecoilMultSights = 0.1
SWEP.VisualRecoilCenter = Vector(2, -11, -2)
SWEP.VisualRecoilUp = -0.15 -- Vertical tilt
SWEP.VisualRecoilSide = -0.015 -- Horizontal tilt
SWEP.VisualRecoilRoll = 2 -- Roll tilt
SWEP.VisualRecoilPunch = 0.5 -- How far back visual recoil moves the gun
SWEP.VisualRecoilDampingConst = 120
SWEP.VisualRecoilSpringMagnitude = 0.44
--SWEP.VisualRecoilPositionBump = 5.5
--SWEP.VisualRecoilPositionBumpUp = 5

SWEP.VisualRecoilSpringPunchDamping = 3
SWEP.VisualRecoilMultHipFire = 0.75
SWEP.VisualRecoilUpHipFire = 6
SWEP.VisualRecoilSideHipFire = 0.05
SWEP.VisualRecoilRollHipFire = 2
SWEP.VisualRecoilPunchHipFire = 0.5
SWEP.VisualRecoilDampingConstHipFire = 8
SWEP.VisualRecoilPositionBumpUpHipFire = .5
SWEP.SubtleVisualRecoil 					= 5 -- multiplier, set to something to enable this thing
SWEP.SubtleVisualRecoilDirection 			= 0 -- roll angle, 5 is to right, -5 to left, 0 is nothing etc
SWEP.SubtleVisualRecoilSpeed 				= 1 -- speed of it, be careful with this, 0.3 - 1.75

SWEP.RecoilKick 							= 2
SWEP.RecoilKickDamping 						= 5.0 -- Camera recoil damping

-- Accuracy and Spread
SWEP.UseDispersion = true

SWEP.Spread = 0.055
SWEP.SpreadAddMidAir = 0.05
SWEP.SpreadAddSights = -0.03

SWEP.DispersionSpread = 0
SWEP.DispersionSpreadAddHipFire = 0.04

SWEP.DispersionSpreadAddRecoil = 0
SWEP.DispersionSpreadAddMove = 0.03
SWEP.DispersionSpreadAddMidAir = 0.05

SWEP.RecoilDissipationRate = 2
SWEP.RecoilResetTime = 0.22
SWEP.RecoilPerShot = 0.4
SWEP.RecoilMax = 2
SWEP.RecoilModifierCap = 1

-- Weapon handling
SWEP.FreeAimRadius = 0
SWEP.SpeedMult = 0.82 + 0.05 -- Walk speed multiplier
SWEP.SpeedMultSights = 0.67 / 0.85 -- When aiming

SWEP.AimDownSightsTime = 0.44 - 0.1 -- Time it takes to fully enter ADS
SWEP.SprintToFireTime = 0.42 - 0.1 -- Time it takes to fully enter sprint

SWEP.SwayAddSights = 1
SWEP.BarrelLength = 42

-- Melee

SWEP.Bash = false
SWEP.PrimaryBash = false
SWEP.BashWhileSprint = true
SWEP.PreBashTime = 0.25
SWEP.PostBashTime = 0.35
SWEP.BashDamage = 50
SWEP.BashLungeRange = 64
SWEP.BashRange = 100
SWEP.BashDamageType = DMG_SLASH
SWEP.BashDecal = "ManhackCut"
SWEP.BashImpact = false -- Creates a Impact effect that leaves a bullet hole.
SWEP.BashSpeed = 1

-- Shooting and Firemodes
SWEP.RPM = 300 -- How fast gun shoot -- as fast for cycle anim to play instantly

SWEP.Num = 8 -- How many bullets shot at once
SWEP.SlamFire = false -- Manual action weapons cycle themselves

SWEP.Firemodes = {
    { Mode = 1, -- Pump
        PrintName = ARC9:GetPhrase("uplp_firemode_pump"),
        ManualAction = true,
        ManualActionNoLastCycle = true,
        NoShellEjectManualAction = true,
        SuppressEmptySuffix = true,
        DispersionSpreadAddHipFire = -0.01,
    },
}

SWEP.NoFiremodeWhenEmpty = true
SWEP.FiremodeSound = "" -- we will have own in sound tables

SWEP.ShootPitch = 90
SWEP.ShootPitchVariation = 5
SWEP.ShootVolume = 125
SWEP.ShootVolumeActual = 1

-- HoldType Info
SWEP.HoldType = "shotgun"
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
     Pos = Vector(-2.625, -2, 0.25),
     Ang = Angle(0.025, 0, 0),
     Magnification = 1.15,
     ViewModelFOV = 55,
}

SWEP.IronSightsHook = function(self) -- If any attachments equipped should alter Irons
    local attached = self:GetElements()

     if attached["uplp_signalis_spas12_slimline"] and !attached["uplp_signalis_spas12_rail"] then
        return {
             Pos = Vector(-2.625, -2, 0.575),
             Ang = Angle(0, 0, 0),
             Magnification = 1.15,
             ViewModelFOV = 55,
        }
    end

     if attached["uplp_signalis_spas12_stock_solid"] then
        return {
             Pos = Vector(-2.625, -6, 0.25),
		     Ang = Angle(0.025, 0, 0),
		     Magnification = 1.15,
		     ViewModelFOV = 55,
        }
    end

end

-- Customization Menu Info
SWEP.CustomizePos = Vector(22, 30, 3.25)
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
SWEP.NoCrosshairShootTimeGap = true

---- Sounds

-- urbna!
local pathUT = "uplp_urban_temp/870/"
local pathUTREAL = "uplp_rz/mossberg/"
local pathUTSaiga = "uplp_urban_temp/vepr/"
local pathUTM82 = "uplp_urban_temp/m82/"
local pathUTSPAS = "uplp_urban_temp/spas12/"
local pathUTC = "uplp_urban_temp/common/"
local pathSG = "uplp_urban_temp/signalis_spas12/"

SWEP.ShootSound = {
    pathSG .. "spas12-1.wav",
    pathSG .. "spas12-2.wav",
    pathSG .. "spas12-3.wav",
    pathSG .. "spas12-4.wav",
}

SWEP.ShootSoundSilenced = {
    pathUTSPAS .. "fire_supp.wav",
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
    [1] = "bullet1",
    [2] = "bullet2",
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
    pathSG .. "spas12_insert.wav",
	pathSG .. "spas12_insert-01.wav",
	pathSG .. "spas12_insert-02.wav",
	pathSG .. "spas12_insert-03.wav",
	pathSG .. "spas12_insert-04.wav",
	pathSG .. "spas12_insert-05.wav",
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
    local eles = swep:GetElements()

    local empty = swep:Clip1() == 0

    if anim == "reload_start" or anim == "reload_start_empty" then
        if empty then
            timer.Simple(0.12, function()
                if IsValid(swep) then swep:SetLoadedRounds(1) end -- magswap doesnt want to replinish our ammo!
            end)

            if swep:GetOwner():GetAmmoCount(swep.Ammo) <= 1 then
                swep.dontcontinuereload = true
                return "reload_start_empty_only"
			else
				return "reload_start_empty"
            end
        end
    elseif anim == "reload_finish" or anim == "reload_insert" then
        if swep.dontcontinuereload then
            swep.dontcontinuereload = nil
            return "idle"
        end
    end
	
    return anim
end

-- Animations
SWEP.Animations = {
    ["idle"] = {
        Source = "idle",
    },
    ["ready"] = {
        Source = "ready",
        EventTable = {
            { s = pathSG .. "spas12_draw.wav", t = 2 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "spas12_pumpback.wav", t = 5 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "spas12_pumpforward.wav", t = 17 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_4.ogg", t = 39 / 60, c = ca },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.01, lhik = 0 },
            { t = 0.4, lhik = 1 },
            { t = 0.9, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },

    ["draw"] = {
        Source = "draw",
        EventTable = {
            { s = pathUTC .. "cloth_3.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "spas12_draw.wav", t = 2 / 30, c = ca, v = 0.8 },
        },
    },
    ["holster"] = {
        Source = "holster",
        MinProgress = 0.5,
        IKTimeLine = { { t = 0, lhik = 1 } },
        EventTable = {
            { s = UTCrattle, t = 0 / 30, c = ca, v = 0.8 },
        },
    },

    ["fire"] = {
        Source = {"fire"},
        IKTimeLine = { { t = 0, lhik = 1 } },
		MinProgress = 1,
        EventTable = {
            { s = mechh, t = 0, v = 0.25 },
        },
    },
	
	["bash"] = {
        Source = "melee",
    },

    ["cycle"] = {
        Source = {"cycle_1", "cycle_2", "cycle_3"},
        IKTimeLine = { { t = 0, lhik = 1 } },
        EjectAt = 3.5 / 30,
		MinProgress = 0.8,
        EventTable = {
            { s = pathSG .. "spas12_pumpback.wav", t = 1 / 30, v = 0.6 },
            { s = pathSG .. "spas12_pumpforward.wav", t = 6 / 30, v = 0.6 },
        },
    },
	["cycle_slam"] = {
        Source = {"cycle_1", "cycle_2", "cycle_3"},
        IKTimeLine = { { t = 0, lhik = 1 } },
        EjectAt = 3.5 / 30,
		MinProgress = 0.5,
        EventTable = {
            { s = pathSG .. "spas12_pumpback.wav", t = 1 / 30, v = 0.6 },
            { s = pathSG .. "spas12_pumpforward.wav", t = 6 / 30, v = 0.6 },
        },
    },

    -- Reloads --

    ["reload_start"] = {
        Source = "reload_start",
        RestoreAmmo = 1,
        -- MinProgress= 0.75,
        EventTable = {
            { s = UTCrattle, t = 0 / 30, c = ca, v = 0.8 },
            { s = ShellInsert, t = 13.5 / 30, v = 0.6 },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.01, lhik = 1 },
            { t = 0.33, lhik = 0 },
        },
    },
    ["reload_start_empty"] = {
        Source = "reload_start_empty",
        -- MinProgress= 0.65,
        EjectAt = 0.15,
        RestoreAmmo = 2,
        EventTable = {
            { s = pathSG .. "spas12_pumpback.wav", t = 1 / 30, v = 0.6 },
            { s = UTCrattle, t = 3 / 30, c = ca, v = 0.8 },
            { s = ShellInsert, t = 24 / 30, v = 0.6 },
            { s = pathSG .. "spas12_pumpforward.wav", t = 37 / 30, v = 0.6 },
            { s = ShellInsert, t = 57 / 30, v = 0.6 },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 1 },
            { t = 0.325, lhik = 0 },
            { t = 0.5, lhik = 0 },
            { t = 0.625, lhik = 1 },
            { t = 0.7, lhik = 0 },
        },
    },

    ["reload_start_empty_only"] = {
        Source = "reload_start_empty_only",
        RestoreAmmo = 1,
        EjectAt = 0.15,
        MinProgress= 0.35,
        EventTable = {
            { s = pathSG .. "spas12_pumpback.wav", t = 1 / 30, v = 0.6 },
            { s = UTCrattle, t = 3 / 30, c = ca, v = 0.8 },
            { s = ShellInsert, t = 24 / 30, v = 0.6 },
            { s = pathSG .. "spas12_pumpforward.wav", t = 37 / 30, v = 0.6 },
            { s = UTCrattle, t = 44 / 30, v = 0.6 },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 1 },
            { t = 0.325, lhik = 0 },
            { t = 0.5, lhik = 0 },
            { t = 0.625, lhik = 1 },
            { t = 0.7, lhik = 0 },
        },
    },

    ["reload_insert"] = {
        Source = "reload_insert",
        MinProgress = 0.5,
        EventTable = {
            { s = ShellInsert, t = 12 / 30, v = 0.6 },
        },
    },

    ["reload_finish"] = {
        Source = "reload_end",
        MinProgress = 0.75,
        EventTable = {
            { s = UTCrattle, t = 2 / 30, c = ca, v = 0.8 },
        },
        IKTimeLine = {
            { t = 0, lhik = 0 },
            { t = 0.01, lhik = 0 },
            { t = 0.66, lhik = 1 },
        },
    },

    ["inspect"] = {
        Source = "look",
		MinProgress = 0.95,
        FireASAP = true,
		--MinProgress = 0.57,
		--EjectAt = 64 / 30,
		--RestoreAmmo = -1,
		-- lmao lose ammo from inspecting the gun NERD!
        EventTable = {
            { s = pathUTC .. "cloth_4.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-03.ogg", t = 5 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_2.ogg", t = 40 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-04.ogg", t = 50 / 30, c = ca, v = 0.8 },
            { s = pathSG .. "spas12_pumpback.wav", t = 61 / 30, c = ca, v = 1 },
            { s = pathSG .. "spas12_pumpforward.wav", t = 88 / 30, c = ca, v = 1 },
            { s = pathUTC .. "cloth_2.ogg", t = 83 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-02.ogg", t = 90 / 30, c = ca, v = 0.8 },
            {hide = 1, t = 0},
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.35, lhik = 0 },
            { t = 0.5, lhik = 1 },
            { t = 1, lhik = 1 },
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
}

---- Attachments

SWEP.Hook_ModifyBodygroups = function(wep, data)
    local eles = data.elements
    local mdl = data.model
	local tac = eles["uplp_tac_used"]
	--local muzz = eles["uplp_muzzle_used"]
	local muzz = wep:GetValue("MuzzleDevice")
	local bar = eles["uplp_bar_used"]
	local pa8, mid, short = eles["uplp_signalis_spas12_slimline"], eles["uplp_signalis_spas12_bar_mid"], eles["uplp_signalis_spas12_bar_short"]
	local bayo, rail = eles["uplp_signalis_spas12_bayomount"], eles["uplp_signalis_spas12_rail"]
	
if !muzz then
	if bar then
        if mid then mdl:SetBodygroup(9, 1) end
        if short then mdl:SetBodygroup(9, 2) end
		end
	else mdl:SetBodygroup(9, 3) end
	
if pa8 and !rail then
	if bar then
        if mid then mdl:SetBodygroup(8, 3) end
        if short then mdl:SetBodygroup(8, 5) end
		else mdl:SetBodygroup(8, 1) end
	end
	
	    if tac and !pa8 then
        if bayo then mdl:SetBodygroup(5, 2) 
        else mdl:SetBodygroup(5, 1) end
		else mdl:SetBodygroup(5, 0) end
		
	if pa8 and tac then mdl:SetBodygroup(5, 3) end
end

SWEP.AttachmentElements = {

    -- RECEIVER
    ["uplp_signalis_spas12_slimline"] = { Bodygroups = { { 0, 1 } } ,
	AttPosMods = {
        [8] = { Pos = Vector(0,0,-2.6),},
        [6] = { Pos = Vector(0, 0, -1.51),} } }, 


    -- BARRELS
	["uplp_signalis_spas12_bar_mid"] = { Bodygroups = { { 7, 1 }, { 8, 2 } } ,
	AttPosMods = {
        [2] = { Pos = Vector(-0.1, -0.05, 21.35), } } },
	
	["uplp_signalis_spas12_bar_short"] = { Bodygroups = { { 7, 2 }, { 8, 4 } } ,
	AttPosMods = {
        [2] = { Pos = Vector(-0.1, -0.05, 19.15), } } },
	
    --["uplp_signalis_spas12_bar_short"] = { Bodygroups = { { 7, 2 }, { 9, 2 }, { 8, 4 } } },


    -- STOCKS
    ["uplp_spas_stock_folding_e"] = { Bodygroups = { { 1, 0 } } },
    ["uplp_spas_stock_folding_f"] = { Bodygroups = { { 1, 1 } } },
	["uplp_signalis_spas12_stock_solid"] = { Bodygroups = { { 6, 1 } } },
		

    -- ATTS
	["uplp_signalis_spas12_laser"] = { Bodygroups = { { 3, 1 } } },
	["uplp_signalis_spas12_bayomount"] = { Bodygroups = { { 3, 2 } } ,
	AttPosMods = {
        [5] = { Pos = Vector(-0.104640, 1.185389, 23.168034), } } },
	["uplp_optic_used"] = { Bodygroups = { { 4, 1 } } },
	--["uplp_muzzle_used"] = { Bodygroups = { { 9, 3 } } },
	
	
    -- SHELLS
    ["uplp_sg_shell_red"] = { Bodygroups = { { 2, 0 } } },
    ["uplp_sg_shell_blue"] = { Bodygroups = { { 2, 1 } } },
    ["uplp_sg_shell_black"] = { Bodygroups = { { 2, 2 } } },
    ["uplp_sg_shell_green"] = { Bodygroups = { { 2, 3 } } },
    ["uplp_sg_shell_orange"] = { Bodygroups = { { 2, 4 } } },
    ["uplp_sg_shell_yellow"] = { Bodygroups = { { 2, 5 } } },
}

SWEP.CustomPoseParamsHandler = function(swep, ent, iswm)
    local eles = swep:GetElements()
    if eles["uplp_grippose"] then
        ent:SetPoseParameter("owo", 0) -- different animations for grip stocks
    else
        ent:SetPoseParameter("owo", eles["uplp_gripposemoar"] and 1 or 0.7)
    end
end

local defatt = "arc9/def_att_icons/"
local defatt2 = "entities/uplp_attachements/def/"

SWEP.Attachments = {
    {
        PrintName = ARC9:GetPhrase("uplp_category_optic"),
        Category = {"uplp_optic_small", "uplp_optic_mid", "uplp_optic_micro", "uplp_signalis_optic_mid", "uplp_signalis_spas12_rail"},
        DefaultIcon = Material(defatt .. "optic.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(-0.09, -1.25, 0.4),
        Ang = Angle(90, 90, 180),
		RejectAttachments = {
        ["uplp_optic_compm4"] = true,
        },
        ExcludeElements = {"uplp_no_optics"},
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_muzzle"),
        Category = {"uplp_molot_muzzle"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Scale = 1.5,
        Pos = Vector(-0.1, -0.05, 24.05),
        Ang = Angle(90, 90, 180),
        ExcludeElements = {"nomuz","uplp_signalis_spas12_bayomount"},
        RejectAttachments = {
			["uplp_sg_mz_vepr"] = true,
        }
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_ammo"),
        Category = {"uplp_signalis_sg_ammo"},
        Bone = "body",
        Pos = Vector(-0.1, 2, 5),
        Ang = Angle(90, 90, 180),
        Installed = "uplp_signalis_sg_shell_flech",
        Integral = "uplp_signalis_sg_shell_flech",
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_stock"),
        Category = {"uplp_signalis_spas12_stock"},
        DefaultIcon = Material(defatt2 .. "akstock.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(-0.1, 1.5, -4.5),
        Ang = Angle(90, 90, 180),
        Installed = "uplp_signalis_spas12_stock_folding",
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_tactical"),
        Category = {"uplp_signalis_spas12_tac"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		ExcludeElements = {
		"uplp_signalis_spas12_magshort", 
		"uplp_signalis_spas12_magmid",
		"uplp_spas_bar_short",
		"uplp_spas_bar_mid"
		},
        Bone = "body",
        Pos = Vector(-0.1, 2.45, 23.75),
        Ang = Angle(90, 90, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_tactical"),
        Category = {"uplp_signalis_tactical"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		ExcludeElements = {"uplp_signalis_spas12_magshort"},
        Bone = "tac",
        Pos = Vector(0, 0, 0.5),
		Icon_Offset = Vector(-0.5, 0, 0),
        Ang = Angle(90, 0, 90),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_internals"),
        Category = {"uplp_signalis_spas12_action"},
        DefaultIcon = Material(defatt2 .. "trigger.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "trigger",
        Pos = Vector(0, 0, 0),
        Ang = Angle(0, 0, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_magazine"),
        Category = {"uplp_signalis_spas12_mag"},
        DefaultIcon = Material(defatt .. "barrel.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
		Installed = "uplp_signalis_spas12_magdef",
        Integral = "uplp_signalis_spas12_magdef",
        Pos = Vector(0, 0, 0),
		Icon_Offset = Vector(0, 1.25, 19.5),
        Ang = Angle(0, 0, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_receiver"),
        Category = {"uplp_signalis_spas12_receiver"},
        --DefaultIcon = Material(defatt2 .. "trigger.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0, 0.5, 0),
        Ang = Angle(0, 0, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_barrel"),
        Category = {"uplp_signalis_spas12_barrel"},
        DefaultIcon = Material(defatt .. "barrel.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		Installed = "uplp_signalis_spas12_bar_long",
        Integral = "uplp_signalis_spas12_bar_long",
        Bone = "body",
        Pos = Vector(0, 0, 5),
        Ang = Angle(0, 0, 0),
    },

    -- Cosmetic shit
    {
        PrintName = ARC9:GetPhrase("uplp_category_charm"),
        Category = "charm",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0.45, 0, 3.625),
        Ang = Angle(90, 0, -90),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_sticker") .. " A",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/ein12_1.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
		ExcludeElements = {"uplp_optic_used"},
        Pos = Vector(0.6, 0.75, -1),
        Ang = Angle(90, 90, 180),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_sticker") .. " A",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/ein12_rail.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
		RequireElements = {"uplp_optic_used"},
        Pos = Vector(0.6, 0.75, -1),
        Ang = Angle(90, 90, 180),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_sticker") .. " B",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/ein12_2.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0, -0.75, -4),
        Ang = Angle(90, 90, 180),
    },
}

SWEP.HookP_NameChange = function(self, name)
    local att = self:GetElements()

    if att["uplp_signalis_spas12_slimline"] then
        name = ARC9:GetPhrase("uplp_weapon_signalis_pa8")
    end

    return name
end