 ENT.Type = "anim"  
 ENT.Base = "base_gmodentity"     
 ENT.PrintName		= "Antlion Guard Artic"  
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

ENT:AccessorFuncENT( "ModelAntGuard", "ModelAntGuard", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "ActivateRange", "ActivateRange", 1, ENT.TYPE_INT )
ENT:AccessorFuncENT( "RangeAlert", "RangeAlert", 300, ENT.TYPE_INT )
ENT:AccessorFuncENT( "PlayersOnly", "PlayersOnly", 1, ENT.TYPE_INT )