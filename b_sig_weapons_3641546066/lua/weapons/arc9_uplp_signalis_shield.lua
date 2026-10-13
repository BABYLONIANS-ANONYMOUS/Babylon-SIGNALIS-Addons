AddCSLuaFile()
SWEP.Base = "arc9_uplp_base"
SWEP.Category = "ARC9 - Poly Arms (Signalis)"
SWEP.Spawnable = true

---- FUNDAMENTALS

SWEP.Slot = 0 -- Which slot the weapon is in; starts at 0
SWEP.SlotPos = 0
SWEP.CustomSelectIcon = Material("entities/arc9_uplp_signalis_shield_smol.png")

---- Name, Description, Class, Category and Trivia
SWEP.PrintName = ARC9:GetPhrase("uplp_weapon_signalis_shield")
SWEP.Description = ARC9:GetPhrase("uplp_weapon_signalis_shield_desc")

SWEP.Class = ARC9:GetPhrase("uplp_class_weapon_melee") -- In the Customization Menu
SWEP.SubCategory = ARC9:GetPhrase("uplp_category_weapon_utils") -- In the Spawnmenu

SWEP.Trivia = {

}

SWEP.Credits = {
    [ ARC9:GetPhrase( "uplp_lua" ) ] = "Moka, UMP45, Shootnstar",
	[ ARC9:GetPhrase( "uplp_animations" ) ] = "Shootnstar",  
    [ ARC9:GetPhrase( "uplp_sounds" ) ] = "VALVE",
	[ ARC9:GetPhrase( "uplp_assets" ) ] = "rose-engine",  
    [ ARC9:GetPhrase( "uplp_general" ) ] = "Shootnstar",  
}

SWEP.StandardPresets = {
}

---- Muzzle Effects, Shell Effects, Camera
SWEP.CamQCA = 1
SWEP.CamOffsetAng = Angle(0, 0, 90)
SWEP.CamQCA_Mult = 0.5

---- View & Worldmodel
SWEP.ViewModel = "models/weapons/arc9/signalis/c_uplp_signalis_shield.mdl"
SWEP.WorldModel = "models/weapons/arc9/signalis/w_uplp_signalis_shield.mdl"

SWEP.MirrorVMWM = true
SWEP.NoTPIKVMPos = true
SWEP.TPIKParentToSpine4 = true
SWEP.TPIKNoSprintAnim = true
SWEP.NoTPIK = true
-- SWEP.WorldModelMirror = "models/weapons/arc9/c_uplp_deagle.mdl"
SWEP.WorldModelOffset = {
    Pos = Vector(-1, 11, -8),
    Ang = Angle(10, 0, -190),
    TPIKPos = Vector(7, 3, 2),
    TPIKAng = Angle(-10, 65, 90),
    Scale = 1.2
}

SWEP.ViewModelFOVBase = 85

SWEP.ActivePos = Vector(0, 4, -1.75)
SWEP.ActiveAng = Angle(0, 0, 0)

SWEP.CrouchPos = Vector(0, 3, 1)
SWEP.CrouchAng = Angle(0, 0, -0)

SWEP.HolsterPos = Vector(0, -0, -1)
SWEP.HolsterAng = Angle(0, -5, 0)

SWEP.BobSettingsMove =  {0.85, -0.45, 0.5,    0.9, -1.5, 1.15}
SWEP.BobSettingsSpeed = {0.9, 1, 0.92,    1, 0.92, 0.8}

SWEP.AnimShoot = ACT_HL2MP_GESTURE_RANGE_ATTACK_KNIFE
SWEP.AnimReload = ACT_HL2MP_GESTURE_RELOAD_MAGIC
SWEP.AnimMelee = ACT_HL2MP_GESTURE_RANGE_ATTACK_KNIFE 
SWEP.NonTPIKAnimMelee = ACT_HL2MP_GESTURE_RANGE_ATTACK_KNIFE

SWEP.SprintPos = Vector(0, 4, -2)
SWEP.SprintAng = Angle(0, 0, 9)
SWEP.RestPos = Vector(0, 0, 0)
SWEP.RestAng = Angle(0, 0, 0)

SWEP.SprintVerticalOffset = true


SWEP.VManipOffsetPos = Vector(0, 0, -8)
SWEP.VManipOffsetAng = Angle(0, -5, 4)

-------------------------- Shields

--SWEP.ShieldModel = "models/weapons/arc9/signalis/w_uplp_signalis_shield.mdl"

--SWEP.ShieldOffset = Vector(1, 15, -24)
--SWEP.ShieldAngle = Angle(-10, 0, -190)

--SWEP.ShieldBone = "ValveBiped.Bip01_R_Hand"

--SWEP.ShieldScale = 1.2

---- Weapon Stats and Behaviour
SWEP.Bash = true
SWEP.PrimaryBash = true
SWEP.SecondaryBash = false
SWEP.HasSights = false
SWEP.NoAimAssist = true
SWEP.CanLean = false 
SWEP.Crosshair = false  
SWEP.NotForNPCs = true   
SWEP.CantSafety = true  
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

-- Backstabbing
SWEP.Backstab = false
SWEP.BackstabDamage = 200
SWEP.BackstabRange = 2.2 / ARC9.HUToM
SWEP.PreBackstabTime = 0.32
SWEP.PostBackstabTime = 0.54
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
SWEP.FreeAimRadius = 0
SWEP.SpeedMult = 0.85 -- Walk speed multiplier
SWEP.ShootWhileSprint = true 
SWEP.BashWhileSprint = true 

