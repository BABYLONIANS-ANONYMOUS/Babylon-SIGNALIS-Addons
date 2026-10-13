AOC_ATTACK_SLASH = 1
AOC_ATTACK_OVERHEAD = 2
AOC_ATTACK_STAB = 3

ACT_AOC_GESTURE_DEFLECT =	ACT_MP_GESTURE_FLINCH_CHEST
ACT_AOC_BLOCK_IDLE =		LAST_SHARED_ACTIVITY
ACT_AOC_BLOCK_UP =			LAST_SHARED_ACTIVITY + 1
ACT_AOC_BLOCK_DOWN =		LAST_SHARED_ACTIVITY + 2
ACT_AOC_BLOCK_UP_BLOCK =	LAST_SHARED_ACTIVITY + 3
ACT_AOC_DRAW =				LAST_SHARED_ACTIVITY + 4
ACT_AOC_HOLSTER =			LAST_SHARED_ACTIVITY + 6

PLAYERANIMEVENT_AOC_STAB 			= PLAYERANIMEVENT_ATTACK_GRENADE
PLAYERANIMEVENT_AOC_DEFLECT 		= PLAYERANIMEVENT_FLINCH_CHEST
PLAYERANIMEVENT_AOC_BLOCK_UP		= 100
PLAYERANIMEVENT_AOC_BLOCK_DOWN		= 101
PLAYERANIMEVENT_AOC_BLOCK_IDLE		= 102
PLAYERANIMEVENT_AOC_BLOCK_UP_BLOCK	= 103
PLAYERANIMEVENT_AOC_DRAW			= 104

game.AddAmmoType({ name = "spears" })
game.AddAmmoType({ name = "axes" })
game.AddAmmoType({ name = "arrows" })
game.AddAmmoType({ name = "daggers" })
game.AddAmmoType({ name = "darts" })
game.AddAmmoType({ name = "oilpots" })
game.AddAmmoType({ name = "smokepots" })

// Mason Order & Knights of Agatha

list.Set( "NPCUsableWeapons" , "aoc_mace_buckler" , {
	category = "Age of Chivalry",
	class = "aoc_mace_buckler",
	title = "Mace & Buckler"
} )

list.Set( "NPCUsableWeapons" , "aoc_doubleaxe" , {
	category = "Age of Chivalry",
	class = "aoc_doubleaxe",
	title = "Double Axe"
} )

list.Set( "NPCUsableWeapons" , "aoc_shortsword_shield" , {
	category = "Age of Chivalry",
	class = "aoc_shortsword_shield",
	title = "Shortsword & Agathian Shield"
} )

list.Set( "NPCUsableWeapons" , "aoc_sword" , {
	category = "Age of Chivalry",
	class = "aoc_sword",
	title = "Agathian Broadsword"
} )

list.Set( "NPCUsableWeapons" , "aoc_spikedmace_buckler" , {
	category = "Age of Chivalry",
	class = "aoc_spikedmace_buckler",
	title = "Spiked Mace & Buckler"
} )

list.Set( "NPCUsableWeapons" , "aoc_flail_evil_shield" , {
	category = "Age of Chivalry",
	class = "aoc_flail_evil_shield",
	title = "Flail & Mason Shield"
} )

list.Set( "NPCUsableWeapons" , "aoc_dagger_onehand" , {
	category = "Age of Chivalry",
	class = "aoc_dagger_onehand",
	title = "Dagger"
} )

list.Set( "NPCUsableWeapons" , "aoc_shortsword_evil" , {
	category = "Age of Chivalry",
	class = "aoc_shortsword_evil",
	title = "Mason Shortsword"
} )

list.Set( "NPCUsableWeapons" , "aoc_sword_evil_shield" , {
	category = "Age of Chivalry",
	class = "aoc_sword_evil_shield",
	title = "Broadsword & Mason Shield"
} )

list.Set( "NPCUsableWeapons" , "aoc_onehandaxe" , {
	category = "Age of Chivalry",
	class = "aoc_onehandaxe",
	title = "Hatchet"
} )

list.Set( "NPCUsableWeapons" , "aoc_spikedmace_buckler_good" , {
	category = "Age of Chivalry",
	class = "aoc_spikedmace_buckler_good",
	title = "Spiked Mace & Buckler"
} )

list.Set( "NPCUsableWeapons" , "aoc_spear_buckler_good" , {
	category = "Age of Chivalry",
	class = "aoc_spear_buckler_good",
	title = "Spear & Buckler"
} )

list.Set( "NPCUsableWeapons" , "aoc_flamberge" , {
	category = "Age of Chivalry",
	class = "aoc_flamberge",
	title = "Flamberge"
} )

list.Set( "NPCUsableWeapons" , "aoc_spear_buckler" , {
	category = "Age of Chivalry",
	class = "aoc_spear_buckler",
	title = "Spear & Buckler"
} )

list.Set( "NPCUsableWeapons" , "aoc_flail_good_shield" , {
	category = "Age of Chivalry",
	class = "aoc_flail_good_shield",
	title = "Flail & Agathian Shield"
} )

list.Set( "NPCUsableWeapons" , "aoc_spikedmace" , {
	category = "Age of Chivalry",
	class = "aoc_spikedmace",
	title = "Spiked Mace"
} )

list.Set( "NPCUsableWeapons" , "aoc_warhammer" , {
	category = "Age of Chivalry",
	class = "aoc_warhammer",
	title = "Warhammer"
} )

list.Set( "NPCUsableWeapons" , "aoc_shortsword" , {
	category = "Age of Chivalry",
	class = "aoc_shortsword",
	title = "Agathian Shortsword"
} )

list.Set( "NPCUsableWeapons" , "aoc_sword_shield" , {
	category = "Age of Chivalry",
	class = "aoc_sword_shield",
	title = "Broadsword & Agathian Shield"
} )

list.Set( "NPCUsableWeapons" , "aoc_sword_evil" , {
	category = "Age of Chivalry",
	class = "aoc_sword_evil",
	title = "Mason Broadsword"
} )

list.Set( "NPCUsableWeapons" , "aoc_flamberge_kiteshield" , {
	category = "Age of Chivalry",
	class = "aoc_flamberge_kiteshield",
	title = "Flamberge & Kite Shield"
} )

list.Set( "NPCUsableWeapons" , "aoc_spikedmace_good" , {
	category = "Age of Chivalry",
	class = "aoc_spikedmace_good",
	title = "Spiked Mace"
} )

list.Set( "NPCUsableWeapons" , "aoc_longsword" , {
	category = "Age of Chivalry",
	class = "aoc_longsword",
	title = "Longsword"
} )

list.Set( "NPCUsableWeapons" , "aoc_mace" , {
	category = "Age of Chivalry",
	class = "aoc_mace",
	title = "Mace"
} )

list.Set( "NPCUsableWeapons" , "aoc_dagger" , {
	category = "Age of Chivalry",
	class = "aoc_dagger",
	title = "Dual Daggers"
} )

list.Set( "NPCUsableWeapons" , "aoc_longsword_kiteshield" , {
	category = "Age of Chivalry",
	class = "aoc_longsword_kiteshield",
	title = "Longsword & Kite Shield"
} )

list.Set( "NPCUsableWeapons" , "aoc_crossbow" , {
	category = "Age of Chivalry",
	class = "aoc_crossbow",
	title = "Crossbow"
} )

list.Set( "NPCUsableWeapons" , "aoc_halberd" , {
	category = "Age of Chivalry",
	class = "aoc_halberd",
	title = "Glaive"
} )

list.Set( "NPCUsableWeapons" , "aoc_halberd_evil" , {
	category = "Age of Chivalry",
	class = "aoc_halberd_evil",
	title = "Halberd"
} )

list.Set( "NPCUsableWeapons" , "aoc_shortsword_evil_shield" , {
	category = "Age of Chivalry",
	class = "aoc_shortsword_evil_shield",
	title = "Shortsword & Mason Shield"
} )

list.Set( "NPCUsableWeapons" , "aoc_axe_thrown" , {
	category = "Age of Chivalry",
	class = "aoc_axe_thrown",
	title = "Throwing Axe"
} )

list.Set( "NPCUsableWeapons" , "aoc_dagger_thrown" , {
	category = "Age of Chivalry",
	class = "aoc_dagger_thrown",
	title = "Throwing Knife"
} )

list.Set( "NPCUsableWeapons" , "aoc_spear_thrown" , {
	category = "Age of Chivalry",
	class = "aoc_spear_thrown",
	title = "Javelin"
} )

list.Set( "NPCUsableWeapons" , "aoc_dart_thrown" , {
	category = "Age of Chivalry",
	class = "aoc_dart_thrown",
	title = "Dart"
} )

list.Set( "NPCUsableWeapons" , "aoc_sword_iron" , {
	category = "Age of Chivalry",
	class = "aoc_sword_iron",
	title = "Iron Sword"
} )

list.Set( "NPCUsableWeapons" , "aoc_sword_silver" , {
	category = "Age of Chivalry",
	class = "aoc_sword_silver",
	title = "Silver Sword"
} )

list.Set( "NPCUsableWeapons" , "aoc_sword_iron_shield" , {
	category = "Age of Chivalry",
	class = "aoc_sword_iron_shield",
	title = "Iron Sword & Shield"
} )

