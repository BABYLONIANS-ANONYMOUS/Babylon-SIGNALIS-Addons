AddCSLuaFile()

SWEP.Base = "arc9_base"

SWEP.Spawnable = true
SWEP.Category = "Babylon: Signalis Additional Weapons"
SWEP.SubCategory = "Assault Rifles"

SWEP.PrintName = "G3A3"

SWEP.Class = "Assault Rifle"
SWEP.Trivia = {
    ["Country of Origin"] = "West Germany",
    ["Caliber"] = "7.62×51mm NATO",
    ["Weight (Loaded)"] = "4.38 kg",
    ["Projectile Weight"] = "144 gr",
    ["Muzzle Velocity"] = "2,625 ft/s",
    ["Muzzle Energy"] = "2,988 joules"
}

SWEP.Credits = {
    Author = "UR/UC authors",
}

SWEP.Description = [[Heckler & Koch's earliest major weapon design, conceived in collaboration with Spanish research group CETME. As a pioneer of the roller-delay system, its success within the Bundeswehr inspired HK to derive subsequent designs from its layout, including the MP5 submachine gun.

Well known for its excellent accuracy and range, but its powerful cartridge makes sustained fire difficult.]]

SWEP.ViewModel = "models/weapons/arccw/c_ur_g3.mdl"
SWEP.WorldModel = "models/weapons/arccw/c_ur_g3.mdl"

SWEP.Slot = 2

SWEP.MirrorVMWM = true
SWEP.NoTPIKVMPos = true
SWEP.WorldModelMirror = "models/weapons/arccw/c_ur_g3.mdl"
SWEP.WorldModelOffset = {
    Pos = Vector(-9.5, 6.2, -5.5),
    Ang = Angle(-7, 0, 180),
    Scale = 1,
    TPIKPos = Vector(-8.4, 5.5, -2.3),
    TPIKAng = Angle(-9, 0, 175)
}

-------------------------- DAMAGE PROFILE
SWEP.ARC9WeaponCategory = 4
SWEP.NPCWeight = 100
SWEP.DamageMax = 65 -- Damage done at point blank range
SWEP.DamageMin = 35 -- Damage done at maximum range

SWEP.DamageRand = 0.1 -- Damage varies randomly per shot by this fraction. 0.1 = +- 10% damage per shot.

SWEP.RangeMin = 5000 -- How far bullets retain their maximum damage for.
SWEP.RangeMax = 40000 -- In Hammer units, how far bullets can travel before dealing DamageMin.

SWEP.Penetration =20 -- Units of wood that can be penetrated by this gun.
SWEP.RicochetChance = 0.25

SWEP.ImpactForce = 11
SWEP.BarrelLength = 24 *1.5
-------------------------- PHYS BULLET BALLISTICS

SWEP.PhysBulletMuzzleVelocity = 2150 * 12
SWEP.PhysBulletGravity = 1.5
SWEP.PhysBulletDrag = 1.2

-------------------------- MAGAZINE

SWEP.Ammo = "762x51mm" -- What ammo type this gun uses.

SWEP.ChamberSize = 1 -- The amount of rounds this gun can chamber.
SWEP.ClipSize = 20 -- Self-explanatory.
SWEP.SupplyLimit = 6 -- Amount of magazines of ammo this gun can take from an ARC9 supply crate.
SWEP.SecondarySupplyLimit = 6 -- Amount of reserve UBGL magazines you can take.

SWEP.ReloadInSights = true -- This weapon can aim down sights while reloading.
SWEP.DrawCrosshair = true
SWEP.Crosshair = true

-------------------------- FIREMODES

SWEP.RPM = 520

SWEP.Firemodes = {
    {
        Mode = -1,
		PoseParam = 0,
    },
    {
        Mode = 2,

    },
    {
        Mode = 1,
		RPM = 450,
		PoseParam = 1,
    }
}


SWEP.Malfunction = true 
SWEP.MalfunctionNeverLastShoot = false 
SWEP.MalfunctionMeanShotsToFail = 1.5 * 450
SWEP.MalfunctionMeanShotsToFailMultHot = -0.2
SWEP.Overheat = true
SWEP.HeatCapacity = 200
SWEP.HeatDissipation = 2.5
SWEP.HeatPerShot = 2
SWEP.HeatLockout = false
-------------------------- RECOIL
SWEP.Recoil = 1.4


SWEP.RecoilUp = 0.6
SWEP.RecoilSide = 0.6 

SWEP.RecoilRandomUp = 0.3
SWEP.RecoilRandomSide = 0.3

SWEP.RecoilDissipationRate = 100 -- How much recoil dissipates per second.
SWEP.RecoilResetTime = 0 -- How long the gun must go before the recoil pattern starts to reset.

SWEP.RecoilAutoControl = 1 -- Multiplier for automatic recoil control.

SWEP.RecoilKick = 1

SWEP.RecoilMultCrouch = 0.7
SWEP.RecoilMultMove = 1.25
SWEP.RecoilMultSights = 0.6

SWEP.RecoilPunch = 1
-------------------------- VISUAL RECOIL

SWEP.UseVisualRecoil = true
SWEP.VisualRecoilPunch = 2
SWEP.VisualRecoilUp = 0.2

SWEP.VisualRecoilMultSights = 0.2
--SWEP.VisualRecoilPunchSights = 25
SWEP.VisualRecoilRoll = 5
SWEP.VisualRecoilSide = 0.2



-------------------------- SPREAD

SWEP.Spread = 0.002

SWEP.SpreadAddRecoil = 0.01
SWEP.SpreadMultRecoil = 1.1
SWEP.RecoilModifierCap = 1
SWEP.RecoilModifierCapSights = 0

