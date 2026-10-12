local matLight 		= Material( "sprites/autolight_dinamic" )
local matBeam		= Material( "effects/lamp_beam" )
ENT.RenderGroup 	= RENDERGROUP_TRANSLUCENT
include('shared.lua')

function ENT:Initialize()
	self.PixVis = util.GetPixelVisibleHandle()
end

function ENT:Draw()
	self.BaseClass.Draw( self, true )
end

function ENT:Think()
	if ( !self:GetOn() ) then return end
	self.dlight = DynamicLight(self:EntIndex())
	if ( self.dlight ) then
		local colors = self:GetColor()
		local r = colors.r
		local g = colors.g
		local b = colors.b
		local a = colors.a
		self.dlight.pos = self:GetPos()
		self.dlight.r = r
		self.dlight.g = g
		self.dlight.b = b
		self.dlight.brightness = self:GetBrightness()
		self.dlight.Decay = self:GetLightSize() * 5
		self.dlight.Size = self:GetLightSize()
		self.dlight.DieTime = CurTime() + 1
	end
end

function ENT:DrawTranslucent()
	local LightPos = self:GetPos() 
	local ViewNormal = self:GetPos() - EyePos()
	local Distance = ViewNormal:Length()
	ViewNormal:Normalize()
	if self:GetGlow() == 1 then
		local colors = self:GetColor()
		render.SetMaterial( matLight )
		local Visibile	= util.PixelVisible( LightPos, 8, self.PixVis )	
		if (!Visibile) then return end
		local Siz = math.Clamp( self:GetGlowSize() * Visibile,128, 512 )
		local Col = Color( colors.r, colors.g, colors.b, self:GetGlowIntensity()*Visibile )
		render.DrawSprite( LightPos, Siz, Siz, Col, Visibile)
	end
end

function ENT:GetOverlayText()
	return self:GetPlayerName()	
end