list.Set( "NPCUsableWeapons" , "aoc_sword_silver_shield" , {
	category = "Age of Chivalry",
	class = "aoc_sword_silver_shield",
	title = "Silver Sword & Shield"
} )

local metaPly = FindMetaTable("Player")

function metaPly:AOC_GetNextStamina()
	return self:GetNWFloat("AOC_NextStamina",CurTime())
end

local cvGmodSuit = GetConVar("gmod_suit")

--[[
hook.Add( "InitLoadAnimations", "AgeOfChivalry_DynabaseMount", function()
    wOS.DynaBase:RegisterSource({
        Name = "Age of Chivalry",
        Type = WOS_DYNABASE.REANIMATION,
        Male = "models/player/aoc_male_anims.mdl",
        Female = "models/player/wiltos/f_old_player_mount.mdl",
        Zombie = "models/player/wiltos/z_old_player_mount.mdl",
    })

    hook.Add( "PreLoadAnimations", "AgeOfChivalry_DynabaseMount", function( gender )
        if gender == WOS_DYNABASE.SHARED then return end

        if gender == WOS_DYNABASE.FEMALE then
            IncludeModel( "models/player/wiltos/f_old_player_mount.mdl" )
        elseif gender == WOS_DYNABASE.MALE then
            IncludeModel( "models/player/wiltos/m_old_player_mount.mdl" )   
        elseif gender == WOS_DYNABASE.ZOMBIE then
            IncludeModel( "models/player/wiltos/z_old_player_mount.mdl" )
        end
    end )
end )
]]

hook.Add("StartCommand","AgeOfChivalry_MeleeWeapon",function(ply,cmd)
	if not ply:Alive() then return end

	local wep = ply:GetActiveWeapon()
	
	if cvGmodSuit:GetBool() and ply:AOC_GetNextStamina() >= 0 and ( ply:AOC_GetNextStamina() == 0 or CurTime() < ply:AOC_GetNextStamina() ) then
		if cmd:KeyDown(IN_SPEED) then
			cmd:RemoveKey(IN_SPEED)
		end
	end
end)

if SERVER then
	function metaPly:AOC_SetNextStamina(time)
		self:SetNWFloat("AOC_NextStamina",time)
	end

	AccessorFunc(metaPly,"m_fMaxStamina","MaxStamina",FORCE_NUMBER)

	hook.Add("EntityTakeDamage","AgeOfChivalry_MeleeWeapon",function(ent,dmg)
		if ent:IsPlayer() then
			local wep = ent:GetActiveWeapon()
	
			if not wep:IsValid() or not wep.AOC_Melee then return end
			
			if not wep:IsInBlock() or not wep:CanBlockDamage(dmg) then return end
			
			wep:Parry( dmg )

			if wep.AOC_HasShield then
				if not wep.AOC_Hands then
					local sparksEffect = EffectData()
					sparksEffect:SetOrigin( dmg:GetDamagePosition() )
					sparksEffect:SetNormal( -dmg:GetDamageForce() )
					sparksEffect:SetMagnitude( 0.5 )
					sparksEffect:SetRadius( 4 )
					util.Effect( "Sparks" , sparksEffect , true )
				end

				if wep:GetBlock() then
					ent:DoAnimationEvent( PLAYERANIMEVENT_AOC_BLOCK_UP_BLOCK )

					if cvGmodSuit:GetBool() then
						local stamina = ent:GetSuitPower()
						
						ent:SetSuitPower( math.max( 0 , stamina - math.min( dmg:GetDamage() , 20 ) ) )
						
						if dmg:GetDamage() >= stamina then
							wep:ToggleBlock( false )
						end
					end
				end
			end

			return true
		end
	end)

	local cvJumpDrain = CreateConVar("aoc_drain_jump",1,FCVAR_ARCHIVE)
	
	if engine.ActiveGamemode() == "sandbox" then
		hook.Add( "WeaponEquip", "AgeOfChivalry_Weapons", function( wep , ply )
			if wep.AOC_Melee then
				ply:SendLua([[GAMEMODE:AddHint("AOC_Alt",1) GAMEMODE:AddHint("AOC_Utils",10)]])
			end
		end )
	end
	
	local JUMP_DRAIN = 20

	hook.Add("OnPlayerJump","AgeOfChivalry_MeleeWeapon",function(ply,speed)
		if not cvJumpDrain:GetBool() or not cvGmodSuit:GetBool() then return end

		local wep = ply:GetActiveWeapon()

		if wep:IsValid() and wep.AOC_Base then
			ply:SetSuitPower( math.max( ply:GetSuitPower() - JUMP_DRAIN , 0 ) )
			ply:AOC_SetNextStamina(CurTime() + 1)
		end
	end)

	hook.Add("PlayerSpawn","AgeOfChivalry_MeleeWeapon",function(ply)
		if not cvGmodSuit:GetBool() then return end

		ply:AOC_SetNextStamina(-1)
		ply:SetMaxStamina(nil)
	end)

	hook.Add("PlayerPostThink","AgeOfChivalry_MeleeWeapon",function(ply)
		if not cvGmodSuit:GetBool() then return end

		local wep = ply:GetActiveWeapon()

		if ply:AOC_GetNextStamina() >= 0 and ( ply:AOC_GetNextStamina() == 0 or CurTime() < ply:AOC_GetNextStamina() ) then
			local stamina = ply:GetSuitPower()

			ply:SetMaxStamina( math.min( ply:GetMaxStamina() or stamina , stamina ) )
		
			if stamina > ply:GetMaxStamina() then
				ply:SetSuitPower( ply:GetMaxStamina() )
			end
		else
			ply:SetMaxStamina(nil)
		end
	end)

