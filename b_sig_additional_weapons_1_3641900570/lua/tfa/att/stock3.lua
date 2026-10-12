if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Melee Stock"
--ATTACHMENT.ID = "base" -- normally this is just your filename
ATTACHMENT.Description = { TFA.AttachmentColors["+"], "+ Melee Damage", TFA.AttachmentColors["-"], "- Movement Speed", TFA.AttachmentColors["-"], "- Aim Down Sight Speed" }
ATTACHMENT.Icon = "attach/stock.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"
ATTACHMENT.ShortName = "S MELEE"

ATTACHMENT.WeaponTable = {
	["Bodygroups_V"] = {
		[1] = 3,
		},
		["Bodygroups_W"] = {
		[1] = 3,
		},
	["Secondary"] = {
		["BashDamage"] = function( wep, val ) return val * 1.4 end
	},
	["IronSightsMoveSpeed"] = function(wep,stat) return stat * 0.95 end,
	["IronSightTime"] = function( wep, val ) return val * 0.95 end,
	["MoveSpeed"] = 0.9,
}


if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