SWEP.SpreadAddMove = 0.05
--SWEP.SpreadAddMidAir = 0
SWEP.SpreadAddHipFire = 0.06
SWEP.SpreadAddCrouch = -0.01
SWEP.SpreadSights = 2 * ARC9.MOAToAcc

-------------------------- HANDLING

SWEP.FreeAimRadius = 0
SWEP.FreeAimRadiusSights = 0
SWEP.AimDownSightsTime = 0.3 -- How long it takes to go from hip fire to aiming down sights.
SWEP.SprintToFireTime = 0.3 -- How long it takes to go from sprinting to being able to fire.

-------------------------- MELEE

SWEP.Bash = true
SWEP.PrimaryBash = false

SWEP.PreBashTime = 0.2
SWEP.PostBashTime = 0.2

-------------------------- TRACERS

SWEP.TracerNum = 1 -- Tracer every X
SWEP.TracerColor = Color(255, 225, 200) -- Color of tracers. Only works if tracer effect supports it. For physical bullets, this is compressed down to 9-bit color.

-------------------------- POSITIONS

SWEP.IronSights = {
    Pos = Vector(-2.3, -1, 0.9),
    Ang = Angle(0, 0.02, 0),
    Magnification = 1.1,
    ViewModelFOV = 65,
	CrosshairInSights = false
}

SWEP.ViewModelFOVBase = 70

--SWEP.SprintMidPoint = {
--    Pos = Vector(0, -1.5, -0.15),
--    Ang = Angle(0, 0, 0)
--}
SWEP.ActivePos = Vector(0.3, 1, -0.8)
SWEP.ActiveAng = Angle(0, 0, 0)

SWEP.SprintPos = Vector(0.5, 1, -1.5)
--SWEP.SprintAng = Angle(-8.5, 15, -10)
SWEP.SprintAng = Angle(15, -10, 0)


SWEP.CrouchPos = Vector(-0.7, 0.6, 0)
SWEP.CrouchAng = Angle(0, 0, -14)

--SWEP.MovingMidPoint = {
--    Pos = Vector(-0.5, -0.5, -0.5),
--    Ang = Angle(0, 0, -5)
--}

--SWEP.MovingPos = Vector(-0.8, -0.8, -0.8)
--SWEP.MovingAng = Angle(0, 0, -8)
SWEP.NearWallAng = Angle(60, 0, -10)
SWEP.NearWallPos = Vector(6, 5, 1)
SWEP.CustomizeAng = Angle(90, 0, 0)
SWEP.CustomizePos = Vector(17, 35, 4)
SWEP.CustomizeSnapshotFOV = 90
SWEP.CustomizeSnapshotPos = Vector(0, 13, 3)
SWEP.CustomizeNoRotate = false

-------------------------- HoldTypes

SWEP.HoldType = "rpg"
SWEP.HoldTypeSprint = "rpg"
SWEP.HoldTypeHolstered = "rpg"
SWEP.HoldTypeSights = "rpg"
SWEP.HoldTypeCustomize = "slam"
SWEP.HoldTypeBlindfire = "pistol"

SWEP.AnimShoot = ACT_HL2MP_GESTURE_RANGE_ATTACK_AR2
SWEP.AnimReload = ACT_HL2MP_GESTURE_RELOAD_MAGIC
SWEP.AnimDraw = false

-------------------------- EFFECTS

SWEP.MuzzleParticle = "muzzleflash_6"
SWEP.AfterShotParticle = "AC_muzzle_smoke_barrel"
SWEP.MuzzleEffectQCA = 1
SWEP.ProceduralViewQCA = 1

SWEP.CamQCA = 4
SWEP.CamQCA_Mult = 1

SWEP.ShellModel = "models/weapons/arccw/uc_shells/556x45.mdl"
SWEP.ShellCorrectAng = Angle(0, 0, 0)
SWEP.ShellScale = 1
SWEP.ShellPhysBox = Vector(0.5, 0.5, 2)

SWEP.ShouldDropMag = false
SWEP.ShouldDropMagEmpty = false
SWEP.DropMagazineModel = "models/weapons/cod2019/mags/w_rif_g3a3_mag.mdl" -- Set to a string or table to drop this magazine when reloading.
SWEP.DropMagazineSounds = {
"weapons/cod2019/shared/magazine_drops/iw8_phys_mag_drop_ar_metal_concrete_01.ogg",
"weapons/cod2019/shared/magazine_drops/iw8_phys_mag_drop_ar_metal_concrete_02.ogg",
"weapons/cod2019/shared/magazine_drops/iw8_phys_mag_drop_ar_metal_concrete_03.ogg",
"weapons/cod2019/shared/magazine_drops/iw8_phys_mag_drop_ar_metal_concrete_04.ogg",
"weapons/cod2019/shared/magazine_drops/iw8_phys_mag_drop_ar_metal_concrete_05.ogg",
"weapons/cod2019/shared/magazine_drops/iw8_phys_mag_drop_ar_metal_concrete_06.ogg",
}
SWEP.DropMagazineAmount = 1 -- Amount of mags to drop.
SWEP.DropMagazineTime = 0.9
SWEP.DropMagazineQCA = 3

-------------------------- SOUNDS

