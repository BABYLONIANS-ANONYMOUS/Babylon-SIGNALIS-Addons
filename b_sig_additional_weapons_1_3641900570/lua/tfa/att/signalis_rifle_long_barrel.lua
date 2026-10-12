if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Long Barrel"
ATTACHMENT.AttachSound = Sound("weapon_bo3_ui.equip")
ATTACHMENT.DetachSound = Sound("weapon_bo3_ui.remove")
ATTACHMENT.Description = {
	TFA.AttachmentColors["+"], "+200% Range",
	TFA.AttachmentColors["="], "Weight in the front of the weapon to reduce muzzle climb and increase accuracy",
	TFA.AttachmentColors["+"], "Reduces vertical recoil by 10%",
	TFA.AttachmentColors["-"], "Increases weight of the weapon",	
}
ATTACHMENT.Icon = "entities/ins2_att_br_heavy.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"
ATTACHMENT.ShortName = "LNGBRL"

ATTACHMENT.WeaponTable = {
	["Bodygroups_V"] = {
		[1] = 1,
		},
	["Primary"] = {
		["Range"] = function(wep,stat) return stat * 2 end, 
		["KickUp"] = function( wep, stat ) return stat * 0.9 end,
		["KickDown"] = function( wep, stat ) return stat * 0.9 end,
	},
	["MoveSpeed"] = function( wep, stat ) return stat * 0.95 end,
	["IronSightsMoveSpeed"] = function( wep, stat ) return stat * 0.95 end,	
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