elseif CLIENT then

	list.Set( "ContentCategoryIcons", "Age of Chivalry", "games/16/ageofchivalry.png" )

	language.Add( "spears_ammo" , 		"Javelins" )
	language.Add( "darts_ammo" , 		"Darts" )
	language.Add( "axes_ammo" , 		"Axes" )
	language.Add( "arrows_ammo" , 		"Arrows" )
	language.Add( "daggers_ammo" , 		"Knives" )
	language.Add( "oilpots_ammo" , 		"Oilpots" )
	language.Add( "smokepots_ammo" ,	"Smokepots" )
	
	language.Add( "Hint_AOC_Alt" ,	"By default, you can use alternate attacks with the mouse wheel." )
	language.Add( "Hint_AOC_Utils" ,"To configure melee Age of Chivalry controls, go to the Utilities section." )

	language.Add("utilities.aoc.primarykey","Slash Key")
	language.Add("utilities.aoc.secondarykey","Overhead Key")
	language.Add("utilities.aoc.stabkey","Stab Key")
	language.Add("utilities.aoc.blockkey","Block Key")
	language.Add("utilities.aoc.togglekey","Hold Block Key")
	language.Add("utilities.aoc.drainjump","Jump drains stamina")
	language.Add("utilities.aoc.crosshair","Show default Half-Life 2 crosshair")
	
	language.Add("utilities.aoc.reset_classic","Reset Controls to Classic")
	language.Add("utilities.aoc.reset_original","Reset Controls to Original")

	language.Add("utilities.aoc.client","Customize your melee weapon controls here.")
	language.Add("utilities.aoc.stamina_hint","Tip: To enable stamina usage techniques, turn on the HEV suit mode from Half-Life 2 in the settings.")

	language.Add("utilities.aoc.reset_hint","Note: Classic controls are familiar to many players, while the Original setup, like in Age of Chivalry, is somewhat unconventional.")

	language.Add("utilities.aoc.control_hint","Note: When both block buttons are assigned to the same key, shielded weapons will default to holding block.")

	--[[ Kill icons
	"hud/killicons/weapons_boxing"
	"hud/killicons/weapons_crossbow"
	"hud/killicons/weapons_dagger"
	"hud/killicons/weapons_doubleaxe"
	"hud/killicons/weapons_evil_halberd"
	"hud/killicons/weapons_flail"
	"hud/killicons/weapons_flamberge"
	"hud/killicons/weapons_flamberge_kiteshield"
	"hud/killicons/weapons_halberd"
	"hud/killicons/weapons_handaxe"
	"hud/killicons/weapons_longbow"
	"hud/killicons/weapons_longsword_shield"
	"hud/killicons/weapons_mace"
	"hud/killicons/weapons_mace_buckler"
	"hud/killicons/weapons_oilpot"
	"hud/killicons/weapons_smokepot"
	"hud/killicons/weapons_spear"
	"hud/killicons/weapons_spikedmace"
	"hud/killicons/weapons_spikedmace_buckler"
	"hud/killicons/weapons_sword"
	"hud/killicons/weapons_sword01_evil_shield"
	"hud/killicons/weapons_sword01_shield"
	"hud/killicons/weapons_sword2"
	"hud/killicons/weapons_throw_axe"
	"hud/killicons/weapons_throw_dagger"
	"hud/killicons/weapons_throw_spear"
	"hud/killicons/weapons_warhammer"
	]]

	local COLOR_KILLICON = Color( 255, 80, 0, 255 )

	killicon.Add("aoc_boxing",					"hud/killicons/weapons_boxing" , COLOR_KILLICON )

	killicon.Add("aoc_sword_evil",				"hud/killicons/weapons_sword2" , COLOR_KILLICON )
	killicon.AddAlias("aoc_shortsword_evil","aoc_sword_evil")

	killicon.Add("aoc_sword",					"hud/killicons/weapons_sword" , COLOR_KILLICON )
	killicon.AddAlias("aoc_shortsword","aoc_sword")
	killicon.AddAlias("aoc_sword_iron","aoc_sword")
	killicon.AddAlias("aoc_sword_silver","aoc_sword")

	killicon.Add("aoc_sword_evil_shield", 		"hud/killicons/weapons_sword01_evil_shield" , COLOR_KILLICON )
	killicon.AddAlias("aoc_shortsword_evil_shield","aoc_sword_evil_shield")

	killicon.Add("aoc_sword_shield", 			"hud/killicons/weapons_sword01_shield" , COLOR_KILLICON )
	killicon.AddAlias("aoc_shortsword_shield",	"aoc_sword_shield")
	killicon.AddAlias("aoc_sword_iron_shield",	"aoc_sword")
	killicon.AddAlias("aoc_sword_silver_shield","aoc_sword")

	killicon.Add("aoc_onehandaxe",				"hud/killicons/weapons_handaxe" , COLOR_KILLICON )

	killicon.Add("aoc_axe_thrown",				"hud/killicons/weapons_throw_axe" , COLOR_KILLICON )
	killicon.AddAlias("aoc_thrownaxe",			"aoc_axe_thrown")

	killicon.Add("aoc_longsword",				"hud/killicons/weapons_flamberge" , COLOR_KILLICON )
	killicon.Add("aoc_flamberge",				"hud/killicons/weapons_flamberge" , COLOR_KILLICON )

	killicon.Add("aoc_longsword_kiteshield",	"hud/killicons/weapons_longsword_shield" , COLOR_KILLICON )

	killicon.Add("aoc_flamberge_kiteshield",	"hud/killicons/weapons_flamberge_kiteshield" , COLOR_KILLICON )

	killicon.Add("aoc_spikedmace_buckler", 		"hud/killicons/weapons_spikedmace_buckler" , COLOR_KILLICON )
	killicon.AddAlias("aoc_spikedmace_buckler_good",	"aoc_spikedmace_buckler")

	killicon.Add("aoc_spikedmace",				"hud/killicons/weapons_spikedmace" , COLOR_KILLICON )
	killicon.AddAlias("aoc_spikedmace_good",	"aoc_spikedmace")

	killicon.Add("aoc_mace", 					"hud/killicons/weapons_mace" , COLOR_KILLICON )

	killicon.Add("aoc_mace_buckler", 			"hud/killicons/weapons_mace_buckler" , COLOR_KILLICON )

	killicon.Add("aoc_flail_good_shield",		"hud/killicons/weapons_flail" , COLOR_KILLICON )
	killicon.AddAlias("aoc_flail_evil_shield",	"aoc_flail_good_shield")

	killicon.Add("aoc_oilpot",					"hud/killicons/weapons_oilpot" , COLOR_KILLICON )
	killicon.AddAlias("aoc_thrownoilpot",		"aoc_oilpot")
	killicon.AddAlias("aoc_catapult",			"aoc_oilpot")
	killicon.AddAlias("aoc_rockball",			"aoc_oilpot")

	killicon.Add("aoc_smokepot",				"hud/killicons/weapons_smokepot" , COLOR_KILLICON )
	killicon.AddAlias("aoc_thrownsmokepot",		"aoc_smokepot")

	killicon.Add("aoc_doubleaxe",				"hud/killicons/weapons_doubleaxe" , COLOR_KILLICON )
	
	killicon.Add("aoc_warhammer",				"hud/killicons/weapons_warhammer" , COLOR_KILLICON )
	
	killicon.Add("aoc_halberd",					"hud/killicons/weapons_halberd" , COLOR_KILLICON )

	killicon.Add("aoc_halberd_evil",			"hud/killicons/weapons_evil_halberd" , COLOR_KILLICON )

	killicon.Add("aoc_longbow",					"hud/killicons/weapons_longbow" , COLOR_KILLICON )
	killicon.AddAlias("aoc_firedarrow",			"aoc_longbow")

	killicon.Add("aoc_crossbow",				"hud/killicons/weapons_crossbow" , COLOR_KILLICON )
	killicon.AddAlias("aoc_firedbolt",			"aoc_crossbow")
	killicon.AddAlias("aoc_balista",			"aoc_crossbow")
	killicon.AddAlias("aoc_firedbalista",		"aoc_crossbow")

	killicon.Add("aoc_dagger_onehand",			"hud/killicons/weapons_dagger" , COLOR_KILLICON )
	killicon.AddAlias("aoc_dagger",				"aoc_dagger_onehand")

	killicon.Add("aoc_dagger_thrown",			"hud/killicons/weapons_throw_dagger" , COLOR_KILLICON )
	killicon.AddAlias("aoc_throwndagger",		"aoc_dagger_thrown")

	killicon.Add("aoc_spear_buckler",			"hud/killicons/weapons_spear" , COLOR_KILLICON )
	killicon.AddAlias("aoc_spear_buckler_good",	"aoc_spear_buckler")

	killicon.Add("aoc_spear_thrown",			"hud/killicons/weapons_throw_spear" , COLOR_KILLICON )
	killicon.AddAlias("aoc_thrownspear",		"aoc_spear_thrown")
	killicon.AddAlias("aoc_dart_thrown",		"aoc_spear_thrown")
	killicon.AddAlias("aoc_throwndart",			"aoc_spear_thrown")

	local cvSlash =		CreateClientConVar("aoc_key_slash",MOUSE_LEFT,true,true)
	local cvOverhead =	CreateClientConVar("aoc_key_overhead",MOUSE_WHEEL_DOWN,true,true)
	local cvStab =		CreateClientConVar("aoc_key_stab",MOUSE_WHEEL_UP,true,true)
	local cvBlock =		CreateClientConVar("aoc_key_block",MOUSE_RIGHT,true,true)
	local cvToggle =	CreateClientConVar("aoc_key_toggle",MOUSE_RIGHT,true,true)

	local cvCrosshair =	CreateClientConVar("aoc_crosshair",1,true,true)
	
	hook.Add("HUDShouldDraw","",function(hud)
		if cvCrosshair:GetBool() then return end

		local lp = LocalPlayer()

		if not lp:IsValid() then return end

		local wep = lp:GetActiveWeapon()
			
		if wep:IsValid() and wep.AOC_Base and hud == "CHudCrosshair" then return false end
	end)

	concommand.Add("aoc_reset_keys",function(_,_,_,arg)
		if arg == "orig" then -- Age of Chivalry control setup (really shit)
			cvSlash:SetInt(MOUSE_LEFT)
			cvOverhead:SetInt(MOUSE_RIGHT)
			cvStab:SetInt(MOUSE_WHEEL_UP)
			cvBlock:SetInt(MOUSE_WHEEL_DOWN)
			cvToggle:SetInt(MOUSE_MIDDLE)
		else
			cvSlash:SetInt(cvSlash:GetDefault())
			cvOverhead:SetInt(cvOverhead:GetDefault())
			cvStab:SetInt(cvStab:GetDefault())
			cvBlock:SetInt(cvBlock:GetDefault())
			cvToggle:SetInt(cvToggle:GetDefault())
		end
	end)
	
	hook.Add( "AddToolMenuCategories", "AgeOfChivalry_Weapons", function()
		spawnmenu.AddToolCategory( "Utilities", "AgeOfChivalry_Weapons", "Age of Chivalry" )
	end )
	
	hook.Add( "PopulateToolMenu", "AgeOfChivalry_Weapons", function()
		spawnmenu.AddToolMenuOption( "Utilities", "AgeOfChivalry_Weapons", "Weapons_Menu", "#weapon", "", "", function( pnl )
			pnl:ClearControls()

			pnl:AddControl( "Header" , { Description = "#utilities.aoc.client" } )
			
			pnl:AddControl( "Header" , { Description = "#utilities.aoc.control_hint" } )

			pnl:AddControl( "Numpad", { Label = "#utilities.aoc.primarykey", Command = "aoc_key_slash" } )
			pnl:AddControl( "Numpad", { Label = "#utilities.aoc.secondarykey", Command = "aoc_key_overhead" } )
			pnl:AddControl( "Numpad", { Label = "#utilities.aoc.stabkey", Command = "aoc_key_stab" } )
			pnl:AddControl( "Numpad", { Label = "#utilities.aoc.blockkey", Command = "aoc_key_block" } )
			pnl:AddControl( "Numpad", { Label = "#utilities.aoc.togglekey", Command = "aoc_key_toggle" } )

			pnl:AddControl( "Header" , { Description = "#utilities.aoc.reset_hint" } )

			pnl:AddControl( "Button", { Label = "#utilities.aoc.reset_classic", Command = "aoc_reset_keys" } )
			pnl:AddControl( "Button", { Label = "#utilities.aoc.reset_original", Command = "aoc_reset_keys orig" } )

			pnl:AddControl( "Header" , { Description = "#utilities.aoc.stamina_hint" } )

			pnl:AddControl( "CheckBox", { Label = "#utilities.gmod_suit", Command = "gmod_suit" } )

			pnl:AddControl( "CheckBox", { Label = "#utilities.aoc.drainjump", Command = "aoc_drain_jump" } )

			pnl:AddControl( "CheckBox", { Label = "#utilities.aoc.crosshair", Command = "aoc_crosshair" } )
			
		end )
	end )

	hook.Add( "PlayerBindPress", "AgeOfChivalry_MeleeWeapon", function( ply , bind , _ , code )
		if bind:find("+attack") or bind:find("+attack2") then return end

		if code == cvStab:GetInt() or
			code == cvBlock:GetInt() or
			code == cvToggle:GetInt() or
			code == cvSlash:GetInt() or
			code == cvOverhead:GetInt() then

			local wep = ply:GetActiveWeapon()
			
			if wep:IsValid() and wep.AOC_Melee then return true end
		end
	end)

	hook.Add("CreateMove","AgeOfChivalry_Weapons",function(cmd)
		local ply = LocalPlayer()

		if ply:GetNWBool("AOC_TurretMode") then
			if cmd:KeyDown(IN_ATTACK) then
				cmd:RemoveKey(IN_ATTACK)
				cmd:AddKey(IN_BULLRUSH)
			end

			return
		end

		local wep = ply:GetActiveWeapon()
		
		if not wep:IsValid() or not wep.AOC_Melee then return end
		
		local bSlash =	input.IsMouseDown(cvSlash:GetInt()) or input.WasMousePressed(cvSlash:GetInt())
		local bOverhead =	input.IsMouseDown(cvOverhead:GetInt()) or input.WasMousePressed(cvOverhead:GetInt())
		local bStab =	input.IsMouseDown(cvStab:GetInt()) or input.WasMousePressed(cvStab:GetInt())
		local bBlock =	input.IsMouseDown(cvBlock:GetInt()) or input.WasMousePressed(cvBlock:GetInt())
		local bToggle =	input.IsMouseDown(cvToggle:GetInt()) or input.WasMousePressed(cvToggle:GetInt())

		local btn = cmd:GetButtons()

		if bOverhead then
			btn = bit.bor(btn,IN_ALT1)
		else
			btn = bit.band(btn,bit.bnot(IN_ALT1))
		end

		if bStab then
			btn = bit.bor(btn,IN_ALT2)
		else
			btn = bit.band(btn,bit.bnot(IN_ALT2))
		end

		if bToggle then
			btn = bit.bor(btn,IN_WEAPON1)
		else
			btn = bit.band(btn,bit.bnot(IN_WEAPON1))
		end

		-- IN_WEAPON2 also reserved

		if not vgui.CursorVisible() then
			if bSlash or bOverhead or bStab then
				btn = bit.bor(btn,IN_ATTACK)
			end

			if bBlock or bToggle then
				btn = bit.bor(btn,IN_ATTACK2)
			end
		end

		cmd:SetButtons(btn)
	end)
