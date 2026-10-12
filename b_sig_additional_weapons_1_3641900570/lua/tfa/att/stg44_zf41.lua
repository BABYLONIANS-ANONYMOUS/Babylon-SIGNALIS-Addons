if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "ZF/41 Sight"
--ATTACHMENT.ID = "base" -- normally this is just your filename
ATTACHMENT.Description = { TFA.AttachmentColors["="], "1.5x zoom", TFA.AttachmentColors["-"], "5% higher zoom time",  TFA.AttachmentColors["-"], "15% slower aimed walking" }
ATTACHMENT.Icon = "entities/zf41_stg44.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"
ATTACHMENT.ShortName = "1.5X"
ATTACHMENT.Base = "ins2_scope_base"
ATTACHMENT.WeaponTable = {
	["VElements"] = {
		["zf41_scope"] = {
			["active"] = function(wep, val) TFA.INS2.AnimateSight(wep) return true end,
			["ins2_sightanim_idle"] = "1.5x_idle",
			["ins2_sightanim_iron"] = "1.5x_zoom",
		},
                ["sights"] = {
			["active"] = false
		}
	},
	["WElements"] = {
		["zf41_scope"] = {
			["active"] = true
		},
                ["sights"] = {
			["active"] = false
		}
	},
	["Secondary"] = {
		["ScopeZoom"] = function( wep, val ) return 4.5 end
	},
              ["IronSightsSensitivity"] = 0.925,
	["INS2_SightVElement"] = "ZF41_Sight",
	["INS2_SightSuffix"] = "ZF41_Sight"
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end