--SWEP.ShootPitchVariation = 0
SWEP.DistantShootVolume = 1
SWEP.DistantShootVolumeActual = 1
local path = "weapons/arccw_ur/g3/"
local path1 = "weapons/arccw_ur/mp5/"
local common = "/arccw_uc/common/"
local rottle = {common .. "cloth_1.ogg", common .. "cloth_2.ogg", common .. "cloth_3.ogg", common .. "cloth_4.ogg", common .. "cloth_6.ogg", common .. "rattle.ogg"}
local ratel = {common .. "rattle1.ogg", common .. "rattle2.ogg", common .. "rattle3.ogg"}

SWEP.ShootSound = {
    path .. "fire-01.ogg",
    path .. "fire-02.ogg",
    path .. "fire-03.ogg",
    path .. "fire-04.ogg",
    path .. "fire-05.ogg",
    path .. "fire-06.ogg"
}
SWEP.ShootSoundSilenced = {
    path .. "fire-sup-01.ogg",
    path .. "fire-sup-02.ogg",
    path .. "fire-sup-03.ogg",
    path .. "fire-sup-04.ogg",
    path .. "fire-sup-05.ogg",
    path .. "fire-sup-06.ogg"
}

SWEP.ShootDrySound = path .. "dryfire.ogg"
local tail = "/arccw_uc/common/308/"

--SWEP.DistantShootSound = {
--    tail .. "fire-dist-308-rif-ext-01.ogg",
--    tail .. "fire-dist-308-rif-ext-02.ogg",
--    tail .. "fire-dist-308-rif-ext-03.ogg",
--    tail .. "fire-dist-308-rif-ext-04.ogg",
--    tail .. "fire-dist-308-rif-ext-05.ogg",
--    tail .. "fire-dist-308-rif-ext-06.ogg"
--}
SWEP.DistantShootSound = {"arccw_uc/common/308/fire-dist-308-rif-ext-01.ogg",
       "arccw_uc/common/308/fire-dist-308-rif-ext-02.ogg",
        "arccw_uc/common/308/fire-dist-308-rif-ext-03.ogg",
        "arccw_uc/common/308/fire-dist-308-rif-ext-04.ogg",
      "arccw_uc/common/308/fire-dist-308-rif-ext-05.ogg",
"arccw_uc/common/308/fire-dist-308-rif-ext-06.ogg",}
SWEP.DistantShootSoundIndoors = {
    common .. "fire-dist-int-rifle-01.ogg",
    common .. "fire-dist-int-rifle-02.ogg",
    common .. "fire-dist-int-rifle-03.ogg",
    common .. "fire-dist-int-rifle-04.ogg",
    common .. "fire-dist-int-rifle-05.ogg",
    common .. "fire-dist-int-rifle-06.ogg"
}
SWEP.DistantShootSoundSilenced = {
    common .. "sup-tail-01.ogg",
    common .. "sup-tail-02.ogg",
    common .. "sup-tail-03.ogg",
    common .. "sup-tail-04.ogg",
    common .. "sup-tail-05.ogg",
    common .. "sup-tail-06.ogg",
    common .. "sup-tail-07.ogg",
    common .. "sup-tail-08.ogg",
    common .. "sup-tail-09.ogg",
    common .. "sup-tail-10.ogg"
}
SWEP.DistantShootSoundIndoorsSilenced = {
    common .. "sup_tail.ogg"
}
---------------------------------------------------

SWEP.EnterSightsSound = path .. "weap_ar_falima_ads_up.ogg"
SWEP.ExitSightsSound = path .. "weap_ar_falima_ads_down.ogg"

SWEP.BulletBones = {
    --[1] = "tag_mag2",
}





