 ENT.Type = "anim"  
 ENT.Base = "base_gmodentity"     
 ENT.PrintName		= "Shake Screen Player"  
 ENT.Author			= "TR@VIESO"
 ENT.Category 		= "" 
 ENT.Contact		= ""  
 ENT.Purpose		= ""  
 ENT.Instructions	= ""  
 
ENT.Spawnable			= false
ENT.AdminSpawnable		= false

ENT.TYPE_INT		= 2
ENT.TYPE_FLOAT		= 3

function ENT:AccessorFuncENT( name, varname, varDefault, iType )
	if iType == self.TYPE_INT || iType == self.TYPE_FLOAT then
		self["Set"..name] = function (self,v) self[name] = tonumber(v) end
		self["Get"..name] = function (self,v) return self[name] or varDefault end
		return
	end
end

ENT:AccessorFuncENT( "Amplitude", "Amplitude", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Radius", "Radius", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Duration", "Duration", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Frequency", "Frequency", 255, ENT.TYPE_INT )
ENT:AccessorFuncENT( "ActivateRange", "ActivateRange", 1, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Range", "Range", 500, ENT.TYPE_INT )
ENT:AccessorFuncENT( "CiclerMode", "CiclerMode", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "CiclerIntervalMin", "CiclerIntervalMin", 0.1, ENT.TYPE_FLOAT )
ENT:AccessorFuncENT( "CiclerIntervalMax", "CiclerIntervalMax", 0.1, ENT.TYPE_FLOAT )
ENT:AccessorFuncENT( "ExplosionSound", "ExplosionSound", 0, ENT.TYPE_INT )