end

local SNDLVL_NONE = 0
local SNDLVL_20dB = 20
local SNDLVL_25dB = 25
local SNDLVL_30dB = 30
local SNDLVL_35dB = 35	
local SNDLVL_40dB = 40	
local SNDLVL_45dB = 45
local SNDLVL_50dB = 50
local SNDLVL_55dB = 55	
local SNDLVL_60dB = 60
local SNDLVL_IDLE = SNDLVL_60dB
local SNDLVL_65dB = 65
local SNDLVL_STATIC = 66	
local SNDLVL_70dB = 70
local SNDLVL_75dB = 75
local SNDLVL_NORM = SNDLVL_75dB
local SNDLVL_80dB = 80
local SNDLVL_TALKING = SNDLVL_80dB
local SNDLVL_85dB = 85
local SNDLVL_90dB = 90
local SNDLVL_95dB = 95	
local SNDLVL_100dB = 100
local SNDLVL_105dB = 105
local SNDLVL_110dB = 110
local SNDLVL_120dB = 120
local SNDLVL_130dB = 130
local SNDLVL_140dB = 140
local SNDLVL_GUNFIRE = SNDLVL_140dB
local SNDLVL_150dB = 150
local SNDLVL_180dB = 180
sound.Add( {
	name = "AOC_DoubleAxe.Block",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/doubleaxe/doubleaxe_block.wav",
} )

sound.Add( {
	name = "AOC_Mtest.Stab",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/broadsword/longsword_stab.wav",
} )


sound.Add( {
	name = "AOC_Flamberge.Stab",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flamberge/flamberge_stab.wav",
} )

sound.Add( {
	name = "AOC_Shortsword.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/shortsword/shortsword_attack2.wav",
} )

sound.Add( {
	name = "AOC_Flamberge.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flamberge/flamberge_attack1.wav",
} )

sound.Add( {
	name = "AOC_FlambergeKiteShield.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flambergekite/flambergekite_attack2.wav",
} )

sound.Add( {
	name = "AOC_Dagger2.Block",
	channel = CHAN_WEAPON,
	volume = 0.3,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/dagger/dagger_block.wav",
} )

sound.Add( {
	name = "AOC_Shortsword.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/shortsword/shortsword_attack1.wav",
} )

sound.Add( {
	name = "AOC_SpikedmaceBuckler.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/spikedmacebuckler/spikedmacebuckler_attack1.wav",
} )

sound.Add( {
	name = "AOC_Dagger2.Thrown_HitBody",
	channel = CHAN_BODY,
	volume = 1,
	level = SNDLVL_70dB,
	pitch = {95,105},
	sound = {
		"impacts/ageofchivalry/thrown_dagger/bodyhit_01.wav",
		"impacts/ageofchivalry/thrown_dagger/bodyhit_02.wav",
		"impacts/ageofchivalry/thrown_dagger/bodyhit_03.wav",
		"impacts/ageofchivalry/thrown_dagger/bodyhit_04.wav",
		"impacts/ageofchivalry/thrown_dagger/bodyhit_05.wav",
	},
} )

sound.Add( {
	name = "AOC_Mace.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/mace2/mace2_attack1.wav",
} )

sound.Add( {
	name = "AOC_LongswordKiteShield.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_NORM,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flambergekite/flambergekite_deflect.wav",
} )
sound.Add( {
	name = "AOC_Thrown",
	channel = CHAN_WEAPON,
	volume = 1,
	level = SNDLVL_120dB,
	pitch = {95,105},
	sound = {
		"impacts/ageofchivalry/thrown/thrown_01.wav",
		"impacts/ageofchivalry/thrown/thrown_02.wav",
		"impacts/ageofchivalry/thrown/thrown_03.wav",
		"impacts/ageofchivalry/thrown/thrown_04.wav",
		"impacts/ageofchivalry/thrown/thrown_05.wav",
		"impacts/ageofchivalry/thrown/thrown_06.wav",
	},
} )

sound.Add( {
	name = "AOC_Longsword.Block",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flamberge/flamberge_block.wav",
} )

sound.Add( {
	name = "AOC_FlailEvilShield.Stab",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flailshield/flailshield_stab.wav",
} )

sound.Add( {
	name = "AOC_FlailEvilShield.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_NORM,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flailshield/flailshield_deflect.wav",
} )

sound.Add( {
	name = "AOC_LongswordKiteShield.Block",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flambergekite/flambergekite_block.wav",
} )

sound.Add( {
	name = "AOC_Longsword.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_NORM,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flamberge/flamberge_deflect.wav",
} )

sound.Add( {
	name = "AOC_MaceBuckler.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/spikedmacebuckler/spikedmacebuckler_attack1.wav",
} )

sound.Add( {
	name = "AOC_Sword01EvilShield.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/sword01shield/sword01shield_attack1.wav",
} )

sound.Add( {
	name = "AOC_FlailGoodShield.Block",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flailshield/flailshield_block.wav",
} )

sound.Add( {
	name = "AOC_EvilHalberd.Block",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/halberd/halberd_block.wav",
} )

sound.Add( {
	name = "AOC_SpikedmaceBuckler.Block",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/spikedmacebuckler/spikedmacebuckler_block.wav",
} )

sound.Add( {
	name = "AOC_longbow.BoltElectrify",
	channel = CHAN_WEAPON,
	volume = 0.3,
	level = SNDLVL_50dB,
	pitch = {93,108},
	sound = {
		"^weapons/ageofchivalry/longbow/bow_reload.wav",
	},
} )

sound.Add( {
	name = "AOC_Shortsword.Block",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/shortsword/shortsword_block.wav",
} )

sound.Add( {
	name = "AOC_Dagger.Stab",
	channel = CHAN_WEAPON,
	volume = 1,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/dagger1/dagger1_stab.wav",
} )

sound.Add( {
	name = "AOC_Sword2.Stab",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/shortsword/shortsword_stab.wav",
} )

sound.Add( {
	name = "AOC_Flamberge.Block",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flamberge/flamberge_block.wav",
} )

sound.Add( {
	name = "AOC_Shortsword.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_NORM,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/shortsword/shortsword_deflect.wav",
} )

sound.Add( {
	name = "AOC_longbow.Reload",
	channel = CHAN_WEAPON,
	volume = 0.3,
	level = SNDLVL_65dB,
	pitch = {93,108},
	sound = "^weapons/ageofchivalry/longbow/bow_reload.wav",
} )

sound.Add( {
	name = "AOC_Dagger2.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.3,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/dagger/dagger_attack2.wav",
} )

sound.Add( {
	name = "AOC_MaceBuckler.Block",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/spikedmacebuckler/spikedmacebuckler_block.wav",
} )

sound.Add( {
	name = "AOC_Mtest.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/broadsword/longsword_attack2.wav",
} )