SWEP.Animations = {
           ["idle"] = {
        Source = "idle"
    },
    ["draw"] = {
        Source = "draw",
       IKTimeLine = {
            {
                t = 0,
                lhik = 0,
                rhik = 0
            },
            {
                t = 0.5,
                lhik = 1,
                rhik = 1
            },
        },
        EventTable = {
            {s = ratel, t = 0},
            {s = common .. "raise.ogg", t = 0.2},
            {s = common .. "shoulder.ogg",    t = 0.2},
        },
    },
    ["holster"] = {
        Source = "holster",
        IKTimeLine = {
            {
                t = 0,
                lhik = 0,
                rhik = 0
            },
            {
                t = 0.5,
                lhik = 1,
                rhik = 1
            },
        },
        EventTable = {
            {s = ratel, t = 0},
           -- {s = common .. "raise.ogg", t = 0.2},
            -- {s = common .. "shoulder.ogg",    t = 0.2},
        },
    },
    ["ready"] = {
        Source = "ready",
        IKTimeLine = {
            {
                t = 0,
                lhik = 1,
                rhik = 0
            },
            {
                t = 0.25,
                lhik = 0,
                rhik = 0
            },
            {
                t = 0.6,
                lhik = 1,
                rhik = 1
            },
        },
        EventTable = {
            {s = ratel, t = 0},
            {s = path .. "chback.ogg",    t = 0.2},
            {s = path .. "chamber.ogg",    t = 0.3},
            {s = common .. "shoulder.ogg",    t = .6},
        },
    },

    ["fire"] = {
        Source = {"fire_01","fire_02","fire_03"},
        ShellEjectAt = 0,
        EventTable = {{ s = {path .. "mech-01.ogg", path .. "mech-02.ogg", path .. "mech-03.ogg", path .. "mech-04.ogg", path .. "mech-05.ogg", path .. "mech-06.ogg"}, t = 0, v = 0.25 }},
    },
    ["fire_iron"] = {
        Source = {"fire_01","fire_02","fire_03"},
        ShellEjectAt = 0,
        EventTable = {{ s = {path .. "mech-01.ogg", path .. "mech-02.ogg", path .. "mech-03.ogg", path .. "mech-04.ogg", path .. "mech-05.ogg", path .. "mech-06.ogg"}, t = 0 }},
    },

   ["reload"] = {
       Source = "reload",
       TPAnim = ACT_HL2MP_GESTURE_RELOAD_AR2,
      IKTimeLine = {
            {
                t = 0,
                lhik = 1,
                rhik = 0
            },
            {
                t = 0.5,
                lhik = 0,
                rhik = 0
            },
            {
                t = 0.6,
                lhik = 0,
                rhik = 0
            },
            {
                t = 1.3,
                lhik = 1,
                rhik = 1
            },
        },
       EventTable = {
            {s = rottle,  t = 0.0},
            {s = ratel, t = 3/30},
            {s = common .. "magpouch_gear.ogg", t = 9/30},
            {s = path .. "magout.ogg", 	 t = 11/30},
            {s = ratel, t = 0.5},
            {s = rottle,  t = 0.75},
            {s = path .. "struggle.ogg", t = 36/30},
            {s = path .. "magin.ogg", t = 42/30},
            {s = ratel, t = 1.1},
            {s = rottle,  t = 1.15},
            {s = common .. "grab.ogg", t = 52/30},
            {s = common .. "shoulder.ogg", t = 54/30},
       },
   },
    ["reload_empty"] = {
        Source = "reload_empty",
        TPAnim = ACT_HL2MP_GESTURE_RELOAD_AR2,
        IKTimeLine = {
            {
                t = 0,
                lhik = 1,
                rhik = 0
            },
            {
                t = 0.5,
                lhik = 1,
                rhik = 0
            },
            {
                t = 1,
                lhik = 1,
                rhik = 0
            },
            {
                t = 2.1,
                lhik = 1,
                rhik = 1
            },
        },
        LastClip1OutTime = 50/30,
        EventTable = {
            {s = rottle,  t = 0.0},
            {s = path .. "chback.ogg", t = 5/30, v = 1.95},
            {s = path .. "chlock.ogg", t = 13/30, v = 1.95},
            {s = ratel,  t = 23/30},
            {s = rottle,  t = 24/30},
            {s = common .. "magpouch_gear.ogg", t = 25/30},
            {s = path .. "magrel.ogg", t = 27/30},
            {s = path .. "magout.ogg", t = 30/30},
            {s = rottle,  t = 49/30},
            {s = rottle,  t = 55/30},
            {s = {common .. "rifle_magdrop_1.ogg",common .. "rifle_magdrop_2.ogg",common .. "rifle_magdrop_3.ogg",common .. "rifle_magdrop_4.ogg",common .. "rifle_magdrop.ogg"}, t = 51/30, v = 0.25},
            {s = path .. "struggle.ogg", t = 57/30},
            {s = path .. "magin.ogg", t = 62/30},
            {s = rottle,  t = 75/30},
            {s = path .. "chslap.ogg", t = 80/30},
            {s = ratel,  t = 81/30},
            {s = common .. "grab.ogg", t = 87/30},
            {s = common .. "shoulder.ogg", t = 88/30},
        },
    },
    
   ["reload_30rnd"] = {
       Source = "reload_30rnd",
       TPAnim = ACT_HL2MP_GESTURE_RELOAD_AR2,
        IKTimeLine = {
            {
                t = 0,
                lhik = 1,
                rhik = 0
            },
            {
                t = 0.25,
                lhik = 0,
                rhik = 0
            },
            {
                t = 0.65,
                lhik = 0,
                rhik = 0
            },
            {
                t = 1.3,
                lhik = 1,
                rhik = 1
            },
        },
      EventTable = {
            {s = rottle,  t = 0.0},
            {s = ratel, t = 3/30},
            {s = path .. "magout.ogg", 	 t = 11/30},
            {s = common .. "magpouch.ogg", t = 26/30},
            {s = ratel, t = 0.5},
            {s = rottle,  t = 0.75},
            {s = path .. "struggle.ogg", t = 39/30},
            {s = path .. "magin.ogg", t = 44/30},
            {s = ratel, t = 1.1},
            {s = rottle,  t = 1.15},
            {s = common .. "grab.ogg", t = 56/30},
            {s = common .. "shoulder.ogg", t = 61/30},
       },
   },
    ["reload_empty_30rnd"] = {
        Source = "reload_empty_30rnd",
        RareSource = "reload_empty_30rnd_rare",
        RareSourceChance = 100,
        IKTimeLine = {
            {
                t = 0,
                lhik = 1,
                rhik = 0
            },
            {
                t = 0.25,
                lhik = 0,
                rhik = 0
            },
            {
                t = 1.3,
                lhik = 0,
                rhik = 0
            },
            {
                t = 2.1,
                lhik = 1,
                rhik = 1
            },
        },
        LastClip1OutTime = 50/30,
        EventTable = {
            {s = rottle,  t = 0.0},
            {s = path .. "chback.ogg", t = 6/30, v = 1.95},
            {s = path .. "chlock.ogg", t = 13/30, v = 1.95},
            {s = ratel,  t = 22/30},
            {s = rottle,  t = 23/30},
            {s = path .. "magrel.ogg", t = 27/30},
            {s = path .. "magout.ogg", t = 30/30},
            {s = common .. "magpouch.ogg", t = 47/30},
            {s = rottle,  t = 49/30},
            {s = rottle,  t = 55/30},
            {s = {common .. "rifle_magdrop_1.ogg",common .. "rifle_magdrop_2.ogg",common .. "rifle_magdrop_3.ogg",common .. "rifle_magdrop_4.ogg",common .. "rifle_magdrop.ogg"}, t = 51/30, v = 0.25},
            {s = path .. "struggle.ogg", t = 57/30},
            {s = path .. "magin.ogg", t = 62/30},
            {s = rottle,  t = 75/30},
            {s = path .. "chslap.ogg", t = 80/30},
            {s = ratel,  t = 81/30},
            {s = common .. "grab.ogg", t = 92/30},
            {s = common .. "shoulder.ogg", t = 93/30},
        },
    },

   ["reload_10rnd"] = {
       Source = "reload_10rnd",
       TPAnim = ACT_HL2MP_GESTURE_RELOAD_AR2,
       IKTimeLine = {
            {
                t = 0,
                lhik = 1,
                rhik = 0
            },
            {
                t = 0.25,
                lhik = 0,
                rhik = 0
            },
            {
                t = 0.65,
                lhik = 0,
                rhik = 0
            },
            {
                t = 1.3,
                lhik = 1,
                rhik = 1
            },
        },
       EventTable = {
            {s = rottle,  t = 0.0},
            {s = ratel, t = 3/30},
            {s = path .. "magout.ogg", 	 t = 10/30},
            {s = common .. "magpouch.ogg", t = 26/30},
            {s = ratel, t = 0.5},
            {s = rottle,  t = 0.75},
            {s = path .. "struggle.ogg", t = 36/30},
            {s = path .. "magin.ogg", t = 42/30},
            {s = ratel, t = 1.1},
            {s = rottle,  t = 1.15},
            {s = common .. "grab.ogg", t = 52/30},
            {s = common .. "shoulder.ogg", t = 56/30},
       },
   },
    ["reload_empty_10rnd"] = {
        Source = "reload_empty_10rnd",
        TPAnim = ACT_HL2MP_GESTURE_RELOAD_AR2,
        IKTimeLine = {
            {
                t = 0,
                lhik = 1,
                rhik = 0
            },
            {
                t = 0.25,
                lhik = 0,
                rhik = 0
            },
            {
                t = 1.3,
                lhik = 0,
                rhik = 0
            },
            {
                t = 2.1,
                lhik = 1,
                rhik = 1
            },
        },
        LastClip1OutTime = 50/30,
        EventTable = {
            {s = rottle,  t = 0.0},
            {s = path .. "chback.ogg", t = 6/30, v = 1.95},
            {s = path .. "chlock.ogg", t = 13/30, v = 1.95},
            {s = ratel,  t = 22/30},
            {s = rottle,  t = 23/30},
            {s = path .. "magrel.ogg", t = 27/30},
            {s = path .. "magout.ogg", t = 30/30},
            {s = common .. "magpouch.ogg", t = 47/30},
            {s = rottle,  t = 49/30},
            {s = rottle,  t = 55/30},
            {s = {common .. "rifle_magdrop_1.ogg",common .. "rifle_magdrop_2.ogg",common .. "rifle_magdrop_3.ogg",common .. "rifle_magdrop_4.ogg",common .. "rifle_magdrop.ogg"}, t = 51/30, v = 0.25},
            {s = path .. "struggle.ogg", t = 57/30},
            {s = path .. "magin.ogg", t = 62/30},
            {s = rottle,  t = 75/30},
            {s = path .. "chslap.ogg", t = 80/30},
            {s = ratel,  t = 81/30},
            {s = common .. "grab.ogg", t = 92/30},
            {s = common .. "shoulder.ogg", t = 93/30},
        },
    },
    
   ["reload_50rnd"] = {
       Source = "reload_50rnd",
       TPAnim = ACT_HL2MP_GESTURE_RELOAD_AR2,
      IKTimeLine = {
            {
                t = 0,
                lhik = 1,
                rhik = 0
            },
            {
                t = 0.25,
                lhik = 0,
                rhik = 0
            },
            {
                t = 0.65,
                lhik = 0,
                rhik = 0
            },
            {
                t =1.3,
                lhik = 1,
                rhik = 1
            },
        },
       EventTable = {
            {s = rottle,  t = 0.0},
            {s = ratel, t = 3/30},
            {s = path .. "magout.ogg", 	 t = 11/30},
            {s = common .. "magpouch.ogg", t = 26/30},
            {s = ratel, t = 0.5},
            {s = rottle,  t = 0.75},
            {s = path .. "struggle.ogg", t = 42/30},
            {s = path .. "magin.ogg", t = 48/30},
            {s = ratel, t = 1.1+5/30},
            {s = rottle,  t = 1.15+5/30},
            {s = common .. "grab.ogg", t = 58/30},
            {s = common .. "shoulder.ogg", t = 62/30},
       },
   },
    ["reload_empty_50rnd"] = {
        Source = "reload_empty_50rnd",
        TPAnim = ACT_HL2MP_GESTURE_RELOAD_AR2,
        IKTimeLine = {
            {
                t = 0,
                lhik = 1,
                rhik = 0
            },
            {
                t = 0.25,
                lhik = 0,
                rhik = 0
            },
            {
                t = 1.3,
                lhik = 0,
                rhik = 0
            },
            {
                t = 2.1,
                lhik = 1,
                rhik = 1
            },
        },
        LastClip1OutTime = 50/30,
        EventTable = {
            {s = rottle,  t = 0.0},
            {s = path .. "chback.ogg", t = 6/30, v = 1.95},
            {s = path .. "chlock.ogg", t = 13/30, v = 1.95},
            {s = ratel,  t = 22/30},
            {s = rottle,  t = 23/30},
            {s = path .. "magrel.ogg", t = 27/30},
            {s = path .. "magout.ogg", t = 30/30},
            {s = common .. "magpouch.ogg", t = 47/30},
            {s = rottle,  t = 49/30},
            {s = rottle,  t = 55/30},
            {s = {common .. "rifle_magdrop_1.ogg",common .. "rifle_magdrop_2.ogg",common .. "rifle_magdrop_3.ogg",common .. "rifle_magdrop_4.ogg",common .. "rifle_magdrop.ogg"}, t = 51/30, v = 0.25},
            {s = path .. "struggle.ogg", t = 62/30},
            {s = path .. "magin.ogg", t = 67/30},
            {s = rottle,  t = 80/30},
            {s = path .. "chslap.ogg", t = 85/30},
            {s = ratel,  t = 86/30},
            {s = common .. "grab.ogg", t = 97/30},
            {s = common .. "shoulder.ogg", t = 98/30},
        },
    },
 
    ["unjam"] = {
        Source = "jamfix",
        ShellEjectAt = 0.5,
        EventTable = {
            {s = common .. "cloth_4.ogg",  t = 0.1},
            {s = path .. "chback.ogg",    t = 0.3},
            {s = path .. "chamber.ogg",    t = 0.6},
            {s = common .. "grab.ogg", t = 0.9},
            {s = common .. "shoulder.ogg", t = 0.95},
        },
        LHIK = true,
        IKTimeLine = {
            {
                t = 0,
                lhik = 1,
                rhik = 0
            },
            {
                t = 0.2,
                lhik = 0,
                rhik = 0
            },
            {
                t = 0.5,
                lhik = 0,
                rhik = 0
            },
            {
                t = 0.6,
                lhik = 1,
                rhik = 1
            },
        },
    },

    ["enter_inspect"] = {
        Source = "inspect_enter",
        IKTimeLine = {
            {
                t = 0,
                lhik = 0,
                rhik = 0
            },
            {
                t = 0.25,
                lhik = 1,
                rhik = 1
            },
        },
        EventTable = {
            {s = rottle, t = 0},
            {s = common .. "movement-rifle-02.ogg", t = 0.1},
        },
    },
    ["idle_inspect"] = {
        Source = "inspect_loop",
        IKTimeLine = {
            {
                t = 0,
                lhik = 0,
                rhik = 0
            },
            {
                t = 999,
                lhik = 1,
                rhik = 1
            },
        },
    },
    ["exit_inspect"] = {
        Source = "inspect_exit",
        IKTimeLine = {
            {
                t = 0,
                lhik = 0,
                rhik = 0
            },
            {
                t = 666,
                lhik = 1,
                rhik = 1
            },
        },
        EventTable = {
            {s = common .. "movement-rifle-04.ogg", t = 0.2},
            {s = rottle, t = 0.25},
            {s = rottle, t = 1.2},
            {s = common .. "movement-rifle-03.ogg", t = 1.25},
        },
    },
}

