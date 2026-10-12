if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "High Caliber"
ATTACHMENT.AttachSound = Sound("weapon_bo3_ui.equip")
ATTACHMENT.DetachSound = Sound("weapon_bo3_ui.remove")
ATTACHMENT.Description = {
	TFA.AttachmentColors["+"], "+15% Damage"
}
ATTACHMENT.Icon = "attach/hical.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"
ATTACHMENT.ShortName = "HICAL"

ATTACHMENT.WeaponTable = {
	["VElements"] = {
		["hical"] = {
			["active"] = true
		},
		["default_cal"] = {
			["active"] = false
		}
	},
	["WElements"] = {
		["hical"] = {
			["active"] = true
		},
		["default_cal"] = {
			["active"] = false
		}
	},
	["Primary"] = {
		["Damage"] = function(wep,stat) return stat * 1.15 end,
	}
	}
	
function ATTACHMENT:Attach(wep)
	-- model overwrite
	wep.ViewModelKitOld = wep.ViewModelKitOld or wep.ViewModel
	wep.WorldModelKitOld = wep.WorldModelKitOld or wep.WorldModel
	if wep:GetStat("sightsmodel_high") then
		if wep.VElements and wep.VElements["sights_folded"] then
			wep.VElements["sights_folded"].model_old = wep.VElements["sights_folded"].model_old or wep.WElements["sights_folded"].model
			wep.VElements["sights_folded"].model = wep:GetStat("sightsmodel_high")
		end
		if wep.WElements and wep.WElements["sights_folded"] then
			wep.WElements["sights_folded"].model_old = wep.WElements["sights_folded"].model_old or wep.WElements["sights_folded"].model
			wep.WElements["sights_folded"].model = wep:GetStat("sightsmodel_high")
		end
	end
	if wep:GetStat("railmodel_high") then
		if wep.VElements and wep.VElements["rail_sights"] then
			wep.VElements["rail_sights"].model_old = wep.VElements["rail_sights"].model_old or wep.WElements["rail_sights"].model
			wep.VElements["rail_sights"].model = wep:GetStat("railmodel_high")
		end
		if wep.WElements and wep.WElements["rail_sights"] then
			wep.WElements["rail_sights"].model_old = wep.WElements["rail_sights"].model_old or wep.WElements["rail_sights"].model
			wep.WElements["rail_sights"].model = wep:GetStat("railmodel_high")
		end
	end
	wep:SetModel(wep.WorldModel)

end

function ATTACHMENT:Detach(wep)	
	-- restore regular model
	if wep.VElements and wep.VElements["sights_folded"] and wep.VElements["sights_folded"].model_old then
		wep.VElements["sights_folded"].model = wep.VElements["sights_folded"].model_old
	end
	if wep.VElements and wep.VElements["rail_sights"] and wep.VElements["rail_sights"].model_old then
		wep.VElements["rail_sights"].model = wep.VElements["rail_sights"].model_old
	end
	if wep.WElements and wep.WElements["sights_folded"] and wep.WElements["sights_folded"].model_old then
		wep.WElements["sights_folded"].model = wep.WElements["sights_folded"].model_old
	end
	if wep.WElements and wep.WElements["rail_sights"] and wep.WElements["rail_sights"].model_old then
		wep.WElements["rail_sights"].model = wep.WElements["rail_sights"].model_old
	end
	if wep.WorldModelKitOld then
		wep.WorldModel = wep.WorldModelKitOld
		wep:SetModel(wep.WorldModel)
		wep.ViewModelKitOld = nil
	end

end


if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end