sound.Add( {
	name = "AOC_SpikedmaceBuckler.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/spikedmacebuckler/spikedmacebuckler_attack2.wav",
} )

sound.Add( {
	name = "AOC_OneHandAxe.Thrown_HitBody",
	channel = CHAN_BODY,
	volume = 1,
	level = SNDLVL_70dB,
	pitch = {95,105},
	sound = {
		"impacts/ageofchivalry/thrown_axe/bodyhit_01.wav",
		"impacts/ageofchivalry/thrown_axe/bodyhit_02.wav",
		"impacts/ageofchivalry/thrown_axe/bodyhit_03.wav",
		"impacts/ageofchivalry/thrown_axe/bodyhit_04.wav",
		"impacts/ageofchivalry/thrown_axe/bodyhit_05.wav",
	},
} )

sound.Add( {
	name = "AOC_SpikedmaceBuckler.Stab",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/spikedmacebuckler/spikedmacebuckler_stab.wav",
} )
-- Arrow.Fly
sound.Add( {
	name = "Arrow.Fly",
	channel = CHAN_STATIC,
	volume = 1,
	level = SNDLVL_70dB,
	pitch = {100,120},
	sound = {
		"^weapons/ageofchivalry/missile/arrow_flight_01.wav",
		"^weapons/ageofchivalry/missile/arrow_flight_02.wav",
		"^weapons/ageofchivalry/missile/arrow_flight_04.wav",
	},
} )

sound.Add( {
	name = "AOC_Mtest.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/broadsword/longsword_attack1.wav",
} )

sound.Add( {
	name = "AOC_Spear.Thrown_HitBody",
	channel = CHAN_BODY,
	volume = 1,
	level = SNDLVL_70dB,
	pitch = {95,105},
	sound = {
		"impacts/ageofchivalry/thrown_spear/bodyhit_01.wav",
		"impacts/ageofchivalry/thrown_spear/bodyhit_02.wav",
		"impacts/ageofchivalry/thrown_spear/bodyhit_03.wav",
		"impacts/ageofchivalry/thrown_spear/bodyhit_04.wav",
		"impacts/ageofchivalry/thrown_spear/bodyhit_05.wav",
	},
} )

sound.Add( {
	name = "AOC_OneHandAxe.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_NORM,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/onehandaxe/onehandaxe_deflect.wav",
} )

sound.Add( {
	name = "AOC_Crossbow.Reload",
	channel = CHAN_WEAPON,
	volume = 0.9,
	level = SNDLVL_65dB,
	sound = "^weapons/ageofchivalry/crossbow/reload1.wav",
} )

sound.Add( {
	name = "AOC_longbow.BoltHitBody",
	channel = CHAN_STATIC,
	volume = 0.7,
	level = SNDLVL_70db,
	pitch = {93,108},
	sound = {
		"^weapons/ageofchivalry/crossbow/hitbod1.wav",
		"^weapons/ageofchivalry/crossbow/hitbod2.wav",
		"^weapons/ageofchivalry/crossbow/hitbod3.wav",
		"^weapons/ageofchivalry/crossbow/hitbod4.wav",
		"^weapons/ageofchivalry/crossbow/hitbod5.wav",
		"^weapons/ageofchivalry/crossbow/hitbod6.wav",
	},
} )

sound.Add( {
	name = "AOC_Crossbow.BoltSkewer",
	channel = CHAN_STATIC,
	volume = 0.9,
	level = SNDLVL_90db,
	pitch = {90,110},
	sound = "^weapons/ageofchivalry/crossbow/bolt_skewer1.wav",
} )

sound.Add( {
	name = "AOC_Sword2.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_NORM,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/shortsword/shortsword_deflect.wav",
} )

sound.Add( {
	name = "AOC_OneHandAxe.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/onehandaxe/onehandaxe_attack2.wav",
} )

sound.Add( {
	name = "AOC_Spear.Thrown_Fly",
	channel = CHAN_STATIC,
	volume = 0.5,
	level = SNDLVL_65dB,
	pitch = {90,110},
	sound = {
		"^weapons/ageofchivalry/thrown/spear_fly1.wav",
		"^weapons/ageofchivalry/thrown/spear_fly2.wav",
	},
} )

sound.Add( {
	name = "AOC_FlambergeKiteShield.Block",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flambergekite/flambergekite_block.wav",
} )

sound.Add( {
	name = "AOC_OneHandAxe.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/onehandaxe/onehandaxe_attack1.wav",
} )

sound.Add( {
	name = "AOC_Sword01GoodShield.Block",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/sword01shield/sword01shield_block.wav",
} )

sound.Add( {
	name = "AOC_Dagger2.Stab",
	channel = CHAN_WEAPON,
	volume = 0.3,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/dagger/dagger_stab.wav",
} )

sound.Add( {
	name = "AOC_Mace.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/mace2/mace2_attack2.wav",
} )

-- Bolt.Fly
sound.Add( {
	name = "Bolt.Fly",
	channel = CHAN_STATIC,
	volume = 1,
	level = SNDLVL_70dB,
	pitch = {100,110},
	sound = {
		"^weapons/ageofchivalry/missile/arrow_flight_01.wav",
		"^weapons/ageofchivalry/missile/arrow_flight_02.wav",
		"^weapons/ageofchivalry/missile/arrow_flight_04.wav",
	},
} )

sound.Add( {
	name = "AOC_OneHandAxe.Block",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/onehandaxe/onehandaxe_block.wav",
} )

sound.Add( {
	name = "AOC_Mtest.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_NORM,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/broadsword/longsword_deflect.wav",
} )

sound.Add( {
	name = "AOC_Longsword.Stab",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flamberge/flamberge_stab.wav",
} )

sound.Add( {
	name = "AOC_Crossbow.BoltFly",
	channel = CHAN_STATIC,
	volume = 0.7,
	level = SNDLVL_65dB,
	pitch = {90,110},
	sound = {
		"^weapons/ageofchivalry/crossbow/bolt_fly3.wav",
		"^weapons/ageofchivalry/crossbow/bolt_fly31.wav",
		"^weapons/ageofchivalry/crossbow/bolt_fly4.wav",
		"^weapons/ageofchivalry/crossbow/bolt_fly5.wav",
		"^weapons/ageofchivalry/crossbow/bolt_fly6.wav",
		"^weapons/ageofchivalry/crossbow/bolt_fly7.wav",
		"^weapons/ageofchivalry/crossbow/bolt_fly6.wav",
		"^weapons/ageofchivalry/crossbow/bolt_fly71.wav",
		"^weapons/ageofchivalry/crossbow/bolt_fly8.wav",
		"^weapons/ageofchivalry/crossbow/bolt_fly9.wav",
	},
} )

sound.Add( {
	name = "AOC_SpearBuckler2.Stab",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/spearshield/spearshield_stab.wav",
} )

sound.Add( {
	name = "AOC_Longsword.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flamberge/flamberge_attack1.wav",
} )

sound.Add( {
	name = "AOC_EvilHalberd.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_NORM,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/halberd/halberd_deflect.wav",
} )

sound.Add( {
	name = "AOC_Sword2.Block",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/shortsword/shortsword_block.wav",
} )

sound.Add( {
	name = "AOC_SpearBuckler.Stab",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/spearshield/spearshield_stab.wav",
} )

sound.Add( {
	name = "AOC_FlailEvilShield.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flailshield/flailshield_attack1.wav",
} )

sound.Add( {
	name = "AOC_Flamberge.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_NORM,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flamberge/flamberge_deflect.wav",
} )


sound.Add( {
	name = "AOC_Dagger2.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.3,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/dagger/dagger_attack1.wav",
} )

sound.Add( {
	name = "AOC_EvilHalberd.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/halberd/halberd_attack2.wav",
} )

sound.Add( {
	name = "AOC_SpikedmaceBuckler.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_NORM,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/spikedmacebuckler/spikedmacebuckler_deflect.wav",
} )

sound.Add( {
	name = "AOC_MaceBuckler.Stab",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/spikedmacebuckler/spikedmacebuckler_stab.wav",
} )

sound.Add( {
	name = "AOC_longbow.BoltSkewer",
	channel = CHAN_STATIC,
	volume = 0.9,
	level = SNDLVL_70db,
	pitch = {90,110},
	sound = "^weapons/ageofchivalry/crossbow/bolt_skewer1.wav",
} )

sound.Add( {
	name = "AOC_LongswordKiteShield.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flambergekite/flambergekite_attack1.wav",
} )

sound.Add( {
	name = "AOC_OneHandAxe.Stab",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/onehandaxe/onehandaxe_stab.wav",
} )

sound.Add( {
	name = "AOC_SpearBuckler.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_NORM,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/spearshield/spearshield_deflect.wav",
} )

sound.Add( {
	name = "AOC_Sword2.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/shortsword/shortsword_attack2.wav",
} )

sound.Add( {
	name = "AOC_EvilHalberd.Stab",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/halberd/halberd_stab.wav",
} )

sound.Add( {
	name = "AOC_LongswordKiteShield.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flambergekite/flambergekite_attack2.wav",
} )

sound.Add( {
	name = "AOC_SpearBuckler.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/spearshield/spearshield_attack2.wav",
} )

sound.Add( {
	name = "AOC_SpearBuckler2.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/spearshield/spearshield_attack1.wav",
} )

