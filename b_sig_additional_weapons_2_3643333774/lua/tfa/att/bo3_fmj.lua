if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "FMJ"
ATTACHMENT.AttachSound = Sound("weapon_bo3_ui.equip")
ATTACHMENT.DetachSound = Sound("weapon_bo3_ui.remove")
ATTACHMENT.Description = {
	TFA.AttachmentColors["+"], "+200% bullet penetration", 
	TFA.AttachmentColors["="], "Requires bullet penetration to be enabled"
}
ATTACHMENT.Icon = "attach/fmj.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"
ATTACHMENT.ShortName = "FMJ"

ATTACHMENT.WeaponTable = {
	["VElements"] = {
		["fmj"] = {
			["active"] = true
		},
		["default_fmj"] = {
			["active"] = false
		}
	},
	["WElements"] = {
		["fmj"] = {
			["active"] = true
		},
		["default_fmj"] = {
			["active"] = false
		}
	},
	["Primary"] = {
		["PenetrationMultiplier"] = function(wep,stat) return stat / 2 end,
	}
	}
	
if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
