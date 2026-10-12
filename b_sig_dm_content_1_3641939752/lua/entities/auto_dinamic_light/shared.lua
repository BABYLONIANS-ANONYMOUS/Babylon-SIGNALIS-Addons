ENT.Type = "anim"
ENT.Base = "base_gmodentity"

ENT.PrintName		= ""
ENT.Author			= ""
ENT.Contact			= ""
ENT.Purpose			= ""
ENT.Instructions	= ""

ENT.Spawnable			= false
ENT.AdminSpawnable		= false

function ENT:SetBrightness( _in_ )
	self:SetNetworkedVar( "Brightness", _in_ )
end
function ENT:GetBrightness()
	return self:GetNetworkedVar( "Brightness", 1 )
end
function ENT:SetLightSize( _in_ )
	self:SetNetworkedVar( "LightSize", _in_ )
end
function ENT:GetLightSize()
	return self:GetNetworkedVar( "LightSize", 256 )
end
function ENT:SetGlow( _in_ )
	self:SetNetworkedVar( "MyGlow", _in_ )
end
function ENT:GetGlow()
	return self:GetNetworkedVar( "MyGlow", 1 )
end
function ENT:SetGlowSize( _in_ )
	self:SetNetworkedVar( "MyGlowSize", _in_ )
end
function ENT:GetGlowSize()
	return self:GetNetworkedVar( "MyGlowSize", 512 )
end
function ENT:SetGlowIntensity( _in_ )
	self:SetNetworkedVar( "MyGlowAlpha", _in_ )
end
function ENT:GetGlowIntensity()
	return self:GetNetworkedVar( "MyGlowAlpha", 200 )
end
function ENT:SetOn( _in_ )
	self:SetNetworkedBool( "Enabled", _in_ )
end
function ENT:GetOn()
	return self:GetNetworkedVar( "Enabled", true )
end