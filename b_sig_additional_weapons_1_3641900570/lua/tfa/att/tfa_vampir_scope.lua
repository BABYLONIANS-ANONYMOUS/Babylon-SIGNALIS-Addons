if not ATTACHMENT then
	ATTACHMENT = {}
end

ATTACHMENT.Name = "Vampir Scope"
--ATTACHMENT.ID = "base" -- normally this is just your filename
ATTACHMENT.Description = { TFA.AttachmentColors["+"], "Players are highlighted", TFA.AttachmentColors["="], "5x zoom" }
ATTACHMENT.Icon = "entities/vampir_scope.png" --Revers to label, please give it an icon though!  This should be the path to a png, like "entities/tfa_ammo_match.png"
ATTACHMENT.ShortName = "VP"
ATTACHMENT.Base = "cod_scope_base"

ATTACHMENT.WeaponTable = {
	["ThermalVision"] = true,
	["VElements"] = {
		["scope_vampir"] = {
			["active"] = true
		}
	},
	["WElements"] = {
		["scope_vampir"] = {
			["active"] = true
		}
	},
	["Secondary"] = {
		["ScopeZoom"] = function( wep, val ) return 5 end,
		["IronFOV"] = function( wep, val ) return val * 0.85 end,
	},
              ["IronSightsMoveSpeed"] = function(wep,stat) return stat * 0.94 end,
	["COD_SightVElement"] = "scope_vampir",
	["COD_SightSuffix"] = "Vampir"
}

ATTACHMENT.Reticule = nil
ATTACHMENT.ReticuleScale = nil

--(Credit to Loyalist and imperviously rematriculated by The Master MLG)

local shadowborder = 256
local cd = {}
local myshad
local debugcv = nil
local shadowcv = nil
local tmpts = {}
local shadowAngCache, lastFN
--local ShadowScreenScale = 

local tsFinal = {}

