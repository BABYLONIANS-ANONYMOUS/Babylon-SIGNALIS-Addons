if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Aiming Stock"
--ATTACHMENT.ID = "base" -- normally this is just your filename
ATTACHMENT.Description = { TFA.AttachmentColors["+"], "+ Aiming Stability",TFA.AttachmentColors["+"], "+ Recoil Control", TFA.AttachmentColors["-"], "- Movement Speed", TFA.AttachmentColors["-"], "- Aim Down Sight Speed", }
ATTACHMENT.Icon = "entities/iw_stock.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"
ATTACHMENT.ShortName = "S AIM"

ATTACHMENT.WeaponTable = {
	["Bodygroups_V"] = {
		[1] = 1,
		},
		["Bodygroups_W"] = {
		[1] = 1,
		},
	["RecoilViewPunch_IS"] = function(wep,stat) return stat * 0.7 end,
	["IronRecoilMultiplier"] = function(wep,stat) return stat * 0.9 end,
	["IronSightsMoveSpeed"] = function(wep,stat) return stat * 0.9 end,
	["IronSightTime"] = function(wep,stat) return stat * 1.15 end,
	["MoveSpeed"] = 0.9,
	["Primary"] = {		
		["KickUp"] = function(wep, stat) return stat * 0.85 end,
		["KickDown"] = function(wep, stat) return stat * 0.85 end,
		["KickHorizontal"] = function(wep, stat) return stat * 0.9 end,
		},		
}



if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
