-- Variables that are used on both client and server
SWEP.Gun = ("tfa_ww2_g41") -- must be the name of your swep but NO CAPITALS!
SWEP.Category				= "Babylon: Signalis Additional Weapons 2" --Category where you will find your weapons
SWEP.MuzzleAttachment			= "muzzle" 	-- Should be "1" for CSS models or "muzzle" for hl2 models
SWEP.ShellAttachment			= "shell" 	-- Should be "2" for CSS models or "1" for hl2 models
SWEP.Manufacturer = "Walther" --Gun Manufactrer (e.g. Hoeckler and Koch )
SWEP.Author				= "The Master MLG & Fulandre & Dusty"
SWEP.Contact				= ""
SWEP.Purpose				= "To serve the Nation."
SWEP.Instructions				= ""
SWEP.PrintName				= "Type 41"		-- Weapon name (Shown on HUD)	
SWEP.Slot				= 2				-- Slot in the weapon selection menu
SWEP.SlotPos				= 3			-- Position in the slot
SWEP.DrawAmmo				= true		-- Should draw the default HL2 ammo counter
SWEP.DrawWeaponInfoBox		= false		-- Should draw the weapon info box
SWEP.BounceWeaponIcon   	= false		-- Should the weapon icon bounce?
SWEP.DrawCrosshair			= true		-- set false if you want no crosshair
SWEP.Weight					= 35		-- rank relative ot other weapons. bigger is better
SWEP.AutoSwitchTo			= true		-- Auto switch to if we pick it up
SWEP.AutoSwitchFrom			= true		-- Auto switch from if you pick up a better weapon
SWEP.HoldType 				= "ar2"		-- how others view you carrying the weapon
SWEP.Type = "Battle Rifle"
-- normal melee melee2 fist knife smg ar2 pistol rpg physgun grenade shotgun crossbow slam passive 
-- you're mostly going to use ar2, smg, shotgun or pistol. rpg makes for good sniper rifles

SWEP.ViewModelFOV			= 58
SWEP.ViewModelFlip			= false
SWEP.ViewModel				= "models/weapons/v_ww2_g41_t8.mdl"	-- Weapon view model
SWEP.WorldModel				= "models/weapons/w_g41.mdl"	-- Weapon world model
SWEP.Base				= "tfa_bash_base" --the Base this weapon will work on. PLEASE RENAME THE BASE! 
SWEP.Spawnable				= true
SWEP.AdminSpawnable			= true
SWEP.FiresUnderwater = false
SWEP.ShowWorldModel			= true
SWEP.UseHands = true

SWEP.Primary.Sound			= Sound("weapons/tfa_ww2_g41/g41-1.wav")
SWEP.Primary.RPM			= 355 			-- This is in Rounds Per Minute
SWEP.Primary.ClipSize			= 10	-- Size of a clip
SWEP.Primary.DefaultClip		= 0	-- Bullets you start with
SWEP.Primary.KickUp			= 0.452	-- Maximum up recoil (rise)
SWEP.Primary.KickDown			= 0.327		-- Maximum down recoil (skeet)
SWEP.Primary.KickHorizontal		= 0.132		-- Maximum up recoil (stock)
SWEP.Primary.Automatic			= false	-- Automatic = true; Semi Auto = false
SWEP.Primary.Ammo			= "665x35mm"			-- pistol, 357, smg1, ar2, buckshot, slam, SniperPenetratedRound, AirboatGun
SWEP.Primary.StaticRecoilFactor = 0.82 --Amount of recoil to directly apply to EyeAngles. Enter what fraction or percentage (in decimal form) you want. This is also affected by a convar that defaults to 0.5.
SWEP.IronRecoilMultiplier = 0.80
SWEP.MoveSpeed = 0.965 --Multiply the player's movespeed by this.
SWEP.DisableChambering = true
SWEP.IronSightsMoveSpeed = SWEP.MoveSpeed  * 0.89 --Multiply the player's movespeed by this when sighting.
-- Pistol, buckshot, and slam always ricochet. 
--Use AirboatGun for a light metal peircing shotgun pellets
SWEP.SelectiveFire		= false
SWEP.DisableBurstFire = false --Only auto/single?

SWEP.Secondary.IronFOV			= 61		-- How much you 'zoom' in. Less is more! 	

SWEP.data 				= {}				--The starting firemode

