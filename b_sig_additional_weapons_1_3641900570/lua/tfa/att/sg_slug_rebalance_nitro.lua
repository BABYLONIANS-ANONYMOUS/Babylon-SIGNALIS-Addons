if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Slug High Caliber"
ATTACHMENT.ShortName = "Nitro" --Abbreviation, 5 chars or less please
--ATTACHMENT.ID = "base" -- normally this is just your filename
ATTACHMENT.Description = { TFA.Attachments.Colors["+"], "Much lower spread", TFA.Attachments.Colors["+"], "100m higher range", TFA.Attachments.Colors["+"], "10% more damage", TFA.Attachments.Colors["-"], "One pellet"  }
ATTACHMENT.Icon = "entities/tfa_ammo_slug.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"
ATTACHMENT.TFADataVersion = TFA.LatestDataVersion

ATTACHMENT.WeaponTable = {
	["Primary"] = {
		["Ammo"] = function(wep, stat)
			if (wep:GetNWBool("nutAmmoInitialized"))
			then
				return "highCaliber"
			end

			if (stat != "highCaliber")
			then
				local owner = wep:GetOwner()
				owner:SetAmmo(wep:Clip1() + owner:GetAmmoCount(stat), stat)
				wep:SetClip1(0)
			end
			return "highCaliber"
		end,
		["Damage"] = function( wep, stat ) return wep.Primary_TFA.NumShots * stat * 1.1 end,
		["NumShots"] = function( wep, stat ) return 1, true end,
		["Spread"] = function( wep, stat ) return math.max( stat - 0.015, stat * 0.5 ) end,
		["IronAccuracy"] = function( wep, stat ) return math.max( stat - 0.03, stat * 0.25 ) end,
		["Range"] = function( wep, stat ) return stat + 100 * 39.370 end,
		["RangeFalloffLUT"] = function( wep, stat ) return {
			bezier = false,
			range_func = "linear",
			units = "meters",
			lut = {	
				{range = 80, damage = 1.0},
				{range = 120, damage = 0.9},
				{range = 130, damage = 0.8},
				{range = 180, damage = 0.75},
				{range = 210, damage = 0.55},
			}
		} end
	}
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