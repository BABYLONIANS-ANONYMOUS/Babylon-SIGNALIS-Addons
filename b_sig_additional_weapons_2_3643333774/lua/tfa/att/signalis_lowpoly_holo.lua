if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Holo sight"
ATTACHMENT.Icon = "models/lowpoly/icons/holo.png"
ATTACHMENT.ShortName = "Holo"

ATTACHMENT.WeaponTable = {
	
	["VElements"] = {
		["rail_sights"] = {
			["active"] = true
		},
		["sight_low_holo"] = {
			["active"] = true,
		},
		["sights_folded"] = {
			["active"] = false
		},
		["sight_eotech_lens"] = {
			["active"] = true
		}
	},
	["WElements"] = {
		["rail_sights"] = {
			["active"] = true
		},
		["sight_low_holo"] = {
			["active"] = true
		},
		["sights_folded"] = {
			["active"] = false
		},
		["sight_eotech_lens"] = {
			["active"] = true
		}
	},
	["IronSightsPos"] = function( wep, val ) return wep.IronSightsPos_Holo or val end,
	["IronSightsAng"] = function( wep, val ) return wep.IronSightsAng_Holo or val end,	
	["Secondary"] = {
		["IronFOV"] = function( wep, val ) return wep.Secondary.IronFOV_Holo or val * 0.95 end
	},
}

function ATTACHMENT:Attach(wep)
end

function ATTACHMENT:Detach(wep)
end

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end