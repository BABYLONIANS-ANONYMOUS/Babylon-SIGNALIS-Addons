if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "26.6 мм осколочная граната"
--ATTACHMENT.ID = "base" -- normally this is just your filename
ATTACHMENT.Description = {
	TFA.AttachmentColors["+"], "EXPLOSION",
}
ATTACHMENT.Icon = "entities/ammo.grenadelauncher.smoke.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"
ATTACHMENT.ShortName = "EXPLOSION"

ATTACHMENT.WeaponTable = {
	["Primary"] = {
		["Damage"] = 120,
		["Projectile"] = "m320_grenade",
		["ProjectileVelocity"] = 2550,
	},
}


function ATTACHMENT:Attach(wep)
	wep:Unload()
end

function ATTACHMENT:Detach(wep)
	wep:Unload()
end



if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
