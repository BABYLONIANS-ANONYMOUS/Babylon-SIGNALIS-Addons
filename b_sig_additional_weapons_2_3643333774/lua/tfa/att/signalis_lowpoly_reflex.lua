if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Reflex sight"
ATTACHMENT.Icon = "models/lowpoly/icons/reflex.png"
ATTACHMENT.ShortName = "Reflex"

ATTACHMENT.WeaponTable = {
	
	["VElements"] = {
		["rail_sights"] = {
			["active"] = true
		},
		["sight_low_ref"] = {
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
		["sight_low_ref"] = {
			["active"] = true
		},
		["sights_folded"] = {
			["active"] = false
		},
		["sight_eotech_lens"] = {
			["active"] = true
		}
	},
	["IronSightsPos"] = function( wep, val ) return wep.IronSightsPos_Reflex or val end,
	["IronSightsAng"] = function( wep, val ) return wep.IronSightsAng_Reflex or val end,	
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