-------------------------- ATTACHMENTS


SWEP.Hook_SelectReloadAnimation = function(wep, anim) 
    local seq = anim

    if wep.Attachments[9].Installed == "ur_g3_mag_50" then
        seq = seq .. "_50rnd"
    elseif wep.Attachments[9].Installed == "ur_g3_mag_10" then
        seq = seq .. "_10rnd"
    elseif wep.Attachments[9].Installed == "ur_g3_mag_40_556" then
        seq = seq .. "_30rnd"
    elseif wep.Attachments[3].Installed == "ur_g3_rec_hk33" and !wep.Attachments[9].Installed then
        seq = seq .. "_30rnd"
    end
    if anim == "reload_empty" and wep.Attachments[1].Installed then
        seq = seq .. "_scope"
    end

    return seq
end

SWEP.DefaultBodygroups = "000000000000000"



SWEP.AttachmentElements = {
    --["ur_g3_skin_wood"] = { VMSkin = 1 },
    --["ur_g3_skin_olive"] = { VMSkin = 2 },
    --["ur_g3_skin_tan"] = { VMSkin = 3 },
    --["ur_g3_skin_custom"] = { VMSkin = 4 },

    ["stock_g3_collapsible"] = {
         Bodygroups = {
            {  5, 2},
        }
    },
    ["stock_g3_collapsed"] = {
         Bodygroups = {
            {  5, 3},
        }
    },
    ["ur_g3_stock_psg"] = {
         Bodygroups = {
            {  5, 4},
        }
    },
    ["ur_g3_stock_sg"] = {
         Bodygroups = {
            {  5, 1},
        }
    },
    ["ur_g3_stock_rucar"] = {
         Bodygroups = {
            {  5, 5},
        }
    },

    ["ur_g3_rec_hk33"] = {
         Bodygroups = {
            {  0, 1},
            {  3, 1},
            {  4, 4},
        },
    },
    ["ur_g3_rec_psg"] = {
         Bodygroups = {
            {  3, 2},
            
            {1,1}
        },
        NameChange = "PMR-2",
        TrueNameChange = "PSG1",
    },

    ["ur_g3_mag_10"] = {
         Bodygroups = {
            {  4, 1},
        }
    },
    ["ur_g3_mag_50"] = {
         Bodygroups = {
            {  4, 2},
        }
    },
    ["ur_g3_mag_20_556"] = {
         Bodygroups = {
            {  4, 3},
        }
    },
    ["ur_g3_mag_40_556"] = {
         Bodygroups = {
            {  4, 5},
        }
    },

    ["ur_g3_barrel_12"] = {
         Bodygroups = {
            {  2, 1},
            {9, 1},
            --{6,11}
        },
        AttPosMods = {
            [5] = {
                Pos = Vector(0, 0.06, 17.7),
                Ang = Angle(90, 0, -90),
            },
        }
    },
    ["ur_g3_barrel_15"] = {
         Bodygroups = {
            {  2, 4},
            {9,4},
             --{6,11}
        },
        AttPosMods = {
            [5] = {
                Pos = Vector(0, 0.06, 20),
                Ang = Angle(90, 0, -90),
            },
            
        }
    },
    ["ur_g3_barrel_8"] = {
         Bodygroups = {
            {  2, 2},
            {  9, 2},
             --{6,11}
        },
        AttPosMods = {
            [5] = {
                Pos = Vector(0, 0.06, 13.7),
                Ang = Angle(90, 0, -90),
            },
            
        }
    },
    ["ur_g3_barrel_26"] = {
         Bodygroups = {
            {  2, 3},
             {  9, 3},
            {6,11},
        },
        AttPosMods = {
            [5] = {
                Pos = Vector(0, 0.06, 29.7),
                Ang = Angle(90, 0, -90),
            },
           
        }
    },
    ["ur_g3_hg_def"] = {
        Bodygroups = {
            {6, 0},
        },
    },
    ["ur_g3_hg_slim"] = {
        Bodygroups = {
            {6, 1},
        },
    },
    ["ur_g3_hg_pica"] = {
        Bodygroups = {
            {6, 2},
        },
    },
    ["ur_g3_hg_k_def"] = {
        Bodygroups = {
            {6, 3},
        },
    },
    ["ur_g3_hg_k_silm"] = {
        Bodygroups = {
            {6, 4},
        },
    },
    ["ur_g3_hg_k_pica"] = {
        Bodygroups = {
            {6, 5},
        },
    },
["ur_g3_hg_51"] = {
        Bodygroups = {
            {6, 6},
        },
    },
["ur_g3_hg_51_slim"] = {
        Bodygroups = {
            {6, 7},
        },
    },
["ur_g3_hg_51_pica"] = {
        Bodygroups = {
            {6, 8},
        },
    },
["ur_g3_hg_51_mlok"] = {
        Bodygroups = {
            {6, 9},
        },
    },
["ur_g3_hg_51_flash"] = {
        Bodygroups = {
            {6, 10},
        },
    },
    --["ur_g3_hg_slim"] = {
        --AttPosMods = {
         --   [6] = {
        --        pos = Vector(0, 0.66, 9),
        --        ang = Angle(90, 0, -90),
        --    },
        --}
   -- },
   -- ["ur_g3_hg_pica"] = {
        --AttPosMods = {
         --   [6] = {
         --       pos = Vector(0, 0.75, 9.2),
         --       ang = Angle(90, 0, -90),
         --   },
        --}
   -- },
["ur_g3_bay"] = {
        Bodygroups = {
            {7, 1},
        },
    },
["ur_g3_bay_k"] = {
        Bodygroups = {
            {7, 2},
        },
    },
["ur_g3_bipod"] = {
        Bodygroups = {
            {7, 3},
        },
    },
["ur_g3_bipod_k"] = {
        Bodygroups = {
            {7, 4},
        },
    },
["ur_g3_hg_mountdef"] = {
        Bodygroups = {
            {8, 1},
        },
    },
["ur_g3_hg_mountsilm"] = {
        Bodygroups = {
            {8, 2},
        },
    },
["ur_g3_mu_k"] = {
        Bodygroups = {
            {9, 1},
        },
    },
["ur_g3_mu_51"] = {
        Bodygroups = {
            {9, 2},
        },
    },
["ur_g3_mu_33"] = {
        Bodygroups = {
            {9, 3},
        },
    },
["mount_optic"] = {
        Bodygroups = {
            {10, 1},
        },
    },
}
local hgbg = {
    ["ur_g3_hg_slim"] = 1,
    ["ur_g3_hg_pica"] = 2,
    ["ur_mp5_ub_mlok"] = 3,
    ["ur_mp5_ub_surefire"] = 4,
}
local muzzlebg = {
    ["ur_g3_barrel_8"] = 2,
    ["ur_g3_barrel_12"] = 1,
    ["ur_g3_barrel_15"] = 4,
    ["ur_g3_barrel_26"] = 3,
    ["default"] = 0,
}
local opticbg = {
    ["ur_g3_optic_psg1"] = 2,
    ["ur_g3_optic_sg1"] = 3,
}
local ubmountbg = {
    ["ur_g3_hg_slim"] = 2,
    ["ur_g3_hg_pica"] = 0,
}
SWEP.Hook_ModifyBodygroups = function(wep, data)
    local model = data.model
    if wep:HasElement("barrel_sniper") or wep:HasElement("barrel_custom") then 
	model:SetBodygroup(7,0) 
	end