-- Shooting and Firemodes

SWEP.Firemodes = {
    { Mode = 1,
		PrintName = "hi",
	},
}

SWEP.ShootPitch = 90
SWEP.ShootVol = 110

-- HoldType Info
SWEP.HoldType = "melee2"
SWEP.HoldTypeSprint = "melee2"
SWEP.HoldTypeHolstered = nil
SWEP.HoldTypeSights = nil
SWEP.HoldTypeCustomize = nil
SWEP.HoldTypeNPC = nil


-- Customization Menu Info
SWEP.CustomizePos = Vector(0, 37, 0)
SWEP.CustomizeAng = Angle(0, 0, 0)
SWEP.CustomizeRotateAnchor = Vector(0, 0, 0)
SWEP.CustomizeNoRotate = false


SWEP.CustomizeSnapshotPos = Vector(0, 5, 0)
SWEP.CustomizeSnapshotFOV = 55

-- Dropped Magazine
SWEP.ShouldDropMag = false
SWEP.ShouldDropMagEmpty = false

---- Sounds

local pathUT = "uplp_urban_temp/signalis_shield/"
local pathUTC = "uplp_urban_temp/common/"
local path1911 = "uplp_urban_temp/1911/" -- temp for draw sounds

SWEP.MeleeSwingSound = {
    pathUT .. "shield_push_01.wav",
    pathUT .. "shield_push_01.wav",
}

SWEP.MeleeHitSound = {
    pathUT .. "melee_shield_01.wav",
    pathUT .. "melee_shield_02.wav",
}

SWEP.MeleeHitWallSound = {
    pathUT .. "shield_impact_world1.wav",
    pathUT .. "shield_impact_world2.wav",
}


local randcloth = {
    pathUTC .. "cloth_1.ogg",
    pathUTC .. "cloth_2.ogg",
    pathUTC .. "cloth_4.ogg",
    pathUTC .. "cloth_5.ogg",
}

local swing = {
    pathUT .. "shield_swing_miss1.wav",
    pathUT .. "shield_swing_miss2.wav",
}

-- Animations
SWEP.Animations = {

	["blowback"] = {
        Source = {"blowback1", "blowback2"},
    },
	
    ["idle"] = {
        Source = "idle",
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

    ["ready"] = {
        Source = "draw",
        MinProgress = 0.4,
        FireASAP = true,
        EventTable = {
            { s = pathUT .. "shield_equip_01.wav", t = 0 / 60, c = ca, v = 0.8 },
        },
    },

    ["draw"] = {
        Source = "draw",
        MinProgress = 0.4,
        FireASAP = true,
        EventTable = {
            { s = pathUT .. "shield_equip_01.wav", t = 0 / 60, c = ca, v = 0.8 },
        },
    },

    ["holster"] = {
        Source = "holster",
        MinProgress = 1,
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
            { s = pathUTC .. "cloth_2.ogg", t = 40 / 30, c = ca },
            { s = pathUTC .. "cloth_4.ogg", t = 60 / 30, c = ca },
            { s = pathUTC .. "cloth_1.ogg", t = 110 / 30, c = ca },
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
        Bone = "shield",
        Pos = Vector(-0.25, 2, 0),
        Ang = Angle(-90, 0, -90),
		RejectAttachments = {
			["charm_gs_clock"] = true,
			["charm_gs_killcounter"] = true,
			["charm_gs_sticker"] = true,
		},
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_sticker") .. " A",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/shield_1.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "shield",
		Installed = "uplp_signalis_sticker_s23",
        Pos = Vector(3, 2.5, -5),
        Ang = Angle(90, 90, 180),
    },
    {
        PrintName = ARC9:GetPhrase("uplp_category_sticker") .. " B",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/shield_2.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "shield",
        Pos = Vector(2, 6.5, 4),
        Ang = Angle(90, 90, 180),
    },
	{
        PrintName = ARC9:GetPhrase("uplp_category_sticker") .. " C",
        StickerModel = "models/weapons/arc9/uplp/signalis/stickers/shield_3.mdl",
        Category = "stickers",
		InstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
		UninstallSound = "uplp_urban_temp/signalis_ui/attachment.wav",
        Bone = "shield",
        Pos = Vector(2, -1.5, 4),
        Ang = Angle(90, 90, 180),
    },
}

function SWEP:SecondaryAttack()
    self:MeleeAttack()
end

--I stole this code from mw2019 pack. sorry!

hook.Add("EntityTakeDamage", "signalis_shield_protection", function(target, dmginfo)
    if (target:IsPlayer() && target:GetAngles():Forward():Dot((dmginfo:GetDamagePosition() - target:EyePos()):GetNormalized()) > 0) then
        local weapon = target:GetActiveWeapon()
		--local enmweapon = enm:GetActiveWeapon()
        if (IsValid(weapon) && weapon:GetClass() == "arc9_uplp_signalis_shield") and !weapon:GetInMeleeAttack() and (dmginfo:IsDamageType(DMG_BULLET + DMG_BUCKSHOT + DMG_SLASH + DMG_CLUB) && !dmginfo:IsDamageType(DMG_AIRBOAT)) then
            local oldBlood = target:GetBloodColor()
            target:SetBloodColor(BLOOD_COLOR_MECH)
            weapon:PlayAnimation("blowback")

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
end)