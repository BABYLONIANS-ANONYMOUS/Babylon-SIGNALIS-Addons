AddCSLuaFile()
SWEP.Base = "arc9_uplp_base"
SWEP.Category = "ARC9 - Poly Arms (Signalis)"
SWEP.Spawnable = true

---- FUNDAMENTALS

SWEP.Slot = 0 -- Which slot the weapon is in; starts at 0
SWEP.SlotPos = 0

---- Name, Description, Class, Category and Trivia
SWEP.PrintName = ARC9:GetPhrase("uplp_weapon_signalis_machete")
SWEP.Description = ARC9:GetPhrase("uplp_weapon_signalis_machete_desc")

SWEP.Class = ARC9:GetPhrase("uplp_class_weapon_melee") -- In the Customization Menu
SWEP.SubCategory = ARC9:GetPhrase("uplp_category_weapon_utils") -- In the Spawnmenu

SWEP.Trivia = {

}

SWEP.Credits = {
    [ ARC9:GetPhrase( "uplp_lua" ) ] = "Moka, UMP45, Shootnstar",
	[ ARC9:GetPhrase( "uplp_animations" ) ] = "Shootnstar",  
    [ ARC9:GetPhrase( "uplp_sounds" ) ] = "rzen1th, rose-engine",
	[ ARC9:GetPhrase( "uplp_assets" ) ] = "rose-engine, th30",  
    [ ARC9:GetPhrase( "uplp_general" ) ] = "Darsu, UMP45, Shootnstar",  
}

SWEP.StandardPresets = {
}

---- Muzzle Effects, Shell Effects, Camera
SWEP.CamQCA = 1
SWEP.CamOffsetAng = Angle(0, 0, 90)

---- View & Worldmodel
SWEP.ViewModel = "models/weapons/arc9/signalis/c_uplp_signalis_machete.mdl"
SWEP.WorldModel = "models/weapons/arc9/w_uplp_knife.mdl"

SWEP.MirrorVMWM = true
SWEP.NoTPIKVMPos = true
SWEP.TPIKParentToSpine4 = true
SWEP.TPIKNoSprintAnim = true
SWEP.TPIKnolefthand = true
-- SWEP.WorldModelMirror = "models/weapons/arc9/c_uplp_deagle.mdl"
SWEP.WorldModelOffset = {
    Pos = Vector(-8.5, 13, 5),
    Ang = Angle(0, 35, 70),
    TPIKPos = Vector(7, -3, 1),
    TPIKAng = Angle(-10, 65, 90),
    Scale = 1
}

SWEP.ViewModelFOVBase = 90

SWEP.ActivePos = Vector(0, 0, 0)
SWEP.ActiveAng = Angle(0, 0, 0)

SWEP.CrouchPos = Vector(0, 3, 1)
SWEP.CrouchAng = Angle(0, 0, -0)

SWEP.HolsterPos = Vector(0, -0, -1)
SWEP.HolsterAng = Angle(0, -5, 0)

SWEP.BobSettingsMove =  {0.85, -0.45, 0.5,    0.9, -1.5, 1.15}
SWEP.BobSettingsSpeed = {0.9, 1, 0.92,    1, 0.92, 0.8}

SWEP.AnimShoot = ACT_HL2MP_GESTURE_RANGE_ATTACK_KNIFE
SWEP.AnimReload = ACT_HL2MP_GESTURE_RELOAD_MAGIC
SWEP.AnimDraw = ACT_HL2MP_GESTURE_RANGE_ATTACK_KNIFE
SWEP.AnimMelee = ACT_HL2MP_GESTURE_RANGE_ATTACK_KNIFE 

SWEP.SprintPos = Vector(0, 0, -2)
SWEP.SprintAng = Angle(0, 0, 0)
SWEP.RestPos = Vector(0, 0, 0)
SWEP.RestAng = Angle(0, 0, 0)

SWEP.VManipOffsetPos = Vector(0, 0, 0)
SWEP.VManipOffsetAng = Angle(0, -5, 4)

---- Weapon Stats and Behaviour
SWEP.FreeAimRadius = 0
SWEP.Bash = true
SWEP.PrimaryBash = true
SWEP.SecondaryBash = false
SWEP.BashImpact = false
SWEP.HasSights = false
SWEP.NoAimAssist = true
SWEP.CanLean = false 
SWEP.Crosshair = false  
SWEP.NotForNPCs = true   
SWEP.CantSafety = true   
SWEP.SprintToFireTime = 0.3

-- Damage
SWEP.BashDamage = 75
SWEP.BashDamageType = DMG_SLASH

-- Range
SWEP.BashRange = 3 / ARC9.HUToM
SWEP.BashLungeRange = 0 / ARC9.HUToM

-- Timings
SWEP.PreBashTime = 0.5
SWEP.PostBashTime = 0.65

-- Backstabbing
SWEP.Backstab = true
SWEP.BackstabDamage = 200
SWEP.BackstabRange = 2.2 / ARC9.HUToM
SWEP.PreBackstabTime = 0.475
SWEP.PostBackstabTime = 0.65
SWEP.BackstabDamageType = DMG_SLASH

-- Magazine Info
SWEP.Ammo = "" -- What ammo type this gun uses.

SWEP.ChamberSize = 0
SWEP.ClipSize = -1

-- Accuracy and Spread
SWEP.Spread = 0.003
SWEP.SpreadAddHipFire = 0.012