end

SWEP.Attachments = {
    {
        PrintName = "Barrels",
        DefaultAttName = "Standard Barrel",
        Category = {"ur_g3_barrel"},
        Bone = "barrel",
        Pos = Vector(0, 0, 0),
        Ang = Angle(0, 0, 0),
         Icon_Offset = Vector(0, 0, -10),
    },
    {
        PrintName = "Optics",
        Bone = "body",
        Pos = Vector(0, -1.6, -0.55),
        Ang = Angle(90, 0, -90),
        Category = {"csgo_optic","cod2019_optic"},
		InstalledElements = {"mount_optic"},
        CorrectivePos = Vector(0.018, 0, -0.0),
        CorrectiveAng = Angle(0, 0.3, 0.45),
    },
    {
        PrintName = "Reciever",
        Category = "ur_g3_rec",
        Icon_Offset = Vector(0, 0, 0),
        DefaultAttName = "Standard Reciever",
        DefaultAttIcon = Material("entities/att/ur_g3/rec_std.png", "smooth mips"),
    },
    {
        PrintName = "Handguard",
        Category = "ur_g3_handguard",
        Bone = "body",
        --Installed = "ur_g3_hg_def",
            --pos = Vector(0, 1.5, 10),
            --ang = Angle(90, 0, -90),
          Icon_Offset = Vector(0, 0, 0),
        DefaultAttName = "Standard Handguard",
        DefaultAttIcon = Material("entities/att/ur_g3/hg_std.png", "smooth mips"),
        ExcludeElements = {"hk79_pro","g3_nohg"},
    },
    {
        PrintName = "Muzzle",
        DefaultAttName = "Standard Muzzle",
        Category = {"cod2019_muzzle","ur_g3_bayobipod","muzzle","eft_ar10_muzzle","eft_ar15_muzzle"},
        Bone = "body",
        Pos = Vector(0, 0.06, 22.5),
        Ang = Angle(90, 0, -90),
		Scale = 1,
    },
    --{
    --    PrintName = "Tactical",
    --    DefaultAttName = "Default",
    --    Category = "cod2019_tac",
    --    Bone = "body",
    --    Pos = Vector(-0.8, 0, 17),
    --    Ang = Angle(90, 0, 180),
--		InstalledElements ={"mount_tactical"},
    --},
    --{
    --    PrintName = "Grips",
    --    DefaultAttName = "Default",
    --    Category = "cod2019_grip",
    --    Bone = "body",
     --   Pos = Vector(0, 1.17, 8.6),
     --   Ang = Angle(90, 0, -90),
--		Scale = 1,
--		InstalledElements = {"mount_underbarrel"},
     --    ExcludeElements = {"g3_nohg"},
  --  },
    --{
    --    PrintName = "Pistol Grip",
    --    DefaultAttName = "Standard",
    --    Category = "cod2019_g3a3_pstgrip",
    --    Bone = "tag_attachments",
    --    Pos = Vector(0, 0, 0),
    --    Ang = Angle(0, 0, 0),
--		Icon_Offset = Vector(-4, 0, 0),
--		Scale = 1,
--		InstalledElements = {"pistol_grip_none"},
    --},
    
    {
        PrintName = "Stock",
        DefaultAttName = "Standard Stock",
        Category = "ur_g3_stock",
        --Bone = "tag_stock_attach",
        --Pos = Vector(-6, 0, 2),
       -- Ang = Angle(0, 0, 0),
		--Scale = 1,
		--InstalledElements = {"stock_none"},
         Icon_Offset = Vector(-15, 0, 0),
         DefaultAttName = "Factory Stock",
        DefaultAttIcon = Material("entities/att/ur_g3/stock_std.png", "smooth mips"),
    },
    {
        PrintName = "Ammo",
        --Bone = "j_mag",
        Category = {"eft_ammo_762x51"},
        Pos = Vector(0, 0, -1.5),
        Ang = Angle(0, 0, 0),
        --ExcludeElements = "ur_g3_rec_hk33"
    },
    {
        PrintName = "Bipod",
        --Bone = "j_mag",
        Category = {"ur_g3_bayobipod"},
        Pos = Vector(0, 0, 0),
        Ang = Angle(0, 0, 0),
    },
    {
        PrintName = "Mag",
        Bone = "mag",
        Category = {"ur_g3_mag"},
        --Pos = Vector(0, 0, 0),
        --Ang = Angle(0, 0, 0),
           DefaultAttName = "20-Round Mag",
        DefaultAttIcon = Material("entities/att/ur_g3/mag20.png", "smooth mips"),
    },
    {
        PrintName = "Skins",
        --Bone = "v_weapon.Clip",
        Category = "ur_g3_skin",
        DefaultAttName = "Gray",
        DefaultAttIcon = Material("entities/att/ur_g3/skin_gray.png", "smooth mips"),
		CosmeticOnly = true,
    },
    {
        PrintName = "Cosmetic",
        Category = {"universal_camo"},
        CosmeticOnly = true,
    },
    {
        PrintName = "Stickers",
        StickerModel = "models/weapons/cod2019/stickers/rif_g3a3_decal_a.mdl",
        Category = "stickers",
    },
    {
        PrintName = "Stickers",
        StickerModel = "models/weapons/cod2019/stickers/rif_g3a3_decal_b.mdl",
        Category = "stickers",
    },
    {
        PrintName = "Stickers",
        StickerModel = "models/weapons/cod2019/stickers/rif_g3a3_decal_c.mdl",
        Category = "stickers",
    },
    {
        PrintName = "Stickers",
        StickerModel = "models/weapons/cod2019/stickers/rif_g3a3_decal_d.mdl",
        Category = "stickers",
    },
    {
        PrintName = "Stickers",
        StickerModel = "models/weapons/cod2019/stickers/rif_g3a3_decal_e.mdl",
        Category = "stickers",
    },
    {
        PrintName = "Charm",
        Category = "charm",
        Bone = "tag_attachments",
        Pos = Vector(0.5, -0.75, -0.5),
        Ang = Angle(0, 0, 0),
		Scale = 1,
    },
    {
        PrintName = "Stats",
        Category = {"killcounter","killcounter2"},
        Bone = "tag_attachments",
        Pos = Vector(-1.5, -0.7, 1.5),
        Ang = Angle(0, 0, 0),
		CosmeticOnly = true,
    },
}

--SWEP.GripPoseParam = 3
--SWEP.GripPoseParam2 = 0.3
--SWEP.CodAngledGripPoseParam = 8
--SWEP.CodStubbyGripPoseParam = 6.1