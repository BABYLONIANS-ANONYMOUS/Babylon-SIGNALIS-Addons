if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Fast Mags"
ATTACHMENT.AttachSound = Sound("weapon_bo3_ui.equip")
ATTACHMENT.DetachSound = Sound("weapon_bo3_ui.remove")
ATTACHMENT.Description = {
	TFA.AttachmentColors["+"], "Faster reload time"
}
ATTACHMENT.Icon = "attach/fast_mag.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"
ATTACHMENT.ShortName = "FASTMAG"

ATTACHMENT.WeaponTable = {
["EnableFastMags"] = true,
	["VElements"] = {
		["fast_mag"] = {
			["active"] = true
		},
		["default_fast_mag"] = {
			["active"] = false
		},
	},
	["WElements"] = {
		["fast_mag"] = {
			["active"] = true
		},
		["default_fast_mag"] = {
			["active"] = false
		},
	},
	["Animations"] = {
		["reload"] = {
			["type"] = TFA.Enum.ANIMATION_SEQ, --Sequence or act
			["value"] = "reload_fast"
		},
		["reload_empty"] = {
			["type"] = TFA.Enum.ANIMATION_SEQ, --Sequence or act
			["value"] = "reload_empty_fast"
		}
	},
}
if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