SWEP.SpreadAddRecoil = 0.05
SWEP.SpreadAddMove = 0.003
SWEP.SpreadAddMidAir = 0.05

SWEP.SpreadMultSights = 1
SWEP.SpreadMultMove = 1

-- Weapon handling
SWEP.SpeedMult = 1 -- Walk speed multiplier
SWEP.ShootWhileSprint = true 
SWEP.BashWhileSprint = true 

-- Shooting and Firemodes

SWEP.Firemodes = {
    { Mode = 1,
		PrintName = ">GIVE MACHETE",
	}, -- funny reference to console command
}

SWEP.ShootPitch = 90
SWEP.ShootVol = 110

-- HoldType Info
SWEP.HoldType = "melee"
SWEP.HoldTypeSprint = nil
SWEP.HoldTypeHolstered = nil
SWEP.HoldTypeSights = nil
SWEP.HoldTypeCustomize = nil
SWEP.HoldTypeNPC = nil


-- Customization Menu Info
SWEP.CustomizePos = Vector(10, 27, 4.5)
SWEP.CustomizeAng = Angle(90, 0, 0)
SWEP.CustomizeRotateAnchor = Vector(10, -7, -3)
SWEP.CustomizeNoRotate = false


SWEP.CustomizeSnapshotPos = Vector(0, 5, 0)
SWEP.CustomizeSnapshotFOV = 55

-- Dropped Magazine
SWEP.ShouldDropMag = false
SWEP.ShouldDropMagEmpty = false

---- Sounds

local pathUT = "uplp_rz/knife/"
local pathUTC = "uplp_urban_temp/common/"
local pathMAC = "uplp_urban_temp/signalis_machete/"
local path1911 = "uplp_urban_temp/1911/" -- temp for draw sounds

SWEP.MeleeSwingSound = ""

SWEP.MeleeHitSound = {
    pathMAC .. "hit-01.ogg",
    pathMAC .. "hit-02.ogg",
    pathMAC .. "hit-03.ogg",
    pathMAC .. "hit-04.ogg",
    pathMAC .. "hit-05.ogg",
}

SWEP.MeleeHitWallSound = {
    pathUT .. "hit-01.ogg",
    pathUT .. "hit-02.ogg",
    pathUT .. "hit-03.ogg",
    pathUT .. "hit-04.ogg",
    pathUT .. "hit-05.ogg",
    pathUT .. "hit-06.ogg",
}


local randcloth = {
    pathUTC .. "cloth_1.ogg",
    pathUTC .. "cloth_2.ogg",
    pathUTC .. "cloth_4.ogg",
    pathUTC .. "cloth_5.ogg",
}

local swing = {
    pathUT .. "swing-01.ogg",
    pathUT .. "swing-02.ogg",
    pathUT .. "swing-03.ogg",
    pathUT .. "swing-04.ogg",
    pathUT .. "swing-05.ogg",
    pathUT .. "swing-06.ogg",
}

-- Animations
SWEP.Animations = {
    ["idle"] = {
        Source = "idle",
    },

    ["idle_sprint"] = {
        Source = "sprint",
		Mult = 0.7,
    },
    ["exit_sprint"] = {
        Source = "sprint_out",
		Mult = 3.0,
    },
    ["enter_sprint"] = {
        Source = "sprint_in",
		Mult = 3.0,
    },
	
    ["bash"] = {
        Source = {"swing1", "swing2"},
		Mult = 1,
        
        MinProgress = 0.4,
        FireASAP = true,

        EventTable = {
            { s = randcloth, t = 0, v = 0.5 },
			{ s = swing, t = 0.4 },
        },
    },

    ["ready"] = {
        Source = "ready",
        MinProgress = 0.4,
        FireASAP = true,
        EventTable = {
            { s = path1911 .. "draw.ogg", t = 12 / 60, c = ca, v = 0.8 },
			{ s = randcloth, t = 3 / 60, v = 0.5 },
        },
    },

    ["draw"] = {
        Source = "draw",
        MinProgress = 0.4,
        FireASAP = true,
        EventTable = {
            { s = path1911 .. "draw.ogg", t = 0 / 60, c = ca, v = 0.8 },
        },
    },

    ["holster"] = {
        Source = "holster",
        MinProgress = 0.7,
		Mult = 0.9,
        EventTable = {
            {s = pathUTC .. "cloth_2.ogg", t = 0},
        },
    },

    -- Inspecc --

    ["inspect"] = {
        Source = "inspect",
        MinProgress = 0.8,
        FireASAP = true,
        EventTable = {
            { s = pathUTC .. "cloth_5.ogg", t = 2 / 30, c = ca },
            { s = pathUTC .. "cloth_4.ogg", t = 55 / 30, c = ca },
            { s = pathUTC .. "cloth_1.ogg", t = 100 / 30, c = ca },
        },
    },

}

SWEP.AttachmentElements = {
}

SWEP.StickersNoNocull = true
local defatt = "arc9/def_att_icons/"
local defatt2 = "entities/uplp_attachements/def/"

SWEP.Attachments = {
    {
        PrintName = ARC9:GetPhrase("uplp_category_charm"),
        Category = "charm",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "charmbone",
        Pos = Vector(0, 0, 0),
        Ang = Angle(-5, 180, 0),
		RejectAttachments = {
			["charm_gs_clock"] = true,
			["charm_gs_killcounter"] = true,
			["charm_gs_sticker"] = true,
		},
    },
}

function SWEP:SecondaryAttack()
    self:MeleeAttack()
end