sound.Add( {
	name = "AOC_OneHandAxe.Thrown_HitWorld",
	channel = CHAN_WEAPON,
	volume = 1,
	level = SNDLVL_65dB,
	pitch = {65,80},
	sound = {
		"^impacts/ageofchivalry/world/thrown_01.wav",
		"^impacts/ageofchivalry/world/thrown_02.wav",
		"^impacts/ageofchivalry/world/thrown_03.wav",
		"^impacts/ageofchivalry/world/thrown_04.wav",
	},
} )
-- Catapult.RockFly
sound.Add( {
	name = "Catapult.RockFly",
	channel = CHAN_STATIC,
	volume = 1,
	level = SNDLVL_90dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/pult_shot.wav",
} )

sound.Add( {
	name = "AOC_Dagger.Block",
	channel = CHAN_WEAPON,
	volume = 0.3,
	level = SNDLVL_65dB,
	volume = 0.3,
	sound = "^weapons/ageofchivalry/dagger1/dagger1_block.wav",
} )

sound.Add( {
	name = "AOC_longbow.BoltFly",
	channel = CHAN_STATIC,
	volume = 0.6,
	level = SNDLVL_65dB,
	pitch = {90,110},
	sound = {
		"^weapons/ageofchivalry/longbow/bow_fly1.wav",
		"^weapons/ageofchivalry/longbow/bow_fly2.wav",
		"^weapons/ageofchivalry/longbow/bow_fly3.wav",
		"^weapons/ageofchivalry/longbow/bow_fly4.wav",
	},
} )
sound.Add( {
	name = "AOC_AOCCrossbow.Fire",
	channel = CHAN_STATIC,
	volume = 0.6,
	level = SNDLVL_65dB,
	pitch = {90,110},
	sound = {
		"^weapons/ageofchivalry/crossbow/fire2.wav",
		"^weapons/ageofchivalry/crossbow/fire3.wav",
	},
} )


sound.Add( {
	name = "AOC_SpearBuckler2.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/spearshield/spearshield_attack2.wav",
} )

sound.Add( {
	name = "AOC_Sword01EvilShield.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_NORM,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/sword01shield/sword01shield_deflect.wav",
} )

sound.Add( {
	name = "AOC_SpearBuckler.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/spearshield/spearshield_attack1.wav",
} )

sound.Add( {
	name = "AOC_Halberd.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/halberd/halberd_attack2.wav",
} )

sound.Add( {
	name = "AOC_Sword01GoodShield.Stab",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/sword01shield/sword01shield_stab.wav",
} )

sound.Add( {
	name = "AOC_Sword01GoodShield.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/sword01shield/sword01shield_attack2.wav",
} )

sound.Add( {
	name = "AOC_Sword01GoodShield.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/sword01shield/sword01shield_attack1.wav",
} )

sound.Add( {
	name = "AOC_DoubleAxe.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/doubleaxe/doubleaxe_attack2.wav",
} )

sound.Add( {
	name = "AOC_Dagger2.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.3,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/dagger/dagger_deflect.wav",
} )

sound.Add( {
	name = "AOC_Sword01EvilShield.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/sword01shield/sword01shield_attack2.wav",
} )

sound.Add( {
	name = "AOC_FlailEvilShield.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flailshield/flailshield_attack2.wav",
} )

sound.Add( {
	name = "AOC_LongswordKiteShield.Stab",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flambergekite/flambergekite_stab.wav",
} )

sound.Add( {
	name = "AOC_DoubleAxe.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_NORM,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/doubleaxe/doubleaxe_deflect.wav",
} )

sound.Add( {
	name = "AOC_MaceBuckler.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_NORM,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/spikedmacebuckler/spikedmacebuckler_deflect.wav",
} )

sound.Add( {
	name = "AOC_Sword01EvilShield.Stab",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/sword01shield/sword01shield_stab.wav",
} )

sound.Add( {
	name = "AOC_DoubleAxe.Stab",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/doubleaxe/doubleaxe_stab.wav",
} )

sound.Add( {
	name = "AOC_MaceBuckler.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/spikedmacebuckler/spikedmacebuckler_attack2.wav",
} )

sound.Add( {
	name = "AOC_FlailGoodShield.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flailshield/flailshield_attack1.wav",
} )

sound.Add( {
	name = "AOC_Mtest.Block",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/broadsword/longsword_block.wav",
} )

sound.Add( {
	name = "AOC_Mace.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_NORM,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/mace2/mace2_deflect.wav",
} )

sound.Add( {
	name = "AOC_Dagger.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.3,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/dagger1/dagger1_deflect.wav",
} )

sound.Add( {
	name = "AOC_Dagger.Melee_HitConcrete",
	channel = CHAN_WEAPON,
	volume = 0.7,
	level = SNDLVL_75dB,
	pitch = {80,120},
	sound = {
		"^weapons/ageofchivalry/dagger/dagger1.wav",
		"^weapons/ageofchivalry/dagger/dagger2.wav",
		"^weapons/ageofchivalry/dagger/dagger3.wav",
	},
} )

sound.Add( {
	name = "AOC_Crossbow.BoltHitBody",
	channel = CHAN_BODY,
	volume = {0.8,1},
	level = SNDLVL_70db,
	pitch = {93,108},
	sound = {
		"^weapons/ageofchivalry/crossbow/hitbod1.wav",
		"^weapons/ageofchivalry/crossbow/hitbod2.wav",
		"^weapons/ageofchivalry/crossbow/hitbod3.wav",
		"^weapons/ageofchivalry/crossbow/hitbod4.wav",
		"^weapons/ageofchivalry/crossbow/hitbod5.wav",
		"^weapons/ageofchivalry/crossbow/hitbod6.wav",
	},
} )

sound.Add( {
	name = "AOC_Mace.Block",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/mace2/mace2_block.wav",
} )

sound.Add( {
	name = "AOC_Sword01EvilShield.Block",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/sword01shield/sword01shield_block.wav",
} )


sound.Add( {
	name = "AOC_longbow.Single",
	channel = CHAN_WEAPON,
	volume = 0.61,
	level = SNDLVL_65dB,
	pitch = {93,108},
	sound = {
		"^weapons/ageofchivalry/longbow/bow_shoot.wav",
		"^weapons/ageofchivalry/longbow/bow_shoot2.wav",
	},
} )

sound.Add( {
	name = "AOC_FlambergeKiteShield.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flambergekite/flambergekite_attack1.wav",
} )

sound.Add( {
	name = "AOC_Flamberge.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flamberge/flamberge_attack2.wav",
} )

sound.Add( {
	name = "AOC_Sword01GoodShield.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_NORM,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/sword01shield/sword01shield_deflect.wav",
} )

sound.Add( {
	name = "AOC_Dagger.Melee_HitWorld",
	channel = CHAN_WEAPON,
	volume = 1,
	level = SNDLVL_140dB,
	pitch = {95,105},
	sound = {
		"^weapons/ageofchivalry/dagger/dagger1.wav",
		"^weapons/ageofchivalry/dagger/dagger2.wav",
		"^weapons/ageofchivalry/dagger/dagger3.wav",
	},
} )

sound.Add( {
	name = "AOC_FlailGoodShield.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flailshield/flailshield_attack2.wav",
} )

sound.Add( {
	name = "AOC_Crossbow.Single",
	channel = CHAN_WEAPON,
	volume = 0.9,
	level = SNDLVL_65dB,
	sound = {
		"^weapons/ageofchivalry/crossbow/fire1.wav",
		"^weapons/ageofchivalry/crossbow/fire2.wav",
		"^weapons/ageofchivalry/crossbow/fire3.wav",
	},
} )

sound.Add( {
	name = "AOC_Halberd.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/halberd/halberd_attack1.wav",
} )

sound.Add( {
	name = "AOC_FlailEvilShield.Block",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flailshield/flailshield_block.wav",
} )

sound.Add( {
	name = "AOC_FlambergeKiteShield.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_NORM,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flambergekite/flambergekite_deflect.wav",
} )

sound.Add( {
	name = "AOC_Dagger2.Thrown_HitWorld",
	channel = CHAN_WEAPON,
	volume = 1,
	level = SNDLVL_65dB,
	pitch = {100,105},
	sound = {
		"^impacts/ageofchivalry/world/thrown_01.wav",
		"^impacts/ageofchivalry/world/thrown_02.wav",
		"^impacts/ageofchivalry/world/thrown_03.wav",
		"^impacts/ageofchivalry/world/thrown_04.wav",
	},
} )

sound.Add( {
	name = "AOC_Axe.Melee_HitWorld",
	channel = CHAN_WEAPON,
	volume = 1,
	level = SNDLVL_70dB,
	pitch = {95,105},
	sound = {
		"weapons/ageofchivalry/axe/axeimpact01.wav",
		"weapons/ageofchivalry/axe/axeimpact02.wav",
		"weapons/ageofchivalry/axe/axeimpact03.wav",
		"weapons/ageofchivalry/axe/axeimpact04.wav",
	},
} )
sound.Add( {
	name = "AOC_Longbow.DrawString",
	channel = CHAN_STATIC,
	volume = 0.9,
	level = SNDLVL_65db,
	pitch = {90,110},
	sound = "^weapons/ageofchivalry/longbow/bow_reload.wav",
} )

sound.Add( {
	name = "AOC_DoubleAxe.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/doubleaxe/doubleaxe_attack1.wav",
} )

