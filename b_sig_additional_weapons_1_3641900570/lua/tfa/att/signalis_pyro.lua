if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Signalis Pyro Shells"
ATTACHMENT.ShortName = "SPYRO" --Abbreviation, 5 chars or less please
--ATTACHMENT.ID = "base" -- normally this is just your filename
ATTACHMENT.Description = { TFA.Attachments.Colors["+"], "Ignites flammable objects", "Fun with VFire", "+7 pellets", "-35% overall recoil", TFA.Attachments.Colors["-"], "+200% spread", "-55% total damage" }
ATTACHMENT.Icon = "entities/tfa_ammo_incenshell.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"

ATTACHMENT.WeaponTable = {
	["Primary"] = {
		["Ammo"] = function(wep, stat)
			if (wep:GetNWBool("nutAmmoInitialized"))
			then
				return "buckshotPyro"
			end

			if (stat != "buckshotPyro")
			then
				local owner = wep:GetOwner()
				owner:SetAmmo(wep:Clip1() + owner:GetAmmoCount(stat), stat)
				wep:SetClip1(0)
			end
			return "buckshotPyro"
		end,
		["KickUp"] = function( wep, stat ) return stat * .65 end,
		["KickDown"] = function( wep, stat ) return stat * .65 end,
		["KickHorizontal"] = function( wep, stat ) return stat * .65 end,
		["StaticRecoilFactor"] = function( wep, stat ) return stat * .8 end,
		["DamageType"] = function(wep,stat) return bit.bor( stat or 0, DMG_BURN ) end,
		["Spread"] = function(wep,stat) return stat * 2 end,
		["IronAccuracy"] = function( wep, stat ) return stat * 3 end,
		["Damage"] = function(wep,stat) return stat / 2.55 end,
		["NumShots"] = function(wep,stat) return stat * 1.7 end,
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
