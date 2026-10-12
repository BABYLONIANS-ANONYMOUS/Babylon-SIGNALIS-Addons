if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Short Barrel"
ATTACHMENT.Description = {
	TFA.AttachmentColors["+"], "25% Faster handling",
	TFA.AttachmentColors["-"], "15% more vertical recoil",
	TFA.AttachmentColors["-"], "10% aim accuracy decrease",
}
ATTACHMENT.Icon = "entities/k480_30ds.png"
ATTACHMENT.ShortName = "30DS"

ATTACHMENT.WeaponTable = {
	["Bodygroups_V"] = {
		[1] = 1,
	},
	["Bodygroups_W"] = {
		[1] = 1,
	},
	["Primary"] = {
		["KickUp"] = function(wep, stat) return stat * 1.15 end,
		["KickDown"] = function(wep, stat) return stat * 1.15 end,
		["Spread"] = function(wep, stat) return stat * 1.1 end,
		["IronAccuracy"] = function(wep, stat) return stat * 1.1 end,
	},
	["SequenceRateOverride"] = {
		[ACT_VM_DRAW] = 1.25,
		[ACT_VM_HOLSTER] = 1.25,
	},
	["ProceduralHolsterTime"] = function(wep, stat) return stat * 0.75 end,
	["Animations"] = {
		["reload"] = {
			["value"] = ACT_VM_RELOAD_DEPLOYED,
		},
	},
	["MuzzleAttachmentMod"] = 2,
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