sound.Add( {
	name = "AOC_Mtest.ScrapeLoop",
	channel = CHAN_BODY,
	volume = 1,
	level = SNDLVL_70dB,
	sound = "^physics/metal/metal_box_scrape_rough_loop1.wav",
} )

sound.Add( {
	name = "AOC_Axe.Melee_HitConcrete",
	channel = CHAN_WEAPON,
	volume = 0.7,
	level = SNDLVL_75dB,
	pitch = {90,110},
	sound = {
		"weapons/ageofchivalry/axe/axeimpact01.wav",
		"weapons/ageofchivalry/axe/axeimpact02.wav",
		"weapons/ageofchivalry/axe/axeimpact03.wav",
		"weapons/ageofchivalry/axe/axeimpact04.wav",
	},
} )

sound.Add( {
	name = "AOC_Axe.Melee_HitWood",
	channel = CHAN_WEAPON,
	volume = 0.7,
	level = SNDLVL_75dB,
	pitch = {90,110},
	sound = {
		"weapons/ageofchivalry/axe/axeimpact05.wav",
		"weapons/ageofchivalry/axe/axeimpact06.wav",
		"weapons/ageofchivalry/axe/axeimpact07.wav",
		"weapons/ageofchivalry/axe/axeimpact08.wav",
	},
} )

sound.Add( {
	name = "AOC_Axe.Melee_HitMetal",
	channel = CHAN_WEAPON,
	volume = 0.7,
	level = SNDLVL_75dB,
	pitch = {90,110},
	sound = "weapons/ageofchivalry/axe/axeimpact09.wav",
} )

sound.Add( {
	name = "AOC_Axe.Melee_HitFlesh",
	channel = CHAN_WEAPON,
	volume = 0.7,
	level = SNDLVL_75dB,
	pitch = {90,110},
	sound = {
		"weapons/ageofchivalry/axe/axeimpact10.wav",
		"weapons/ageofchivalry/axe/axeimpact11.wav",
		"weapons/ageofchivalry/axe/axeimpact12.wav",
	},
} )
sound.Add( {
	name = "AOC_FlailGoodShield.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_NORM,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flailshield/flailshield_deflect.wav",
} )

sound.Add( {
	name = "AOC_Crossbow.BoltHitWorld",
	channel = CHAN_STATIC,
	volume = {0.8,1},
	level = SNDLVL_65db,
	pitch = {110,130},
	sound = "^weapons/ageofchivalry/crossbow/hit1.wav",
} )

sound.Add( {
	name = "AOC_Dagger.Attack2",
	channel = CHAN_WEAPON,
	volume = 1,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/dagger1/dagger1_attack2.wav",
} )

sound.Add( {
	name = "AOC_Spear.Thrown_HitWorld",
	channel = CHAN_WEAPON,
	volume = 1,
	level = SNDLVL_65dB,
	pitch = {85,95},
	sound = {
		"^impacts/ageofchivalry/world/thrown_01.wav",
		"^impacts/ageofchivalry/world/thrown_02.wav",
		"^impacts/ageofchivalry/world/thrown_03.wav",
		"^impacts/ageofchivalry/world/thrown_04.wav",
	},
} )

sound.Add( {
	name = "AOC_Dagger.Attack1",
	channel = CHAN_WEAPON,
	volume = 1,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/dagger1/dagger1_attack1.wav",
} )


sound.Add( {
	name = "AOC_Halberd.Block",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/halberd/halberd_block.wav",
} )

sound.Add( {
	name = "AOC_Longsword.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flamberge/flamberge_attack2.wav",
} )
sound.Add( {
	name = "AOC_EvilHalberd.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/halberd/halberd_attack1.wav",
} )

sound.Add( {
	name = "AOC_Halberd.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_NORM,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/halberd/halberd_deflect.wav",
} )

sound.Add( {
	name = "AOC_Mace.Stab",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/mace2/mace2_stab.wav",
} )

sound.Add( {
	name = "AOC_Sword2.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/shortsword/shortsword_attack1.wav",
} )

sound.Add( {
	name = "AOC_Dagger2.Thrown_Fly",
	channel = CHAN_STATIC,
	volume = 0.6,
	level = SNDLVL_65dB,
	pitch = {90,110},
	sound = {
		"^weapons/ageofchivalry/thrown/dagger_fly1.wav",
		"^weapons/ageofchivalry/thrown/dagger_fly2.wav",
	},
} )

sound.Add( {
	name = "AOC_FlailGoodShield.Stab",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flailshield/flailshield_stab.wav",
} )

sound.Add( {
	name = "AOC_SpearBuckler.Block",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/spearshield/spearshield_block.wav",
} )

sound.Add( {
	name = "AOC_longbow.BoltHitWorld",
	channel = CHAN_STATIC,
	volume = {0.85,1},
	level = SNDLVL_65db,
	pitch = {110,130},
	sound = "^weapons/ageofchivalry/crossbow/hit1.wav",
} )

sound.Add( {
	name = "AOC_SpearBuckler2.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_NORM,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/spearshield/spearshield_deflect.wav",
} )

sound.Add( {
	name = "AOC_Halberd.Stab",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/halberd/halberd_stab.wav",
} )

sound.Add( {
	name = "AOC_Shortsword.Stab",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/shortsword/shortsword_stab.wav",
} )

sound.Add( {
	name = "AOC_FlambergeKiteShield.Stab",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/flambergekite/flambergekite_stab.wav",
} )

sound.Add( {
	name = "AOC_SpearBuckler2.Block",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,108},
	sound = "^weapons/ageofchivalry/spearshield/spearshield_block.wav",
} )
sound.Add( {
	name = "AOC_OilPot.Explode",
	volume = 1,
	level = SNDLVL_140dB,
	pitch = {95,105},
	sound = {
		"physics/glass/glass_impact_bullet1.wav",
		"physics/glass/glass_impact_bullet2.wav",
		"physics/glass/glass_impact_bullet3.wav",
		"physics/glass/glass_impact_bullet4.wav",
	},
} )
-- GENERAL --

sound.Add( {
	name = "AOC_Sword.Melee_HitConcrete",
	channel = CHAN_WEAPON,
	volume = {0.3,0.6},
	level = SNDLVL_NORM,
	pitch = {80,120},
	sound = {
		"^weapons/ageofchivalry/sword/impact01.wav",
		"^weapons/ageofchivalry/sword/impact02.wav",
		"^weapons/ageofchivalry/sword/impact03.wav",
		"^weapons/ageofchivalry/sword/impact04.wav",
	},
} )

sound.Add( {
	name = "AOC_Sword.Melee_HitWorld",
	channel = CHAN_WEAPON,
	volume = 1.00,
	level = SNDLVL_140dB,
	pitch = {95,105},
	sound = {
		"^weapons/ageofchivalry/sword/impact05.wav",
		"^weapons/ageofchivalry/sword/impact06.wav",
	},
} )

sound.Add( {
	name = "AOC_Axe.Melee_HitWorld",
	channel = CHAN_WEAPON,
	volume = 1,
	level = SNDLVL_70dB,
	pitch = {95,105},
	sound = {
		"weapons/ageofchivalry/axe/impact01.wav",
		"weapons/ageofchivalry/axe/impact02.wav",
		"weapons/ageofchivalry/axe/impact03.wav",
		"weapons/ageofchivalry/axe/impact04.wav",
	},
} )
sound.Add( {
	name = "AOC_Axe.Melee_HitConcrete",
	channel = CHAN_WEAPON,
	volume = 0.7,
	level = SNDLVL_75dB,
	pitch = {90,110},
	sound = {
		"weapons/ageofchivalry/axe/impact01.wav",
		"weapons/ageofchivalry/axe/impact02.wav",
		"weapons/ageofchivalry/axe/impact03.wav",
		"weapons/ageofchivalry/axe/impact04.wav",
	},
} )
sound.Add( {
	name = "AOC_Axe.Melee_HitWood",
	channel = CHAN_WEAPON,
	volume = 0.7,
	level = SNDLVL_75dB,
	pitch = {90,110},
	sound = {
		"weapons/ageofchivalry/axe/impact05.wav",
		"weapons/ageofchivalry/axe/impact06.wav",
		"weapons/ageofchivalry/axe/impact07.wav",
		"weapons/ageofchivalry/axe/impact08.wav",
	},
} )
sound.Add( {
	name = "AOC_Axe.Melee_HitMetal",
	channel = CHAN_WEAPON,
	volume = 0.7,
	level = SNDLVL_75dB,
	pitch = {90,110},
	sound = "weapons/ageofchivalry/axe/impact09.wav",
} )
sound.Add( {
	name = "AOC_Axe.Melee_HitFlesh",
	channel = CHAN_WEAPON,
	volume = 0.7,
	level = SNDLVL_75dB,
	pitch = {90,110},
	sound = {
		"weapons/ageofchivalry/axe/impact10.wav",
		"weapons/ageofchivalry/axe/impact11.wav",
		"weapons/ageofchivalry/axe/impact12.wav",
	},
} )

sound.Add( {
	name = "AOC_OneHandAxe.Thrown_HitWorld",
	channel = CHAN_WEAPON,
	volume = 1,
	level = SNDLVL_65dB,
	pitch = {65,80},
	sound = {
		"^impacts/ageofchivalry/world/thrown_01.wav",
		"^impacts/ageofchivalry/world/thrown_02.wav",
		"^impacts/ageofchivalry/world/thrown_03.wav",
		"^impacts/ageofchivalry/world/thrown_04.wav",
	},
} )

