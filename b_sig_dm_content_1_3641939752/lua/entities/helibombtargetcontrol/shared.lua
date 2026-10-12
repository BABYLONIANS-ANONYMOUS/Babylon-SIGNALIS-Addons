 ENT.Type = "anim"  
 ENT.Base = "base_gmodentity"     
 ENT.PrintName		= "Automatic Bombs Helicopter"  
 ENT.Author			= "TR@VIESO"
 ENT.Category 		= "" 
 ENT.Contact		= ""  
 ENT.Purpose		= ""  
 ENT.Instructions	= ""  
 
ENT.Spawnable			= false
ENT.AdminSpawnable		= false

ENT.TYPE_STRING 	= 0
ENT.TYPE_INT		= 2
ENT.TYPE_FLOAT		= 3

function ENT:AccessorFuncENT( name, varname, varDefault, iType )
	iType = iType or self.TYPE_STRING

	if iType == self.TYPE_STRING then
		self["Set"..name] = function (self,v) self[name] = tostring(v) end
		self["Get"..name] = function (self,v) return self[name] or varDefault end
		return
	end
	if iType == self.TYPE_INT || iType == self.TYPE_FLOAT then
		self["Set"..name] = function (self,v) self[name] = tonumber(v) end
		self["Get"..name] = function (self,v) return self[name] or varDefault end
		return
	end
end

ENT:AccessorFuncENT( "Helicopter", "Helicopter", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "Target", "Target", "", ENT.TYPE_STRING )
ENT:AccessorFuncENT( "TargetPlayer", "TargetPlayer", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Percent", "Percent", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Time", "Time", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Counts", "Counts", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "MinTime", "MinTime", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "MaxTime", "MaxTime", 1, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Bombs", "Bombs", 3, ENT.TYPE_INT )
ENT:AccessorFuncENT( "MinBombs", "MinBombs", 0, ENT.TYPE_INT )
ENT:AccessorFuncENT( "MaxBombs", "MaxBombs", 1, ENT.TYPE_INT )
ENT:AccessorFuncENT( "Interval", "Interval", 0.5, ENT.TYPE_FLOAT )