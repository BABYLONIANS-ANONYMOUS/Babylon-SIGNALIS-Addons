if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "ACOG sight"
ATTACHMENT.Icon = "models/lowpoly/icons/acog.png"
ATTACHMENT.ShortName = "ACOG"


ATTACHMENT.WeaponTable = {
	
	["VElements"] = {
		["rail_sights"] = {
			["active"] = true
		},
		["sight_low_acog"] = {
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
		["sight_low_acog"] = {
			["active"] = true
		},
		["sights_folded"] = {
			["active"] = false
		},
		["sight_eotech_lens"] = {
			["active"] = true
		}
	},
	["IronSightsPos"] = function( wep, val ) return wep.IronSightsPos_ACOG or val end,
	["IronSightsAng"] = function( wep, val ) return wep.IronSightsAng_ACOG or val end,	
			["Secondary"] = {
		["IronFOV"] = function( wep, val ) return wep.Secondary.IronFOV_ACOG or val * 0.95 end
	},
}

function ATTACHMENT:Attach(wep)
//	wep.Secondary.IronFOV = 40
end

function ATTACHMENT:Detach(wep)
//	wep.Secondary.IronFOV = 75
end

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end