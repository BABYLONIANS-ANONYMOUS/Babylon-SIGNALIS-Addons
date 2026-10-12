 ENT.Type = "anim"  
 ENT.Base = "base_gmodentity"     
 ENT.PrintName		= "Fade Screen Player"  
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

ENT:AccessorFuncENT( "Red", "Red", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Green", "Green", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Blue", "Blue", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Alpha", "Alpha", 255, ENT.TYPE_INT )
ENT:AccessorFuncENT( "TimeHold", "TimeHold", 0.5, ENT.TYPE_FLOAT )
ENT:AccessorFuncENT( "TimeEffect", "TimeEffect", 0.5, ENT.TYPE_FLOAT )
ENT:AccessorFuncENT( "ActivateRange", "ActivateRange", 1, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Range", "Range", 500, ENT.TYPE_INT )
ENT:AccessorFuncENT( "CiclerMode", "CiclerMode", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "CiclerInterval", "CiclerInterval", 0.1, ENT.TYPE_FLOAT )
ENT:AccessorFuncENT( "SoundTeleport", "SoundTeleport", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "SoundHeart", "SoundHeart", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "SoundHeartDuration", "SoundHeartDuration", 5.0, ENT.TYPE_FLOAT )
ENT:AccessorFuncENT( "SoundBreath", "SoundBreath", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "SoundBreathDuration", "SoundBreathDuration", 5.0, ENT.TYPE_FLOAT )