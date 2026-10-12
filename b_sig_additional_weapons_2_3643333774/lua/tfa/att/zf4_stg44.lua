if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "ZF/4 Sight"
--ATTACHMENT.ID = "base" -- normally this is just your filename
ATTACHMENT.Description = { TFA.AttachmentColors["+"], "Less Spread", TFA.AttachmentColors["="], "1.5x zoom", TFA.AttachmentColors["-"], "10% higher zoom time",  TFA.AttachmentColors["-"], "5% slower aimed walking" }
ATTACHMENT.Icon = "entities/zf4_stg44.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"
ATTACHMENT.ShortName = "ZF4"
ATTACHMENT.Base = "ins2_scope_base"
ATTACHMENT.WeaponTable = {
	["VElements"] = {
		["sight_zf4"] = {
			["active"] = function(wep, val) TFA.INS2.AnimateSight(wep) return true end,
			["ins2_sightanim_idle"] = "1.5x_idle",
			["ins2_sightanim_iron"] = "1.5x_zoom",
		}
	},
	["WElements"] = {
		["sight_zf4"] = {
			["active"] = true
		}
	},
        ["Primary"] = {
		["Spread"] = function(wep,stat) return stat * 0.90 end,
		["IronAccuracy"] = function(wep,stat) return stat * 0.95 end
	},
	["Secondary"] = {
		["ScopeZoom"] = function( wep, val ) return 4.5 end
	},
	["IronSightsMoveSpeed"] = function(wep,stat) return stat * 0.95 end,
              ["IronSightsSensitivity"] = 0.925,
	["INS2_SightVElement"] = "ZF4",
	["INS2_SightSuffix"] = "ZF4"
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end