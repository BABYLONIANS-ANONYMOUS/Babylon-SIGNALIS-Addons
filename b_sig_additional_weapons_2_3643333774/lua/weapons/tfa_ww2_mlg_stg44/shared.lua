-- Variables that are used on both client and server
SWEP.Gun = ("tfa_ww2_mlg_stg44") -- must be the name of your swep but NO CAPITALS!
SWEP.Category				= "Babylon: Signalis Additional Weapons 2" --Category where you will find your weapons
SWEP.MuzzleAttachment			= "1" 	-- Should be "1" for CSS models or "muzzle" for hl2 models
SWEP.ShellAttachment			= "2" 	-- Should be "2" for CSS models or "1" for hl2 models
SWEP.Manufacturer = "C.G. Haenel" --Gun Manufactrer (e.g. Hoeckler and Koch )
SWEP.Author				= "The Master MLG"
SWEP.Contact				= ""
SWEP.Purpose				= "Страя штурмовая винтока, начала революции."
SWEP.Instructions				= ""
SWEP.PrintName				= "Type 44"		-- Weapon name (Shown on HUD)	
SWEP.Slot				= 2				-- Slot in the weapon selection menu
SWEP.SlotPos				= 3			-- Position in the slot
SWEP.Type				    = "Assault Rifle"
SWEP.DrawAmmo				= true		-- Should draw the default HL2 ammo counter
SWEP.DrawWeaponInfoBox		= false		-- Should draw the weapon info box
SWEP.BounceWeaponIcon   	= false		-- Should the weapon icon bounce?
SWEP.DrawCrosshair			= true		-- set false if you want no crosshair
SWEP.Weight					= 35		-- rank relative ot other weapons. bigger is better
SWEP.AutoSwitchTo			= true		-- Auto switch to if we pick it up
SWEP.AutoSwitchFrom			= true		-- Auto switch from if you pick up a better weapon
SWEP.HoldType 				= "ar2"		-- how others view you carrying the weapon
-- normal melee melee2 fist knife smg ar2 pistol rpg physgun grenade shotgun crossbow slam passive 
-- you're mostly going to use ar2, smg, shotgun or pistol. rpg makes for good sniper rifles

SWEP.ViewModelFOV			= 70
SWEP.ViewModelFlip			= false
SWEP.ViewModel				= "models/weapons/v_stg44_remake.mdl"	-- Weapon view model
SWEP.WorldModel				= "models/weapons/w_stg44_remake.mdl"	-- Weapon world model
SWEP.Base				= "tfa_bash_base" --the Base this weapon will work on. PLEASE RENAME THE BASE! 
SWEP.Spawnable				= true
SWEP.AdminSpawnable			= true
SWEP.FiresUnderwater = false
SWEP.ShowWorldModel			= true
SWEP.UseHands = true

SWEP.Primary.Sound			= Sound("TFA_WW2_MLG_STG44.Single")
SWEP.Primary.RPM			= 600			-- This is in Rounds Per Minute
SWEP.Primary.ClipSize			= 30		-- Size of a clip
SWEP.Primary.DefaultClip		= 0		-- Bullets you start with
SWEP.Primary.KickUp			= 0.535		-- Maximum up recoil (rise)
SWEP.Primary.KickDown			= 0.425		-- Maximum down recoil (skeet)
SWEP.Primary.KickHorizontal		= 0.305		-- Maximum up recoil (stock)
SWEP.Primary.StaticRecoilFactor = 0.575
SWEP.IronRecoilMultiplier = 0.555
SWEP.Primary.Automatic			= true	-- Automatic = true; Semi Auto = false
SWEP.Primary.Ammo			= "665x35mm"			-- pistol, 357, smg1, ar2, buckshot, slam, SniperPenetratedRound, AirboatGun
SWEP.MoveSpeed = 0.88 --Multiply the player's movespeed by this.
SWEP.DisableChambering = true
SWEP.IronSightsMoveSpeed = SWEP.MoveSpeed  * 0.85 --Multiply the player's movespeed by this when sighting.
-- Pistol, buckshot, and slam always ricochet. 
--Use AirboatGun for a light metal peircing shotgun pellets
SWEP.SelectiveFire		= true
SWEP.DisableBurstFire = true --Only auto/single?

SWEP.Secondary.IronFOV			= 70		-- How much you 'zoom' in. Less is more! 	

SWEP.data 				= {}				--The starting firemode

SWEP.Primary.Damage		= 31 -- Base damage per bullet
SWEP.Primary.Spread		= .0145	-- Define from-the-hip accuracy 1 is terrible, .0001 is exact)
SWEP.Primary.IronAccuracy = .0055 -- Ironsight accuracy, should be the same for shotguns