SWEP.Primary.Damage		= 43	-- Base damage per bullet
SWEP.Primary.Spread		= .0170	-- Define from-the-hip accuracy 1 is terrible, .0001 is exact)
SWEP.Primary.IronAccuracy = .0065 -- Ironsight accuracy, should be the same for shotguns
SWEP.Secondary.BashDamage = 45

-- Enter iron sight info and bone mod info below
SWEP.IronSightsPos_ZF41_Scope = Vector(-4.492, -12, 0.405)
SWEP.IronSightsAng_ZF41_Scope = Vector(0.008, 0, 0)
SWEP.IronSightsPos = Vector(-4.496, 0, 0.92)
SWEP.IronSightsAng = Vector(0.068, 0, 0)
SWEP.RunSightsPos = Vector(4.762, -4.238, -0.717)
SWEP.RunSightsAng = Vector(-6.743, 46.284, 0)
SWEP.InspectPos = Vector(2.828, -2.649, -0.129)
SWEP.InspectAng = Vector(-1.282, 3.335, 6.788)


SWEP.Offset = {
	Pos = {
		Up = -3,
		Right = 1,
		Forward = 10
	},
	Ang = {
		Up = -4,
		Right = -5,
		Forward = 180,
	},
	Scale = 1
} --Procedural world model animation, defaulted for CS:S purposes.


SWEP.VElements = {
                        ["zf41_scope"] = { type = "Model", model = "models/weapons/upgrades/v_g41_lil_scope.mdl", bone = "Weapon", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {}, bonemerge = true, active = false }
}

SWEP.Attachments = {
                        [1] = { offset = { 0, 0 }, atts = { "tfa_zf41_scope_german" }, order = 1 }
}

SWEP.WElements = {
	["ref"] = { type = "Model", model = SWEP.WorldModel, bone = "oof", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.9, 0.9, 0.9), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {}, bonemerge = true, active = false },
              ["zf41_scope"] = { type = "Model", model = "models/weapons/upgrades/w_g41_scope.mdl", bone = "Weapon", rel = "", pos = Vector(0, 0, 0), angle = Angle(0, 0, 0), size = Vector(0.5, 0.5, 0.5), color = Color(255, 255, 255, 255), surpresslightning = false, material = "", skin = 0, bodygroup = {}, bonemerge = true, active = false }
}

SWEP.Sights_Mode = TFA.Enum.LOCOMOTION_HYBRID -- ANI = mdl, HYBRID = lua but continue idle, Lua = stop mdl animation
SWEP.Idle_Mode = TFA.Enum.IDLE_BOTH --TFA.Enum.IDLE_DISABLED = no idle, TFA.Enum.IDLE_LUA = lua idle, TFA.Enum.IDLE_ANI = mdl idle, TFA.Enum.IDLE_BOTH = TFA.Enum.IDLE_ANI + TFA.Enum.IDLE_LUA

--SWEP.IronAnimation = {
--	["shoot"] = {
--		["type"] = TFA.Enum.ANIMATION_ACT, --Sequence or act
--		["value"] = ACT_VM_PRIMARYATTACK_1, --Number for act, String/Number for sequence
--		["value_last"] = ACT_VM_PRIMARYATTACK_2
--	} --What do you think
--}

SWEP.BlowbackEnabled = false --Enable Blowback?
SWEP.BlowbackVector = Vector(0, -1, -0.1) --Vector to move bone <or root> relative to bone <or view> orientation.
SWEP.BlowbackCurrentRoot = 0 --Amount of blowback currently, for root
SWEP.BlowbackCurrent = 0 --Amount of blowback currently, for bones
SWEP.BlowbackBoneMods = {
	["ValveBipod.weapon_bolt"] = { scale = Vector(1, 1, 1), pos = Vector(0, 0, -5), angle = Angle(0, 0, 0) },
        ["ValveBiped.Bip01_L_Clavicle"] = { scale = Vector(1, 1, 1), pos = Vector(0.196, 0, 0), angle = Angle(0, 0, 0) }
}
SWEP.Blowback_Shell_Enabled = true
SWEP.Blowback_Shell_Effect = "RifleShellEject"-- ShotgunShellEject shotgun or ShellEject for a SMG    

SWEP.LuaShellEject = true
SWEP.LuaShellEjectDelay = 0.025 --The delay to actually eject things