if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "MicroT1 sight"
ATTACHMENT.Icon = "models/lowpoly/icons/microt1.png"
ATTACHMENT.ShortName = "MicroT1"

ATTACHMENT.WeaponTable = {
	
	["VElements"] = {
		["rail_sights"] = {
			["active"] = true
		},
		["sight_low_t1"] = {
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
		["sight_low_t1"] = {
			["active"] = true
		},
		["sights_folded"] = {
			["active"] = false
		},
		["sight_eotech_lens"] = {
			["active"] = true
		}
	},
	["IronSightsPos"] = function( wep, val ) return wep.IronSightsPos_MicroT1 or val end,
	["IronSightsAng"] = function( wep, val ) return wep.IronSightsAng_MicroT1 or val end,	
	["Secondary"] = {
		["IronFOV"] = function( wep, val ) return wep.Secondary.IronFOV_Collimator or val * 0.95 end
	},
}

function ATTACHMENT:Attach(wep)
end

function ATTACHMENT:Detach(wep)
end

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end