--Range Related
SWEP.Primary.Range                 = 0.8 * (3280.84 * 16)      -- The distance the bullet can travel in source units.  Set to -1 to autodetect based on damage/rpm.
SWEP.Primary.RangeFalloffLUT = {
	bezier     = false,	
	range_func = "linear",
	units      = "meters",	
	lut = {
		{range = 100, damage = 1},
		{range = 115, damage = 0.95},
		{range = 130, damage = 0.9},
		{range = 150, damage = 0.85},
		{range = 180, damage = 0.8},
	}
}

-- Enter iron sight info and bone mod info below
SWEP.IronSightsPos = Vector(-2.656, -9.016, 0.759)
SWEP.IronSightsAng = Vector(0.333, 0, 0)
SWEP.InspectPos = Vector(3.12, -2.158, -1.333)
SWEP.InspectAng = Vector(4.106, 6.472, 0)
SWEP.IronSightsPos_ZF4 = Vector(-2.695, -4.5, 0.235)
SWEP.IronSightsAng_ZF4 = Vector(0.158, 0.057, 0)
SWEP.IronSightsPos_Vampir = Vector(-2.505, 2.9, -0.955)
SWEP.IronSightsAng_Vampir = Vector(0.158, 0.057, 0)
SWEP.IronSightsPos_ZF41_Sight = Vector(-2.635, -12.8, 0.38)
SWEP.IronSightsAng_ZF41_Sight = Vector(0.158, 0.057, 0)

SWEP.Offset = {
	Pos = {
		Up = -0.1,
		Right = 0.55,
		Forward = 10.05
	},
	Ang = {
		Up = 0,
		Right = 0,
		Forward = 180,
	},
	Scale = 1
} --Procedural world model animation, defaulted for CS:S purposes.

SWEP.Attachments = {
                        [1] = { offset = { 0, 0 }, atts = {"zf4_stg44", "stg44_zf41"}, order = 1 },
                        [2] = { offset = { 0, 0 }, atts = { "am_match" }, order = 2 }
}

SWEP.VElements = {
                        ["sight_zf4"] = { type = "Model", model = "models/weapons/upgrades/v_stg44_zf4.mdl", bone = "STG44", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {}, bonemerge = true, active = false },
                        ["zf41_scope"] = { type = "Model", model = "models/weapons/upgrades/v_stg44_zf41.mdl", bone = "STG44", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {}, bonemerge = true, active = false },
                        ["scope_vampir"] = { type = "Model", model = "models/weapons/upgrades/v_stg44_vampir.mdl", bone = "STG44", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {}, bonemerge = true, active = false },
}

SWEP.WElements = {
	["ref"] = { type = "Model", model = SWEP.WorldModel, bone = "oof", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.9, 0.9, 0.9), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {}, bonemerge = true, active = false },
        ["zf41_scope"] = { type = "Model", model = "models/weapons/upgrades/w_zf41_stg44.mdl", bone = "R Hand", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 90, 180), size = Vector(0.7, 0.7, 0.7), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {}, active = false, bonemerge = true },
        ["sight_zf4"] = { type = "Model", model = "models/weapons/upgrades/w_zf4_stg44.mdl", bone = "R Hand", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 90, 180), size = Vector(0.7, 0.7, 0.7), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {}, active = false, bonemerge = true },
        ["scope_vampir"] = { type = "Model", model = "models/weapons/upgrades/w_stg44_vampir.mdl", bone = "STG44", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {}, bonemerge = true, active = false }
}

SWEP.Idle_Mode = TFA.Enum.IDLE_BOTH --TFA.Enum.IDLE_DISABLED = no idle, TFA.Enum.IDLE_LUA = lua idle, TFA.Enum.IDLE_ANI = mdl idle, TFA.Enum.IDLE_BOTH = TFA.Enum.IDLE_ANI + TFA.Enum.IDLE_LUA

SWEP.BlowbackEnabled = false
SWEP.BlowbackVector = Vector(0,-2,0.0)
SWEP.Blowback_Shell_Effect = "RifleShellEject"

SWEP.LuaShellEject = true

SWEP.Sprint_Mode = TFA.Enum.LOCOMOTION_ANI -- ANI = mdl, HYBRID = ani + lua, Lua = lua only

SWEP.SprintAnimation = {
	["loop"] = {
		["type"] = TFA.Enum.ANIMATION_SEQ, --Sequence or act
		["value"] = "base_sprint", --Number for act, String/Number for sequence
		["is_idle"] = true
	}
}
