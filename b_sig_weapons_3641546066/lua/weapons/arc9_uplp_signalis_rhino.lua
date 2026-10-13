AddCSLuaFile()
SWEP.Base = "arc9_uplp_base"
SWEP.Category = "ARC9 - Poly Arms (Signalis)"
SWEP.Spawnable = true

---- FUNDAMENTALS

SWEP.Slot = 1 -- Which slot the weapon is in; starts at 0
SWEP.SlotPos = 4

---- Name, Description, Class, Category and Trivia
SWEP.PrintName = ARC9:GetPhrase("uplp_weapon_signalis_rhino")
SWEP.Description = ARC9:GetPhrase("uplp_weapon_signalis_rhino_desc")

SWEP.Class = ARC9:GetPhrase("uplp_class_weapon_revolver") -- In the Customization Menu
SWEP.SubCategory = ARC9:GetPhrase("uplp_category_weapon_pistol") -- In the Spawnmenu

SWEP.Trivia = {
    [ ARC9:GetPhrase( "uplp_realname" ) ] = ARC9:GetPhrase("uplp_weapon_signalis_rhino_real"),
    [ ARC9:GetPhrase( "uplp_manufacturer" ) ] = ARC9:GetPhrase( "uplp_weapon_signalis_manufacturer" ),
    [ ARC9:GetPhrase( "uplp_caliber" ) ] = ARC9:GetPhrase( "uplp_caliber_signalis_12mm"),
    [ ARC9:GetPhrase( "uplp_mechanism" ) ] = ARC9:GetPhrase( "uplp_mechanism_doubleactionsingleaction"),
	[ ARC9:GetPhrase( "uplp_country" ) ] = ARC9:GetPhrase( "uplp_country_eusan" ),
    [ ARC9:GetPhrase( "uplp_year" ) ] = string.format( ARC9:GetPhrase("uplp_year_present"), "??? / 2008" ),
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

---- Muzzle Effects, Shell Effects, Camera
SWEP.MuzzleParticle = "muzzleflash_1"
SWEP.MuzzleEffectQCA = 1

SWEP.TracerColor = Color(208, 105, 44)
SWEP.TracerNum = 1
SWEP.TracerSize = 1

SWEP.NoShellEject = true
SWEP.NoShellEjectManualAction = true

SWEP.ShellModel = "models/weapons/arc9/uplp/signalis/shells/shell_12mm.mdl"
SWEP.ShellScale = 1
SWEP.ShellPitch = 90
SWEP.ShellVolume = 0.25
SWEP.ShellVelocity = 0.1
SWEP.ShellSounds = ARC9.ShellSoundsTable

SWEP.ExtraShellModels = {
    [1] = {
        model = "models/weapons/arc9/uplp/signalis/shells/shell_12mm_unspent.mdl",
        physbox = Vector(1, 1, 1),
        smoke = false
    },
}
SWEP.CaseEffectQCA = 2
SWEP.CamQCA = 3
SWEP.CamOffsetAng = Angle(0, 0, 90)

---- View & Worldmodel
SWEP.ViewModel = "models/weapons/arc9/signalis/c_uplp_signalis_rhino.mdl"
SWEP.WorldModel = "models/weapons/arc9/w_uplp_deagle.mdl"

SWEP.MirrorVMWM = true
SWEP.NoTPIKVMPos = true
SWEP.WorldModelOffset = {
    Pos = Vector(-9, 3, -4.6),
    Ang = Angle(0, -5, 180),
    TPIKPos = Vector(-12, 3, -1),
    TPIKAng = Angle(-5, 0, 180),
	TPIKPosSightOffset = Vector(6, 0, -5),
	TPIKPosReloadOffset = Vector(0, 0, 0),
	TPIKAngReloadOffset = Angle(0, 0, 0),
    Scale = 1
}

SWEP.ActivePos = Vector(-1, 0, -0.75)
SWEP.ActiveAng = Angle(0, 0.3, -8)

SWEP.ViewModelFOVBase = 70

SWEP.BobSettingsMove =  {0.85, -0.45, 0.5,    0.9, -1.5, 1.15}
SWEP.BobSettingsSpeed = {0.9, 1, 0.92,    1, 0.92, 0.8}

SWEP.AnimShoot = ACT_HL2MP_GESTURE_RANGE_ATTACK_AR2
SWEP.AnimReload = ACT_HL2MP_GESTURE_RELOAD_MAGIC
SWEP.NonTPIKAnimReload = ACT_HL2MP_GESTURE_RELOAD_REVOLVER
SWEP.AnimMelee = ACT_HL2MP_GESTURE_RANGE_ATTACK_KNIFE 
SWEP.NonTPIKAnimMelee = ACT_HL2MP_GESTURE_RANGE_ATTACK_KNIFE
SWEP.ReloadInSights = false

---- Weapon Stats and Behaviour
-- Damage
SWEP.DamageMax = 75
SWEP.DamageMin = 25
SWEP.DamageType = DMG_BULLET

SWEP.BodyDamageMults = {
    [HITGROUP_HEAD] = 2.5,
    [HITGROUP_CHEST] = 1.1,
    [HITGROUP_STOMACH] = 1,
    [HITGROUP_LEFTARM] = 1,
    [HITGROUP_RIGHTARM] = 1,
    [HITGROUP_LEFTLEG] = 0.8,
    [HITGROUP_RIGHTLEG] = 0.8,
}

SWEP.Penetration = 4 -- Units of wood that can be penetrated
SWEP.ImpactForce = 15 -- How much kick things will have when hit

SWEP.BashImpact = false
SWEP.BashDecal = ""
SWEP.SprintToFireTime = 0.5

-- Damage
SWEP.BashDamage = 40
SWEP.BashDamageType = DMG_CLUB

-- Range
SWEP.BashRange = 1.7 / ARC9.HUToM
SWEP.BashLungeRange = 1 / ARC9.HUToM

-- Timings
SWEP.PreBashTime = 0.4
SWEP.PostBashTime = 0.7

-- Range
SWEP.RangeMin = 12 / ARC9.HUToM
SWEP.RangeMax = 48 / ARC9.HUToM

-- Physical Bullets
SWEP.PhysBulletMuzzleVelocity = 470 * 39.37
SWEP.PhysBulletGravity = 1.5
SWEP.PhysBulletDrag = 1.5

-- Magazine Info
SWEP.Ammo = "12x41mmsr" -- What ammo type this gun uses.

SWEP.ChamberSize = 0
SWEP.ClipSize = 6

-- Recoil
SWEP.Recoil = 4
SWEP.RecoilUp = 2
SWEP.RecoilSide = 0.5

SWEP.RecoilRandomUp = 0.75
SWEP.RecoilRandomSide = 0.5

SWEP.RecoilRise = 10
SWEP.MaxRecoilBlowback = 0
SWEP.RecoilPunch = 0
SWEP.RecoilAutoControl = 1.5

SWEP.RecoilMultSights = 0.95
SWEP.RecoilMultCrouch = 0.75
SWEP.RecoilKick = 4.1

-- Visual Recoil
SWEP.UseVisualRecoil				  = true
SWEP.PhysicalVisualRecoil 		      = true
SWEP.VisualRecoil                     = 1
SWEP.VisualRecoilMultSights           = 1
SWEP.VisualRecoilCenter               = Vector(2, 11, -5)
SWEP.VisualRecoilUp                   = -0.15 -- Vertical tilt
SWEP.VisualRecoilSide                 = -0.015 -- Horizontal tilt
SWEP.VisualRecoilRoll                 = 30 -- Roll tilt
SWEP.VisualRecoilPunch                = 10 -- How far back visual recoil moves the gun
SWEP.VisualRecoilDampingConst         = 4
SWEP.VisualRecoilSpringMagnitude      = 0.44
SWEP.VisualRecoilPositionBumpUp       = .25

SWEP.VisualRecoilMultHipFire = 1
SWEP.VisualRecoilUpHipFire = 2
SWEP.VisualRecoilSideHipFire = -0.1
SWEP.VisualRecoilRollHipFire = 20
SWEP.VisualRecoilPunchHipFire = 2
SWEP.VisualRecoilDampingConstHipFire = 45
SWEP.VisualRecoilPositionBumpUpHipFire = .5

SWEP.SubtleVisualRecoil = 1.4
SWEP.SubtleVisualRecoilHipFire = 2
SWEP.SubtleVisualRecoilDirection = 0
SWEP.SubtleVisualRecoilSpeed = 0.25

-- Accuracy and Spread
SWEP.Spread = 0.002
SWEP.SpreadAddHipFire = 0.02

SWEP.SpreadAddRecoil = 0.025
SWEP.SpreadAddMove = 0.01
SWEP.SpreadAddMidAir = 0.05

SWEP.SpreadMultSights = 1
SWEP.SpreadMultMove = 1

SWEP.RecoilDissipationRate = 4
SWEP.RecoilResetTime = 0.01
SWEP.RecoilPerShot = 1 / 3
SWEP.RecoilModifierCap = 0
SWEP.RecoilMax = 3

-- Weapon handling
SWEP.LaserAlwaysOnTargetInPeek = false
SWEP.NoFireDuringSighting = true
SWEP.FreeAimRadius = 0
SWEP.Sway = 0.2
SWEP.SpeedMult = 1 -- Walk speed multiplier
SWEP.SpeedMultSights = 0.85 -- When aiming

SWEP.BarrelLength = 20
SWEP.SpreadAddBipod = -0.003
SWEP.RecoilMultBipod = 0.5
SWEP.VisualRecoilMultBipod = 0
SWEP.SwayMultBipod = 0.25
SWEP.RecoilPerShotMultBipod = 1

SWEP.AimDownSightsTime = 0.18
SWEP.SprintToFireTime = 0.16

-- Shooting and Firemodes
SWEP.RPM = 120 -- How fast gun shoot
SWEP.HeatCapacity = 50 * 2 -- For suppresors; how many shots for full heat With big silencer (Small silencers will make this number lower down to 70%)
SWEP.TriggerDelay = true
SWEP.TriggerDelayTime = 0.1
SWEP.Num = 1 -- How many bullets shot at once

SWEP.Firemodes = {
    { Mode = 1, PrintName = ARC9:GetPhrase("uplp_mechanism_doubleaction"), uplp_semi = false  },
    { Mode = 1, PrintName = ARC9:GetPhrase("uplp_mechanism_singleaction"), ManualAction = true, RPM = 200, TriggerDelay = false, RecoilKickMult = 0.75, uplp_semi = false },
}

SWEP.NoForceSetLoadedRoundsOnReload = true
SWEP.ManualActionNoLastCycle = false
SWEP.ManualActionEjectAnyway = false
SWEP.FiremodeAnimLock = true

SWEP.ShootPitch = 90
SWEP.ShootVolume = 120

-- HoldType Info
SWEP.HoldType = "revolver"
SWEP.HoldTypeSprint = "pistol"
SWEP.HoldTypeHolstered = "slam"
SWEP.HoldTypeSights = "revolver"
SWEP.HoldTypeCustomize = "slam"
SWEP.HoldTypeNPC = "revolver"

-- NPC Info
SWEP.NPCWeaponType = "weapon_357"
SWEP.NPCWeight = 70

-- Iron Sight and Sight Info
SWEP.IronSights = {
     Pos = Vector(-2.695, -1, 1.03),
     Ang = Angle(0, 0.3, 0),
     Magnification = 1.1,
     ViewModelFOV = 70,
}

SWEP.PeekPos = Vector(-0.5, 0, -6.5)
SWEP.PeekAng = Angle(0, 0, -60)

SWEP.PeekPosReloading = Vector(0.5, 0, -1)
SWEP.PeekAngReloading = Angle(0, 0.4, -5)

SWEP.OneHandedSprint = false
SWEP.SprintAng = Angle(2, 33, -7)
SWEP.SprintPos = Vector(4, -2.1, -9)
SWEP.HoldTypeSprint = "normal"

-- Customization Menu Info
SWEP.CustomizePos = Vector(14, 30, 2.5)
SWEP.CustomizeAng = Angle(90, 0, 0)
SWEP.CustomizeRotateAnchor = Vector(15, -1.93, -3)

SWEP.CustomizeSnapshotPos = Vector(0, 5, 0)
SWEP.CustomizeSnapshotFOV = 70

-- Dropped Magazine
SWEP.ShouldDropMag = false
SWEP.ShouldDropMagEmpty = true
SWEP.DropMagazineModel = "models/weapons/arc9/uplp/signalis/einhorn_loader_dropped.mdl"
SWEP.DropMagazineTime = 1337
SWEP.DropMagazineQCA = 11
SWEP.DropMagazinePos = Vector(0, 0, 0)
SWEP.DropMagazineAng = Angle(0, 90, 90)
SWEP.DropMagazineVelocity = Vector(0, -60, -20)

---- Sounds

local pathUTC = "uplp_urban_temp/common/"
local pathSH = "uplp_urban_temp/signalis_shield/"
local pathUT = "uplp_urban_temp/57/"
local pathSG = "uplp_urban_temp/signalis_rhino/"
local pathDeagle = ")uplp_urban_temp/deagle/"

SWEP.MeleeSwingSound = {
    pathSH .. "shield_push_01.wav",
    pathSH .. "shield_push_01.wav",
}

SWEP.MeleeHitSound = {
    pathSH .. "melee_shield_01.wav",
    pathSH .. "melee_shield_02.wav",
}

SWEP.MeleeHitWallSound = {
    pathSH .. "shield_impact_world1.wav",
    pathSH .. "shield_impact_world2.wav",
}


local randcloth = {
    pathUTC .. "cloth_1.ogg",
    pathUTC .. "cloth_2.ogg",
    pathUTC .. "cloth_4.ogg",
    pathUTC .. "cloth_5.ogg",
}

local swing = {
    pathSH .. "shield_swing_miss1.wav",
    pathSH .. "shield_swing_miss2.wav",
}

SWEP.ShootSound = {
    pathSG .. "rhino-1.wav",
    pathSG .. "rhino-2.wav",
    pathSG .. "rhino-3.wav",
    pathSG .. "rhino-4.wav",
}

SWEP.ShootSoundIndoor = {
    pathSG .. "indoor/rhino-1.wav",
    pathSG .. "indoor/rhino-2.wav",
    pathSG .. "indoor/rhino-3.wav",
    pathSG .. "indoor/rhino-4.wav",
}

SWEP.ShootSoundSilenced = {
    "uplp_urban_temp/awp/338/fire-sup-01.wav",
    "uplp_urban_temp/awp/338/fire-sup-02.wav",
    "uplp_urban_temp/awp/338/fire-sup-03.wav",
}

SWEP.ShootSoundSilencedIndoor = SWEP.ShootSoundSilenced

SWEP.DistantShootSound = {
    pathDeagle .. "tails/fire-dist-50ae-pistol-ext-01.wav",
    pathDeagle .. "tails/fire-dist-50ae-pistol-ext-02.wav",
    pathDeagle .. "tails/fire-dist-50ae-pistol-ext-03.wav",
}

SWEP.DistantShootSoundIndoor = {
    pathDeagle .. "tails/fire-dist-50ae-pistol-int-01.wav",
    pathDeagle .. "tails/fire-dist-50ae-pistol-int-02.wav",
    pathDeagle .. "tails/fire-dist-50ae-pistol-int-03.wav",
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

---- Animations
-- HideBones, BulletBones, etc.
SWEP.BulletBones = {
    [1] = "round001",
	[2] = "round002",
	[3] = "round003",
	[4] = "round004",
	[5] = "round005",
	[6] = "round006",
}

SWEP.ReloadHideBonesFirstPerson = false

local mechh = {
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

SWEP.HideBones = {
    "speedreloader",
	"shield",
}

SWEP.ReloadHideBoneTables = {
    [1] = {
        "speedreloader",
    }
}

SWEP.Hook_TranslateAnimation = function(swep, anim)
	local fm = swep:GetFiremode()
	if anim == "dryfire" and fm == 2 then return anim .. "_sa" end
	if anim == "fire" and fm == 2 then return anim .. "_sa" end
	if anim == "idle" and fm == 2 then return anim .. "_sa" end
	if anim == "reload" and fm == 2 then return anim .. "_sa" end
	if anim == "inspect" and fm == 2 then return anim .. "_sa" end
	if anim == "draw" and fm == 2 then return anim .. "_sa" end
	if anim == "holster" and fm == 2 then return anim .. "_sa" end
end

-- Animations
SWEP.Animations = {
     ["idle"] = {
        Source = "idle",
    },
	
	["idle_sa"] = {
        Source = "idle_cocked",
    },
	
	["idle_shield"] = {
        Source = "idle_shield",
    },
	
	["enter_sights_shield"] = {
        Source = "enter_sight_shield",
		Mult = 3,
		MinProgress = 0.8,
    },
	
	["exit_sights_shield"] = {
        Source = "exit_sight_shield",
		Mult = 3,
		MinProgress = 0.8,
    },
	
	["idle_sights_shield"] = {
        Source = "idle_shield",
    },
	
	["blowback"] = {
        Source = {"blowback1", "blowback2"},
    },
	
    ["bash"] = {
        Source = {"bash1", "bash2", "bash3"},
		Mult = 0.85,
        
        MinProgress = 0.4,
        FireASAP = true,

        EventTable = {
            { s = randcloth, t = 0 },
			{ s = swing, t = 0.3 },
        },
    },
	
	["ready_shield"] = {
        Source = "draw_shield",
        MinProgress = 86 / 60,
        EventTable = {
            { s = pathSH .. "shield_equip_01.wav", t = 0 / 60, c = ca, v = 0.8 },
        },
    },

    ["draw_shield"] = {
        Source = "draw_shield",
        MinProgress = 0.4,
        FireASAP = true,
        EventTable = {
            { s = pathSH .. "shield_equip_01.wav", t = 0 / 60, c = ca, v = 0.8 },
        },
    },
	
	["holster_shield"] = {
        Source = "holster_shield",
        MinProgress = 1,
		Mult = 0.9,
        EventTable = {
            {s = pathUTC .. "cloth_2.ogg", t = 0},
        },
    },
	
	["inspect_shield"] = {
        Source = "inspect_shield",
        MinProgress = 0.8,
        FireASAP = true,
        EventTable = {
            { s = pathUTC .. "cloth_5.ogg", t = 2 / 30, c = ca },
            { s = pathUTC .. "cloth_2.ogg", t = 40 / 30, c = ca },
            { s = pathUTC .. "cloth_4.ogg", t = 60 / 30, c = ca },
            { s = pathUTC .. "cloth_1.ogg", t = 110 / 30, c = ca },
        },
    },
	
	["dryfire_shield"] = {
        Source = "dryfire_shield",
		Mult = 0.7,
        SoundTable = {
            { s = pathSG .. "rhino_inspect_close.wav", t = 0 }
        },
    },
	
    ["ready"] = {
        Source = "ready",
        MinProgress = 86 / 60,
        SoundTable = {
            {s = pathUTC .. "raise.ogg", t = 0},
            { s = pathSG .. "rhino_close.wav", t = 0.2 },
            {s = pathUTC .. "cloth_4.ogg", t = 0.55},
        },
    },
    ["draw"] = {
        Source = "draw",
        Time = 0.7,
        SoundTable = {
            {s = pathSG .. "draw.ogg", t = 0}, -- Not Temporary
            {s = pathUTC .. "raise.ogg", t = 0.05},
        },
    },
	["draw_sa"] = {
        Source = "draw_cocked",
        Time = 0.7,
        SoundTable = {
            {s = pathSG .. "draw.ogg", t = 0}, -- Not Temporary
            {s = pathUTC .. "raise.ogg", t = 0.05},
        },
    },
	
    ["holster"] = {
        Source = "holster",
        Time = 0.5,
        SoundTable = {
            {s = pathUTC .. "cloth_2.ogg", t = 0},
            {s = pathSG .. "holster.ogg", t = 0.12}, -- Not Temporary
        },
    },
	["holster_sa"] = {
        Source = "holster_cocked",
        Time = 0.5,
        SoundTable = {
            {s = pathUTC .. "cloth_2.ogg", t = 0},
            {s = pathSG .. "holster.ogg", t = 0.12}, -- Not Temporary
        },
    },

    ["fire"] = {
        Source = "fire",
		Mult = 1,
        SoundTable = {
            { s = pathSG .. "rhino_hammer.wav", t = 0 }
        },
    },
	["fire_shield"] = {
        Source = "fire_shield",
		Mult = 1,
        SoundTable = {
            { s = pathSG .. "rhino_hammer.wav", t = 0 }
        },
    },
	
	["fire_sa"] = {
        Source = "fire",
		Mult = 1,
		NoIdle = true,
        SoundTable = {
            { s = pathSG .. "rhino_hammer.wav", t = 0 }
        },
    },
	
	["fire_shotgun"] = {
        Source = "fire_shotgun",
		Mult = 1.25,
        SoundTable = {
            { s = pathSG .. "rhino_hammer.wav", t = 0 }
        },
    },
	["fire_shotgun_shield"] = {
        Source = "fire_shield",
		Mult = 1.25,
        SoundTable = {
            { s = pathSG .. "rhino_hammer.wav", t = 0 }
        },
    },
	
	["fire_bipod"] = {
        Source = "fire_bipod",
		Mult = 1,
        SoundTable = {
            { s = pathSG .. "rhino_hammer.wav", t = 0 }
        },
    },
	
	["cycle"] = {
        Source = "cocking",
        -- Time = 1,
        --ShellEjectAt = 0.01,
		MinProgress = 0.7,
        EventTable = { { s = pathSG .. "rhino_cock.wav", t = 0.1 } },
    },
	
    ["dryfire"] = {
        Source = "dryfire",
        SoundTable = {
            { s = pathSG .. "rhino_inspect_close.wav", t = 0 }
        },
    },
	
	["dryfire_sa"] = {
        Source = "dryfire_sact",
        EventTable = { 
		{ s = pathSG .. "rhino_inspect_close.wav", t = 1 / 60, v = 0.6 }, 
		{ s = pathSG .. "rhino_cock.wav", t = 18 / 60, v = 0.6 } 
		},
    },

    ["trigger"] = {
        Source = "trigger",
        MinProgress = 0.1,
        SoundTable = {
            { s = pathSG .. "rhino_inspect_close.wav", t = 0 }
        },
    },
	["trigger_shield"] = {
        Source = "trigger_shield",
        MinProgress = 0.1,
        SoundTable = {
            { s = pathSG .. "rhino_inspect_close.wav", t = 0 }
        },
    },
	
	["trigger_shotgun"] = {
        Source = "trigger",
        MinProgress = 0.2,
		Mult = 1.25,
        SoundTable = {
            { s = pathSG .. "rhino_inspect_close.wav", t = 0 }
        },
    },

    ["firemode_1"] = {
        Source = "cocking",
        Time = 0.8,
        SoundTable = {
            { s = pathSG .. "rhino_cock.wav", t = 0.1 },
        }
    },
    ["firemode_2"] = {
        Source = "decocking",
        Time = 0.8,
        SoundTable = {
			{ s = pathSG .. "rhino_decock.wav", t = 0.1 },
        }
    },

    ["reload"] = {
        Source = "reload",
        MinProgress = 0.75,
		MagSwapTime = 1.5,
		DropMagAt = 2.55,
        EventTable = {
            { s = pathUTC .. "cloth_2.ogg", t = 0, c = ca },
            { s = pathSG .. "rhino_open.wav", t = 0.15 },
			{ s = pathSG .. "rhino_eject1.wav", t = 0.65 },
            { s = pathSG .. "rhino_eject2.wav", t = 0.85 },
			{ s = pathUTC .. "movement-pistol-02.ogg", t = 1.2, c = ca },
            { s = pathSG .. "rhino_speedloader.wav", t = 1.9 },
            { s = pathSG .. "rhino_close.wav", t = 2.4 },
			{ s = pathUTC .. "cloth_1.ogg", t = 2.5, c = ca },
			{hide = 1, t = 0},
			{hide = 0, t = 1.7},
			{hide = 1, t = 2.55},
			{shelleject = 1001, att = 5, t = 1.2 },
			{shelleject = 1002, att = 6, t = 1.2 },
			{shelleject = 1003, att = 7, t = 1.2 },
			{shelleject = 1004, att = 8, t = 1.2 },
			{shelleject = 1005, att = 9, t = 1.2 },
			{shelleject = 1006, att = 10, t = 1.2 },
        },
    },
	
	["reload_sa"] = {
        Source = "reload_cocked",
        MinProgress = 0.75,
		MagSwapTime = 1.5,
		DropMagAt = 2.55,
        EventTable = {
            { s = pathUTC .. "cloth_2.ogg", t = 0, c = ca },
            { s = pathSG .. "rhino_open.wav", t = 0.15 },
			{ s = pathSG .. "rhino_eject1.wav", t = 0.65 },
            { s = pathSG .. "rhino_eject2.wav", t = 0.85 },
			{ s = pathUTC .. "movement-pistol-02.ogg", t = 1.2, c = ca },
            { s = pathSG .. "rhino_speedloader.wav", t = 1.9 },
            { s = pathSG .. "rhino_close.wav", t = 2.4 },
			{ s = pathUTC .. "cloth_1.ogg", t = 2.5, c = ca },
			{hide = 1, t = 0},
			{hide = 0, t = 1.7},
			{hide = 1, t = 2.55},
			{shelleject = 1001, att = 5, t = 1.2 },
			{shelleject = 1002, att = 6, t = 1.2 },
			{shelleject = 1003, att = 7, t = 1.2 },
			{shelleject = 1004, att = 8, t = 1.2 },
			{shelleject = 1005, att = 9, t = 1.2 },
			{shelleject = 1006, att = 10, t = 1.2 },
        },
    },
	
	["reload_shield"] = {
        Source = "reload_shield",
        MinProgress = 0.75,
		MagSwapTime = 1.5,
		DropMagAt = 2.5,
        EventTable = {
            { s = pathUTC .. "cloth_2.ogg", t = 0, c = ca },
            { s = pathSG .. "rhino_open.wav", t = 0.15 },
			{ s = pathSG .. "rhino_eject1.wav", t = 0.65 + 0.25 },
            { s = pathSG .. "rhino_eject2.wav", t = 0.85 + 0.2 },
			{ s = pathUTC .. "movement-pistol-02.ogg", t = 1.2, c = ca },
            { s = pathSG .. "rhino_speedloader.wav", t = 1.9 },
            { s = pathSG .. "rhino_close.wav", t = 2.4 },
			{ s = pathUTC .. "cloth_1.ogg", t = 2.5, c = ca },
			{hide = 1, t = 0},
			{hide = 0, t = 1.7},
			{hide = 1, t = 2.55},
			{shelleject = 1001, att = 5, t = 1 },
			{shelleject = 1002, att = 6, t = 1 },
			{shelleject = 1003, att = 7, t = 1 },
			{shelleject = 1004, att = 8, t = 1 },
			{shelleject = 1005, att = 9, t = 1 },
			{shelleject = 1006, att = 10, t = 1 },
        },
    },
	
	["enter_bipod"] = {
        Source = "bipod_open",
		Mult = 1.5,
    },

    -- Inspecc --

    ["inspect"] = {
        Source = "inspect",
		Time = 4.4,
        EventTable = {
            { s = pathUTC .. "cloth_2.ogg", t = 5 / 30, c = ca },
            { s = pathUTC .. "movement-pistol-02.ogg", t = 52 / 30, c = ca },
            { s = pathUTC .. "cloth_4.ogg", t = 56 / 30, c = ca, v = 0.5 },
            { s = pathUTC .. "cloth_1.ogg", t = 92 / 30, c = ca },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.75, lhik = 0 },
            { t = 1, lhik = 1 },
        },
    },
	
	["inspect_sa"] = {
        Source = "inspect_cocked",
		Time = 4.4,
        EventTable = {
            { s = pathUTC .. "cloth_2.ogg", t = 5 / 30, c = ca },
            { s = pathUTC .. "movement-pistol-02.ogg", t = 52 / 30, c = ca },
            { s = pathUTC .. "cloth_4.ogg", t = 56 / 30, c = ca, v = 0.5 },
            { s = pathUTC .. "cloth_1.ogg", t = 92 / 30, c = ca },
        },
        IKTimeLine = {
            { t = 0, lhik = 1 },
            { t = 0.15, lhik = 0 },
            { t = 0.75, lhik = 0 },
            { t = 1, lhik = 1 },
        },
    },
}

---- Attachments

SWEP.Hook_ModifyBodygroups = function(wep, data)
    local eles = data.elements
    local mdl = data.model

	if wep:GetBipod() then
		if wep:GetEnterBipodTime() + 1 < CurTime() then
			mdl:SetBodygroup(4, 2)
		end
	else
		mdl:SetBodygroup(4,1)
	end
    if !eles["uplp_signalis_rhino_bipod"] then mdl:SetBodygroup(4, 0) end
	
end

SWEP.AttachmentElements = {
	-- BARRELS
    ["uplp_signalis_rhino_long"] = { Bodygroups = { { 0, 1 } }, AttPosMods = {
    [2] = { Pos = Vector(13.175, -2.27, 0.0275), },
    }},
	["uplp_signalis_rhino_longer"] = { Bodygroups = { { 0, 2 } } },
	["uplp_signalis_rhino_grip_mateba"] = { Bodygroups = { { 3, 1 } } },
	["uplp_signalis_rhino_bipod"] = { Bodygroups = { { 4, 1 } } },
	["uplp_tac_used"] = { Bodygroups={ { 5, 1 } } },
	["uplp_signalis_rhino_shield"] = { Bodygroups={ { 6, 1 } } },
	["uplp_signalis_laser_pistol"] = { Bodygroups={ { 5, 1 } } },
	-- AMMO
    ["uplp_signalis_rhino_ammo_shotgun"] = { Bodygroups = { { 1, 1 } } },
	["uplp_signalis_rhino_ammo_fmj"] = { Bodygroups = { { 1, 2 } } },
	["uplp_signalis_rhino_ammo_ap"] = { Bodygroups = { { 1, 3 } } },
	["uplp_signalis_rhino_ammo_match"] = { Bodygroups = { { 1, 4 } } },
}

SWEP.AttachmentTableOverrides = {
     ["uplp_signalis_2_5xscope"] = {
         ModelBodygroups = "1"
     },
	 ["uplp_signalis_flashlight_pistol"] = {
		 ModelOffset = Vector(0, 0, 0.0875)
     }
}

local defatt = "arc9/def_att_icons/"
local defatt2 = "entities/uplp_attachements/def/"

SWEP.Attachments = {
	{
        PrintName = ARC9:GetPhrase("uplp_category_barrel"),
        Category = {"uplp_signalis_rhino_barrel"},
        DefaultIcon = Material(defatt .. "barrel.png", "mips smooth"),
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(6.5, -1.8, 0),
        Ang = Angle(0, 0, 0),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_tactical"),
        Category = {"uplp_signalis_rhino_tac"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		ExcludeElements = {"uplp_signalis_rhino_longer"},
        Bone = "body",
        Pos = Vector(10.175, -2.27, 0.0275),
		Icon_Offset = Vector(-4, -0.68, -0.027),
        Ang = Angle(0, 0, 0),
		LaserCorrectionAngle = Angle(0.2, 0, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_ammo"),
		DefaultIcon = Material(defatt .. "ammotype_sg.png", "mips smooth"),
        Category = {"uplp_signalis_rhino_ammo"},
		Installed = "uplp_signalis_rhino_ammo_hp",
        Integral = "uplp_signalis_rhino_ammo_hp",
        Bone = "chamber",
        Pos = Vector(-2, 0, 0),
        Ang = Angle(0, 0, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_pistol_grip"),
		DefaultIcon = Material(defatt2 .. "argrip.png", "mips smooth"),
        Category = {"uplp_signalis_rhino_grip"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0, 0.5, 0),
        Ang = Angle(0, 0, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_internals"),
		DefaultIcon = Material(defatt2 .. "trigger.png", "mips smooth"),
        Category = {"uplp_signalis_rhino_trig"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(3, -0.5, 0),
        Ang = Angle(0, 0, 0),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_tactical"),
        Category = {"uplp_signalis_tactical"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "tac",
		RequireElements = {"uplp_signalis_rhino_longer"},
		LaserCorrectionAngle = Angle(0, 0, -0.1),
        Pos = Vector(0, 0, 0),--(-4, 1.57, 0.0275),
        Ang = Angle(0, 0, 90),
		MergeSlots = {7},
    },
	{
        PrintName = "",
        Category = {"uplp_signalis_tactical_pistol"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		RequireElements = {"uplp_signalis_rhino_longer"},
		LaserCorrectionAngle = Angle(0, 0, -0.1),
		Hidden = true,
        Bone = "tac",
        Pos = Vector(-0.325, 0, 0),--(-2.9, 1.7, 0.0275),
        Ang = Angle(0, 0, -90),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_extra"),
        Category = {"uplp_signalis_rhino_shield"},
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(0, -1.8, -2.5),
        Ang = Angle(0, 0, 0),
    },


    -- Cosmetic shit
    {
        PrintName = ARC9:GetPhrase("uplp_category_charm"),
        Category = "charm",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
        Pos = Vector(5.75, -1.75, -0.54),
        Ang = Angle(0, 0, -90),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_charm") .. " (Shield)",
        Category = "charm",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "shield",
		RequireElements = {"uplp_signalis_shield"},
        Pos = Vector(-0.25, 2, 0),
        Ang = Angle(-90, 0, -90),
		Icon_Offset = Vector(20, 80, -10),
		RejectAttachments = {
			["charm_gs_clock"] = true,
			["charm_gs_killcounter"] = true,
			["charm_gs_sticker"] = true,
		},
    },
	{
        PrintName = "Shield Emblem",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/shield_1.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
		RequireElements = {"uplp_signalis_shield"},
        Pos = Vector(3, -5, -4),
        Ang = Angle(90, 90, 180),
    },
    {
        PrintName = "Shield Right",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/shield_2.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
		RequireElements = {"uplp_signalis_shield"},
        Pos = Vector(2, -2.5, -4),
        Ang = Angle(90, 90, 180),
    },
	{
        PrintName = "Shield Left",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/shield_3.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "body",
		RequireElements = {"uplp_signalis_shield"},
        Pos = Vector(4, -2.5, -4),
        Ang = Angle(90, 90, 180),
    },
}

--I stole this code from mw2019 pack. sorry!

SWEP.Hook_Think = function(self)
local insemi = self:GetValue("uplp_semi")
  function self:SprintLock()
    if !self:GetInSights() and insemi and !self:GetBipod() then return true end
    return false
  end
end



hook.Add("EntityTakeDamage", "signalis_shield_protection_einhorn", function(target, dmginfo)
    if (target:IsPlayer() && target:GetAngles():Forward():Dot((dmginfo:GetDamagePosition() - target:EyePos()):GetNormalized()) > 0) then
        local weapon = target:GetActiveWeapon()
		if (IsValid(weapon) && weapon:GetClass() == "arc9_uplp_signalis_rhino") then
		local insemi = weapon:GetValue("uplp_semi")
		--local enmweapon = enm:GetActiveWeapon()
        if !weapon:GetInMeleeAttack() and (dmginfo:IsDamageType(DMG_BULLET + DMG_BUCKSHOT + DMG_SLASH + DMG_CLUB) && !dmginfo:IsDamageType(DMG_AIRBOAT)) and !weapon:GetInSights() and insemi then
            local oldBlood = target:GetBloodColor()
            target:SetBloodColor(BLOOD_COLOR_MECH)
            if !weapon:GetReloading() then weapon:PlayAnimation("blowback") end

            -- Optional: Apply a force to simulate impact
            local forceDir = (target:GetPos() - dmginfo:GetDamagePosition()):GetNormalized()
            local force = forceDir * dmginfo:GetDamage() * 10
            target:SetVelocity(force)

            -- Optional: Create impact effect or sound
            local effectData = EffectData()
            effectData:SetOrigin(dmginfo:GetDamagePosition())
            util.Effect("MetalImpact", effectData)
            target:EmitSound("uplp_urban_temp/signalis_shield/impact.wav", 125, 100, 1, CHAN_AUTO)
            timer.Simple(0, function() target:SetBloodColor(oldBlood) end)
            return true
			end
		end
	end
end)