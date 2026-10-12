if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Folded Stock"
--ATTACHMENT.ID = "base" -- normally this is just your filename
ATTACHMENT.Description = {  }
ATTACHMENT.Icon = "entities/ms.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"
ATTACHMENT.ShortName = "S Folded"

ATTACHMENT.WeaponTable = {
	["Bodygroups_V"] = {
		[1] = 2,
		},
		["Bodygroups_W"] = {
		[1] = 2,
		},
	["IronSightsPos"] = function( wep, val ) return wep.IronSightsPos_stock or val end,
	["IronSightsAng"] = function( wep, val ) return wep.IronSightsAng_stock or val end,
	["Secondary"] = {
		["IronFOV"] = function( wep, val ) return wep.Secondary.IronFOV_stock or val * 0.95 end
	},
}


if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