sound.Add( {
	name = "AOCPlayer.HitBlunt",
	channel = CHAN_BODY,
	volume = {0.9,1.0},
	level = SNDLVL_70dB,
	pitch = {90,111},
	sound = {
		"^impacts/ageofchivalry/blunt/blunt_01.wav",
		"^impacts/ageofchivalry/blunt/blunt_02.wav",
		"^impacts/ageofchivalry/blunt/blunt_03.wav",
		"^impacts/ageofchivalry/blunt/blunt_04.wav",
		"^impacts/ageofchivalry/blunt/blunt_05.wav",
		"^impacts/ageofchivalry/blunt/blunt_06.wav",
		"^impacts/ageofchivalry/blunt/blunt_07.wav",
		"^impacts/ageofchivalry/blunt/blunt_08.wav",
		"^impacts/ageofchivalry/blunt/blunt_09.wav",
		"^impacts/ageofchivalry/blunt/blunt_10.wav",
	},
} )

sound.Add( {
	name = "AOCPlayer.BluntImpact",
	channel = CHAN_BODY,
	volume = {0.9,1.0},
	level = SNDLVL_70dB,
	pitch = {90,111},
	sound = {
		"^impacts/ageofchivalry/blunt/blunt-impact1.wav",
		"^impacts/ageofchivalry/blunt/blunt-impact2.wav",
		"^impacts/ageofchivalry/blunt/blunt-impact3.wav",
		"^impacts/ageofchivalry/blunt/blunt-impact4.wav",
		"^impacts/ageofchivalry/blunt/blunt-impact5.wav",
		"^impacts/ageofchivalry/blunt/blunt-impact6.wav",
	},
} )

sound.Add( {
	name = "AOCPlayer.HitSlash",
	channel = CHAN_BODY,
	volume = {0.9,1.0},
	level = SNDLVL_70dB,
	pitch = {90,111},
	sound = {
		"^impacts/ageofchivalry/slash/slash_01.wav",
		"^impacts/ageofchivalry/slash/slash_02.wav",
		"^impacts/ageofchivalry/slash/slash_03.wav",
		"^impacts/ageofchivalry/slash/slash_04.wav",
		"^impacts/ageofchivalry/slash/slash_05.wav",
		"^impacts/ageofchivalry/slash/slash_06.wav",
		"^impacts/ageofchivalry/slash/slash_07.wav",
		"^impacts/ageofchivalry/slash/slash_08.wav",
		"^impacts/ageofchivalry/slash/slash_09.wav",
		"^impacts/ageofchivalry/slash/slash_10.wav",
	},
} )

sound.Add( {
	name = "AOCPlayer.HitStab",
	channel = CHAN_BODY,
	volume = {0.9,1.0},
	level = SNDLVL_70dB,
	pitch = {90,111},
	sound = {
		"^impacts/ageofchivalry/stab/stab_01.wav",
		"^impacts/ageofchivalry/stab/stab_02.wav",
		"^impacts/ageofchivalry/stab/stab_03.wav",
		"^impacts/ageofchivalry/stab/stab_04.wav",
		"^impacts/ageofchivalry/stab/stab_05.wav",
		"^impacts/ageofchivalry/stab/stab_06.wav",
		"^impacts/ageofchivalry/stab/stab_07.wav",
		"^impacts/ageofchivalry/stab/stab_08.wav",
		"^impacts/ageofchivalry/stab/stab_09.wav",
		"^impacts/ageofchivalry/stab/stab_10.wav",
	},
} )

sound.Add( {
	name = "AOCPlayer.SwordStab",
	channel = CHAN_BODY,
	volume = {0.9,1.0},
	level = SNDLVL_70dB,
	pitch = {90,111},
	sound = {
		"^impacts/ageofchivalry/stab/swordslash-impact1.wav",
		"^impacts/ageofchivalry/stab/swordslash-impact2.wav",
		"^impacts/ageofchivalry/stab/swordslash-impact3.wav",
	},
} )

sound.Add( {
	name = "AOCPlayer.SwordSlash",
	channel = CHAN_BODY,
	volume = {0.9,1.0},
	level = SNDLVL_70dB,
	pitch = {90,111},
	sound = {
		"^impacts/ageofchivalry/slash/swordslash-impact1.wav",
		"^impacts/ageofchivalry/slash/swordslash-impact2.wav",
		"^impacts/ageofchivalry/slash/swordslash-impact3.wav",
		"^impacts/ageofchivalry/slash/swordslash-impact4.wav",
		"^impacts/ageofchivalry/slash/swordslash-impact5.wav",
		"^impacts/ageofchivalry/slash/swordslash-impact6.wav",
	},
} )

sound.Add( {
	name = "AOCPlayer.Parry",
	channel = CHAN_STATIC,
	volume = {VOL_NORM},
	level = SNDLVL_75dB,
	pitch = {85,100},
	sound = {
		"weapons/ageofchivalry/parry/sworddeflectsword01.wav",
		"weapons/ageofchivalry/parry/sworddeflectsword02.wav",
		"weapons/ageofchivalry/parry/sworddeflectsword03.wav",
		"weapons/ageofchivalry/parry/sworddeflectsword04.wav",
		"weapons/ageofchivalry/parry/sworddeflectsword05.wav",
		"weapons/ageofchivalry/parry/sworddeflectsword06.wav",
		"weapons/ageofchivalry/parry/sworddeflectsword07.wav",
		"weapons/ageofchivalry/parry/sworddeflectsword08.wav",
		"weapons/ageofchivalry/parry/sworddeflectsword09.wav",
		"weapons/ageofchivalry/parry/sworddeflectsword10.wav",
		"weapons/ageofchivalry/parry/sworddeflectsword11.wav",
		"weapons/ageofchivalry/parry/sworddeflectsword12.wav",
		"weapons/ageofchivalry/parry/sworddeflectsword13.wav",
		"weapons/ageofchivalry/parry/sworddeflectsword14.wav",
		"weapons/ageofchivalry/parry/sworddeflectsword15.wav",
		"weapons/ageofchivalry/parry/sworddeflectsword16.wav",
		"weapons/ageofchivalry/parry/sworddeflectsword17.wav",
		"weapons/ageofchivalry/parry/sworddeflectsword18.wav",
		"weapons/ageofchivalry/parry/sworddeflectsword19.wav",
	},
} )

sound.Add( {
	name = "AOCPlayer.ShieldDeflect",
	channel = CHAN_STATIC,
	volume = {0.95,1.0},
	level = SNDLVL_75dB,
	pitch = {85,110},
	sound = {
		"weapons/ageofchivalry/shield/block_shield1.wav",
		"weapons/ageofchivalry/shield/block_shield2.wav",
		"weapons/ageofchivalry/shield/block_shield3.wav",
		"weapons/ageofchivalry/shield/block_shield4.wav",
		"weapons/ageofchivalry/shield/block_shield5.wav",
	},
} )

-- WEAPONS --

sound.Add( {
	name = "AOC_OneHandAxe.Thrown_Fly",
	channel = CHAN_STATIC,
	volume = 0.6,
	level = SNDLVL_65dB,
	pitch = {90,110},
	sound = {
		"^weapons/ageofchivalry/thrown/axe_fly1.wav",
		"^weapons/ageofchivalry/thrown/axe_fly2.wav",
	},
} )

sound.Add( {
	name = "AOC_Boxing.Attack1",
	channel = CHAN_WEAPON,
	volume = 0.35,
	level = SNDLVL_65dB,
	pitch = {120,128},
	sound = "^weapons/ageofchivalry/onehandaxe/onehandaxe_stab.wav",
} )

sound.Add( {
	name = "AOC_Boxing.Attack2",
	channel = CHAN_WEAPON,
	volume = 0.35,
	level = SNDLVL_65dB,
	pitch = {135,142},
	sound = "^weapons/ageofchivalry/mace2/mace2_attack2.wav",
} )

sound.Add( {
	name = "AOC_Boxing.Block",
	channel = CHAN_WEAPON,
	volume = 0.35,
	level = SNDLVL_65dB,
	pitch = {92,100},
	sound = "^weapons/ageofchivalry/boxing/block.wav" -- "^weapons/shortsword/shortsword_block.wav",
} )

sound.Add( {
	name = "AOC_Boxing.Stab",
	channel = CHAN_WEAPON,
	volume = 0.35,
	level = SNDLVL_65dB,
	pitch = {132,138},
	sound = "^weapons/ageofchivalry/mace2/mace2_stab.wav",
} )

sound.Add( {
	name = "AOC_Boxing.Deflect",
	channel = CHAN_WEAPON,
	volume = 0.65,
	level = SNDLVL_65dB,
	pitch = {92,100},
	sound = "^weapons/ageofchivalry/axe/impact07.wav",
} )

-- Entities

sound.Add( {
	name = "AOC_Balista.Fire",
	channel = CHAN_WEAPON,
	level = SNDLVL_100dB,
	sound = "machines/balista/balista_fire.wav",
} )

sound.Add( {
	name = "AOC_Balista.Reload",
	channel = CHAN_WEAPON,
	level = SNDLVL_100dB,
	sound = "machines/balista/balista_reload.wav",
} )
