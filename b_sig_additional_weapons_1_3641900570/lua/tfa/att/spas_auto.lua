if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Semi-automatic"
--ATTACHMENT.ID = "base" -- normally this is just your filename
ATTACHMENT.Description = { 	TFA.AttachmentColors["+"], "Have fun" }
ATTACHMENT.Icon = "entities/fullauto.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"
ATTACHMENT.ShortName = "Semi"

ATTACHMENT.WeaponTable = {
	["Primary"] = {		
		["KickUp"] = function(wep, stat) return stat * 1.3 end,
		["KickDown"] = function(wep, stat) return stat * 1.3 end,
		["KickHorizontal"] = function(wep, stat) return stat * 1.3 end,
		["Spread"] = function(wep, stat) return stat * 1.25 end,
		["IronAccuracy"] = function(wep, stat) return stat * 1.15 end,
		["RPM"] = function(wep, stat) return stat * 2 end,		
		},
	["PumpAction"] = function(wep,val)
		val = table.Copy(val) or {}
		val["type"] = false --Sequence or act
		if val.value then
			val["value"] = false
		end
		if val.value_is then
			val["value_is"] = false
		end
		return val, true, false
	end		
}

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
