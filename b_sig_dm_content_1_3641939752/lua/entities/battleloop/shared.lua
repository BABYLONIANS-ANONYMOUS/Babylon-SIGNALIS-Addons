 ENT.Type = "anim"  
 ENT.Base = "base_gmodentity"     
 ENT.PrintName		= "Ambience loop"  
 ENT.Author			= "TR@VIESO"
 ENT.Category 		= "" 
 ENT.Contact		= ""  
 ENT.Purpose		= ""  
 ENT.Instructions	= ""  
 
ENT.Spawnable			= false
ENT.AdminSpawnable		= false

ENT.TYPE_INT		= 2

function ENT:AccessorFuncENT( name, varname, varDefault, iType )
	if iType == self.TYPE_INT then
		self["Set"..name] = function (self,v) self[name] = tonumber(v) end
		self["Get"..name] = function (self,v) return self[name] or varDefault end
		return
	end
end

ENT:AccessorFuncENT( "Mode", "Mode", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Always", "Always", 1, ENT.TYPE_INT )
ENT:AccessorFuncENT( "PlayPlayers", "PlayPlayers", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "MinTime", "MinTime", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "MaxTime", "MaxTime", 0, ENT.TYPE_INT )