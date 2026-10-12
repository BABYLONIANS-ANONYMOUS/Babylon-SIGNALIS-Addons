if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name        = ".410 'Schlachtung'"
ATTACHMENT.ShortName   = ".410 Shells"

ATTACHMENT.Icon        = "entities/410_schlachtung.png" 

ATTACHMENT.Description = { 
TFA.AttachmentColors["-"], "Decreases Damage in 85%", "Decreases Range", "Decreases Bullet Velocity", "Increases Spread", 
}

ATTACHMENT.WeaponTable = {
	["VElements"] = {
		["k480_30ds"] = {
			["active"] = false,
		},
		["410_shells"] = {
			["active"] = true,
		}
	},
	
	["Primary"] = {
		["Velocity"] = function(wep,stat) return stat * 0.64 end,
		["KickUp"] = function(wep,stat) return stat * 0.75 end,
		["KickDown"] = function(wep,stat) return stat * 0.75 end,
		["KickHorizontal"] = function(wep,stat) return stat * 0.75 end,
		["Damage"] = function(wep,stat) return stat * 0.15 end,
		["NumShots"] = function(wep,stat) return stat * 8 end,
		["IronAccuracy"] = function(wep,stat) return stat * 4.2 end,
		["Spread"] = function(wep,stat) return stat * 2.85 end,
		["SpreadMultiplierMax"] = function(wep,stat) return stat * 7.65 end,
		["SpreadRecovery"] = function(wep,stat) return stat * 1 end,
		["Range"] = function(wep,stat) return stat * 0.1 end,
		["RangeFalloff"] = function(wep,stat) return stat * 0.65 end,
		["Ammo"] = function(wep, stat)
			if (wep:GetNWBool("nutAmmoInitialized"))
			then
				return "buckshot"
			end

			if (stat != "buckshot")
			then
				local owner = wep:GetOwner()
				owner:SetAmmo(wep:Clip1() + owner:GetAmmoCount(stat), stat)
				wep:SetClip1(0)
			end
			return "buckshot"
		end,
		["Sound"] = "weapon_bo3_olympia.fire",
        ["RangeFalloffLUT"] = {
	        bezier     = true,
	        range_func = "quintic",
	        units      = "meters",	
	        lut = {
				{range = 10, damage = 1.0},
				{range = 15, damage = 0.54},
				{range = 25, damage = 0.54},
				{range = 30, damage = 0.2},
	        }
        },
	},
}

function ATTACHMENT:Detach(wep)
	wep:Unload()
	wep:Reload(true)
	wep:SetNWBool("nutAmmoInitialized", false)
end

function ATTACHMENT:Attach(wep)
	if (!wep:GetNWBool("nutAmmoInitialized"))
	then
		wep:Unload()
		wep:Reload(true)
	end
end

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end