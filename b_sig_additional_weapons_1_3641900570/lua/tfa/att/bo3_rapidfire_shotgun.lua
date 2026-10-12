if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Rapidfire"
ATTACHMENT.AttachSound = Sound("weapon_bo3_ui.equip")
ATTACHMENT.DetachSound = Sound("weapon_bo3_ui.remove")
ATTACHMENT.Description = {
	TFA.AttachmentColors["+"], "Increased RPM"
}
ATTACHMENT.Icon = "attach/rapidfire.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"
ATTACHMENT.ShortName = "RPIDFRE"

ATTACHMENT.WeaponTable = {
	["VElements"] = {
		["rapidfire"] = {
			["active"] = true
		},
		["default_bolt"] = {
			["active"] = false
		},
	},
	["WElements"] = {
		["rapidfire"] = {
			["active"] = true
		},
		["default_bolt"] = {
			["active"] = false
		}
	},
	["Primary"] = {
		["RPM"] = function( wep, stat) return wep.Primary.RPM_rapidfire or stat end,
		["RPM_Displayed"] = function( wep, stat) return wep.Primary.RPM_rapidfire_Displayed or stat end,
	},
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
