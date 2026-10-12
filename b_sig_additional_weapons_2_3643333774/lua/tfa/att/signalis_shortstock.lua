if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Short Stock"
--ATTACHMENT.ID = "base" -- normally this is just your filename
ATTACHMENT.Description = { TFA.AttachmentColors["+"], "+ Movement Speed",TFA.AttachmentColors["+"], "+ Aim Down Sight Speed",TFA.AttachmentColors["-"], "- Aiming Stability",TFA.AttachmentColors["-"], "- Recoil Control" }
ATTACHMENT.Icon = "attach/stock.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"
ATTACHMENT.ShortName = "Stock"

ATTACHMENT.WeaponTable = {
	["Bodygroups_V"] = {
		[1] = 1,
		},
		["Primary"] = {
		["KickUp"] = function(wep,stat) return stat * 1.2 end,
	},
	["RecoilViewPunch"] = function(wep,stat) return stat * 1.2 end,
	["RecoilViewPunch_IS"] = function(wep,stat) return stat * 1.08 end,
	["IronSightsMoveSpeed"] = function(wep,stat) return stat * 1.212 end,
	["IronSightTime"] = function(wep,stat) return stat * 0.85 end,
	["MoveSpeed"] = 1.1,
}


if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
