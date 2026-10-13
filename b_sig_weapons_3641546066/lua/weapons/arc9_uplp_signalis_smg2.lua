AddCSLuaFile()
SWEP.Base = "arc9_uplp_base"
SWEP.Category = "ARC9 - Poly Arms (Signalis)"
SWEP.Spawnable = true

---- FUNDAMENTALS

SWEP.Slot = 2 -- Which slot the weapon is in; starts at 0
SWEP.SlotPos = 2

---- Name, Description, Class, Category and Trivia
SWEP.PrintName = ARC9:GetPhrase("uplp_weapon_signalis_smg2")
SWEP.Description = ARC9:GetPhrase("uplp_weapon_signalis_smg2_desc")

SWEP.Class = ARC9:GetPhrase("uplp_class_weapon_smg") -- In the Customization Menu
SWEP.SubCategory = ARC9:GetPhrase("uplp_category_weapon_smg") -- In the Spawnmenu

SWEP.Trivia = {
    [ ARC9:GetPhrase( "uplp_realname" ) ] = ARC9:GetPhrase("uplp_weapon_signalis_smg2_real"),
    [ ARC9:GetPhrase( "uplp_manufacturer" ) ] = ARC9:GetPhrase( "uplp_weapon_signalis_manufacturer" ),
    [ ARC9:GetPhrase( "uplp_caliber" ) ] = ARC9:GetPhrase( "uplp_caliber_signalis_8mm"),
    [ ARC9:GetPhrase( "uplp_mechanism" ) ] = string.format( ARC9:GetPhrase("uplp_mechanism_2" ),
                                                                        ARC9:GetPhrase( "uplp_mechanism_delayed" ),
                                                                        ARC9:GetPhrase( "uplp_mechanism_closedbolt" ) ),
    [ ARC9:GetPhrase( "uplp_country" ) ] = ARC9:GetPhrase( "uplp_country_eusan" ),
    [ ARC9:GetPhrase( "uplp_year" ) ] = string.format( ARC9:GetPhrase("uplp_year_present"), "??? / 1984" ),
}

SWEP.Credits = {
    [ ARC9:GetPhrase( "uplp_lua" ) ] = "Moka, UMP45, Shootnstar",
    [ ARC9:GetPhrase( "uplp_assets" ) ] = "rose-engine, th30, Shootnstar",
    [ ARC9:GetPhrase( "uplp_animations" ) ] = "Darsu, Partexedd",
    [ ARC9:GetPhrase( "uplp_sounds" ) ] = "rose-engine, New World Interactive, Shootnstar",
    [ ARC9:GetPhrase( "uplp_general" ) ] = "UMP45, Shootnstar",
}

SWEP.StandardPresets = {

}

SWEP.DefaultBodygroups = "00000000" -- Might as well prepare for the future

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
SWEP.CamQCA = 3
SWEP.CamOffsetAng = Angle(0, 0, 90)

---- View & Worldmodel
SWEP.ViewModel = "models/weapons/arc9/signalis/c_uplp_signalis_smg2.mdl"
SWEP.WorldModel = "models/weapons/arc9/w_uplp_mp5.mdl"

SWEP.MirrorVMWM = true
SWEP.NoTPIKVMPos = true
-- SWEP.WorldModelMirror = "models/weapons/arc9/c_uplp_mp5.mdl"
SWEP.WorldModelOffset = {
    Pos = Vector(-3.5, 3, -8),
    Ang = Angle(0, 0, 180),
    TPIKPos = Vector(-9.5, 0, 0),
    TPIKAng = Angle(0, 0, 180),
    Scale = 1
}

SWEP.ViewModelFOVBase = 65
SWEP.ActivePos = Vector(-0.5, 2, -0.4)
SWEP.ActiveAng = Angle(0.15, 0.7, -3)

SWEP.OneHandedSprint = false
SWEP.SprintAng = Angle(2, 33, -7)
SWEP.SprintPos = Vector(4, -2.1, -9)

SWEP.BobSettingsMove =  {1.2, -0.8, 1.3,    0.6, 1.5, 1.2}
SWEP.BobSettingsSpeed = {0.91, 1, 1.0,    1, 0.92, 0.8}

SWEP.AnimShoot = ACT_HL2MP_GESTURE_RANGE_ATTACK_SMG1
SWEP.AnimReload = ACT_HL2MP_GESTURE_RELOAD_MAGIC