function ATTACHMENT:Attach(wep)
	if not IsValid(wep) then return end
	wep.RTCodeOld = wep.RTCodeOld or wep.RTCode

	wep.RTCode = function(myself, rt, scrw, scrh)
		if not IsValid(myself:GetOwner()) or not IsValid(myself.OwnerViewModel) then return end
		local rttw, rtth
		rttw = ScrW()
		rtth = ScrH()

		if not myshad then
			myshad = Material("vgui/scope_shadowmask")
		end

		local ang = myself.OwnerViewModel:GetAngles()
		cd.angles = ang
		cd.origin = myself:GetOwner():GetShootPos()
		local attpos = self:GetScopeOrigin(myself)

		if attpos then
			cd.angles = attpos.Ang
			cd.origin = attpos.TracePos or attpos.Pos
			cd.znear = attpos.znear
		end

		local suffix = myself:GetStat("COD_SightSuffix")

		if suffix then
			local angtrans = myself:GetStat("ScopeAngleTransforms_" .. suffix)

			if angtrans then
				cd.angles:RotateAroundAxis(cd.angles:Right(), angtrans.p)
				cd.angles:RotateAroundAxis(cd.angles:Up(), angtrans.y)
				cd.angles:RotateAroundAxis(cd.angles:Forward(), angtrans.r)
			end
		end

		local sipos = self:GetScopeTarget(myself)

		if not sipos then
			sipos = self:GetScopeTargetLegacy(myself)
		end
		
		cd.x = 0
		cd.y = 0
		cd.w = rttw
		cd.h = rtth
		cd.fov = myself:GetStat("RTScopeFOV")
		cd.drawviewmodel = false
		cd.drawhud = false
		render.Clear(0, 0, 0, 255, true, true)

		local TFA_VAMPIR_IRFX_MATRIX = 
		{
			[ "$pp_colour_addr" ] 		= 0,
			[ "$pp_colour_addg" ] 		= 0.05,
			[ "$pp_colour_addb" ] 		= 0,
			[ "$pp_colour_brightness" ] = 0,
			[ "$pp_colour_contrast" ]	= 1.05,
			[ "$pp_colour_colour" ] 	= 0,
			[ "$pp_colour_mulr" ] 		= 0,
			[ "$pp_colour_mulg" ] 		= 10.025,
			[ "$pp_colour_mulb" ] 		= 0
		}
		
		if myself.CLIronSightsProgress > 0.005 then
			render.RenderView(cd)
		
			if attpos and not (suffix and myself:GetStat("RTRedrawViewModel_" .. suffix) == false) then
				cam.Start3D(cd.origin, cd.angles)
				-- new
				-- end
				cam.IgnoreZ(true)
				myself.OwnerViewModel:SetupBones()
				myself.OwnerViewModel:DrawModel()
				cam.IgnoreZ(false)
				
				-- thermal highlighting start (this is to allow the code to be easily swappable in case of breaks from future updates or better solutions becoming present)
				
				for _, ent in pairs(ents.GetAll()) do
					if ent:IsNPC() or ent:IsPlayer() or ent:IsNextBot() then
						if not ent:IsEffectActive(EF_NODRAW) then
							render.SuppressEngineLighting(false)
							render.MaterialOverride( Material("models/weapons/tfa_mw2cr/att/thermal/white") )
							render.SetBlend( 1 )
							ent:DrawModel()
							render.SetBlend( 0 )
							render.MaterialOverride( nil )
							render.SuppressEngineLighting(false)
						end
					end
				end
				
				DrawColorModify(TFA_VAMPIR_IRFX_MATRIX)
				DrawBloom( 0.5, 2.5, 10, 10, 1, 1, 1, 1, 1 )

				cam.End3D()
			end
		end
		
		cam.Start2D()
		
		if sipos and shadowcv and shadowcv:GetBool() then
			local distfac = self:DistanceFactor(myself)

			if debugcv and debugcv:GetBool() then
				distfac = 1
			end

			tsFinal.x = sipos.x
			tsFinal.y = sipos.y
			tsFinal.x = tsFinal.x * rttw
			tsFinal.y = tsFinal.y * rttw
			local texW = rttw * distfac
			local texH = rtth * distfac
			local texX = tsFinal.x - texW / 2
			local texY = tsFinal.y - texH / 2
			surface.SetMaterial(myshad)
			surface.SetDrawColor(color_white)
			surface.DrawTexturedRect(texX, texY, texW, texH)
			surface.SetDrawColor(color_black)
			surface.DrawRect(0, 0, texX + 1, rtth)
			surface.DrawRect(texX + texW - 1, 0, rttw - texX - texW + 1, rtth)
			surface.DrawRect(0, 0, rttw, texY + 1)
			surface.DrawRect(0, texY + texH - 1, rttw, rtth - texY - texH + 1)
		else
			surface.SetMaterial(myshad)
			surface.SetDrawColor(color_white)
			surface.DrawTexturedRect(-shadowborder, -shadowborder, shadowborder * 2 + rttw, shadowborder * 2 + rtth)
		end
                             local reticule, reticuleScale = self:GetReticuleMaterial(myself)
		if reticule then
			reticuleScale = reticuleScale or 1
			surface.SetDrawColor(color_white)
			surface.SetMaterial(reticule)
			surface.DrawTexturedRect(ScrW() * ( 0.5 - reticuleScale / 2 ),ScrH() * ( 0.5 - reticuleScale / 2 ),ScrW() * reticuleScale,ScrH() * reticuleScale)
		end
		surface.SetDrawColor(ColorAlpha(color_black, 255 * (1 - myself.CLIronSightsProgress)))
		surface.DrawRect(0, 0, scrw, scrh)
		cam.End2D()
	end
end

function ATTACHMENT:Detach(wep)
	if not IsValid(wep) then return end
	wep.RTCode = wep.RTCodeOld
	wep.RTCodeOld = nil
end

if not TFA_ATTACHMENT_ISUPDATING then
	TFAUpdateAttachments()
end