SWEP.LaserAlwaysOnTargetInPeek = true

SWEP.PeekAng = Angle(-0.1, 0.2, -35)

---- Weapon Stats and Behaviour
-- Damage
SWEP.DamageMax = 22
SWEP.DamageMin = 16
SWEP.DamageType = DMG_BULLET

SWEP.BodyDamageMults = {
    [HITGROUP_HEAD] = 2,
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
SWEP.RangeMin = 10 / ARC9.HUToM
SWEP.RangeMax = 50 / ARC9.HUToM

-- Physical Bullets
SWEP.PhysBulletMuzzleVelocity = 350 * 39.37
SWEP.PhysBulletGravity = 1.5
SWEP.PhysBulletDrag = 1.5

-- Magazine Info
SWEP.Ammo = "8x22mm" -- What ammo type this gun uses.

SWEP.ChamberSize = 1
SWEP.ClipSize = 30

-- Recoil
SWEP.Recoil = 1
SWEP.RecoilUp = 0.55
SWEP.RecoilSide = 0.3

SWEP.RecoilRandomUp = 0.5
SWEP.RecoilRandomSide = 0.5

SWEP.RecoilRise = 0
SWEP.MaxRecoilBlowback = 0
SWEP.RecoilPunch = 0
SWEP.RecoilAutoControl = 1.25

SWEP.RecoilMultSights = 1
SWEP.RecoilMultCrouch = 0.75

-- Visual Recoil
SWEP.VisualRecoil = 1
SWEP.PhysicalVisualRecoil = true
SWEP.VisualRecoilMultSights = 0.5
SWEP.VisualRecoilCenter = Vector(2, 11, 2)
SWEP.VisualRecoilUp = 0.03 -- Vertical tilt
SWEP.VisualRecoilSide = -0.008 -- Horizontal tilt
SWEP.VisualRecoilRoll = 0.1 -- Roll tilt
SWEP.VisualRecoilPunch = 0.5 -- How far back visual recoil moves the gun
SWEP.VisualRecoilDampingConst = 80
SWEP.VisualRecoilSpringMagnitude = 0.44
SWEP.VisualRecoilPositionBumpUp = .25

SWEP.VisualRecoilMultHipFire = 1
SWEP.VisualRecoilUpHipFire = 0.55
SWEP.VisualRecoilSideHipFire = -0.1
SWEP.VisualRecoilRollHipFire = 20
SWEP.VisualRecoilPunchHipFire = 1.75
SWEP.VisualRecoilDampingConstHipFire = 45
SWEP.VisualRecoilPositionBumpUpHipFire = .5

-- Accuracy and Spread
SWEP.Spread = 0.0036
SWEP.SpreadAddHipFire = 0.006

SWEP.SpreadAddRecoil = 0.005
SWEP.SpreadAddMove = 0.01
SWEP.SpreadAddMidAir = 0.1

SWEP.SpreadMultSights = 1
SWEP.SpreadMultMove = 1

SWEP.RecoilDissipationRate = 10
SWEP.RecoilResetTime = 0.015
SWEP.RecoilPerShot = 1 / 12
SWEP.RecoilModifierCap = 1
SWEP.RecoilMax = 1

-- Weapon handling
SWEP.FreeAimRadius = 0
SWEP.SpeedMult = 0.97 -- Walk speed multiplier
SWEP.SpeedMultSights = 0.75 -- When aiming
SWEP.SpeedMultShooting = 0.85

SWEP.SwayAddSights = 1 -- Either using Kurz handguard or any stock removes this
SWEP.BarrelLength = 28

SWEP.AimDownSightsTime = 0.36 - 0.1
SWEP.SprintToFireTime = 0.33 - 0.1

-- Shooting and Firemodes
SWEP.RPM = 660 -- How fast gun shoot
SWEP.HeatCapacity = 100 * 1.5 -- For suppresors; how many shots for full heat With big silencer (Small silencers will make this number lower down to 70%)

SWEP.Num = 1 -- How many bullets shot at once

SWEP.Firemodes = {
    { 
		Mode = -1, -- Full
		PoseParam = 1 
	},
    { 
		Mode = 3, -- 3-Shot
		RunawayBurst = true,
		RecoilAutoControlMult = 2,
		PostBurstDelay = 0.2,
		PoseParam = 1.5
	},
    { 
		Mode = 1, -- Semi
		RPM = 450,
		PoseParam = 2
	},
}

SWEP.ShootPitch = 95
SWEP.ShootVolume = 120

-- HoldType Info
SWEP.HoldType = "smg"
SWEP.HoldTypeSprint = "normal"
SWEP.HoldTypeHolstered = nil
SWEP.HoldTypeSights = "smg"
SWEP.HoldTypeCustomize = "slam"
SWEP.HoldTypeNPC = "smg"

-- NPC Info
SWEP.NPCWeaponType = "weapon_smg"
SWEP.NPCWeight = 60

-- Iron Sight and Sight Info
SWEP.IronSights = {
     Pos = Vector(-2.375, -2, 0.73),
     Ang = Angle(0.97, 0.15, 0),
     Magnification = 1.15,
     ViewModelFOV = 65,
}

-- Customization Menu Info
SWEP.CustomizePos = Vector(12.5, 28, 4)
SWEP.CustomizeAng = Angle(90, 0, 0)
SWEP.CustomizeRotateAnchor = Vector(12.5, -3, -3)

SWEP.CustomizeSnapshotPos = Vector(-1, 10, 2)
SWEP.CustomizeSnapshotFOV = 90

-- Dropped Magazine
SWEP.ShouldDropMag = false
SWEP.ShouldDropMagEmpty = false
SWEP.DropMagazineModel = "models/weapons/arc9/uplp/signalis/smg2_mag.mdl"
SWEP.DropMagazineTime = 0.63
SWEP.DropMagazineQCA = 4
SWEP.DropMagazinePos = Vector(0, 0, 0)
SWEP.DropMagazineAng = Angle(90, 90, 90)
SWEP.DropMagazineVelocity = Vector(0, -60, 0)

---- Sounds

-- urbna!
local pathUT = "uplp_urban_temp/signalis_smg2/"
local pathRZ = "uplp_urban_temp/mp5/"
local pathUTREAL = "uplp_rz/mp5/"
local pathUTC = "uplp_urban_temp/common/"

SWEP.ShootSound = {
    pathUT .. "smg2-1.wav",
}

SWEP.ShootSoundSilenced = {
    pathRZ .. "fire-sup-01.wav",
    pathRZ .. "fire-sup-02.wav",
    pathRZ .. "fire-sup-03.wav",
}

SWEP.ShootSoundSilencedIndoor = SWEP.ShootSoundSilenced

SWEP.DistantShootSound = {
    pathRZ .. "fire-dist-01.wav",
    pathRZ .. "fire-dist-02.wav",
    pathRZ .. "fire-dist-03.wav",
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

SWEP.DryFireSound = pathUT .. "smg2_empty.wav"


---- Animations
-- HideBones, BulletBones, etc.
SWEP.BulletBones = {
    [1] = "bulletchamber",
    [2] = "bullet1",
    [3] = "bullet2",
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
        "bulletchamber",
    },
}


-- Animations

local mechh = {
    pathRZ .. "mech-01.wav",
    pathRZ .. "mech-02.wav",
    pathRZ .. "mech-03.wav",
    pathRZ .. "mech-04.wav",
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

SWEP.Hook_TranslateAnimation = function(self, anim) -- If any attachments equipped should alter Irons
    local attached = self:GetElements()

     if anim == "draw" and attached["uplp_signalis_smg2_stock_extended"] then
        return anim .. "_ext"
    end

end

SWEP.Animations = {
    ["idle"] = {
        Source = "idle",
        IKTimeLine = { { t = 0, lhik = 1 } },
    },
	["idle_empty"] = {
        Source = "idle_empty",
        IKTimeLine = { { t = 0, lhik = 1 } },
    },
    ["ready"] = {
        Source = "ready",
        EventTable = {
            { s = pathUTC .. "raise.ogg", t = 2 / 30, c = ca, v = 0.6 },
            { s = pathUT .. "smg2_boltforward.wav", t = 0.3, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_2.ogg", t = 0.45, c = ca, v = 0.6 },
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
        MinProgress = 0.8,
		Mult = 1,
        FireASAP = true,
        EventTable = {
            { s = pathUTC .. "cloth_3.ogg", t = 0 / 30, c = ca, v = 0.6 },
        },
    },
	["draw_empty"] = {
        Source = "draw_empty",
        MinProgress = 0.8,
		Mult = 1,
        FireASAP = true,
        EventTable = {
            { s = pathUTC .. "cloth_3.ogg", t = 0 / 30, c = ca, v = 0.6 },
        },
    },
	["draw_ext"] = {
        Source = "draw",
        MinProgress = 0.8,
		Mult = 2,
        FireASAP = true,
        EventTable = {
            { s = pathUTC .. "cloth_3.ogg", t = 0 / 30, c = ca, v = 0.6 },
        },
    },
	["draw_empty_ext"] = {
        Source = "draw_empty",
        MinProgress = 0.8,
		Mult = 2,
        FireASAP = true,
        EventTable = {
            { s = pathUTC .. "cloth_3.ogg", t = 0 / 30, c = ca, v = 0.6 },
        },
    },
    ["holster"] = {
        Source = "holster",
        MinProgress = 0.5,
		Mult = 0.75,
        EventTable = {
            { s = pathUTC .. "cloth_3.ogg", t = 0 / 30, c = ca, v = 0.6 },
        },
        IKTimeLine = { { t = 0, lhik = 1 } },
    },
	["holster_empty"] = {
        Source = "holster_empty",
        MinProgress = 0.5,
		Mult = 0.75,
        EventTable = {
            { s = pathUTC .. "cloth_3.ogg", t = 0 / 30, c = ca, v = 0.6 },
        },
        IKTimeLine = { { t = 0, lhik = 1 } },
    },

    ["fire"] = {
        Source = {"fire"},
        ShellEjectAt = 0.01,
        IKTimeLine = { { t = 0, lhik = 1 } },
        EventTable = {
            { s = mechh, t = 0 },
        },
    },
	["fire_empty"] = {
        Source = {"fire_empty"},
        ShellEjectAt = 0.01,
        IKTimeLine = { { t = 0, lhik = 1 } },
        EventTable = {
            { s = mechh, t = 0 },
        },
    },


    -- Reloads --

    ["reload"] = {
        Source = "reload",
        MinProgress = 0.95,
        PeekProgress = 0.875,
        RefillProgress = 0.7,
        FireASAP = true,
        DropMagAt = 0.6,
        Mult = 1,
        EventTable = {
            { s = pathUTC .. "rattle2.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUT .. "smg2_magout.wav", t = 0.27*0.9, c = ca, v = 0.8 },
            { s = pathUT .. "smg2_magin.wav", t = 1.02*0.9, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_4.ogg", t = 1.3*0.9, c = ca, v = 0.8 },

            {hide = 0, t = 0},
            {hide = 1, t = 0.6},
            {hide = 0, t = 0.75}
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.625, lhik = 0 },
            { t = 0.95, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },
    ["reload_empty"] = {
        Source = "reload_empty",
        MinProgress = 0.95,
        PeekProgress = 0.825,
        RefillProgress = 0.75,
        FireASAP = true,
        DropMagAt = 0.6,
		MagSwapTime = 0.8,
        Mult = 1,
        EventTable = {
            { s = pathUTC .. "rattle2.ogg", t = 0, c = ca, v = 0.8 },
            { s = pathUT .. "smg2_magout.wav", t = 0.25, c = ca, v = 0.8 },
            { s = pathUT .. "smg2_magin.wav", t = 0.95, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_1.ogg", t = 1.2, c = ca, v = 0.5 },
			{ s = pathUT .. "smg2_boltback.wav", t = 1.5, c = ca, v = 0.75 },
            { s = pathUT .. "smg2_boltrelease.wav", t = 1.7, c = ca, v = 0.75 },
            { s = pathUTC .. "cloth_4.ogg", t = 2.0, c = ca, v = 0.8 },

            {hide = 0, t = 0},
            {hide = 1, t = 1.05},
            {hide = 0, t = 1.2}
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.75, lhik = 0 },
            { t = 0.95, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },

    ["reload_empty_catch"] = {
        Source = "reload_empty_catch",
        MinProgress = 0.85,
        PeekProgress = 0.8,
        RefillProgress = 0.725,
        MagSwapTime = 0.8,
        FireASAP = true,
        Mult = 1,
        DropMagAt = 0.6,
        EventTable = {
            { s = pathUTC .. "rattle2.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUT .. "smg2_magout.wav", t = 0.25*0.9, c = ca, v = 0.8 },
            { s = pathUTC .. "magpouch_pull_small.ogg", t = 0.5*0.9, v = 0.6 },
            -- { s = pathUT .. "magin.ogg", t = 1.03, c = ca, v = 0.8 },
            { s = pathUT .. "smg2_magin.wav", t = 1.05*0.9, c = ca, v = 0.8 },

            { s = pathUT .. "smg2_boltrelease.wav", t = 1.3, c = ca, v = 0.8 },

            { s = pathUTC .. "cloth_4.ogg", t = 1.4, c = ca, v = 0.8 },

            {hide = 0, t = 0},
            {hide = 1, t = 0.6},
            {hide = 0, t = 0.75}
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.1, lhik = 0 },
            { t = 0.7, lhik = 0 },
            { t = 0.9, lhik = 1 },
            { t = 1, lhik = 1 },
        },
    },

    -- Inspecc --

    ["inspect"] = {
        Source = "inspect",
        FireASAP = true,
        MinProgress = 0.925,
        EventTable = {
            { s = pathUTC .. "cloth_1.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-02.ogg", t = 5 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_2.ogg", t = 70 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-04.ogg", t = 67 / 30, c = ca, v = 0.8 },
            { s = pathUT .. "smg2_boltback.wav", t = 88 / 30, c = ca, v = 0.5 },
            { s = pathUT .. "smg2_boltforward.wav", t = 111 / 30, c = ca, v = 1 },
            { s = pathUTC .. "cloth_3.ogg", t = 119 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-03.ogg", t = 127 / 30, c = ca, v = 0.8 },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.825, lhik = 0 },
            { t = 1, lhik = 1 },
        },
    },
	
	["inspect_empty"] = {
        Source = "inspect_empty",
        FireASAP = true,
        MinProgress = 0.925,
        EventTable = {
            { s = pathUTC .. "cloth_1.ogg", t = 0 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-02.ogg", t = 5 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "cloth_2.ogg", t = 70 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-04.ogg", t = 67 / 30, c = ca, v = 0.8 },
            { s = pathUT .. "smg2_empty_boltback.wav", t = 88 / 30, c = ca, v = 0.5 },
            { s = pathUT .. "smg2_empty_boltforward.wav", t = 111 / 30, c = ca, v = 1 },
            { s = pathUTC .. "cloth_3.ogg", t = 119 / 30, c = ca, v = 0.8 },
            { s = pathUTC .. "movement-rifle-03.ogg", t = 127 / 30, c = ca, v = 0.8 },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.825, lhik = 0 },
            { t = 1, lhik = 1 },
        },
    },

    -- Firemodee --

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

    ["firemode_1"] = {
        Source = "firemode_1",
        EventTable = {
            { s = pathUTC .. "movement-rifle-02.ogg", t = 0 / 30, c = ca, v = 0.2 },
            { s = pathUT .. "smg2_selector.wav", t = 5 / 30, c = ca, v = 0.8 },
        },
    },
	
	["firemode_1_empty"] = {
        Source = "firemode_1_empty",
        EventTable = {
            { s = pathUTC .. "movement-rifle-02.ogg", t = 0 / 30, c = ca, v = 0.2 },
            { s = pathUT .. "smg2_selector.wav", t = 5 / 30, c = ca, v = 0.8 },
        },
    },
	
    ["firemode_2"] = {
        Source = "firemode_2",
        EventTable = {
            { s = pathUTC .. "movement-rifle-02.ogg", t = 0 / 30, c = ca, v = 0.2 },
            { s = pathUT .. "smg2_selector.wav", t = 5 / 30, c = ca, v = 0.8 },
        },
    },
	
	["firemode_2_empty"] = {
        Source = "firemode_2_empty",
        EventTable = {
            { s = pathUTC .. "movement-rifle-02.ogg", t = 0 / 30, c = ca, v = 0.2 },
            { s = pathUT .. "smg2_selector.wav", t = 5 / 30, c = ca, v = 0.8 },
        },
    },
	
    ["firemode_3"] = {
        Source = "firemode_3",
        EventTable = {
            { s = pathUTC .. "movement-rifle-02.ogg", t  = 0 / 30, c = ca, v = 0.2 },
            { s = pathUT .. "smg2_selector.wav", t = 7 / 30, c = ca, v = 0.8 },
        },
    },
	
	["firemode_3_empty"] = {
        Source = "firemode_3_empty",
        EventTable = {
            { s = pathUTC .. "movement-rifle-02.ogg", t  = 0 / 30, c = ca, v = 0.2 },
            { s = pathUT .. "smg2_selector.wav", t = 7 / 30, c = ca, v = 0.8 },
        },
    },
	
}

SWEP.DeployTime = 1

---- Attachments

SWEP.AttachmentElements = {

    -- STOCKS & GRIPS
    ["uplp_signalis_smg2_stock_extended"] = { Bodygroups={ { 3, 1 } } },
	["uplp_signalis_smg2_foregrip"] = { Bodygroups={ { 5, 1 } } },
	["uplp_optic_used"] = { Bodygroups={ { 1, 1 }, { 7, 1 } } },

    -- OTHER
	["uplp_signalis_smg2_mag_15"] = { Bodygroups={ { 2, 1 } } },
    ["uplp_signalis_smg2_supp_LV"] = { Bodygroups={ { 4, 1 } } },
	["uplp_tac_used"] = { Bodygroups={ { 6, 1 } } },

}

local defatt = "arc9/def_att_icons/"
local defatt2 = "entities/uplp_attachements/def/"

SWEP.Attachments = {
    {
        PrintName = ARC9:GetPhrase("uplp_category_optic"),
        Category = {"uplp_optic_micro", "uplp_optic_small", "uplp_optic_mid", "uplp_mp5_optic", "uplp_signalis_optic_mid"},
        DefaultIcon = Material(defatt .. "optic.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0, -2.45, 1),
        Ang = Angle(90, 90, 180),
        Icon_Offset = Vector(0, 0, 0),
		RejectAttachments = {
        ["uplp_optic_compm4"] = true,
        },
        CorrectiveAng = Angle(0.6, -1.25, 0),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_grip"),
        Category = {"uplp_signalis_smg2_grip"},
        DefaultIcon = Material(defatt2 .. "grip.png", "mips smooth"),
		--Hidden = true,
		Installed = "uplp_signalis_smg2_foregrip",
		Integral = "uplp_signalis_smg2_foregrip",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0, 0.5, 10),
        Ang = Angle(90, 90, 180),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_tactical"),
        Category = {"uplp_signalis_smg2_tac"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "laseradj",
        Pos = Vector(1.085, 1.45, -1.5),
        Ang = Angle(90, 90, -90), --(90, 90, -90)
		LaserCorrectionAngle = Angle(0.45, 0, 0),
        Icon_Offset = Vector(0, 0, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_magazine"),
        Category = {"uplp_signalis_smg2_mag"},
		DefaultIcon = Material(defatt2 .. "vityazmag.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "mag",
        Pos = Vector(0, 0, -0.4),
        Ang = Angle(90, 90, 180),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_tactical"),
        Category = {"uplp_signalis_tactical"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(1.486670, -0.228159, 8.144435),
        Ang = Angle(90, 0, 90), --(90, 90, -90)
		LaserCorrectionAngle = Angle(0, 0, -0.4),
        Icon_Offset = Vector(0, 0, 0),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_stock"),
        Category = {"uplp_signalis_smg2_stock"},
        DefaultIcon = Material(defatt2 .. "mp7stock.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0, 0.35, -5),
        Ang = Angle(90, 90, 180),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_muzzle"),
        Category = {"uplp_signalis_smg2_muzzle"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0, -0.126, 7.175),
        Ang = Angle(90, 90, 0),
        --ExcludeElements = {"uplp_mp5_bar_sd"},
    },


    -- Cosmetic shit
    {
        PrintName = ARC9:GetPhrase("uplp_category_charm"),
        Category = "charm",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0.7, 1.5, 6.1),
        Ang = Angle(90, 0, -90),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_sticker") .. " A",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/smg2_1.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0.75, 0, 1.3),
        Ang = Angle(90, 90, 180),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_sticker") .. " B",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/smg2_2.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0.75, 1.1, -1.5),
        Ang = Angle(90, 90, 180),
    },
}